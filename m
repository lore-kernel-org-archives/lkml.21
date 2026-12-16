Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458842;
	b=Nda0nUnnKnlydI1gzIWc/rzag7SkZUx918kn+SbD9nP5U9rncFR1dDT/mlHvVhUKhLzu
	 3RuqJZCIg9Tz1seOr8aYMa8fiuzJ5WnNwKYCT8gPwwq4DTvewViTM9nDOqWs+sNRB78kP
	 4HuAiL/vpjLqV7QPMZ4ICYeSLvWk8jOO4NmIJwNuZQiA5/s7Bt+CUosclE8KR8KqYNlZW
	 E1W6jTrtJ9ObPSyAof8wTbWZdYOCIuh27vbkghRD8c5ptzfMLJCjJzCvLw3NnPFIxiv4J
	 QfSTlzYlfsUwfYMbhioTaP732Moo3vyW1YfnXl4udWhpcF9+vDHvvclxql3EV3W1/bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458842;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ouE33FdKj2dR1KFd9PMkj5Hu6HztXWMTSP8ZSu+XloI=;
	b=euCeJmxkRcLoGGtEplAoMYJO901dEZukrHLJf9KGCKSDEXJJPoqIJJ3bj2MnPKCRKsFd
	 si/6lr6v9n6R8zHSE3B2S46Tc3RhtGBQ3OJ+CJ61anZdb9v8Ec4MNsnL9Tpral0UgnhaZ
	 iMSovDyVcOdhy2wtGqtVlyd2Uvbwk22MlUrrnN4JBNMTEvH3NMwYEgidpw3RF9Vyf5q+J
	 jiDaDXDtd3yftxVJVPQrzT8XJJUOf0lEGfn4rtZHfhixIU33APbSMxmUwH6uoy5C5i/h4
	 I55NtjHenZiE7TdKeYnoT/K5m/uq2U6CV79zr40mbXlBnCt7jVvidjia5reii6DNhSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TfzqwSm5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Q9WZU/W9";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B27B60A261E
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:07:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B27B60A261E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TfzqwSm5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q9WZU/W9
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6n6s325334
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:07:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=ouE33FdKj2d
	R1KFd9PMkj5Hu6HztXWMTSP8ZSu+XloI=; b=TfzqwSm5uX6i1usJ5Pg7mUxmkB5
	sjR7rPcpeMRvLkcl35/xM4HIabPR1+ynmjI63XF6bjHd2PJr6EVuVvaB2Pld0Dgi
	XNa/H4TlptibxtdK8fRnV5m3gggNsTblbVKYm+nyexCQngJDLfQURXAgWtQnuzSl
	nLB0JDeSqKG7IuM2xpFKDkjq7uEGCniUO2TDum/L9j2D29O/Spc3qhoXlAw8/iwU
	a65VTWH//BC7KQJYrJG5xGuatFmpCSaQQtMDxORSVRfGwOIX1GqnfKhEwpH12c4C
	psHmp/sEnq7oD/rN8LtIt8jC1Mv8ktoI4WMKOqtTwux50/arB1ZnnhqkmMQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9abesh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:07:20 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f022026e60so1043585ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:07:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797458840; x=1798063640; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ouE33FdKj2dR1KFd9PMkj5Hu6HztXWMTSP8ZSu+XloI=;
        b=Q9WZU/W9CsL45plhFK872IJwXXzM7midEcUQ8vyxZoSnn+jWdzOP0Y2rOh5epMTT8d
         j4EvZyWNbJNrswyQe+iCmZn0rC0uTqC46WJ3VhtMT4sIDcTbtk41wyVL2oAm5Dk68EoI
         pUgk3GVEqN4Ytfh/0c+/bKVMzzVh466JCaCb1yFJgJewiywLOcpE8jZADFH7oHNqZFOO
         88sFqqYqAW8gldD4YoNNTgDK/P1MprOylZJxoJ9ESywij3PnU4MjXo96oN1/ok2j4W4P
         j6Fb1vGYOVccuWj2oeNyOt6rpzYhxZ6Pv4Fu6Dp6Y9X3Si3SijmeAgnhtPIRMT+YW5mo
         10dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797458840; x=1798063640;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ouE33FdKj2dR1KFd9PMkj5Hu6HztXWMTSP8ZSu+XloI=;
        b=arZCTx82FBYaAVxSmrVpIQBrmAUkQvMo3vgV76wCnp5TWVXcW2Ywe9gRlZEEEPs1Dq
         5WAHLj5c0ncgDUKAI6loPaNIpJZiUWCYQv+kPgeX2G6IDce323v/16r0NE0uEBtm/Xc3
         N5wNEdJdcDX9nZNT5BNZNaTlSoZ68DsA6EHLq6g95NAylOZf09Y9RHKQ5o52o5bgEeHN
         btSzppwH2GH4GUZ/jCrUTTnHtcsvmwTxQtDvjwyw52vwGprjC1ZYTXr7m9lDCSEncwbH
         Qmz4u6JYIEIh3zFIzwx0X6xSH1tju+tckHPrBdeWOc8SKunyLyd/YvZPNnsrh6dQds+J
         vvEQ==
X-Forwarded-Encrypted: i=1; AL+hErFfauhsepd5Bu7zCdUKgnNAJmZOwXPO7iKYTbst1RO9Ce7TkC5mPXLL72JRG2ORcK8OCf84x9qCIsotNvM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjhvRgI24etK3LeDJYXoZ/f/YyYLHNpydf5sRTkl58Y3ujTH+P
	0VqEpNZ706nDKuXEPkYvarokKj4z6I7//c2Nd9oPqbY0VWU3ZwUVVodFigbOIogh7bSrI3XufCq
	9fWmnK08dYJtfViMXal2VUVKRA57Zkc8D5VNO/r5wHQfvtZNcfW/pcSngAPl9r/PbBqE=
X-Gm-Gg: AZFdTZfcwhvrljcDkRXjxX/Ihxnc1oxPe5O72fGN6jGfYce6H9+lVTBpAFvfKuPW8hi
	hyxqF3+/ZrpMONzEO9iAksYhs3hi5OAUmYGkmy39j39fsFrHkQhmHlL9vfSl+QvP6RWdEBr+DRH
	m+gH+eAFF82wE2EcnJkUy82zQg8EsCPrkixPb864SxclJbneEnKbMJpPBL1WTuwACorZrCQs8oB
	02Yl6Y+2oNnGzswFvJRAydlqRKf1JwQldLothelJVyiCBbRCKxCFxNFLd4l8u5THgy1N8Cv4/sv
	AaafmdG81oMttWO80+2mAb8pkIIdnzkRdJPEuWKWDsXq59YlGxPNH7rALKift++Oy6z2kC2IxYS
	h8m+2/xWcKmbHKcjW61nXutKrPcWsjASrejg83eLnEhF+MABh7H/Dcqe/D/4o17rLy5TkgWjQDB
	qyUYXfYlOEruKVsq9lb4C4BnQFiRdrIO7piUhcyOVRo2hvl8PEk4YjDzcGJSqy9txYgl3oEDki
X-Received: by 2002:a17:902:c941:b0:2f1:3c0f:bafc with SMTP id d9443c01a7336-2f53b455437mr10472865ad.18.1797458840022;
        Wed, 16 Dec 2026 14:07:20 -0800 (PST)
X-Received: by 2002:a17:902:c941:b0:2f1:3c0f:bafc with SMTP id d9443c01a7336-2f53b455437mr10472575ad.18.1797458839510;
        Wed, 16 Dec 2026 14:07:19 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f52901d8b6sm26305175ad.22.2026.12.16.14.07.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:07:19 -0800 (PST)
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
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v5 3/7] drm/gem: Use cleanup helpers
Date: Wed, 16 Dec 2026 14:06:53 -0800
Message-ID: <20261216220702.836602-4-robin.clark@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b230b98 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=qxi4uacqZDPDcFH9ni8A:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: Mq1x7XDkdn3zsEp6ceoEkUhE_ADBetWR
X-Proofpoint-GUID: Mq1x7XDkdn3zsEp6ceoEkUhE_ADBetWR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4OCBTYWx0ZWRfX5Xf4vy6HnAXc
 qNhJQbbaHVou6nRNTQXkW/kVRMRIXyEd+zWDXLuYBfSAVWLits4P5sVgn4R5Jw01HJUzcAOTQJ+
 7FLhduWRzdoIx9rJq0nuK24OTleQ8AM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4OCBTYWx0ZWRfX6nfCWpKmCfDQ
 g+dr6pc2vQk8rsU6hCJenW6ZlDdukfJkw7ALg9OSnPDkk/KIB2MMTF/cCKSpUCwgKA/3LCXe1h4
 LTh/SoVletaru/P6SR82mwSFLv/RoZg47H+osQDlpiJLbjd9D/xtmJhXzdbpMdVvjj6pYQZmUXp
 dDVQjhBVa/PzsDisfFj6+/SfVfdaR2oLDFF4cFVbthLPgl67m0BNBAQLZ+hr0zBSP2JkuOp2R3q
 QOcJqbyNI42ynJRRUqATvKmUQOde5cOVDW1yFjdQaI6DQOIEf1Zrq3Z/wCmSKm9PDxTl+N/hgws
 b9LzjF/jKjx6dFMwpBgEvmZNCguUceGG8dpMnxC74ltOyP3RxmZVHod5Md3uDn1TIJn1Sap+mtj
 wqlYrEcKJiuEZQIhHRRoZb1if86d134fo8fX6bw35pKPWME2f5FA5EplikJUcpMdWkOTL2ZLhhY
 E3aWavDDq/KCKsOvBpQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160088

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

