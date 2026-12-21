Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897360;
	b=QjuAT6ZatFoYwLlSaUflPQpsQv4+XPh+ImvHqVhO51SxO6hboPNlAFKnJ4T702C7GL3q
	 r6aMEjLHv1EqPUME5NZUSkjYJbK/Wx/qrePh8+z3tEahBIRRrDb23Eg5qkKDEJ0z0OG/3
	 /xAteQKG9Tp4DFUMTc80Lr1dTWS8nzwuL7DC8z7FodYW9NkMuE6NoqnmLElBpE/aTAh0W
	 V6a12YquGKb8itELYVaDKV3+Qcqc4EbFkSE+XbtTgVQiRmnA+kOgg290q3yGszs6mywDp
	 EsiuVj+6wxip+FSvlCIK48Ri9AkjwlgYKmSOrMUDqy7yMN1Kssu7F+vNK9NZJAAyLIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=AxbMwFls8H1fw5jZQcXHHmSs/yk4esfrMTpyZUthGII=;
	b=TDycXJkh/Dhm2bWR/Dz9CFRQfxbbLJITV8clkqhmMwr36A0SGwuLhXGjXrRvsbjn17RU
	 rfkUhU/XRwegf+pszYMgFZ71sEDbMJBgfWQPKzL6Xs8ADBoEU4fKtx7GhK+E6YB2Mi5dM
	 U39qQgRYrLPGa1WPkjKbIIYNavAkIaqLb0w2bZ0uR40imQ3zmM09Ac2hAJ5Xw4Ns8I1eJ
	 HotnAvM5wTc2lXqy6I6+OF3Lg+P8M8hx/lRnDXO8sfv1mm9Z/x6iJ8NfMTLMpPGIAx02P
	 RFNmn16LltkWQJKpun5hR3mzB8JIhJnLAqX8fV3aoNJZa2B+U6k9Imu7rykloeOXKOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sy0RqA5A;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8668F606A336
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 23:56:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8668F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sy0RqA5A
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c598f0c533fso46870866b.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:56:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797897359; x=1798502159; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AxbMwFls8H1fw5jZQcXHHmSs/yk4esfrMTpyZUthGII=;
        b=sy0RqA5Akd/8FJg8XxzekCqrX4iNbCgNTfEmPmTcO3hAn7/SaPSUeXlN359AMakj82
         tvisw5lOia1/Iy9AYKLQeB/dpyryAn47FdewsTSj/4zrSUWVl/6bvOepy4emkQFQrshq
         VWpBSOBomNTr7j6eQrBscypYgaiDJaYa9l273eePxwIP1BvMUf4mAbONNbJ3PIgA5PWE
         aDVyigWuQPPsnEucz+UUYBLrR7xicrbCF9jTurUoApy2WeCVBFLomilB3WRPTmLKD3WN
         t1FROLEwqcqYumw5UW+zbNYOJSYk9m6r6N+xhP345PvCeDybZG+wsfqetWOOZKquDsfx
         2Viw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797897359; x=1798502159;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AxbMwFls8H1fw5jZQcXHHmSs/yk4esfrMTpyZUthGII=;
        b=bY2A8UOpoCQ9nSn+K7aZAIijuWXvsZHUQ3Uj0qVUdyyH5Iq+VMsYkczXPPAxrWuF2C
         e87msUwpj2CYi02Nx0v2lJuo25nWJdGQOgGJ4Gml0duiKVkJW4AchC2aQI/ADBN1IvwL
         01T9BIPR/sgrACDBWos2Gepbpo1dX58AAsM6pl6JrRFC4Qm27fnwUhFIYrHSyEpP76LE
         o6FJ1HpmCdA70RdDvEXHhDqoIuXuiTb4B9TAFD/X4PL9PH3VLx29aXLGhqQ4XI+LtchL
         cKPww7PIlGLep9uN3q4n3y4HJx/dWg4ZfVfF0XuKXFR3xaPep17rwbkoc6NlyWJOv+tD
         aJGw==
X-Forwarded-Encrypted: i=1; AL+hErFEABrigVxsQOHQgxtjuvvgPDe4Fo4XtnypWDcllD0kZeyDr9Rob13oZLVslaIeOv5IbwlVonCeGz74ABY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGD6wTmf4kmI8ouAy/whYTa+WiTuWBzWtUkW3My1IXDJ7lrreDx
	4Ji1O4TRNWLXR3TcJdL1Mo8nAgBoDSbFKfjH2WYdcW6d6yvpP87qkYyg
X-Gm-Gg: AZFdTZfD4Ql6qnY3jrYg+WmgfuvxqCh7B9lyWqN/lk0c9qx7pxNmQyWONE5TRJLDbj+
	c0mEuAsjFsDievw6nzAnGwMyuUJ4pdeJ7uzR7csqaTG9VG3/3I0BpGf2en8Gv8749wdPJuJPhzo
	zvAqooa2vaNyU9wIh7357fMLCHmAFGeG3sUB9z0JvpAwj5ij3W/YUYP6LRjgIhagJJU4j98Pdgr
	BaRHwGd+AtYUKjExedcvs9HKRp+bYezTvYZarYUL4/4rzulvoIADcCSYzRLUOPM0abWm/Ujk3QR
	iJD+I+b7YMyE7Ay8sQ05GCE/fOb/W3rcPUwsUPtPKkXBmYspCA3iLyZiDd2O1yNYjXrNznp88zS
	QnuYni1QAFhZiKWbEBqBBzjRL4hpo4YyJZ6aFGjKKD0QNGYq3quO6TdpEnqE1/Qsn5pDC4Feg0f
	IXzm2AihEV+pod/pOQBNtbbn/kAHY2XEqLF4w2AU0wYx6aoOGHCdEos8aZ6SmAOk71QY1O+hYtF
	q5sSYBlgaUnCdyvnkWIiYOh27Ed2H7bA2RVYpXVB7B4/pkJBaWyry3XU6Cr5ydp0opA64GWS/Xm
	5Xj9B70A4MgPilVc6T7S8HFfd//+F+smkPWfSYdkfify5u9hsfhH+Cu6nhsCfXPtL9bkHbfsnT1
	/VUCA
X-Received: by 2002:a17:907:d94:b0:c55:90dd:4aae with SMTP id a640c23a62f3a-c59ea5fbea7mr6340466b.5.1797897358861;
        Mon, 21 Dec 2026 15:55:58 -0800 (PST)
Received: from fedora (apn-37-248-216-199.dynamic.gprs.plus.pl. [37.248.216.199])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm198800066b.81.2026.12.21.15.55.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:55:57 -0800 (PST)
From: =?UTF-8?q?Piotr=20Be=C5=9Bka?= <piotr.beska.dev@gmail.com>
To: andi.shyti@kernel.org,
	jdelvare@suse.com,
	linux-i2c@vger.kernel.org
Cc: linux@roeck-us.net,
	W_Armin@gmx.de,
	matthew.bettencourt@gmail.com,
	rafael@kernel.org,
	Shyam-sundar.S-k@amd.com,
	linux-hwmon@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Piotr=20Be=C5=9Bka?= <piotr.beska.dev@gmail.com>
Subject: [PATCH 0/1] i2c: piix4: Fix SMBus race with ACPI firmware on AMD X870/X870E
Date: Tue, 22 Dec 2026 00:55:44 +0100
Message-ID: <20261221235545.25251-1-piotr.beska.dev@gmail.com>
X-Mailer: git-send-email 2.56.1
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
Content-Transfer-Encoding: 8bit

This follows up on the "SPD5118 Intermittent MR11 Corruption During
Suspend/Resume" thread:
https://lore.kernel.org/linux-hwmon/77e8caab-18b4-4953-8b66-887d5a7b31b1@roeck-us.net/

After digging into it on my board, it turns out to be a race between
i2c-piix4 and ACPI firmware on the shared SMBus, not an spd5118 bug as
such. So far it only seems to hit boards with the discrete USB4
controller, which would explain why it's always X870/X870E.

Hardware here: ASRock X870 Steel Legend WiFi (BIOS 4.70, Ryzen 7
9800X3D, 2x32 GB DDR5, kernel 7.3.10). I traced both sides with
bpftrace.

It happened on several BIOS versions up to the current 4.70, with
kernels from 6.19 to 7.3.

AML names used below. The methods have no real names; where there is
one, it comes from the debug strings in the same AML:

  M009   CpmReadGpio
  M412   (no name) the SMBus I/O expander branch of CpmReadGpio
  M409   CpmReadSmbusByte
  M410   CpmWriteSmbusByte
  \M408  (no name) mutex taken by M409/M410

What happens:

1. During suspend, usb_suspend() wakes up the runtime-suspended USB4
   controller (to set up its wakeup), which powers up its PCIe root port.
2. That runs the port's _PS0 (\_SB.PCI0.GPP8 here) from the "DISCUSB4"
   SSDT, which is AMD's CPM reference code.
3. _PS0 checks a USB4 power GPIO. On this board that GPIO sits on an
   I/O expander at 0x22, on the same SMBus as the DIMMs (0xb00):
   M009 -> M412 -> M409.
4. If spd5118_suspend() is in the middle of a transfer at that moment,
   the AML overwrites the address/command registers under it, and
   piix4's read of MR11 returns 0xff with no error.
5. spd5118_suspend() selects page 0 with a read-modify-write that only
   touches the page bits (2:0), so 0xff becomes 0xf8. Bits 7:4 are
   reserved and don't stick, but bit 3 does, so MR11 ends up as 0x08:
   page 0 with 2-byte addressing turned on.
6. The hub keeps that mode until power is removed, so after a warm
   reboot the BIOS misreads the SPD (2 GB, 3.6 GB or 32 GB instead
   of 64 GB here).

Why nothing stops it:

- The SMBus semaphore doesn't help: piix4 and the AML grab the same bit
  (0x10 in SMBSLVCNT), so the hardware can't tell them apart.
- acpi_check_region() doesn't catch it, because the OperationRegion is
  created inside the method at run time.

The firmware already has a lock for this. Every SMBus access in that
AML goes through M409/M410, which take the root-scope mutex \M408.
It looks like part of AMD's CPM code as well: same name and same
methods on ASRock and ASUS X870(E), and in all 134 dumps with this
code in the linuxhw/ACPI collection (many vendors, older chipsets too).
So the patch makes i2c-piix4 take \M408 as well (acpi_acquire_mutex())
around each transaction.

Taking a firmware mutex by its hardcoded name isn't new: asus-ec-sensors
and cros_ec_lpc do the same, with a name per board picked by DMI. Here
the name comes from AMD's shared code rather than the board vendor, so
one name with a sanity check (M409/M410 must exist with the expected
argument counts) should do instead of a per-board list.

Results:

- stock i2c-piix4: accesses overlapped in 8 of 12 suspend cycles,
  MR11 was 0x08 after cycle 12
- with \M408: 15 of 15 cycles clean, no overlaps; piix4 had to wait
  for the firmware 10 times (~0.6 ms each), MR11 stayed 0x00

Guenter, about not loading piix4 when ACPI reserves the ports: that
would avoid this too, but it would take the SPD (and RGB etc.) buses
away on every board with this code. Since the firmware already brings
its own lock, sharing it looks like the cheaper fix.

It's not just ASRock: the same DISCUSB4 code is in ASUS X870E
firmware, and MSI X870 boot logs load the DISCUSB4 table too.
Quick check whether a board has it:

  sudo dmesg | grep DISCUSB4

Having the table doesn't mean the board is hit, though. It also depends
on whether the vendor wired the USB4 power GPIOs through an SMBus
expander (here they are, at 0x22).

Until this lands, blacklisting spd5118 avoids it. This also fits
Matthew seeing it go away with usbcore.autosuspend=-1: without USB
autosuspend the USB4 controller never has to be woken up during suspend.

Piotr Beśka (1):
  i2c: piix4: Serialize with the AMD CPM SMBus code in ACPI

 drivers/i2c/busses/i2c-piix4.c | 121 ++++++++++++++++++++++++++++++++-
 1 file changed, 119 insertions(+), 2 deletions(-)

-- 
2.43.0

