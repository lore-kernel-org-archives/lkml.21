Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531714;
	b=UsB/uD71p7rDsU8Nyt1fFfLEyRVhCSChuVWyryVEQCbTdRD6ODsB17YNtLs5WB9r33wu
	 CJr0HIq9dYqDVxm1jjwk7NxWilcYXga33bnn3Eep4VXH53NOd68SfNeFZYycwHsGOn0Yd
	 kfiRbzQsihvpbnntQLHDKbSW07icJ01P5k46j3lNCqAs0M5OCFrUMM598ymILpc1Qhak3
	 /tsZjbBKqRjYgB0jcnfrwFkppmhL9KafZ0IVRVKVlRKpk1mlpAE00E1Ueaewz3MVolypr
	 O+cKU1f8vaOHVq0hE5jY2mbybiWLDlbV7S0zvU9HzfU78dflqPlKMjpc+nK2hDtz0GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531714;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=4pTDWh3E1Smi3xj6o0cJU3Y0CF++nW/jcV+acF8Dv6Q=;
	b=32zFrD8KH79aJU7ghSJD0yzagM2GphfxodTMTcdt0LFK/2q42qtdsTZFknRM1f8BK6F1
	 SSbYcGVsm4zVaY42HguKAs4guDmQdwHF1cL8Nd7fht/ZvAmuAJ8n746g7Ow4bHumybe5S
	 9LESP3H6C97T46Y/YrPmdVSWb8+VHOpEN/gX8Sj4i1SpoPC6ipr/jz3KfISE5EbfTl0hK
	 R2LoeDua+6aNAETWwmKZTw1MtiX/mab9IzbqkxsE7rHyYoPj6h3S+j8yjBmzGJHtnLz5O
	 gNEM1soYFV+cXC8Uv2RgnUhmcDhSNRQ/Xg7N707mXnSY6hkzzRJs7BJBABopB7Yh9xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nEkrxu9p;
	arc=none smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AEC9606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:21:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AEC9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nEkrxu9p
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-4d113bb814eso826741fac.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:21:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531712; x=1798136512; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4pTDWh3E1Smi3xj6o0cJU3Y0CF++nW/jcV+acF8Dv6Q=;
        b=nEkrxu9pMYtHKbjhQPKHtHzzRQW4ee6BOYYUqVgt96wANvz0npcWv5aoX8+QlL+00f
         i2eEyUigLTvCIrY9IxDbCVcrf1dSWvA57asoQaZOl02ur+XW93UptY5foj3Hkf8D6AVh
         2Xx6ac2snp/C8DM1l5EH79mgmOV6g6vdDZqkkQLRjrR/eNets1XQaE0yFjkmNck0JIhy
         hbTZWjXp6J8ALgcB5NYfptJFzpKV85qJzLj2NDBxMFwbqFscb6YMizVgbly16+qqazon
         3mf3FFrYzmgODmZwBjeGDw+pUzUaV5RJDFgFXXRYSbwlDrmSJ/NA6NuZZxsMkWn45ZOR
         N+Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531712; x=1798136512;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4pTDWh3E1Smi3xj6o0cJU3Y0CF++nW/jcV+acF8Dv6Q=;
        b=cGrHhWkV4mbe5cLLk4Mkxcu/lVt2TaEKfNmEnEw0C3i/TQ0j7rz275KxmNlU53WsqE
         Wo9sHOxCFxyZdwb6t2ywWa3PHuwuHr+8xG+2mHwHUPpEBHQbWzjf1poSKheG5HBeABXn
         08nGSX0VxCdeob4iFkZzqvu14XIwkuq1IJbFbuCkSUutejE8wYLZ+fAoi3SSLd1JtHOr
         Ke+5lLOTzL+g8avcjS/KqIf9b6Sx+73ksYpHlJUpJxbMrQ86DQCIeexqco3EGTNsO8md
         JZXWKSw+DyVkZQmg0o8SoOB9tJivrhAdTH7zjIiBs0Sd6Z2GqFFcXk8QRBdAaHgIOzBX
         b26w==
X-Forwarded-Encrypted: i=1; AL+hErH/F7xJW2pOmHonBvXCVH1j4e7IexjclpsHeTafwha8VMRZeTc3jqxjKUyw3k8QIXi6YN6xmMo5A7A1WwU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIkyH5uq2uC9gyxlbSFzfdzPEvV3juWaNGVMYD1AlYjPaD4iLX
	KxmxU+r+2U1Z8HL0IpAY5D+6OEnNO29dONEZ5gJngV1TjZNTMIczeMIZ
X-Gm-Gg: AZFdTZeq9itXJ1H98pqwqr8dORtj6VXE7If/E89jBQ28n2hvHw6mgQWYR6qzlxth5MU
	H8bNGnwhvr09s5SbsGHLCt0Rxnb7064oq4h8wOdVaXH2wEBa2pIzD2yMK4oGofS7L64FngVqhNl
	YfhL8tBSq04ghX22Y1PWesSzidXOJLhAxwTj9QcKkHsG78aRYiWzUCcrWe6zBpRBf+cYouRptpp
	NLqsMcu1cK64HWlkYVceJa4E987qSqte2vorKEXeW03rB2Z6Qs09Zrg6Xw7p7K6XzIoM6RUgzH8
	eWXW/Ev2AJsJA/NweJANM4HarIxeHL+zkLyknyiFOqu08ej4leqvhmZNXZPqU823EdvXTwZB+NJ
	924zVgYVl939t6oDLC5NH5NGQ35Unsn+EAGf+up/mauaw87PG/R1DJyaLNe5t4fYlEO5ZQ8svgo
	MdlXwncDv8dP6dpisCoR2SFCG574k1bW/al5nOwp9+ix/Bcc1d5M2JbIKmRn87BckXwblpfkBt9
	ZTE9SUMqY5C9j6BMQ3k32i5DPEa6Pan50Q9NMki/hbms9E4iO3B/ByhT9jNqhsrh5fBwHu+jFUR
	z3YCKutB5bYzGnozBH1Xcc6V1BmqusgH43Z0lYk7yrk1q1zzHHp2RY4ly596x4YISUpzl0abX57
	qcy4F/tKN4tAdUUjYfhkcYLkQhWPt0ddr4LMsIJN6ol4I+qF/fcf4vGDmySh1imEmTPse31dUIf
	qSspRVYkCnVa6BsGRxs2mJg+Mr7YE1yw4HoZJ3Iw6UyBwfttomh1xGVQMqyybWHz+jcbbLXnyDH
	7GC
X-Received: by 2002:a05:6871:70c:b0:4b6:e043:589a with SMTP id 586e51a60fabf-50b4c829ff1mr2604725fac.1.1797531712385;
        Thu, 17 Dec 2026 10:21:52 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b00782f0sm8250627fac.0.2026.12.17.10.21.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:21:52 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v3 0/4] serial: 8250: finish DMA and RS-485 shutdown fixes
Date: Thu, 17 Dec 2026 11:21:40 -0700
Message-Id: <20261217-submit-serial-8250-fixes-v1-v3-0-a80192238cd4@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WPS26EMBBEr4K8jjE2YQisco8oC3/apjP8Yhs0o
 xF3j4FZZBUpUkutUle/Uj1IAI8QSJs9iIcVA05jEuVLRnQnRwcUTdJEFOLCBX+lYVEDRrq/yZ6
 +iaqgFm8Q6Mppc5G1LmtlGwskEWYPxy0BPj5Pnd6/QMcd+XR4+F5SbDxtRMkANHqANutinEPLm
 MOYX8GP0OeTd2xeFAt6YD2Oy42dh93DnAd37ViM9zzJLG2aqBFHR/b0DkOc/P2ouvIj7Nmq+rN
 VmoKWyuhGGisqyd/dILHP9TQc3FX8gyUSy6iS18pYI2zzm7Vt2w+cNPWskAEAAA==
X-Change-ID: 20261214-submit-serial-8250-fixes-v1-96a7c37bf9fe
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 John Keeping <jkeeping@inmusicbrands.com>, 
 "Matwey V. Kornilov" <matwey@sai.msu.ru>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Tony Lindgren <tony@atomide.com>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Raul E Rangel <rrangel@chromium.org>
X-Mailer: b4 0.17-dev

The remaining patches address shutdown races in 8250 DMA and software
RS-485. A DMA completion must not restart a closing port or deliver
data from a terminated receive buffer. RS-485 must retain transmit
direction until DMA and the UART have stopped, reject unsafe live mode
changes, and release the transmit runtime-PM reference on close.
A termios change must also wait for an unpaused DMA cancellation before
programming the DesignWare divisor.

Eleven patches from v2 are now in tty-testing. This revision groups
the four remaining DMA and RS-485 shutdown fixes.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v3:
- Rebase onto tty-testing and resend only the four outstanding DMA
  and RS-485 patches.
- Flush receive DMA before releasing it on shutdown and clear the
  running flag before a late callback can consume terminated data.
- Wait for an unpaused TX DMA cancellation before applying termios
  changes so a DesignWare divisor update is not silently skipped.
- Keep the existing console GPIO behavior where sleeping writes
  cannot be fenced against atomic console output.
- Link to v2: https://patch.msgid.link/20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com

Changes in v2:
- Keep DesignWare UARTs in loopback through divisor programming and
  LCR restore. Pause DMA across the bank switch and avoid clearing
  the FIFOs when the UART is idle.
- Use the TXEN workaround for the final TX interrupt after DMA
  completion, cancellation or a delayed start.
- Check both THRE and TEMT before live RS-485 changes. Update GPIOs
  under the port lock when possible and reject changes that would
  need sleeping GPIO writes on a console.
- Cap the shutdown drain at one second and avoid repeating the
  serial core drain on suspend. Preserve the post-send delay.
- Link to v1: https://patch.msgid.link/20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com

Changes since the separate submissions:
- Clear stale divisor callbacks on removal and direct replacement.
- Pick up Leo's Tested-by for the DesignWare divisor fix. Try DLAB
  first on fractional ports, retry the full update on BUSY and
  preserve the console's interrupt mask.
- Split RX trigger cleanup on removal from replacement on registration.
- Keep a full aligned RZ/N1 buffer in one DMA block and synchronize
  the buffer and arm the UART before submitting the descriptor.
- Account for completed TX DMA blocks during shutdown on both generic
  8250 and OMAP so resume does not retransmit them. Preserve RX data
  from completed transfers and paused timeout flushes, and serialize
  the final OMAP RX flush with its callback. Let an in-flight MediaTek
  RX callback finish copying data without submitting another transfer.
- Separate OMAP removal, RS-485 timer expiry, DMA flushes and live
  configuration changes from the TX runtime PM fix.
- Mask THRI and clear pending DMA retries when blocking TX at shutdown.
  Honor the RS-485 post-send delay even when shutdown precedes the
  final TX interrupt. Keep the original deadline if already armed.
- Consume the RS-485 start timer before synchronous TX and ignore
  stale callbacks when either timer has been rearmed.

Previous submissions and their revision histories:

DMA shutdown (v2)
https://lore.kernel.org/r/20261204-submit-serial-8250-dma-shutdown-v1-v2-1-ebc7ee4852f1@gmail.com/

Changes in v2:
- Rebase on current tty-next for resubmission.
- Link to v1: https://patch.msgid.link/20261021-submit-serial-8250-dma-shutdown-v1-v1-1-3d3ce383c614@gmail.com

TX runtime PM (v4)
https://lore.kernel.org/r/20261213-submit-serial-8250-tx-pm-shutdown-v1-v4-1-5047034d69be@gmail.com/

Changes in v4:
- Restore the RS-485 idle direction after masking IRQs and releasing DMA,
  before the final FIFO reset.
- Stop late TX interrupts and DMA callbacks from refilling the transmitter.
- Link to v3: https://patch.msgid.link/20261210-submit-serial-8250-tx-pm-shutdown-v1-v3-1-4b7771301ee2@gmail.com

Changes in v3:
- Drain software RS-485 timers before generic or OMAP shutdown.
- Serialize the final TX PM put with CTS changes and allow TX on reopen.
- Link to v2: https://patch.msgid.link/20261204-submit-serial-8250-tx-pm-shutdown-v1-v2-1-f32936284ef7@gmail.com

Changes in v2:
- Rebase on current tty-next for resubmission.
- Link to v1: https://patch.msgid.link/20261022-submit-serial-8250-tx-pm-shutdown-v1-v1-1-0e894afa3bb8@gmail.com

---
James Hilliard (4):
      serial: 8250: prevent DMA callbacks from restarting a closing port
      serial: 8250: keep RS-485 direction through TX DMA completion and flush
      serial: 8250: serialize live RS-485 changes with transmission
      serial: 8250: release the transmit PM reference on shutdown

 drivers/tty/serial/8250/8250.h      |  85 +++++++++++-
 drivers/tty/serial/8250/8250_core.c |   9 +-
 drivers/tty/serial/8250/8250_dma.c  |  88 +++++++++---
 drivers/tty/serial/8250/8250_dw.c   |   5 +
 drivers/tty/serial/8250/8250_mtk.c  |   3 +-
 drivers/tty/serial/8250/8250_omap.c | 107 +++++++++------
 drivers/tty/serial/8250/8250_port.c | 257 ++++++++++++++++++++++++++++++------
 drivers/tty/serial/serial_core.c    |  90 ++++++++++---
 include/linux/serial_8250.h         |   1 +
 include/linux/serial_core.h         |   4 +
 10 files changed, 523 insertions(+), 126 deletions(-)
---
base-commit: f10f7fa12987c3a386076e23c3b85a1ded49de40
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-testing
change-id: 20261214-submit-serial-8250-fixes-v1-96a7c37bf9fe

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

