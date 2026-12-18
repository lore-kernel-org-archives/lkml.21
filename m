Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797567000;
	b=aEluJeTxgF0K0kNUlsbIKrQ+S/sLWGPFyaPFPp2kI325ziDATsdZycLB3L0oqqNBwv0r
	 8KFABx1Nex1mbeXa54fOR+ZC1gkh5MhzK8TghX8THOxveOOJUUgMNyXY8ac29QpJbdr8B
	 ZHtXY+DXlUduZaFkVrdZAN3WBr4oWfgi9VCyPUKxlkXy+0qgaja43o9341DaRJiqq29xX
	 7ewy0L6dgm4sh+GQ6OLRu6A5wO7CSrG36oRNUEHoa5rEWupQ7qXIv2E8hKEqAFf1pL52t
	 JlcBW/Jq30TUTLQh+Vc6TBd7LFxpasF5fyJuOxY/NkLEQopsBhDzCMXagK0/HyRloLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797567000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RDVPk+A2Pt8jQyLhcDX4WOtkFs826ZXgbDEUbh4yTT8=;
	b=cBYEqgzqAwuBdA+vkVFC6Kv8nT/RxJdENxZywHUg8i9jFCfMbwRZgMzqkUjZVT2EmoZU
	 VZ/vVMUSizbhSjZE0XNJGTC2BcFvtbi33kY5TL26kbmK8aDvZ7sV6kvOMzmN56xW9/aLr
	 WrErEFjSqoKHDs381TXpIglPtInwbY708OTk6ytzjlzjK8oJWK+FOj8l92qITrMXW8ONr
	 TaLeUA+qQKnizXzUu04ihtuOalReCRfJjwMCFVf2Lem0x8pzWKclu65ccKYQGljQP6CXm
	 xNxUnH494eURNomnWV9Yy3hX5pwbhtrfLoCTIVIxuEZ5tAhav3wurrC0l0d6+EIPc3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pEeAjn+q;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B259B606A33A
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:09:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B259B606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pEeAjn+q
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-8654b652538so907349a34.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 20:09:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797566999; x=1798171799; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RDVPk+A2Pt8jQyLhcDX4WOtkFs826ZXgbDEUbh4yTT8=;
        b=pEeAjn+qkid5qfGLaqYQF9Z2dDInQIeI5KiPuQmBcNhodT3HqqJJw0Uf593TioGWhv
         0S/3Gk7iZsEPXLWUwo4GpnHYgqkCpXyapD43bUUbplYKGlvQpLks1yvPHs6I7/9C+LxF
         kdftlRT0m+ESeds5W1z4zklMv2NUH51Mq5YTp1HDSxkdfPvPxxIyoDIdQYmOeTzKgGCq
         +ncSPKXh2NbU+ru1q9hgkRpD4yb0wpomOWRAQ33FCZAxvc0KUnvR7oXmyfWmSCa2ZDHS
         4ic4G6hSr/RIRVGVAb+2H39Xg7Fw4sKfPe47QtLLapdOrtACsqiAxQJtYNS6qexEKRY0
         1l2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797566999; x=1798171799;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RDVPk+A2Pt8jQyLhcDX4WOtkFs826ZXgbDEUbh4yTT8=;
        b=mubKxJf+KrlMXQ4NWhZT8D68mxKmVcOzCYgJwg+CtGAlcPl4oudTZHJU1+AavPgoDt
         pCW8Uk6vaE1R13ByibfXleRSieaqtwYGJm4WPf0VCViHPo1D7ccP6ujSvYOOicxY97fz
         Gz5dh7yYs6d62QzKUxirCmhMLWCNL4ByHkjaRWlnnVnIG8XAstie7EIRsLqT7q93fJH6
         +rGjgXKez9Kxsvk5msjBn3NYWTq6S3y7t5vWv4ZYgzHyFsZeCXXE3qX5F7O7OjtSdZrk
         NrwY8Eh4rNC58kSa5QxSHSb/MzJG5o9+1irMM6TKaXVrYhsa2Mry6xJ7R9t5AML8zpt4
         fHPQ==
X-Forwarded-Encrypted: i=1; AL+hErHZD+P38KEnwqoGXFgkP52fV6RzAzi7Fi++R4M0sMke62/QBCXwW/s4/cHcuXynL5JFez48IOxo+gai5LM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFw3zhsnRhYpX0XaexhY0Qd0vcxzST2H9zsWl8Uvyf/8hUKqT/p
	5fFxAIrKm4kcDxU8hHZr00sdMYP5rO/d3Ck0A6OUQN1BuyxLy9OS2w2y
X-Gm-Gg: AZFdTZeFpaTLvpxGaE90W8aQHs5e/g53CN3cW9js457NB1r6ncrcYXVDrbprX14h2b/
	bcVxoF1PxnAvFN3xuyrtfcZZDpvXAXZQo1Uldh19fDQrGOG3y84LfpbSQlGfzCfwFdZlnhmtS64
	25Cvd/ckl8v2XFOD2VPPvIpKRNTBGH9SzK56tVvBY3HLwaysMgeu6YMxMw+hgvQotPLbUqDw3EL
	8yD6iXO/zYwuyG8Ksq7V0m4cR3WIhGcjiGVgm4UJhKI4SsXx1u2YPm2YR+wXuCvUTeu295sYZOv
	h+fUmtQpskhnrKdM8cJDEukjsT3eumfARNXvLPbCJEvJXXG802WwHwxQyD1NJ4lP1ukfITxB2p+
	426PLuB2PyrdbOwJ5+61HvfGcGQV33dUtOriSplcW3yrfoDjglErVYLBnsnJH9Jjc25oQoupGEY
	g1bf8/YUB/dfRRBO2kQNI2MoF4ExCxVU98LHf7fqE0zauu7d+uZfk1WcPEJk4ahXYM/usfmeg5p
	ABsp1ZKvN3brneSSJycS0iclKF7DtKNq3VGlRo1zrv6dzqX0rUlcYy3jvvF94cL04fUgJlTvvTQ
	DycF2/IBpGd0jBMBbRqk8rVQOmSO5HUG7TRXNpcmHGgH+4PdFpNzWWxYvlFeAoHv5ojLeIup+6e
	m+iGmvSm34qwtGE40gagfAH8jsTpkjJuWUb1P2AGNAWu0aPQoGUcLWWi+zju1bb3OAzKHEn1jx1
	lxy66F619PRCPJ
X-Received: by 2002:a05:6809:117:20b0:583:4345:a13f with SMTP id 5614622812f47-5834345a2acmr1593760b6e.32.1797566998731;
        Thu, 17 Dec 2026 20:09:58 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5824b0dedbdsm4781526b6e.13.2026.12.17.20.09.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:09:57 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: kristo@kernel.org,
	sboyd@kernel.org
Cc: bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	linux-omap@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH v2 5/7] clk: ti: am43xx: Put the clocks used to reparent the CPTS clock
Date: Fri, 18 Dec 2026 04:09:23 +0000
Message-ID: <20261218040941.1617552-6-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218040941.1617552-1-oss.patchbox@gmail.com>
References: <20261218040941.1617552-1-oss.patchbox@gmail.com>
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

am43xx_dt_clk_init() looks up cpsw_cpts_rft_clk and dpll_core_m5_ck with
clk_get_sys() to reparent the CPTS reference clock, and never puts them.
Each lookup allocates a consumer handle, so every AM43xx boot leaves two
of them behind. Put both clocks once the parent has been set.

Fixes: f9786f419d58 ("ARM: AM43xx: clk: Change the cpts ref clock source to dpll_core_m5 clk")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clk/ti/clk-43xx.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/clk/ti/clk-43xx.c b/drivers/clk/ti/clk-43xx.c
index 35af3079c002..4b431be454a7 100644
--- a/drivers/clk/ti/clk-43xx.c
+++ b/drivers/clk/ti/clk-43xx.c
@@ -296,6 +296,8 @@ int __init am43xx_dt_clk_init(void)
 	clk1 = clk_get_sys(NULL, "cpsw_cpts_rft_clk");
 	clk2 = clk_get_sys(NULL, "dpll_core_m5_ck");
 	clk_set_parent(clk1, clk2);
+	clk_put(clk2);
+	clk_put(clk1);
 
 	return 0;
 }
-- 
2.56.1

