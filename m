Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720647;
	b=XTsziRlSXtcIfr6L9zdDeIXcJuEer+1zaDGl14Xb6fSKHSDhX1IHdEEGfeK+X0nI9PeV
	 7zyOo1iyp691TMM2iGWA+HepmTSViAOxbUEhLyE6kUz+coPMlrUlRtdqr8BO+sAOOQyB5
	 QLx5qhgrHI4KFPxZYdwE/eEggqNl8i6HYVfh0lWyfioTdwaZTerY6wP7pz7UyiHOuM+CT
	 QnN/6lovDZddHyV/eyyXEoa6ZG1KcOAoFQmyEOvYCUtY5HUOnqWioIreX3CzqI6YYtI0b
	 MQAlHWtKSugd9xHfbkf4Gke+C6Y5W+6cEy7FLN+XUSaCB1y179gIwfCLi1OhGxivJ9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=aL9i+Hl4bBFnDIlUfUv+IMbNXq/95+bH7PaxKQffAEo=;
	b=pqNXdo4Wq+co3qHLr4SRrDjWj99yNlKvr+Gmkdmsq7UBYei/ST3uDD5kyNv3dUe/6vLL
	 I4btDa32BTeMwiRlXah4rc26lG2J00Y/9aY6DQk2t68NT89fJkFaGqKUXkpJZ3lta7NU8
	 6ibgrVubLUOUYs8dBLSPftnVpCDphJsTlmrxiXGo9ozHj662yiRmxi4QmBjyak13udKly
	 +CDGz1Gp8nfqFZopVn7cpZC0uEZzoCKqxC1zhsAz8UVqVDkYbGK1iLTHRKJ40GKOt5mXt
	 MaXGu5HZIY5fkQWdG+6VsQ8TEEK08Tyt2kaW2u8tA7QSv/qR8wiPwiVjmC90C25REMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BxQdKLVQ;
	arc=none smtp.remote-ip=209.85.128.69
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com [209.85.128.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AAFB606A69A
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 12:37:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AAFB606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BxQdKLVQ
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bc1c59895aso52898275e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 04:37:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798720646; x=1799325446; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aL9i+Hl4bBFnDIlUfUv+IMbNXq/95+bH7PaxKQffAEo=;
        b=BxQdKLVQFltSPJobDm6znC6iBFzwy3YEAA9viAwcuAA4Xnema2+HZfKaIrCtB7HwiJ
         6ZtYP1yuJXyKjq4S4/BSQkOrWxsDOM2ZAn//qPaRGIfJlkg2YGpTCtLX6dx9P7at132T
         jOVGgCyS/lWGlM9rGZZJEw+cnjWwdv2Ew8FRYanp4gKV7XEFMeK6Nj0kJ9C7DgZz1DlU
         6myTZPRo+zJNUp4VMG1KiVs5Yt7CRxQxXUg6RrzzkXxjJcJ80GGXyaJwJvxkDJFhPiKh
         6qn2vTHhzz2ruSbp5Marm5KuQ35LUXELoEZC9URyB0yR57bacLW8fJo2kx5/YA+WdSdj
         NUiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798720646; x=1799325446;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aL9i+Hl4bBFnDIlUfUv+IMbNXq/95+bH7PaxKQffAEo=;
        b=QqBgqShQVWKOrj0EcjESf4bOk9/hYv+2CGhq0M12/WryKuJ/vpd1bN62Mcd6y4wnR6
         n1ZlTaH8r8pOn5K29v0J4JgvM//tRZW20H9xvrfHhdmLg1dSPOFlBMmmyQ/T4z9C6ojN
         G1svtVj7ESu37Lu6JGDPFfMM3Q9qUBMj9mSDKuj+yr75zy4Uj5VgITtqHQvTMqaSaut8
         l+eWAKChCaO9lcst/X07YcYGB6ip4zb5E3j2tfM8SGEFJt5eMDQ4Q/87a/MMNEx+cBuq
         D1hbnVrjlMxH/2pWmbQvjqcBdhiGLJN8ILE+1Xg1QbqnY6VJzgopaMibgFRS3/rH8/yq
         qrVg==
X-Gm-Message-State: AB4q+uHKIeBV9WjzS/FlARFMhFmafJwQuOH+iTegu8FPvNi8jTqgGa2B
	gk7F6N59mLQCNO66gHXbs/bHSab6HDFncYjpWrfXTvVQQhu5//fUDwjYrMiB4OuVQNp2MozQ8PW
	xE2enhtCrDBqSBm4/VuOejpOSNZFjO52kOJSEIyBEDasQrnA458doijqMKYQU+kHsGNgs1uT88w
	/E8ka38Z98jN1Ivd29VDntSggPmiaK+VGrfqIuS+UDX4H0EU5XJcAWlwM=
X-Received: from wmbz1.prod.google.com ([2002:a05:600c:c081:b0:4bd:c349:9520])
 (user=smostafa job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:4e91:b0:4bd:b6b5:6a33 with SMTP id 5b1f17b1804b1-4bdcf8bd5f0mr480454505e9.7.1798720645429;
 Thu, 31 Dec 2026 04:37:25 -0800 (PST)
Date: Thu, 31 Dec 2026 12:37:13 +0000
In-Reply-To: <20261231123714.2399307-1-smostafa@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261231123714.2399307-1-smostafa@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261231123714.2399307-3-smostafa@google.com>
Subject: [PATCH v4 2/3] dmaengine: qcom: bam_dma: Do not touch remote BAM in remove()
From: Mostafa Saleh <smostafa@google.com>
To: linux-kernel@vger.kernel.org, dmaengine@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org, 
	bartosz.golaszewski@oss.qualcomm.com, tyler.baker@oss.qualcomm.com, 
	Mostafa Saleh <smostafa@google.com>, Frank Li <Frank.Li@nxp.com>
Content-Type: text/plain; charset="UTF-8"

Unbinding the crypto BAM through sysfs on X1P42100 resets the board.
bam_dma_remove() clears BAM_IRQ_SRCS_MSK_EE unconditionally. For a BAM
that is controlled or powered remotely the register may not be
accessible: the clock and power of the block belong to the remote side
or to the consumer of the BAM, which is why bam_init() already avoids
every register access for such a BAM when the DT provides num-channels
and qcom,num-ees.

The write is also unnecessary. On a remotely controlled BAM the driver
only ever sets per channel bits in the EE mask, in bam_chan_init_hw(),
and bam_free_chan() clears them again. Both run on behalf of a
consumer, which keeps the block clocked while they do.

Skip the write for both kinds of remotely managed BAM, using the same
condition as bam_init().

Fixes: 5172c9eb89d4 ("dmaengine: qcom: bam_dma: add controlled-remotely dt property")
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com> # Nord Ride Embedded
Signed-off-by: Mostafa Saleh <smostafa@google.com>
---
 drivers/dma/qcom/bam_dma.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
index a500e518e149..ed2261b5520a 100644
--- a/drivers/dma/qcom/bam_dma.c
+++ b/drivers/dma/qcom/bam_dma.c
@@ -1407,8 +1407,15 @@ static void bam_dma_remove(struct platform_device *pdev)
 	dma_async_device_unregister(&bdev->common);
 
 	pm_runtime_get_sync(&pdev->dev);
-	/* mask all interrupts for this execution environment */
-	writel_relaxed(0, bam_addr(bdev, 0,  BAM_IRQ_SRCS_MSK_EE));
+
+	/*
+	 * Mask all interrupts for this execution environment. A remotely
+	 * controlled or powered BAM is left alone: it may be unclocked, and
+	 * bam_free_chan() already cleared the per channel bits of its mask
+	 * and reset it if it is powered remotely.
+	 */
+	if (!bdev->controlled_remotely && !bdev->powered_remotely)
+		writel_relaxed(0, bam_addr(bdev, 0,  BAM_IRQ_SRCS_MSK_EE));
 
 	free_irq(bdev->irq, bdev);
 
-- 
2.98.0.rc2.307.g244b56dba8-goog

