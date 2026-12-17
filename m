Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797524691;
	b=KK9pykqBYNj74J0mB0PAK5EsQf1kIo9tpO5DV+GHgueu8UUtOhCiwiTltHm6gZ0yUSPB
	 fNgmUc6+/gj5AGG0yCc7TmoM4D8sFrm7FcgIqewjWx8mLy1M2Q8ESZ134Z8Xi859UV+RY
	 /hh+I+WAGN4yVURHShFDhcGD4SejEAtiU5k87Zd0cOc5XFRHO+RWqtpE4hvBdLTL6H9OV
	 TsXLjTTehgZqAp4kYUqkMbYmgw/UAIanNPdZP5DsBQgfaKxlMFy/xyXFySo0CrlcCniJE
	 JE1VaK/yqIilgL/ecvOSeCFZzpQEHthQsPYnfQQJhtA1lIfyh3z+cdUP1ClZzqL+Ryw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524691;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=isZjzNG3ll84ZNcS3INpU572NmAFwprg0mVYdVjhKmE=;
	b=f+zbA2bxRlkZFxWxAVsmIw4Ac15DgyEeNSywzOx3Jqm1boVAzNZXtji5fxu8bJO5UEzd
	 z14Xqhrpi9Z8YmoPJD3PoCXdz46lrwfVW49UTLV4X0RUzm1PY4yHFVjZM1JIVW2OqSFub
	 y7s8JgPmoowPjLqGg+Z91ZCuPvsbceGtolGmFmJMLFjPuRbMWt1dem6+iqamHLg/BRkCc
	 vJ7E0rdlpkEp70zU+gPIgOmmDe3DYMITRqmAc66kQJ2anZHHcTKvpeFMdeatpGffIYleL
	 XJl4qLf8IV1L3fiHXxTmauvW0FNUJGgbES0gIPtDoqGV/+LFNmA99dEC+3r/LWOhFsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KSj4TqJa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.69
Received: from mail-ed2-f5.google.com (mail-ed2-f5.google.com [74.125.228.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D24D5606A32C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:24:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D24D5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KSj4TqJa
Received: by mail-ed2-f5.google.com with SMTP id 4fb4d7f45d1cf-6c41c2b12fbso357107a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:24:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797524689; cv=none;
        d=google.com; s=arc-20260327;
        b=AUk2IikNhOYly5dChGddIsXv6OiQnFpT6tBTPdS7TOIDG2ofhtdZvnElPMNpRVEGsp
         mxq4Wx6yPIJ/h8vOS4NK95B3r8kDqRRCY49lRjXoaqP9l5jCPF91qdLkRDBiCNzCxd2G
         mHS+MuixZuTwrRyOU2XsqBNiHFvoJCJ7RZYvrdJB0Eku0gKTAjMs9qi00yFNFhKpVmZy
         /Et+MB9ouqS9LOc5ytP5JTAewbuxAzYyvaNBCuEuxPKBPrrlB9NKr+xzqmgXWswtv8UL
         edPKaUbr2cgnEMYYyYT/v8uBxuaGlEfaYng0BgOypstuLpoTrto1CaI9IW3V2m6CfYDL
         SXUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=isZjzNG3ll84ZNcS3INpU572NmAFwprg0mVYdVjhKmE=;
        fh=7Nrzc4rTaYIgivVDSANch9nCLOcyHwhuVGbWq+Mg+bI=;
        b=UoM0mgz4jCTtRgtXmBTxnFBfKh7Qe3CI6EHCbIHX8DbdbUqzQocys+7D4EFeZqjWdb
         0kKuxKwY8Q8dNP1br1gS4t4ihbySjP8Bguikp+Zc89lFd9Q8Ko+Cvla9vEgGO6vHvXaM
         YnaM/ToGOeHcJQPT8on7RI5g2tDBdFBKC7TYCnoV3Hdb6lQJ5P/mQND43407imBJp3DD
         VMXTyxuh/Wtc2fMXQ6KlwRYcq/y1oQxUXbZ3Pr/jrErbkeJN1pNpXohn0ZC7U/tPyG89
         3mHPzi/jujviNKEZJcJzjkxV7+hYrEp4/V+IO18eQ1ftm8XRBWORcDcJTgm53sNzEcPL
         73jQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797524689; x=1798129489; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=isZjzNG3ll84ZNcS3INpU572NmAFwprg0mVYdVjhKmE=;
        b=KSj4TqJaM2eBBviFMjLXYPgGWKlH6OeYpdyNymcCg+BEv2tjFLynjr6g0hsd66Q5jb
         HRCXXgzSnrjv+ed1sKuvMWjRdSJcTsGpoi9sMpkw4lmJ0bk4s6sLIFwyUg+aImtIIoqH
         scP7xvpqOVY6PNmDcVRz58Lb+xs9hCNxMW1f1KYgAyCUCl4a28m+jp/ROmVW2XwSuac1
         smyWbewGVVG19eY1pelpQWwIK0hu6DhEnPGSyRHelfSXIa98u73ei+VRuyyunlKcOACo
         m+uVqyVvwTmEXcDNfMgo2Qi4lOx1KQK2ifAuRrmlG7pVsgQCXOjlZQpqOLPT11OpupjW
         oY5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524689; x=1798129489;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=isZjzNG3ll84ZNcS3INpU572NmAFwprg0mVYdVjhKmE=;
        b=QCLehqQOEeVkHLo8/T88dxwtHDgGrr2EYTD1wcwk1jaFqxzmeSWse7XgqroHVdCKMs
         cVy+9BfPwElbFmSLlda8SXqLlWF/4OwQqq2Ja8Zo8b11LCmt1QM2hBYW8eMWrYNXLOph
         DKFDMu3vUJOOcpJQWSx2wCUbo6CWbY+moZr3vuH0DBolcHZxRwyBYH5rQ9fLqpknL2RO
         6RQUrp9znxUclqgo0Xln/O09s/nGN4aG+l8/3j1iRq76D4z8kIoXbwQy7EAxBcy2+bwz
         0sSm8QllHiD4kh6azUCb22NIceQnIbV9FidL8rMHDtY9CTLb2rIFTYDvO7keyIio97pB
         WypQ==
X-Forwarded-Encrypted: i=1; AL+hErHTtRKLRgWNGl3Lrj7mHQGCxcOcV17GR/jl7V2mkMp6Ie2QTpRqZbQ7kUKOKC1kkwZx3e+rJhvHKHWxdyw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGz68GKZno4GxQNrQla14pyauE3GW/HRLCpKZUzPyLCo3yXfOJ5
	fnxXzNd7pHfNEMaCIy8OwJz5+dNecPQgygZMsAiJNKzM/05D4vP8NvMcWWQw8EXy6kJfEZmUtFq
	L1+s0vgPVxR3h/uvWlXdpo0ZPbtmhgLY=
X-Gm-Gg: AZFdTZc5lYdlvFz/WKCmF1MwybJrjOORu55HW6f5JL4lydKgWG6RwpcaPIZScMfk4RO
	/0Yc+hOyjMJjYAiBsPh30vz+ZYKIR0waLGjwYrtJlT0TyVC7nDk4MUBKRANL/vkNGirIkEPclEj
	KZClgmlHbwXjaKkfyN/mp3NKFoAeynxIWU8DuuMliqJ8JHHCI1MExBTKrrnBykmgizEyD8DhTSY
	2gUP6x+DazoJR2Ue1+1CZRCTfW9EQnSCXnDV0TUJdTqK6d9eEKd5VVPmHns6PlI771HZcuBt1Id
	bOdrWvq70P4A83Aiesg6WtMRcoELwWEfUTT6bZTG2DLjxGpWR0URENeErRFUTV0clteslcCvcRy
	Vus5G5e2KI3TQY8JJOKFG0Mr590Q8rpxqcm+QZ+ZYZj49I2Jpxtcmn+s6sYHXZ1DYI/KR77mBS+
	2t3DM=
X-Received: by 2002:a05:6402:4506:b0:6c3:ad9d:f3d1 with SMTP id
 4fb4d7f45d1cf-6cb34c9aa31mr1523805a12.15.1797524689152; Thu, 17 Dec 2026
 08:24:49 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 11:24:48 -0500
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jiang Tianyou <jiangtianyou189@gmail.com>
Date: Thu, 17 Dec 2026 11:24:48 -0500
X-Gm-Features: Aa3M54rvI-hInycHeA2oi9APSjad5cojwcipfGivgbV4qbfBrC0kTw6pDRWQ-NI
Message-ID: <CANiBRxddcuzwQLyD25sr_vewG1qxnENYCO3i9Emvg7NqSoe9cg@mail.gmail.com>
Subject: [PATCH] pinctrl: samsung: exynos: populate muxed EINT banks before
 registering handler
To: krzk@kernel.org, s.nawrocki@samsung.com, peter.griffin@linaro.org, 
	linusw@kernel.org
Cc: alim.akhtar@samsung.com, linux-samsung-soc@vger.kernel.org, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

exynos_eint_wkup_init() allocates muxed_data with devm_kzalloc(), sets
nr_banks, and calls irq_set_chained_handler_and_data() before filling the
muxed_data->banks[] array.

If a wakeup EINT is already pending when the chained GIC interrupt is
unmasked and registered, exynos_irq_demux_eint16_31() runs immediately,
sees eintd->nr_banks != 0, reads eintd->banks[0] (still NULL), and
dereferences b->drvdata->pclk in clk_enable(), causing a NULL pointer
dereference.

Populate muxed_data->banks[] and nr_banks before calling
irq_set_chained_handler_and_data().

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/pinctrl/samsung/pinctrl-exynos.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/pinctrl/samsung/pinctrl-exynos.c
b/drivers/pinctrl/samsung/pinctrl-exynos.c
index c45da9f..a7bd47c 100644
--- a/drivers/pinctrl/samsung/pinctrl-exynos.c
+++ b/drivers/pinctrl/samsung/pinctrl-exynos.c
@@ -849,10 +849,6 @@ __init int exynos_eint_wkup_init(struct
samsung_pinctrl_drv_data *d)
 		+ muxed_banks*sizeof(struct samsung_pin_bank *), GFP_KERNEL);
 	if (!muxed_data)
 		return -ENOMEM;
-	muxed_data->nr_banks = muxed_banks;
-
-	irq_set_chained_handler_and_data(irq, exynos_irq_demux_eint16_31,
-					 muxed_data);

 	bank = d->pin_banks;
 	idx = 0;
@@ -862,6 +858,15 @@ __init int exynos_eint_wkup_init(struct
samsung_pinctrl_drv_data *d)

 		muxed_data->banks[idx++] = bank;
 	}
+	muxed_data->nr_banks = muxed_banks;
+
+	/*
+	 * Register the chained handler only after banks[] is populated: if a
+	 * wakeup interrupt is already pending, exynos_irq_demux_eint16_31()
+	 * runs immediately and dereferences eintd->banks[0].
+	 */
+	irq_set_chained_handler_and_data(irq, exynos_irq_demux_eint16_31,
+					 muxed_data);

 	return 0;
 }
-- 
2.56.1
