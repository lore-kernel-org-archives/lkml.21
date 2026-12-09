Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823444;
	b=nhQXd0hlaf/syej0gyzrisbJNs7xN3bXRkTyxNUJ5YSMAL6yrKSdoBhZ191d6MoglPw0
	 yUAN8gNJx27QAgHXWMVWjmTOnLxj5izh2JZg5bALgBKT/KoiCh08u1vtY4BA90yST5X2+
	 amq9HdTq4XD8F+9fChoHuTa+b3qBdYDj1oDKEORe2ezPtblWPOYvILqNUcvldhjCL+0cN
	 x0buHHOWq4h90mk+up1/iuXq0bhM8s334f2ZMRNBiOVX6b8sC9+Evpf2AaNZmZNvnSEuk
	 1jXB2w2fDirRJrHmb/zkqjhBkC+zjGmfbGwrOAXPaGX86cSoDlA86FnVzCtzDAI4b0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823444;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n31JRcp5kN6BvrzP9kucdmZMvrv2KtSt86DSKSnZBRQ=;
	b=D6LH93FWgDvxsboFgQDtBd9bRiCIXNPtlyWWUNoBnI5QGJfeJyy5PTEi1w1bRV74Ir8m
	 Km2s2sgeVCQGnEIpNhGxePF5a7p+leDDWZBTfO9WBmqCi1t+GjnX5CokZ5NaubZagt1mV
	 JxuuFJgbEegA2/gcGmt8wXoo7NJoOnG9rF4TmJ+eXvo5vrcsbXC87XTcPfDFVfAPBHmTF
	 Fw1qdR1HVomy68gj1hWWYdTV7Jl07iYuA+pr0AiNEjdHDH40q2uDit5S9ZS21CA6DLQ8L
	 ZPTIOX3Xw/5DBjeIBEwuv/i138ibxsAL1nHP61wocdbHiYOMXUy+iAZbsOSJN16GeQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nEwrSxMV;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B735F606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:37:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B735F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nEwrSxMV
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38431138772so1349356eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 05:37:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823443; x=1797428243; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n31JRcp5kN6BvrzP9kucdmZMvrv2KtSt86DSKSnZBRQ=;
        b=nEwrSxMVyb7/H9yVGNXiEIe3sq/ZxO+tivsTNjZrtRjfvtMJqHONpFeOsCuLHeYwjQ
         mMO7OLOsm2QsFHtwbdIvHNJKCvuxAGjTzh7b3zodpboIUiwQR6GzsXvcnQntdWLgoh0D
         Zn+Lb98649J9cIdqrwjhHWOQhOBg4ZH/t4vKATOO3JqKqVshgAgFM9pj2t2dlyCc4Vqu
         5bfK4NVeMxEJ4fjuHPJyT1sB/Jq0sehLWtIPWPlCMBJNmWJEVqIqQYf87F6I43S8ThPJ
         MvXRG/2arI4YnvnH2RjUY8/ydv5Y/UKvVNc8Y/HkO560RRm15GeHOWuJuyQlG89Wpxo2
         BJeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823443; x=1797428243;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n31JRcp5kN6BvrzP9kucdmZMvrv2KtSt86DSKSnZBRQ=;
        b=YXy2dsv9tA3jzCA2u40513eMUWfyFkUA2MnvFN4lB6AZ+hNRTQdUKQpQg+ZdNRjgTc
         xgRkes/Y/a+ZJsrnQP98jHntQ2akwk+9WigEDHimIJkYmcDePSjpIHo/6Byi1B2u/9Mz
         Ker2n+nmNL5gYlsdY6JvrB/aCWUj6+WM+Fgjn55hKTLddc2nOAYavR51i5GvE/kNx2MC
         vW44uD8mQLvOsgnTnOuSLpYlE+duBAUCbJek4OPR6d4eB7o+1nZfWdyhqdUpaDKx9AWN
         C1hWQnwxMOX8LozOGCPw4im+tHMZmzoeGG1Qnm01UjHs4JfU6HHfg/zX1USV6uze4AnJ
         pifw==
X-Forwarded-Encrypted: i=1; AL+hErG0v51y386Bwk9CRRXS02EwsWcRsWooWgQD9nQdckMydd0EHTbYr27lBqd+VI1DJyY5H2rQhTzWSPhFLzw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEem/ZKtYr5PmifE7V1t8KY1Tz/ejYiA74+BwQLezf7QCqNafLP
	2wMWQ4qzT0RGmLKM1/DPUU213gIswjdXnZtMtqlNGtyybT++um/sWY/J
X-Gm-Gg: AZFdTZf1ax4Rj+KNkn+BVVagTVzwQuTxFhwyBpF2YQK6HxlEEtfeeuU7T5mEWCZ9Ggj
	bS/ps/DiSq1VSUbZyj+iSPJ2yzV8ncgXXpLB2DhD7npu+6KMN5uNCuo8ycJvdrchPd28Rhkqqd1
	PHmYyODxXg1Cn0cv/4dW2eJFzVjv1Y9nZjBsV/OitvDHtD8i3aSM9pzZsikhLTX+asVNT3L4o/U
	5EhUl9RFhc5J7eld20109As+uRXAYEdzTvNowF0eTkfoDINyArhpsa99wdc4eHUJdp+IgzALl/6
	Fzdc8330GkUTqulBOUvW+r14x7fIteP7hA6eWaxUaRnUclsY8rzfKl5vp8aYLoPxirIAhMSMy4b
	3BLhhFc1ke7y2P0Ai+c2ZqSGazCiJj8Or3OPTMKESRTI2uEXO0BTySTOjFvlovwtB/CkdG5TOz2
	s+ycMZaTSNQgGgjQpAAMobXNhTMcR2ClIMLEUHMq8660lgmX6AMefS5GEWF1O/3ZumsAMjtVXp+
	7bK2l3QCd/6qeJt56aeHbVBwcwbtGUUrP2IrSCNkae29J5SFn4GQPZVJM9f/clMI7Kfspf10hk9
	nVyJ13lbBIt+dvp96nDOQqKNc70AbxplMeFuKYI5PmJZ1W1djnH8QpG3kZ9OYCB2Zmc0PqpMDef
	VHNIWHFiA9qC1kLfbPzV5qHyHPyl+9jA4VnxI8LCjrfxJHsHJDWkSWKfAjTci7ZP3YoauduzOm9
	Rt
X-Received: by 2002:a05:7300:2148:b0:387:cb1:2214 with SMTP id 5a478bee46e88-389bc5fd6femr3826361eec.22.1796823442867;
        Wed, 09 Dec 2026 05:37:22 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:ac50:3303:1047:e03c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc17c7sm10727794eec.22.2026.12.09.05.37.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 05:37:22 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
	Syed Saba Kareem <syed.sabakareem@amd.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	wangdicheng <wangdicheng@kylinos.cn>,
	Chris Bainbridge <chris.bainbridge@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v4 06/10] ASoC: amd: renoir: Preserve probe error codes
Date: Wed,  9 Dec 2026 20:36:15 +0700
Message-Id: <20261209133619.1215-7-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
In-Reply-To: <20261209133619.1215-1-phucduc.bui@gmail.com>
References: <20261209133619.1215-1-phucduc.bui@gmail.com>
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

From: bui duc phuc <phucduc.bui@gmail.com>

Return the original error codes from devm_request_irq() and
devm_snd_soc_register_component() instead of converting them
to -ENODEV.

Also remove redundant error messages and simplify the probe
function's return path.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/amd/renoir/acp3x-pdm-dma.c | 16 ++++------------
 1 file changed, 4 insertions(+), 12 deletions(-)

diff --git a/sound/soc/amd/renoir/acp3x-pdm-dma.c b/sound/soc/amd/renoir/acp3x-pdm-dma.c
index 7a3e8fa3c191..24601a34467a 100644
--- a/sound/soc/amd/renoir/acp3x-pdm-dma.c
+++ b/sound/soc/amd/renoir/acp3x-pdm-dma.c
@@ -434,19 +434,11 @@ static int acp_pdm_audio_probe(struct platform_device *pdev)
 	status = devm_snd_soc_register_component(&pdev->dev,
 						 &acp_pdm_component,
 						 &acp_pdm_dai_driver, 1);
-	if (status) {
-		dev_err(&pdev->dev, "Fail to register acp pdm dai\n");
+	if (status)
+		return status;
 
-		return -ENODEV;
-	}
-	status = devm_request_irq(&pdev->dev, adata->pdm_irq, pdm_irq_handler,
-				  irqflags, "ACP_PDM_IRQ", adata);
-	if (status) {
-		dev_err(&pdev->dev, "ACP PDM IRQ request failed\n");
-		return -ENODEV;
-	}
-
-	return 0;
+	return devm_request_irq(&pdev->dev, adata->pdm_irq, pdm_irq_handler,
+				irqflags, "ACP_PDM_IRQ", adata);
 }
 
 static int acp_pdm_resume(struct device *dev)
-- 
2.43.0

