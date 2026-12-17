Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530412;
	b=xRxUFP0Adg82//2pNYO0jhRopwn+re4FgXPHnmeCcA4rUiHF/hh80kUV+GV/TckugsrI
	 AknzsunxE5I4lbdz0eHgcyqL1azN3L7l6CZJoUXsKz67X0h5IJj2Vxbp8Y/uI9989Vxtu
	 ozKFmsvovrmVEnNdFcs7jDXz3quCVKroU0f/4wcYaZGdssW9SzkVcFbT7TrPD/Jqw0qZs
	 dLQ6b23sSuSysmIZ9/QByGNv7LJJogfT4aWeXtUgzcXv3396QIXr+wQ11fIgtHqqKLHdH
	 MyKR6OJT4qlbUw4YrokjQJcNNdyRSxAIrsJ2nveh9jZEAd4OjrJdpt7CmyoCvlPcNFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530412;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AtygbpRJymQv83FviAA0Jv01GMXi046gLArfNeZE9/E=;
	b=CXI6BhlM0p3NIcf9prTwwV+jqecirqmBFJrNoQx5r/Y6/0jF/8TsBDCsl7NJEga0iRnv
	 KY9FuSh/q/oQrs5FZx7cBFIy2jxcxn8PH+bxPLPhoKTU1U0tbvgEpcSHGvBOBvCoUdWk3
	 57B50Sc0hYi5jBcFZtYv45m6aIl3OjUBxgb9f6uz1THjSitUs2wlpRgqLk5t0ztaFqTIT
	 ARD+Y1CC7zwy1zyysBRqa+8my7g/YznfZz5pKNURNzD6rsv0yuMTLsH+Af5e4+gV5HRTf
	 RjQVbBW9UPV6BRhdd1FJMafDCR0lAcqhbwxawy+wRDft3FMbXBZewU87KWk6ER/Ol3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="MrAfN/IP";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Atao33c+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99BE5606A69F
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99BE5606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MrAfN/IP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Atao33c+
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8RF53696494
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:00:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=AtygbpRJymQ
	v83FviAA0Jv01GMXi046gLArfNeZE9/E=; b=MrAfN/IPlD2wabFC4ina4GCEQwX
	1TlHIwzwYmMHoGzil/Yi4St443B5Wu3/9R7yQ9Pw7nJwg5s+uHj0zn0lmAflCPpf
	xDjtWS3yB28wCjWA9S5d0FmWY7auhjaO/1p9aBFpOk7mUEfeTBXjjWhZuS74NTq3
	HcDiNl1rvOEyRQQ64csiEL/O9ZcmZcAY7Bhqq0Zb6JdfroENmvbKtqKGtKpT9a/S
	WiQ4iraDekr0+NGgAYfjXkEOOjVq+jJYyE0E63fqjBcDED3/yvLx4ZVzzuSBQIKK
	ulqreh5hC4cT06tidzu3S5MNfeWB9YuiEW/fI+mt4dG1GtfFL9i7ZTylKOw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmhjwrx0q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:00:10 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f1e7e3d078so9359185ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:00:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797530410; x=1798135210; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AtygbpRJymQv83FviAA0Jv01GMXi046gLArfNeZE9/E=;
        b=Atao33c+Stwxx4OhxjU1O9phYhnOn9mG4R0XzjMvJeX9olUloH2BDnjJev7H5Bbd8e
         Om5ua44Yt4/FI8v0OHoxpD4lYkJ3VFKYb3uw8Y73GQvNX+Y4PxVZk42M7IAJOobNdAwY
         tSlgHQPSiC463glOCvl6aMUSxczRAJ4XUVntVmrZKetu/obFRirzjc1RHRMGcRxjIcUb
         pI/K3iOEw0ZVimiq6BVlIUc6hufpaAcvAnhBHG7KFRgNtPVvQWJNcg5suqju4d4ytyTl
         Q8IDj6FVNkmB4SUuEWGv6WoIejkI9iACFtuPRQE/l/ZoOX5jggPZ8m46sQibGdMxcA+e
         i6mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530410; x=1798135210;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AtygbpRJymQv83FviAA0Jv01GMXi046gLArfNeZE9/E=;
        b=YysX6PVxnNK6HzXvlqpoK710MDPn6xf44smZWCWAF5B9YtPBFc3dG5R/uYL2m3uUca
         mQNWIgnccGTgQAShpHNwGScubazkNTClFHMr2ZEuCAzL27dtXePm54H1n6g04Q6ZD/E2
         mV2crZ/FMfXb/2MlpwSx7StENEZN70ma7HKuFtoTYncp7Kw4tOBOFPCdzcqQyhu9QI29
         PnDLiDm/azwPq7wi7IYpDejTtFO3CVNjdFSaPNjcQq9z564JyFk+G7keLmKEMg4dZbs5
         KRlGRRq5o5SuKxMj/vsAdGpzYBvWxjdQat01eNZZOVeZLwSbQkz/gazCkThp/8E/g3Yf
         FGbg==
X-Forwarded-Encrypted: i=1; AL+hErHd5H/kya2tYD+t8LtiicLlqYY2jCsmLPzuJSkAMV/UbRnWdukc9lWuI7IF0HZuVXqXGafB24AzCmahIts=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/FAM/7LFqQtLhOBNRvD8q2sU54YRyt6KHHJbT3BeKDxnwwwYK
	QDeSy1eSE+aDsKrbp/QvICVhNj+HYWpxos8rVSwpe4EEdviWPbWbiSi+q8bn3cUMDu804+0CyaE
	S4Qn7qkScKQQLVd0q+i5POLHFXNoVMzC8UeHmXytSZBPZxqsWcJTBBjT0VWbcE0bQ5OU=
X-Gm-Gg: AZFdTZcaj38AqPZr/pEtyvJyyNvMpetpLlbvN1AabB2oBV6WQaafLaRBWN0uspDQvOw
	hnM0/F0LWlbhcgWRQQOJvHr5RnBxFdrFq2qdU7PC33wGCZYTexIeM8chhOEm77fJhBD4tyQiGws
	yhp1KQs0oVZq7iL/nUtsb3Wa5hq73ZgXbxG+eDqRPm5rOgVFZtb0xSdgWXqyNgwDt0Ok4YLkjBU
	4QvMFM1ML0okBZZZQ+TVR3fCkERgKV8bOUL0qPGvmhR1lLU/wDienEh0MRFYvHSZO225jynHq5d
	UVYMl8tzGlNOWZqE0NDELKkuEZtUHtVnK14h8I6BdzAXC4fh1lSiNOQHtZXQvhncK+pqA4AJ5lW
	zUOdbVZ33BlAAt1S/m6Ce3xjiy7GxKrKd5eGYtHnNjmOemwzYiCtPRrSgnjjFGpHR9bNiwPTP+N
	csZ77gAdYiURecCidejvV7EKtTIDhH2OfJHfQUXZKLxJb5aeE44QMfii4c9ZOlhYER6tT/9BE=
X-Received: by 2002:a17:903:240d:b0:2e5:4604:c375 with SMTP id d9443c01a7336-2f54927123cmr23359125ad.48.1797530410065;
        Thu, 17 Dec 2026 10:00:10 -0800 (PST)
X-Received: by 2002:a17:903:240d:b0:2e5:4604:c375 with SMTP id d9443c01a7336-2f54927123cmr23358745ad.48.1797530409544;
        Thu, 17 Dec 2026 10:00:09 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f511ee0c82sm76823125ad.45.2026.12.17.10.00.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:00:09 -0800 (PST)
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
Subject: [PATCH v6 6/7] drm/prime: drm_gem_prime_handle_to_dmabuf() cleanup
Date: Thu, 17 Dec 2026 09:59:52 -0800
Message-ID: <20261217175957.31567-7-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217175957.31567-1-robin.clark@oss.qualcomm.com>
References: <20261217175957.31567-1-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfX6RcRPqcThetC
 yfEkI8//bXxEwyThcmkGdlKpd2rSiivqmkm7cBcK5FU8P0/zp5VsHxk9YjifEKUQsfdSgjSLTAf
 l+k5NWZ6ZIdihCS/YloDyPRBLwhY6xE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfX2hQjk0XxmDZQ
 APS6Pyy8+jt+WD3sZVo5ufwUsn7fGayjFnj/cwat926Fw+tM6R+0pMGZQmc4lFsRuCjnmme1ti2
 hHiznGVSd4q0J6O6vv/DTbQAqThnEDHRgmm9AA7rO+Q01SV2moEdMEb6Xj9+kKpv8vY9Cb+35g1
 2bLHAPelwwuWQ8JU7+zQINpTT7n7g8N3yhRDkwq+4oPah1WQq/55q7wejJFdJp3nJiD4mgnwLJm
 Ncg1kdnYfavnuSYOHTgQKs08vga5bb71bQ1cwBKghhz/LXe1asPT4BGv6AQvKnNrcl4S/ikApIT
 UqscYze6H1aRmARL4uQjply6ioECs+ZG5IwklBaLrDh6cvDj4x4c/b2Oz/PQ1wNyfmSq031aL9D
 MqSWrOBixIqq2kcD2kGOIcu0S1Qf/O0Aj7hUR49RKEycnS8850+nyQd4jopWeJbeeaLc1zfsVVD
 xAjCWEn9tuTneyISTnA==
X-Authority-Analysis: v=2.4 cv=JeQpPkKV c=1 sm=1 tr=0 ts=6b24232a cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=KbIsStE-7a70ekOKkbMA:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: jpChrptVWCIdj1_6heDXsf9AvPbD_1S4
X-Proofpoint-ORIG-GUID: jpChrptVWCIdj1_6heDXsf9AvPbD_1S4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 clxscore=1015 spamscore=0 phishscore=0 malwarescore=0 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170071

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

