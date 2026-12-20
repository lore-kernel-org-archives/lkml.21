Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797777586;
	b=Nf2jEf+UF6Z4h/NP+x+/vYjxZ/nT4vA3okEtNXWYMkmuwFZBguMb4jdtFoelZnwcRX62
	 msiVWV9v+0Epm6b2lJqqNDYWm2Aa3/OKndc6d/6iIm1fvdAc3Gv9od8hMJ74sg/Rb1j+v
	 8CiPlBXb2SgzEBIocqSMdd6nhi1/vMzQIouMBSoxSYxCb6Vi7VNBQ93o4xAimzGvSU234
	 oDouk5Fi9RXyJTgfv/dbZbZpGtu36QZJHXxNJUnO0+cUWJWd/+Tn+gYPmYQQ5X+HAhwjI
	 +WuRHOYT1Xfxohh5yst6Mubze4tZzg7WsfYG6751DTTD0x8JHQlyuu3NPzVkt3UedVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797777586;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qzaLPgdnVg4I9xv1UFOlosFv0boyRuzY2WMcuLu6Kcw=;
	b=KFZIy8NnyEQfQcS37efd/zgDbO4L2R3rg+aEY3lnHbexW5O9XlkPEGAQ94jQw6W4cfo9
	 ulHZWbYw1SFrvJPDeM9aO6N6cvxt8E54PFzT1GKllqqRE67zVu3gWuHNDsCv6G9an+nkb
	 xb43wsaQrWjvxmuokWF/FMqU8sGaGEoEjVm7Oz7mgwWvUlE1tLn50c7Fsrm1dStRqMiIT
	 8860CtdNuRLXRZVNM+qUcmKuGDICbzgvdwk43y3VC4myQgLRdjp0jFeuhm35OU+7WmapX
	 qFXCUZamAZ092lj0glnrLUrk4wd8OoVBJKZZ3mxefv+0ihPHOVjNA4G/9Z1OdRhQSlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AbL2j5O+;
	arc=none smtp.remote-ip=209.85.221.169
Received: from mail-vk1-f169.google.com (mail-vk1-f169.google.com [209.85.221.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD0B7606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 14:39:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD0B7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AbL2j5O+
Received: by mail-vk1-f169.google.com with SMTP id 71dfb90a1353d-5f0390b0faeso2116416e0c.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 06:39:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797777584; x=1798382384; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qzaLPgdnVg4I9xv1UFOlosFv0boyRuzY2WMcuLu6Kcw=;
        b=AbL2j5O+1LbTJZOzE+Es3xjqnl74baJHxbzVp88xiIPDQoIbpWQi9GPprNpNJ9tmB4
         /0XbBZ6Bq6v6GUHO2iHMoZ12w/QBbMTMxa8heQd6YsmfNq8k9YtcajPkbRjGivEfaTI/
         jjgeLtJ0TyhNp6m1u32P/z6gMB3f9M1VCqDTxw/wLKgbVWl/ugc4czbQKnetFpvfuibm
         vPWHUq7H5mkZ5tyFseCDw05IPAflN5Akbequany8j/GRHof5OWy5HIusmgeRKSQq8A1o
         yMr0Eyz9eYwHQf64Ft3IhUrpK5aQo8M/qPvbLYIBJHI8fWYP8+KusCpKZIFpw5pqjBBX
         7+Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797777584; x=1798382384;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qzaLPgdnVg4I9xv1UFOlosFv0boyRuzY2WMcuLu6Kcw=;
        b=ZdPKZsn9yxx9Xw9R3Ak0g/vX3g+sTVvIGZs/obmHfGtLjucixkQ5YPOl518nd6CZ4l
         80FWnQJTVjkcbG1ANAhv+DHfpLD5Eq3OLhjwL9nzxnyp+OcK6Fd06SsTGDJ0N8Cw2XTC
         Tm1Ve7ub4AR4Fp+DN2qc7guZRFvMAt2SkGlTnzXRj2QISmFOdBOjFl5w/dz9lftDFXOB
         i5zndEExAPPG+WWATRFQ9DGVwMbnErbnmsg1SIoIP37Otkji5PhUHmQ5P4Hsdb2HPPQS
         1j0HOmE+2vWqKyukP5g5lDM9V35eC5Ggrfqo/jUogTX5/01Ktocx70rst+2gQyqxyg5n
         tdrA==
X-Forwarded-Encrypted: i=1; AL+hErFhLFRo4ePiIR1hO52zBfoUC69mqnZZI+6UzvPIRdwvUNTZQtvQChy7nAe0OXrzgIhqtMI4Ld50d5xWxTc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFauDRbmciudTtHqMwVXm4AnzUgIicNmoDCIw3S6+dAA0KzNQkD
	ENh8tNNpyoneiEcxaORmV/GaLWXnGbFE9D9PWJuBD5P3lXLydvxKpLFE
X-Gm-Gg: AZFdTZdceaMuEAcV+Q67/px97typmVZcTSPGM9JweoYZcj1QMTOn7d7QDERGT3CHBuX
	4Sc++b6cDYxLk3HGOH1Iw7HL2KVMFTymFgvbQb+sDxHg1F0L1ifFgy9eLp4UHQO/216YBTv3BGr
	k2/PGhymyA9lLthE3/1fjJZsKB2ScgqdIVRa/1O29VAGcxXPWPaTEvvYizu6zVS+DhFTvSmqiQx
	PS8AqfuyDZj8fwnc6d62DlzmNZVkJyCgfz14AykGHgs6wnXK2TP3sFQapgcGpde1hKdW6vABKRy
	ubIjEoDwYy7OrNQvQ9nJNBSIkdYNgEw8BPivi38fM0zHkDgUc6EEHkDSh3ycmS/Pnw+uRYunohe
	rznRRuYhWDGmzTexpv31bopi1ukmR88kyTUhOJ/LK/LLC81wNw+fHJFAqZCYLWObkK55fVYBzWT
	eSTqyUHzhDsdWO8x6KBmyXJ7qaRi+twmcwC8JZWNSP3l4ai+SXDuDfgOUrsBvDoC1vjZ0n/ibk6
	ix1zTK30OgR6OfLBbTSyGMvXmB/byE992+ImaqkKOtDfpyy96035m7cYIkrgiZVUdOz+P7ruA/L
	oNQLBrMM4uWQ/N43I5UolUU0/Zwa+QZlgGjO2LuLvZD34QChf9Di+O0IM87r/YoBFtdUnY3kaTa
	q7uJBHQvfgaBPynAeyTj/beLPQcfgHiXio4hG7bagPFSiHngsG3NNp1VVnVE7BpA69yYnMzC30n
	RbOam/IeM/25m03AvHoTdcpw==
X-Received: by 2002:a05:6122:3a07:b0:5ea:9ec6:72b1 with SMTP id 71dfb90a1353d-5f1d89989damr1452990e0c.23.1797777584463;
        Sun, 20 Dec 2026 06:39:44 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d8f50f86sm1095160e0c.1.2026.12.20.06.39.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:39:44 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: Russell King <linux@armlinux.org.uk>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH 0/6] ARM: imx: check ioremap/of_iomap return values before dereference
Date: Sun, 20 Dec 2026 14:39:20 +0000
Message-ID: <20261220143926.15706-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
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

This series fixes missing error handling after ioremap(), of_iomap(),
and __arm_ioremap_exec() calls across arch/arm/mach-imx/ where a NULL
mapping either falls through WARN_ON() or is dereferenced directly.

All six files were compile-tested with imx_v6_v7_defconfig and checked
with scripts/checkpatch.pl --strict.

David Maximiliano Hermitte (6):
  ARM: imx: pm-imx6: check __arm_ioremap_exec() return value
  ARM: imx: pm-imx5: bail out and clean up if ioremap() fails
  ARM: imx: anatop: bail out if of_iomap() fails
  ARM: imx: cpu-imx5: return early if of_iomap() fails
  ARM: imx: src: bail out if of_iomap() fails in imx_src_init()
  ARM: imx: tzic: return -ENOMEM if of_iomap() fails

 arch/arm/mach-imx/anatop.c   | 22 +++++++++++++---------
 arch/arm/mach-imx/cpu-imx5.c |  3 ++-
 arch/arm/mach-imx/pm-imx5.c  | 20 ++++++++++++++++----
 arch/arm/mach-imx/pm-imx6.c  |  6 ++++++
 arch/arm/mach-imx/src.c      |  3 ++-
 arch/arm/mach-imx/tzic.c     |  3 ++-
 6 files changed, 41 insertions(+), 16 deletions(-)

-- 
2.43.0

