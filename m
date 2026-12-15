Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321644;
	b=GhdyGmwq10QUHK5fnk0UiGfBqt2BXgqh+Y2OJ1vzpE8/ltBxSdEqnSL7gIPy1cn/hjzP
	 cL7avIaJFZABLrheEpbJmbSV1i5FVtnX1VJLB7vhU4iiaLdlZd84fUoASKqgu8cbv3jgL
	 QF++E0CM1zGSwCzkMz/QSxnp67OP8vt4q7Wyn0pbrPd9XrPcYwGt7ilxQc6Si/Ik8BBGf
	 NC1nu2+Mq34lUzbPpv5/lgI5KgAKWNm3Qp/EkW3wBL8T1Egxaao9QenlhZjX1tT0kPqu2
	 pNQO+Md9A1V6RUu+XQHvNpk5+u41n/g9X+aAf6yE3g9cWYdavVW6ZZERBU5cSapSwEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=jJL2dJyxmmQhJO8TBs0t5x3r4WD40aXDzg7HIfeHVdc=;
	b=d71beGxnSVuFz7orz72jOGIi/mIns9SswPfhVDkyOPtPGk1TxWg/+Fs3qxbpznM8AS8s
	 QyQmY/kqQStKbiE5n/o7FyKCmxHlOG7x/0PCRn86YHhJFOQF/XxWOaLCuiC/sXXC7JNP4
	 crQszIEIeabPkDxtyFEZ7VBSUR54WFSwNOS2d74VMriFIwcUAKjn+BP9nSvxn7c/rRva1
	 L1guL9T7H6DE1XX4B0IigeKJxQ/PPnIxM9qUBxwTz8E782rRajaMpCW+o+kZztJMc9Nfl
	 lVcSLyKOgod0aWcovbXjcG8QaEZWzhWzWKpY9HqKiDN4+N8+FlfnWZlAqmTsw4nOLtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zehajRsi;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E7F1606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:00:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E7F1606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zehajRsi
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-717080a2d50so331744eaf.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:00:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797321643; x=1797926443; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jJL2dJyxmmQhJO8TBs0t5x3r4WD40aXDzg7HIfeHVdc=;
        b=zehajRsiB+j5ri6JSN9oaVTQIzRxbw7BHEvtdAJJbXmS4QoI6UQFICV+XjKy3DFsKS
         a8pz8ju14mtBJ8qwmu5NrJBmh8quHcxrhikML/e3q2JNFgSAcuzbvcI07KVouTVtOiPn
         Hg5Rbu6FZPII4p2C4XeiLb06+W2z/zQ5okEzc5zyml4ObXt4V03pVuED1zTkvckBlxLy
         tYsw+h5KoAOFcJtU9gCgfC2YeEyOu2orui//Kymf5EdN2iebHNQazywh7dWCPurkcNyV
         8iQ/Hx8mus4hFdxR7U6qnC/fD+XrdsecKFy0zXFi6hF8sZTO/N2xACsGUE+I9//PJw2I
         dl1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321643; x=1797926443;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jJL2dJyxmmQhJO8TBs0t5x3r4WD40aXDzg7HIfeHVdc=;
        b=ufGF1pP7DYiCir3lblgMAOckg1LmZW/X2FiY2PE1wusKFwMPErZRjmkQtKRn6Ki8xV
         Uhc/kGfzIoa9269jNNVI6fZxZsFwarW1ahEtFFqvpRechTU/VCn3u5KCVPNnkWhT8ypq
         ygjLMxi4iRUJlWPFFXYHTpcedN1xuhzzpNXKwamoRR4mxJa7bWO3Hf+JKOgBa4sfjUc9
         u+pStNC9c1qyh4YKoOaO4NlVeZb+ke9/EswGkUGicrkxl4+BrtplBg0TD6xHMzCXrPvJ
         5OsOlNAYmu2rSBDNXBBBf/I9sO+4+/WZfE18bJSvDOK1AnPMAcigLIkYWcKr8VIiEQZT
         7msA==
X-Forwarded-Encrypted: i=1; AL+hErFB1Yd2Eo87b9ObczC4ie9Y9+7Tk5yUTZH7io9qZY303jSMvEQqufcrrUUURnTW8sEFAVDz7p/TpLLCuXY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9hEsXGaxxsiy9DS6GaZoZpt6Km2TAZRSZgGTJI5FF85LDEWUlD
	POJDXgt07wAjKNZyQRQaNA1gukJWSsKxWwK3VjU4etfnK6zW5Cdbr9Z6
X-Gm-Gg: AZFdTZcNJwKBPBnMHrGeijxtj+SUg2R34DnkePnUFlGJtTsv4jGbrTWzyrugUpI/7eX
	Cm6TGnit9VX9unFjm6CWuE0nF0VdvrKW1+1tOK1MOHMY7l0JPwzSg0tDvz14mUXXD5ZulQWzzaJ
	kfIXigWeJCPFNxZyexktPkUoSWV/eMHADZ8xg0B/W5tfJ9+dC197CltNdksTKz084KBBqA+tm3C
	S+eAm9mXKhpcRmqIvKSQ8DACggZ3PTZY2p9OUt626e/v5jFHcn68OwhVitwTTx/Yt8v+tPBcsGY
	MgDA+VdcE3DYJm7q7ad0k8iWtwPm6rOwkrt1yWv7ZaGaispPn5kYkeYc00tEdgrPpIyoqGMdjJ4
	FTdlbeiyla9naZ2/c8ob/6ZLHHc42YcHiX0iGSM+KE7Lvq7zrLVXmpVozHcCRnH0tGjKFGZogoM
	7sakkWdOUkn/TDRKna+3mgrBPE5Umk15ViEZtnHNvsKb88sJRHBdX4lbUI2+MB6U69KGJeYW3qf
	HVRusM7sF9yEFYSfeG4UnPDSLzMMYL1sZz8ZToATP7nNX9+SgzySj6P47UViQMQn6O+fkeDpbmb
	ISrolY2q61mkHnJx81+O7GYWdlRwi1IQv6DDwa15/XHgqZVUReaak29Lipn5IUuOrekm8/eBS9q
	+Gyw0tT9CnqCLJe0C/Zx0LxgPPXuuPRLLaEaYXI555txykUybb4/+aB9Wd4GZdGJcnfxENii6kB
	f43ywPhE2sl1xXeMRMAanoXS8sUvW9O/J0z0/pc5AqkibZpi9Z/c2J9VRhPd6/valW/Qe2IZR27
	q7i
X-Received: by 2002:a05:6820:e007:b0:71b:911c:9d6c with SMTP id 006d021491bc7-71c623939d9mr6294220eaf.26.1797321642661;
        Tue, 15 Dec 2026 00:00:42 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa2d0271sm1076671eaf.9.2026.12.15.00.00.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:00:42 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH 00/16] serial: 8250: fix port reuse, runtime PM and DMA
 handling
Date: Tue, 15 Dec 2026 01:00:25 -0700
Message-Id: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2NQQ6CMBBFr0K6dqiggnAVw6LFoVSgYDslGMLdL
 eJq8vLf/7Myh1ajY2W0Mouzdno0AZJTxOpWGIWgn4FZek6zJE2u4LwcNMFeEz3c09sZGr2ggzm
 BIhN5fcllUzTIwsJk8ZeFgUd1cKi/sKZ98m9YfPvwlg6NSeEQyCKWUUs0uZJzpSnu0Brs49EqP
 nnJXT3wXhu/8CPYHa4sqq7lRJ84YBQuGFyIVdv2BWUsT6zoAAAA
X-Change-ID: 20261214-submit-serial-8250-fixes-v1-96a7c37bf9fe
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Jisheng Zhang <jszhang@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, stable@vger.kernel.org, 
 Leo Yu-Chi Liang <leo.liang@sifive.com>, 
 Raul E Rangel <rrangel@chromium.org>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Crescent Hsieh <crescentcy.hsieh@moxa.com>, 
 "Chuah, Kim Tatt" <kim.tatt.chuah@intel.com>, Vinod Koul <vkoul@kernel.org>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Ferry Toth <ftoth@exalondelft.nl>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Tony Lindgren <tony@atomide.com>, "Matwey V. Kornilov" <matwey@sai.msu.ru>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 John Keeping <jkeeping@inmusicbrands.com>
X-Mailer: b4 0.17-dev

This series combines eight previously posted 8250 submissions and
applies directly to tty-next.

Patches 1-5 prevent a reused port from calling the previous driver's
divisor or RX trigger handlers and fix baud rate changes on busy
DesignWare UARTs.

Patches 6-8 serialize Intel MID receive timeouts with DMA completion,
account for dropped input and fall back to PIO if DMA setup fails.

Patches 9-10 program the Renesas RZ/N1 UART with the length of the
current DMA block, including when the transmit buffer wraps.

Patch 11 accounts for completed transfers and stops DMA callbacks
from restarting a closing port. Patch 12 lets serial core shut down
OMAP ports on removal so shutdown cannot race the first open.

Patches 13-15 keep software RS-485 direction changes in sync with
the transmitter across timer expiry, DMA flushes and live changes
to the port configuration.

Patch 16 blocks late TX starts during shutdown, honors the RS-485
post-send delay and releases the transmit runtime PM reference.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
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

1. DesignWare fractional divisor (v5)
https://lore.kernel.org/r/20261204-submit-serial-8250-dw-divisor-v1-v5-1-722389dea6aa@gmail.com/

Changes in v5:
- Rebase on current tty-next for resubmission.
- Add Andy's Reviewed-by.
- Link to v4: https://patch.msgid.link/20261027-submit-serial-8250-dw-divisor-v1-v4-1-41714a75e15a@gmail.com

Changes in v4:
- Leave fractional-divisor calculator selection in dwlib, removing the
  platform driver's DLF capability check and getter assignment.
- Preserve dwlib's existing getter callback through a static wrapper
  around the shared calculator, as requested by Andy.
- Link to v3: https://patch.msgid.link/20261026-submit-serial-8250-dw-divisor-v1-v3-1-7dbd194e1f38@gmail.com

Changes in v3:
- Move the fractional-divisor support check into the shared DLF setter,
  allowing the BUSY-safe platform setter to call it directly, as requested
  by Ilpo.
- Rebase onto current tty-next.
- Link to v2: https://lore.kernel.org/r/20261024-submit-serial-8250-dw-divisor-v1-v2-1-032ca5338359@gmail.com

Changes in v2:
- Share the fractional-divisor calculation and DLF write through exported
  dwlib helpers, and use them in the platform driver as requested by Andy.
- Select the fractional calculator only when DLF is implemented, preserving
  the existing core calculation for integer-only ports.
- Link to v1: https://lore.kernel.org/r/20261023-submit-serial-8250-dw-divisor-v1-v1-1-f452d4bb1b1f@gmail.com

Previously included in the DMA cancellation series v4:
https://lore.kernel.org/r/20261023-submit-serial-8250-dma-cancel-v1-v4-0-e759de1839de@gmail.com

Changes in DMA cancellation v4:
- Keep DesignWare's BUSY-safe divisor setter after fractional-divisor
  discovery, writing DLF and DLL/DLH only after confirming DLAB.
- Link to v3: https://patch.msgid.link/20261023-submit-serial-8250-dma-cancel-v1-v3-0-d78f9e4c4932@gmail.com

2-3. RX trigger callbacks (v3)
https://lore.kernel.org/r/20261210-submit-serial-8250-rxtrig-lifetime-v1-v3-1-967a51d48f23@gmail.com/

Changes in v3:
- Rebase on tty-next after c7f84eab214a, keeping its GPIO cleanup
  before clearing the RX trigger callbacks.
- Link to v2: https://patch.msgid.link/20261204-submit-serial-8250-rxtrig-lifetime-v1-v2-1-86264f63cefa@gmail.com

Changes in v2:
- Rebase on current tty-next for resubmission.
- Explain why access through sysfs does not require an open port.
- Link to v1: https://patch.msgid.link/20261024-submit-serial-8250-rxtrig-lifetime-v1-v1-1-731b78d5003d@gmail.com

4. Intel MID receive timeout (v2)
https://lore.kernel.org/r/20261204-submit-serial-8250-mid-rx-lock-v1-v2-1-7c773895f58d@gmail.com/

Previously included in the DMA cancellation series v4:
https://lore.kernel.org/r/20261023-submit-serial-8250-dma-cancel-v1-v4-0-e759de1839de@gmail.com
---
Changes in v2:
- Rebase on current tty-next for resubmission.
- Link to v1: https://patch.msgid.link/20261024-submit-serial-8250-mid-rx-lock-v1-v1-1-2b9afdf869d7@gmail.com

5. RX DMA accounting (v2)
https://lore.kernel.org/r/20261204-submit-serial-8250-dma-rx-accounting-v1-v2-1-f84eb4abbb2d@gmail.com/

Changes in v2:
- Rebase on current tty-next for resubmission.
- Link to v1: https://patch.msgid.link/20261021-submit-serial-8250-dma-rx-accounting-v1-v1-1-c11795914ab4@gmail.com

6. DMA channel configuration (v2)
https://lore.kernel.org/r/20261204-submit-serial-8250-dma-config-errors-v1-v2-1-fbfbd59a41bc@gmail.com/

Changes in v2:
- Rebase on current tty-next for resubmission.
- Link to v1: https://patch.msgid.link/20261021-submit-serial-8250-dma-config-errors-v1-v1-1-c067587d1ef2@gmail.com

7-8. TX DMA length and flow control (v5)
https://lore.kernel.org/r/20261213-submit-serial-8250-dma-tx-length-v1-v5-0-954aa7c4fabf@gmail.com/

Changes in v5:
- Point patch 2’s Fixes tag at the change that first submitted both FIFO
  segments in one TX DMA descriptor.
- Link to v4: https://patch.msgid.link/20261210-submit-serial-8250-dma-tx-length-v1-v4-0-e955a693166c@gmail.com

Changes in v4:
- Keep the reviewed length-ordering fix as patch 1.
- Limit peripheral-controlled TX to one contiguous block per handshake.
- Link to v3: https://patch.msgid.link/20261204-submit-serial-8250-dma-tx-length-v1-v3-1-7a6250992bd6@gmail.com

Changes in v3:
- Rebase on current tty-next for resubmission.
- Add Miquel's Reviewed-by.
- Link to v2: https://patch.msgid.link/20261023-submit-serial-8250-dma-tx-length-v1-v2-1-c3106ef4d2df@gmail.com

Changes in v2:
- Correct the Fixes tag to the kfifo conversion, as pointed out by
  Miquel Raynal.
- Add Cc: stable@vger.kernel.org.
- Link to v1: https://patch.msgid.link/20261022-submit-serial-8250-dma-tx-length-v1-v1-1-18cecc89a099@gmail.com

9. DMA shutdown (v2)
https://lore.kernel.org/r/20261204-submit-serial-8250-dma-shutdown-v1-v2-1-ebc7ee4852f1@gmail.com/

Changes in v2:
- Rebase on current tty-next for resubmission.
- Link to v1: https://patch.msgid.link/20261021-submit-serial-8250-dma-shutdown-v1-v1-1-3d3ce383c614@gmail.com

10. TX runtime PM (v4)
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
James Hilliard (16):
      serial: 8250: clear divisor callbacks when removing a port
      serial: 8250: replace both divisor callbacks on registration
      serial: 8250_dw: preserve BUSY-safe fractional divisor programming
      serial: 8250: clear RX trigger callbacks when removing a port
      serial: 8250: replace both RX trigger callbacks on registration
      serial: 8250_mid: lock RX DMA timeout flushing
      serial: 8250: account for partial receive DMA delivery to TTY
      serial: 8250: check DMA channel configuration errors
      serial: 8250: calculate TX length before preparing DMA flow control
      serial: 8250: limit peripheral-controlled TX DMA to one block
      serial: 8250: prevent DMA callbacks from restarting a closing port
      serial: 8250_omap: let serial core shut down the port on removal
      serial: 8250: ignore stale RS-485 timer expiries
      serial: 8250: keep RS-485 direction through TX DMA completion and flush
      serial: 8250: serialize live RS-485 changes with transmission
      serial: 8250: release the transmit PM reference on shutdown

 drivers/tty/serial/8250/8250.h       |  75 ++++++++++-
 drivers/tty/serial/8250/8250_core.c  |  26 ++--
 drivers/tty/serial/8250/8250_dma.c   | 101 ++++++++++----
 drivers/tty/serial/8250/8250_dw.c    |  98 +++++++++-----
 drivers/tty/serial/8250/8250_dwlib.c |  13 +-
 drivers/tty/serial/8250/8250_dwlib.h |   1 +
 drivers/tty/serial/8250/8250_mid.c   |   6 +-
 drivers/tty/serial/8250/8250_mtk.c   |   3 +-
 drivers/tty/serial/8250/8250_omap.c  | 112 ++++++++++------
 drivers/tty/serial/8250/8250_port.c  | 249 ++++++++++++++++++++++++++++-------
 drivers/tty/serial/serial_core.c     |  72 +++++++---
 include/linux/serial_8250.h          |   1 +
 include/linux/serial_core.h          |   4 +
 13 files changed, 580 insertions(+), 181 deletions(-)
---
base-commit: c1bfad76b83cd66f588688f3bed274c497bd9677
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-next
change-id: 20261214-submit-serial-8250-fixes-v1-96a7c37bf9fe

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

