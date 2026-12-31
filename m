Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720649;
	b=A/1/QA8dsHcHUDAEGeQI2YADze9wRzUdV7UEXO/1TwtCJ0zjze09qLdRYCSWAHHYG9DZ
	 4mBi9TmH6le66hRW3eWgvcVbhhubBIDwqMqJlu0W341CAkgvCncxhmqsz+aBuOJIaPdJZ
	 3koj3sCpeG30iCICLCkVRmk9MwQWMMRbP0nVJBg9FMm83z0ke/UvVhMtzZFP5JawnoFxa
	 huV6eZw7FoGOOxnguMIA0ZeZPyQsjBhZaAMljZoenWSPJ1BpSdRCs5VqMXwKJYePjir/j
	 Un2x5fRPOutkoa+32OYjk/hBvr/TgzPUAXvIMpWdXlecT6Xsr9yFujOOy/8hK5rRq1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=wdJM10WZSGx1wR1Pjwzp/RjDfbs9sHt0n9fTrvgEkpo=;
	b=GbW4Y3Kopu0dPKROYxnwhZdeGxIOvoS5PN4x+bn4yu+GrcVr7MBFr+Hd8HZ1W/F6yJr9
	 kpCzIiVYdwiS+isWZMzjXBBM3IQXYfHk2b/1+Lz2qmNKYzTwMDj8Rj8XTpDbradhXVeGJ
	 ImfH+PlT8Mbj6HQ5+9jCIyd4S5TAMGK3nVVrP/78l2rL/v9vU8nFbDpFO+j8CeLbu2R0p
	 QRZIyoia+INP8SN+C8CdBuBsuDdg9DdRDCzcF/V/kcB+DE5qg5xnfFdRaO+2BOlgrt1Bt
	 /S8SYrdNT64pORaFIZ/fFbozxnycQwGh5JyDU5e93R5har+tgpyxnRs3PFQrJS6F3jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Vt0vBmAc;
	arc=none smtp.remote-ip=209.85.221.72
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com [209.85.221.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9C91606A692
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 12:37:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9C91606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Vt0vBmAc
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4efda21ee5aso6297364f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 04:37:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798720647; x=1799325447; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wdJM10WZSGx1wR1Pjwzp/RjDfbs9sHt0n9fTrvgEkpo=;
        b=Vt0vBmAc+QFtyHhAXazbx8FEeNxc8gJ9UvhT7eTIpPNY+PXWWdvoqRjcfFlWJKCEGn
         Zvl4HIfJCT7RqCkVrIjM/pTMzDVfrT3efdl1oA2Ykffagu5lUQWlTDCBjgSMtaWCLqNZ
         5axRY9k2IelmSCZmoBIvJsAVTP8RV1z0j6lk9QV6NcUbtJseQG0jlgJnFSei7HyRb18i
         YlCCtT8EYz0+s7+S0DZJwpfCYVEAa4YapFa/yPDZj+hlgT4j8NmyoRiWm78SgkRyiOvW
         nqsLRK5XBasS6/KLtqPx6PJlhQpTY4rVj6Hf2lZ5lcm6rvsivxZ44hXdFOxZL7b9uW3j
         cffA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798720647; x=1799325447;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wdJM10WZSGx1wR1Pjwzp/RjDfbs9sHt0n9fTrvgEkpo=;
        b=pw+47y27Ah5Vt8nudkMDFLpdvnY8EFIDT81cI4UclFSzrdFnfP1my0lBUjb2m+er+X
         3O2mQEfuauQ07UHGSJm33hycEKunAUEsabk6YHgXVxDhgQSWjnSr8M9ITrnWp2vDXRo+
         BT9aTCmmAFY8VIPsXaEsn2UIC847uUWNllaFHW8RiKyymR+DjRrANzNM6b9p7PgVx1i7
         5ZFTij2B5a5uMa6lSyVYUIcW8gSSqLO8fO9cWTkEf7lZ9ZEbyY26VH4PR1Gemuj+TZkI
         i8uBKj3k/1E+dB32r+tys+OFROjbrdugW6WxUHWhfGQGsR++Em4MsAEJ+QPxCSmtkA3K
         53ig==
X-Gm-Message-State: AB4q+uFTAWrA7MF9KLAddmJxxfaGoKjffcUZep25/1465Xftye0FvX8k
	vUuBGd4Hg5tUPSvZrkOh7D71sujQPMCIHhwQ+ZBUXLNHK7Vw0ZqU74f92h+2/DX8AxZWwF3894E
	cl0FtVYMzuGAJZaA9lvXGMfH7OnFJokqr+t8eQRIDSK9ONIqJ6LF7Eakc0Nw/1FX8qHqUhB1Qmu
	6myZWbDG7m4jI/3pYArfvqsN+mYjA7ZCKcP8lUeO/szas4bIcLmYKhPAg=
X-Received: from wrxk12.prod.google.com ([2002:a05:6000:4c:b0:4f1:67cf:6573])
 (user=smostafa job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:4549:b0:4f1:4d43:28fa with SMTP id ffacd0b85a97d-4f14d432a7fmr21491131f8f.16.1798720646235;
 Thu, 31 Dec 2026 04:37:26 -0800 (PST)
Date: Thu, 31 Dec 2026 12:37:14 +0000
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
Message-ID: <20261231123714.2399307-4-smostafa@google.com>
Subject: [PATCH v4 3/3] dmaengine: qcom: bam_dma: Handle a failed resume in remove()
From: Mostafa Saleh <smostafa@google.com>
To: linux-kernel@vger.kernel.org, dmaengine@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org, 
	bartosz.golaszewski@oss.qualcomm.com, tyler.baker@oss.qualcomm.com, 
	Mostafa Saleh <smostafa@google.com>
Content-Type: text/plain; charset="UTF-8"

If pm_runtime_get_sync() fails in bam_dma_remove(), bam_clk is still
disabled when remove() writes BAM_IRQ_SRCS_MSK_EE and resets the busy
channels, which can reset the board, and clk_disable_unprepare() warns
about a clock that is already disabled. This has not been observed.

Skip the register accesses in that case and only unprepare the clock.
The channels cannot be reset then, so leak their descriptors and FIFOs.
Free the interrupt and kill the tasklets before the resume, so that
they cannot resume the device after the result is known.

Fixes: 7d2545599f5b ("dmaengine: qcom-bam-dma: Add pm_runtime support")
Signed-off-by: Mostafa Saleh <smostafa@google.com>
---
 drivers/dma/qcom/bam_dma.c | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
index ed2261b5520a..fb4befaf896f 100644
--- a/drivers/dma/qcom/bam_dma.c
+++ b/drivers/dma/qcom/bam_dma.c
@@ -1401,12 +1401,24 @@ static int bam_dma_probe(struct platform_device *pdev)
 static void bam_dma_remove(struct platform_device *pdev)
 {
 	struct bam_device *bdev = platform_get_drvdata(pdev);
+	int ret;
 	u32 i;
 
 	of_dma_controller_free(pdev->dev.of_node);
 	dma_async_device_unregister(&bdev->common);
 
-	pm_runtime_get_sync(&pdev->dev);
+	free_irq(bdev->irq, bdev);
+	tasklet_kill(&bdev->task);
+	for (i = 0; i < bdev->num_channels; i++)
+		tasklet_kill(&bdev->channels[i].vc.task);
+
+	/*
+	 * If the resume failed the channels cannot be reset. Leak their
+	 * descriptors and FIFOs, the BAM may still use the FIFOs.
+	 */
+	ret = pm_runtime_get_sync(&pdev->dev);
+	if (ret < 0)
+		goto out_disable_pm;
 
 	/*
 	 * Mask all interrupts for this execution environment. A remotely
@@ -1417,11 +1429,8 @@ static void bam_dma_remove(struct platform_device *pdev)
 	if (!bdev->controlled_remotely && !bdev->powered_remotely)
 		writel_relaxed(0, bam_addr(bdev, 0,  BAM_IRQ_SRCS_MSK_EE));
 
-	free_irq(bdev->irq, bdev);
-
 	for (i = 0; i < bdev->num_channels; i++) {
 		bam_dma_terminate_all(&bdev->channels[i].vc.chan);
-		tasklet_kill(&bdev->channels[i].vc.task);
 
 		if (!bdev->channels[i].fifo_virt)
 			continue;
@@ -1431,11 +1440,12 @@ static void bam_dma_remove(struct platform_device *pdev)
 			    bdev->channels[i].fifo_phys);
 	}
 
-	tasklet_kill(&bdev->task);
-
+out_disable_pm:
 	pm_runtime_disable(&pdev->dev);
 	pm_runtime_put_noidle(&pdev->dev);
-	clk_disable_unprepare(bdev->bamclk);
+	if (ret >= 0)
+		clk_disable(bdev->bamclk);
+	clk_unprepare(bdev->bamclk);
 }
 
 static int __maybe_unused bam_dma_runtime_suspend(struct device *dev)
-- 
2.98.0.rc2.307.g244b56dba8-goog

