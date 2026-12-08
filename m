Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745990;
	b=emmIsTxQE+KQPnn62oZqCm15BjqcH8Ir+I8BqkH6NPVgSBQqa2KDlUIXHisEshopU8Kt
	 vitBhsT1he6XYjuf2DDA2lGQN16v7rvsR35IJbt4n6WahkPhZlCbY9rh1z+edfuvlUS6s
	 ZDmHoaghIw/aJs5/piQVoaYoUENiHBeTw+S6ryV3pBDbByNVYWpHhhbosA/cXpP1E6z6L
	 Sym0QVzflhOeftWUcnMDbgzkyQfR6qJHotqSRB2dRhqjjSIuYQQDiLPpiUv5wu16z8/p9
	 nTW44uvYVuX6TCfEhoLwI7TVmihI9BMPRNrCmNuaE0jYAE6IrOFsCu2+MjPAGfprSIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CF3Y/e0aIJIBFooz5uu5tDes4DKlaLZhtj1kKO69Lv8=;
	b=Yym5fTbYcmmAjIbPNfZ9VEIgFvsp2aNir8q4zJULVbyChUuJ/fhPNA557S/bcqGhhzuC
	 oG4B+psxH7Jyz7dARS/1nxJRMDx5iSPiP1bQDP4lVVo2d5OSq9cWHAzEyKub5vJjDaHWd
	 +naoQgEc5S0lypnBTCQfF4zerk/iucuJj8E4JYuGRJ0w5NwvpP8ZIhPO0ub1El5DasZLh
	 hxXRjUWUeOC8lpS4jRKeGyi6d9FsTtv44MCzqv9spKsQ6De6+85GkdyVDETXFJFwvUe3d
	 sW8g8kUcdhZZtavcDn2TH36qMr3MhMBuxFa2qrwsRD7GIJdwjKQAIR18di5OmsVhqWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bOsboalu;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BEC9606A33B
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:06:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BEC9606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bOsboalu
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-492690dd5daso9003f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:06:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796745988; x=1797350788; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CF3Y/e0aIJIBFooz5uu5tDes4DKlaLZhtj1kKO69Lv8=;
        b=bOsboalu0Haxdf4FnRI6puWOwvOdoTRnmUxHxGJGmHSTZv4gPjgK2IeFlNoBWjj71K
         0Tte7kNHWrChrDJxjDSH1AIXsZgArkfnuK8/jS68XqignxmZKxK127S6DmiCyA+3/cUt
         Zv8qIGnZVJm/pJgd1GIP8n/tSMR3rhOln7pKYPTHpZ8zG7spYzPW8t8u0QWDhkyQ4g7j
         kVe5q9lBDHItw7NSBCL1UapBbe+hPVw7WB1X119OvkQ7QlFJBZJl4+Nw3mdL/pu/uJA5
         D2ax2z93OX7xD6/gviq0m9HKwhmSaISfMXWiTP/PtQNyGI3TJlDDwRklQrIaBmXGvV6x
         t5CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796745988; x=1797350788;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CF3Y/e0aIJIBFooz5uu5tDes4DKlaLZhtj1kKO69Lv8=;
        b=JcPadLr0Et6PXuexaaqiYZHv2yFGPqTwfkvTzIoVuuqTm37B92LO17aTpHf11tS/9t
         Sr4H4OXDpeH2cHJSl+w6RL4qTpyfY2it1J4ZpZnWb+4z+bB/0K7zsB8IG5ep/5wShhFz
         isho5+4FTDFR/ldcW/keek5ORdwuDDAFYJ4UI7z9bMpf6hhjC9cqVjJ9A9+eHl9k8oUg
         J5pIhbqx+BM32f21C9xyCim5JTnUGUPd9bBDaBIgMZa3MpOTh+G74oAN+qP8lsqBnVyO
         sEbn9P4OHF5bv5etG6Yfss9ih3+I124mTK/JeKnFbMc5Ddn8C9T3/mIyZ2hLMVt7AbTt
         E54A==
X-Forwarded-Encrypted: i=1; AL+hErGRLqVXzSWS7jpZVJ+riFVoSx60TUjgw0AIBFcP4Jgjb3STUGhx1Rk6eWXXMoa9xKk5FLe6lRQ1daJOUJY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFR+RGSZv0oZ4BvV8BcQuMr4rD7pPytwIXzjEkI+rbRNj7IggfI
	wsXeiNxW6svih6+4Wz5B+TMaSTsg7ivmObIZeVHxcUIfqTxA3R9OzEGt
X-Gm-Gg: AZFdTZe+ru2Qcj5uMnjpjtLdWXm9JiFQyoj0uAx6REFncWRV2KoyFjfc9J+x5FobTAG
	mrLcCq9CiwNHrxdhVvrx8BVJsZ3AEBYm/YG9wJBRHimEcfx9m8x+/vc/p67K3HBHva8o6h4f8r9
	G47vIQxUbWWNNzIKeLhBzNY+aulnQWb4Ej3NBAClBdAfpQehweWoeOhoykKQbOQXjwF0CzNaa1w
	00BT3omcT3koijyBXvAgZhNPeQMtqlkI+/jQ0/jsz1g0mxd7Q2v0HSDaLKT64D6eFt6+cKbzS69
	uL233JHmQSLl4x6BH9WxVMPSzDXzvCShRk+15MLFhyYzYPh8yI+wOcd4fxSfuNRCFCGjTdo4bFv
	FpwRo/saHXN4OwUgtJvB/jbCMT2Y2CHB8bKcLv0LXVvMoJrNi7IwIcQJKFptCk2JPEUeFB7Rblv
	pHeq4ebAD7EMJh2tIgTx/b4F/XqUlp209xiX7rGWFEnLeuXhAlAhq8x0xqdXhRCbEHzWR4b5kDW
	OAMneMfk7KwQaiR+Yg4t0mOh8ChGFBwdEg807nEzb33KxFiWbT5NjTY0LLoTnvuenlwRhfjJmnp
	+frR4WiLXAB5XCATkiqP+kubkejNZDFyKxqxeVQL2wi+zBPI/GZY3dJ71WKOnnPIYo5bA92lLhp
	AijbxnUAHMDY6tubey6uejvFjKxdG76xmoqc6+IIKudaGKODdHqbEypJxb3sgkmk7Yxq2CCZokY
	YQ9Vv+EsERpCxY9+vWfSqPtjOdNJ6FA0EyC9BxNkWhps+2U8QqHj9JHDKW1veWbA==
X-Received: by 2002:a05:6000:455a:b0:48e:3bc4:a367 with SMTP id ffacd0b85a97d-4d1ea97c5b9mr20133342f8f.33.1796745988245;
        Tue, 08 Dec 2026 08:06:28 -0800 (PST)
Received: from Mac.localdomain ([188.121.20.5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3c0sm32739960f8f.11.2026.12.08.08.06.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 08:06:27 -0800 (PST)
From: Mateusz Sikora <ms1qaz@gmail.com>
To: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Oliver Neukum <oneukum@suse.com>,
	Alan Stern <stern@rowland.harvard.edu>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mateusz Sikora <ms1qaz@gmail.com>
Subject: [PATCH v3 0/5] USB: serial: ch341: fix character loss at high line speeds
Date: Tue,  8 Dec 2026 17:06:21 +0100
Message-ID: <20261208160626.17200-1-ms1qaz@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The CH340 has 32-byte bulk endpoints and with the two read urbs used by
the generic implementation it loses characters at 921600 baud as soon as
completion of the read urbs is delayed by more than about 0.7 ms. Two
endpoint-sized urbs, 64 bytes, are far less than what other drivers keep
queued: 1 KiB or more for cdc-acm, 1 KiB for ftdi_sio and 512 bytes for
cp210x and pl2303.

Willy's earlier fix, which used 512-byte buffers, had to be reverted as
these devices do not send zero-length packets [1]. This series instead
lets drivers use more read urbs and makes ch341 use 32 endpoint-sized
ones, 1 KiB in all, each still completing with every packet. WCH's own
out-of-tree driver [2] also reads in endpoint-sized urbs, four of them.
So that closing a port and suspending the device do not get slower, it
first adds helpers to usbcore that stop several urbs together, and uses
them in usb-serial and in cdc-acm, which gets faster too.

I found this on a Raspberry Pi 4 (6.18.50) recording ESP32 boards at
921600 baud, and reproduced it on an x86 laptop (Ubuntu's 7.0 kernel),
both with the in-tree xhci-hcd, by creating and removing Docker networks
and containers in a loop; on x86 the largest gaps correspond to about
7 ms of data. Lines lost by a CH340 receiving 24-byte lines, per run
(about 220 seconds on the Pi, with two CH340 devices in each run and two
runs with 32 urbs, and 180 seconds on x86):

                    stock      16 urbs    32 urbs
  RPi 4, 921600     392, 398   -          0, 0, 0, 0
  x86, 921600       436, 335   13, 6      0, 0
  x86, 1500000      703, 681   237, 279   0, 0, 0

With continuous iperf3 traffic through the bridge instead, x86 at
1500000 baud lost 74 to 127 lines per run with the stock driver and
nothing in three runs with 32 urbs. 1 KiB lasts about 7 ms at that rate,
so there is little margin left there. No read urb completed with -EPIPE
in these runs, so this is unrelated to the stalls reported in [3].

Bursts of 32 to 128 bytes followed by a pause were held back for 200 to
800 ms with 512-byte buffers, while this series delivered every burst as
quickly as the stock driver.

Hardware flow control is no option on these boards either: the CH340 is
soldered on, and its RTS output drives the ESP32's reset through the
auto-reset circuit, so with CRTSCTS set on a LOLIN32 the board was held
in reset.

The series is built on top of usb-next with W=1 for x86_64 and i386
without warnings. The loss measurements above ran with patches 4 and 5
applied to the 6.18.50 (Pi) and 7.0 (x86) kernels, and the close and
suspend times with the whole series applied to 7.0 (x86) and 6.18.66
(Allwinner A20), with the two usbcore helpers copied into the modules,
as usbcore is built in on these machines (unlinking with
usb_unlink_urb(), as usb_hcd_unlink_urb() is not exported).

The series itself ran in QEMU, built from usb-next with KASAN, lockdep
and DEBUG_ATOMIC_SLEEP, with the same CH340 and ESP32-C3 passed through
behind emulated xHCI and UHCI controllers. Opening and closing both
ports, closing while receiving, runtime suspend and disconnecting with
the ports open gave no warnings in 30 runs, 6 of them with this version
of the helpers, nor did 18 shorter runs with this version: 10 that only
open and close the CH340, and 8 that disconnect and reconnect both
devices with their ports open five times each. All 40 of those
disconnects went through.

In 5 of the 42 runs that recorded where they stopped, a later stty hung
in set_termios() waiting for output to drain, always shortly after the
CH340 appeared and with echo on. The same happens with the stock driver
(2 of 5 runs of the open and close test, against 1 of 5 with this
series), so I don't think it is related. Three of the first six runs,
which did not record that, stopped in the disconnect step; none of the
20 later full runs that reached it did, nor any of the 40 disconnects
of the shorter runs. I can share the test firmware and scripts if that
helps.

Patch 3 depends on patch 1, so the series needs to go through one tree,
or patches 1 and 2 first. It is based on usb-next of the usb-serial
tree.

Changes in v3
 - Add usb_kill_urbs() and usb_poison_urbs() to usbcore, which block and
   unlink all urbs of an array before waiting for each (new patch 1), as
   Oliver suggested [5]. They unlink with -ENOENT, as usb_kill_urb()
   does, so completion handlers see the same status. Blocking first also
   closes the window sashiko pointed out on v2 [6], which I could not
   make show up in a measurement.
 - Use them for the 16 read urbs of cdc-acm (new patch 2), as Oliver
   asked [7]. Closing an ESP32-C3's USB-Serial/JTAG port now spends
   2.0 ms instead of 17.0 ms stopping urbs on OHCI, and 0.37 ms instead
   of 1.6 ms on xHCI.
 - Use them in usb-serial (patch 3) instead of the open-coded loops of
   v2's patch 2, with numbers that include closes while receiving.
 - The description of patch 5 adds that on OHCI the stock driver cannot
   receive more than 64 kB/s, less than a continuous stream at 921600
   baud.
 - Patch 4 is unchanged.

Changes in v2 (patch numbers of v2)
 - Unlink the read urbs before killing or poisoning them (new patch 2).
   Sashiko asked on v1 whether 32 read urbs make close and suspend
   slower [4]. They do, as each urb is cancelled and waited for in turn.
   Time in ms for a CH340, median and maximum, spent in
   usb_serial_generic_close() and, with the port open during s2idle, in
   usb_dev_suspend():

                          stock, 2 urbs  v1, 32 urbs   v2, 32 urbs
     close, xHCI (Intel)  0.46  0.61     4.7   7.1     1.1   2.2
     close, EHCI (A20)    3.3   6.5      14    27      3.3   3.4
     close, OHCI (A20)    2.0   2.0      32    32      1.1   1.2
     suspend, xHCI        0.24  1.0      3.8   5.4     0.26  0.40

 - Patches 1 and 3 are unchanged.

v2: https://lore.kernel.org/all/20261207194052.24897-1-ms1qaz@gmail.com/
v1: https://lore.kernel.org/all/20261206001844.14858-1-ms1qaz@gmail.com/

I used an AI assistant (Claude) to help track the problem down and to
draft the patches and descriptions. I've reviewed and tested them
myself.

[1] https://lore.kernel.org/all/20210824121926.19311-1-johan@kernel.org/
[2] https://github.com/WCHSoftGroup/ch341ser_linux
[3] https://lore.kernel.org/all/CA+ycdsQ-k3ZnN9t9x4AeVRPgmT2eFWkOzHVChbaPY0ogJEcO6A@mail.gmail.com/
[4] https://lore.kernel.org/all/20261206001844.14858-3-ms1qaz@gmail.com/T/#u
[5] https://lore.kernel.org/all/e6c831b7-f297-4548-bdec-8771a97d173f@suse.com/
[6] https://lore.kernel.org/all/20261207194052.24897-3-ms1qaz@gmail.com/T/#u
[7] https://lore.kernel.org/all/b732ea2b-bcb8-4c69-b325-1474a1cc745a@suse.com/

Mateusz

Mateusz Sikora (5):
  USB: core: add helpers to kill and poison several urbs at once
  USB: cdc-acm: poison the read urbs together
  USB: serial: kill and poison the read urbs together
  USB: serial: allow drivers to use more read urbs
  USB: serial: ch341: use more read urbs

 Documentation/driver-api/usb/URB.rst |  9 ++++
 drivers/usb/class/cdc-acm.c          |  3 +-
 drivers/usb/core/urb.c               | 73 ++++++++++++++++++++++++++++
 drivers/usb/serial/ch341.c           |  1 +
 drivers/usb/serial/generic.c         |  6 +--
 drivers/usb/serial/usb-serial.c      | 16 ++++--
 include/linux/usb.h                  |  2 +
 include/linux/usb/serial.h           | 10 +++-
 8 files changed, 109 insertions(+), 11 deletions(-)


base-commit: f5fd97d3c99ff17af9ab045d5a007fea4e922767
-- 
2.54.0 (Apple Git-157)

