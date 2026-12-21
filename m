Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854569;
	b=uy6pVds4JwdftQnN389GXXnL4FC7LNQsDCsjmTHGiJ4UGXx6rzxaIe4DBzRnaU0P8prf
	 +o9pf5QcoUnR1cQi53u7k/cLA1YB/7JY4aPHYxeQIhK6/fQgxNhi6/EonqbBjbNIeJMk7
	 ubKC8dZdgq4kTT/1wmji5BobSnjRgNrnRZZgXhneSs925XUXuy4znX4YOmE3Ki+frPYps
	 nNHQzqiLU1h4IGxK/k3GrMiMAgc1G4fwlnTjgFyDQvdzjtnqVZ5DKXem0ookKp4ivuxzK
	 FCDNfLv+qJbiZcthDRgld0yvNmC1UkCy53rGz47fyhox8itA7reLfIUT+pEVBo/ambA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854569;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=RP30znTXrsJGVTs+U4m1iAyH8faDITgbCmOiayx3NTA=;
	b=5cggFO6HKRb8sM6bYMSwYaYDb1mEqeRRbP6HROGc+KTBoJGxYvG/krshsaHioex3sVae
	 xDzkny+65eUPlhvUoe/mqlp575rCFEjS1D5FfjfDqo68xxZYXohtMuPvyS5PmSb5GSlHS
	 kLl2zWB/gN9nGZFKmUaGmu6iDLdINE/vr58qco4UIcOJo86QzWu68oFqD5GgP8z7TseAq
	 jO/0Jw5bZG5OZbjUdXCCnBO7bXYMKrPkIBl7/3DMlxUCjE3HVcwnsGat+X/zMEOHTs4v5
	 pdwlwwoDD5Sij+eFRde2eOys1BKSv7iLtaquCIA7p06JQNe3VqtI7LHK6yTDiU9Ek6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eEAPbqBs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49B0B606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:02:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eEAPbqBs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7401E1F000D9;
	Mon, 21 Dec 2026 12:02:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797854569;
	bh=RP30znTXrsJGVTs+U4m1iAyH8faDITgbCmOiayx3NTA=;
	h=Date:From:To:cc:Subject;
	b=eEAPbqBsELzGfdLElfd6F+4e9XseUulNLU8xOeaQkwdyZCHT9wFviw954TdzPx+Vk
	 bFnKpQ/OC7VdFd/a2a+3p3MIWPbJrZaKIbD2UUMYl9dg+HqpVzl2LmrwNNclkzaZ7o
	 2IUHBSpq/LzjqmduQusHfVbK1KwBcpOlMlilsiscuqNc8X9kvrwmlxOvFVk1ZjS+hh
	 3WwBdHmTn7Btlzde8aoukfa1vhayGHpfL9wXjnDpSrd3LJL10Nykv1sDrfFqgeYvwD
	 qPJ9DwmG7+a9MDxuh0bgMxeamA0moQqTmpJYpezQ+4GA0V8965gUax/DAI7jCU9xxa
	 kUokIKUj5Qf2w==
Date: Mon, 21 Dec 2026 13:02:46 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
cc: Benjamin Tissoires <bentiss@kernel.org>, linux-kernel@vger.kernel.org
Subject: [GIT PULL] HID subsystem queue for 7.5 merge window
Message-ID: <53480053-o374-21s9-28sp-096r7r1nr40q@xreary.bet>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: QUOTED-PRINTABLE

Linus,

please pull from

  git://git.kernel.org/pub/scm/linux/kernel/git/hid/hid.git tags/hid-for-li=
nus-2026122101

to receive HID subsystem queue for 7.5 merge window, namely:

=3D=3D=3D=3D=3D
Core:
 - conversion of hidraw and uhid to iov_iter based read/write ops
   (Jens Axboe, Jiri Kosina)
 - hidraw cleanups: introduction of hidraw_instance() helper, making
   hidraw.h private to the HID subsystem and dropping unneeded exports
   (Dmitry Torokhov)
 - hidraw UAF / double free fix on disconnect (Jinmo Yang), fixes for
   HIDIOCREVOKE handling and hidraw_instance() race (Jiri Kosina)
 - new ABS_TWIST input event code and mapping of Digitizers Twist usage
   to it (Siarhei Vishniakou)
 - locking fixes in hid-debug and hid_check_keys_pressed() (Lee Jones)

HID-BPF:
 - fix for lockless race on device_data allocation (Bill Wendling)

AMD SFH:
 - switch to shared interrupts (Ho Jie Feng)
 - restrict DMA to 32 bits (Gururaj Naik)

ASUS:
 - Zenbook Duo keyboard support improvements: report descriptor fixups,
   missing hotkeys and platform profile cycling (Joshua Leivenzon,
   Paolo Pisati, Luke Jones)

HP:
 - new driver for HyperX headsets (Sofia Schneider)

Intel-ISH:
 - fixes for descriptor buffer handling (Maoyi Xie)

Intel-THC:
 - safe DMA read interfaces and RXDMA recovery after SWDMA errors
   (Even Xu)
 - deferred probing until the wake GPIO is ready (Even Xu)
 - IRQ quiescing during teardown (Myeonghun Pak)
 - runtime PM usage count underflow fix (Qianyou Wu)

Lenovo:
 - keyboard backlight support for X13 detachable folio (Vishnu Sankar)
 - assorted calibration and controller handling fixes for hid-lenovo-go
   (Aditya Dash)

Logitech:
 - new battery driver for PRO X 2 headset (M=C3=A9ven Car)
 - LCD contrast and Super-key-lock reporting for G15 (Torstein Eide)
 - connect Bluetooth devices before the HID++ handshake (Archie Pusaka)
 - fix for G920 force feedback init timeout (Andrea Spitaleri)

Pulsar:
 - support for Akko Gaming Mouse and power management fixes (Aaron Ma)

SteelSeries:
 - support for Arctis Pro Wireless (Jaret Varn)
 - battery reporting for Rival 3 Wireless (Martin Oberleiter)

UClogic:
 - support for XP-Pen Artist 12 (2nd Gen) and stylus invert reporting
   (Bartosz Pawe=C5=82 Barc)

Wacom:
 - ABS_TWIST reporting for pen twist (Siarhei Vishniakou)
 - NULL input guards and report length validation hardening (Jinmo
   Yang, Lee Jones, Jiale Yao, Aamir Ahmed)


Other:
 hardening fixes for report/packet validation in various drivers
 (goodix-spi, hyperv, picolcd, gembird, roccat, ...), other assorted
 fixes, device ID additions and device-specific quirks
=3D=3D=3D=3D=3D

----------------------------------------------------------------
Aamir Ahmed (1):
      HID: wacom: validate GRAPHIRE_BT report length

Aaron Ma (3):
      HID: pulsar: keep battery online across RF standby
      HID: pulsar: resume device for raw command execution
      HID: pulsar: add support for Akko Gaming Mouse

Aditya Dash (7):
      HID: hid-lenovo-go: use the correct calibration commands
      HID: hid-lenovo-go: use the right controller selectors
      HID: hid-lenovo-go: initialize command completion before hardware
      HID: hid-lenovo-go: return configuration request errors
      HID: hid-lenovo-go: normalize calibration failure status
      HID: hid-lenovo-go: reject unknown calibration action
      HID: hid-lenovo-go: clear calibration status on start

Andrea Spitaleri (1):
      HID: logitech-hidpp: fix G920 force feedback init timing out

Andy Shevchenko (2):
      HID: i2c-hid: acpi-prp0001: Fix the OF ID table handling and related
      HID: i2c-hid: Combine depends on DRM || !DRM

Archie Pusaka (1):
      HID: logitech-hidpp: connect Bluetooth devices before HID++ handshake

Artem Suvorov (1):
      HID: amd_sfh: Add DMI quirk for ASUS VivoBook Flip 14 TP420IA

Ayaan Mirza Baig (1):
      HID: hid-sensor-hub: avoid lock inversion in sensor_hub_remove()

Bartosz Pawe=C5=82 Barc (2):
      HID: uclogic: Add support for XP-Pen Artist 12 (2nd Gen)
      HID: uclogic: Report stylus invert state for UGEE v2 devices

Bill Wendling (1):
      HID: bpf: fix lockless race on device_data allocation

Dmitry Torokhov (5):
      HID: core: Move internal declarations and drop unused exports
      HID: hidraw: Introduce hidraw_instance() helper
      HID: Use hidraw_instance() in drivers
      HID: Drop unused linux/hidraw.h includes
      HID: hidraw: Make hidraw.h private to HID subsystem

Emfox Zhou (1):
      HID: intel-thc-hid: intel-thc: raw spinlocks for registers

Erik H=C3=A5kansson (1):
      HID: steelseries: space Arctis 7 status requests

Even Xu (7):
      HID: Intel-thc-hid: Intel-thc: Add safe DMA read interfaces
      HID: Intel-thc-hid: Intel-quickspi: Use safe RXDMA reads
      HID: Intel-thc-hid: Intel-quicki2c: Use safe DMA reads
      HID: Intel-thc-hid: Intel-thc: Restore RXDMA after SWDMA operation er=
rors
      HID: Intel-thc-hid: Intel-thc: Change thc_wot_config() to return -EPR=
OBE_DEFER
      HID: Intel-thc-hid: Defer probe until the wake GPIO is ready
      HID: Intel-thc-hid: Intel-quicki2c: Fix non-functional touch after S3=
/S4 resume

Fardin K. (1):
      HID: hid-appletb-bl: fix out-of-bounds read with negative brightness

Felix Plamper (1):
      HID: logitech-hidpp: map Signature M650 side buttons to BTN_SIDE/BTN_=
EXTRA

George Karagounis (3):
      HID: haptic: Replace create_singlethread_workqueue with alloc_ordered=
_workqueue
      HID: elo: Replace create_singlethread_workqueue with alloc_ordered_wo=
rkqueue
      HID: logitech-hidpp: Replace create_singlethread_workqueue with alloc=
_ordered_workqueue

Gururaj Naik (2):
      HID: amd_sfh: Restrict DMA to 32 bits
      HID: amd_sfh: Add DMI quirk for Dell Inspiron 7405 2-in-1

Hamza Ali (1):
      HID: logitech-dj: Always re-enable notifications when retrying the qu=
ery

Haowen Tu (3):
      HID: mcp2221: Keep IIO initialization retries per device
      HID: mcp2221: Lock GPIO request preparation
      HID: mcp2221: Use the direction field for high GPIO outputs

Ho Jie Feng (1):
      HID: amd_sfh: Use shared interrupts

Ian Rogers (1):
      HID: lenovo-go: Fix reset_tx_dongle sysfs attribute to be write-only

Jaret Varn (1):
      HID: steelseries: Add support for Arctis Pro Wireless

Jason Lee (1):
      HID: logitech-dj: Silently drop the G602 vendor report

Jens Axboe (4):
      HID: uhid: convert read and write to iter based ops
      HID: hidraw: convert read to read_iter
      HID: hidraw: don't drop reports for an empty read
      HID: hidraw, uhid: only split a read or write by segment for an iovec

Jiale Yao (2):
      HID: wacom: reject short input reports
      HID: picolcd: validate debug report lengths

Jinmo Yang (7):
      HID: hidraw: fix use-after-free and double free on disconnect
      HID: wacom: check the input device in the shared report helpers
      HID: wacom: check the input devices in the legacy irq handlers
      HID: wacom: add NULL input guards to wacom_intuos_irq() and its helpe=
rs
      HID: wacom: add NULL input guards to wacom_intuos_bt_irq()
      HID: wacom: add NULL input guards to Bamboo handlers
      HID: wacom: add NULL touch_input guards to remaining touch handlers

Jiri Kosina (6):
      HID: asus: Do not send feature reports larger than declared
      HID: hidraw: don't block on later segments in readv()
      HID: hidraw: allow fasync removal on a revoked file
      HID: hidraw: wake sleeping readers on HIDIOCREVOKE
      HID: hidraw: fix hidraw_instance() race with disconnect
      HID: hidraw: zero the buffer used by hidraw_get_report()

John Vrachnis (1):
      HID: quirks: ignore Sony cameras in USB charging mode

Jonah Dybas (1):
      HID: asus: add support for the GL553VW keyboard

Jose Villase=C3=B1or Montfort (1):
      HID: magicmouse: avoid NULL deref in raw_event without an input devic=
e

Joshua Leivenzon (4):
      HID: asus: Fix up Zenbook Duo report descriptors
      HID: asus: Add missing Zenbook Duo hotkeys
      HID: asus: Force hid-input to bind to the Zenbook Duo hotkey interfac=
e
      HID: asus: Cycle the platform profile from the Zenbook Duo profile ke=
y

Juan Parrado (1):
      HID: dragonrise - fix button count and report descriptor for PID 0x00=
11

Lee Jones (10):
      HID: core: Protect hid->inputs traversal in hid_check_keys_pressed()
      HID: mcp2221: Synchronise rxbuf access against raw_event callback
      HID: logitech-hidpp: Synchronise send_receive_buf against raw events
      HID: sensor-hub: Serialise synchronous read teardown under data->lock
      HID: roccat: pyra: Resolve USB device from parent in actual_profile
      HID: hyperv: Validate VMBus packet and payload bounds on receive
      HID: hid-goodix-spi: Validate package sizes in goodix_hid_irq()
      HID: wacom: Stop HID hardware before releasing resources on mode chan=
ge
      HID: debug: Hold driver_input_lock while dumping raw report descripto=
r
      HID: playstation: Cancel DualSense output worker on create failure

Liang Haowen (1):
      HID: add ALWAYS_POLL quirk for YJX-CHIP EWEADN a8a4 units

Lin Tzu Yang (1):
      HID: multitouch: Add report ID mismatch quirk for Hotlotus touchscree=
n

Luke Jones (1):
      HID: asus: add prod-id, quirk for Zenbook Duo keyboard

Manuel Ebner (1):
      HID: fix brackets in comments

Maoyi Xie (2):
      HID: intel-ish-hid: Reallocate the descriptor buffers for a longer re=
sponse
      HID: intel-ish-hid: Allocate hid_devices for MAX_HID_DEVICES entries

MareDevi (1):
      HID: quirks: add ALWAYS_POLL quirk for Beiying 8K Wireless Receiver

Martin Oberleiter (2):
      HID: steelseries: Select POWER_SUPPLY
      HID: steelseries: Add Rival 3 Wireless battery reporting

Matt Ervin (1):
      HID: i2c-hid: reset Synaptics SYNA32A4 on resume

Matti Paksula (1):
      HID: multitouch: handle empty feature report response in mt_get_featu=
re()

Mauricio Faria de Oliveira (1):
      HID: playstation: ratelimit input CRC check failed messages

Myeonghun Pak (2):
      HID: intel-thc-hid: quickspi: quiesce IRQs during teardown
      HID: intel-thc-hid: quicki2c: quiesce IRQs during teardown

M=C3=A9ven Car (1):
      HID: logitech-headset: add a battery driver for the PRO X 2

Paolo Pisati (1):
      HID: asus: Keep the Zenbook Duo input device names

Qianyou Wu (1):
      HID: intel-thc-hid: Fix runtime PM usage count underflow

Ririn Ume (1):
      HID: bpf: Accept 123-byte pen descriptor in Huion Frego M quirk

Robin Tetour (1):
      HID: logitech-hidpp: Add MX Anywhere 2S over BT

Sander Ventrup (1):
      HID: quirks: Add HID_QUIRK_MULTI_INPUT for UXV Technologies SROC X1

Sanjay Govind (2):
      HID: sony: fix RB3 Pro full report poke timer on 32-bit
      HID: sony: fix DJ Hero PS3 turntable input mapping

Sean Seymour (1):
      HID: playstation: notify power supply core of battery changes

Shirong Zhao (1):
      HID: gembird: bound the report descriptor check by the pattern size

Siarhei Vishniakou (3):
      Input: add ABS_TWIST event code
      HID: input: map Digitizers Twist usage to ABS_TWIST
      HID: wacom: report ABS_TWIST alongside ABS_Z for pen twist

Sofia Schneider (1):
      HID: hp: Add support for HyperX headset devices

Stefan Strogin (1):
      HID: lenovo: add support for the X9 mouse side button

Stijn Cleynhens (1):
      HID: quirks: add ALWAYS_POLL quirk for Ajazz AK820 Pro 2.4G dongle

Torstein Eide (2):
      HID: lg-g15: add LCD contrast LED
      HID: lg-g15: report Super-key-lock state on G15 v2's keyboard interfa=
ce

Tristan Madani (3):
      HID: core: fix device cleanup on allocation failure
      HID: intel-thc-hid: quickspi: validate ACPI buffer length before memc=
py
      HID: intel-thc-hid: quicki2c: validate ACPI buffer length before memc=
py

Vishnu Sankar (1):
      HID: lenovo: Add keyboard backlight support for the X13 detachable fo=
lio

Yannick M=C3=BCller (1):
      HID: usbhid: drop pending output reports in usbhid_stop()

Yicong Hui (1):
      HID: magicmouse: add pressurepad property to Apple Magic Trackpad 2

Ziheng Wei (1):
      HID: cougar: do not resurrect a zeroed shared object

 Documentation/input/event-codes.rst                |  26 ++
 MAINTAINERS                                        |   6 +
 drivers/hid/Kconfig                                |  40 +-
 drivers/hid/Makefile                               |   2 +
 drivers/hid/amd-sfh-hid/amd_sfh_common.h           |   6 +-
 drivers/hid/amd-sfh-hid/amd_sfh_pcie.c             |  34 +-
 .../hid_descriptor/amd_sfh_hid_report_desc.h       |  12 +-
 drivers/hid/bpf/hid_bpf_dispatch.c                 |  38 +-
 .../hid/bpf/progs/Huion__Inspiroy-Frego-M.bpf.c    |  11 +-
 drivers/hid/hid-appletb-bl.c                       |   3 +-
 drivers/hid/hid-asus.c                             | 157 +++++++-
 drivers/hid/hid-core.c                             |  29 +-
 drivers/hid/hid-core.h                             |  20 +
 drivers/hid/hid-cougar.c                           |   5 +-
 drivers/hid/hid-cp2112.c                           |  14 +-
 drivers/hid/hid-debug.c                            |  13 +-
 drivers/hid/hid-dr.c                               |  14 +-
 drivers/hid/hid-elo.c                              |   2 +-
 drivers/hid/hid-ft260.c                            |   2 +-
 drivers/hid/hid-gembird.c                          |   8 +-
 drivers/hid/hid-goodix-spi.c                       |  34 +-
 drivers/hid/hid-haptic.c                           |   8 +-
 drivers/hid/hid-hp.c                               | 407 +++++++++++++++++=
++++
 drivers/hid/hid-hyperv.c                           |  12 +
 drivers/hid/hid-ids.h                              |  32 ++
 drivers/hid/hid-input-test.c                       |  87 +++++
 drivers/hid/hid-input.c                            |   9 +-
 drivers/hid/hid-led.c                              |  10 +-
 drivers/hid/hid-lenovo-go.c                        | 193 +++++++---
 drivers/hid/hid-lenovo.c                           | 238 +++++++++++-
 drivers/hid/hid-lg-g15.c                           | 347 +++++++++++++++++=
-
 drivers/hid/hid-logitech-dj.c                      |  25 +-
 drivers/hid/hid-logitech-headset.c                 | 319 ++++++++++++++++
 drivers/hid/hid-logitech-hidpp.c                   | 145 +++++---
 drivers/hid/hid-magicmouse.c                       |  11 +-
 drivers/hid/hid-mcp2200.c                          |   1 -
 drivers/hid/hid-mcp2221.c                          |  73 ++--
 drivers/hid/hid-multitouch.c                       |  24 +-
 drivers/hid/hid-picolcd_debugfs.c                  |  32 +-
 drivers/hid/hid-playstation.c                      |  34 +-
 drivers/hid/hid-pulsar.c                           |  30 +-
 drivers/hid/hid-quirks.c                           |  10 +
 drivers/hid/hid-roccat-pyra.c                      |   9 +-
 drivers/hid/hid-sensor-hub.c                       |  38 +-
 drivers/hid/hid-sony.c                             |  97 +++--
 drivers/hid/hid-steelseries-arctis.c               |  61 +++
 drivers/hid/hid-steelseries.c                      | 277 +++++++++++++-
 drivers/hid/hid-u2fzero.c                          |  10 +-
 drivers/hid/hid-uclogic-core.c                     |   2 +
 drivers/hid/hid-uclogic-params.c                   |   2 +
 drivers/hid/hid-uclogic-rdesc.c                    |   7 +-
 drivers/hid/hid-winwing.c                          |   1 -
 drivers/hid/hidraw.c                               | 199 ++++++++--
 {include/linux =3D> drivers/hid}/hidraw.h            |  32 +-
 drivers/hid/i2c-hid/Kconfig                        |   8 +-
 drivers/hid/i2c-hid/i2c-hid-acpi-prp0001.c         |  20 +-
 drivers/hid/i2c-hid/i2c-hid-core.c                 |   2 +
 drivers/hid/intel-ish-hid/ishtp-hid-client.c       |  27 +-
 .../intel-thc-hid/intel-quicki2c/pci-quicki2c.c    | 127 +++++--
 .../intel-thc-hid/intel-quicki2c/quicki2c-dev.h    |   3 +
 .../intel-quicki2c/quicki2c-protocol.c             |   7 +-
 .../intel-thc-hid/intel-quickspi/pci-quickspi.c    |  92 +++--
 .../intel-thc-hid/intel-quickspi/quickspi-dev.h    |   7 +
 .../hid/intel-thc-hid/intel-thc/intel-thc-dev.c    |   1 +
 .../hid/intel-thc-hid/intel-thc/intel-thc-dma.c    | 103 +++++-
 .../hid/intel-thc-hid/intel-thc/intel-thc-dma.h    |   6 +
 .../hid/intel-thc-hid/intel-thc/intel-thc-wot.c    |  29 +-
 .../hid/intel-thc-hid/intel-thc/intel-thc-wot.h    |   2 +-
 drivers/hid/uhid.c                                 | 105 ++++--
 drivers/hid/usbhid/hid-core.c                      |   9 +-
 drivers/hid/wacom_sys.c                            |   7 +-
 drivers/hid/wacom_wac.c                            | 233 ++++++++++--
 include/linux/hid.h                                |   8 -
 include/uapi/linux/input-event-codes.h             |   1 +
 net/bluetooth/hidp/core.c                          |   1 -
 75 files changed, 3513 insertions(+), 543 deletions(-)
 create mode 100644 drivers/hid/hid-core.h
 create mode 100644 drivers/hid/hid-hp.c
 create mode 100644 drivers/hid/hid-logitech-headset.c
 rename {include/linux =3D> drivers/hid}/hidraw.h (58%)

--=20
Jiri Kosina
SUSE Labs

