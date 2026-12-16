Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463161;
	b=O58SRH4cU2G9ItliLj5IwdWSWm0YOx8JlVSXCHCJ+Ig32q55mq9/KX3Y+JXx77BoFkzm
	 PBiWYgfsvnuGCdKNUKp9N19hkHf44yQTkP8t7RZbJOVwNQEAi9oqVvxxbI2nHpYWIgWo5
	 pxg0HJahAV6UQblARfJBopmG4/owYy36/2CMu3Ax92AnMadk4LHSdEO+UIe2TnooJUzJS
	 y6QQQhMbp/6mpMBEqtT5EnB2gQs2Z/XDWlXWeHwIu5esXr1cNBZ8Te+38jDH+I3P3hWQl
	 ym+045s7h1vCjt8pdNgy3svOKXSpg1vUJysZwgB8B0+98LMaedkzwfKA0mnqkjI4vIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463161;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3iX9WKoPHNDI8k/49rAqvFBBd8XHp9gEEy/qn5yQym8=;
	b=yimrTBQULqsjrdKiy7wee0F5kz9RnCjZJ4WbwthgOOCLcPmvBg3XAXHBFG4ds852SfJU
	 ghgegQG9HMicKC8LOWVlPLNJxipAYvtI2QvfMszK+wKBZLjmDOf7SjU8IbV8nizF0967e
	 5dcCM3Cjg9LMovBfj27OAnRPsDGKJFu8z9aKkWH4MYIXUhhF2SP6zRJjAX7zhh5Ql1H+3
	 2Opj1lnamrsPY/BgNhB/gAoCxLTMKEmGxss1owB1QZfZtnWhTIObQxL7DtIy8ATwdSKPG
	 w6ZStCxGPFpNRt6EM28xYz6v7tCE7y6H0l7THWafp2I5yOHx8E1wH0lXhntY330YZSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VZRTToxo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xt0uKJJx;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAEBE606A32A
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:19:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAEBE606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VZRTToxo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xt0uKJJx
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6rVO2540708
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:19:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=3iX9WKoPHND
	I8k/49rAqvFBBd8XHp9gEEy/qn5yQym8=; b=VZRTToxoW5dQrGnYdz/742VDi1q
	3Mm4wczOlNSCB45WQcAqOQYYCD3KSxLZxTMGk9ciLcJUxnZ89zaD6d/4qsvU8ly0
	kdm6rvOQj+Sp71D6Atm0QGAbz5sYHliOeDfUPlBkJ4J4WDS4UkatdF0HgE3q6/O8
	ZfpawmmabCIrmQYkaBJLA9VgFRMmProOoDnTNvi4uRVx8BfJPUtbpCW0gK9bgbGK
	5UzncaQ6JgWaELWqWo1yiXfzojG8zH1c3ZCTkEU4GZfCC6MeCEOpGIDohOqQR+mf
	H+X47wFI2bnWDkwZwE3Kg3DtLfeWJxnr0KShCvbq873ZxI8a4kh97lerZrQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h25w3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:19:20 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e0d2faaaccso78276b3a.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:19:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797463159; x=1798067959; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3iX9WKoPHNDI8k/49rAqvFBBd8XHp9gEEy/qn5yQym8=;
        b=Xt0uKJJxaNYYdwbOTCqLMBgkCDdgUv3mL1OvoFrF0s6py8SArG4sNx3C/lN/FFJkjn
         trPpaxKVXMtqZiA8cYA03xy5ZDMLsvXCHX6mPj+bMZew6UiDgDVqYnBicqKAFWPJYp54
         odRuN2f/foRPLH9EMPohZhxbay4vPftg2EgG5T0rgpCzNT29ATCUbUInatkPjtpwjJ17
         /JovfSMUeISwyxb3xqxpaHRCUJ27lR0AkBl0ySiMsFAl+HC3U7BKlQj1Ymu+ScMwfLWY
         yJCqc+KP7rx/IFlp8xRhfzv1KENOE0Wcefdvs7UvkqbkRe6FjFzQope5JCADsMaZyRbK
         cAPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797463159; x=1798067959;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3iX9WKoPHNDI8k/49rAqvFBBd8XHp9gEEy/qn5yQym8=;
        b=mvkEnRWfiTqeS8GSt2wHdS6rVSw7tn+W8XCTGpNyin6MDrqvsOeWRGcRAXIn9z3B2b
         jqOmxmVNTY4rdPB9vuYnc63Yyq4RTqIwE2BjnRniHU1kHDZznNspcb1W706okW9I38/v
         a0Z6BXOckHMoFnM6bKyilnQKy+bp+Zvza6vGeU+Y7sw7HT8w9Q/LGdSDuf/O+TJzCEIH
         iuhzLlVx34f/Hvo4WOxwRor5GZkM3lyHOrnNGB/u/XnR3g8+UDI+DBgJxgZwkJoh1hzE
         Pg5ufABVwYEabgRYoBBGHZr0qU8hUlMe/Eczi318wjwOCV4iKHGHgkRbDTiu5TzUa+AM
         jD4Q==
X-Forwarded-Encrypted: i=1; AL+hErGvSDU1ScTQcqPGuFYcowhT4UpeYosS/KYl4J0C3kWmiL9dFw5tdGlRPgSURzMi5jikQ62RQLa9BEV/8rI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBEhHoSE0xyMJ2IT2OSmuOHl7mzwtWlM80MWT3rDRtCwMcAbd1
	R0Bfywb1FmvROGOHMILN7qWVTibZ/gyfuV9LJ520D5NGrZkMw/A3QlQBxLRtv05sZ0yF1q+tIEC
	z8yF8UfOk+d08u4YLk1QbdvjFgFsJfvaJQgFVNUxQSELEsebFEKkQgQqiyMfPkGLS95g=
X-Gm-Gg: AZFdTZeKBO78V9lSERyCrEaR9IYSsxR2Jfl+LGJR89BckqY/WF0SuSr/TemYVUVoy4H
	TIT1KkuOResJv91htVK41zEC1MUEf7MsJ5xYnApg29WZJ7HsJAMOAKR5ci/thqgf8k5ZyCq464w
	Hj+ID0aYzyAE8xcqnDtIePjFOD32qqYqF253yQ+21U5hQTG2c9SpCGXoPNuzMdza+Wv16o0LL56
	XeVqDlHcqqDi/a13AIxfqofENHoerV+Bphy7/ywnHFZgO39r42vZD8PYtZvpHUJevIOlCyW5jFk
	gkISawrMvf/8E9N8V6LfCMBysVsnRtn1thS/U2MuYvhPPvDT0T61q4gH/J6SLbFNZucNKuQx+jy
	RnbLhlMsEI3h74F8JFmscq9e88WM8VvXfnqiFfNoleT2xvx7TiiymvB0g4hxpcoVC85dnXaVVGy
	bOW0tM8thzOPHpDS0YWaHf6mwNBC2zcez8XLqTQm5BOklWNkGWCCsZZegmtO9iYOMSB3OghkcG
X-Received: by 2002:a17:90b:398f:b0:3b1:832b:bb3d with SMTP id 98e67ed59e1d1-3b94c9e408cmr3294202a91.57.1797463159190;
        Wed, 16 Dec 2026 15:19:19 -0800 (PST)
X-Received: by 2002:a17:90b:398f:b0:3b1:832b:bb3d with SMTP id 98e67ed59e1d1-3b94c9e408cmr3294177a91.57.1797463158714;
        Wed, 16 Dec 2026 15:19:18 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b94aefd74asm3892424a91.4.2026.12.16.15.19.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:19:18 -0800 (PST)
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
Subject: [PATCH v2 6/7] drm/msm/gem: Move unusable status under the VM's lock
Date: Wed, 16 Dec 2026 15:18:51 -0800
Message-ID: <20261216231856.42175-7-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX+YFJiSIMqWxD
 cPsJwaWcFz98FbLUzPaqISw0Gn5GBSQNrkB5nXXnmwj3N60y373S4uLHVFtADTrEQPMyw8ozCg7
 hg/dMUTGwNlW7EM14shK+Z12s+MBAMXa+qRkyIX0dchNkpRUL8z5nRRnqW9w31EKqtnCzRkftxB
 eebWTEH6KyiOfSoHaC9VQiKOkN0mu1AsnCTyGSA75C3hx/yH8GJcxOQl9QZy1ucOHu5+xhnG2W3
 h5ipsSY98p/tUtqqqJ7wsyJOj90nQse3SeIIu/FTwcuW1bQF9W0bCVvJGH/ZeTIaf38c3rD5E66
 e3gH9B78bTmH17xnPFpqGIEFwQl95uIj5CgUwY/69LOw8kOwgIvAhOhPwIRrpim6WnbuiuxJWEV
 nrsE/wUxh4+rackg+frZpoe3wWwGT0yAh2+HFMZ0YADMDlDFX2RosuXzFe/vkrUrsW7G8PTz14T
 m+4YCthlNWxncAj4x4Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX85fC67IKioGG
 je7F2m0Dr3T9Wuxr37kp43Quezvko5p3TwKGxremGmgzSC3fQy88CPQ0z3Src1AssK1Ih6Y8UZ4
 GnJ3I5Rs3Ry0Zz1o5L0gaoC+h5PKRBE=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b231c78 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=dZ3gFDjn4unBlKfT2pUA:9 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: mZnoey0FPFXQGV5yhAZRcZvYIFyUJ2cd
X-Proofpoint-GUID: mZnoey0FPFXQGV5yhAZRcZvYIFyUJ2cd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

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

