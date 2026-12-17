Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797524694;
	b=oKlt1ZmPo7STNePgLy2qg36aYnYwvRMx8of2EBdypMemHo/w6AcGwxV2JkMM7M3/NPS3
	 B4dnq4C2iJkYOkHzGSujbiPgvJ2Kqs8diTjwzMzC3MO8sx3RdEtY5lsqI2+yInp+5GmZu
	 cqgRlDhgQDvCoQzrr7et96IvTxTbCCwvdYqZxGZljRiq6YbNbpBHWQUnOQaJaDPexyZvj
	 gP3g0a2WlEAYJn3AMc47bMJdQAGETr16XyE1zsBui3uipnfbyxrCJZTZB3rpKyUu3IvTN
	 xTS6SeF4rmcqGhYGbqDh5qPlYmGnuQLfD4uAMPKJxO6QmVyinFKKvwgJ11aiigqre1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=hbK8G5S2jrCFdp19sS9YCsh6j2yBVfd7GQgWIms2dVo=;
	b=ULQ/IsG2pZraB9rBQS6PR2zqptvGtHcHTEdJ4oKa0+fLRlxpRV95xrw25eaY3uEOwT6S
	 SqEXy/tTghJ4kR8T3PHrQA/rp4x/OeB8BEbymhHgi4fCGEuco0XtG0/Nz1XbN8il+63Ww
	 mj0PSNFxdwJMkTXP0BB1xNYujIF61oEzmBXgKPdAcEzq+hfzgsUKxWRD1NVyYpCn2xy7g
	 VdhcVQ9GIP0PVXC+sGq7eOFpnWRHSaZmPGlDx4VAie+ApMJq9i9Ry6cdd6bCvipCPyMLH
	 AbvqUrx4zYUvm93CAf4YB2RiOHoZh28oA1wgfPm/7tXSFmfsvV6Iz+MvkCO62wy8Bhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nKzGgvf/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.69
Received: from mail-ed2-f5.google.com (mail-ed2-f5.google.com [74.125.228.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 250C2606A687
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:24:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 250C2606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nKzGgvf/
Received: by mail-ed2-f5.google.com with SMTP id 4fb4d7f45d1cf-6c41c2b12fbso357127a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:24:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797524692; cv=none;
        d=google.com; s=arc-20260327;
        b=hDTxtF7V5JY0/IIHGOVHrVZ2L7RL3x8c74/sNSWdiiIv8058kT8Yg/680znzHT60G1
         QKz+EG3Ym6neEXhu1AvAwpQkozG9VPEu9u3MeZLGedNa+CnHRXVl9Q3amvlzzO4EXR9v
         qwZEnbKyLingtty4wuZzW//v165EADiCk0eyeqVejJ307EpzniQADR3IUB8M04ipzHPt
         H1AWVpK8c+h+xr1P1cyULN+qc+hWEzRLH/7bIOSw5ou4EGJ8+lOp3OAVNcCbXvzBqGsE
         /JxU37H+moaOO6Rt3Si1ebFfdmwOZ2z41JXtjAeI5oat5WKGQQTr9BWowtcqDiHuaTt7
         SNWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=hbK8G5S2jrCFdp19sS9YCsh6j2yBVfd7GQgWIms2dVo=;
        fh=V0Hqf+OlvxLl/YSKS2Ga2licYSSCp41NSuzFhB1uctQ=;
        b=HuS2VduI2wX6Hj73vw451yT5Tx4fUkG4sXa0crINML7uAcaqNbyYLtHTJfnQQZaGa9
         TpS4YOQGiFS5Fk6KKBaugH59AC1RQ3CXEf1ROknTeW7rUZ6RieMiDe6n6U7q6jjh+4mn
         0LeCMEV+Fj7Ynb0VcB3n8j6m+rVNQ0aiykvqz78vmBVlzYE+nASdPKKnq/VxfWRMRQIQ
         liFgWGbrgXn7VHd9PXm9p+EOpNj7N4zTVH1XMl8X6XxGRfMifUGzrXt31n8yLgYcAuEK
         DzUI62yhaf2hFsWVekY7VT4yXn0+qc0TicOmN+DQN3yBSHayjqZgt+miq7mdp1T/s3uP
         v6ww==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797524692; x=1798129492; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hbK8G5S2jrCFdp19sS9YCsh6j2yBVfd7GQgWIms2dVo=;
        b=nKzGgvf/xoNb/IZc+Vw3e4Drced0RatOape7RPyNpXKECigZv2ZctF733R3/ScQo14
         lAGzt0RnJQ5l70sDlO8gvTMZ7HQkRk8nws094C/Ulh5BimEJ5un8aJeGkiwWq+GsOwMZ
         nc3kSTzH3r1T0lfAeJt/oHmOtLSa/OdsrJRxjMLdX0U5zH3HteU8RveVunkJEei5o+FM
         qIWgtW5JV/O+8avjf6HaORrasmuw/JIspFowK+QTodQ/Z50GErJobG6QiSMyJAXKWgbh
         RRhkYnIv+Vqc2BeY4AVrFL2ux2bD1YYeRl6p47BKUhM+a0xwkVel50gt9NrVPDzYuSh/
         dU4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524692; x=1798129492;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hbK8G5S2jrCFdp19sS9YCsh6j2yBVfd7GQgWIms2dVo=;
        b=lnwpzAZK8NmVQW1iUIzoKSz5Y9bFCr9LmAzQ4BYC5SSNt3PXHBmYDJ3J/a0CLNL1/G
         u53MGhZz5ucgohGydJUf2eg769AWjuv7r57okT/yHIN//VhNjOao+Q4CAb3UwZ3MOhOR
         Hl4fRZZISeav4JAwem3RjasVzzKkCcFkW4+35PKg+qLN4aOz221TlP2VKotLTVlnHiFj
         X5P6QMH2w0S2m+yTdKeke02JN0qNPciOQBr7APuIhyms9IzLQ+cFofSB1ikaIAkxMUSi
         cbvv7i6qieyVdmXuBFPwRPjtzx2Tktk4e7pl5YRCEXsj1s8RitGeK9p3zd8ioNfPFcQw
         unyQ==
X-Forwarded-Encrypted: i=1; AL+hErHm7+a0lHBzZ9596gv7XRZAzPOZjIucp2jrGygD9RT8no6TefZZaOJl2RYLSlCWyNBFr5cZWvc9JVfPCCk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJ9W9/lLJjmN+LXXu6x1pffdwrIpIr5aU8B8N/t1PflbSF/1yO
	8yUuBwdXRSowOgGzih2HY5VlhaA+lW5PO8sabgONzeZdSxaBjhXejuIFGrfACrToNl23suVcqc6
	bFjKId2vH52JmhF3OqJpYWv+WvgwE5BA=
X-Gm-Gg: AZFdTZeWx/RBTdKD4j04B9Yb2zltqnEn44J77X5A5MOKykvwgtazLNyTN/hNjw7EMpI
	vBLQVj8VN6IGwwyq5jks6mU+hoDBEDfAgEAqjfaTOl2cjQ9pfToHBnm1GdS7UqUgiklBTI5R59t
	biWD8/PfA007m/y3/Gz1Gaoe2gw50blW3W2WmMFk5p/rlDrgTk+qCjyaFRVbr/a7THAMsa0dwjB
	GbwyH5xpVPFCcJks9XNxaR50lG0XH25kJS8BGOTU7N00GriE/dXxSwTcMInW/vs9q5/WLQtUaUr
	LZfloS7AvPNQcrUb+phJsg/oayM1aIsrbyVhAUGIIlm7KgCr8o/v8mPcMzg7ChVRRzYgEFYb+Ef
	HBR9hwbHjv5BPGS0BLtymQ7Uqh0Xd4kNhQLeTGM/jmeMPRQP8snAhFpScLw==
X-Received: by 2002:a05:6402:c542:b0:6ba:128d:24c with SMTP id
 4fb4d7f45d1cf-6cb35d3e226mr1014466a12.34.1797524692288; Thu, 17 Dec 2026
 08:24:52 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 11:24:51 -0500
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
Date: Thu, 17 Dec 2026 11:24:51 -0500
X-Gm-Features: Aa3M54rqW7IsDX4KwBxSSe1zCfq8k3RW64VoGzus-PNop6cxBzlBHA0sMnthz_8
Message-ID: <CANiBRxcAUNe-2Xz+daGksOb++ytEzLjM17_5e+ooRYNmd-TGCA@mail.gmail.com>
Subject: [PATCH] iommu/exynos: clean up runtime PM and dma_dev on probe error
To: m.szyprowski@samsung.com, joro@8bytes.org, will@kernel.org
Cc: robin.murphy@arm.com, krzk@kernel.org, peter.griffin@linaro.org, 
	alim.akhtar@samsung.com, iommu@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In exynos_sysmmu_probe(), if iommu_device_register() fails after
pm_runtime_enable() and assigning the global dma_dev pointer, the error
path jumps directly to err_dma_set_mask and only removes sysfs entries.

This leaves runtime PM enabled on a failed probe and leaves dma_dev
pointing to an unprobed device. Disable runtime PM and clear dma_dev when
it references the failing device.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/iommu/exynos-iommu.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/iommu/exynos-iommu.c b/drivers/iommu/exynos-iommu.c
index 7c337ba..86908fb 100644
--- a/drivers/iommu/exynos-iommu.c
+++ b/drivers/iommu/exynos-iommu.c
@@ -829,7 +829,7 @@ static int exynos_sysmmu_probe(struct platform_device *pdev)
 		ret = dma_set_mask(dev, DMA_BIT_MASK(36));
 		if (ret) {
 			dev_err(dev, "Unable to set DMA mask: %d\n", ret);
-			goto err_dma_set_mask;
+			goto err_sysfs_remove;
 		}
 	}

@@ -844,11 +844,15 @@ static int exynos_sysmmu_probe(struct
platform_device *pdev)

 	ret = iommu_device_register(&data->iommu, &exynos_iommu_ops, dev);
 	if (ret)
-		goto err_dma_set_mask;
+		goto err_runtime_disable;

 	return 0;

-err_dma_set_mask:
+err_runtime_disable:
+	pm_runtime_disable(dev);
+	if (dma_dev == dev)
+		dma_dev = NULL;
+err_sysfs_remove:
 	iommu_device_sysfs_remove(&data->iommu);
 	return ret;
 }
-- 
2.56.1
