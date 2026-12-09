Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821161;
	b=4rGoEVlIkr/MkhSafg+Mb8qpzqZyyQaS2uu+bRqxEVn3RqN63Tt2XdCcH/kF4I0PGVoB
	 l8c4mlsUUwJFS3ljZAN0uIxxvCDtdxPc4j/R1digLAyTl+eKwyFRKo4gD0uVefaHx0Gsa
	 8CQOzaK34zp8/JdTNTPbZdsHm+DfQZdS7jjPidrH0IiK5YL05t3lzz8X++veDGw+NToRr
	 Zh83pt+ybz5QXAX3+2Mo7LN89mqtEGVT9EX6dKWzQSr+V5cvih+tejdCipSnifCD1YLCr
	 7zWwdmQcJp2lRvj8JosvSbQDh5RiY2HSyKEq/HCX+ARCe28kL30YDPgxv6iIVsAvgCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=kndwIWgr/cCgjqe+zxK+iuKrNlsXE3YuYuE4ZKdKTXY=;
	b=2raK0kT93XMARiLTEO00tgHKXh9fvzW1Q5YLObCr+UF4UIHMGPopHpZU9wNV4MrjMerY
	 nenP2tds0mWY5Bmgzz1a0n0Ex97btPl8UZ3BWSAh7QBx5q6oyeDbsv0eSq1C5xmBINBY+
	 KJsVYAWXfH809km+ShJr0K5gZrgngXDIkEq7Gi2isziQCsU42RB23MGau65we0mmix/GL
	 WYuboW3Janyz3/ObJ6xK3oQrpWt2ZKY5QY2c3d2aLxkc82gGOvfgHSYwuMgTHJjKXuOVs
	 nRQ2rx37+vBvgmLtC19pnOa9EEVEylGdfh/vX9eHm7bEYRKjg2zIeFv3ogFdwf//1nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PCT4Dl79;
	arc=none smtp.remote-ip=209.85.128.70
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com [209.85.128.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B44E606A33A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:59:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B44E606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PCT4Dl79
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4a359c7f47bso7554585e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 04:59:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796821159; x=1797425959; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kndwIWgr/cCgjqe+zxK+iuKrNlsXE3YuYuE4ZKdKTXY=;
        b=PCT4Dl79xOVzUVVJoIbiw0Y5L8DliTD5Ayhuo13LROkI6Voh8bQVsHP0LNCARaNhgt
         zwaXaNscJw3iYjDv8jnIBuERUNsBCNnpmXOyetO3JUTCFYDz+IDc6CtoxTOIV2NoMVQg
         QxFhXqH9XZZDF17DH5aYZjUGfVOGnu10EB8c3oYeZg6hPsR5wME/Im3U3vaDsJ1VMjGy
         Vs8OFHm5HTsG18yG7T8dlMp77j3x0BiplcGdXJoUPqLcUBpFP7IhLS/Mk8t1LCzzAnug
         L3YQ5vND9HOrPYo0ITRiV0f/s+QfPHl9nSikedx03t6n/8odVc50BTVJO23FNOgsxo69
         YIJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821159; x=1797425959;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kndwIWgr/cCgjqe+zxK+iuKrNlsXE3YuYuE4ZKdKTXY=;
        b=xLQ7DRTcDgio9NK60Oy/WBGQlmGb1/kFlNTA6ZeiR07NwzeaqDb/W/x+zHDtAUNHoc
         VRk1P4/aEznx2voc7p3x8+mcsLTs461DePbb9yVWI+9c2wvvbBcg4mREA3XPMUrUFWUQ
         KhJfD5/eJo0O/N46z5hkLgsym8NiDPlsGcag8ZXY9ffxQXoBtANFXcniHf5BNQBNQMkx
         O6N0VVd1qqplPnSnsBncbHrzaDIovw8ZaiRayK9MT0yi2wSTm0NOqjdWTAQXOg/S0Wx0
         9RGKXU5bPF6sN6qV7jcxihRW6jnx9IbSsvLQK1E8i+y8srwJ8QDdMlG8AHEPn1WqkDcQ
         LJSw==
X-Gm-Message-State: APuU4Z97wOBIUFHV6meJK9iCuc/A4Ys6cMyXVfiBKzB6ToGWpglm19Fn
	LcxWdKCc+8TafcO788uy1EEYd1b+KcpsZ/1hNgBOnMRtEW6t5pBr0XRvRi/Dq/xwgdr9+4ejlVN
	Mz2Kj546MOMRtpRkcU0oHtyteGp2Rb/VtlPuDU1ZchNN47GbZ7MtZN2TJzgkX/kZDmt9aR6ExCM
	mv6h2U1ktn/fHsSwf2yjrlEjAsDobGDFuVmMk7wQEhCkvbCfVRc/Od9Vg=
X-Received: from wmwb7-n1.prod.google.com ([2002:a05:600d:4447:10b0:4a1:d0e3:1e1c])
 (user=smostafa job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:46d0:b0:4bb:c9f8:adc with SMTP id 5b1f17b1804b1-4bc0ecc56efmr57880905e9.1.1796821158513;
 Wed, 09 Dec 2026 04:59:18 -0800 (PST)
Date: Wed,  9 Dec 2026 12:58:38 +0000
In-Reply-To: <20261209125839.203681-1-smostafa@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209125839.203681-1-smostafa@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209125839.203681-2-smostafa@google.com>
Subject: [PATCH RESEND v3 1/2] dmaengine: qcom: bam_dma: Take a PM ref at remove()
From: Mostafa Saleh <smostafa@google.com>
To: linux-kernel@vger.kernel.org, dmaengine@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org, 
	bartosz.golaszewski@oss.qualcomm.com, Mostafa Saleh <smostafa@google.com>, 
	Frank Li <Frank.Li@nxp.com>
Content-Type: text/plain; charset="UTF-8"

bam_dma_remove() calls pm_runtime_dont_use_autosuspend() and
pm_runtime_force_suspend(), which on a BAM with its own clock disables
bam_clk, and only then writes BAM_IRQ_SRCS_MSK_EE and terminates the
channels, touching registers of a block whose clock has just been
removed, causing the board to reset.

Sashiko(Locally) also reports, it then calls clk_disable_unprepare()
on a clock that runtime suspend already disabled, which can trigger
"already disabled" warning in clk_core_disable().

Hold a runtime PM reference across the register accesses and the
channel teardown. Once the hardware is quiet, disable runtime PM with
the device still active and drop the clock exactly once, balancing the
clk_prepare_enable() in probe.

Fixes: 7d2545599f5b ("dmaengine: qcom-bam-dma: Add pm_runtime support")
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Mostafa Saleh <smostafa@google.com>
---
 drivers/dma/qcom/bam_dma.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
index e62e411dc8f8..a500e518e149 100644
--- a/drivers/dma/qcom/bam_dma.c
+++ b/drivers/dma/qcom/bam_dma.c
@@ -1403,12 +1403,10 @@ static void bam_dma_remove(struct platform_device *pdev)
 	struct bam_device *bdev = platform_get_drvdata(pdev);
 	u32 i;
 
-	pm_runtime_dont_use_autosuspend(&pdev->dev);
-	pm_runtime_force_suspend(&pdev->dev);
-
 	of_dma_controller_free(pdev->dev.of_node);
 	dma_async_device_unregister(&bdev->common);
 
+	pm_runtime_get_sync(&pdev->dev);
 	/* mask all interrupts for this execution environment */
 	writel_relaxed(0, bam_addr(bdev, 0,  BAM_IRQ_SRCS_MSK_EE));
 
@@ -1428,6 +1426,8 @@ static void bam_dma_remove(struct platform_device *pdev)
 
 	tasklet_kill(&bdev->task);
 
+	pm_runtime_disable(&pdev->dev);
+	pm_runtime_put_noidle(&pdev->dev);
 	clk_disable_unprepare(bdev->bamclk);
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

