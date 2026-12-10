Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946164;
	b=FreKXT2hGX9y+szRs6uXjsuG2JmLlQK9cFjGflII13f1UKyGB/Feb/no/LDw2Ha/7dz2
	 wnGyKj4xCQGl+OKmnIYTvdkMBzCepymLGmQx99i0x7zF6eNFWPFkFFiAmtsBB4Ur91RRj
	 SP137PwiFpCBseJRnJqUuWqx1S6hSjKrN8DNg8RtDlwJO0skMmyL2EsTIvnywXzlfttK4
	 kIyDcjAGHnavjXHCxSFEZ90ETpDnvKTT7L7o5C+u5sE8+2d1LaIorImM6ID/tW5xdd53Y
	 yTgZeyUx/BiR+2hm9yKeUyfAziaAyCQrYrw8RRzk+eHowzkwJCLChyRsLYC9ldnVK2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946164;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bVqptRToFR2iTygcAf1eDsPWsYcGguYxqkIwJQssCTA=;
	b=gHNu/WTzDgf8vdyqTh1f3Nf8iUNPdoWGGE9BRHOwpxMwWIvpLtuvpV4qDbUF3E1p7Tgm
	 twi+Yf3L/vQ8zEN6SxkIMJvLn8913mFnxZCpjO0o1aFesvlX22A+h+eAuHz7kFSr2eeZt
	 Sxm+UUy1bevjN2OD4hTBHMx+8t7eCeqkeC9KjJ1UzJYd/Uy3tZCbFaxWMippPxNvry5No
	 0CwQdThA1aI+KgkRvzpEm/1ZhlteYzifn+TFhEC7WgYVOXAh7PZfqFHxeOVMZEMafJD7v
	 wb/Tk1YfXqdgTnEU3Of5SFf+Mgo01QZ2BO19BvaMYrnPwFiYwR6Y11D6ScL/I3QQlYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MGEAIV2S;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AJ8qYQU8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CB19606A69C
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:42:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CB19606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MGEAIV2S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AJ8qYQU8
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAJxIcn3227543
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:42:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=bVqptRToFR2
	iTygcAf1eDsPWsYcGguYxqkIwJQssCTA=; b=MGEAIV2S9oYefFb1wG5WBcCT0Oa
	Xmkhl1zoRPZwvrdBeJJpcfF8G9hG6U2FBkuJueotnmyIv54dYNt54euLZFSMrgmG
	HBLR3ncLr57Rh9NAGxy+bjAAWujyUxrezXJ7XrOTHkdU6hNPEFAs8F9dy0mbbHf1
	fM+ZFQUE2X/v8uuuzprfRGcYuQZHiwPeEHMfZssIkVKjbuk0rjaO55f18+BP6YFF
	hkEHbHCQo7ZE54zMtHSsUALdemT04pegBgtw5/vE0qnfhssH4n5LjIlIh0IbVG5T
	LtiNLyaWOAZluGQVNge2Og6TRpr/SBybujl6t5uYpbA13gS/PTS0/m7z29Q==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwxgaj1s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:42:41 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e3b16ae735so41326b3a.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:42:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796946161; x=1797550961; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bVqptRToFR2iTygcAf1eDsPWsYcGguYxqkIwJQssCTA=;
        b=AJ8qYQU8av9FyvoDUpf9Uvr98rpBYHBw/KxTQ5EJ+5WKySm0RtJMjJvFw3UjyC17+K
         DXvBCaEtqYpx1NJJTtror2ZnULrsNU0DBaFPBW1od+rK8A1hX3MNkzQa4TEkR//CbECl
         Xux1WCQ4Rk7HpQL32zlZzXPny4SasubuC+x1wrakLMru1qQ6KDcaPy2nJINlP+LsWG5N
         3mgkeeYRZV/XY/n4ER0KVhzaKc2KUM0Pv4nfWwCzCj2fy9rmSiIodglPhbhX294CCtas
         nXomkgzJKWwdIbGMOPuR2d9o96whUgQ/c8kDYWOnUZbgVTVaDkbCyP4sRhYya1t8OdVP
         eRVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946161; x=1797550961;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bVqptRToFR2iTygcAf1eDsPWsYcGguYxqkIwJQssCTA=;
        b=BZgbVi6l+ayxVUqqDPl2Kk9tW8mPmwcVpwyJSkrNdC4HHfobdBR5c37nHFtcfJJp2p
         C2+usVo847H/n5glG7jgn5xFYoMQygJSRz9F+g/Mp+sGICyGnrAF/anvwAffhnQEjLe+
         L6vIjWslyPdPbu1a7+Na/aEWuEZ1OwGoKK+2dAkL0HUngLdPY0vD2la9GB7awN/mUUEx
         MkGR+gmDl2NIgCGgser7QlE/z+M0CEYSo7/fXAcrGedYwcfbG+Yjtwto2JSXEle24rP+
         F3mLPfleo/YYJFRUErcHh+NRC3zT+2qNTHAw1LYe4Ki4BzjY9MIZHtZ0dTxCtEBLTb8N
         G/3g==
X-Forwarded-Encrypted: i=1; AL+hErHuErf3eOZVHYgahX23UUo+8lEXi4atJeMQHxBSYj7uxXd/TPKnq3dZ1KAb9dwdXYhCvzypQlAjYV2UAXI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQpK+hg/yjFy3fnKxt4tpyGzD45KnRaxp6zVCrqmec/9lF5yrH
	talU8lqDfRPfH2VXSUku6iMXoxiB6a9SSmA9XOwoTUpVEfC9RyLRwuF6A++cEElrnFr8UCUjABY
	4ONZvy8/osPSrSx1B2F3XGk2UhrGP7f5E/sA8svT23gyoZXIYrHBn3985Hbaqlq3hMfM=
X-Gm-Gg: AZFdTZcodeP5AnwQ5ZWW5QlKFqx7U9uanr8UO1GWZjEqEDQqA+SJvkukgN9IRaadJtf
	BaefR3qT3l52Ku9zFJSgDa//7KMk8nfVljou6ZdB1JrJG+pdWHlM8ry6DOZ+TzkrAMPamgaTdkf
	R78lu7PU0DmJsA0giT8sv5y0ThZhejA0g3Hin13vZ1+RAr+JHz7z0SyMe4VX4gVB47D3szAhS06
	PcrGJ/P4MmapTZXwg3luFSjxJzUNpGMCF5W1UVOVLg7OwKm7o25skdsLjGrZZ7mItnBmj1s528x
	4vTrJKQDepLQXqQ6a0lfCT1doFHlBpEmpJKFFrCcpKRlWFT59sznTvcvdRIHdHxsXp21ZElr+32
	ilVph1YSniQHpCwvqy7ZX6RnkMJSDkHcKnp2J7I8mHOiCQEm0hg1iqly+JbBwm8bMD/vOR6d5xX
	SNMUpzU7p5OHaNR6XclvGJZyJwYGfSAJzxx3iEJcOKmQ+hWXUHf/KcBjlLVSDdRQ==
X-Received: by 2002:a17:902:cf42:b0:2f0:e66c:4c3a with SMTP id d9443c01a7336-2f47bc4d9a3mr7619115ad.48.1796946160549;
        Thu, 10 Dec 2026 15:42:40 -0800 (PST)
X-Received: by 2002:a17:902:cf42:b0:2f0:e66c:4c3a with SMTP id d9443c01a7336-2f47bc4d9a3mr7618985ad.48.1796946160147;
        Thu, 10 Dec 2026 15:42:40 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a365dsm2923205ad.48.2026.12.10.15.42.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:42:39 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Philipp Stanner <phasta@kernel.org>,
        linux-kernel@vger.kernel.org (open list),
        linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK:Keyword:\bdma_(?:buf|fence|resv)\b),
        linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK:Keyword:\bdma_(?:buf|fence|resv)\b)
Subject: [PATCH v3 7/7] drm/prime: drm_gem_prime_fd_to_handle() cleanup
Date: Thu, 10 Dec 2026 15:42:14 -0800
Message-ID: <20261210234218.19900-8-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210234218.19900-1-robin.clark@oss.qualcomm.com>
References: <20261210234218.19900-1-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA5NCBTYWx0ZWRfX7EciaX+yQM/R
 gykFWkYuDL03sW+Vs1dAs/M8KXeO9MvmVJVr+TOIJW5k0CLatime5wMXYaeu7VbjuiBBsD7mbgh
 5U5RY/jCO2ggIxECKbI2229mwowr3+laib/nYgcD+qOYtI7bjSLp8BKy/OAVgIdFMiDsev8ktyY
 HlkFv+d28QTTysdklKBubYEM1cZoAnDJbgK6oZTQ4qSDMQqxcP1gw1h77Xip2Ir/8xFliVDaWw5
 sCyMBFqaxlV0RCv0PlfK80aIr7S/AoPQxQ+X4Z+fWLLsIK+GTWkezrKTMvhkx/Bj4hV5S1qT3ZI
 g0pQ6weB6r37xRXwaVjICvpl3rWnQ/BLiZ8ly5O1fCrSRYCvNPhCZp/Yl7asoU1spABoa73cT4x
 tjHkOiL6Qz8z32voEvg36SH0837IrbpZejrUb/g2MuuZxYiooWnZpAqkdaUzIMfsu1ov3UPPH5O
 rF/bHnbu9hOq/bIc9qg==
X-Authority-Analysis: v=2.4 cv=RaYFmFtv c=1 sm=1 tr=0 ts=6b1b38f1 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=vSLPd4ArTQFHxS6BfacA:9 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: SGZF9gOPFsuvSW-os7QrxFVVGSDJNEJx
X-Proofpoint-GUID: SGZF9gOPFsuvSW-os7QrxFVVGSDJNEJx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA5NCBTYWx0ZWRfXyGr7bKi4w8aR
 7hQuSUCT0arXdTaVO5ez72cnrIbAW3h7R6O3sYCNIRMitXdr1U05COPT41HWzyadksQNtXRD8XG
 VTBU381ZsCBPc1DjVBXuKrx32YtADsc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100094

Note that this changes slighly the scope of prime.lock, ie. in the fail
path it would still be held when drm_gem_handle_delete() is called.  But
that seems ok.

Otherwise, drm_gem_handle_create_tail() dropping object_name_lock is a
bit awkward (here and for other callers).  Which is maybe a sign that
this should be sliced differently.  But that is a bit more of a
refactor.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
---
 drivers/gpu/drm/drm_prime.c | 18 +++++-------------
 1 file changed, 5 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/drm_prime.c b/drivers/gpu/drm/drm_prime.c
index 30b0c7a5f727..aed0b3cfdb63 100644
--- a/drivers/gpu/drm/drm_prime.c
+++ b/drivers/gpu/drm/drm_prime.c
@@ -293,20 +293,20 @@ int drm_gem_prime_fd_to_handle(struct drm_device *dev,
 			       struct drm_file *file_priv, int prime_fd,
 			       uint32_t *handle)
 {
-	struct dma_buf *dma_buf;
-	struct drm_gem_object *obj;
+	struct dma_buf *dma_buf __free(dma_buf) = NULL;
+	struct drm_gem_object *obj __free(drm_gem_put) = NULL;
 	int ret;
 
 	dma_buf = dma_buf_get(prime_fd);
 	if (IS_ERR(dma_buf))
 		return PTR_ERR(dma_buf);
 
-	mutex_lock(&file_priv->prime.lock);
+	guard(mutex)(&file_priv->prime.lock);
 
 	ret = drm_prime_lookup_buf_handle(&file_priv->prime,
 			dma_buf, handle);
 	if (ret == 0)
-		goto out_put;
+		return ret;
 
 	/* never seen this one, need to import */
 	mutex_lock(&dev->object_name_lock);
@@ -328,18 +328,14 @@ int drm_gem_prime_fd_to_handle(struct drm_device *dev,
 
 	/* _handle_create_tail unconditionally unlocks dev->object_name_lock. */
 	ret = drm_gem_handle_create_tail(file_priv, obj, handle);
-	drm_gem_object_put(obj);
 	if (ret)
-		goto out_put;
+		return ret;
 
 	ret = drm_prime_add_buf_handle(&file_priv->prime,
 			dma_buf, *handle);
-	mutex_unlock(&file_priv->prime.lock);
 	if (ret)
 		goto fail;
 
-	dma_buf_put(dma_buf);
-
 	return 0;
 
 fail:
@@ -347,14 +343,10 @@ int drm_gem_prime_fd_to_handle(struct drm_device *dev,
 	 * to detach.. which seems ok..
 	 */
 	drm_gem_handle_delete(file_priv, *handle);
-	dma_buf_put(dma_buf);
 	return ret;
 
 out_unlock:
 	mutex_unlock(&dev->object_name_lock);
-out_put:
-	mutex_unlock(&file_priv->prime.lock);
-	dma_buf_put(dma_buf);
 	return ret;
 }
 EXPORT_SYMBOL(drm_gem_prime_fd_to_handle);
-- 
2.56.1

