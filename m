Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798608184;
	b=Cvg7OT70HwmzkQmSy2ZM5HWpw+4IIHRa7u9V+4Fu4GOC4wZgB6cm40IX/uzRD3Qlyo9U
	 GsSf20Ky42Jtk1Q+c1UaBancibFUjjLfoz52BQPKgkxXb2Oy9uP+jXl3UdnqXB62b8rdL
	 yMta/6B0VDrOTI/3H/eGPR5xqHdG2pa3oR/9MHIGLPwe+8ZK/+usppbIVkhS7oZUB+wyS
	 BVYBaJqP1p+7skO4wUbyxrBN2iU42QVPHSdzgVb6KBdUvV+cIQrN8zA7uUyPOQATB+QKL
	 3NAhGgfQA8If+xQJBxYXk+pCYPHsKqV8RroKfNfdWnBjD/5h8cG3dcl4E6Y+V8r+E6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798608184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e4uzmZyWdtDq1sr0BJtbs8XIOGoQXCeYdxk5wKLZVaU=;
	b=NCe5GqlQiArtkGfQjMDHzkJkiIyNYQIK+b+4MOz6l9ZyBPWriC1P4H3dwVL52VpckRwV
	 LfeQF7sOVI6FRcKqksJykbmyT/YJJD8oVFneHdfPYVye35JxY0rTaXWtWl+OTX+4l5ulf
	 pdMZCRorqfDQ1rnQbGrJVK6VQ4vcHgoQOjGByGgT31aUaFjo3Z9fGzjf3Gx79rm/MjLod
	 wJ+zyTlOT3QugbmiVa+TW0oW+kJVYs4Plqx1XIZgR3HljVTrQOaKeWU1qXh13PeiQVDKD
	 eq83RCroXWd7vt5J9yZcj+bjgHOCJrS+JaqiyLvITrr7Aj9D+gk0nCOJKbaNJ6Kjg1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gEwXOkyG;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCB1C606A687
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 05:23:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCB1C606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gEwXOkyG
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-86649c37069so4714519a34.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 21:23:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798608183; x=1799212983; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e4uzmZyWdtDq1sr0BJtbs8XIOGoQXCeYdxk5wKLZVaU=;
        b=gEwXOkyGw+EeQ9ghg/ehS84Mn6hlWl2ZkbgH87TPhNBmknF+P8ZOsjgEBtWromHmL4
         6W5aCQLrzb/tTxTd0UFhz4vZzquO/dmzKJVsZV1HssffiSy1GD9JXoIWkqGmSySad2mX
         Wqb+YtSx+CtKqs3UqUzeHvre5QrV+SkgBNzbKc/LvAYukNr6PxiQSANWKXnGdoazU1Ml
         B5u0FRjoloZkuT3c4+CzS3GWTmE3o1sLxVRsZRY2OxBcUYL1HC/wocTDuZ2jf1W+xvaY
         Dx27tIrdHNNgg4w6uCot0l4xcAd/CDUbtO82L58ueBQyrFJFOZ5smCPqy974W6AiZce7
         ElJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798608183; x=1799212983;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=e4uzmZyWdtDq1sr0BJtbs8XIOGoQXCeYdxk5wKLZVaU=;
        b=IQ7uA6BCpjNucxIbthnYluB14twailic+uiuI5Kh++S5sGaENZnOfTCh+H1rscdYVk
         g5/CTsx9YIP6A3FBbJHozHQ4ODmlNP7xVoAVCyxhvRg+eL/8s7w+HejkEAqq72gjEb/b
         i6pOMWUzVX6bvmkwu1RH5GihTuG9PPSgn7brwRPCheCU7qAGkIBKmKbYY+3Hehg78cUT
         n3ATt5vx2rOOdByexPEGc62qb/IJMtHjWxJmR67r0ZHqmjeGfbcEqKMwbeUnZEBJKByn
         4kpBUHdkOr6ELoBqzwlzEbvaDZR2tEnl7h57Hvz2vc9/aHhRUps3rZkBnksz45tKC8z+
         i8Hw==
X-Forwarded-Encrypted: i=1; AL+hErGw4WsxMwPTITkf4HkfxZ5wwtGJvJxrDWpdWTkd6n8Gz6fGHu1Bgmr7ehVvYuOIr6X+5lYIQOV5E3l0FuU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHVhrIKUxEtU8FUEisXumtV4gEdueGa+hVkPJ/SSEVgQTthlAl
	vPhl00vrT+xgZpVjA2A6Tbw93ZcFEXQeetIglcFPpJaEUXBLtWV9jx6a
X-Gm-Gg: AZFdTZehUIWh5ur45tS+Z9s36LCk6Kh7XfO5vVRtpYPYvOhDwUMOTt8+P7XlqJzRzVD
	RWMMZARDkeWSxXoKesMgm4na+6xKeMM6lJECaiMaTKBkPuQDykGheVbqcJGH8KMGZIWfc+Srl9M
	3sozHqHe3zV9oXnwdipA/+TKl5yOGxHaP1r55oHmtzuRZcKD3MeDtKWyvbzKbyJGqAz/il7ruWs
	612ziLryN2jj9I9UZSNtczH//Xy7WHCV3mXAzrDea9ZoVvGyFCgxChGSCkO9JmhUpYBi6gejMby
	mASswMLxGD3TRln+BZltOHQH36H1MfAknV/0uui+gElFaeRLNLAERTe/IOSYqVJGVJdgbhbEAJ0
	9qfZkT2yuJMxC/SssG7roxohmitDyAMp9Zmsevk3Pv/dQf1AKY3k0NkPUinIzEMDC4yVrYmBF9A
	7B+EqaConGULU46P1DSQOQQsE8NtWC/c07RQX9iwQNEjRG3wgWnPK4uR/gFVVU6pAYw6H5RvjdT
	RYs3wylvNxK+65TwoFATZwYgDQYLut+zMeCNAwuxYU3sIaRMBFrBgl5YwEGwaB/g7OfrMkQg/xl
	3bts+0/Niy2qORyvM5IC8JVPTIHAT3NASf81qm8PvaCHCkT0ON7f9malnD40xRr0KOilkSX6tCX
	0fqY5GZLC+SZS/RxNXUnZRLDtMltOo+o1exwpTq/Gg/ruW0J6RyROF7LJO0P4DYZxHpJZ8OKK+Y
	oiFmZPgTlA+xOt
X-Received: by 2002:a05:6830:2642:b0:865:f391:4f3b with SMTP id 46e09a7af769-86683ff3a14mr23655081a34.5.1798608182769;
        Tue, 29 Dec 2026 21:23:02 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866540e8e91sm31176686a34.23.2026.12.29.21.23.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 21:23:02 -0800 (PST)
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
Subject: [PATCH 3/4] media: am437x-vpfe: Disable runtime PM on probe errors
Date: Wed, 30 Dec 2026 05:22:46 +0000
Message-ID: <20261230052254.667640-9-oss.patchbox@gmail.com>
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

When a step after pm_runtime_enable() fails, vpfe_probe() returns with
runtime PM enabled, and the next probe prints "Unbalanced
pm_runtime_enable!".

Disable it on these paths.

Fixes: 417d2e507edc ("[media] media: platform: add VPFE capture driver support for AM437X")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
Tested as described in the cover letter.

 drivers/media/platform/ti/am437x/am437x-vpfe.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/ti/am437x/am437x-vpfe.c b/drivers/media/platform/ti/am437x/am437x-vpfe.c
index 83450f1588b7..bded694af0f1 100644
--- a/drivers/media/platform/ti/am437x/am437x-vpfe.c
+++ b/drivers/media/platform/ti/am437x/am437x-vpfe.c
@@ -2440,7 +2440,7 @@ static int vpfe_probe(struct platform_device *pdev)
 	ret = pm_runtime_resume_and_get(&pdev->dev);
 	if (ret < 0) {
 		vpfe_err(vpfe, "Unable to resume device.\n");
-		goto probe_out_cleanup;
+		goto probe_out_pm_disable;
 	}
 
 	vpfe_ccdc_config_defaults(ccdc);
@@ -2451,7 +2451,7 @@ static int vpfe_probe(struct platform_device *pdev)
 				     ARRAY_SIZE(vpfe->cfg->asd));
 	if (!vpfe->sd) {
 		ret = -ENOMEM;
-		goto probe_out_cleanup;
+		goto probe_out_pm_disable;
 	}
 
 	vpfe->notifier.ops = &vpfe_async_ops;
@@ -2459,11 +2459,13 @@ static int vpfe_probe(struct platform_device *pdev)
 	if (ret) {
 		vpfe_err(vpfe, "Error registering async notifier\n");
 		ret = -EINVAL;
-		goto probe_out_cleanup;
+		goto probe_out_pm_disable;
 	}
 
 	return 0;
 
+probe_out_pm_disable:
+	pm_runtime_disable(&pdev->dev);
 probe_out_cleanup:
 	v4l2_async_nf_cleanup(&vpfe->notifier);
 	v4l2_device_unregister(&vpfe->v4l2_dev);
-- 
2.56.1

