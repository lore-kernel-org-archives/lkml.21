Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798553997;
	b=AMOjRkpbEFowy2HT+gRpUiyYYLIRGzmmsE/65ZRV8H6qn/NqA4Y3rcuiMcJhs34M5zt7
	 aOG3xBp75QqAf/0uGSIm0+/COq0Gyd6tje4qtjnd4yADjTth1BqJDMB5LqX1Xaq0EWYgp
	 pLzSa4CcUhqBdEPKueC9gWB90Qm3m7FUXsIarXPQgh8NE4F3mGjaMmdxlFuLQp5j6vhur
	 pNaf+LKrUMsS79rDvl8QFEfw0JdyiwdU7nrLnmOMCe1TfjlSkIASRZpA+vL9SAhFAzcUx
	 6T7IKKzO+xowIxAtTkFzQ2AwF6lVAUlyHTwjx9qFDXA+29aILNuQ00GjBkmxmRL/PVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798553997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MP5V2FJmIK4ByFNyXCSb7OrgM4bnXgqlZ0eLcBalIm8=;
	b=TsS7NA0e3zVvIZCWGw8CazPuP5K4bcTJVBMy41Q5Vw2bsvi8Xs56eD6xqWCQOqGW7ab4
	 U4TZNu2mw1hHtnBI5pWQR8wxTZqTVYnFUIqsqI8TV2STqNWccyXmvbcef56BfIbBHieBm
	 780F2zUDIaqTmLIypPZWXZ6dOzED6BWfCBB8RHJAzNtCLBqDB9cBexfzP6hiGV7rJlfjJ
	 yWrc5f/pw3B+rbD8Qf+xYEBgsLAuQFN2Dpo/9tB6wck3nV0xK+U+ZvCHiMbAndVlwn8nX
	 I4aV+2NgSEjJVODjjcclCH7XADOOy6nTbfnPZt7tqEqJMDSQaAjjQC/jbTWR7UZvE8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PM1pXboI;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 201EF606A682
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 14:19:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 201EF606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PM1pXboI
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd84544573so41783945e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 06:19:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798553995; x=1799158795; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MP5V2FJmIK4ByFNyXCSb7OrgM4bnXgqlZ0eLcBalIm8=;
        b=PM1pXboIHON/aqjWmpASKn3d7VCw46ZeFoxnyDBBpzBevXfCx2b68BXxU4O8NzOPXE
         rEhMIgy91KMU3noARZVc/aQfm0IE0np4V4g3uhJ4Ex4IKB1b4BDcMbcchsN9vXy0Mir5
         iS1f7MB+bexL3a4v3CzK5Y5d+SY9SVhH1F1u+48D7aFTABO9cauEFrAcR6UMY0mCridh
         Vu99p7XdUM1DgxgheioJGg+sX/OI11FqYI01hvxEoilp51/W8on2jl7hPyFLfRyh+C9f
         eYmWjp8vthRoHOohhJ1P8Yrgth/67SbfOz83xH3ov9Y/+NXO3wdRJAmySCUZhV6f+x7B
         7dfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798553995; x=1799158795;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MP5V2FJmIK4ByFNyXCSb7OrgM4bnXgqlZ0eLcBalIm8=;
        b=d5cr6IdoE9i1raoAFl3FZr9M0PCG5uDS0ZwNuXbCAMMyNq+FIcElHFVLa9HQtQi0V/
         36paqFbTkop7ZcgkiLiaDqVNaMvHXkNzsA+LlrNNLiJItWzvnfZCfIZRGOc9Aim6e1jQ
         ainlDXGNdHiL8fCxxrrXFlN8LDaHg3mCfTBhzsbqjOqjXGER8kHDtWNO1jY6OFF8ui84
         WxEHA2rwRoncMMXXmd46DdPy1bOy7svPMyOy7AM41EkS5e+Mr75X4xvhGucTIJT+cbP6
         YyrQbKCdoWLhTTK5PziGGQk1WE9rHpDA/D0yLxdlVrVu69M2FXwV9716kN7HZirE2CiC
         YaEQ==
X-Forwarded-Encrypted: i=1; AL+hErERWXJ0bJ6YX+ErZMa59clqAy9TmpEayJF9fdXQU1+mBSiy2rKYPZ8vwB/QYs/1+d9jG3IdZikbnf3foSk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuO2/LL6OOuheO5+OLrtNqBtp4zqxPUK9J0+Y9rGe2xSbAzhET
	AL6FaPvLsNHLGrgGFkbj3FG5RijdaxazgnmqD4v41XVDJi4xJeOJp4yl
X-Gm-Gg: AZFdTZdC3Eg+Q2uRjcEZi2ChnD1VQgoLemZL0iMOFXfyhpeJGNiOGPo0uei6BHYfKZV
	ehDTZtiZhKJMzibmYeW2Kndoz5m9plSXyieDN58euinQ/Csc+PdLuv7zi9MprQScy3Jqt683t2u
	4Gh4uHTAkYu2ELb9ATr83XMV4SVQrhE6xEqI/dzljTKeR86vTQ86+YLVDPLbQoybYE1JpS7Qh8P
	vxcWhcz/UpfVhfCBpG5sJYfFhkd6livLrJiNn0Rlh1cdC9VuS3Q4F9jN3xOPKPWSmuSqsNKJfT/
	uEu6rNoVwRHQoGVUa51RBZSWoRqjj+zkRDy5RzypV2p2w+tKLzTxhO/S3VlRoXHZ3E6bgtd/FBq
	OnV0S6L2VjW1Y5fB2DPMYyt9EcZWouf5ofO1sLzJH6XuT+3+Id4cnjLluWaMiod8IZlRvZEIEXE
	XdMdtfm24qNddD0tLSCckpSOXzJPgIY4Q4HzziKB03wSzjZgY3nYK/VsHbas96vzzZvlupErtNz
	uBlv6r5mL2MVEtFZ3l1OumkZls4/ZcSksdMUcw4KQpRjMV8SK1fOscBabJOgJuuSZarcD5HiKDx
	U8FeQfYHDLl8hJTadw4/8VoocF5WA6GgvePPHYIvLGypwiBL6mOdlfOTN/zy2V6/LS5qmZPigvS
	eXdKOZai8gYYQDyWzmux/TaJocy0xTTbE6n5053TxPLBSLzZDMoTpda7Oydj4EtqEpsoTEVBw4p
	O8/ckb0WjYjrMeFvbXirwgn0ob9PnwuSFp88J9
X-Received: by 2002:a05:600d:8492:b0:4bd:cccd:44f with SMTP id 5b1f17b1804b1-4bdcf8b8a7amr241635915e9.28.1798553995242;
        Tue, 29 Dec 2026 06:19:55 -0800 (PST)
Received: from MYL150-3871.blob.core.windows.net (57.11.28.93.rev.sfr.net. [93.28.11.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5171sm953391565e9.2.2026.12.29.06.19.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:19:54 -0800 (PST)
From: Nicolas Thibert <nithibert@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Heiko Schocher <hs@denx.de>,
	stable@vger.kernel.org,
	Michael Uray <code@uray.io>
Subject: [PATCH v5 0/2] serial: 8250_of: set UART_CAP_NOTEMT for the RS485 emulation
Date: Tue, 29 Dec 2026 15:19:44 +0100
Message-Id: <20261229141946.941129-1-nithibert@gmail.com>
X-Mailer: git-send-email 2.34.1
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

8250_of uses the software RS485 emulation, but a 16550 has no interrupt
on TEMT, so the RS485 direction line can stay asserted after a
transmission. Patch 2 sets UART_CAP_NOTEMT, as 8250_dw does.

v4 set the flag from the rs485_config callback, which writes
up->capabilities on a live port on every TIOCSRS485, while
serial8250_rpm_get() reads it without the port lock (from the em485 stop
timer, for example): a data race reported by the Sashiko review. v5 sets
the flag in the probe, before the port is registered. To keep the port
type defaults (UART_CAP_FIFO on a 16550A without a fifo-size property),
patch 1 adds a helper that returns them.

Michael Uray tested v4 on another QCA9531 board [1] and tried a
probe-time variant that sets UART_CAP_FIFO | UART_CAP_NOTEMT for
PORT_16550A. v5 follows the same idea for every port type handled by
8250_of, through the helper. As the code changed, I did not carry his
Tested-by.

Michael also saw 2 missed 180 ms deadlines out of 300 when a console
shared the UART, with one write plus tcdrain() taking 256 ms. I could not
reproduce it with the console on ttynull: 15000 requests out of 15000 at
9600 8N1 were answered within 180 ms, the longest write plus tcdrain()
took 31 ms, and the direction GPIO was low after every transaction.

v5:
- Set UART_CAP_NOTEMT in the probe, before the port is registered,
  instead of from the rs485_config callback, which changed the
  capabilities of a live port (reported by the Sashiko review).
- Add serial8250_type_capabilities() to start from the port type
  defaults when the device tree set no capability.
- TIOCSERCONFIG resets the capabilities, as it already does for
  UART_CAP_FIFO and UART_CAP_AFE set from the device tree.

v4: https://lore.kernel.org/r/20261208152059.1280771-1-nithibert@gmail.com
v3: https://lore.kernel.org/r/20261207155924.1192573-1-nithibert@gmail.com
v2: https://lore.kernel.org/r/20261202111032.981532-1-nithibert@gmail.com

[1] https://lore.kernel.org/r/20261220212704.5dc4517e43a9@uray.io

Nicolas Thibert (2):
  serial: 8250: add serial8250_type_capabilities()
  serial: 8250_of: set UART_CAP_NOTEMT for the RS485 emulation

 drivers/tty/serial/8250/8250.h      |  1 +
 drivers/tty/serial/8250/8250_of.c   | 10 ++++++++++
 drivers/tty/serial/8250/8250_port.c | 17 +++++++++++++++++
 3 files changed, 28 insertions(+)


base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
-- 
2.34.1

