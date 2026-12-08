Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796773568;
	b=ZyoXLr+3e2mgE5Qj/kqkd3Szc7reW6saXTCMN8vpSERCovH5vVAuZjDy4xadBmSI/l+Y
	 WKt8SM9k1OFjiRQyhu33M1aEdlHo6AEp55WBUOlp/YT51dxfGpffhOxEKvqwRxwz4Cen+
	 effVmQx8rAIr7Cf+oJar0xJ5pPZH1faU5t9qD6TyZSEhTE7cNJOuZg/RJt+pGp2CQKEUX
	 D9BSHZ0gqIptpYrRmBk7uSkCauZwcf86DWWLYWKouyzHuTHvW1tQRzLaOffbtPwuU5pUU
	 khBKqkAg77nZQYNeKZ0nrVRykpbEBHrBLJYCSLxc6vsbrHsuSvukj2vwnYg22sxSu2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796773568;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=8HKtzK/3/42H9viku4AehPgDKSqIpShAw9Th74dcE1I=;
	b=FIHgIvySYQWh7j9VgS2TNgFJuAOhLr0Uoaall7MnKdbPmv5/9ilYdBSDAnuMT59ErXIT
	 /kCX1unmpizXFWe/HUTekHH1afhU+pdX+96qbLNO/v89YB5O1F7jV+2b943sLklvt7PJ5
	 X9htXKd/PgntAPY6gHHKo+mFQDbD6Jpy9BOXE5HfGEdybrGNPbBdyIk3jUCDmakVvgeUt
	 tUmhh7xcJPp2vTEUgL774fy1NLKJ22tnuFuTjxfljoOmmE6R4YEaTr1T6PDYz/4Kvwoa4
	 r6ON6LKlQZA6+BQsEte+intFi5cGnqjLB8oE53+3B5+dYODqO8F1KK+rVX8HqPZYS5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=K3w8SnCP;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EA28606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 23:46:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EA28606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=K3w8SnCP
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5fdc87a66so630663c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 15:46:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796773568; x=1797378368; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8HKtzK/3/42H9viku4AehPgDKSqIpShAw9Th74dcE1I=;
        b=K3w8SnCPUV2DA9ZdxiQlljFk8NLD5Ku3v70Wjywh4GwPJx2vf1ZFKdIJQHKiKULPCg
         rEoMFBjvAb47YmduDrioUGHhS9xpThiHfr8s9FR9Fs8tCoqlPMoAsQeQKFYdCIVeJ5Rr
         C5zsadEdgCV32vIkl/4aRJdMJKPGcqJHJB9jrRwPLaF5Yyk367TTdEB6tFWWsMJf/Dy9
         HwafNFYmlzCfnmT1is2oGq0VYyUq1jRd1JDRqPCkbxVvqc0JuSp/FQk7PHbuQptMeGOH
         sAjmCh5lvZ1LDIQXipVL60280cPBvv85cFtiZME/TE7tmPlQ/cY05CvY3VOUZSrEjwzW
         QChg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796773568; x=1797378368;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8HKtzK/3/42H9viku4AehPgDKSqIpShAw9Th74dcE1I=;
        b=zWDdFnH8R3WMXNqKf48IrYky2GvMgjPlQlV7Ui0lFXzEOyIoe6vfPPaPF8UII7CpgZ
         aas7I/7T+2mvi6GPOe7ONvD/NbWHnGjMe7BV2iMMiIT02eQfHdIcD/uVbADrHpB/3ex0
         EsnoD3vJiMITRZdAhY8kbX6NQClHPwmsjftNHQmpuY+KdnDWHkoOWL45VVQOsiFx2fUv
         TqOu27BGUTApW/p9mGmURUbMouX8IxsTdo0P3GjcBiDiXvbuRBDVJD7nO1RObz7iQicI
         vz4SHu1221q8X0Z0EQmKEKAoZPLNsko2SNyvCAq7Md3ItIjZ+75FpqrJiTV0e1OkGLyQ
         Yyew==
X-Forwarded-Encrypted: i=1; AL+hErGmrTrLLGNkTuZSYo2zkgQ4/o6ZK3x2ZjAcSo3RJju1LO3Vwi2dk9YPBD192izoHsRPvOYEEKQ1QuKso68=@vger.kernel.org
X-Gm-Message-State: APuU4Z8gbcNKyPHuRE5sNviQOGlyEpqP/vEKBbZDdzJyDNhpeSII9ogt
	HIM7XRwyuoMM30Ey4TuwqlA11Y86J31wkRxoFWx4vAerrxCWf8ZyGizrRlBChH41NCZRRiKInFh
	1XA==
X-Received: from dlgo1-n1.prod.google.com ([2002:a05:7022:b1c1:10b0:1b5:9ce:e6d5])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:b056:20b0:1b5:709f:d510
 with SMTP id a92af1059eb24-1b5fe85be6bmr682108c88.22.1796773567336; Tue, 08
 Dec 2026 15:46:07 -0800 (PST)
Date: Tue,  8 Dec 2026 23:46:04 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208234604.1914264-1-elkin@google.com>
Subject: [PATCH] soc: qcom: llcc-qcom: reset global drv_data on IRQ lookup failure
From: Elkin Cruz <elkin@google.com>
To: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org, 
	llvm@lists.linux.dev, irogers@google.com, linux-kernel@vger.kernel.org, 
	Elkin Cruz <elkin@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In qcom_llcc_probe(), if platform_get_irq_optional() fails with an error
other than -ENXIO (for example -EPROBE_DEFER), probe returns directly
instead of jumping to the err label. Because devres frees the allocated
llcc_drv_data on probe failure, the global drv_data pointer is left
dangling at freed memory: subsequent llcc_slice_getd() calls hit a
use-after-free, and deferred probe retries fail immediately with -EBUSY
at the if (!IS_ERR(drv_data)) guard.

Additionally, resetting drv_data unconditionally to ERR_PTR(-ENODEV) at
the err label turns a deferred probe into a permanent -ENODEV error for
concurrent consumers calling llcc_slice_getd() before probe retries.

Jump to err on platform_get_irq_optional() failure and restore drv_data
to ERR_PTR(-EPROBE_DEFER) when ret == -EPROBE_DEFER.

Fixes: c708b7141c6a ("soc: qcom: llcc-qcom: Handle errors from optional IRQ lookup")
Fixes: 72d1cd033154 ("qcom: soc: llcc-slice: Clear the global drv_data pointer on error")
Cc: stable@vger.kernel.org
Signed-off-by: Elkin Cruz <elkin@google.com>
---

I am trying out new Clang static analysis checks for kernel bug
classes, and they flagged this code as possibly buggy. The findings
were triaged/fixed and commit descriptions were drafted with help of AI,
then checked against linux-next (not runtime-tested on hardware).

Thanks,
Elkin

 drivers/soc/qcom/llcc-qcom.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/soc/qcom/llcc-qcom.c b/drivers/soc/qcom/llcc-qcom.c
index d0d83a317adf..74ff016e9cd0 100644
--- a/drivers/soc/qcom/llcc-qcom.c
+++ b/drivers/soc/qcom/llcc-qcom.c
@@ -5877,9 +5877,11 @@ static int qcom_llcc_probe(struct platform_device *pdev)
 	}
 
 	drv_data->ecc_irq = platform_get_irq_optional(pdev, 0);
-	if (drv_data->ecc_irq < 0 && drv_data->ecc_irq != -ENXIO)
-		return dev_err_probe(&pdev->dev, drv_data->ecc_irq,
-				     "failed to get IRQ resource\n");
+	if (drv_data->ecc_irq < 0 && drv_data->ecc_irq != -ENXIO) {
+		ret = dev_err_probe(&pdev->dev, drv_data->ecc_irq,
+				    "failed to get IRQ resource\n");
+		goto err;
+	}
 
 	drv_data->edac_reg_offset = cfg->edac_reg_offset;
 	drv_data->ecc_irq_configured = cfg->irq_configured;
@@ -5909,7 +5911,7 @@ static int qcom_llcc_probe(struct platform_device *pdev)
 
 	return 0;
 err:
-	drv_data = ERR_PTR(-ENODEV);
+	drv_data = ERR_PTR(ret == -EPROBE_DEFER ? -EPROBE_DEFER : -ENODEV);
 	return ret;
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

