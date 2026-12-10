Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946163;
	b=yYFVT7rZeoJsksaqSnQBJSqas+p63b3kLL5u2FPKxxdOBZsAiP6T+ZNP8JZh6Z5mUW8H
	 Cqy1g9OBBN4cSTHSBYiLXSLh2PWrl8uyphPB3vP4MtSxxb4GapXdGeAVFxgln6JAoO6aJ
	 DKBkZt9qxy1LsklVZFubbKBTGIggm7uJYfc7WZuMf+FX1GkRm/zS1U+/eupCfd8NEOY4b
	 Ug6d8Z+MDSso2gE30x8jG6EnYb8Pg6H7qe6nSznFf12NPlUIE0lt1Bz5GyvwMEOI/8iba
	 laLbm9zvOqtARiGQNStaFUl4IUOWGlmCT5NEsOkZHBjz0kmg5YeG8EE82/biFIRY+Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946163;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZI6Mtr4jfPnYj8y+7vxyDiHArHqZFvKhIL0pq6WIqlw=;
	b=EGuEXcDg1dDvrcLYNUN125IX8NKDr3nRU0SVkq6W7ZIecWfE49nEbUcJ6Qxa6xFARWTy
	 i3FbdfgV86UosMu9uoKV4ivsylML0tu/GYISEDxVUz1pUK7irRCvI/Sq73OlCWHn0xYy0
	 r/DPwbovX6RgH9WbTIOeg3/ux9CPo92vgQRk6H+LfXy43WGUProRYnuFob1wa2/qlxRG3
	 duCGDbps8exOw3h9I/Hzoc8VDY7uw5M3XYmHajV7wxegeg1b0BofoV2ORBB3fvOM+ClFN
	 KKKggU4QbGP1BVqQnFwJ1gXgn6uR71XVAloY/G10JVrnEvtv7YJDssjan8GsW9Bg1+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lnrXRCib;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="K2R/Gdvs";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53B8B606A689
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:42:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53B8B606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lnrXRCib;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K2R/Gdvs
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAKt9GH1528345
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:42:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=ZI6Mtr4jfPn
	Yj8y+7vxyDiHArHqZFvKhIL0pq6WIqlw=; b=lnrXRCibD8aVDgLVFfBr1tyMOfz
	kvT7r1m87l7850nX00RwWnaH0ALrFDam8YJrvi92SBadaXp/yrg7D9zJezBgc6hw
	rWyb+E9YPruVt+FAIkFHM66PhVcdfDzXFiLALfBZEfmEUqJWcBpw1JfWyqjwDeqN
	HOPo07C9b92608QqzTyrrrfzwgYYAoJrtKhueae/fV+MmBmxTgdkJO638l5n2Nl8
	wKGC/ljednizkbqI/ikWvKGX5Trlh3eimNb8/Dq1Z7Uo2brLQohE1b+ua7XiA2kD
	lV2/+f42wUDjL2TUNrq/DiNsd6+/IoVwjq2K7NF7JLPPEY/8ZdtutHrxkew==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htgg6c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:42:40 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e410e4b8adso206171b3a.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:42:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796946159; x=1797550959; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZI6Mtr4jfPnYj8y+7vxyDiHArHqZFvKhIL0pq6WIqlw=;
        b=K2R/GdvsDOKKQGJNZtEnPDcU11/EAR/nJHoq3LPgQtHhS6Bbuq+TJAvvGqZVjAyaJ5
         qP0kV+cquimAP8GxTz8gFS/A7U298rEbugqdUi4SLjdS6PvkfxWxzzKK+EbbVmw4ykVn
         rQyFIeVy3AalMK8gUu2HkBHrbe3pmid4BTOwq0aaT4tdXexhAxRgvG5JfR4HGRL0K+xP
         kSqsEWb8ZA/xmx/n/FKe8VM0Olc37cRvFL0BPV0/sAUbPeKbBfkDkEhG3Oh987Ro7DaR
         TqwJmIcw+3hBCTiISAHtL+MV1C/gUUO04548QnhngJKfQhh020SQ0MOvpyWMawVixfL4
         CWpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946159; x=1797550959;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZI6Mtr4jfPnYj8y+7vxyDiHArHqZFvKhIL0pq6WIqlw=;
        b=lJeJjd6232QQ70fkRGBVbLHnMsGgLGpzhzSFtTA3KtCvKmxryZZ2Wm963F/AbkoOWx
         qsh6Rxos27hBtubHPft6WFXo6nQYqmqKVQkk68xJtYOyjg3qjZtd7kGDSkSB6RH5pGix
         5qFaSw2wQdY7pI462BkP1BsRhWX0JazbJ0LGcuTwRMXudHYlF47y/WywwqKlxZVKtog8
         7BjI7ny0KP/1+Y9pBZtEXq22SnGahgtDAEAPw0SkwDCly/39Lw1mscvusMASTKkSoWlE
         zFFl5O5IRupMmOX5qpf+MKMGs6LX+XorbomIwHhdleUjerxpvtGqGvOUd12lq82QyV+k
         afyw==
X-Forwarded-Encrypted: i=1; AL+hErHLvIubJ6ur/yf/QYtqkvdE9chtqZunMLtReZjBGzIjnVhAGOusCCxuK54r319vdr3giqBRROA2nPuBCiI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtzNPW6cgH40RISizNvCAwgJLUfPZP9ECqlV58aQPhGerZYpI0
	Yg/ahgKshuEWbQcjyXZuAocrUbc+cqNv03YSjdwmaUBnk1PEE4cUQK4bxHPb/2m4MqJ9SkqroRH
	FnUhLP9Rqgo4n8VDsROkrYOHwIIHFuXCMRhY18FbcsLssjdD9YYtscqaY8MyTj1SW0Jw=
X-Gm-Gg: AZFdTZcmdLuXciybajml7ZKy4QKf1do9Uh4MgqowPXEgI5GR1VbmEzuOBNIqFUfr/5y
	xg8hFYKOXSejSw+LblIYtGIo6zHHg+6UR7fb+s4aptalnwFgT1v3CHrDlmmTe6x8JLYNeWltyeX
	6m47R9n/0kcKsq9QmoQE21pHdFCniveRnDlTOMc5Em2e5V6dzVuWDfyWHETNckcfO7PdpLif7ly
	vJTq41vh5ZvJ/JhF3sM/fNvp/lQ2bqdL+MNgOdlrrBhN+c46Fg4zDZIKnbDzddy6Hrg6KBLfNbj
	XUgU4XXo0bi0EWqCD8fp3nAQqV4DarEVjp9XcTqypPsi4N/rQMjDhW6l4+aCdrHN8XZShnA75QV
	axd+TO5WjMMUYi3QKlTfAhCUBy7Xrw3oAwNsQnW8L1Df9P2cujUAoroWYEUpJAxUnD5ELUZl91b
	fXpD9+NzlnpVuiHbOuUGES3zsxFnLDPp/smWS5BS+9eu2gYNzncFf4Qpv6eSrE
X-Received: by 2002:a17:90b:52cd:b0:3b4:d00b:d0b3 with SMTP id 98e67ed59e1d1-3b8ba8582c0mr518323a91.51.1796946159294;
        Thu, 10 Dec 2026 15:42:39 -0800 (PST)
X-Received: by 2002:a17:90b:52cd:b0:3b4:d00b:d0b3 with SMTP id 98e67ed59e1d1-3b8ba8582c0mr518291a91.51.1796946158779;
        Thu, 10 Dec 2026 15:42:38 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f25501d9sm310940b3a.40.2026.12.10.15.42.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:42:38 -0800 (PST)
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
Subject: [PATCH v3 6/7] drm/prime: drm_gem_prime_handle_to_dmabuf() cleanup
Date: Thu, 10 Dec 2026 15:42:13 -0800
Message-ID: <20261210234218.19900-7-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA5NCBTYWx0ZWRfX4MHVwLaiLFAV
 1B755QfMz/Eq7P61+g8RhKuSyjyZtQJAJFBkIdxdvCap3LSkG0Gs97uT864tryLhZgmIm6YQ53Y
 GXFT9TrEcNruvUkogt78ZWv4miRs7xMnwLOULlCQWB+ekYuUphyiBY2noSEh7zY+p/TwxPR1one
 t7c0xeFlx20otEAY2WYfmUA7pjmv0+fXgaYhFP4RhDgdYd/F63gmDY78BFuyncJw9kBN+3qHSuu
 tLQoSXBntiNd2CbUN08h3vKb60/e7/6/d/kRqwfn46IP8cl4vZGs+a4EbBFq3Nj2lNPv0i+b2LO
 r49P/8nyAnc4Nwur2y6URbwHPrOzhWp8rYchn9gnGJaBJxgUAlwuknDNixvsyL6yEqh0P9QVHbD
 aKZZD2ufqM5xujH5yfMsKCujTK5JwACZgF4s7ciTHhsjPBHl2v80VtqK52qaGeoq6pXUp2H0KGU
 q72ue3QmUVxizhzkunA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA5NCBTYWx0ZWRfX/2D9VPgBpqfb
 E5mgH9/mQroBhHdB85gdTdS980X/wu+2u+kBB6Br5eHqPcWrJJYeFiKpBpYDHhz4ai9ZyD+/beX
 HDVqPdcti5u18FNGmk0e06fHK2EV+58=
X-Proofpoint-ORIG-GUID: rYxC3f1fD1Av1btcu1yiOMG0E9M3_1vS
X-Proofpoint-GUID: rYxC3f1fD1Av1btcu1yiOMG0E9M3_1vS
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1b38f0 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=matxIgQB8OF0wr1UTGIA:9 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100094

Use cleanup helpers to simplify error paths.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
---
 drivers/gpu/drm/drm_prime.c | 29 +++++++++++------------------
 1 file changed, 11 insertions(+), 18 deletions(-)

diff --git a/drivers/gpu/drm/drm_prime.c b/drivers/gpu/drm/drm_prime.c
index 63bd62be3fa1..30b0c7a5f727 100644
--- a/drivers/gpu/drm/drm_prime.c
+++ b/drivers/gpu/drm/drm_prime.c
@@ -432,21 +432,19 @@ struct dma_buf *drm_gem_prime_handle_to_dmabuf(struct drm_device *dev,
 			       struct drm_file *file_priv, uint32_t handle,
 			       uint32_t flags)
 {
-	struct drm_gem_object *obj;
+	struct drm_gem_object *obj __free(drm_gem_put) = NULL;
+	struct dma_buf *dmabuf __free(dma_buf) = NULL;
 	int ret = 0;
-	struct dma_buf *dmabuf;
 
-	mutex_lock(&file_priv->prime.lock);
+	guard(mutex)(&file_priv->prime.lock);
 	obj = drm_gem_object_lookup(file_priv, handle);
-	if (!obj)  {
-		dmabuf = ERR_PTR(-ENOENT);
-		goto out_unlock;
-	}
+	if (!obj)
+		return ERR_PTR(-ENOENT);
 
 	dmabuf = drm_prime_lookup_buf_by_handle(&file_priv->prime, handle);
 	if (dmabuf) {
 		get_dma_buf(dmabuf);
-		goto out;
+		return no_free_ptr(dmabuf);
 	}
 
 	mutex_lock(&dev->object_name_lock);
@@ -469,7 +467,7 @@ struct dma_buf *drm_gem_prime_handle_to_dmabuf(struct drm_device *dev,
 		 * but if that fails then drop the ref
 		 */
 		mutex_unlock(&dev->object_name_lock);
-		goto out;
+		return dmabuf;
 	}
 
 out_have_obj:
@@ -482,15 +480,10 @@ struct dma_buf *drm_gem_prime_handle_to_dmabuf(struct drm_device *dev,
 	ret = drm_prime_add_buf_handle(&file_priv->prime,
 				       dmabuf, handle);
 	mutex_unlock(&dev->object_name_lock);
-	if (ret) {
-		dma_buf_put(dmabuf);
-		dmabuf = ERR_PTR(ret);
-	}
-out:
-	drm_gem_object_put(obj);
-out_unlock:
-	mutex_unlock(&file_priv->prime.lock);
-	return dmabuf;
+	if (ret)
+		return ERR_PTR(ret);
+
+	return no_free_ptr(dmabuf);
 }
 EXPORT_SYMBOL(drm_gem_prime_handle_to_dmabuf);
 
-- 
2.56.1

