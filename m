Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916503;
	b=VgCFZT8bOvETOWJXSAuyB0Z1PMHEMwRi0xF94wWXp6SvIraccVCJPKyVt+2wjnwsblUt
	 OF0WrRrYYdRvD3OIm8uNN1bJzM9s5rn+IiFfLwuweSoiNvGb3/Y1A9CaulHX2jZI5w7wi
	 kL1k2oyq5hQHa93D4MNEHfFtGGa94BLh8hAWJvfYhtIIJZq1tJeQMGTqN4eCyq0bzpkO1
	 TSIdOmljQW/G1BbwpNaAcxoIwOGJOuJLJFY6o/lbh7WlCvNMdQBJf0gRmum1FsaH4Ixaa
	 /jJ897GWgStm7GJnt446mIPp/Exn6YN6yjZlew76BM/B9kG2ypCOYdBJDm3LcfbzGsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ERz+7d39QrWBXSIHaDb+h/HkiaxDRemKHbEpai5Bmg8=;
	b=gb4Au9TO3N4CWqYkoBMlFABWEUvweW3LEBsQTROopUcHtC7gcXB2rf+a3hfM/ZLwucoD
	 7tNeCfcibzhW3hfW5LYTkS6HOkpKgCZMSopJMGyaLDneZort3CgF1qisqbKhUkLgGjTxm
	 kvS+lQWI/jC+xjFz/wL7Wx0RACR+fAuX7bi4RpMCHMXZ/gnR30OyvBAbcBvrn19Cg9jPt
	 6sST9O2weN5IBc+KMf1J6r8Z702cGmyCGduHjC2os6TY3KSrRbKEe6u4W3cUs9J8IgW2H
	 qX+IkAuKpjiD2mDpW7uYCAVaUbHfPs4Tf9lo+nMtYLfeQrNOPES3fkBhPsXh7EoPqpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fpxgv0Bq;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17102606A327
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:28:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17102606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fpxgv0Bq
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f037bc348dso19228915ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:28:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916502; x=1797521302; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ERz+7d39QrWBXSIHaDb+h/HkiaxDRemKHbEpai5Bmg8=;
        b=Fpxgv0Bqtj5MMxTskxsbE/F422ImlrcIUxvoDdTZK2RVh0+pF/nb8Ygkyl/PKUemuG
         Tth9ZFEq1tZ07H0SKKADX1IH5rhS+47oIDitXRZcwacrUkM/cMRMCyt1PIvZPc5GsnIH
         pSwgXg+VbgaS3FsGDIfXkOFshvx1LVyoaKavlQCgD0++V6hsN2f3w4Qa3iZkC1Ij2s86
         L0X8dWbQMsVORRPzraRcWPgZpTrSideUWyjxu2t85z9nBzTbUpt8xzpV1fYfcXdiBuWx
         RTTDcOPc2aQ5CaKtWuzGIaQ0DMmkOpV1MEyiEDbq4JJIsPShjkcBaUyxVRp1BAgosHQ1
         v+1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916502; x=1797521302;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ERz+7d39QrWBXSIHaDb+h/HkiaxDRemKHbEpai5Bmg8=;
        b=ZRYeGipLSSFqurcDUPbOtNDogEfMCjVEIGkIcKojSK4YxTRQqH3zMQMPmRbFKby/Ux
         IvbrbVaTk/CVr+M5Pk4js67CybGKu1jhxhOO+Cp3QC1/og8poIKbOotZHZ0HI6DPqDi2
         +zMaX/uq4itRWKYcVXvroqZ+3jG0QZnAdKT3u7tG5mCU/qSZ9IBuTTNzQeqKHjd4C1dC
         jlSeMKZVflbme8elg2EU/bSEGuPxsZrkBZ4aWe8lQth8BEKZcAot3Yr+hH5CrjqaUC1D
         sPbq+QbzNekudLypcJqizdAWlnt173hfKsaDtIUq9vbs+ZYJlxPPx3RziVXMxlem50Ak
         07kg==
X-Forwarded-Encrypted: i=1; AL+hErFpRAt0FlVXoN9my+K5H02uTmVTLMhAJyen/W3cJxT3HfkIsqgV9jmOW/v8VQVbqP4D1Wd3pwyQipnG0ns=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpDyY+SoZyLLITVuj2+TC9pKjJ4oiNPrUqCzljKBBPm2BYQuSK
	8XQmauy/IHvd/qbyZMsm95WilQA7ou6/LySq3PhEHwHQPkKxKuW48S37
X-Gm-Gg: AZFdTZdK6eAnueHx/tVIa1MmlTpABrApWr7wfaeEHQs5n8STrRK2ObZaA8Nu+4UgzYD
	4REHZGVzhO+aSD8VMZYAw04AMBAZ3Qdo9tV2g8lsmBIuIHB6iEVaeCZL1HYIJB4mcRdqsw+Xr6Y
	y8sjo1CxsCQC6Az1y5FNr8huQyU0E+mTjcdrKPdgSyRl1P1a/b/A/eh0uxvOHAoPfTxqVEOI4Fw
	dtxbm7ZaWLtra3Rp+sIRcqsNJqT1QBJtakr9OH93LCa9Hd9CdWE9+ZdWgqV1qsrCr0Bqw3Ms0xB
	mTNZXJKnIQMce2ks2vSN4zfJ8Le80oGCai+/zQ/mAV4O3LN6a04A5ES0CwTXy6XOqjvjUBnXEU+
	UingXdgtEsGRmDUF/nCW5ze/DKzGtD3SX/EMBPNmaGmkmhaN4+SkzMtJ8uG5M5PW0UT1bZIPDIs
	YBONJHtOJV1DwINCEfCYoDw7v53ApRTwpJx9XugutMZc//4I7C8ezUa9W0ERE5xQeRNTgZmRZM1
	yEemsOhNcTSYUOoa7AX4qUGUoguBaOG19M5PEov71v/Zr5WbNl9NWY84umC4Qf0wfKiUe9hYleE
	exZQs2OPy6hMrhijq1KhF/Y=
X-Received: by 2002:a17:903:124f:b0:2ef:da10:bea3 with SMTP id d9443c01a7336-2f42c42f497mr74539105ad.11.1796916502253;
        Thu, 10 Dec 2026 07:28:22 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm42142135ad.26.2026.12.10.07.28.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 07:28:21 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	soc@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Harry Bit <idleassetsd@gmail.com>
Subject: [PATCH v4 6/9] perf: arm_pmuv3: add Phytium FTC310 and FTC664 PMU support
Date: Thu, 10 Dec 2026 23:27:28 +0800
Message-ID: <20261210152731.95070-7-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210152731.95070-1-idleassetsd@gmail.com>
References: <20261210152731.95070-1-idleassetsd@gmail.com>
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

Add PMUv3 device table entries and simple PMU init helpers for the
Phytium FTC310 and FTC664 ARMv8 cores.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 drivers/perf/arm_pmuv3.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/perf/arm_pmuv3.c b/drivers/perf/arm_pmuv3.c
index 03359e078301f..b19dccb1a9198 100644
--- a/drivers/perf/arm_pmuv3.c
+++ b/drivers/perf/arm_pmuv3.c
@@ -1559,6 +1559,9 @@ PMUV3_INIT_SIMPLE(armv8_rainier)
 PMUV3_INIT_SIMPLE(armv8_nvidia_carmel)
 PMUV3_INIT_SIMPLE(armv8_nvidia_denver)
 
+PMUV3_INIT_SIMPLE(armv8_phytium_ftc310)
+PMUV3_INIT_SIMPLE(armv8_phytium_ftc664)
+
 PMUV3_INIT_SIMPLE(armv8_samsung_mongoose)
 
 PMUV3_INIT_MAP_EVENT(armv8_cortex_a35, armv8_a53_map_event)
@@ -1614,6 +1617,8 @@ static const struct of_device_id armv8_pmu_of_device_ids[] = {
 	{.compatible = "brcm,vulcan-pmu",	.data = armv8_brcm_vulcan_pmu_init},
 	{.compatible = "nvidia,carmel-pmu",	.data = armv8_nvidia_carmel_pmu_init},
 	{.compatible = "nvidia,denver-pmu",	.data = armv8_nvidia_denver_pmu_init},
+	{.compatible = "phytium,ftc310-pmu",	.data = armv8_phytium_ftc310_pmu_init},
+	{.compatible = "phytium,ftc664-pmu",	.data = armv8_phytium_ftc664_pmu_init},
 	{.compatible = "samsung,mongoose-pmu",	.data = armv8_samsung_mongoose_pmu_init},
 	{},
 };
-- 
2.47.3

