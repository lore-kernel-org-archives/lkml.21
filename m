Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796009045;
	b=MXfkExY66himNkBjoSp938OAOuFaP/S9BUj6bG6qbWsUywJXKmmicF7ApViT8obtGXXY
	 At6r3u1m40OeVbUhmAmhAdO7keBAOodw0dEkk8T7dqgTfUC9NIjBAGGBJ7bl85v6/BN6D
	 +MgCAnhl1Wbuu0YgQKVijaIsHNFEeBdLKcGofQmRll7qeB2meSBBJb0njkKpFg0d4Vqn4
	 0tuYweLx+F/736noJgz8F4l/rDfAPheUwsZ7WAxXrICVTXrHbW3koJF7ZBQKSVKGpOe6X
	 UYRBSC/kboBEwUcxJVqA8LDKDuCi6aTRMyoEvQWJ1suAPuEotHS/u1HdTrYlxLyhpNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796009045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6KuAacuQ3TofdjXUjO0odKsMeoKMHrjeoapAwfXqd0E=;
	b=qjjhLYx3T+QmY22X4XuspzfDq/avMFH8qRx4JXMwusBZPQYs7dd9QDhca4w9I4wzSFxG
	 f3oMR3RMCakP4l2pefSq84f9NvEjVAFNHn0i5glGqm1hLg7Aj+H/MOfiBuczhmd+cW/6F
	 9kvWDthXGg8s5qMjA1bSz2de0/MwIgbBYObUXBb8vKYQs2xZPECZsCwFp7RNQaPzWVxFX
	 eerUuPpHxP9fAw4W67V3oRV/pvEEiEA9Azcy4BeFitF4nAS7GJL4WeAVXjP3PZUaPQIPd
	 7d4VYCDDUbjM6c+cgsuGK8P9Mja63OXhxYe2vmcuCpRR9N85tKPRF3hf3MIbYh0y2Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jPhxjq7p;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C493606A329
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:24:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C493606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jPhxjq7p
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cdece95eca4so1020833a12.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 19:24:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796009044; x=1796613844; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6KuAacuQ3TofdjXUjO0odKsMeoKMHrjeoapAwfXqd0E=;
        b=jPhxjq7pOinJWl57YwX8s+JhRCGx13ySC7IcMHOT2Wx/O/4R8QLyH4TYp+vPUuq6Mg
         fFVUCJV9dyKabGHqk4TSyol+X1/vGWPMGNvfdQ8jaiaHAqqTwF31CNstVa0vh/z7ufg+
         0qUCBl/YGsm4tm+q3LoxXrUnpRgeuzXZrq5oeAgR1d+YpcRWKe9IMdKKarza6MeNfo5B
         DKJNRUQ0sDVuaYwCDyzbBLajywEKdVdTjXok610tS8b5LLXVlrRi3yvIGzOyxGyMrBUR
         qyx6ZJRZ9PEdptVSpSZ+gN/t0lo87t7GQylJwCxNJEhlb3B5i8rx0iUOoIZoxTQ/oW6E
         Rt2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796009044; x=1796613844;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6KuAacuQ3TofdjXUjO0odKsMeoKMHrjeoapAwfXqd0E=;
        b=AzlY4PaReQXXMSroPbd5VGmwDbXI0zCOVVX3ldxJI6v66sN/sGZ9aALOunDKCndRJP
         L+4SXOCyKOKl3DjTL8JA5Yp4SPXb8jm6msthLWWF5A/zu0dGNUGH9aKtvCzQTP6k7uCt
         NN02JN7ew5ulzGEfKO+4Q2E6kE0MZiiy7DMBP1VMssW5bDJ8cJSxmBDF3hV4ktYzSPrx
         g3pZaDIq6pEFQH1iFyBVmFfOUUzrVZ4CqZ+cEIyKteGLUfuiAGfA4LJYfnXBX0izWVlM
         KidKgvbvPyB+EoDE+9HDfd6utIb9ylXYsNjWDTutrCIGSsDQNZO4K2ymH9r/jo0wH7mq
         w5Pw==
X-Forwarded-Encrypted: i=1; AL+hErEXuX5s/o3XU0Z5EWFot0mivjQe7VKV1HycuTwrqpUu67QGaLprPOMw3+k6mUMKQWkzuIdarQ1WZlo5EQg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+nXOa18dx/+YBhn1uwRzBByYbZF7OGMKDVKytLTD/MS0iDI1Ca
	XmzNp+9eXYlFeijMx3pdMCxOTuigCg0ELoE6vQIPg8kUWvfWHrOnjjUu
X-Gm-Gg: AZFdTZeG0Uia5z/LF6JiH4xd5UObIdI7CRBuY6JSmGZl/lLY0CUkP5mbLH8WRM4wm6D
	AJH1akvw0h/5C0/W4qUzwWZHDxLoB5SuzugHp/Mu9/L7WBb/7l6SArixGMILL4msvXsCHBtfPX2
	dHYsOcxFAuVubFaSk97aHA8gOlEAlOWxfcZD8iZziojO5w00AsRdJ8CMaGNs2Aa1RmyopgfDkUs
	LnXDFsQkVz/1YPueiO5DqOE8kJSmv8BSmjO4PELVvO5lIfSIGWVwESOLaca7GV/tWKduMrsWMny
	/aJ/HAoUtkLC84RWU0ACBpydT5miatip0pEvmaujH9cwU/XcvD1sPmiBkwFyZIr4TIDDrOOAFJ/
	kKiTiLv2IRlTAI6oFOWo+mpjQEnVE0bOC3wLfwBv4NETIFUt1/imXvYLCnA+WzuB0lHDSb1iLjt
	TvhETDFK561RfGX91Xt+36D9LUBq+A6jH4GSjhl6C2o6e2MJHO0Mh20XozVg2n7iy+VAQIjGi5A
	DbwbUqK9x4eg8wTpC+cDW6Sn/KITBtrPOBNd0D6P5Vqhp+bdJV9LLFnu0Frs0ydMvQIbHoCjSds
	YL3e3KRczogPBfRmRr6FmTD8nb7olpbScbEvMLw0Eke+KTrwNLHogKhrV3UgOuR025/22UvyeQW
	Mcw3K//pDu/0yqtBPhqHZurS6+9bF6uIi
X-Received: by 2002:a17:90b:17cd:b0:3ac:9599:a689 with SMTP id 98e67ed59e1d1-3b41c9d3111mr27576241a91.34.1796009043920;
        Sun, 29 Nov 2026 19:24:03 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b409330ae8sm53207150a91.7.2026.11.29.19.24.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 19:24:03 -0800 (PST)
From: Zi-Yu Chen <zychennvt@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Zi-Yu Chen <zychennvt@gmail.com>
Subject: [PATCH RESEND v12 0/3] i2c: ma35d1: Add support for MA35D1 I2C controller
Date: Mon, 30 Nov 2026 11:23:43 +0800
Message-Id: <20261130032346.1720769-1-zychennvt@gmail.com>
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

Resending the v12 series for review.
No changes since the previous submission.
The Sashiko AI findings were addressed in the previous discussion.

This series adds support for the I2C controller found in the Nuvoton
MA35D1 SoC. The driver supports controller and optional target mode
and runtime power management.

The implementation has been tested on the Nuvoton MA35D1 SOM board.

Signed-off-by: Zi-Yu Chen <zychennvt@gmail.com>
---
Changes in v12:
	- Synchronize IRQs while initializing transfer state and issuing START.
	- Clear wake-up control if enabling IRQ wake fails.
	v11: https://lore.kernel.org/r/20261001075101.489660-1-zychennvt@gmail.com/

Changes in v11:
	According to Andi's comments:
	- Prefix the remaining timeout macros with `MA35_`.
	- Handle errors returned by `i2c_slave_event()` by sending NACK when the
		target driver rejects a request.
	- Use `dev_err_probe()` consistently in probe error paths.
	v10: https://lore.kernel.org/r/20260921083753.1109826-1-zychennvt@gmail.com/

Changes in v10:
	- Handle enable_irq_wake() return value in suspend.
	- Correct clock divider mask and maximum limit to 10-bit.
	v9: https://lore.kernel.org/r/20260807060400.2047517-1-zychennvt@gmail.com/

Changes in v9:
	- Centralize SI handling in the interrupt handler.
	- Fix target mode comments.
	- Initialize the target transmit byte.
	- Add reset_control_deassert() during probe.
	v8: https://lore.kernel.org/r/20260804084806.1846570-1-zychennvt@gmail.com/

Changes in v8:
	- Remove rpm_put avoid duplicate processing.
	- Add synchronize_irq wait for interrupt to finish before i2c->target = NULL.
	- Add ma35d1_i2c_restore_idle() to handle bus errors or spurious interrupts.
	- Change return types of TRX helper functions to irqreturn_t, returning
		IRQ_NONE for unhandled status codes.
	v7: https://lore.kernel.org/r/20260727081859.1737223-1-zychennvt@gmail.com/

Changes in v7:
	- Disable IRQ before clearing i2c->msg.
	- Support	CONFIG_PM=n, and simplify runtime PM setup accordingly.
	- Remove redundant register access in runtime suspend/resume callbacks.
	- Defer clearing i2c->target until after pm_runtime_put_sync() in ma35d1_unreg_target().
	- Enable interrupts alongside I2C enable in ma35d1_i2c_reset().
  v6: https://lore.kernel.org/r/20260720030616.1067660-1-zychennvt@gmail.com/

Changes in v6:
  - Patch 2 (driver):
		- Removed dynamic IRQ toggling helpers for simpler interrupt management.
		Based on Sashiko AI Feedback:
		- Added zero-length read quirk.
		- Set i2c->msg to NULL on timeout to avoid use-after-free.
		- Cleared hardware registers on target unregistration to release the bus.
		- Protected suspend-path register writes with a spinlock.
		- Validated clock-frequency to prevent division-by-zero.
		- Removed incorrect I2C_M_IGNORE_NAK handling.
		- Corrected a comment typo in the receive data path.		
  - Patch 3 (dts):
    - use a generic functional name audio-codec@1a
  v5: https://lore.kernel.org/r/20260630012106.3616821-1-zychennvt@gmail.com/

Changes in v5:
  - Patch 2 (driver):
    - Add spinlock protection for MA35_CTL0 register access.
    - Add NULL pointer check for i2c->msg in the ISR.
    - Use devres-managed cleanup (devm_add_action_or_reset) for runtime PM.
    - Use pm_runtime_force_suspend/resume() for Controller mode 
      system sleep.
    - Control I2CEN bit enabling/disabling via runtime PM.
    - Refactor arbitration lost handling in state machines.
    - Remove unsupported I2C_FUNC_PROTOCOL_MANGLING flag.
    - Clean up readl_poll_timeout() parameters, retry loop, and
      unused macros.
  v4: https://lore.kernel.org/r/20260610030208.2020275-1-zychennvt@gmail.com/

Changes in v4:
  - Patch 1 (dt-bindings):
    - Update example interrupt number.
  - Patch 2 (driver):
    - Remove redundant spinlocks and fix 'irq' type to signed.
    - Fix target address recovery in ma35d1_i2c_reset().
    - Refactor IRQ handler for multi-msg reads and NACK/IGNORE_NAK.
    - Fix timeout UAF via explicit IRQ disabling during recovery.
    - Drop IRQF_SHARED and fix PM paths in probe/unregistration.
    - Limit suspend/resume wakeup logic to target mode only.
  - Patch 3 (dts):
    - Add missing i2c0 node to dtsi.
    - Switch SoM configuration from i2c1 to i2c2 with updated pinctrl.
    - Add nau8822 audio codec node under i2c2 on the SoM board.
    - Drop redundant i2c0 alias and clean up dtsi property ordering.
  v3: https://lore.kernel.org/r/20260512073953.564323-1-zychennvt@gmail.com/

Changes in v3:
  - Fix minor DTS formatting issues (whitespace, missing newline)  
  v2: https://lore.kernel.org/r/20260316063726.41048-1-zychennvt@gmail.com

Changes in v2:
  - Overall:
    - Rebase on linux-i2c/i2c-next
    - Switched terminology from "master/slave" to "controller/target".  
  - Patch 1 (dt-bindings):
    - Simplified description and fixed 'reg' size in example.
  - Patch 2 (driver):
    - Modernized using devm_*, generic device properties, and FIELD_PREP/GENMASK.
    - Optimized power management by moving clock control to runtime PM.
    - Simplified code by removing redundant .remove(), .owner, and inlines.
    - Added dev_err_probe() and default bus frequency handling.
  - Patch 3 (dts):
    - Moved i2c aliases to board dts and reordered nodes alphabetically.
  v1: https://lore.kernel.org/r/20260302020822.13936-1-zychennvt@gmail.com

Zi-Yu Chen (3):
  dt-bindings: i2c: nuvoton,ma35d1-i2c: Add MA35D1 I2C controller
  i2c: ma35d1: Add Nuvoton MA35D1 I2C driver support
  arm64: dts: nuvoton: Add I2C nodes for MA35D1 SoC

 .../bindings/i2c/nuvoton,ma35d1-i2c.yaml      |  63 ++
 .../boot/dts/nuvoton/ma35d1-som-256m.dts      |  20 +
 arch/arm64/boot/dts/nuvoton/ma35d1.dtsi       |  72 ++
 drivers/i2c/busses/Kconfig                    |  13 +
 drivers/i2c/busses/Makefile                   |   1 +
 drivers/i2c/busses/i2c-ma35d1.c               | 800 ++++++++++++++++++
 6 files changed, 969 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/i2c/nuvoton,ma35d1-i2c.yaml
 create mode 100644 drivers/i2c/busses/i2c-ma35d1.c

-- 
2.34.1

