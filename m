Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798524020;
	b=m1qIB23iVDHw5AsJtqsmWRNocbZCiiuiF0hIv0eXRNICMAAAviaZ79URfIbhzWCmMHXv
	 i4j4jLWLcrOiUbN3rP/0y+7mQWPy+RCPm3M3iKFXoBdSs5iqRh+NCYbABo4D039OjZHSb
	 qdw1SE0beC68ULvmINRw5lwt1GCWef9wgv2moi+tIWyEiG4dvA4DkXrxI2FB0uKK2U7Qk
	 vnqRptFmkj08+z5sVBrbSFV6sUFur0GffdSpWE4T0U35i5ZOpxmctvcRDrgOlUSzfxDkD
	 lNYyYW139f/vSxxzgdSa6Txs4QRkDcuDTUdGItrH0/qlt9jGe32r0KHapqP/DVzQQKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798524020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hBWuE1UTH0GlIqJFeLfL0x1eVBc3bUXvr9qN6iviy5M=;
	b=YJi5TCFP+/hX++q/3xDEicVRChAZ6kxMYC7zyhFmEc2FQ54LttW6Zb+zSuj0DqXzncYQ
	 TaQGZNyNSCeLNTyKPqNNVyg8pJZVafBuaKtNhGVmjKhkPWuUxp2XqJ3+/rl1y4PnlKnFS
	 4bW8vDdJhqsxaGGGxS4666v1XO5lJ0jyXlYrCJfcDpm6kfEApxeImjL5LAmSDK3OUoE2a
	 04XnWtUf6+ATRfs9qkiPCjnyswK+kOj5Grx/SQzcHt5fmAyaqCp+6TWyivCBJ4xOktKon
	 pPfZhTH2MiMkn/2l9oEvtEG4U7zqNmNIrjh/R7DZrZXVaf9ZOY9HsNjkmfVmVOyafEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ouWR/DK5";
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CA86606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 06:00:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CA86606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ouWR/DK5
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-71e0105c82aso2978084eaf.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 22:00:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798524019; x=1799128819; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hBWuE1UTH0GlIqJFeLfL0x1eVBc3bUXvr9qN6iviy5M=;
        b=ouWR/DK5U+eKt7Aka2dx3Hery3JrLn7RkfzkgWoXOidvzSH2BmmLABb6m8CR69aFIS
         NepvzDfIt5lJ5ew9QLPA6r0UGOQCaXdL6R3+Z78D0dHQtWBut8h37A6Qt3ElPMV8jLQS
         Sy31nbh/mdSU3xJ5Y2IBMybYhbSFbE/3scNYW/TqnlpvRBWPGxpD2AcFzYS9AMti7jkK
         GZbcImRBQ02C11izYXzrXhb1ESy1cURTtEVgHRaVzw3xdnJXf0wzjRo8c5eOQQzBrOE4
         1z0T/ByKaUW/qDsFhuqvVZrWV5m2Q+ipo0h7+4biQJrRI782thNQUwgHS2NX8VM6em1y
         mKZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798524019; x=1799128819;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hBWuE1UTH0GlIqJFeLfL0x1eVBc3bUXvr9qN6iviy5M=;
        b=wAOVlPQqPHbFxryWmcymtTWoIXR7HkYGPkYy/rBHkfSsGYZG9KIeFZOm5jJgEP/3ZP
         9KWkZUHL+kz8Gxb3P7PDEZyPB4VyUAPsBYE2zYBWuY/qKkyPjbcenm7nwU0hKnoMF/wt
         9mTM78RPcGPgWjzdhpVmUSmoNivwxh08pRxWUQ2hZnBdotkRV7+wr+U36XnyEaHqwvoc
         rPGeqRBOsXmUg0g03MgtzgGWWeumLCsi08er9aUWuc7bG3kqJJPKDFt/5um+rGOVfUBp
         WzWeAbiz8OtS10/D+7II491FpJMI4u2wSztQr1sQewdyvsHgQm23Pu4GnYE4zyJvcaJ8
         3PQw==
X-Forwarded-Encrypted: i=1; AL+hErFE3+mWBf/1tg57Z067dzm4wlua36hjQLnGUOqvGaQsIbaVhVxqcWsZmkVlcI4KptAxKAr+gR0rPOnNNuI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsNnKajT/Y6VKQq5S4KQLA0zR7RjOAFU3CgxAtZJ2Tfi9obdcT
	/jtnnJqvBTBbj+skS8PoCu4XSQwE19wFWgh00t+gpEVpU+jGC4/fkV7S
X-Gm-Gg: AZFdTZfYa5x8+YmVl8V/vobd9XtnIXuKf71rCL4vC2wVVVJArdSxAp6K24oqFrGJtbD
	d/RpNkakrB8qm9VeIuUa/McIfBxwY82VtJOjOz/yr0ZAVIEKItx7TUnhCJZqNYKITe+y2KU68/t
	22MYbCTmcs6NEwzl2ZqUp14WfxZmmmlk6R53+CFHf86BzwtiM2rNvlF1B7xFP7m7UiNcxfnJvfp
	R+xEpP6HpIyk9CNN5/+HiXPRYgditpB1k9EV4var0MYCLCsTh8K9zUMkFy7El7GMKLlUiwCMTje
	tPfGVDZv/Vy6CECoTLkS+NzvD5E5pOZWhv/ywxHRAGVWpqLtP/hKJOZWtEnjiUL/cfLbWmFZShI
	pitAEmoNJ2CzcOMpF896EX2BlQsp8s8tb0SBqfpXYizE7DLuvPuXuJDLeMDf9KneDFhUiwoFhgg
	EpVGG1phhuQ84ZCPbAWxxd4XR7pHZY3bK3huJ9Oy4Z9K6hlCFD0xTffTcoHP2Fj7awHrIqyhizo
	hSjXpLDbdje8kdgT+ZsoXNwNUYYY3k8prYx6xRW26h2oNZJnpWiUP3enGOcw2USnmoQ0VHlw8lZ
	VPNpbXgbfr3CbkJpvf4+CdIvvicJ9sQ2YVH+3j3z+Q9AXIuV7y8dbx3hgteXkZh8b5umG8XW0h/
	5MaOWDica162AoXkKfKyZ+u5v8b2Ccodd6ocK8skhPib6DCbqsF9N751sIGL3DIl0fyWsqElU+j
	uVLmdXWfuSPvFO
X-Received: by 2002:a05:6820:2906:b0:714:b1a7:fc04 with SMTP id 006d021491bc7-73ac8b1106fmr17490090eaf.86.1798524019400;
        Mon, 28 Dec 2026 22:00:19 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e60e175bbsm22719018eaf.2.2026.12.28.22.00.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:00:18 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Lee Jones <lee@kernel.org>,
	=?UTF-8?q?Jonathan=20Neusch=C3=A4fer?= <j.neuschaefer@gmx.net>
Cc: Linus Walleij <linusw@kernel.org>,
	Andreas Kemnade <andreas@kemnade.info>,
	linux-arm-kernel@lists.infradead.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 0/4] mfd: Do not leave handlers installed after a failed probe
Date: Tue, 29 Dec 2026 05:56:20 +0000
Message-ID: <20261229060013.3907266-6-oss.patchbox@gmail.com>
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
Content-Transfer-Encoding: 8bit

Four MFD drivers return an error from probe() with a handler still
installed: an interrupt handler (tc3589x, db8500-prcmu) or the power-off
and restart handlers (ntxec, rn5t618). The handler then uses data that
devm has already freed, or code of an unloaded module.

The patches do not depend on each other.

An LLM helped write this letter and the reproduction tests, and run
the tests.

Patches 1, 3 and 4 were tested on next-20261221 with KASAN, on the QEMU
arm "virt" machine with test-only fake I2C devices. Patch 2 is
compile-tested only, because the driver needs a db8500 SoC. Nothing was
tested on real hardware.

Yuho Choi (4):
  mfd: tc3589x: Free the interrupt on probe failure and remove
  mfd: db8500-prcmu: Free the interrupt when the probe fails
  mfd: ntxec: Register the restart handler after the subdevices
  mfd: rn5t618: Set up the IRQ before the power-off and restart handlers

 drivers/mfd/db8500-prcmu.c |  9 ++++-----
 drivers/mfd/ntxec.c        | 18 ++++++++++--------
 drivers/mfd/rn5t618.c      |  6 +++++-
 drivers/mfd/tc3589x.c      | 11 +++++------
 4 files changed, 24 insertions(+), 20 deletions(-)


base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
-- 
2.56.1

