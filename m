Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797777604;
	b=qsMgDwMtlQdEVDm8EkyG60eXQyaAxrDbZ8GuVMQXBWMozKNusuLsqez5cwJzlbNHTJS0
	 IlgmLy+BicSp5YL8TCI/qRbY7aQONDDR3mKJW4liFvQitduHV6juTNyGFvYOxT97RHjRI
	 7PPvxsUhwus78PEMPsCKfeXqnXADHLvYp5JxkVOz5i1KyE8Vdg9SfkeSciIBSlfWZlMM4
	 P8Od34eP47ZuHRLEhHsEPUYuomRivgyLtTM225NhtIdg1X8dCKhuHGGLFLaxC9jzZboDV
	 ZnVRrTOwrw+7Wk4BeVqoh+DL+rVcjpn7LLKedzNQykkuFqTFDGYG0jLhThE2kG9lAeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797777604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dwxFcKlXysn8qmVFi8ZKMeIn0r8adpdctuAeO8aKdjM=;
	b=YNEA1efmQ4GvVBW3Q0RBY45IuVUujoxsmhZCcwWzumx+SGdh2PS7EeQkOjvvn6CQ8ssL
	 5snGhb1EaeLZj3TGT71xrtkgmrNI3sFwvO4dA7MB2GLqrzH38EmyuZw/tzLyQYz+GqrNz
	 uKGdi28QezjoRm5qfuHYukO5cgO1KcT6SxgYZb+qcc1LkzyBvcbFXF0lYcUqMcoDkRq3g
	 L8BmT+bTy2eN2yJP09L2MdKh/Bx/NEbcdorzR7SlzkbXWgPJye4WF/9Lhu3ET8+2zqrrS
	 1Qsx68SkGOKeg4la4ERwX1gOo9kQJaxNQJMYlNS8df8cC7LzUGNTlIMWAK0C/tyGoKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=epcPQwmJ;
	arc=none smtp.remote-ip=209.85.221.174
Received: from mail-vk1-f174.google.com (mail-vk1-f174.google.com [209.85.221.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 837F4606A33B
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 14:40:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 837F4606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=epcPQwmJ
Received: by mail-vk1-f174.google.com with SMTP id 71dfb90a1353d-5f1cbc9f25aso749612e0c.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 06:40:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797777603; x=1798382403; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dwxFcKlXysn8qmVFi8ZKMeIn0r8adpdctuAeO8aKdjM=;
        b=epcPQwmJaRu3+qfAJvMAhq5wqXoxGyyzaaRYYie/3bTBY9yBM3EkOt2OQLXBJTXEf4
         +Ru4V8WmVTdlAFPoktuW0b4zst8eGtxo4T6uxbDBBxnZOLUct6uhWl7gAmozAlBA+hBN
         YLUwjH8LABJRGAZeL/4IC/+xu5VZxdeAgf4r66pKy6AQi7PUlxbTC5SaqzY1M2/gOB+/
         J61n2Loqsn6tXu17hQAaoF8BbXIf/NA+MRCZqXVCJFXYU7kq+Fi5z/GrLSUiiZIqehYs
         z1HAecn2IlHhOtHSE9faL0Hb2dFZ8voA59S7H9FZXC8o2u6Us5AeQv6jEeS5XzYmGxia
         TzbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797777603; x=1798382403;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dwxFcKlXysn8qmVFi8ZKMeIn0r8adpdctuAeO8aKdjM=;
        b=qPe0Yv2BJmR5YvMueWlUgfio2Rag7MnieNyifvCTsWSiXENTNVhjtWIBPoGYwhlJ87
         qtQ8JRCm8NnBK0Wy0XYzS7JGXRLjDvIPYnWqmHp3nTygZxzcXzXOQbXsoLdNzBWuOBNh
         3j01lySUdC+zu5EJqlHp8tjTG7+yzK9WFBg5xLtTXqMmvIVT6MUkVG8XFqTXdFw1zcHJ
         y6h7kQfHJie4AtgltjRAtJJLYQZFtRjR+j3DqMCaqkzbp4OPfAAHSRAJ34DdposfLy7F
         WNaITQIdErXIORtaMcfdU0lonBS1CWHgJnbYCxCiPPjFC0FBkgTPrSr6csRf1yJ/c6aw
         LVHQ==
X-Forwarded-Encrypted: i=1; AL+hErEFM+yyEkbvu7UwDqixHWeCRbLEaGdvNONuox23y8w/tU7w7d867OP0YKVlF7mQWpb3Ht+LjXkXoafqnwc=@vger.kernel.org
X-Gm-Message-State: AB4q+uG635/NLPuCl4o+anQ87iDtrixEbLppjDnpFGHyJOsu1jWjIYkN
	frs1lqyd+hiNtlWsmKyftiKcb9pz2VPcnilwWubzGVCWYfpFa7WEBmLD
X-Gm-Gg: AZFdTZfnB8hGxsEyGWrWWTHR4/ZiDB7MGl/vzymRtv7nuFcp2yqAGDCAQsFSnbFPhFx
	Vfr1/XGYqaIEmXYppiT0j1nwoBUFcxv/cyOhCl1mRLWjQpDmYXsiiLLj9sCJ0h0gUy65pJZSK+4
	my1u16nsB5DiebNxt3DgyMl9hiMYAP2c4olcfmOgpoozyWgLmtegn5ZA8l2W4Bp2TfJDtWgNBv9
	5NFjd+R2JqS/5bmqxGKVGOhk9hRgltPFm2M8wQhB2IDMqIGapp1vdFRchskV1hZoviOxZ3Ww518
	BO254vJqVdfD5VZFgZjW+8jOTFGHEabasis6bnrP3kICc4sqUQAWrVr85FFtxdzJ4OUehMJg9tA
	ISYwJHQRyLBAT3cjK/tHXPZ3eHFGNTi8xrdRqNc3uz3Sd/VrWMtirqRiBdZkkaLgRszJGFBsNAf
	ydeXOJe81bd7O+iqLbsLCGTbQGHsTzH+dCEEwurpnlGL72nHXrCf3SZOXRVl0vqqUJxISi7qeJn
	5dKdBJzwQNidM8phlnJS+BdjuW+uCtlpVoLyQA+lIOPv2NUttmuUeJVYvC+9+hDII1zmB29fX3D
	dTyJtzUZT1of5PIBvzVZgty5n5vr+aRgXqLxAhsM/p7FiFg4KmHJ0Qgt9DjaqcB4xgWrx4vI9Jv
	rte0DNnziM3dq8K12QSTbprCuxMOQsYtugul/0PgVaFZ9cYikbIIFb9BKpBBbvScPthTxxB/LZ2
	/tZcvgsvy0CauTdWTU3dzlwg==
X-Received: by 2002:a05:6122:1d9f:b0:5f1:cff0:7f94 with SMTP id 71dfb90a1353d-5f1d8943d04mr1126601e0c.10.1797777603496;
        Sun, 20 Dec 2026 06:40:03 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d8f50f86sm1095160e0c.1.2026.12.20.06.40.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:40:03 -0800 (PST)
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
Subject: [PATCH 6/6] ARM: imx: tzic: return -ENOMEM if of_iomap() fails
Date: Sun, 20 Dec 2026 14:39:26 +0000
Message-ID: <20261220143926.15706-7-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220143926.15706-1-davemadmaxxx@gmail.com>
References: <20261220143926.15706-1-davemadmaxxx@gmail.com>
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

In tzic_init_dt(), if of_iomap() fails and returns NULL,
WARN_ON(!tzic_base) only logs a warning and execution continues directly
into imx_readl(tzic_base + TZIC_INTCNTL), causing a NULL pointer
dereference.

Return -ENOMEM if of_iomap() fails.

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 arch/arm/mach-imx/tzic.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/arm/mach-imx/tzic.c b/arch/arm/mach-imx/tzic.c
index 50a5668e6..36516c3dc 100644
--- a/arch/arm/mach-imx/tzic.c
+++ b/arch/arm/mach-imx/tzic.c
@@ -152,7 +152,8 @@ static int __init tzic_init_dt(struct device_node *np, struct device_node *p)
 	int i;
 
 	tzic_base = of_iomap(np, 0);
-	WARN_ON(!tzic_base);
+	if (WARN_ON(!tzic_base))
+		return -ENOMEM;
 
 	/* put the TZIC into the reset value with
 	 * all interrupts disabled
-- 
2.43.0

