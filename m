Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463160;
	b=RY7bxlunz0BjCRUHwONGZCkCYATsyOoEux+iY57rFKhm9JCsCMZsNfgwldSRbdu/hifj
	 UluyaRzRZ26j8w3NWCFSmHSjpNyPQtN4aahwxla9O7vE/hBPDcTXbidQ52CKC3lUiyl0+
	 RYps3zN3uuCY6R2RPlNUW+FgonX4J48oE4rPIr4nLkxn0c3xK1g/BNwsSjTEvz8fRtQJ7
	 VhneA7ow3aeyCaSvj+VjCwlETk0Po3mKaEqzW4rdlcLysO89msGq2hTbxNX54WAWGZGNq
	 N/GuB7V3uWcbdPZu+d9b5nannVjgLT+I/F8eZcIAcnn4+a11POX3xNFBud34SSEu5Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463160;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gijrLjBheCAUbYcMmDzs8djsNcMMzU/aFBekaQrrnnI=;
	b=NiWfZU94jukYvBOVIrkoQrcepDJulYiOH89CecZH/JgPfexqKXA7i2BTfHX9TiWGPxOh
	 jRIgDNMAyVrqKgH45cN5B85wqftWJtRuCRaaFmWHqg97hx74YBOlA+YSJVMKFnRgn2aws
	 KNn4yAvQqXN0ycnM2vecZxx3nzjwvOQqf43GAJLqTBKpM3Dex6dX6YDeNJpnAEHkvxrjG
	 TQgivfILX4L7KsnzIfwXaUrvzIOJWGblCFxnJD7/f+xefKhBTWODymcA9S+LUXgVWhR3M
	 JVYPul8TGm73byF5KTjuL1QHQ8h3/hJ6ukJRT2CuZROuFR8EEGbbpPJVLnFnOcbaR1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="QL/kn9gl";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=htiIIh16;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9709606A32D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:19:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9709606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QL/kn9gl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=htiIIh16
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6lCM1411233
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:19:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=gijrLjBheCA
	UbYcMmDzs8djsNcMMzU/aFBekaQrrnnI=; b=QL/kn9glWg877WG171w6ntKURQH
	ky+n1A0l0LocrZUtkTDBuY7oINN5n7c+QLAkug7flAIYBNCFPsaxOvNx1Go1Ulyx
	OVLIBfN/X0KhpGsZzUDOBC5G7xWfY9qpdzbZEduWYBf8Dn5B0sG73oNPFyvupXjl
	yifmqCsDfDLQX2reLOK0zvvU3v5yOtsjoQimh17UrdX5EyqgRHsQ2nPfxkC6mo0b
	urf2oW4yN3onOuYBZj9J+TjbAsDXl+EgXKfB+VyNABU1kGU9h9fcCeDlp8OxvuNo
	EFe23Uh21YrmklBqqfWrX/k8eG277HlNRQrn+5pkSkGnoS65Lv1m+1yF9+w==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0kafn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:19:18 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8b930598cf0so134831b3a.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:19:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797463157; x=1798067957; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gijrLjBheCAUbYcMmDzs8djsNcMMzU/aFBekaQrrnnI=;
        b=htiIIh161ADeatqwWHj35wCQEHODAwEi1Ks541ZrVMcA1Tr/OOizU8F52a+4ssjVek
         SNsG299LtZujtCuYv1lCA1MjN204yDsqnbVqABIgFeUfIRA4ba2+M5RMUZ26KveoJ2bJ
         jg7saajWVb+pkDiEPIsdh9NGBZr+spfA/qX1ebv0mhJgMyAtwrMorOqSQeff8jk4TZD2
         htOKZFhXv33n2MumNE4FQZ59O29CytB9mJXSW+VJVm77fRoSRxdaeatMDvgtCClOQ13I
         b/Ng9q3vydUUY3kVxfIODOjFAASQJheUovpQdRYHHoIlzCzvj3/bQOGZ4FGs5GO90v6s
         oKXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797463157; x=1798067957;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gijrLjBheCAUbYcMmDzs8djsNcMMzU/aFBekaQrrnnI=;
        b=Kai79DATtXZVH+r507OrMkvSg5NWdJ2297eYkW9KjNyW23x82blFtU9lnZ4mA81FFt
         ZtE+EEIx/1zJmfGBKrNTgeH4z4O4+yhjCh34tEKNyipiemB7xYLF4pGfwiGzp80yee4K
         Qj2CONKjNKiLHUgaUeyEFVQA1c3Z1W8Gqt431Xi2M2KRxBIRTSPD7aW4QONW/w1efvZz
         rpE7r7Gz/TkV23fEmcHZMSFOz23z93jKpIPRevp7s4ZShS3yZ06HR8bDXD4vdHBEwtQE
         2AwSCUaioMeF3x8TZx2pExBlh+8pTRd2ZdDWZNupLZwQl73hRGwpV2Q64oxnDR+Xl+Rx
         npBw==
X-Forwarded-Encrypted: i=1; AL+hErENH97GindaEjXsjMCxuKoQaF41PPuPVFk8010Y2e/V+L0DFDozOMagQRibXey2Z9W8tqKmAqo45GL2uKI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLhTuBzS2q5zASCni1KIGWvZZ12lhptyNFI8LHV8yJHG1iIMKd
	pC/Muu3nktXALEQh7AhVEYJGEnL5q7me03wVmm3yABSVUplwg9W1SkM4qxOvOjecMlhXlX9MiQ/
	qZOJ+SGuFmYbgT0XZlu0Ry/DMEdLG7V32V0dbHVvlTkOv4T3uplNhMdH0p4MvVCokDq0=
X-Gm-Gg: AZFdTZfEHahs7huBrg20e1kECRsV0a+ADWARv5xy793x4ctkvmRCVVUUFZlDrBP7C/j
	7YhiJiS+WS7yK+vQyq/XjDS/k5v91uTWGRGYm8CHoIbUB4GFMfUaBSovBGUF8Iduk8oqGfgbrjI
	T3DS1ceVLA0o603lAM1oEMOVWFnmqXZw2DumcdSxLN7aVy1EVbC+1a4uLdR4p+jYrnGK3oTNmBb
	OQudgSmqekxbGiB9lzLHgxeahSVXnVuGvCq2CK4zpR2VUTVvU/GkX4x4UsUgNMzZkpay0i16Z26
	FyXtb/NXkM8sySdU2S/ePluhGDt+Kie0EOkK4Cu7TGZ/iDheFA4lwNTWEAoFrqbh5qLcs2ercI+
	TqbnwYv6kBu3prUSH6we4HAptLhsmydZagD/c7sFKmF40WxZnIdN2ZHby/9PZBoYsc8IXukD3xL
	lunRaBZCyCiAg9vMU7m5XPlNkCylzk2jpgyFyQjeulgpLnyQ5ETqXvZgy1UWhr26O3idVWuGo1
X-Received: by 2002:a05:6a00:438a:b0:8c9:1024:457b with SMTP id d2e1a72fcca58-8f0a3902500mr3581105b3a.57.1797463157417;
        Wed, 16 Dec 2026 15:19:17 -0800 (PST)
X-Received: by 2002:a05:6a00:438a:b0:8c9:1024:457b with SMTP id d2e1a72fcca58-8f0a3902500mr3581084b3a.57.1797463156987;
        Wed, 16 Dec 2026 15:19:16 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef799f8337sm6467396b3a.21.2026.12.16.15.19.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:19:16 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        Jiwoo Kim <arpe1618@gmail.com>,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v2 5/7] drm/msm/gem: Fix leaked obj in error path cleanup
Date: Wed, 16 Dec 2026 15:18:50 -0800
Message-ID: <20261216231856.42175-6-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216231856.42175-1-robin.clark@oss.qualcomm.com>
References: <20261216231856.42175-1-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: B_q3fk-9QWcmQLJ-Ge3UFa85Q-SXqZng
X-Proofpoint-GUID: B_q3fk-9QWcmQLJ-Ge3UFa85Q-SXqZng
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b231c76 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=7sR3_NN6DYzHs1Jt7EUA:9 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX4L/c5TeTy66M
 UpmqVR5exsf4tCNhppKVrOqM935TuvzXGD8LCsveYQfye5f01C4qmnhAXMgXChR5dvZw7LdCoF7
 Nh7/mjG5h4lXC5KpwXU4Bfom3ZrjCTg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX7Wj9b7Dy7tRU
 f5jgtJDsvkL0BakBh56uhAAok7y59GS3PE6vdX06MKYJ4ew8hlI1grQvg3932EF66yIuE/OT14P
 3QZi3EzFxLDOC3satyMrkvjtMlEyXap8gP9wWkgHtyHsk1cwiFguJzLwYstMs/yiqyWxOQ/QOih
 /9fucsGqZTJvnBswleY+kNjBBv2xLDtWkkKaCtS7r4KtnOZqHrFaYIbZo6Vw+uj1jGGi2rFYJgG
 Rwkm7aDkB5VtWVdGZ7vOmg3Yn+aZzCCsbhEYd5U/A1PlFkjjoy65fFlrLPeTWPwaobRbExfXfrT
 czXfpGc/jC7EMbt2cQhBOgwVbJjR+ERgbs4KciNp4IVOsg/i8kVmE8LM684oXjBII3N4kUbNhFq
 LAuHhi1K2VXB+uHYpId3ujehN1eZJ10sIQWIvf7FEoF898vfamYQp/lVe7xr/aG7Eoee+eRSES7
 ETNbHr1vBrlRLbIpWxQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

In case the job ops are freed in an error path, rather than in
msm_vma_job_run(), we missed dropping the obj ref taken in
vm_op_enqueue().

Fixes: 2e6a8a1fe2b2 ("drm/msm: Add VM_BIND ioctl")
Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_gem_vma.c | 28 +++++++++++++++++++++++-----
 1 file changed, 23 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_gem_vma.c
index 7f937b37635e..585556442577 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -487,6 +487,14 @@ vm_op_enqueue(struct op_arg *arg, struct msm_vm_op _op)
 	return 0;
 }
 
+static void
+vm_op_free(struct msm_vm_op *op)
+{
+	drm_gem_object_put(op->obj);
+	list_del(&op->node);
+	kfree(op);
+}
+
 static struct drm_gpuva *
 vma_from_op(struct op_arg *arg, struct drm_gpuva_op_map *op)
 {
@@ -733,9 +741,7 @@ msm_vma_job_run(struct drm_sched_job *_job)
 			vm_unmap_op(vm, &op->unmap);
 			break;
 		}
-		drm_gem_object_put(op->obj);
-		list_del(&op->node);
-		kfree(op);
+		vm_op_free(op);
 	}
 
 	vm->mmu->prealloc = NULL;
@@ -778,12 +784,24 @@ msm_vma_job_free(struct drm_sched_job *_job)
 
 	dma_fence_put(job->fence);
 
+	/*
+	 * If we've already created vm_ops, the state of the VM has already
+	 * changed.  We'll handle any pending UNMAPS directly, but the state
+	 * of the VM is now out of sync with userspace's wishes:
+	 */
+	if (!list_empty(&job->vm_ops))
+		msm_gem_vm_unusable(job->vm);
+
 	/* In error paths, we could have unexecuted ops: */
 	while (!list_empty(&job->vm_ops)) {
 		struct msm_vm_op *op =
 			list_first_entry(&job->vm_ops, struct msm_vm_op, node);
-		list_del(&op->node);
-		kfree(op);
+		/* Handle unmaps synchronously before dropping obj ref: */
+		if (op->op == MSM_VM_OP_UNMAP) {
+			guard(mutex)(&vm->mmu_lock);
+			vm_unmap_op(vm, &op->unmap);
+		}
+		vm_op_free(op);
 	}
 
 	wake_up(&vm->prealloc_throttle.wait);
-- 
2.56.1

