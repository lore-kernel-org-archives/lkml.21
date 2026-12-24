Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798099513;
	b=UQPZpFfDhPt0GHjIPt49BlkSivJIDmMkfdBvhOYhxJJnvqvjLWD25tQNH4mj/JeiyTJV
	 1Ccd/Qrj8A8+LJs+TiYCrq8vCJzXhbuyAu5vcP2Bz0doov76RWxR44E1iFEesmKMX/0zE
	 JMO8IIi5w53TM8hZf9nR9e7nvA5btuo4wtrPI1DGmIPFHsuPm4JNUVIgDnO1A3RY7/7Dr
	 ZxtJv3xaFaBH3PKK5uogULLO4w0HX4pSxuenbEAG0IE5h7zrTZiEp+de5dH5Zs2497WM+
	 p9KHSVbYONSaKfLD5tVx4wXEzZr6jnl0yAUwEH9MlW7j/bOLIpuKS4MUvkTpyAKsS8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798099513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=zbrsSQrDQOtnLKxU4ZV0zA6lKbnTcZKiiuNMDEI9kpE=;
	b=GFWwOdCwqd1MteJf5x1w2zBJONwZwD6XFgWLZ3d7DceKiTvjgFrPFanHsgEBVWytoFuT
	 6sBjzlnXELpArIP+Zn6v72Rb6cb70Cwwal9H0wWolOGT1ysm9r9bWmAqQSJ47axM0zwOE
	 kWuqSCnuCDmbP+a+Um8T2A1uoF+t8xVhF96YRx/ZSpC4qAvIf9o41CyRDj2jkokN3Aol7
	 lratcAEa3v0LO0bvldllYGfRBURKFBsNA4FMESOH900eT2r2JBsN0KZt4nMZKYjNjEXl+
	 eIXnOsJtoLFtPHZIYT9lK1deHGlXI2OvSzcYNm6eloPxNuINHbv78kjo2bpryaEe2aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sZ5on3T3;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EA0A606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 08:05:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EA0A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sZ5on3T3
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce1525052a1so1016267a12.2
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 00:05:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798099513; x=1798704313; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zbrsSQrDQOtnLKxU4ZV0zA6lKbnTcZKiiuNMDEI9kpE=;
        b=sZ5on3T3CE97KOrhrPfELObdtvdYk+JeFrEjTa5np5P803wVTAFb7CxoqCqBwq5j0Q
         VrRcHTq3JfMPRpHqsJk3me6W38EkCfonzjnX+kEKXgTxjNFaqrJjsfykILUaF18uSWFV
         FUKnWtdecfGQOVhhRBEHXYhgM286HDVV9aukUKj5n99TcHMfrrGk134GLsCUC6P1/gqi
         qFCxqfhZKl3IiRdUYkHIpDc17ZxcQQzN9+FhPBPBHpoR/tY+7uRblMj7Fmvqgkw7Pel7
         T/FeLObTz5PzVN1+3ENN0VgYtXTROjiEhGoNRR5YJMlxS9BSfSpprRZUWUquUvxussrC
         TD3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798099513; x=1798704313;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zbrsSQrDQOtnLKxU4ZV0zA6lKbnTcZKiiuNMDEI9kpE=;
        b=FgMxdNFTdV7N9n906USE7FdIia3GjIzIMdBpJ5hvmjYYm4YTocRqkPE33ds42tm9Pm
         aQN2r3k841MI4j0ULtdnU4l/ArXWHTW+j1BijYh/HcL69HXukPmTY1Q9FPo7Wc+wduBk
         Reo2WaP2TFLBwzfgoUNGr3x1rF5wZwrFNp/dqpHu8990nPpL/zL6oyKgOiQfrmynTJxg
         gUwRzrRhHrzqJyb0VUGnn0iUAptfI/q8ceqHf3XLYDPF5pdaAMQNUq+YpbvlTrk0jTnQ
         XkTm/IlhwqjCYvPDMefduQ2XCASXduImurM4AZJrwU3BUFt1J+gKEP2eSkAe769YwdGZ
         RFtw==
X-Gm-Message-State: AB4q+uFawCOMQAQEzeoyq5JBW4s/tY1j/x0hBbEidpIqbvARRz4rolMV
	pJQSwvu7H25C2WFdeZSGhtGsq2/U6cjt28mK5VKLyzq+6/WzE/P9X9Vc
X-Gm-Gg: AZFdTZeUPSdZCzxEgzim4mGtbqud7Z0ouU4n9vv4xLLMM+RP0XVUjhDB2awpd00/xqh
	B6M8Nneb+DB+sZGkFT7P+NWkUCvCyvWnYq9qSp+kW95NPLiCDSHQfIEA0GaUumblCWy1Okd49L6
	/O54Kzr/2ynGbn9QMa7eTBV+T2OHl0Dbq8eg7mkblbvIG4Qfi6/DOlflNNxfXTbd/lQDecXJGMt
	tQxe5gCOPkCEXdfnYWcM4eQccQv/sRqzAwhavaEBiik+XFIQoqBuI+/LQP7ps00wxpksnqg7Qdu
	AIBH9fr9k8kQHdSRupDrsGjq082pXS2rEGvmyHpEpKCxqR7FsoDmFByRIE4fogdJld0wWc1p2HM
	CCEnnryMwm844vpZjHvRWb2VoMNA7WGayApYAM1uOf8uZjMVi3Vm6qbVwMOx5QiPwaZiYzU0tEG
	fufQKocxr4TyEMBJM9PauLbe+NH3DTygvUH19nDGL1FnmyoNzWtJ/7qosuXyJguQrW9X8/QTqp/
	MYJBXk0qC83qTR7ivoL7RTUZol5Icoq47YOGewCRTQ4tCETOKvl93+rhH9BidLA2UAYHBPVf7Kk
	uPiWhz/JAkm9KHRGMK190QdNTx7hsNr17bsja1QQ79wOz6TtDA==
X-Received: by 2002:a17:90a:e16:b0:3b9:b6cc:380f with SMTP id 98e67ed59e1d1-3bbbb7d3e3dmr4898038a91.41.1798099512603;
        Thu, 24 Dec 2026 00:05:12 -0800 (PST)
Received: from xa-004773.. ([187.54.48.131])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d361551sm13565361a12.30.2026.12.24.00.05.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:05:12 -0800 (PST)
From: Xingbang Liu <liu.airalert@gmail.com>
To: cw00.choi@samsung.com,
	krzk@kernel.org,
	alexandre.belloni@bootlin.com
Cc: linux-kernel@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	Xingbang Liu <liu.airalert@gmail.com>
Subject: [PATCH] rtc: max77686: Remove redundant zero error check
Date: Thu, 24 Dec 2026 16:05:04 +0800
Message-Id: <20261224080504.3533283-1-liu.airalert@gmail.com>
X-Mailer: git-send-email 2.34.1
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

When IS_ERR(info->rtc_dev) is true, PTR_ERR(info->rtc_dev)
returns a negative error code. Therefore, the subsequent
check for ret == 0 is unreachable.

Remove the redundant check.

Signed-off-by: Xingbang Liu <liu.airalert@gmail.com>
---
 drivers/rtc/rtc-max77686.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/rtc/rtc-max77686.c b/drivers/rtc/rtc-max77686.c
index fc7756c80240..178f74100277 100644
--- a/drivers/rtc/rtc-max77686.c
+++ b/drivers/rtc/rtc-max77686.c
@@ -782,8 +782,6 @@ static int max77686_rtc_probe(struct platform_device *pdev)
 	if (IS_ERR(info->rtc_dev)) {
 		ret = PTR_ERR(info->rtc_dev);
 		dev_err(&pdev->dev, "Failed to register RTC device: %d\n", ret);
-		if (ret == 0)
-			ret = -EINVAL;
 		goto err_rtc;
 	}
 
-- 
2.34.1

