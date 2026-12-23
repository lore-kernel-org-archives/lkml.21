Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028507;
	b=bjJm4ZFQZZS+D9zSIFuffjTZ+ZgaV9ikQpOAkOERF2DTJoYQcHvZXjo+7Dspnv3kQS+k
	 fcgQPtSMWHrrEGCM6gH9NeUwZOsfkP2CgZMrKmpOYEDVRP9CZf9WzW9ATbylqigpSAlrH
	 iqGHj1YxRU/wRT3m4Jy8EcQXnLvUnwLkNFc4bPgmCmBPbfkVNvrAdpLz3doONXOnzXW46
	 eRrQ8Pev4hNeeBBPSyuou6JmMcrq87NX45YgUTmvugCsNfzGAmTnIvYmznqgVI+gjwydi
	 +DMsktSoCigTPdiMnGmK8CdMo9XLeeBWl6z8yRFiFBPSxQ2Ehzvx7+HJ+6PdZ8SdZlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fjPP9nDKt0jb/71TahXQDaOxXYV9fTbSyUqw6alZly0=;
	b=XT675AN1U1y8l6XOfQ17Ms7oMO1UB68g5woKZ70GH8Lw6dynI2WBBXgJbySrnJv5GlO9
	 Wg3e4GNkP2hhU0l5KL/goYMzu1tWkJbxcFvlBofG/daANLTA7vI6yMhxoS12bqver4sDZ
	 JJ/EOWrZYzOabwDTM1G++p/foje5MUwQm8iybzovv7sDHKbj7rw7zBBJFo2TPm39A6FYy
	 lfdXaksqBNHJX2IAuzcaulieYZuoo45kVopXenz3DHXWPTLcALJNumCjJHrEd08UHg+UO
	 GOJWdVcfmfuneWmOafOLSBtPFe8DV73dv2/TCAjFkr5kM3Gpr0nB2cq+89+/3PmyPwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=qk4rbX+x;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8147606B22B
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:21:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8147606B22B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=qk4rbX+x
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso2061738a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:21:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028505; x=1798633305; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fjPP9nDKt0jb/71TahXQDaOxXYV9fTbSyUqw6alZly0=;
        b=qk4rbX+xFeGm3Pcya1khQ/5ZYS0WR4EKza1Yc1ZBbPVbI5PMnZedCO2yGcsCSCZApq
         uqaA8yXta9VuSkYCn7If8I1LxNZYcK9dHQQ8mVWigqFXUdoAAJ/rvKyd3dBnVwLQHjMo
         0JDpYbOhhd9Ijniw99K8pIgoZFuR9YCj3OM/17zxPU247XQlJ4em6fcaJTqd9sYnAlsd
         jIIbOEeV83bEfx4b3BHfe49HyHEHovVoN066cGlq6X4a1tK+WlFE1vK7vfbPSFeJ5q5I
         t2HhhKWco2DTOJ/sHBBDkYd9ClGR5VfQJpOBh9tSfRa4fnu9FAW3TFG4vW8w57leiUlB
         +7ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028505; x=1798633305;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fjPP9nDKt0jb/71TahXQDaOxXYV9fTbSyUqw6alZly0=;
        b=NAWYIkU7/o5rsmQBgaivHIaELxOVLICkFxBYdrEqxM6idH/Rt0CzWrxAF4DH37ffvD
         UPrYqUgUu7q0XtmAbv9pREvoQ+tVbLQFFz7Td9Aegd6IIyaIwNyh8XX5e4E4ocB05W3a
         noSGBYQuVFw6nblfsWEvL8XvjGQdV8galptSz+FV8NXy8j4WQLzizYoRvWF+4E3WLihM
         Ap72+DmN+/fkMIcG5bRT25gZiYHzW6mAQKJjh/utDQPmgysMaRfqIHWFDR2iFMqgW4Qb
         yLwRoLR3svqW3myVZDsK3jTy7i3T+y8c3zWlJ0rsv7Fumafc++2GjqCsDUoJsWpAR3zy
         z7AA==
X-Forwarded-Encrypted: i=1; AL+hErGFQ5W8ClowUEjExoPi94xu0BTUrQWgswqeLafIAo+faQAx2VrZIYn/cVlXr09NA9/6fHmyMMuvgds04Xc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBHpqgKrecDbYKNY8vVabaouofkby4B19RJRdOjJVjkwMevzyq
	RBldFC1fRWaFdVRV7jqqQErybV6vI9RngGvb6Pl7zAjlT7QkPpDfiByIpjx5htEuyQ==
X-Gm-Gg: AZFdTZc1oVWgR0XXqB9GyFGl9sJRb5oNuDtLsld6PmGcws7B6TAPt4OKQOxg2M4T4PB
	l1lqjyal39JPzABGknolA46T/osmKXWcpSJQuIiWQb50gM+eJiIODaNG6ICiV6WlDIKtsXcciYT
	UdcJqzPYLmOaJBkUMw8WKbHVl7FOnxeCFJ/6Cj1evz4u4un5jlSbd0F9ERsiYsJ2d5UjcjCvF9w
	XGmZn0PsdaogF6B/qtC7hrRk4TvyEzYoO9uWla99cvx2oWfmcObStkP8A4xAfkYArLSZ3At8hZV
	M/8oFOkw8lRdB332gceE0xrghXeugLtDThXrDXKd/lsmEA60z8XOGQa8lYzowdty9Y+e9OYXtB0
	Ap3u/3NCUCdriT2yxXNC8pnkoCYcj0HwkL39veJ5N5aaH/OdgXMrTYkCiG6jxunEJfzBCFooHdV
	VZ9pQV7pg6f19vX5RxyXUzJItR+7fW9xKKG8vowXluDYbcLusofEQwSFG/VFmwuahNBGAZQWJ6e
	gcFMbb9bvvGhe/t8NrRvc3b4g6XBgiDEvxBtylndkWD0lXBtomoF111P4yBHFNLvRR/WnYZkWZ5
	VMUC1h9b5yGH0eomsPPFS0Wl+crAcMc0Zu3OHL9w/EKkkc6jKj7RM6X7QC9cfKI0IiBD0eRW6GY
	T1AdMeKuLn3A2K6ZmPd+pINEMD/J0BeapT1gn/NVGxPHdtyzZrZ4pBmn5Px3Iof6dBb8b8tCIig
	YT+HXURyMCBk8ht4YfiFk7lguyHn9Lcx4MQOyQ1qbHfbIbpUI9RzQ90Up19hl4Hulu33g5JnSBn
	d3fU+tM66ueeteetnGus2zj0NHpa2JHcv9FPPDKqbp41Sazq80cjOT6fYLcjGrDCOCe0ljoLo+K
	ocSF5MV1TEHDU2hVRPrOo7C3NuwyqagbxeWBK+eEe0jQaOUVlsxHipo=
X-Received: by 2002:a05:6402:5111:b0:6c4:998c:5281 with SMTP id 4fb4d7f45d1cf-6d2fed38241mr3501928a12.7.1798028505054;
        Wed, 23 Dec 2026 04:21:45 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cf94c8ecbesm3016221a12.30.2026.12.23.04.21.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:43 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kalle Valo <kvalo@kernel.org>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	John Crispin <john@phrozen.org>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>
Subject: [PATCH ath-next 3/6] wifi: ath11k: keep the maximum A-MPDU length of mesh interfaces
Date: Wed, 23 Dec 2026 13:21:35 +0100
Message-ID: <c0ac504ff3f204965fafc1b7ea5ccb21d0011312.1798010039.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798010039.git.julius@bairaktaris.de>
References: <cover.1798010039.git.julius@bairaktaris.de>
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

ath11k_mac_filter_he_cap_mesh() clears two capabilities of the third HE
MAC capabilities octet in the fourth octet as well. There 0x10,
Broadcast TWT Support, is the upper bit of the Maximum A-MPDU Length
Exponent Extension. A radio that supports an extension of 3 announces 1
on a mesh interface, and the peers limit their A-MPDUs to a quarter of
the length.

Clear only the capability of the fourth octet. 0x40, MU Cascading in the
third octet, is Flexible TWT Schedule Support in the fourth, which stays
cleared.

Fixes: 13591a1c3899 ("ath11k: register HE mesh capabilities")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 3ce0dcf90543b..f254b9b3086cf 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -5849,9 +5849,7 @@ ath11k_mac_filter_he_cap_mesh(struct ieee80211_he_cap_elem *he_cap_elem)
 	    IEEE80211_HE_MAC_CAP2_MU_CASCADING;
 	he_cap_elem->mac_cap_info[2] &= ~m;
 
-	m = IEEE80211_HE_MAC_CAP3_FLEX_TWT_SCHED |
-	    IEEE80211_HE_MAC_CAP2_BCAST_TWT |
-	    IEEE80211_HE_MAC_CAP2_MU_CASCADING;
+	m = IEEE80211_HE_MAC_CAP3_FLEX_TWT_SCHED;
 	he_cap_elem->mac_cap_info[3] &= ~m;
 
 	m = IEEE80211_HE_MAC_CAP4_BSRP_BQRP_A_MPDU_AGG |
-- 
2.53.0

