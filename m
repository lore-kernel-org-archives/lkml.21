Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458846;
	b=d52vytGEh+sHGHHmi02kwnG1WBPmRsXTNL+z0COdR22vyu4CeBV2u3iW6tLTklbUwmv4
	 IJ6SMw75U52SDz2uDEZE47nRw4KGOdHN2xFK5DNId2batmMKiaG6P4XR/+UQTDOCTewdC
	 UdDC87uEPVsTPkravGZGss2gbvGNTO2fr3xWDd7IknhELOQP9T9jC1p3hOC+4h23p86BD
	 mCbqr/ey3BPHJLRzIIcMf9Ped9+VaLU+Vo3500QS04mqTu5tEyxT3DrUnv6NQcdPolaQT
	 BOFAWZo5xu6tOHpG9lp0HqdjSqnpnaQARlYG+8xGNhxElB77q4pyKuQOTNin0kPJfIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458846;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AtygbpRJymQv83FviAA0Jv01GMXi046gLArfNeZE9/E=;
	b=iZPNZcNSNHuobvV2QbPolOWrLDwCKprQAlgygWg37WLOE4lrUE7Fi4Ay0/LNDoJh3jkR
	 4mrqsUE2eRHK1zuWc1DN7GwH1/epsY+dkg1X041dCZNsGBl5GtvAzaNK4ShL2f5FmUc9X
	 aZXakdibCddOSdtdmWddUzpZ3cfJGvSbHUCiv1rJ2VbgxxecLXrOaaimppxDwslhuiQjV
	 uToB4MAp6+/Y3KZ1F8X/OJi9abByEYcKN/nBmlt5+E6Wr/9CiXV4OjYUTEsqS3ctd5Rvh
	 /Dowo4Pmg4HSIKo6+S13DBlovLtbHRdGaLkHFH9yjs+NEcsli34U9DOKU5DFJlVgzVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jruor2pT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=en9QvC+4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57D2460A3811
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:07:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57D2460A3811
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jruor2pT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=en9QvC+4
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6V3J3467099
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:07:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=AtygbpRJymQ
	v83FviAA0Jv01GMXi046gLArfNeZE9/E=; b=Jruor2pTRt3A5jYIqrfHFJ6EeKz
	+R/yEEASSpfs7J3fyl7dVTOCRRbTaPfCstSJaMeiCLdIxhtx8rla+a25gTk/ijge
	iiy99OA7Dhwh5Udn74Z4/XQ133EtaYGQ+XyyvLWJyl9Dr6O1CXCljMMjgRnNfCkt
	bKg0udg5mBwo0IsZ+jsAQ9jOj2/Vri+flcnQOY25aKFKLsbLfg+LGwdQjFXrhi58
	RYVxUXJS2wzcgFthIB/yEureypDjSxZ3G+v72Jkqa3xWErQCk9cx3FZbYtQjxFpG
	fJ74SrTgTc9fZZ+MrHivGu1y8GlMKsKLojixDU1umz51kcR3OpJ5OaSHg1g==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9csyr6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:07:25 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b456fee3b2so25633a91.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:07:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797458845; x=1798063645; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AtygbpRJymQv83FviAA0Jv01GMXi046gLArfNeZE9/E=;
        b=en9QvC+4mpfZ98lfbWYYYg/Kh0WmYp8s0NJEqz5tizRbyiJq2r/xMv90VaoOEPoxYT
         gOV3ueB3S3rSwvExq8p/B8oGNds/bWbsu2J1TduokLQGvTCtOkGsTTvGK5xUIDVtiiUy
         8h+wcKVJYOXONOdYH4/SFEsG5HB0R8cfn44eSvF5imz4fFd26Eb2UWoLaHnrfphCzSua
         5jJMULluw1a8HP9q90uK0rFY7EEHK04T8lRea83iEPn1AfuFYg/ZZFj2+KK/SWyh+gy8
         b2zjNtMvKoRbTn1WcqxzZPTrAssreknNX/EqSVp6BGfIRgp/sHn5MDFwHJqzzkK3XmFp
         uWVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797458845; x=1798063645;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AtygbpRJymQv83FviAA0Jv01GMXi046gLArfNeZE9/E=;
        b=SVooi0KiovyORjM2G6N/iAnu8JOECC8vLH+PZ3lnodXkPj5d/ItnLWms3mvS2VO9yu
         1CBa5Fe+1AWjicWXiIavWEJLBxURk+ZKxN8l9osQD5nWtl5B5QmU5MTsLFYZ8AAan+pN
         fait2ZmqMck+ptVaou3/G0PJnXrr3Mx5UWxAgQcVNqqTg/KeNzNoRvNjI2oztP8MCy01
         g9chpA+XuWcrd4QL/rsIgNpR8djjei+lFhHbw7x7BLT/VCZaz4BDHoaRwq/T2wteeVYb
         a0wy3Xg0zhb6O/cv8WILOo3Xdm9x8yPIuD/5UaBb48nhJQy2tqZjPWLQTaMswtdbwCLp
         CCZA==
X-Forwarded-Encrypted: i=1; AL+hErFTT/DL1ZFJ4T0JJWkQUGzw9kLTQ3TyxpESK9Rwx/lHb7+VVCOM1e7513k8GdgjTD/hknfahOI3ccAfXBM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPwxVeqAnMfdYPyBKTQ23bERWWtKkWKayNR32zd/WMEfiZPkNd
	ybbo7T0CGYV3L0GroeLCGG3IOIL5QHwOZWsvDvK3q/92pCCQgk/XuFWr3wcfZoNFpp2gTjFCKUN
	g3Gu2dyA1JbTEwAtJf710saBSezQG+u2v9RMzo/rA7fpJHbdctA9MmdwBMaFs7BNWtOc=
X-Gm-Gg: AZFdTZc1pFPUAUlBHh7wkXxIawNAIWsAYtBRgMDKXSrN6zg66PYkjgYJFXtdu6GvD91
	U3Lz/AqyOQJ5bDia3CFBXMYRRhLb16i/WUbKFSUVSf8Mgg/tGpEt3sBe0GB9IW2IgRE2cvWabOi
	rwad9a2d4G5BATTvtvUcRbT6w0wIODoMbsdFQxvGQbvRYwKjIQgD9/HomekIJYMmRIXPxBltlRc
	SHTX3jllIqoNatoWri7VdIwE9yoT3N4cLLzNaZ+VBXDJkYl/mAzhiKM2fSAGTGTuQD5Jk+q7hzo
	YpZoAhzQv60hsvNJ9pw4QS5ExzOOMxE3E7mtH5ZzmGEifDdkaB0GZh5cn+r6vOCNAhdRA+QrlhA
	kQsMZfLRTnfDoTKr4qRoQYlMLicqcYA0nvbSDan9MPzrSwcAn9LcqkXEbr1BmI+FcFcvJv6RHqX
	kyeQczENk2kcUhi5vvmtBL01rkQd/1+KzxTt7/6HkiuW2FS2UFKSVdG/CBc8U02z203+pQ2bI=
X-Received: by 2002:a17:90b:2552:b0:3ac:4e18:238c with SMTP id 98e67ed59e1d1-3b946047394mr3640422a91.49.1797458845111;
        Wed, 16 Dec 2026 14:07:25 -0800 (PST)
X-Received: by 2002:a17:90b:2552:b0:3ac:4e18:238c with SMTP id 98e67ed59e1d1-3b946047394mr3640406a91.49.1797458844569;
        Wed, 16 Dec 2026 14:07:24 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351edd5csm12389234a91.8.2026.12.16.14.07.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:07:23 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Daniel Almeida <daniel.almeida@kernel.org>,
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
Subject: [PATCH v5 6/7] drm/prime: drm_gem_prime_handle_to_dmabuf() cleanup
Date: Wed, 16 Dec 2026 14:06:56 -0800
Message-ID: <20261216220702.836602-7-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216220702.836602-1-robin.clark@oss.qualcomm.com>
References: <20261216220702.836602-1-robin.clark@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b230b9d cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=KbIsStE-7a70ekOKkbMA:9 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4OCBTYWx0ZWRfX6yI+FoR6wCrO
 YAsW0tVhPf8kZ3OTaz3JGVl7AgEfMlgBmjMIMcTzQyrNUE19nVroqFQeN2vYo0cbcfbCkS82WMm
 K/s0wA7Qu3ZmmIjuJJZ0zjfEQI8rulU=
X-Proofpoint-ORIG-GUID: FkNl0fJJFNUiLuCpVeMxxHQI10ujy1rR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4OCBTYWx0ZWRfXyE1u/VgPkJ/j
 bFSoxyLgV6RSMHgYKYdPmkInVBjud5AqZL06PHi6YiiEZ8EZjwFOMC67r7EQuVcYIbhvUa2I8vQ
 yTNP5ft/dUNHebW5m0WZKnF2T6TJ5aPMiBkPpsJN+S9NXusuuGURJlrfNz2HnvH1S+UgyXdGmvA
 g/gHCqTwDnViAS1vvZg6Zvw0Jj+2YuydY3LiU8463lDxSuDU2lcyA2wNG6RuNAANmimDQW4H4c1
 zI/KQGIXNVRgCEtBovSr1oTFTYb++YLYBtAo8YcmLWuX8QnPKcnAAJD0LMDX12jp7jjBoatDyal
 tm0egxkdyJU82+aXYjg6CH+Qxrb9ZiHxHVAuhw7sKeWJ2C2di5LUMffFyAByKNgh1aEoIL3jzXa
 UbCFbd3bt3xp6yTGEP6OpNCGIGoENWJI57xyK7pflbc4J8Vlg9yUX49sQPzxdb4wH8LPOI8Pwx4
 tvwsm7Abyc2RXQSzQdA==
X-Proofpoint-GUID: FkNl0fJJFNUiLuCpVeMxxHQI10ujy1rR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160088

Use cleanup helpers to simplify error paths.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>
---
 drivers/gpu/drm/drm_prime.c | 58 ++++++++++++++-----------------------
 1 file changed, 21 insertions(+), 37 deletions(-)

diff --git a/drivers/gpu/drm/drm_prime.c b/drivers/gpu/drm/drm_prime.c
index c1b7b0621807..260ab3accc54 100644
--- a/drivers/gpu/drm/drm_prime.c
+++ b/drivers/gpu/drm/drm_prime.c
@@ -432,47 +432,37 @@ struct dma_buf *drm_gem_prime_handle_to_dmabuf(struct drm_device *dev,
 			       struct drm_file *file_priv, uint32_t handle,
 			       uint32_t flags)
 {
-	struct drm_gem_object *obj;
-	int ret = 0;
-	struct dma_buf *dmabuf;
+	int ret;
 
-	mutex_lock(&file_priv->prime.lock);
-	obj = drm_gem_object_lookup(file_priv, handle);
-	if (!obj)  {
-		dmabuf = ERR_PTR(-ENOENT);
-		goto out_unlock;
-	}
+	guard(mutex)(&file_priv->prime.lock);
+
+	struct drm_gem_object *obj __free(drm_gem_put) =
+		 drm_gem_object_lookup(file_priv, handle);
+	if (!obj)
+		return ERR_PTR(-ENOENT);
 
-	dmabuf = drm_prime_lookup_buf_by_handle(&file_priv->prime, handle);
+	struct dma_buf *dmabuf __free(dma_buf) =
+		drm_prime_lookup_buf_by_handle(&file_priv->prime, handle);
 	if (dmabuf) {
 		get_dma_buf(dmabuf);
-		goto out;
+		return no_free_ptr(dmabuf);
 	}
 
-	mutex_lock(&dev->object_name_lock);
+	guard(mutex)(&dev->object_name_lock);
+
 	/* re-export the original imported object */
 	if (obj->import_attach) {
 		dmabuf = obj->import_attach->dmabuf;
 		get_dma_buf(dmabuf);
-		goto out_have_obj;
-	}
-
-	if (obj->dma_buf) {
+	} else if (obj->dma_buf) {
 		get_dma_buf(obj->dma_buf);
 		dmabuf = obj->dma_buf;
-		goto out_have_obj;
-	}
-
-	dmabuf = export_and_register_object(dev, obj, flags);
-	if (IS_ERR(dmabuf)) {
-		/* normally the created dma-buf takes ownership of the ref,
-		 * but if that fails then drop the ref
-		 */
-		mutex_unlock(&dev->object_name_lock);
-		goto out;
+	} else {
+		dmabuf = export_and_register_object(dev, obj, flags);
+		if (IS_ERR(dmabuf))
+			return dmabuf;
 	}
 
-out_have_obj:
 	/*
 	 * If we've exported this buffer then cheat and add it to the import list
 	 * so we get the correct handle back. We must do this under the
@@ -481,16 +471,10 @@ struct dma_buf *drm_gem_prime_handle_to_dmabuf(struct drm_device *dev,
 	 */
 	ret = drm_prime_add_buf_handle(&file_priv->prime,
 				       dmabuf, handle);
-	mutex_unlock(&dev->object_name_lock);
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

