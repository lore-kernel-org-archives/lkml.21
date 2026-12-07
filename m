Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672456;
	b=BOEkc+XavxqWLVyjA8iJy6clA/iofwKoMY7B8R7xqq2+/7WoVSIc0v7fuuGPW8gLIqM+
	 xhV1KQyyd6bnSOLXb4CqxckQVSg1Y40ec1tfSQuBak56LteCpFT9omt823JIR2OezAn5S
	 3kaKfXeuYDVde+mNDujcNDnwBPJPQRi50CyWqMknqonSj1Qj5M2VmKT1WzX609w8SKezK
	 8kcIBwmxs2r1utEKEogl39rCvBNxoNs3ZU/KBpYj1eSDWWW6/bL2K917u22KrJ13qeWyB
	 C8GqYlDNZYqyWm5gmHhq6JuAVmw/ZQwy7KlsK84/wluWRd/t9nyFGGLzdyTmW/Gj3Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uqV5BtY0vQkePIfBl4s4x4vVi76940f73e9F5StjxD4=;
	b=xlhB0wWEviSz3m4SV2cBei7YzFA6e/B3HxE3mqJ1dmgUH0kbDTsxl6+PRShCN74FMYhy
	 yfkATMoyYYYdSVoTn9xOnMKxiybtBowSyBbQfMTaEIQBD/8EjBp/EtBGeKLqZXKj2mr+O
	 LNzaFFAAsru05dILznK0u9BJmMRYVXZ7LOZ/1YeypBBnP8ZmQDuNpEoX3AdvSZdOpXF9Z
	 zJK+vj44E7rtxi+kihV9E8WRgKz14ydk4YCfJuONeDZNEjpNVqtzFWF2oK6NCVbAaS+cj
	 FtufFWaX+WOZwHGqyHfpNyCoOiE/LQ3UQHhbYcbgTWSaifnsgb1ZXGUag2rph1zdvnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OpottGSt;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A949606A31C
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 19:40:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A949606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OpottGSt
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso3843311f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 11:40:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796672454; x=1797277254; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uqV5BtY0vQkePIfBl4s4x4vVi76940f73e9F5StjxD4=;
        b=OpottGSt+BdvzbYbzQKKF/psN4TVMClZK3d0gCp/lgN3e7TDm76jx/U4pUl+e/oi4+
         DXfJDOnEnjIEf/qgHY9t8ktkN1gVsuH+MEXBpmP5eJA08W+IRrWJsEmURd7Sql406Lrs
         3Ttmiutv5DCyvQ5ZEainNeJSVfELC9yfii7nl5b0m8aLdppd/DA/N1nEV9iydpIfUo8h
         2re0RBVU8PKIJTCfvEH8Or8QSGHxw6vePRqcRW4tICZAxrSPYUNc4ptF/ulAOWpu8rqv
         mGY9+VJYk9kXMKZA4Y5KW9QJEnU0IrODrtrqWR/AwNb0b+XlJ2G+RsPAfged1Rzp2pGy
         4b0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796672454; x=1797277254;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uqV5BtY0vQkePIfBl4s4x4vVi76940f73e9F5StjxD4=;
        b=j3vafEd3/9CpExg1R45XPK8UD1iFOb19mZucojzT30+QiDVPYnFQDUgYyf/0TKrgrB
         /nZXe3WQiMBKMAx6LqD6oyaZBNoms6eD6u1omUqr4tFY5BJI57CdPltsCTcOzhfK19xe
         oGbsT6mgfuHQy73r+5PEcBI3/7XAHXq5znmL20WzK58vhM0PjaZKEySSkSt9ivUwt4A/
         9qY/YWZmyWjCzPQ/eS7oUQEwGjI+z0ae62rsBvx3/hDsBurHLRtt3eeUmvTShBy2+e9Y
         dlLHUVv0QUeAz0p8IFBijFzooyyXVv5dQBr8JJEcoKYuYV4199US6z7g4l1zA7Dv2d3O
         qCIA==
X-Forwarded-Encrypted: i=1; AL+hErF38Lr8EkKDzGS5TkFUE1elq5NLgcfXAp0GrVzkkvNijyOWNM6s4eWYntn50KqxFo67uhnfE+5ujGCqqzI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvIoIcVOLDgl4jKGi4+l2y5x7cznm6aOAw7adUPY9fB9oyBXtG
	q2HvHNQnC6mMhznP8E4TpDJAX9gmnmuLUHGZUClKtBWFbD1Nha1Q1Zk3
X-Gm-Gg: AZFdTZfe7jWC6ev5eu7D+qzrDnpYEcKmTkMVPeKVTMxBWivnEYM/wzDOWIy/lRMarJk
	kwncuXDwxHezEudtS2MPtdGNqRYXKukG+uZz35bwv4BihzEQUdlZo3p1gVg21aF1ZZhYnG1qXNZ
	ide2YauexstEuEAOBdazhupxYss/8+4kf1pK+zJIbtG9kMJlfla4yHGFmo2cUwE8RUqOf5+HTNj
	r6GvLM8msfmG84ZcYXoHM1KJnxt/WyI3ErRcoKYNRpEK2YNr47QNfuddi2eIR7urArHNtaTDTBj
	NnNfOLbdISlE9Efr/dqZZuCjV0tA56+slnN7+b8OpQ1PdaItgulTZE/3nEnAqv6kwFkEapcUG83
	CPeh3XKwhdqoOYBECtVViCKKrkSl46yblMz5TRc2ZFGlCYf/fGyofraV1WpV0fgwPDN1Z45XpZI
	l73IamusWv1vGNBiLgHKmYxUU2S6wjEj/B9jYWnCAepaMezsbR7X2Lz/8iM6PVC1+zPr7RX0yVV
	ev1TZPYmpuzZm3mC2b0ntN6tNrm76DqVOgvf/6cR9MauGoVkWyomfA8dnhebVJ9pWmHvx15wpb2
	IsVrfvcIOjkQRUiUSesFlabZ/hLgInWYVy9fSdIsv5oJACMMjs8Br7z/WxacFpcwCSqTQV5tppG
	qb6IY4U52SWolhOpL1xrxmiyIpfdmt7rv6owyJkwlbIC/kOqbYCMwLnTdojXzAfxVWqyHDx4JAD
	vZs/9gCRkq+P5Jbjmk814YfBuGFMOdTJ5Qqg==
X-Received: by 2002:a05:6000:4517:b0:4ac:f59:60de with SMTP id ffacd0b85a97d-4d1e909a659mr15958941f8f.18.1796672454445;
        Mon, 07 Dec 2026 11:40:54 -0800 (PST)
Received: from Mac.localdomain ([188.121.20.5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41d76sm24816049f8f.23.2026.12.07.11.40.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 11:40:54 -0800 (PST)
From: Mateusz Sikora <ms1qaz@gmail.com>
To: Johan Hovold <johan@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mateusz Sikora <ms1qaz@gmail.com>
Subject: [PATCH v2 0/3] USB: serial: ch341: fix character loss at high line speeds
Date: Mon,  7 Dec 2026 20:40:49 +0100
Message-ID: <20261207194052.24897-1-ms1qaz@gmail.com>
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
ones, 1 KiB in all, each still completing with every packet, and
unlinks the read urbs together before killing them so that closing a
port and suspending the device do not get slower. WCH's own
out-of-tree driver [2] also reads in endpoint-sized urbs, four of them.

I found this on a Raspberry Pi 4 (6.18.50) recording ESP32 boards at
921600 baud, and reproduced it on an x86 laptop (Ubuntu's 7.0 kernel),
both with the in-tree xhci-hcd, by creating and removing Docker networks
and containers in a loop; on x86 the largest gaps correspond to about
7 ms of data. Lines lost by a CH340 receiving 24-byte lines, per run
(about 220 seconds on the Pi, with two CH340 devices in each run and two
runs with 32 urbs, and 180 seconds on x86):

                    stock      16 urbs    32 urbs
  RPi 4, 921600     392, 398   -          0, 0 / 0, 0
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
without warnings, and the tests ran with the same changes applied to the
6.18 and 7.0 kernels. I can share the test firmware and scripts if that
helps.

Changes in v2
 - Unlink the read urbs before killing or poisoning them (new patch 2).
   Sashiko asked on v1 whether 32 read urbs make close and suspend
   slower [4]. They do, as each urb is cancelled and waited for in turn.
   Time in ms for a CH340, median and maximum, spent in
   usb_serial_generic_close() and, with the port open during s2idle, in
   usb_dev_suspend() (details in patch 2):

                          stock, 2 urbs  v1, 32 urbs   v2, 32 urbs
     close, xHCI (Intel)  0.46  0.61     4.7   7.1     1.1   2.2
     close, EHCI (A20)    3.3   6.5      14    27      3.3   3.4
     close, OHCI (A20)    2.0   2.0      32    32      1.1   1.2
     suspend, xHCI        0.24  1.0      3.8   5.4     0.26  0.40

 - Patches 1 and 3 are unchanged.

v1: https://lore.kernel.org/all/20261206001844.14858-1-ms1qaz@gmail.com/

I used an AI assistant (Claude) to help track the problem down and to
draft the patches and descriptions. I've reviewed and tested them
myself.

[1] https://lore.kernel.org/all/20210824121926.19311-1-johan@kernel.org/
[2] https://github.com/WCHSoftGroup/ch341ser_linux
[3] https://lore.kernel.org/all/CA+ycdsQ-k3ZnN9t9x4AeVRPgmT2eFWkOzHVChbaPY0ogJEcO6A@mail.gmail.com/
[4] https://lore.kernel.org/all/20261206001844.14858-3-ms1qaz@gmail.com/T/#u

Mateusz

Mateusz Sikora (3):
  USB: serial: allow drivers to use more read urbs
  USB: serial: unlink read urbs before killing them
  USB: serial: ch341: use more read urbs

 drivers/usb/serial/ch341.c      |  1 +
 drivers/usb/serial/generic.c    |  3 +++
 drivers/usb/serial/usb-serial.c | 16 +++++++++++++++-
 include/linux/usb/serial.h      | 10 ++++++++--
 4 files changed, 27 insertions(+), 3 deletions(-)

-- 
2.54.0 (Apple Git-157)

