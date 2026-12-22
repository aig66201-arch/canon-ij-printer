#!/data/data/com.termux/files/usr/bin/python
import os
import sys
import ctypes
import fcntl
import datetime
import uuid

USBDEVFS_BULK = 0xC0185502
OUT_ENDPOINT = 0x01


class UsbDevFsBulkTransfer(ctypes.Structure):
    _fields_ = [
        ("ep", ctypes.c_uint),
        ("len", ctypes.c_uint),
        ("timeout", ctypes.c_uint),
        ("data", ctypes.c_void_p),
    ]


def send(fd, data):
    buffer = ctypes.create_string_buffer(data)
    transfer = UsbDevFsBulkTransfer(
        ep=OUT_ENDPOINT,
        len=len(data),
        timeout=5000,
        data=ctypes.cast(buffer, ctypes.c_void_p),
    )
    fcntl.ioctl(fd, USBDEVFS_BULK, transfer, True)
    if transfer.len != len(data):
        raise RuntimeError(
            f"Only {transfer.len}/{len(data)} bytes were sent."
        )
    return transfer.len


def xml(text):
    return text.encode("utf-8")


def get_status():
    return xml(
        '<?xml version="1.0" encoding="utf-8"?>'
        '<cmd xmlns:ivec="http://www.canon.com/ns/cmd/2008/07/common/">'
        '<ivec:contents>'
        '<ivec:operation>GetStatus</ivec:operation>'
        '<ivec:param_set servicetype="print"></ivec:param_set>'
        '</ivec:contents></cmd>'
    )


def start_job():
    job_id = "00000002"
    job_description = str(uuid.uuid4())
    return xml(
        '<?xml version="1.0" encoding="utf-8"?>'
        '<cmd xmlns:ivec="http://www.canon.com/ns/cmd/2008/07/common/" '
        'xmlns:vcn="http://www.canon.com/ns/cmd/2008/07/canon/">'
        '<ivec:contents>'
        '<ivec:operation>StartJob</ivec:operation>'
        '<ivec:param_set servicetype="maintenance">'
        f'<ivec:jobID>{job_id}</ivec:jobID>'
        '<ivec:bidi>1</ivec:bidi>'
        '<ivec:username><![CDATA[Canon G1010 Maintenance]]></ivec:username>'
        '<ivec:computername><![CDATA[ANDROID-TERMUX]]></ivec:computername>'
        f'<ivec:job_description><![CDATA[{job_description}]]></ivec:job_description>'
        '<vcn:host_environment>android</vcn:host_environment>'
        '</ivec:param_set>'
        '</ivec:contents></cmd>'
    )


def set_job_configuration():
    now = datetime.datetime.now().strftime("%Y%m%d%H%M%S")
    return xml(
        '<?xml version="1.0" encoding="utf-8"?>'
        '<cmd xmlns:ivec="http://www.canon.com/ns/cmd/2008/07/common/">'
        '<ivec:contents>'
        '<ivec:operation>SetJobConfiguration</ivec:operation>'
        '<ivec:param_set servicetype="maintenance">'
        '<ivec:jobID>00000002</ivec:jobID>'
        f'<ivec:datetime>{now}</ivec:datetime>'
        '</ivec:param_set>'
        '</ivec:contents></cmd>'
    )


def maintenance_command(choice):
    commands = {
        "1": (
            "TestPrint",
            '<ivec:param_set servicetype="maintenance">'
            '<ivec:jobID>00000002</ivec:jobID>'
            '<ivec:type>nozzle_check</ivec:type>'
            '</ivec:param_set>',
        ),
        "2": (
            "Cleaning",
            '<ivec:param_set servicetype="maintenance">'
            '<ivec:jobID>00000002</ivec:jobID>'
            '<ivec:type>regular</ivec:type>'
            '<ivec:inkgroup>group1</ivec:inkgroup>'
            '</ivec:param_set>',
        ),
        "3": (
            "Cleaning",
            '<ivec:param_set servicetype="maintenance">'
            '<ivec:jobID>00000002</ivec:jobID>'
            '<ivec:type>regular</ivec:type>'
            '<ivec:inkgroup>group2</ivec:inkgroup>'
            '</ivec:param_set>',
        ),
        "4": (
            "Cleaning",
            '<ivec:param_set servicetype="maintenance">'
            '<ivec:jobID>00000002</ivec:jobID>'
            '<ivec:type>regular</ivec:type>'
            '<ivec:inkgroup>all</ivec:inkgroup>'
            '</ivec:param_set>',
        ),
        "5": (
            "Cleaning",
            '<ivec:param_set servicetype="maintenance">'
            '<ivec:jobID>00000002</ivec:jobID>'
            '<ivec:type>deep</ivec:type>'
            '<ivec:inkgroup>group1</ivec:inkgroup>'
            '</ivec:param_set>',
        ),
        "6": (
            "Cleaning",
            '<ivec:param_set servicetype="maintenance">'
            '<ivec:jobID>00000002</ivec:jobID>'
            '<ivec:type>deep</ivec:type>'
            '<ivec:inkgroup>all</ivec:inkgroup>'
            '</ivec:param_set>',
        ),
        "7": (
            "RollerCleaning",
            '<ivec:param_set servicetype="maintenance">'
            '<ivec:jobID>00000002</ivec:jobID>'
            '<ivec:type>roller</ivec:type>'
            '</ivec:param_set>',
        ),
        "8": (
            "RollerCleaning",
            '<ivec:param_set servicetype="maintenance">'
            '<ivec:jobID>00000002</ivec:jobID>'
            '<ivec:type>platen</ivec:type>'
            '</ivec:param_set>',
        ),
    }

    operation, params = commands[choice]
    return xml(
        '<?xml version="1.0" encoding="utf-8"?>'
        '<cmd xmlns:ivec="http://www.canon.com/ns/cmd/2008/07/common/">'
        '<ivec:contents>'
        f'<ivec:operation>{operation}</ivec:operation>'
        f'{params}'
        '</ivec:contents></cmd>'
    )


def end_job():
    return xml(
        '<?xml version="1.0" encoding="utf-8"?>'
        '<cmd xmlns:ivec="http://www.canon.com/ns/cmd/2008/07/common/">'
        '<ivec:contents>'
        '<ivec:operation>EndJob</ivec:operation>'
        '<ivec:param_set servicetype="maintenance">'
        '<ivec:jobID>00000002</ivec:jobID>'
        '</ivec:param_set>'
        '</ivec:contents></cmd>'
    )


def power_off():
    return xml(
        '<?xml version="1.0" encoding="utf-8"?>'
        '<cmd xmlns:ivec="http://www.canon.com/ns/cmd/2008/07/common/">'
        '<ivec:contents>'
        '<ivec:operation>PowerOff</ivec:operation>'
        '<ivec:param_set servicetype="device"></ivec:param_set>'
        '</ivec:contents></cmd>'
    )


def run(fd, choice):
    if choice == "9":
        send(fd, get_status())
        send(fd, power_off())
        return 0

    send(fd, get_status())
    send(fd, start_job())
    send(fd, set_job_configuration())
    send(fd, maintenance_command(choice))
    send(fd, end_job())

    if choice in ("7", "8"):
        send(fd, get_status())

    return 0


def main():
    if len(sys.argv) != 2:
        print("USB file descriptor was not supplied.", file=sys.stderr)
        return 2

    try:
        fd = int(sys.argv[1])
    except ValueError:
        print("Invalid USB file descriptor.", file=sys.stderr)
        return 2

    choice = os.environ.get("CANON_OPERATION")
    if choice not in {str(i) for i in range(1, 10)}:
        print("Invalid or missing CANON_OPERATION.", file=sys.stderr)
        return 2

    try:
        return run(fd, choice)
    except Exception as exc:
        print(f"USB maintenance error: {exc}", file=sys.stderr)
        return 1


if __name__ == "__main__":
    raise SystemExit(main())
