Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530411;
	b=YnHfxPqghAD8CiSrS1+eyZWpUVXCV95U2eG+JTwodGOa8/gJo6ddyfpPuI78G24sNwqp
	 zSYeEnl/gH06l/BwY6l/i+k6ckaUDfUPe+AYfkSjUQhmAUHkH94iKU+SYjjyPfoY3Rdug
	 xHbrSLMXDeT81VuJivV747VcGIaXIojBB4Jvh1mYjGN4UZQx8u+pf4dtapIn6wVbbKh7P
	 HbG1EQfSod3hHvz4I0MOKEa7c8ogmbF7Y1iXkbi6ad4B0bzWLGijuUROR5syNn/Rj11G1
	 Ano/b07SH1gL8QDYLt/gp4uNlonv0qKz0BvXlSmXbDPMSSrrLB+icOfffZZyyyashgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530411;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4k9Pp+AVf8aNPNHcDqAWysA7QV6becgFNZQRl1+NGhc=;
	b=LPLlIGn7p+ceHPMA6Qs25cQlrVcoQgASJIRUX9Z6LZkp55sKmKCdsANdXcZTxlFDVz+5
	 vgLqau/XWlnhB04yw+viHFoZLXFE3+IqtFUvP292Hxe6FpRDh5gK3GvlTBYnx6blrc9Kn
	 eHA5WeXaDRT37swL7i4HTNIiRJSK3ZJIX11vqCyU+Y9eO1fcm/229lVtpkVWJ+dEq9F8d
	 fkjEvpoMV66j7SW0d5jf/+Dtn5EBWyP43awhzjh2HxMJVwGsxyemuPmJWE97Cude//JGl
	 p1dsEl6L7oiLBPnHaN+GTuRhKjMi3IfN7JhOjqSdSOg/+/ZTs5ntcpQPsE4odf5zT6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="n/drUADK";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Acgsl3ir;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 106D3606A69A
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:00:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 106D3606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n/drUADK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Acgsl3ir
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHHMFAi1264293
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:00:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=4k9Pp+AVf8a
	NPNHcDqAWysA7QV6becgFNZQRl1+NGhc=; b=n/drUADKWWv3CRNNohUSmUMT6dg
	xB3DucggDfEqIA5XDJzbkd//6WBAv3oXraT4lGgHXqMVvpcdjsz3C8SF8onZq1/S
	ZLxAnFmGnwLWfSI3Kw1z+DpW96PgWlh/7MXUHsGRP8cg59n9R2sUR03x35AI+Bil
	MTj84ueeZ61MSbN19KQEZMiQN5u4i3h2/Jn2x8lCD95GjpbWYZZIEwrSd+uX/k8I
	etbVwDcE5iuZwJGp0qSpJEP0gMVL8X5IAdZVSMxQTKitPDyQ5kOwbDyHZnGZvrLX
	GPpOCox48tz3zGkmcK+4cvuWR4dixDCC8r9jbulWePNEyw/tRUEDTTlXAgw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm3104py-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:00:09 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b626b43b1dso1056495a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:00:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797530409; x=1798135209; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4k9Pp+AVf8aNPNHcDqAWysA7QV6becgFNZQRl1+NGhc=;
        b=Acgsl3iry5YtWqw/MUAzRCLoyGls964TBACZRyliiz+/IexRwPV/2zE0H9oFXUsoT/
         LVpADc9jyf876XjX5XSTMJvd4ch6EzsVaCanGuzaGRruM6uyOy0JeuyD239CV4p5Ep9M
         B2LJ7IjpnhuTB1MLViV4EaMvRkqSK3nT9zrk2vP/FCM0Jw80GhgYgUKfchmCJMq7DcYF
         WnVnjDq+S7gVCZkbcWnFkZKFnp3t4qJh11T8lmXXyhMgS0I5K3uOC6VGac4NtzxpUXWe
         hnAsAQ8Hs/CtzJNqW+itpAaVcRNVqStRDe+OtFA3AtJ/cL0vQnS5LoJpwYHKKxhBjgWc
         N0tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530409; x=1798135209;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4k9Pp+AVf8aNPNHcDqAWysA7QV6becgFNZQRl1+NGhc=;
        b=o9Hafc7O6w//XARnLvF1FJDyhlWDPb11YZ7Y31rmtC0siCGsYAtNfdfPn+UPlltqxn
         nHRSbiNw6B9ukxMwLUaX/lCnc7RpBEdSybKDaT2FuQjHbV2Yj35u9GSLyoPLlIK054hI
         f4sZ1Cfv2BgaQtpxxzXpbja+InVanSvxAfC9Ph0d+DFBNj82kz0MlqOIk073FMSGQLpF
         CMPR2uUg0KUTEnwE9WutpREPtgOWFN9kYimzbOjn821+ddXK9bnBZuIeOFF1EO1Q6zi4
         2pbrMfARaIy9PK+o2lljfn1jzBv0/BzBE12D+adCuEIHlQAGp1PxWzaowm/WEjtlEBRV
         zunQ==
X-Forwarded-Encrypted: i=1; AL+hErFV6uiwaB0KFktE6vtjVIs2dBBgWfkpAvk27qa9xaCZhevAeSG8Yc+c6HPQYLAQFvLHffFd4f3Jr5ChXDE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFoLX5YgSp1qP58SZxWKTYh4MzXg+TWK3HYpJjRaee3ixLiz5Lk
	0sxYZmOf9YxOufKcZBpJrl0WdsaNF6V3H77ScHXggk756C14SaIZb0RmLeGAf5IR8hKzWwRA56T
	r31PfumzLfhe1knbg1iEdlLVjeClvDxytBbqo3xFyziZs2G6bGN5hEehOK/ub81vxdr4=
X-Gm-Gg: AZFdTZdn++y2SmNpZYimG3KuqUMehrXgKyvXO/Uw8UXMI62GrLIF1TlohxwA5YgCdWl
	kvVnJ4F2PB/o66YBOlAzx8W2kKRdizcY0jOwwBlN+GrvwhkRMftQKcImNJ/zjt/HCrMadZgF8O+
	Gw6+TAl+8Cxj8CiiOgspcXMdku799ytvC5UDLLP5//6LsJAF0fJW8woTNlCrJ6ej1NEz1nwrLBh
	iQxRztRFLYE3ihdXSMMAA1dBsIXn3g1y9uaTW/1PGk/JiNlW6hd+gbuzXCy1+i/KlO7/ealZ79/
	VWvTLKoHIAgklylo9ArDDAlmCCQ7pshUhkvOftZlaYxYqcc4vh0Nv7KeYfrN4XmoHzmNaAWM1Sr
	QST93ZgWqvd85qe5FMBUxw0Yz3cXvn9Ekz5rf2kuWSy5MiK0mFOQ//o3JCeCEZXKEUWBZG6zfK1
	SQiXYBpe7GJGAuhTctc3/vCT4puNRmIkSedg+uk7uzDVCvMg6Ep4WJEDuLzEf5gCR3XVinHuIk
X-Received: by 2002:a17:90b:4a87:b0:3b9:5105:634c with SMTP id 98e67ed59e1d1-3b970179edbmr1422283a91.28.1797530408586;
        Thu, 17 Dec 2026 10:00:08 -0800 (PST)
X-Received: by 2002:a17:90b:4a87:b0:3b9:5105:634c with SMTP id 98e67ed59e1d1-3b970179edbmr1422244a91.28.1797530407861;
        Thu, 17 Dec 2026 10:00:07 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96ac2119fsm6026431a91.7.2026.12.17.10.00.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:00:07 -0800 (PST)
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
Subject: [PATCH v6 5/7] drm/prime: drm_gem_prime_mmap() cleanup
Date: Thu, 17 Dec 2026 09:59:51 -0800
Message-ID: <20261217175957.31567-6-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfX3yuWHCKhrvES
 olTBq1EWosEsX9mtTQJ668ylg33Yh9Wy8T9CFiJ2eryIsPgRyVWeAhr1hFrHI4U3SogUwDbTbIa
 rpBeEfxzcyLTm1fHEH5b4IJLjj0v7bc=
X-Proofpoint-GUID: yXJRXe8jWQuMgeqxY8AEZyaGgFUVa1ln
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b242329 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=KZq0gC5dHK7hmnFIGKQA:9 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfX/heNANEcB7+c
 x9H8U7Zqh0VpZ6Vwnz2SqdJRQpzUq8yUdkSzX5cMN1eujM1mKVyA9oQOZV7jJRPKl/ELEq0tvgd
 VWhh7IwrVcet6zn5gvxhS0Mj6inpSj+aMkc6A9BGdv7X3/noIvoAuJOnVtcu+M/UY0bkUL3OCHu
 GTIRVSbbiCq3W+KN8MivHuBQzyfItwfpBZd/4FpKnGvsclRF7kVWSBVXEFf0uqRuyS8sIPopA/I
 by0PIFBvU3bvxlapWR54rXoLzhD5q3UnVCbhsoePkuGFhu2LVEJvspUuCg67PxEEtXNasaVQ3Ov
 wddd6y8vdw7jKgS05uj+iSLgTlrGoYRIce5bHeUidwOh3wg42lVi8Tp160F74i3i6gE/yUX/Bc/
 zaWHZF0cjm8EZXdeLxKZhqlC6bRjzkrqmH9GcaF5M3oxwx+hv1yG+GKQnlPFx7exGNUskMMoMmO
 b4qriXN63B4N+h19itw==
X-Proofpoint-ORIG-GUID: yXJRXe8jWQuMgeqxY8AEZyaGgFUVa1ln
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170071

Use __free(kfree) to simplify error paths.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>
---
 drivers/gpu/drm/drm_prime.c | 17 +++++------------
 1 file changed, 5 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/drm_prime.c b/drivers/gpu/drm/drm_prime.c
index fe3436d1235d..c1b7b0621807 100644
--- a/drivers/gpu/drm/drm_prime.c
+++ b/drivers/gpu/drm/drm_prime.c
@@ -760,8 +760,6 @@ EXPORT_SYMBOL(drm_gem_dmabuf_vunmap);
  */
 int drm_gem_prime_mmap(struct drm_gem_object *obj, struct vm_area_struct *vma)
 {
-	struct drm_file *priv;
-	struct file *fil;
 	int ret;
 
 	/* Add the fake offset */
@@ -780,12 +778,10 @@ int drm_gem_prime_mmap(struct drm_gem_object *obj, struct vm_area_struct *vma)
 		return 0;
 	}
 
-	priv = kzalloc_obj(*priv);
-	fil = kzalloc_obj(*fil);
-	if (!priv || !fil) {
-		ret = -ENOMEM;
-		goto out;
-	}
+	struct drm_file *priv __free(kfree) = kzalloc_obj(*priv);
+	struct file *fil __free(kfree) = kzalloc_obj(*fil);
+	if (!priv || !fil)
+		return -ENOMEM;
 
 	/* Used by drm_gem_mmap() to lookup the GEM object */
 	priv->minor = obj->dev->primary;
@@ -793,14 +789,11 @@ int drm_gem_prime_mmap(struct drm_gem_object *obj, struct vm_area_struct *vma)
 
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

