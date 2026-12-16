Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458845;
	b=D7JcBKcP01CHw/e2r0zwNUsv9YH5pZVelX4l6DcoU1ifMFiOq0qqIVF2bD9vcoH+U7Tn
	 TJ/6mqaW5jAonBi9HVE42g6MwJ/juRczdGqWT3UVMSA5ZRhx7NUMIDTPe4wUKuGKikM0B
	 49yKH4AQHxPN06NwdjPbnBDfuxiLJRtYVLjfuFSs+h9BKBYpSMfeyfdmhi1+aACw8Dhsk
	 BH+Sy8ElUrdp819r0Nz2y/rXvfZBzLU4ckUkjuN3BxQ1Lt39i45l5AkVW4hFQ2eEOFee1
	 OXsaPTc8a7doWUw2ZKhjtJyoY+EohlTCf2Bs4kDBdOEkp9wvlot89/v/NobwoivqjGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458845;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4k9Pp+AVf8aNPNHcDqAWysA7QV6becgFNZQRl1+NGhc=;
	b=oSWW4QMy79wIlzjo5fHViOKQcJobEIARoqoKv/sUm8CRKhKZwgsEHaXgS9dkSpqV+rbW
	 Ls4VprVjJjCHrBRVaVHszrJLTgQnzulJZuDHXpEl5apn+uOpJea9Z4fl/b1qQ5N1Ldsz8
	 GGW1RrQM9MYDu5lLvmIJ1NmO9QPdyf3SR+7FnIBQ1BlPWx0Dt58KqjAbdq9jKzD/zK/Zz
	 l2X+No268Q87VfcuJG+txTd13t+ae7voZDNDcSIGyqSBNx2QA+giikSI1j9OywE3TlCD+
	 Z94wHV7oP117YmFx7Z8GpkKntxKKkVeZo7okCvItTAJ/Ek2+GZ36VwB7Y1Uq6OS887w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b+dnGKP8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C2Y8f6+5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3CEC60A3810
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:07:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3CEC60A3810
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b+dnGKP8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C2Y8f6+5
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6jgi3166641
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:07:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=4k9Pp+AVf8a
	NPNHcDqAWysA7QV6becgFNZQRl1+NGhc=; b=b+dnGKP8/x9m6EBvghFpPj5oP+z
	Wo9bD0pRRm4+/bq2oHHwy+1emBpzZbFpDOSJ0ZqaTJJLtb0ggKWYlADfHfoeAkGh
	qaVnBlPdPSTD54ikiQXEy7UrIVScsMH4YNk68sY6EYXDCiliZGrFCDRF5W1bJJ6z
	s4COrisOiJFQR8oeXSunF8G5PQwybJrzjTFGU1g/HyCd8MGM9rn8N2p2rl+SSjg/
	2QAo4J73UxShh59z4eL72bfbRzViYTtflUHxir2fJ3DPSlQzcttBy3UDdlnwMvLD
	NgdOp/8qmGAS0ABJq4e6/EJ9Hg2RcCflQsYVs8WNogqKlymF1222vwpLlTg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn0kvd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:07:24 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f540ba08b3so670905ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:07:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797458843; x=1798063643; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4k9Pp+AVf8aNPNHcDqAWysA7QV6becgFNZQRl1+NGhc=;
        b=C2Y8f6+5dpCI/Ys2vta3Em+Zp+EEZp754HeRtspwUtjB2za3eq5qVqCxImrmyCC0R2
         rou0UQbhs7TLw7Kru65STo0/KTw8P+TlhmSALygeRguY2o8zCBt00ELxNQWLyreJ07iu
         a3Qd4Dt1nWH/67SzGgCHDcEpGqY2NsYTIATx5am1GRWxZNAkpJ0mduWShZXrLwVjHlkm
         gkS8VXrei4lSLAb7ZqiuWwC3JH2R4HKK6U1kwJ8XPKHBEkFoByPLBZXT34+Oqni3YrSi
         7dlzRqpkxqDPIgJeOFNKbrwa8p3LaeO2DM3LtNtoJQ/XOAhI4JoQPUb2lls31VXUABNM
         m1Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797458843; x=1798063643;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4k9Pp+AVf8aNPNHcDqAWysA7QV6becgFNZQRl1+NGhc=;
        b=X0W1zEaUCG847rK+VZeyFGuop0KW0rdo1zqyjItY3g20p/Y+w+VbqD+OiYh33ibahG
         NgQZAFZ9K9YOi0TAtkbylyETp9qMQJ/zLdYWwg5pECaz8Yt1wh6822+5gWPgDghQlhZ0
         /eFZNU6+Z/EcE3R8m6P+KIXGwQ0u9J667+WL32HagSHC5yRCTVWzGHENk72ERhqEZcxS
         nFKmoDLjHDrLy7y9DW2zLm8huyoFI/YkeJYAbl+HBxHrv0nGjQEm1PEm8T+eUH87BT5G
         InAPIlfh8OI3haz5p2fDU1a/7z0jto7nKKg6rqH9b9exO+/TdLMRU+qD7OlZ0cDBo47Y
         ou4Q==
X-Forwarded-Encrypted: i=1; AL+hErFWuegmWVUipG5bpIjZLZYRsjHoKZVSDjLs8Ttg+wYmrZ3H9+FZ+8GrvxxmsJMIFUrvolcS8FkfMbRQE9Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHd9zhQ1LfA85rNeWpCShFEEblMf68GNiwC8+hclIAAC+mK2CKO
	Y9lK/6RRqXg+rVJ/7Ygl+DyKeHtTnk7mt1QVYG3pLMQG+Y7gBR9lN+mwIoJ+4wUz7POLfxRtR5E
	C3SIGPg84atY+JddfkQ86MKXEjMvzSj6Ms20lU/X/nWbMNIslvTz05QwTlmPi6WXq+tQ=
X-Gm-Gg: AZFdTZdhHivPXUtgRbY34zSPnS0R7lLF5zR+ARckRiRgfGKiTmCE/iMPPm+j08QiU4d
	hHbGjPiv3hqAvZZRdLRwdLcx6047DAp4gpB4gIWCXrNwOHNr4a1oOOEq1pHFBykJ3Aj12W2zdZC
	Z1RFjmFKLdml6YwVJQkswA3BfrkrdK5/Swi+Lp4QzazQl98P8Q1StFdc3hHE9rHKfswEAm94rwc
	XBJxpiyZCwu7on1acyaa2rIaSfT9E+REn4o5Gmbt8jnBS3ZS49nZ2b8ZxtgncRrJINqx+s0Yw89
	+SbqR5WdzQhgL9GRszBB5UgyHKl6ilH62rbOIGMNSc0tRvtZD6NaZB+0NpcAi+dNPIPma5q4rTr
	jo0ikshTNoizeVp/z21r3IZRAl/iEl/aQbHAsO5gUOeOryNPspkDk2gVK7d9C63JHLczLcn9JoQ
	XfifU1Ouq1Z1OuMp418WCxkPLUlIb7K2RNQDKx2AkClmSb9e6yzwXh8m7Ik8z8LCMrQp3Ks6M=
X-Received: by 2002:a17:902:e951:b0:2ef:f392:38b7 with SMTP id d9443c01a7336-2f5212ed4b0mr37192785ad.24.1797458843368;
        Wed, 16 Dec 2026 14:07:23 -0800 (PST)
X-Received: by 2002:a17:902:e951:b0:2ef:f392:38b7 with SMTP id d9443c01a7336-2f5212ed4b0mr37192605ad.24.1797458842873;
        Wed, 16 Dec 2026 14:07:22 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f52901d8b6sm26305755ad.22.2026.12.16.14.07.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:07:21 -0800 (PST)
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
Subject: [PATCH v5 5/7] drm/prime: drm_gem_prime_mmap() cleanup
Date: Wed, 16 Dec 2026 14:06:55 -0800
Message-ID: <20261216220702.836602-6-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: PLIvtqaVNO1IYyc6eOusoyDWj2GnsEb9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4OCBTYWx0ZWRfX/MvXHn/Quarb
 2ta4Z34J1pmgnum/MhcIQgMzdK6Ee2aL4d6br93uQbpQK3R739OEjImTXDVbu+1/ORAkAioER5F
 9x8YRm2KfEXjiJslTZhlcM5h4PZptqcdWPVan24Lmtg6RQ1UgvhlH4ACFHyuojok/IvFoaZ5W/f
 iyLg3jl1iPIbZ3CMsk7MRHZ8QBYYFxRLu1dNJ1Idt5PIshMIqoXAZC5SyZNIca9f5wNWwQdx4Kf
 tNRyHMCgc7xf09g8oTpdQ+qrVM1JuBVfpthtl5/S2Xrg4cKA/fdJPSUIXKd8OUuGBpMyVtEodck
 2fJ0MTLTzMGEuGIAFNpw48kfARJdGjr9fYfcQ4LrfEMeLV2sENHEbnkI1l9bhTNMP+CBjJsJerU
 XlWyQs/YxTb3XJyeDjzyDkrXUO40VVJcUTxu9bE94Nc1f0GJkno6UTOJR0AuCQcPv0nzZyrZRRP
 Nivt9YPaZt2HISlYjRg==
X-Proofpoint-GUID: PLIvtqaVNO1IYyc6eOusoyDWj2GnsEb9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4OCBTYWx0ZWRfXzKztvHt4XDKj
 0D7HQbApCc3z5K4Pb+vEKDGXgrx/pknl/ivJYU0+j3MvL7ICn3u+ZNDrZePxkwmWMjLpeSLEztT
 MPN/4m642SsZ6GB5eAsEn/KgycoLDLg=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b230b9c cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=KZq0gC5dHK7hmnFIGKQA:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160088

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

