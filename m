Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374282;
	b=jxeYDrSgyEBhdRrMZvQIkR8S+Y3nMImKC7qL8OIuMCpf9NsyrE6yWehc6c/lb4M2niUU
	 ZsrwuSTwnCUM9MjO1g2Td6fnOqbPq0lMBVkMoA932bkdfRWwkQiXF0G9PcGG1YFN3qjax
	 2q8hvo2bnYUO5fL9NynjKmGmhpz39KRormdevcc2AyqMszJ3it8sv6+IchZpfr2/27q3k
	 DWxNVwLmDBAeZk7NREY7ATUb1pm8Y4UGQJ92xt/NCc2HgbMRFcSirSmNr2mH3Ipng8RH0
	 ErprajbrqwsjKM3v3hZHLMzifp8HcXRFhSE+TFRug2KuLImNykNv6IApgs86/m08K9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374282;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3iX9WKoPHNDI8k/49rAqvFBBd8XHp9gEEy/qn5yQym8=;
	b=dNis4kP0tMGgfHj/YYD0o5PHynK9t5vNdC4+xz7YFxHjeO+zbZ1MQbq1RN/MyrHCKI6H
	 FVA4ukco8BVXban6LPa2+kyHH2QEfKE7Dc/SWVS8xeHALHTXihxEITHgStPGCdRVE52Gn
	 a/GUrZouLRxyo9lkb946sWWO+gBJhn7HXdv53IVbUXd9BCOpE0d2dniawbsCbJp/EgGML
	 sEoELjx9xTNCf2DuooMx/iABP8pJO0hl8836xGIYSD8H3B3wQm8Jy1CvCkjnvNqMPJxIB
	 dDOm4IGN1DM2kTK7jdfQkvF86ln6jiH9wCs8rcwgToxNilHOY0LiT3EzuxPSD/GLiqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dx7yQr2H;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WPjNT7KV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A035606A696
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:38:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A035606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dx7yQr2H;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WPjNT7KV
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLH9d5109431
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:38:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=3iX9WKoPHND
	I8k/49rAqvFBBd8XHp9gEEy/qn5yQym8=; b=Dx7yQr2H387mCFTXEXdPODokYES
	+lI9iE4cX+2dTGQVcvXQChirVp2426vXm+J95DrM2lHqT4g3et9AEhjsghZ90bOH
	Y21YFpSIjFXDIJLE1IvY2TzsyRKr33T18vQqOy5o9UAlrVkWLTZcPSKAvXRGT3lU
	PGZQqvuqdoP1RtM5LU9r5VkkNsu20+xZ/Phxb6Pqv2KOMnN9A7RlwCYskc10CpNN
	kIMvPTh9iBHyavy85VQ60QT6TqIjB6XbFHUcfSukgc4Jubx+ns/O96BbWoPAZoT8
	yGVp+8f/qIqIo0+4f+fZiy19qC1M0o+uRouT9B4EPXzKpPBu6pABLEvxmBA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e3nvj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:38:01 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b5361fb600so1183231a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:38:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797374281; x=1797979081; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3iX9WKoPHNDI8k/49rAqvFBBd8XHp9gEEy/qn5yQym8=;
        b=WPjNT7KVoNJcTdAV5eOBpUWaRpzzoSWlb52HajIIR1nTCECnbjv5+bQW+R/QIOFY87
         3liz7SQq9eDJ0hqSw41mDym/Uk7jdrVsGS+KCLXQuWW3vll4dn/xaxeowwDdE9azpDsD
         tSvDthYO6eEfZoehjquiShpMopIL4xOC0Zj65TSnUpkdwApXRJvP1oGBsxDKnQSY5cM2
         y9mOLYi3Wc5mRXuofby6n8ghwf5g7BebwNAixeoZpQv5ON+MXO7O7YaSOZI78AcfBgNq
         dUZzzRFwJ9+GIdJU0p7Jts7H6X1Ht8sQx6Dk4Jwo3N/K3ZMzSu+mbJQ4+ClwoldjqN29
         ERJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374281; x=1797979081;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3iX9WKoPHNDI8k/49rAqvFBBd8XHp9gEEy/qn5yQym8=;
        b=hY0cHHyQh1mdH5Nap1FTDxVLzjKUueCDwM9U39/2oHHh31ipIOZsTBsIxCxQm0A/tA
         gNUB/DTxJICPhLnGxxlvq21/jW74yewVf1LUclsLvCbxFz1wlAPdJEut1sRLx+yLUQLX
         gRlC0mS/pSLfU10eLYbwYZpYY5g+O4bvqLzPHl60aAp9zNOQAshMJwjTEu6d1/WFPTjm
         8zQuyABz5m9BbH1XuGLSSisY/su0st/6EDDGWifZJYtL3AcIVKEOkn0Khtn68Ea2IWeO
         Yr0d8Yy+7tfkLGQYL9of0gpJ04ZcT8BBRSEXDMFPD2o+VJ/908r3c8HqOtMr7TxGAvR7
         eEsQ==
X-Forwarded-Encrypted: i=1; AL+hErG2TNAYZ4+FHg9YOwxRbak0lsslGC8/N3wgVIshX5RVGxm/FD9IOgwofQRO14BqGZS2iZTu1jVbzxuz5n0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVNfW75l0Cwbjl75/11iXP5vmjbH4XksqjVx0l8KVuzFgQvLoz
	QgXMfvsBeRXSVVIe2+uQ5Psp7AacIw4vcPAfXka2BqQ+s6MVHN61D4KK0T5piFMF3J9fnACJubC
	JxD9JOg33/tT3oW9G6finJExVkmIMWbghIVU9+xwg0N+EDYvJ0YntEktWVUOutdxWyvI=
X-Gm-Gg: AZFdTZcb29KSJ+0dlX2QmsHHphDUgXxU/8ZTdCKb12VNP9MokcD7kz1Z2vX8ro+DS6r
	cB3zInacVrjd5bi642//R/R6LtQeVCJxS/xK34m0Qkc5SLu1nVV6cjy5eUZ9mQ76qI/Hvd3D8IK
	DGuoxy++GM8KJEnxyPRPKz1tKQUdK/leVyer/npIZRZcdvTUyM7v0Ab1Xfmlu2NMwFsXCP3XxYU
	M7CC4diUc7vHv3OV1IcbVGGj0K3nN2//kZhVBRVpFqeADRX1zNs3htwn74u32aac5n76U/WJmk9
	0yOPhRvvbQc8Mk0XSjunZME3Ffc8MabYhsWhcrwQZyCEJsu+7JLUZ3uPBasacO8W5NXnJ6ArYCI
	xn5P7CgUQ3GyWmhaC6reTGBvZgGl34LBlvoRyykmTg+VoTnKnBXG8nY6x8LHRdWUm8FMw/uShSK
	DxqE5SA4AMpphh1ffd4ytGX+gmpD4uCsOydIAktqpdcK5EHYXZTLNMZ7p4jSgcxQ==
X-Received: by 2002:a17:90b:3c8b:b0:3b4:ca86:8bc4 with SMTP id 98e67ed59e1d1-3b94c973cfbmr58912a91.46.1797374280886;
        Tue, 15 Dec 2026 14:38:00 -0800 (PST)
X-Received: by 2002:a17:90b:3c8b:b0:3b4:ca86:8bc4 with SMTP id 98e67ed59e1d1-3b94c973cfbmr58898a91.46.1797374280420;
        Tue, 15 Dec 2026 14:38:00 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7ab763bdsm3252454b3a.56.2026.12.15.14.37.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:37:59 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
        Jiwoo Kim <arpe1618@gmail.com>, Connor Abbott <cwabbott0@gmail.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH 6/7] drm/msm/gem: Move unusable status under the VM's lock
Date: Tue, 15 Dec 2026 14:37:37 -0800
Message-ID: <20261215223743.233144-7-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215223743.233144-1-robin.clark@oss.qualcomm.com>
References: <20261215223743.233144-1-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfX0ZSAVvKCPQ8D
 5aiorY7tOtHYS3lUf2Q1gxznXf3i5hGnJ01/Q6QrXZG5VjpJ5/c+HFdLVyyHeqxXkgNH3pPag8H
 O6GP78mzhSIMQOVq23K/3ZfFWyqa720=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b21c149 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=dZ3gFDjn4unBlKfT2pUA:9 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: sjKwS5gJzLFh4J5A-2CTlraada2LSfTV
X-Proofpoint-GUID: sjKwS5gJzLFh4J5A-2CTlraada2LSfTV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfX/oMCiKyLo+sE
 RBwBcfHeSPX96JFeaqsP4GdStB7xAq16T6USx2gZuHKtkRpzDDy+ijdsGkRfqJxC+QXas5juJhf
 UBdgQIBdOR0zJ33VY+ijMyX6o/vidd+ftuCg4sV2RzW8aWtDYy9+lS2ZIaXnhkslIf3GrAw0h1z
 9sE1y6JNCzUfykz7rp3ni3Og5zogKWqhrPr6rJXz2r8Sg24/Nx/EIR1zVHjNmZzjwO7YGOmPtSl
 UKRqNRp0eiH0JCHSnWGDDJTTb0sOEDICwW/0Bnt+0kh8d8glFEQmizFw9MhfFGEETFhmyB5D9oG
 tNfjttlklKD5+iAJS/tWuikg9Iu487O1WoE2uxwKtNak08wQlcgbUMp06CHoQfXaDAxm5k+sW8p
 yUMJmixnQhq/yuXTyNW1OPhGDMOHX/0b8DPe03bcFHFaZ0GTGsTUMhM0GDMDmHZft0gQiHYSDaA
 3G+y2nxBCSkKFlCJElg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150090

This avoid dropping and re-aquiring the lock.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_gem_vma.c | 34 +++++++++++++++++++------------
 1 file changed, 21 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_gem_vma.c
index 585556442577..563eb36735ba 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -170,27 +170,22 @@ msm_gem_vm_free(struct drm_gpuvm *gpuvm)
 	kfree_rcu(vm, rcu);
 }
 
-/**
- * msm_gem_vm_unusable() - Mark a VM as unusable
- * @gpuvm: the VM to mark unusable
- */
-void
-msm_gem_vm_unusable(struct drm_gpuvm *gpuvm)
+static void
+msm_gem_vm_unusable_locked(struct msm_gem_vm *vm)
 {
-	struct msm_gem_vm *vm = to_msm_vm(gpuvm);
 	uint32_t vm_log_len = (1 << vm->log_shift);
 	uint32_t vm_log_mask = vm_log_len - 1;
 	uint32_t nr_vm_logs;
 	int first;
 
+	lockdep_assert_held(&vm->mmu_lock);
+
 	vm->unusable = true;
 
 	/* Bail if no log, or empty log: */
 	if (!vm->log || !vm->log[0].op)
 		return;
 
-	mutex_lock(&vm->mmu_lock);
-
 	/*
 	 * log_idx is the next entry to overwrite, meaning it is the oldest, or
 	 * first, entry (other than the special case handled below where the
@@ -218,8 +213,18 @@ msm_gem_vm_unusable(struct drm_gpuvm *gpuvm)
 		       e->op, e->queue_id, e->iova,
 		       e->iova + e->range);
 	}
+}
 
-	mutex_unlock(&vm->mmu_lock);
+/**
+ * msm_gem_vm_unusable() - Mark a VM as unusable
+ * @gpuvm: the VM to mark unusable
+ */
+void
+msm_gem_vm_unusable(struct drm_gpuvm *gpuvm)
+{
+	struct msm_gem_vm *vm = to_msm_vm(gpuvm);
+	guard(mutex)(&vm->mmu_lock);
+	msm_gem_vm_unusable_locked(vm);
 }
 
 static void
@@ -716,13 +721,15 @@ msm_vma_job_run(struct drm_sched_job *_job)
 	struct drm_device *dev = job->vm->drm;
 	struct msm_gem_vm *vm = to_msm_vm(job->vm);
 	struct drm_gem_object *obj;
-	int ret = vm->unusable ? -EINVAL : 0;
+	int ret;
 
 	vm_dbg("");
 
 	mutex_lock(&vm->mmu_lock);
 	vm->mmu->prealloc = &job->prealloc;
 
+	ret = vm->unusable ? -EINVAL : 0;
+
 	while (!list_empty(&job->vm_ops)) {
 		struct msm_vm_op *op =
 			list_first_entry(&job->vm_ops, struct msm_vm_op, node);
@@ -745,14 +752,15 @@ msm_vma_job_run(struct drm_sched_job *_job)
 	}
 
 	vm->mmu->prealloc = NULL;
-	mutex_unlock(&vm->mmu_lock);
 
 	/*
 	 * We failed to perform at least _some_ of the pgtable updates, so
 	 * now the VM is in an undefined state.  Game over!
 	 */
 	if (ret)
-		msm_gem_vm_unusable(job->vm);
+		msm_gem_vm_unusable_locked(vm);
+
+	mutex_unlock(&vm->mmu_lock);
 
 	mutex_lock(&dev->gem_lru_mutex);
 
-- 
2.56.1

