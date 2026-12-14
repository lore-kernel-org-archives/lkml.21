Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797279361;
	b=EQfVEUY7jarT7KODddHGnlAm4/Qeb0RTZl5TryB3bGiteifnbwMOumD1l1HclqsOljg8
	 t/u/qG49F9oE7Ibn4sYS568VgErJAg3luq2bfB7URE9oqtx3qPNFgB5CyH2i920oe7240
	 GIJbqKFTH8RLkVG0N8VQ/L0WxckWKIYUUg9zfnrCBGcbBpR90F++zHn6S0iOT3qP0QDjW
	 GTspVGbmMdkC7ijHpY2bDXoLcZMWLcYB8L1ZPJfV6FJA1em9tbgq0AG5EulvCGrW6c5z2
	 HOFa8uY1qb4rtsfzGU/8aUweh4op8nTTDyDUd3bk3lkNq2v4o5bFVgqDzLK5Hci762g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797279361;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ouE33FdKj2dR1KFd9PMkj5Hu6HztXWMTSP8ZSu+XloI=;
	b=mTr11K+qtD48/pKC5RDzKfLB9hq5GKSUviTDXBTjSkO9aMsF372Syixmfs4RmZjJgHoq
	 nv2ucfOjnYR4Ab0qVTC309Q/1kSQBVdzqoZSjhhY9bRuzTJAVgGlvYJ9Csrc5UtwYmpEy
	 Klw1lk7fYK9nZxslBOvFjNyhqwUyhd7coHgzWFMvqHDOKbiMgysmGmDXGERXyHHJKXjhP
	 hblEPPZWyiXfA05VZwOrnW7zTf3Zjh3UeJL+TOusYnhYPz0mG/W7a+tz7SCYVGTKXLDcv
	 zCZZIUg8NDE+i7dyHyz5R47Jvf2TB6WxzxuJNTUpE6Fz2MhA1G7UxTtgW3ZNyehratg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZmyNWuZ3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gwQheL+a;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28FB9606A33C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:16:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28FB9606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZmyNWuZ3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gwQheL+a
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEK9SEw933305
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:16:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=ouE33FdKj2d
	R1KFd9PMkj5Hu6HztXWMTSP8ZSu+XloI=; b=ZmyNWuZ3e9EV6Qvm5j2RSuKV1tg
	6gebGkCvtYjQy5ar+oldrTuuzuzZYLNV7SwYsSYrY0cn3cNs9G9W1lAMqoLIBxBA
	wfQHu6p5ZxW+mAeWP9G32Ol1AKaTH/lTBT+cf5FgQP/kPv0Vb8xjNcmduj9Mh+e7
	Gw5vmX0lo9aYlQQt17Q+CLw4h7gfd+tiEHvuyMPhHHDNDKyUlpN1F3J+0ILkGO1j
	HAWBNt9WEluwrcJXATGjYeemBh5CtO8e/0/Q1EE9IhvnCJHIXOcBt/8aFYys5Rdb
	jx5rvF39hBP5Cvn26mZPHZJHLB5qfoPyzyoDI2LYvfUxvrYHGDHgmCPYChg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegcjcgx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:16:00 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f052777c7cso662365ad.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:16:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797279360; x=1797884160; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ouE33FdKj2dR1KFd9PMkj5Hu6HztXWMTSP8ZSu+XloI=;
        b=gwQheL+amIdUZg7m1igbzSDSNKqxMkj/F+ZC5hDbrekF7y8hRMCi8vFs8LcliZ+OQG
         Nr58NUJd25prbQ4kwHQJ3osFEHzIGsVxZ3E8Q9favdmUzBBlSnl0KplNSfWLBDhuTW+N
         1YdqWoj5MYZLDNQeYcRIAllm8SVViwP0K27T+30AwMiWCLEa0NA2E+6vNLY6ohMUwGxe
         I1EUN/j4EJr5iHswq/YJuojXDBQIw2LH3McrPkSPw1ZrOySEhFkeZeW5Fpsz+JDNXYaY
         pTK+HmX3vsWrPu9Jw8rjNZxnnY3BFW0PS2bGGHMTdEgBcSGDyzrq5+PMd64D7nQKQX5M
         V64g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797279360; x=1797884160;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ouE33FdKj2dR1KFd9PMkj5Hu6HztXWMTSP8ZSu+XloI=;
        b=esvHIVkHw5sS5Gx1pEGaPb+RAQxQntY22MseKyvEc/DKUVaU6SFV2dQtlnpGPsQVwZ
         vzVmVmSgOJ9FlAFyWL4iV81XSxvW4tc1sEsrn9Q1XxZrFrUVLAH2PFjoumVnZ6vU8IV0
         a2ErHyb0ECAbMRt0Wqq3uqMurb8wzQlLG6iEUi9Vr+30ZuirIdDtpx4nHaLEd/SiGF/2
         iNBm7T5I/5DJw4T04GjRfE71GNT4u/g0RuRdtZNjdopOGDoR8RBg+kJqUnofT1rybz7n
         yuIMPjXxZYNSLPpAVc637vpfobcT1dW1/v7WTd65D34zwQVonfna0ywiCWuQtWg3SMmZ
         mKgg==
X-Forwarded-Encrypted: i=1; AL+hErGHra7HyMl84MArUB97AkWkzY6n8a08C1gYE/BnHoQX0he452prQ6c0oCyRioLmzcuehHFJZlzPEhtUd3U=@vger.kernel.org
X-Gm-Message-State: AB4q+uExovPiVf2rYUZ8I2bn+oFVUvETHnvkWP0V29kykGB1FCAkNHLE
	vmhSwp9moR2u+g+PzTacFt/SfAgFCkR3FscUWLIeyNjGElY4aKP9aRgb2lyWENeifcPi+V4Hsuv
	ZIAexkIz+r1oope4sKwz0j8vDkVHBtShX+ueH3Q9RZ+gyFzAVewcOmLu055uOxiQl8Y0k+nbRO9
	8=
X-Gm-Gg: AZFdTZcCuL2VTxlaCr46VDE7jYcBK0pfn6HH0D1mllqtqxuLyVapbAulJxkJHtyXWqV
	x2F7aHV0zhzpqTQF6ZOp3dPbVLwz3Wf0xVBFh3w3oRZoDbG3Axp53+rYuv+tHCcuIhbL8ADccUT
	nhG3RqspnFmgfUFNKXbOfMGvrVG8rhMy5UubiB2aYkXzeub/hxiW4EHLw87HHDy8kjAFNyZM13k
	qV/hc1+IK63P6BR32izQG0FHeo5ukGhvy/pyLgmqI7Id/K/0XQTkTEd5l6o2vOAwhsrjNrZKnyu
	oA1OEuz7T856oNb1ws/L1I50WWhdZdDwVjZKdw8lJdAOfAs0oYzX/cxLAXpkCTlFvP7wYh/59xG
	ujjdy579RcoKaZiB5x3i+pfcxmsvD1v+gUXV9sOpWOZLyc4Cyzx/7JwzSPe2zBXh7L77xNbr2uS
	Gb+DO1IJeXwO3DWnLk+qbvFvP6hoVeyzfJ/w5xwjuJwm6IGq/LhaqqVg0OqizZ
X-Received: by 2002:a17:902:fd8d:b0:2ef:e32d:f476 with SMTP id d9443c01a7336-2f4a93e8da4mr61861495ad.10.1797279359501;
        Mon, 14 Dec 2026 12:15:59 -0800 (PST)
X-Received: by 2002:a17:902:fd8d:b0:2ef:e32d:f476 with SMTP id d9443c01a7336-2f4a93e8da4mr61861225ad.10.1797279358877;
        Mon, 14 Dec 2026 12:15:58 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b9c058sm50876975ad.63.2026.12.14.12.15.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:15:57 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Daniel Almeida <daniel.almeida@kernel.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v4 3/7] drm/gem: Use cleanup helpers
Date: Mon, 14 Dec 2026 12:15:38 -0800
Message-ID: <20261214201546.1569466-4-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214201546.1569466-1-robin.clark@oss.qualcomm.com>
References: <20261214201546.1569466-1-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-GUID: dCQ_4Ty_GXZBQjvKl1O0Q1rjHst836h-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA4MCBTYWx0ZWRfX5y55PoB2xEAt
 KuHS+N9rMX9R8NMMuk6d48C8e4xPctfE9J5scxI6r4AMZzs1yiEstAUnIpOFEnCpeqyrWOsoUCL
 KqmPKG61+RQeqRt9MVTvbYyw5JF1taJhKq3eONNGfhJ3lQkddwiNuw4dmlxbAVK3JIpx1MFOFiI
 +cbYLYvQ/ItkylCjGfPeIBY9CZsD3C96DB0kzmDVUwn3PNkHN2rZlj2VDpQ+IlYhYBu3xQgMgg9
 qf/YdX4ENndc+LaEydksWiuTsPbYkOD1wlFE5T0ck3KnFrJsJVXzmGnEMgz+sxm7Oq818vsEanp
 tWaWGZsoNT4X3d3sREs6aDlTQKpmqmvUurN92bIhkA5crLANJ5MIsze+hnvBZZ5V9N7M0HS4IyC
 CRTRxXDP55heCmBzoBeHT15wO5x96zBYmTcn0Fhv+1Rw/QUip44Qv8lpxRT4uBkXDj2EiObYfUF
 QoWu6j2Bc0tF69PQXPg==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b204e80 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=qxi4uacqZDPDcFH9ni8A:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: dCQ_4Ty_GXZBQjvKl1O0Q1rjHst836h-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA4MCBTYWx0ZWRfX97AW71noGclI
 ufK6q157Gc1weXptWUGagH/e1iNKkwdBVtAo+m9PtruwSDj9xOJMuXJrYYd1cS+HQSkrLWp9sqn
 koIw75nGB+XCWfvNUk6CT7uFeI4Zwlo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140080

Use gem and other existing cleanup helpers to simplify the core
gem code.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>
---
 drivers/gpu/drm/drm_gem.c | 122 +++++++++++++-------------------------
 1 file changed, 40 insertions(+), 82 deletions(-)

diff --git a/drivers/gpu/drm/drm_gem.c b/drivers/gpu/drm/drm_gem.c
index 3ce38df7b8b8..67037143b4be 100644
--- a/drivers/gpu/drm/drm_gem.c
+++ b/drivers/gpu/drm/drm_gem.c
@@ -376,11 +376,8 @@ drm_gem_object_release_handle(int id, void *ptr, void *data)
 	if (obj->funcs->close)
 		obj->funcs->close(obj, file_priv);
 
-	mutex_lock(&file_priv->prime.lock);
-
-	drm_prime_remove_buf_handle(&file_priv->prime, id);
-
-	mutex_unlock(&file_priv->prime.lock);
+	scoped_guard(mutex, &file_priv->prime.lock)
+		drm_prime_remove_buf_handle(&file_priv->prime, id);
 
 	drm_vma_node_revoke(&obj->vma_node, file_priv);
 
@@ -403,11 +400,9 @@ drm_gem_handle_delete(struct drm_file *filp, u32 handle)
 {
 	struct drm_gem_object *obj;
 
-	spin_lock(&filp->table_lock);
-
 	/* Check if we currently have a reference on the object */
-	obj = idr_replace(&filp->object_idr, NULL, handle);
-	spin_unlock(&filp->table_lock);
+	scoped_guard(spinlock, &filp->table_lock)
+		obj = idr_replace(&filp->object_idr, NULL, handle);
 	if (IS_ERR_OR_NULL(obj))
 		return -EINVAL;
 
@@ -415,9 +410,8 @@ drm_gem_handle_delete(struct drm_file *filp, u32 handle)
 	drm_gem_object_release_handle(handle, obj, filp);
 
 	/* And finally make the handle available for future allocations. */
-	spin_lock(&filp->table_lock);
-	idr_remove(&filp->object_idr, handle);
-	spin_unlock(&filp->table_lock);
+	scoped_guard(spinlock, &filp->table_lock)
+		idr_remove(&filp->object_idr, handle);
 
 	return 0;
 }
@@ -439,26 +433,22 @@ EXPORT_SYMBOL(drm_gem_handle_delete);
 int drm_gem_dumb_map_offset(struct drm_file *file, struct drm_device *dev,
 			    u32 handle, u64 *offset)
 {
-	struct drm_gem_object *obj;
 	int ret;
 
-	obj = drm_gem_object_lookup(file, handle);
+	struct drm_gem_object *obj __free(drm_gem_put) =
+		drm_gem_object_lookup(file, handle);
 	if (!obj)
 		return -ENOENT;
 
 	/* Don't allow imported objects to be mapped */
-	if (drm_gem_is_imported(obj)) {
-		ret = -EINVAL;
-		goto out;
-	}
+	if (drm_gem_is_imported(obj))
+		return -EINVAL;
 
 	ret = drm_gem_create_mmap_offset(obj);
 	if (ret)
-		goto out;
+		return ret;
 
 	*offset = drm_vma_node_offset_addr(&obj->vma_node);
-out:
-	drm_gem_object_put(obj);
 
 	return ret;
 }
@@ -835,8 +825,6 @@ static int objects_lookup(struct drm_file *filp, u32 *handle, int count,
 int drm_gem_objects_lookup(struct drm_file *filp, void __user *bo_handles,
 			   int count, struct drm_gem_object ***objs_out)
 {
-	struct drm_gem_object **objs;
-	u32 *handles;
 	int ret;
 
 	*objs_out = NULL;
@@ -844,29 +832,20 @@ int drm_gem_objects_lookup(struct drm_file *filp, void __user *bo_handles,
 	if (!count)
 		return 0;
 
-	objs = kvmalloc_objs(*objs, count);
+	struct drm_gem_object **objs __free(kvfree) = kvmalloc_objs(*objs, count);
 	if (!objs)
 		return -ENOMEM;
 
-	handles = vmemdup_array_user(bo_handles, count, sizeof(u32));
-	if (IS_ERR(handles)) {
-		ret = PTR_ERR(handles);
-		goto err_free_objs;
-	}
+	u32 *handles __free(kvfree) = vmemdup_array_user(bo_handles, count, sizeof(u32));
+	if (IS_ERR(handles))
+		return PTR_ERR(handles);
 
 	ret = objects_lookup(filp, handles, count, objs);
 	if (ret)
-		goto err_free_handles;
+		return ret;
 
-	kvfree(handles);
-	*objs_out = objs;
+	*objs_out = no_free_ptr(objs);
 	return 0;
-
-err_free_handles:
-	kvfree(handles);
-err_free_objs:
-	kvfree(objs);
-	return ret;
 }
 EXPORT_SYMBOL(drm_gem_objects_lookup);
 
@@ -907,10 +886,10 @@ long drm_gem_dma_resv_wait(struct drm_file *filep, u32 handle,
 				    bool wait_all, unsigned long timeout)
 {
 	struct drm_device *dev = filep->minor->dev;
-	struct drm_gem_object *obj;
 	long ret;
 
-	obj = drm_gem_object_lookup(filep, handle);
+	struct drm_gem_object *obj __free(drm_gem_put) =
+		drm_gem_object_lookup(filep, handle);
 	if (!obj) {
 		drm_dbg_core(dev, "Failed to look up GEM BO %d\n", handle);
 		return -EINVAL;
@@ -923,8 +902,6 @@ long drm_gem_dma_resv_wait(struct drm_file *filep, u32 handle,
 	else if (ret > 0)
 		ret = 0;
 
-	drm_gem_object_put(obj);
-
 	return ret;
 }
 EXPORT_SYMBOL(drm_gem_dma_resv_wait);
@@ -949,38 +926,32 @@ drm_gem_flink_ioctl(struct drm_device *dev, void *data,
 		    struct drm_file *file_priv)
 {
 	struct drm_gem_flink *args = data;
-	struct drm_gem_object *obj;
 	int ret;
 
 	if (!drm_core_check_feature(dev, DRIVER_GEM))
 		return -EOPNOTSUPP;
 
-	obj = drm_gem_object_lookup(file_priv, args->handle);
+	struct drm_gem_object *obj __free(drm_gem_put) =
+		drm_gem_object_lookup(file_priv, args->handle);
 	if (obj == NULL)
 		return -ENOENT;
 
-	mutex_lock(&dev->object_name_lock);
+	guard(mutex)(&dev->object_name_lock);
 	/* prevent races with concurrent gem_close. */
-	if (obj->handle_count == 0) {
-		ret = -ENOENT;
-		goto err;
-	}
+	if (obj->handle_count == 0)
+		return -ENOENT;
 
 	if (!obj->name) {
 		ret = idr_alloc(&dev->object_name_idr, obj, 1, 0, GFP_KERNEL);
 		if (ret < 0)
-			goto err;
+			return ret;
 
 		obj->name = ret;
 	}
 
 	args->name = (uint64_t) obj->name;
-	ret = 0;
 
-err:
-	mutex_unlock(&dev->object_name_lock);
-	drm_gem_object_put(obj);
-	return ret;
+	return 0;
 }
 
 int
@@ -988,7 +959,6 @@ drm_gem_open_ioctl(struct drm_device *dev, void *data,
 		   struct drm_file *file_priv)
 {
 	struct drm_gem_open *args = data;
-	struct drm_gem_object *obj;
 	int ret;
 	u32 handle;
 
@@ -996,7 +966,8 @@ drm_gem_open_ioctl(struct drm_device *dev, void *data,
 		return -EOPNOTSUPP;
 
 	mutex_lock(&dev->object_name_lock);
-	obj = idr_find(&dev->object_name_idr, (int) args->name);
+	struct drm_gem_object *obj __free(drm_gem_put) =
+		idr_find(&dev->object_name_idr, (int) args->name);
 	if (obj) {
 		drm_gem_object_get(obj);
 	} else {
@@ -1007,14 +978,12 @@ drm_gem_open_ioctl(struct drm_device *dev, void *data,
 	/* drm_gem_handle_create_tail unlocks dev->object_name_lock. */
 	ret = drm_gem_handle_create_tail(file_priv, obj, &handle);
 	if (ret)
-		goto err;
+		return ret;
 
 	args->handle = handle;
 	args->size = obj->size;
 
-err:
-	drm_gem_object_put(obj);
-	return ret;
+	return 0;
 }
 
 /*
@@ -1278,7 +1247,7 @@ drm_gem_object_lookup_at_offset(struct file *filp, unsigned long start,
 {
 	struct drm_file *priv = filp->private_data;
 	struct drm_device *dev = priv->minor->dev;
-	struct drm_gem_object *obj = NULL;
+	struct drm_gem_object *obj __free(drm_gem_put) = NULL;
 	struct drm_vma_offset_node *node;
 
 	if (drm_dev_is_unplugged(dev))
@@ -1307,12 +1276,10 @@ drm_gem_object_lookup_at_offset(struct file *filp, unsigned long start,
 	if (!obj)
 		return ERR_PTR(-EINVAL);
 
-	if (!drm_vma_node_is_allowed(node, priv)) {
-		drm_gem_object_put(obj);
+	if (!drm_vma_node_is_allowed(node, priv))
 		return ERR_PTR(-EACCES);
-	}
 
-	return obj;
+	return no_free_ptr(obj);
 }
 
 #ifdef CONFIG_MMU
@@ -1342,10 +1309,10 @@ unsigned long drm_gem_get_unmapped_area(struct file *filp, unsigned long uaddr,
 					unsigned long len, unsigned long pgoff,
 					unsigned long flags)
 {
-	struct drm_gem_object *obj;
 	unsigned long ret;
 
-	obj = drm_gem_object_lookup_at_offset(filp, pgoff, len >> PAGE_SHIFT);
+	struct drm_gem_object *obj __free(drm_gem_put) =
+		drm_gem_object_lookup_at_offset(filp, pgoff, len >> PAGE_SHIFT);
 	if (IS_ERR(obj))
 		obj = NULL;
 
@@ -1354,8 +1321,6 @@ unsigned long drm_gem_get_unmapped_area(struct file *filp, unsigned long uaddr,
 	else
 		ret = obj->filp->f_op->get_unmapped_area(obj->filp, uaddr, len, 0, flags);
 
-	drm_gem_object_put(obj);
-
 	return ret;
 }
 EXPORT_SYMBOL_GPL(drm_gem_get_unmapped_area);
@@ -1378,21 +1343,14 @@ EXPORT_SYMBOL_GPL(drm_gem_get_unmapped_area);
  */
 int drm_gem_mmap(struct file *filp, struct vm_area_struct *vma)
 {
-	struct drm_gem_object *obj;
-	int ret;
-
-	obj = drm_gem_object_lookup_at_offset(filp, vma->vm_pgoff,
-					      vma_pages(vma));
+	struct drm_gem_object *obj __free(drm_gem_put) =
+		drm_gem_object_lookup_at_offset(filp, vma->vm_pgoff, vma_pages(vma));
 	if (IS_ERR(obj))
 		return PTR_ERR(obj);
 
-	ret = drm_gem_mmap_obj(obj,
-			       drm_vma_node_size(&obj->vma_node) << PAGE_SHIFT,
-			       vma);
-
-	drm_gem_object_put(obj);
-
-	return ret;
+	return drm_gem_mmap_obj(obj,
+				drm_vma_node_size(&obj->vma_node) << PAGE_SHIFT,
+				vma);
 }
 EXPORT_SYMBOL(drm_gem_mmap);
 
-- 
2.56.1

