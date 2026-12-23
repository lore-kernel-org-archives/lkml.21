Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028490;
	b=WUd8Sf6TIMAVSC9BeULd6gFKv8OiqBV7cYlZSLzRxMX7o6zkvNutqwObWMI9XYEOBT7E
	 wUQvMta8/Bq3Peh48uf0KLJbt8DBrJRnCnkJqoyo4z+mCTLaEDawO2No5lr1WHMAXk1Jf
	 CZ3itucZOeUVPdqryHn8m9utbyrz8GzPdsQ0puONFESFiE4cMlZ1DrTS939qFHKjtSObP
	 KfucV6p3rur91RjlO01FjUnaAYKq1Ofbam1HHngr6Q2RSCFL2xfXMaR/rZaVPQyHh9Qmc
	 R8VQzetR9P0YYEs8R/e0xY1MnWmsfkqJbgmvqc4lQ7T9S9SV1LelIBGSxfWmR8VQE+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yQSfGjW9sqCA8Sg7s7ybQJqE6VMRMac/PAe0YHWi2rI=;
	b=VjhCRsrSpRRAxK1Xm3pFBLJxcMGygpuM3LHUupimgV4uaFGAqKEyJmBZ9bMrJwGzI3w1
	 VPqUVgfY3yv5WNqQ+XC09YgqD0MZrVf+q3j42UUOmckbt7r7yT9/4x6oAB6AS62o9evIT
	 Wzsh7VbZsh+ogZ2oC1YMVV3cs0OV6a5ur4PTJ9s/0diuiwYAH8MVoBBCOASjACHdOANN9
	 2NtDDhnYJfJlIQA066gq/7K2pLPalwADf/LRRldPKZMus8/r0z4kw3V3Wl8dODualwv9u
	 OF/9f4UXadkC1yRrRtS8V6QT/+GRNpeTaseOyEfvWWuTx8HNaIiIJPlMIYfx3a4LhPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=AwoHXJZw;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52B7960A262B
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:21:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52B7960A262B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=AwoHXJZw
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso3445950a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:21:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028489; x=1798633289; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yQSfGjW9sqCA8Sg7s7ybQJqE6VMRMac/PAe0YHWi2rI=;
        b=AwoHXJZwZPSZCkAox5JujKnQkwtdVIzq8KaOFTuKcHJ8KqSOFUR9x8iMjKAP1y2Nvc
         EuIoRHblrrIyye+XYGa2ylNk3v4dnvq1erAwGDvGriQdcKq7cBXQu5w6N+0PvieMK2Pz
         kTgiSPFrPot6HjDfojELDGq4bWXr7Te7rUdLmr22w7WpoMEqJmdL0uRXKJT+wY+z1hap
         ras2dwf1dDRolAi9NQEbBreAYr4smCBNcyQnsw5NEq5gXxf5/QGR8Fi9/LMW8N7ua3fh
         JHc0Y8Sf+zLV9zLqh4wVayPFBTrd4bSHOWrg0oPflkczBFX1XpHstS9bwnxly/aZOHB8
         PWNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028489; x=1798633289;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yQSfGjW9sqCA8Sg7s7ybQJqE6VMRMac/PAe0YHWi2rI=;
        b=BoTgwp3IY4HJFWgpuNXMwJNotnWFBYrDKDBklxpVUpPbTrXcYHS5XdsXSXOiZFbPFt
         iaHuj2BUDevVgYvncW9odCaQyIbCJ3fWSGQyxzTq7gTxWM5gY4X0iFxEml74SbKXkary
         f6aTxyXeNWINA8dn/sGiROLErk1Jy8/9senV3UUHJmCnxN1lOCsG0+c18KWoyLW4GuaP
         QdhGVDRq8NEX9E0uxnbh6uP0z1aAQm8Wu9utNMfTRyFvUwK/ek6FZr1VEJHJeTRxQkVQ
         Q75+2j2Fo2atTqN6NEhLEf0S0riFdayMFTYtwrP8j/997uuJuMlUzLtFXjLAx2GSFcM/
         zYWg==
X-Forwarded-Encrypted: i=1; AL+hErGC28H6L7f0PxGl2wc40TRT6js021YSHkSbvF1HglyStWjHISHgZc6f8GYP0K1Gl8qdW4km2YdxpHB6CIo=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0JfMNg/cEH8j5SWRtdNAngXeTP24XJvbs3x+xthA0xgmTPCKj
	+/AYSKwY/MiXwTAdhNXvgO4WYsXM7YVm+JBsqRijWYW8ky9xoJvoE7gAwjgz8BkmPQ==
X-Gm-Gg: AZFdTZf7MC1CglnPpnuHVt0cyoMHwIKxORgFYHtNJnWTRnzbKGmbObnRxIvl7D6TYR2
	wgnWswD8cvmLlLkSsPHSz3GwY0TYo2CY9FjjD3/U6ajkT49/tO1ooGV5tjxyZD0fP8jXd8gK+H5
	H1ROACnRHyx4etlH8EboAS77BlLsQNB8tiTcNZfftJAE4chL8ypwldC+cmzOEcI9lsXND7L+BLu
	RqkvA/q5Zz++Nso7PN2b+tgTsRaRxFpoUstG7cbVqv7Hw5tUVwipmmDGJcMgsWHJg6XKjEpcZny
	dJDImJ6GZJySpMBWhQ7ZmtsgIt3VnRkVpWfEK32kzwsGfBivh4XLqsjduZnfD1m1iwV5IFRvPTX
	0pE+VbU1k6V0ItnBs4f2or1QI4OYs9f9B7n/AobSHdlvBZH5m8IINWwbJ7DxRFyA9SafVlMFwUk
	vev+APg67Kh3CwvheDR4IvMRwV0sQ3zn3KJvupsqEeg+qM4+j60n7lmzW906E1X3Ox5I+OQl7gp
	lrA2jSHXyan7Cxf4PjRmMSLXt+qiVF68MO0iLXbMeL75/6NQWgluT9tCSNuZU9TNExJ36qfbTNp
	9offgFmPYUbjiX4FFShUNOcgiVIJ02n4qVkEvc6lM58xDN52C9VAcJ509KoVRQuC+sYKutDHAif
	yLYGDoz0nCq90cyiLC5k/SvuSNqW7+2nBs2i1L5RuaKuMBDhImqUR6uf/Us7PQM6p+8LOwDZ5JE
	ExrMkcGINrljsaktwoSPUtkiaxZGWF3ly+/6C7xvPNXgc3P0LAUHAj1ljpdrWyG2+7+HJDMVtgr
	zA8zVYfVTo1+4tlvBRg9tzWki/3m66jBYZ4rGVw1VpiKAanWutpb4OsiZiyI1v8T8+34SSyrgEY
	0Z9tWVj2XAgqXFanqUdN5RrxzAbWXpW9dQ==
X-Received: by 2002:a17:907:9d11:b0:c59:ec12:fd8f with SMTP id a640c23a62f3a-c59ec12fef0mr356794166b.26.1798028488644;
        Wed, 23 Dec 2026 04:21:28 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5999fa7f9esm318152866b.0.2026.12.23.04.21.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:28 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kalle Valo <kvalo@kernel.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Kang Yang <kang.yang@oss.qualcomm.com>,
	Aloka Dixit <quic_alokad@quicinc.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>
Subject: [PATCH ath-next 01/11] wifi: ath11k: do not warn about a vdev without an interface
Date: Wed, 23 Dec 2026 13:21:16 +0100
Message-ID: <fa8d4db633df2f5d36c528423cda21f6a9472be5.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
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

ath11k_wmi_vdev_up() looks up the interface of the vdev, to find a station
that uses a non-transmitted BSSID. The monitor vdev that the driver starts
next to other interfaces has none, and every start of it logs

  No VIF found for vdev 3

The lookups for the vdev statistics allow for this as well, and all other
callers of ath11k_mac_get_arvif() print a warning of their own. Drop the
one inside.

Fixes: 7d992bd4615c ("wifi: ath11k: Add support to connect to non-transmit MBSSID profiles")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 74e552149bcdb..7ce85b0198824 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -583,10 +583,6 @@ struct ath11k_vif *ath11k_mac_get_arvif(struct ath11k *ar, u32 vdev_id)
 						   flags,
 						   ath11k_get_arvif_iter,
 						   &arvif_iter);
-	if (!arvif_iter.arvif) {
-		ath11k_warn(ar->ab, "No VIF found for vdev %d\n", vdev_id);
-		return NULL;
-	}
 
 	return arvif_iter.arvif;
 }
-- 
2.53.0

