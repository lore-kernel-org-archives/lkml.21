Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797773377;
	b=PpfhsGhJr5C0HMATqBY8O8w9hTm/5OVGIXaF22A1EsN3SY39GWAf6pS4O/3nUJA0g2a5
	 TZPf+IfWXj//1varSXy+M7AREzq1IqPtyPoGSBRsE9IBEW/AwzRwi6cih5gUoVGT4kc5l
	 tsdGMy/NI+MK0FCvgq6HG4q41Dce7r6YAQTfEJf3xeUcUT4GnGCeIkfBmWSBkNZQT4hXm
	 U7SS/+BsbowomPTYvK8DTFBWjthkFfChJlwKyXWEqErrIbiMIuukYkZiLqss2dHyUIr2s
	 +RRfevug8eb8GRUQZNW0P17zMBQdXxYmZKXCNE3249bY9JdeZXLDONq8yaR6MSJcA0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8+aGh7gi477U6eMfRsJUWrUm6mtCrbl+HdDBKaL7wjo=;
	b=H9ehnPyNb4XgEC2KVKxsRrK2+Cm0AWD41tvHehzeHOK6JP62GaPi+MAsP6NHZYAu8JJd
	 1+ZErGvf3DWHi/idu6RxEkcFyFPUa/GiVbWbG0/imjnR/835Cw9vxE0q/iP8B8c4aWseG
	 i2baHa+XyIyLpsjAjH1vsXtPqR0/aF5EHfCnhbOXEzFKgVVZzSgt4pWZ+79NoB0/pIHPB
	 gQIRAL0y+CQ8++r/mdQV330ZNl/aJBYYSdLsIwqeQoDOpC+Ku3sSgI63quZ3WsWyD4wZ4
	 UIw5JryMTTQoO6cQcU5VJhpqawjXqtBGcvdWEkBtWhcqFmyCnRI3/Yt6u+kewX4lK2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jS2Wrhzi;
	arc=none smtp.remote-ip=209.85.217.47
Received: from mail-vs1-f47.google.com (mail-vs1-f47.google.com [209.85.217.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73F31606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:29:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73F31606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jS2Wrhzi
Received: by mail-vs1-f47.google.com with SMTP id ada2fe7eead31-7db7f87b82aso928531137.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 05:29:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797773376; x=1798378176; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8+aGh7gi477U6eMfRsJUWrUm6mtCrbl+HdDBKaL7wjo=;
        b=jS2WrhziU6i7x4sxaU1JEr4Z14zaa/EN/9ZdGeQfMI28OpCEKtfV0Fbhc3tTKNlHjU
         wjpdX6rdwH6z5xARcncwN9ATw43sLohQN/u6vv9b82t3FfXlG6FgiLMhZajvWf3W6sKD
         l8qjCSZiAF0sGNgRu5YWh7nn/G6fuNeA9NsGEU9QWq9fqszefEu1hGIsCyBingzGAq1T
         +giN7pLskZ7ZdBlYODijtW0PTXVMmRXXlClTdU19q19OHKpK318eFOTVSDeYWFKMFE4J
         ORc4kefv2Bz99Pihs/u7TgeaojaDONV8nAYiqrVS9V9S9RVoQPvQAvAH+wblImguftOO
         r1mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797773376; x=1798378176;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8+aGh7gi477U6eMfRsJUWrUm6mtCrbl+HdDBKaL7wjo=;
        b=lP/thn+R1cStTBbePf7n+L29rI6BozdOF7Mx13qlu/B6cFwHXDZ3YyVPenQZZh2iHd
         hl9g2R6DJ7wZbaO0cqzNsxkFNYr0NX7iqfvO6Sx9tXtkBxR4LJiYJXy+Afv+EinxPX3o
         +qEkrZNLK2hneh2Qndb7wnxLVPDRcWQxpe/exsd2Spm3unoqBV4v/QRnJB+tKPe6FBvT
         pSR/2ZxRsbym5O19Hdzt1NCprgWByyvH+YWPUgk/1i7qZIr8VYvqZ6Pmi96aWxoGHNaQ
         XRY4N9+mVRUBl0qEd7ziKm4MBpchzSAR1H+UvW6vxi7SvzgeSUakcmeI3dvxBOMlQAzZ
         Rn/g==
X-Forwarded-Encrypted: i=1; AL+hErFxYwkVaHa15viiN/4zj2nI2J7LFsjD7OzUmTZlTJAkhsuaKUYsfjt2J3TorBkwhFJwfwAel/lZukaukH4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgOIDF1WjZdQ2n3bUsDyNvSGLOufm345lOGgBk5WxEchlexUZm
	DgABg1Cex6x5gVXitSIc+MtD+/Q/ePk8bWOnPV0qnMawOVb0e2ArMlq5
X-Gm-Gg: AZFdTZf3efAYN3MQU/2mYhplHF84GI5Oyu21pAOmrq6SqN+pOUMmHi3WY0QVDzah4es
	JyXA/JHFWu8GrH1XNOvCSFyWRAf/nd3ztMX+5RlzAUypyIQiuSxnBlagbqPkjpgxN/kVXV8lHxT
	t39nm0xT5T4ja8Lh+ztaNx2QQIFbrqT7Md79rPo+PwoRTC16Ls3HSb4FH8+payE3dv7XxLkj0Rm
	Qvusfi+ggaXf1ueGEZf9VLbnJFDDpBjpu38l73Qott3y77QUNWYou+EZAZ1+UlDZoalXvGaykxg
	/i2Z8x2vIccHrZo4C4MokuleKlSmJYDzSk7DPUdLP9ZZhr8Zbub6rV07q8+inbYsNI+9v2SJmQt
	ojiu1guIE0bjmEBjv88T+BXkELEClanJ3OxNBJxxTI/4BHCvi94Hzgy4A4QEog+Cu6ZXvhg1q2C
	RaaF2Gq3f3OnCrS+ZM9b5DRo31rhLkB9pjR8glHzdQ60HcfWVvWah1crPJDE0i/ARIpCXVpWc13
	5T1aoSmkaqMXAgS4Vgn4IsCD1tjqGkUCN2xci0xSFXGN660Xi9cgIXg+S+O8chO8HE+B16EEPbb
	SNezT/nTeOVQUByFeRJvMYRcCy8s1CryuKK8UD7Jf0GATPJACqZx8hMCEAdM32+JpBqaWvHf8B7
	4zEDlaRtB7A4/a4jvcDwblCPlF76d+xUjyroiFT8ZCCZ+p7vor6NSoQBZJpH5PF4zUwDb/TysX5
	TYLJshKFI7bberKeMAtm8Vtw==
X-Received: by 2002:a05:6102:2924:b0:7be:37d8:1567 with SMTP id ada2fe7eead31-7dd9302672cmr729242137.10.1797773376205;
        Sun, 20 Dec 2026 05:29:36 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a359267fe0sm1096366241.11.2026.12.20.05.29.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:29:35 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH] ARM: imx: mmdc: bail out and disable clock if of_iomap() fails
Date: Sun, 20 Dec 2026 13:29:21 +0000
Message-ID: <20261220132921.11273-1-davemadmaxxx@gmail.com>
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

In imx_mmdc_probe(), if of_iomap() fails and returns NULL,
WARN_ON(!mmdc_base) only logs a warning and execution continues directly
into readl_relaxed() on mmdc_base + MMDC_MDMISC, causing a NULL pointer
dereference.

Return -ENOMEM when of_iomap() fails and call clk_disable_unprepare() on
mmdc_ipg_clk to avoid leaving the clock enabled on the error path.

Fixes: 9fbbe6890c88 ("arm/imx6q: add core drivers clock, gpc, mmdc and src")
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 arch/arm/mach-imx/mmdc.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/arch/arm/mach-imx/mmdc.c b/arch/arm/mach-imx/mmdc.c
index f6d993b9b..4acf5e9f3 100644
--- a/arch/arm/mach-imx/mmdc.c
+++ b/arch/arm/mach-imx/mmdc.c
@@ -560,7 +560,10 @@ static int imx_mmdc_probe(struct platform_device *pdev)
 	}
 
 	mmdc_base = of_iomap(np, 0);
-	WARN_ON(!mmdc_base);
+	if (WARN_ON(!mmdc_base)) {
+		clk_disable_unprepare(mmdc_ipg_clk);
+		return -ENOMEM;
+	}
 
 	reg = mmdc_base + MMDC_MDMISC;
 	/* Get ddr type */
-- 
2.43.0

