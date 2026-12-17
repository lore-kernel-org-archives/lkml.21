Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530408;
	b=vDauLV7OKQb6VM+PVmI+NYZs++zGVGEgobfWFZUdI4fqtU+uiAZIhM3IFvOcHW3yuv1M
	 sSZLh5TxlfLSAK68SYxEy+rUQRmdRTfGJjIEInBxoArZxXfYWKdSDfAnDqJEXLm9OJ9mE
	 Acho0S6pqvH+GH2oN12ej2IBgwcx9bDhCtUlJNi18THbkpMqxdjA91LkF/KKLKDjS1o/q
	 zUoMf4y554n6/tsD8xfw8Q2za7+9j41f6fMqgCZvv8RNvpUCS7ULUvd+NNzgZU7Mdodvc
	 LOIiPtHSqNYFBygCzcffTDc6MHvnjOEuN+vxFRH84K66wFaRpDb8qN3GqOeps8Iqfcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530408;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ouE33FdKj2dR1KFd9PMkj5Hu6HztXWMTSP8ZSu+XloI=;
	b=r2J9iGiJjzbxTOZbsnrd9oS5OWckD3rlUIpgmb2c3oAciWXrJFr+5I/SSWW2PLB3cMzc
	 cmMJ+roEPOsX6Du9xtgAoYOUtXWNr1jsjEVrYJ6b4xhqCMpbwrii7DtY3FkfbjxI8o8OB
	 ZtKGthy4KOKDMBBq7BOxBslX1OjQKGnAG3tQz8byi3ELKEWz8iXUW70YoaLc05ZdIeQkR
	 NsFwdSTa7gMW1DPrq/QqQwkQreTWOjofVqMslWgMrbGmWnhzg5wIIEPFtm6Ekpg9FSA4G
	 7Eot/Bb7k8veiOEMNOZ4Q9TUQO+ZJt3K6TafdhWqmHA1YnPPLc4MJWufktR3Hs/cSxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CLO4JB8F;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FC4rk9Jf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E97C606A69B
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:00:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E97C606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CLO4JB8F;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FC4rk9Jf
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8Uq02713763
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:00:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=ouE33FdKj2d
	R1KFd9PMkj5Hu6HztXWMTSP8ZSu+XloI=; b=CLO4JB8F0jHc0+zCOv5Ej04RopH
	YudrN6xD3u1wsuSvW/748coHOeWFbuSr5GMyit65I7tC2xD4D2kDW2Yhqwd2zT69
	f2wfaK3yz7PZyAeyTsyxSsiYxb/TXgfj79KV/S8ZA0VXOCeQ2SYkpJGgx8IPJwK5
	0QA18SiTDa9xFlGD/3pYDrV63H3FkcpzcVJKX8yPSWszC2htEMSvz6sGsL77/SmK
	ApNhpMOG9ghHQVrEer+K9tgPLw7JVzEjkQSoal8zOhFkPuwiL0QTF13Y8SCGa5OB
	elCokIuLIEgRk99uEHeoxUoaMwMiK6SK5EAilNuh93yWSg/QyJXWSINF0+g==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm9nxtxxp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:00:06 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e410e4b8adso772116b3a.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:00:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797530405; x=1798135205; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ouE33FdKj2dR1KFd9PMkj5Hu6HztXWMTSP8ZSu+XloI=;
        b=FC4rk9JfMSIJ2uN1vAJ3gDTagmumLvKDtsZHtfyS6S7hWNQdwzV74YKHufHr5hJS83
         /1ni8R8MwSxfJYOzPipE7VMGmD4+xgjyeXjaJvm1kK8rF/mIw3fMUgCRc06ifKWvIadE
         8RHi/hgupdHZTPk94p43xOdmC+sCaVCHVJ3lC1AVY+xN3ZRG6AC7D6QufBLSF4Mp/7DP
         2p3gjiedWHrDqXFfgpC97/bctjoXEr6tdQY9ymx7/SzhMrPYWfWtJklQ1WvSyqRMmrJC
         KIk7dUMNBBfxMPuVY3pOWCuBSQu7N12qC1YfeL0hqD+u/a/McxrXznCOoyTbHT/KjYC3
         ZM0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530405; x=1798135205;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ouE33FdKj2dR1KFd9PMkj5Hu6HztXWMTSP8ZSu+XloI=;
        b=yIWedyj/L5MUdAoFiJbTD4oGxGTB6+zPub7O1tL4hcY4jWPOnjbtOPY/IrGHY7eyGR
         gYMZCf3O0fDH8lPOSFgK4lyo+4epV4D7r2hn6pqe4SXZyISCE+SEauaa2NbtiE2nxTKp
         4CYvCULaUstSuQDunC/z/5e4uZECZ6NeNfTF7sckmPJ7EGTqLmD/CeBJAkt9E0j2uXlR
         jHc+d+TEqyNmyq0PSpgKjgCqXFhNGGGEUNk/9e4vjLGeOVrnsFrZLMrvqPY4jnRnhVVE
         wMmQsvxMjLW7dC5RT0RWZ0hQYrM4NaHWXVaysMoJQFStWQIy3+PnjN/Y5P+hu9ADkHo2
         6/eQ==
X-Forwarded-Encrypted: i=1; AL+hErEVnylEY6Cncrfp21gu0nG7Jj+QouGFd774MD3hwtb7bx6ngyMWFayxSAPsroM96X8HjOS6FSD1JdkkDVU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKto/eLh4wz6+gSSkoU3uCHiWJUjTnVO/qrSBpCbtY/Wu4HAbe
	2uegNB4I3yAHb3mGzuLXUCVeHBZrFp6T8gDcbPD4FPkxsVWjUkCmAicRQ+p9b21Y7m5+058iZlM
	RYtte+P9PJdUg08DGtoj/U7To57Mg0D5DPCcdygGuwcHfxOIXKrmray2ACek61hP5B40=
X-Gm-Gg: AZFdTZcawXr1KQopZ/+ntWfkapNOFPQ6wBqPZa2YZpOrhQ3D2gfU9LaYGaAKNXR+dJS
	PUtA3aCivjFyAm+44nf3IVJ3pdIz3X2OT/37q3IaqidxnxY85R5xchkNVx9CRm8Y4RnmPcvBM2a
	bLx/8CokhQMxNGzLOMdNbf5CtghhITDKNKRmoeuh1DbyC2dCc5Ju75iCe6zq8FtizEI5xnVfHrs
	bIoSHrGzzJgIQ6FPr5uMnXvTN9BsNZcQvPyQLyUCT+m+cl1RY+L865gwqceHM2Mf6I12myn5vXp
	kABlQSfuSd2soiYg2ItKZ0vPNYffx/tJXKcKKPkKE7MfZXeCGNumzs5ZebY2JXi+CJMizopYYHy
	J7eRVggazHbPKxubivynoMj4uWt0yz6YlH5At25naAjoZfJbePmUMAErnlRbflohpDvgzQvJnjk
	0SKLhukovx9AYsKdLziICifBhs3yOkbphp/YPhV8La+0crT1qWnuAcuQ0h4EaMrWrOGolqEiGt
X-Received: by 2002:a17:90b:4a47:b0:3b9:58e1:d521 with SMTP id 98e67ed59e1d1-3b9701712ccmr2172026a91.32.1797530405315;
        Thu, 17 Dec 2026 10:00:05 -0800 (PST)
X-Received: by 2002:a17:90b:4a47:b0:3b9:58e1:d521 with SMTP id 98e67ed59e1d1-3b9701712ccmr2171993a91.32.1797530404763;
        Thu, 17 Dec 2026 10:00:04 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9352ef9b5sm18259760a91.11.2026.12.17.10.00.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:00:04 -0800 (PST)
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
Subject: [PATCH v6 3/7] drm/gem: Use cleanup helpers
Date: Thu, 17 Dec 2026 09:59:49 -0800
Message-ID: <20261217175957.31567-4-robin.clark@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=fO2sTpae c=1 sm=1 tr=0 ts=6b242326 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=qxi4uacqZDPDcFH9ni8A:9 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-ORIG-GUID: AsfRAhE_IgtbTXWkgpJst18QbdeCpQ-F
X-Proofpoint-GUID: AsfRAhE_IgtbTXWkgpJst18QbdeCpQ-F
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfX+j9lMphVt888
 xbUlrEKHOykhU9yec9U1OTAt0tyS7ixvAGSilP22xOt/Yfo3/SaUkYd8PvDtK21Gw7v7O+O3xom
 r7dq2uPVwLzO95mWclPoYhfElE6ktMtOXZpsjGYRUg93WCrXfyPFKqLln9z5ASqtiXm1kS1y1q+
 YuNkn7zopY25Jc2jJyfFZ0W3PMwQBiV/0UOtj5SN1pEUK2sdo+IbErzH/bP1F/BIKBcuwM5QB+i
 /43z0Akv23BgqgqE5ZNhuSYFWhZQCGjW6//5mCFdS9WUpcj2y9/R5YJtfqjWQsvIohNhuAG0B9S
 THsyXlygJxfZ+hD9EXBxXQqrgEWp75RSeomZRQOW/Mp2In4KMdkjFiLgltv8cxQo1EEv+WJpw+C
 s25wcAALSh7v2ycxT0lqKSfTIr1u8VDgBDnZv1lq2UO2pBloH5UmAgdyTs3TXpb5oHWAf3SIdXj
 NtehulEraHZrVuv8WJA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfX5uRweTk13lSP
 CU0rHa6jCJr03uBsWgtJq7ND6fjF2j/DS64rmuh/wW2UFy+ScA2ZTdx+NUsOqWJ7xEU0aN6KECT
 UNP1ip4NBXSrqWd/FQd4iJRfwyHGaIk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170071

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

