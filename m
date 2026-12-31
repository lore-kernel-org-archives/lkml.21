Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720646;
	b=S+1e5lO7tyaqHS8npFs0F4fK7QHijZsH21Lkyb43OagNu67AX+eYHurNgWFX1+kw5YLf
	 93Uipm2yUj3uJQbd04i6rExwCL+k0IMNcKm2OmURKFY1YnloiQPyTKwhNoYKbPp83KvXN
	 zB2OrzGnDTyW+y7xqOMW8L9DFZdpGbIxntg8ThUjBRuaqihYS0NYBuf6AGKfTYouKBNPD
	 9pOiuSxGwQjQZFu82gCERFZXOvZc86FSBhGgmot04XA0lw7r1nbxrc91tEBXhx/DUP80I
	 Y2pKH7pCZ0JvNi6/zOTVTj12gcIlPpZdDz0+LLkBzwQ0MDiijZ6u1ye38EaLWsXNUqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720646;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=6IiQtdDxtT/Y3BQPdGXnF/fsmoegpLLtl7VW4OPrNws=;
	b=C7Xq5CEMjtQEfafxuQEh2xjIKKShC+1qTgsBQSnnGxgdNmm9kW6XInJqHqUdMUnebvv5
	 HhxDCOKd1hpQpGPRJH4hCTuznWoHo4Zd0LZCc4cBPJhGBkFfWLlVlfL7qviroF7UyULdf
	 +F1wMlfo43ydQ5aaS7m6ycVDY9UmctXfimU+U1DVHWrVwuIagjNv5pmCoK8nBg0Z6zT6L
	 wUysErBwpT+IOczguZHfcEV650Pa5etrScU1HwoowUMIx+ra4pK7uOMMtVBWmBtp+kVbK
	 pn3nzJjRP5vOMixDAYlgnmvBnJGkTehcoAM+yyo73oy7wXcF/o7nG9Lb1aMRfotW41w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n8RkbCNM;
	arc=none smtp.remote-ip=209.85.128.69
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com [209.85.128.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51D01606A68C
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 12:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51D01606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n8RkbCNM
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bf34cce4edso28071645e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 04:37:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798720645; x=1799325445; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6IiQtdDxtT/Y3BQPdGXnF/fsmoegpLLtl7VW4OPrNws=;
        b=n8RkbCNMNX9ad/szMGXjfFsmrPDIy5wxeBaYS4bJX686uTTY7XBPGIKPOzFdzDNIe/
         Y0ocVSs59o5IjXXt44JA/B7nG0smjUaUwbvp4L4Foz+QrRALkjkNV2dZxg1djpBhqffM
         gZ1vVrZLsHkGuiqRtYfuK/uiKF9CU2LsgEVdWf0Y4tS0I52KZDduDxEzDA8RArEBb+zg
         C7hwPD/mr7Y0Of/8Rg56swIz48WWybyJkvNq3uHYf1r49Sghn23MbT00tNKFuHzoEBEr
         ulWELQbLnkXFj7PMjvWBzC/+s1ce2DpQTtkCZiH5r+gqhw0DjvGry2Hxr/ZxDReoF1vB
         X4TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798720645; x=1799325445;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6IiQtdDxtT/Y3BQPdGXnF/fsmoegpLLtl7VW4OPrNws=;
        b=fGme53T3Xt77B0m7zitWwEj/Sc8DQFCxyg7jnDUxxfUx/mv1RYqulwavDpljPRQX6+
         P3L+lplutbSyg8dA+BCIkYHcap6My0oxIJv0zgT1/e7XavrR/ehQX/93tTJHKR45z7Cs
         zve6fnqYl3OT16md7F8y/h5qEhRRuATBU+Ca0cprwI8+qWqFaEAIEYJuQzwsAfK8Ysit
         4HiR6uOzhnnkUzsc94TbFQhgE97ACcrNrXVIJX4L0qBK1Vw5Ce6LB1Q9JdLcD04PHGJT
         BjqNmGOiO/f71++HtUTdIYV1k9MkZVz8/OINdEB1dLBCt042S/bIEOwBAbwLWQlhsYk8
         brNg==
X-Gm-Message-State: AB4q+uErhcdMZhkxSG0YG+2FsSSRa/dMg0nKXiadcYkdYBWyy7YXHxea
	9XGyw7QkwsaMPYCwlCY9XHqQoISbmm6+tJV4GMvtnAK/Y0Tb7ffqSL1vg/vlgIITtNbTvPjvaqL
	k49C2DDwDbFG4hCMaAjkp4zfMGKqvIM81kerWOc23IN1rS65Y0FGaOMUesWirPc74MHvlpVFiqJ
	qfi12RLFA9G+LDtC7A5WSlZPh4GXB0GPI0JGUyq5mNy7aJ4bDb3zrMx7w=
X-Received: from wmsl6.prod.google.com ([2002:a05:600c:1d06:b0:4bd:c0c0:2cd0])
 (user=smostafa job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:8b74:b0:4bc:549a:d53 with SMTP id 5b1f17b1804b1-4bdcf8958e3mr424777485e9.5.1798720644449;
 Thu, 31 Dec 2026 04:37:24 -0800 (PST)
Date: Thu, 31 Dec 2026 12:37:12 +0000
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
Message-ID: <20261231123714.2399307-2-smostafa@google.com>
Subject: [PATCH v4 1/3] dmaengine: qcom: bam_dma: Take a PM ref at remove()
From: Mostafa Saleh <smostafa@google.com>
To: linux-kernel@vger.kernel.org, dmaengine@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org, 
	bartosz.golaszewski@oss.qualcomm.com, tyler.baker@oss.qualcomm.com, 
	Mostafa Saleh <smostafa@google.com>, Frank Li <Frank.Li@nxp.com>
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
Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com> # Nord Ride Embedded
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
2.98.0.rc2.307.g244b56dba8-goog

