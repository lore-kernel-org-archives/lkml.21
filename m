Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011518;
	b=KLvdavFGSOh5P0rR/URQcbdFd9lK64jYy2/ZIuHQbIniwhQg/yUpaLa8RYnsW+SQsQQ8
	 riVPzeVrRuvHLqijwM81++r5O3wVQ8UlWB71NqmvLH5BObhP1FL/hDFlV7c2xDCEuXbb7
	 hMNnbxZFAlKydr/8oxHxgNJNSjjZjF8GcF0s0oHvLN79eN5SwqftNzNGnYlYH5fBDxvMP
	 Tt9F1n8hGCV6ivEok06zj0PfnTFO2vjuxhtLkAh876Fb0YySJQgKCl0FJ1TJMYqIiQ/A1
	 EEdKFUOoCOLB58lWlpMfgVlD5TEHQfRL1hIW6OwJZVgEfnzX6d+vK8p0seR+/8HPCNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=NLPBvCk/6plIdfxHC/k3xbEdTBeUWh9AkAvyssTA5BM=;
	b=yEq1ARuEt2lj0wwPTHcFkZMrbfbTIkBc8Glk3na0D5K5y8M2knxm2asSOHAmt4TtTSAS
	 yZr6Aizjh9WYYPfuWrCL1xFK/Pc5CAQOGpdprDG2XAclSX0C9u7PsghSvQmUlK4D6ptj/
	 ESrfDbNSi1xa3cVUN6JHpN0r3Z4U3l5HUBEHC8AOir05xAC7K9d4KCG9q1iNStW66bc5f
	 RTlxYPlKGNmdOJ3bz9L/5AnD3+iCxMswrZHSO5hmoLro33pFUOc1Ob7pzClzNGD4dMzRn
	 mFXx0jdFAC1SnC+E9PV7ruyxAF4gaOxJ0cZ9AS4CxM0a6YUvdWnGZpb1khHdI1T1Pow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b="uR55f/SJ";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C209D606A68C
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:51:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C209D606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=uR55f/SJ
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so7222775e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:51:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1797011516; x=1797616316; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NLPBvCk/6plIdfxHC/k3xbEdTBeUWh9AkAvyssTA5BM=;
        b=uR55f/SJymxU76js5iH+4jTs7u+Ge4PgE+ApfdyPJsDW81pRR007TPLvbxwZzvebtR
         NNLztpB23Uvd7eWr5qDNWP6nAD6ha/C0AC4Imez45bAarQhWhLpWeff2IRs5ilw2S9cu
         cntfYsdabfuZfjmgq4BDVVVEeYHZkVuDW7nFTKFI95lu4PeqexYvuYGl1I51YSDhQZdY
         ro7cZHAh3LFkaoMittvLcjC9fAQM0X5pFIa5/vV+3kBxwjV42IlVuF2Tfq9i2AiaTcMh
         UjcW2mnLRDnt2wmRJeQQUg7yeq8XBfwJa/3lGwr4amJnhjMZUUzHdcsEYSbqGKUTYvuW
         ZkTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011516; x=1797616316;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NLPBvCk/6plIdfxHC/k3xbEdTBeUWh9AkAvyssTA5BM=;
        b=n9yELzlzy5BLFrTfv1mbl7/oes/HDzeofz+HM23qTenrWz1MqKANoSiFzwwsJ7+6kE
         betBrCOEGyszQLjxv75nLP3xNbGtmKKpI3G10g9IO5Uvf0Hbo03OvlGD9g7D2NnnSeSU
         gTkuLeeaam0TZDTicSbFT8VTA0CP84GoJYyofJmA65J9J79hhGFdwFfcBwpmPH7bPZze
         gnWaM8AOkrg+I/0ZOx588NtXJFgNuGgcv4eLNqdR4ywnoP1eJh32VLinI/JiA8PkxHje
         t/C3ailf+hvrJSIqQniVx8H8vLvsK+YNnkHX5s2v18dhcN+Rte5W28Q5gJVE0Ae7NmB8
         7xlg==
X-Forwarded-Encrypted: i=1; AL+hErFxzdW3ie295dOxahzjGVW0Rd3kOT7LNOx6wQDzfZXPJeJmYgxH7ceQUkNCwfj+28IAVokYUeKenPOVz/E=@vger.kernel.org
X-Gm-Message-State: APuU4Z9VSOhUjrafAyUz+1pFi0WP/Sn5TAZokzNB2l7wFiyxH2BjGh4F
	MpMQxpoP5ZFP2Js9kJ/uY19MUshtijTsAyFMwd1u+6YtI7ZN6qK+AjzNTrRP48w9Vhm3vUa4Mh/
	e4QEqPYxgmA==
X-Gm-Gg: AZFdTZdBeM80kPAhBOoFoe5jgvAnER6GqKkwafFzxgEizmKpddTrOH28EZ5yTb+bevw
	biIXG+u3Snqe/yhAdutwB0tKwR5LpK5qvrRVlTgxmibqcJCdCoaPKP72AB1S1k6Es+7aRbHf1vB
	quq253ujHlVvAOxfdYVlQCDR6+mCWbbXcMAYx3WEIV3rSZpVb7zURF8I5PTig97TIoll3vDTZLp
	5+t+0AUmB38VvmzbocatOiAhfBXy3z4hvKSFea6g3XVbe1l5vDzAwBpkQ6hxRQYZxKBTyWI5kIs
	9R8xftm0c5cXgInpn9D7qO9SfABtdfPIKcJa7Up1T4faYUnAOM8D3/jKG6Yd4dTg93llXWuUVEs
	jVdrBxIHfGPqOETsW+nH88bmKuGk9Sjlp+EnIAr2HXXP7c54rq5x9phNXA8ivC7a2oB1GN7OxpM
	KMxm+DtkVtLxA4G18q1qjFIz1SWtPqFIvwMdG0l5jKAOl9nT8VSdOhGZo8Y4WLHeraPHnZbATRC
	g3cuPhobj9Ca+xlpnDdF2q5xsX67lNV+WlwKY2BGBuGn6BcmVW1JFpv5T8LMtCfYWkSSoxxvr7k
	GcJJ9McorXczlbgH2x+KNdxyI8Jo0KN+wJNaSY99jInNnbj65EUKL5/Mn6wZQ+0KIpCyHrgHjQ=
	=
X-Received: by 2002:a05:600c:620a:b0:4b7:6b96:e431 with SMTP id 5b1f17b1804b1-4bc27a3f15bmr66681985e9.28.1797011516275;
        Fri, 11 Dec 2026 09:51:56 -0800 (PST)
Received: from linbit.com (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a781f4asm64871345e9.6.2026.12.11.09.51.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:51:55 -0800 (PST)
From: =?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Philipp Reisner <philipp.reisner@linbit.com>,
	Lars Ellenberg <lars.ellenberg@linbit.com>,
	=?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Subject: [PATCH v6 01/21] drbd: mark as BROKEN during DRBD 9 rework
Date: Fri, 11 Dec 2026 18:51:26 +0100
Message-ID: <20261211175147.688458-2-christoph.boehmwalder@linbit.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261211175147.688458-1-christoph.boehmwalder@linbit.com>
References: <20261211175147.688458-1-christoph.boehmwalder@linbit.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mark DRBD as BROKEN while the driver is being reworked for DRBD 9
multi-peer support. The following commits restructure the driver
extensively, and intermediate states do not compile. DRBD will be
re-enabled once the rework is complete.

Signed-off-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
Link: https://patch.msgid.link/20261206233942.344522-2-christoph.boehmwalder@linbit.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 drivers/block/drbd/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/block/drbd/Kconfig b/drivers/block/drbd/Kconfig
index 495a72da04c6..b907b07468bb 100644
--- a/drivers/block/drbd/Kconfig
+++ b/drivers/block/drbd/Kconfig
@@ -8,6 +8,7 @@ comment "DRBD disabled because PROC_FS or INET not selected"
 
 config BLK_DEV_DRBD
 	tristate "DRBD Distributed Replicated Block Device support"
+	depends on BROKEN
 	depends on PROC_FS && INET
 	select LRU_CACHE
 	select CRC32
-- 
2.56.0

