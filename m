Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798472975;
	b=5YJ2cbQOSpjyy2V2NneHu1k0Sqs9QJ8W1jei5P/rC/xFQnu+OeSPzCNLhlw6Y30WCElU
	 gYVgjF1k8DyFQKy4kkmxYFHAClQtae54Yui2L7MAf9v6Y6TuDvCX/Arr3IPY8MsCQd7Cl
	 abf0lidzfziR0n+ZxW0Oi7YZ3rQ9T/uCG7SrtIrDZcVUK+7n7t4PO2G4v2BZpabxWPwrP
	 xCX5FQheZj/CKBLFApyhngeSdxH0aG4/ibSZ3V9q+y5ze8wlLKGT2/IEDJy9o5X5MaC2t
	 L7lUm8J8nhxxYcvQExBlehlgufW8Kzr4qn7Bw1FV85W7sOk6lWlAyanO+iWSV2KyxGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798472975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=4hMqy72u1LLX8E3oOVHYAb5Frx/2e4bHaYKS03oeZiQ=;
	b=4wqawoA9AA4d7SCQk7vSSrlxOMMWCq6ue7S1IncDvs28zGgyLDmnFNQ7BAFVS0m/zk1o
	 R7dphQsgRnhQrVUYCR4ve4pTBTWvX+B6zvdDulEr9Y6L00tj9DaygI60EZfMHghoflXlP
	 iTVY3j4MwoDb0rOtYEhv1N9MAv8jK4dOUlkzyMleI0xVcFP05wIuSbCxKT8XF0q/kLbnP
	 ScBZpPFmp2ZnylIzCzZcJriW4oaRSiwDsST53tOOMlq0AJ/7JcSRuHMeXr3J9HOu0GbMB
	 z2HzSplWj5YM4hcudyy6IMa5f+/EAiBaXJAo54Qso3kwR3NyQwBSF4sgSKOy6u9qX9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MM8j3pxO;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AE0F606A335
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 15:49:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AE0F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MM8j3pxO
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso5006080f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 07:49:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798472973; x=1799077773; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4hMqy72u1LLX8E3oOVHYAb5Frx/2e4bHaYKS03oeZiQ=;
        b=MM8j3pxOC8cPWZJzcyg5hSMvOOP3CY+HxRXcxMaKKrReVk/mW4CyYoH6CZmT1kyRVG
         zscV+Eq0wYkMC+tJ3Xtb5D7bns4BSCWolkPhquImh5whJU/sj/gn49ET1zq+o/m0v3RQ
         FK/v1ICUVv1IlI/I2YvLav5BfFhy5VU1UGV9/8/+mZE5cJaaLvHzwXl80q6oEFJzt58E
         JQZrffUzHb1GX/fAabZxDgvdh3rrk87a53CzLIm4QgrFrTNtfqsE2u024alkFwBBUE+J
         dX6DEwys4bhyEh2er6/mY+rTPXB2ab1GZRY4C/7RAykmK+dGZHwMjNgsf+oE9vmBmGaG
         75dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798472973; x=1799077773;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=4hMqy72u1LLX8E3oOVHYAb5Frx/2e4bHaYKS03oeZiQ=;
        b=AogHILSpIvw2g51r095Pjw27CiaJLw9LXlDMARXGTR18XYQ8soCd4yFXBNgLx6kTsT
         eGFAA5fRveXEBZfF0rlcYWAf/BTJcZdPGn+zyrkT/7uLUGWbDXRelcqm/XjzMFDGg9OO
         2W8wC2Se0dwW3xXivV+uxx9ibOk+VrO8GLKaULcgQbbog0wgE520gE2vqp6zI5wpIzgf
         6Nc/O2oZkVcYQfgCZm48GbjTMBqLcwLhytp/zzBL+Id5/LbCI0Ta3I+9HlMFdSbuocx8
         7yEuwAkQxNuohR0hAEPd8i/L+8E+ys5pzISj4aU4su7yffVrq2+BnVJaHxMFsJdIDzs+
         u0/w==
X-Forwarded-Encrypted: i=1; AL+hErGTVv0mTrJA4nrQNhYk8RXbsgnXh7TtVj05Hjcn70ersn7fdnckBD4pqCYSwYc8dstmnLzFLIs1ia/mkBk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqgL/Xvfcov3JXbmwv1951QHesvLtGLoy6+RSS9ytOEdcJf0jb
	7jZWbaf4Dj2sgo4IZGSK4m/rFDVQPQmrG9AkB9lQwQdPjrZd6dMV4K3P
X-Gm-Gg: AZFdTZc0ht99ZDF08HrSuHpX7SPy1NrCa1QqvAPKUrkZs5PIZNtVDV57mlmXKhwvYzt
	aWPMfr2I1VQ8EdJmTjBMXcKqC7e9NxdtAYXJ1e+RqyiLHoYoMGHZUbW1q8S+IrgXCRZ63EeWeZw
	t6XqCpjGBfIbLHcswoZQeKdS69xF0j9k3vXE2Apoi63/29S4I5JiwT7MT14C/FUQq2cfPgO1F/D
	h0+Ql2wi6z/vsuyR6Kuzp7BiRnpO7/w9DUHckX+4Vn99ax2vhGNdtdTUscXlmxgOEW8TipkLbQK
	N38y9Lb6ycHMAfj/MQZ5KNyzwMQ3t9isVeqbpaa1hdkN5ni2OmiRpkYtYK587CdjVTGk2LI/BgJ
	d0f94HHa6wvckTOVWTiDdAftlmkBAIwuHluagfbIpkWZ7GZLrpC/as70NZSDBNGBgfKy5DgWcNW
	6aux3dD/EuWDPI3akUl+uq1NcjALKbTvGJJpraVF8AQcGSZKS51JDfwimqpaR6KB45h1oO1Pj75
	ReDMgDWEd8cNcSrap9hcykKmEO2lrxVNjFLfqHjLg6KWCULhR9IyF7gwQE45p5ua3ZhlxIKZlU5
	TPAVJfyaZg1ubB7mpx7jCh+DXH4jTp3lVyPU5pkRv6hyY9cffk0ozB7jSyX96p6MbUGmVGH1F6f
	7bxId
X-Received: by 2002:a05:6000:41d1:b0:4ef:d9c8:f7b2 with SMTP id ffacd0b85a97d-4f00e1d673bmr31853574f8f.49.1798472973265;
        Mon, 28 Dec 2026 07:49:33 -0800 (PST)
Received: from [192.168.0.253] (3EC96E3B.catv.pool.telekom.hu. [62.201.110.59])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ef86d7efacsm54301816f8f.38.2026.12.28.07.49.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 07:49:32 -0800 (PST)
From: Gabor Juhos <j4g8y7@gmail.com>
Date: Mon, 28 Dec 2026 16:49:26 +0100
Subject: [PATCH] MIPS: rb532: add early printk support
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
Message-Id: <20261228-rb532-early-printk-v1-1-c2b735c07bbd@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MwQpAQBCA4VfRnE0xLPIqcsAOJlqalUje3eb4H
 f7/Ac8q7KGOHlA+xcvmAtI4gmHu3MQoNhgooSIlqlB7kxFyp+uNu4o7FiTTFza3Q2kShhDuyqN
 c/7Rp3/cDZJQhf2QAAAA=
X-Change-ID: 20261228-rb532-early-printk-25b6d4dc750e
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Gabor Juhos <j4g8y7@gmail.com>
X-Mailer: b4 0.14.3

Enable early printk support on the RB532 platform by utilizing the
generic 8250 code. Although the platform is quite old, yet having
early messages can help to debug early boot problems.

Signed-off-by: Gabor Juhos <j4g8y7@gmail.com>
---
 arch/mips/Kconfig      | 2 ++
 arch/mips/rb532/prom.c | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/arch/mips/Kconfig b/arch/mips/Kconfig
index 0b5f740518dc..8be642c4fd08 100644
--- a/arch/mips/Kconfig
+++ b/arch/mips/Kconfig
@@ -1024,6 +1024,7 @@ config MIKROTIK_RB532
 	select HAVE_PCI
 	select IRQ_MIPS_CPU
 	select SYS_HAS_CPU_MIPS32_R1
+	select SYS_HAS_EARLY_PRINTK
 	select SYS_SUPPORTS_32BIT_KERNEL
 	select SYS_SUPPORTS_LITTLE_ENDIAN
 	select SWAP_IO_SPACE
@@ -1031,6 +1032,7 @@ config MIKROTIK_RB532
 	select GPIOLIB
 	select GPIOLIB_LEGACY
 	select MIPS_L1_CACHE_SHIFT_4
+	select USE_GENERIC_EARLY_PRINTK_8250
 	help
 	  Support the Mikrotik(tm) RouterBoard 532 series,
 	  based on the IDT RC32434 SoC.
diff --git a/arch/mips/rb532/prom.c b/arch/mips/rb532/prom.c
index 8c370eb180ef..5dfc82a5c56d 100644
--- a/arch/mips/rb532/prom.c
+++ b/arch/mips/rb532/prom.c
@@ -122,4 +122,6 @@ void __init prom_init(void)
 	/* give all RAM to boot allocator,
 	 * except for the first 0x400 and the last 0x200 bytes */
 	memblock_add(ddrbase + 0x400, memsize - 0x600);
+
+	setup_8250_early_printk_port(CKSEG1ADDR(REGBASE + UART0BASE), 2, 0);
 }

---
base-commit: 75a4086856ce8dfda60e09466f28820f7ac1070c
change-id: 20261228-rb532-early-printk-25b6d4dc750e

Best regards,
-- 
Gabor Juhos <j4g8y7@gmail.com>

