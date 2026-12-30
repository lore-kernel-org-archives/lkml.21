Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798608182;
	b=3fJvnqbaFOozkp1l4dg9MGjWxIF+5KOUVvRYL5uwgkGtqKdYfxS6PmH15NdQ1kSqDN6p
	 2k78mBl8Ww90pzyFBS6lOfhKyXm1Ox9ukxXDh662DuISncnPUActJDBtQhGiXfT52Y9s6
	 2DUTU7KsEvcoMEB5ffDXdwVi3R9UDmqZBoyu/IXP3bP9sXO5jM8OotFAQB5Q0qfFzq606
	 FG25A7fCSfcZWdtllS7AHA5YNCGLwYCQlzTfNvJs497Zdw9nJpAXpvTBTX7veHTtq5pYu
	 mzvg6zPZFnC67K7FE6Y3nMv/wK/yzfS5LH3BIydBLgOLW9C6sEUMX350xVOhDD3CPvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798608182;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=s+iSfzDHm8X4Oe8LtQNYMXG43sAKXvYLwCga9BXi7hI=;
	b=YyGV01yZLYpf+lfQN+SzQgSpATe4nhwqB89fD50a+lu6Yh0pFg7g47jZquR1S3udu5Zb
	 a1D+yAFL5ijWJ4SKW/4HGgjN1DJcAAbb/QnGiVTWwqBVK+il/nsmoGrrcK30IwUa/plQk
	 hEebQ9dThjF2cZexuo3agX+0CuzHEveLJohYYlsXsyA2TONEcBABhgSXEuqc33Ge2tlM2
	 7+iNChePM8R24C6J1p7vhWwJgfxFp2miAgBR0WDPhs532CzAFKnSNN1yAZvp1Sm1Cc01x
	 wfc1IJbz8pqjUJvEpv+t7rTzJDmwyPNNLzY5f8ax0+rQKCZcGWGIdCm0nPJ0n4poTQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WMu5qS42;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E3B9606A686
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 05:23:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E3B9606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WMu5qS42
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-75badb9eb2eso328013eaf.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 21:23:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798608181; x=1799212981; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s+iSfzDHm8X4Oe8LtQNYMXG43sAKXvYLwCga9BXi7hI=;
        b=WMu5qS42PNLK2KNWuptr11e9m5M1EzL9R0+z1AERG87a8+tKMKyxWIgO+5vOrrDAHH
         IReIVmCDCGVFx+bah3ExTbi7mZowsVX3g53kPD5moDPCtE3RZpv3IUGUoscNkn9GIsLk
         /x6GzuK/Y9qejck5SSGCmMGsZoF3OoVBh8xWqJtMMMwXTYWUrPZPbMVXvLedfA6T4bRR
         V30LKFjoCkU7TQ++THqJhpDixQyhEozNo1/DLYPqfyQ9kQtMzGn86mUe38pUSdH2fyet
         KBc636N0e4L2d/Ve5UCoN+tHLnQl/f2fnMtONlZfcE/CgbFkH7fK0uAMu9A0d52WhBvU
         zSHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798608181; x=1799212981;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s+iSfzDHm8X4Oe8LtQNYMXG43sAKXvYLwCga9BXi7hI=;
        b=nb6XrKuFo2Wj5JI9MHSx5gJCzMHjb5dzSLQNf1p8pmqiqC3QYnvjOefLZfv6aJpDvz
         Tly8OVg+fEIwJRPZjzLG/jaWMIloCRrc/pON88so+Rl0tWvlxuctlEltA1uw0EKLzhn9
         99OgbtSEPZgdAPIkgpb+km80SokWW3Pn9ue6uTho5hgUB3w0ruuvRCf0PMxDIM6JLoDF
         cAY/QKrt9QaQ6KYaZMsqm9lqe86JuWwlU5X6VIRe8IoSrS21ugMm6RmwdMZ17Do8iCO1
         SRRe7AWwe0h6EnhwvA4nzMa58xyWhpduCPKqHyttFqGo9Zp3X/H4BL0eqr40hNr10pYa
         Wb0w==
X-Forwarded-Encrypted: i=1; AL+hErFTh0dRRR7P/hVOkmBbniY7dFPxl4PK4elOUPQUEa5Vgnc6JacbPuoLpoDC5keAXn+fGM2oftH86h0VO3M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQJQbZjjtCVE4Y8Y3FIlyq0Gzcuw7onCHX+54wpsYeFLEJkqJr
	D+zGflwoDYf1ThNt6ZeifOdXOU+5DWQ2HL1hnFfjJ2ahyI3YY2h6QGAA
X-Gm-Gg: AZFdTZe7HSkZxGDjSWyClqpMN3MJGaZsX2FwvZ/pzh1oAGBx39/ir7mVuo4317H8uK9
	NNxmJeydTXNfBOuiBtEAwP60sIFziUIyWcjIonFdP0fN3RsYuDcDoH++qcQFvDaZy7bdKqvXQZA
	VAiap+BNl/7rFxScBMq1GgysACqUzBnP+XiEt5Y62QwUMBEpfLM5p7Zax0q/mALBFWkyJi+tHQd
	Bx0FvKKdzNuWxzJDed8BVYSAILmv0GDVGl58QcSNDiE5ponTH7ROQ9fz3VBtMykQWb2zKxjPW9k
	3XxHCnYCf4nfAxw4D5iRJAstjjY+vPX2pAdQpVG4AJdYOEjXnehqXosgem70dLblr2YMnkMBRdY
	You5XS093Y15TwsMpvCVs91iq0vK/4/qZZO1KqL829/C01xAtusaUcL+msghC6gTw5VoNYgeyZ5
	CJ7cjq6PjfFetJDwGd/jFqxkSW+FFX6aEmg+KVXmwRsQu+ZIJfX400XexPA/pAgCrMC4koCbh2c
	PQZ9lHC2WgpIpg1/XXbZAUrRHiUFk17rUDJGCVn7LXRRkAPzzkwLs09E8YH4MTidkmz9MURSCWr
	RSvrx2TfQowDUtTYWp1ka4vtWWEzxOPjT9Vpzo4LzFGL8VR6djrkQolfdBz1yLi30jkl2xqpSw7
	kW5rBRxnAp5pmZ45A8IulaKsk1gdOKCAdyaAhruCFiltazXn2/eIKF5fWJ0HISxh6+QDh9/LR+/
	eNcG0FuTYJ3jwe
X-Received: by 2002:a05:6820:c746:b0:6dc:8f59:6ba7 with SMTP id 006d021491bc7-73ac7ca3711mr13014764eaf.73.1798608181438;
        Tue, 29 Dec 2026 21:23:01 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866540e8e91sm31176686a34.23.2026.12.29.21.23.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 21:23:00 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Jacopo Mondi <jacopo.mondi@ideasonboard.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Alain Volmat <alain.volmat@foss.st.com>,
	"Lad, Prabhakar" <prabhakar.csengg@gmail.com>,
	Sean Young <sean@mess.org>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	linux-media@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 2/4] media: stm32: csi: disable runtime PM when registration fails
Date: Wed, 30 Dec 2026 05:22:45 +0000
Message-ID: <20261230052254.667640-8-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230052254.667640-6-oss.patchbox@gmail.com>
References: <20261230052254.667640-6-oss.patchbox@gmail.com>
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

When v4l2_async_register_subdev() fails, stm32_csi_probe() returns with
runtime PM enabled, and the next probe prints "Unbalanced
pm_runtime_enable!".

Disable it on this path.

Fixes: c631dc74b069 ("media: stm32: csi: register subdev only at end of probe")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
Tested as described in the cover letter. Two other posted patches also
change this driver: patchwork 14738665 and 14628544.

 drivers/media/platform/st/stm32/stm32-csi.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/st/stm32/stm32-csi.c b/drivers/media/platform/st/stm32/stm32-csi.c
index c2b506e46f16..591da51337a0 100644
--- a/drivers/media/platform/st/stm32/stm32-csi.c
+++ b/drivers/media/platform/st/stm32/stm32-csi.c
@@ -1052,13 +1052,15 @@ static int stm32_csi_probe(struct platform_device *pdev)
 
 	ret = v4l2_async_register_subdev(&csidev->sd);
 	if (ret < 0)
-		goto err_cleanup;
+		goto err_pm_disable;
 
 	dev_info(&pdev->dev,
 		 "Probed CSI with %u lanes\n", csidev->num_lanes);
 
 	return 0;
 
+err_pm_disable:
+	pm_runtime_disable(&pdev->dev);
 err_cleanup:
 	v4l2_async_nf_unregister(&csidev->notifier);
 	v4l2_async_nf_cleanup(&csidev->notifier);
-- 
2.56.1

