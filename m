Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946160;
	b=Y1q9e24zwIU2ITECsrAzlCnAR1OOKC0GZnwnDQFAij/1vfvRQdjIsn4aqM9GB8Z7/5my
	 84ZOHS8CQIAHsF5nyByv+9LZ7c0JDrI1cvWHHd6ItVgsJ08F2u5yBYXKA2fscTdJ1YlzJ
	 5CEIQI4sm+L/rCL5SWB3j0S6vxKDSxjVNuo2DhvULIpJ0WbaoBPA5DBOQIT+tcmROYz5G
	 qtbOT5iefLR7hNJ3cpq2g1zy3drvmmjCUwc2pxrfbzb5lZkSytgX6os4rKMIozDiZ3//v
	 0DFGWwa8RshwNanb/TS4xu4lv6ERQebBZal3INi63zCTilXThWHhfxsaroLTpkgEZ7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946160;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=U2csJc+Me8vDoPb1DA4PDAnMihgVImw4Fm3REwbCw0c=;
	b=a7FXNt1lbo6hu2FRwmVeNbM7cKHKKy/00xZN7eSM3hcJCnktB2UebNnS/BMKEeCErY6N
	 HhyoFxQGn2yZkwiC8suKBVYyk0Oopx9TCxIw3REHTAKbh/xFUClTz+3Ot5p3y7IiqyNoy
	 S/pOjW80GI05JUuGBjEHX030tYGtBkS2zaXu+ffPTUTFTNKxCcJZ439nfkosFQWn4J5BS
	 chaBI/hKiZYEKGVsqoOgkmkPv9+jQuJCe4g2QAnd1kYAlfxF3oCRCXVV7gM/sIcngVjN4
	 fcDS2ThBq/NBIqNv8uK6Lm513Z+VnaOOLe5+IsyUqDDL3Lu1HL3zcbLm+H1mQiSs+YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K1MJbic5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Hrl2/BUZ";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75930606A331
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:42:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75930606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K1MJbic5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hrl2/BUZ
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAM27kZ2667645
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:42:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=U2csJc+Me8v
	DoPb1DA4PDAnMihgVImw4Fm3REwbCw0c=; b=K1MJbic5J/zguSzHv3cI9+nJ/C4
	NTNw7bL8zzZKmLBJf3XN1Y6F8V/38hOKq7rNx32/mEsPVxTDfqLfcdywfo/bE+aN
	H4hwE7eSWIp5ZwGAoATgBCDRcQe41WMSKW8B7jrLdLb4yNifSjRcsb4GAZeVIfcu
	rPlrxfxIeEk7ljmaUAn+B1JeYmpfFa7K33H8ZLKdANFBoc+JsTA0CBcuOh8vxNzb
	gwuq//HAj/bO8m6VyVeeM/cSetDqgtVbWTQEKEfP9q0+O3+w1VgalhL3k1y3OenZ
	IlOVgWyHUGeN875OfxadqMN02yJM093eeuda50bqCk2479vabMkkfJkkQwA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jft7s3gn7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:42:38 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3aed37745bcso26584a91.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:42:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796946158; x=1797550958; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U2csJc+Me8vDoPb1DA4PDAnMihgVImw4Fm3REwbCw0c=;
        b=Hrl2/BUZELK1SxJCcf1GCXcRkZLgdcl3hOV6BsiEM7iey88lyoZMejuVEKZfogMEhA
         u9bH5NvqH+4yB3o0DL0EiBZGqrycFzKkrFYlSBpH0tXvAdI8+sg0WD66WZ9FkCKbzvbB
         LJJ6aOWsQOcvsXSGkcNkHLb5ytvqw68x9dIBSerubd08isyMzE4JUerIe960IQAAZ5uH
         52WLkosJadURkYm2mzOD5wWaVKW1UcFuSGYy4hYyzGNDLuHFzRyKo84F4p8ktf9NYHxh
         K5yK+Paly5OuO5N4IYi63oD5efJjeEsWq97ywjRQXH+MFjMh2wOIug1/R5X2W4nc2D/Z
         5Xnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946158; x=1797550958;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=U2csJc+Me8vDoPb1DA4PDAnMihgVImw4Fm3REwbCw0c=;
        b=zayH1XWjlSiriusKqhPtlT0QUucM+m+zxv/7cNyRc6wC0pdIiv4y2WK2wobZ10tIcC
         +SMrvOZdyHXsmZtOPRVxjKTZa2ZKhuAiZOuBWvliDd3NCx3nyx7WgT8oqcZrVPZp7ffG
         0yQ0WABjxCSs/dX87cObmZkxQ+H8muf2lMScv5iNFicGx7YjpVz6+3tkkXfC3/xjgDmb
         zLH8oX1WRxumg8Js89gB1jDqjTgvMt6wLyJaumPL4QJFmsbtG6nVkPByQwCjtUeqTiR9
         U97/jXvrmrCGIO7afnfuC5Z9QyHwu2ahG3VVyi0QXV1AYVhVzerkjs/oXb6uaP0PnKJ2
         9vpQ==
X-Forwarded-Encrypted: i=1; AL+hErFb9H3OnGQAjSVOURbSFaTk81QXmHm4S72nQqRT1sjp3dX2kt277pbAxEUTDHxVPTsj/y6HrnRxVzwVnsc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGO4g/XipxHaEQxN3OyDILrUz96Q2SOxJXWRjn31RBTFELN7ZYy
	vduFO8TXYp9ihMETwabLlcWFglAc+yuEfsRav3WMvgLS6cxoWz8FT/x2VmecjrzRlbwGBtNow1p
	M5ZLEr59Zczp8EyFxa2E34w7HftGUTVbLrNp/7HZpCVCWW/tPVPbJWVkrnQleos3nezQ=
X-Gm-Gg: AZFdTZc/yyDT/gOEIkH6YOyB4S7nIlPEtuuLXQeLc+EZTjQsgM0GguhVNfYfO/yLH+4
	Kyh+WQypCxbCZ4Uu/BB4kBir5txAP4GM/X9BjPommaLMVousg+Qe7Tofi/U3u0D0P5kRBW8twWQ
	Jp7H8ruUTi3hhcTib+vkTARRjZsy05CXRn8VWEYLExJAWYmWB9ZwzsP4UuE8bRIwA/6wtjICuJr
	HjN+rQWxErfDp/zsClZCgauDHuwWX3mq1NwGTAOWOuflvVERBqxeo2uCg7l1uDV9q0znBSp1JDz
	bxYBmOM4tYAjvHx7xmAz/7ctuEsJM+9J90P8yfxyf/uvGmqwTBPUDdUO3rMQj1o51CMblRpvekw
	rvbxNUKp6WvLiVzOhps9DYpLN4xrSOIvMuS1qnawzpg03WhHXqWMuUKSW+6VCi6Vc8mlxUJ80yp
	et7VJMwE0QKTGT6SuyQG8ID5kkD2eyfH5LCWFm6iATgyBZv76lKjOYTl4TfCpc
X-Received: by 2002:a17:90a:ec8d:b0:3a0:e568:ed63 with SMTP id 98e67ed59e1d1-3b8be92e6b5mr162804a91.8.1796946157880;
        Thu, 10 Dec 2026 15:42:37 -0800 (PST)
X-Received: by 2002:a17:90a:ec8d:b0:3a0:e568:ed63 with SMTP id 98e67ed59e1d1-3b8be92e6b5mr162795a91.8.1796946157451;
        Thu, 10 Dec 2026 15:42:37 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf002b59sm255319a91.4.2026.12.10.15.42.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:42:36 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v3 5/7] drm/prime: drm_gem_prime_mmap() cleanup
Date: Thu, 10 Dec 2026 15:42:12 -0800
Message-ID: <20261210234218.19900-6-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA5NCBTYWx0ZWRfX8KqfEw37Luon
 yugAGxcDJOko9nFfAHKkHCf8fFH2qEXlTs20M1uZpDzLCBQUDsY/0K3rsU7ph7Bk4GknH1zYbha
 NRef4OzXcliaMUQGXp0n3W++2El7OMQviHgYMDKgKH2V/o4LzD8UmiwzGOMNFeaWgY0puWxzK+m
 xl00jL0JGXz+UYro5NItsJcvxiEnMuSkGMvbjil5W3ECyHD4XhrXWSRvV/h/AKrEUmjRA/GoHhR
 DkvzBsJzP0q5XjL+1NQdWVlOLpV/eW8+aTU3+bUFnHZUdTQM3+Up2UDupn8c6AQFSj5rGF3hz/c
 EpLO6CL1s0isfb6PembAkFBooiURcrcLd9MFsOK6uNBWsbuWGsj9u+Rt2ldupC5NsEbQG5KGgCj
 yMy6n2rt7xvieX/3ep+2VBbcaIlrhcZsY2eFoma0w3lasaICxtAjjZbVOBe+EhaBGVUys7QbUiR
 3SGLoiTE+iyFGsGckGg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA5NCBTYWx0ZWRfX7Qi1YoJtTa4x
 Ys4oLlHA39ZOJbYqOgaOCTLe3i/2aVCJ3JCSvAEG/Nt8xVOshI/KcROInYSFSPs7ruWwFTjI7rM
 zDrjeHjH7IPBSIhZU3mzNtPmmpT8Cek=
X-Proofpoint-ORIG-GUID: 18WqYFSKxUxd8qrsoiHEZ3vBDl-B6ib_
X-Authority-Analysis: v=2.4 cv=FuaQbGrq c=1 sm=1 tr=0 ts=6b1b38ee cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=S922ePblsMLlYkmjfDUA:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: 18WqYFSKxUxd8qrsoiHEZ3vBDl-B6ib_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100094

Use __free(kfree) to simplify error paths.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
---
 drivers/gpu/drm/drm_prime.c | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/drm_prime.c b/drivers/gpu/drm/drm_prime.c
index fe3436d1235d..63bd62be3fa1 100644
--- a/drivers/gpu/drm/drm_prime.c
+++ b/drivers/gpu/drm/drm_prime.c
@@ -760,8 +760,8 @@ EXPORT_SYMBOL(drm_gem_dmabuf_vunmap);
  */
 int drm_gem_prime_mmap(struct drm_gem_object *obj, struct vm_area_struct *vma)
 {
-	struct drm_file *priv;
-	struct file *fil;
+	struct drm_file *priv __free(kfree) = NULL;
+	struct file *fil __free(kfree) = NULL;
 	int ret;
 
 	/* Add the fake offset */
@@ -782,10 +782,8 @@ int drm_gem_prime_mmap(struct drm_gem_object *obj, struct vm_area_struct *vma)
 
 	priv = kzalloc_obj(*priv);
 	fil = kzalloc_obj(*fil);
-	if (!priv || !fil) {
-		ret = -ENOMEM;
-		goto out;
-	}
+	if (!priv || !fil)
+		return -ENOMEM;
 
 	/* Used by drm_gem_mmap() to lookup the GEM object */
 	priv->minor = obj->dev->primary;
@@ -793,14 +791,11 @@ int drm_gem_prime_mmap(struct drm_gem_object *obj, struct vm_area_struct *vma)
 
 	ret = drm_vma_node_allow(&obj->vma_node, priv);
 	if (ret)
-		goto out;
+		return ret;
 
 	ret = obj->dev->driver->fops->mmap(fil, vma);
 
 	drm_vma_node_revoke(&obj->vma_node, priv);
-out:
-	kfree(priv);
-	kfree(fil);
 
 	return ret;
 }
-- 
2.56.1

