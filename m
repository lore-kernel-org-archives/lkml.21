Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798387464;
	b=OeFjlNncHW8x0BKQmgnf6AokIbd368iyOpg7ra/NWySHRw9zxP9cu0zViVP2OibBmcW8
	 NQTL6C/hI25weBYs+KHJhgSxE9z3rQeB5aOIqfk/7JhVTW0Zunmk9IvinUMuk20z//HiW
	 HCax4sglnUkYZRFc6qHi5mxxzMWhWo6/le82FFzZN2lchfH3MPlqM4FWI7VNNIeYXw8Es
	 BYdk2ddTwn8pRQ4scLLXy7yRxI3PpvMcqdV/kUA53117rFv3ueW4tvcAGaW8W9/8PkahX
	 Cpzu5AvcLaH3UhORNLW+rWlFPEF2504vq6fPQwFEnw93MG6VchZdeidrZnSKOYgdaMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798387464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=SgX79M2gRQi2YLQiTg93i3o1HdrC6KwK2Ffb8cOs3L4=;
	b=uWE/10m3E8GzoTDhXeSsGMrvp0MepyI8pRpJjaofXVTdtrF77nsgodUs6ynyHO4JDBMV
	 1Gp4DGhRgvD0rV5rG/IRnw/YjcU8bceRcySD2wqDd3oHAI7GogvkSr683xX3DuKIEImyb
	 t2dTS8O40xsXiNhrG1ndJU4mRosoqcb2HTsjcB9PYkdrLo0Ff4jBw8ckVUj00TTw2PSyf
	 EiAvrHpvWwFoyeEbV8CoONVb0uE2XaoegoivK3RYAGD6nRt2MALT4gFtD0f2JyGXx2usY
	 UyB0CYVrzRhkPe3hBiHPkPfUOfpi+7QeiICFQVAuYFrLF/m2VMuG4qRT/pogI5soaRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JcuBZ56G;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9EDC606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 16:04:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9EDC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JcuBZ56G
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bdd16d737bso38821965e9.3
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 08:04:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798387462; x=1798992262; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SgX79M2gRQi2YLQiTg93i3o1HdrC6KwK2Ffb8cOs3L4=;
        b=JcuBZ56G1PLUey+aIS9xsoenk93HC/9oyVNCEUmH4/FeVN8m2vCnXpu7MjO7AmP2LK
         DnD9RpTZnyc+A/tNtnJNGtyYmdk/rx3BD0NbSgn715ooee2Aaq/GU7AULwsSkkkL+1lK
         EMMYRdzN+fG2OFECvIoDvj6CEkAKQ5RVtJPgRhcfE+lsb6yyHwpM6hFa/b9GRCWaTEOr
         E/mkyzPsVpalYpFmYcNDYVij0wmSWdOE+bqiNSykFU87Yz9t9O8RFxnPAm6lRXBXUhql
         cR5DckK87fcglwiWw8yvMzVFYZ0TljOXoFhxmj3vbCnRJWY5fydCXPvFVVn2itciX5Bg
         ITPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798387462; x=1798992262;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=SgX79M2gRQi2YLQiTg93i3o1HdrC6KwK2Ffb8cOs3L4=;
        b=S2SYdTrUe4Q4gnS7bV5k26W7eSMbfV+Qzpj6XdP5Drl3B2Y/dedHn8b4S7ODOGAQY+
         5ACvR7ksqchzvSsphj4LVCdAguZpIR9hUAe3TijfoEClHCE/7Ozuscb+NfRH1eXTDgiW
         1DEH53XNyq86i3iNnGfKXmn9ONDpMB3yCwUbu2j/9+dqqn5nmpxSK1G0Q48brxRyYHYi
         hz4k7qZkG3PZGzCmEDOJL6Ip1ttg7KyQVHCC2B4OjEzA29fGI6j/zp0YYNw1GXRDEGd2
         oIFi5gh5apvFSjdMyXKfOxz3/bHSJWMI5j6MC3lDvTu5JJGGg2Gi93NVIb5FCIw4oHdQ
         zehQ==
X-Forwarded-Encrypted: i=1; AL+hErEHmD2i9Xy+zE2MH1pAFmPE9t6q/4AbYfj4Ofo4SB2mb7Q9JbxmvtdQJq/tnQx0u4f+61EuiGe785/0cBo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwZHzC3/82CNoHq+khYvQebjn+9zAr4VpR0iDxHSIy6owrrYau
	A2ye4LsOBv1Vh4qarpJCcHMc+tgq75OGypSgUapJ1OsaEDhZcblNV0hn
X-Gm-Gg: AZFdTZez9UG8lunWi4SLwBYVE9hQZYmpSUhyF6lGeWZ9kLParOPM61l8lDCpwN+4Omm
	xmgQiN+iMi0K7zi18bPBaUKX3t+xithuJPBfc5uZX2T9S0LJRDqxfnDdEfipVQSNr2zfkRdo9d+
	FjHvNU5s5c8jogsT76j/lALU2RSK3eWBKhHgg2STUXFfDR8FPwlAll2SSPU8eYeBnnNambyQZmE
	iuYz8DwqiEohnwewpGkIISFB/ko8VU0CdW2g7El81CshHW9/C16WJh4sevc/mcB564kX/7tAEos
	7RUcyWJAvbv4KLWAGvR2ylIEWuiaEMllb1D9kDrVRV8st+pzkjUGsI9qUrOCKyaFwEVfzZfZygR
	BM33s6jt05gDhp+7xNUw/bHEc58vpxlj5pKEonPc+dYXwIIBZ2cl9FU6NBnLGhhr1e3tB4cZHtI
	rxw7kSdMk7MTmmjtfJtBt9nCxuAJBSfVG0A3iwKu9gGalEwkGsZokhi45a06JVk7Os3+x/gZ5nz
	cCffRbwFlrmx8KWc0dv7gYRJD55YCfBoOw9FttKtQv/JPfANV3t4TFnV0DEBpJeKInxla9mMC/6
	6VDd+LFyLpj+qCDu80gFGBWza3QtCi6rlcZzjaiAGx9zLc8i+7VXXwOGFSXy21CS7PgO1WBBnXB
	ppsNS
X-Received: by 2002:a05:600c:310f:b0:4bb:81b2:c801 with SMTP id 5b1f17b1804b1-4bdcf8b07cemr286782805e9.20.1798387462088;
        Sun, 27 Dec 2026 08:04:22 -0800 (PST)
Received: from [192.168.0.253] (3EC96E3B.catv.pool.telekom.hu. [62.201.110.59])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bdcec99e9asm352673415e9.10.2026.12.27.08.04.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 08:04:20 -0800 (PST)
From: Gabor Juhos <j4g8y7@gmail.com>
Date: Sun, 27 Dec 2026 17:04:12 +0100
Subject: [PATCH] MIPS: drop duplicated select of GPIOLIB from Alchemy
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
Message-Id: <20261227-alchemy-drop-gpiolib-select-v1-1-5b768dc175c8@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MSwqFMAwAwKtI1gZs8X8VeYsaowaqLe1DFPHuF
 pezmRsiB+EIfXZD4EOiuD1B5RnQavaFUaZk0IWuldYNGksrbxdOwXlcvDgrI0a2TH/s6nE2RGX
 VqgbS4APPcn778HueF5e+cgJtAAAA
X-Change-ID: 20261227-alchemy-drop-gpiolib-select-96bfacc45817
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Linus Walleij <linusw@kernel.org>, Arnd Bergmann <arnd@arndb.de>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Gabor Juhos <j4g8y7@gmail.com>
X-Mailer: b4 0.14.3

Since commit 6f25741b7565 ("mips: select legacy gpiolib interfaces
where used"), the MIPS_ALCHEMY config option selects GPIOLIB twice.
For a given symbol, one select is enough, so remove the second one.

Fixes: 6f25741b7565 ("mips: select legacy gpiolib interfaces where used")
Signed-off-by: Gabor Juhos <j4g8y7@gmail.com>
---
 arch/mips/Kconfig | 1 -
 1 file changed, 1 deletion(-)

diff --git a/arch/mips/Kconfig b/arch/mips/Kconfig
index 0b5f740518dc..c5ea96a222aa 100644
--- a/arch/mips/Kconfig
+++ b/arch/mips/Kconfig
@@ -207,7 +207,6 @@ config MIPS_ALCHEMY
 	select SYS_HAS_CPU_MIPS32_R1
 	select SYS_SUPPORTS_32BIT_KERNEL
 	select SYS_SUPPORTS_APM_EMULATION
-	select GPIOLIB
 	select SYS_SUPPORTS_ZBOOT
 	select COMMON_CLK
 

---
base-commit: 75a4086856ce8dfda60e09466f28820f7ac1070c
change-id: 20261227-alchemy-drop-gpiolib-select-96bfacc45817

Best regards,
-- 
Gabor Juhos <j4g8y7@gmail.com>

