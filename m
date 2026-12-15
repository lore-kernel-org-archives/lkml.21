Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374281;
	b=p/SpWHpF13RNL9nzfWblt1dLYkvRqL0mPMn/lTN38YQXU/Tt3xE8stQ1bUQgfDvsLtnW
	 5eck5nqLr8p15UzQx9v7WkjhhOKZqhNqhRJhpMiSbU0rtUAAa7sc/iAhv8VX2JG92+dr/
	 ZBqMyuyagpXfQRuYoD6SvjO/rLLjbAQ64Uf2wH23Nv3BXGjEw9VHtC64qDHFncs1WCTUX
	 T1atgq6KUHLj6IRnGWAVqdMGyk8/3GR0yGDBxo8JRMfETvFA4F+7UOOq+z0+g2gP1DgN3
	 3oPh3VWAQ7KN9l0oOgZWjoxa7/bmmr/Lp+uaC4FEBTO+nNhBxheLoh+0yqL8SQZq9Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374281;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gijrLjBheCAUbYcMmDzs8djsNcMMzU/aFBekaQrrnnI=;
	b=T0sOaVe2VCVtd3VFoROYYdedveVPOoxoIcnvKCTvwGf/LIxnqZa1ufFGJa3k3yNHmeZ9
	 oNQhKP6eqiQfKgzL9u+Bfbo+KNOPnntm5ZzDoZTewDnH6452drnywCR+6uhz1HUthN38W
	 xNDhjgZm6EAp7UPsTmV4sYiItfVwprXp6zmKu+N/aRCXJRjZa3YN6e4MsYo4N+sKQABfJ
	 kHMKdUGfzZedGG1m/XJhQTcB5PvRJNVAK/7DRsWVVsW0nVpqO+UTLA7KtUDJO66cHCbBU
	 6zypjY4MXzDRG/jOjzybwMPBQ8DcC6xWKzCp3QtOw9BpsRyMf5wQ0hUeOodDI3+luCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZcmK1yE+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L5bhFsmJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5C55606A6AA
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:38:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5C55606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZcmK1yE+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L5bhFsmJ
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLGsBg2376163
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:38:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=gijrLjBheCA
	UbYcMmDzs8djsNcMMzU/aFBekaQrrnnI=; b=ZcmK1yE+9byGM7eRyeAolf3dlcF
	8dL4Yl0EvXb8q58D63kcFvLat8ujIQVG5/wBSm8x9tRODbghsPF7V1FUqN06qdkE
	wOFYM2WfrXp+mfyCcXU8GrEkgLkYmmgM2HPdeRB8jDpRPtVTdYJeUGPwJcYIh8RO
	as7HHgtv432RRHKq2/IRDQOt3ITQQGCY7+qD8t0HmyfsZrAh1N3e6vQ7P0tcYmpU
	nQVeSjJ/5dfUQBX20Ly1w2HiYA7nzbTTbKOJKMGWf1UPtDHXt0cF6ZycVErm3r8Q
	di9239VpXZkSz9AvsBMlnb0VbiQZnhwaP/uat5jV0K8ky1NoqVjM6ttXaLg==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f0s5g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:38:00 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce1b324c797so683660a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:37:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797374279; x=1797979079; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gijrLjBheCAUbYcMmDzs8djsNcMMzU/aFBekaQrrnnI=;
        b=L5bhFsmJPQcjnth6GETNFRO0T08yakn2ezD8A87eIksSk5SfLkXCMepAUstdI53MPv
         ZjnrCSONiFmsGBkyMvOkIQ9xUKFE+yzZF/2nEc0tVbznD88DzeokTqM9DMrsM1/VEiWJ
         +bPRspczOw9M39y4GeiTGYrYMQDKt84WcPT6PPvZX/1qqydZt2HyqA7+0G6yuaXyXZpy
         tmJPlDy13iaDs+gPgfy09+GaL4Tz91vU2hwetYHN9qv82sqfLNnN26dbxaOGeQoHXnHf
         WfoxYrcW8WuaAnlAmwr4KrtOpWfdOlB3T9atULEKx3x+9WDqVctWk2OP9XVCN0EJ32G2
         oUgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374279; x=1797979079;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gijrLjBheCAUbYcMmDzs8djsNcMMzU/aFBekaQrrnnI=;
        b=t0tI2N4d4wVHuN4IEdhiRmeYmI53zlJczTMuVP6J7WXuNEFVOVRpUEG8iLw4z8iSJt
         0NCReowI30qOMJ2LjEtnYAuli5nZH/lGoQM8SyKH9LgJYX/TIfX5o0L+OqOylGYRV5Zs
         HLQE1PBP81DVhYBYDt2Xtquqyt3oesCq2V60RN6tVHAvTOsoM7Qch0rpgbOvlyyilOi2
         17DJWFZcpwU4JTnbwO1B4cR6XgGXKh4l7CPaD0XfsHolg9wYANJif0rKVRKvU37eoy+V
         MXWH2b6ElGi/IGbDVm5iu1FjYjKL6hiac98/xVU8s3Ltqi+aJQhzgu7Wl+ODFZPe6GDV
         AsZQ==
X-Forwarded-Encrypted: i=1; AL+hErGeR2Fd+rAeQd3JwSFVGZpDeNG5WNLn8ZchJdQondGnjuJjpSWhWYtgnk4qev1RUVXV56vuwv+w5q6TmOU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9YYNus+aNnvAg1PMAaEHs6ZqCyD7wUzyK+l6RvarmLdJ/cvco
	PmM/Z+14QijJ3XoLQDHF/AyzQoRikAEnuc90oRTIvbJFrQ8PBVN3lOnUqUloz6RBBJ9UDpuKu51
	cQqygdFxkz5CALXJDEIjfVRCRWYBo29xv5OHtIN2AF8onaz1/QWYxPZLag1Ohm86UUMAhnzvQbX
	s=
X-Gm-Gg: AZFdTZeEjO4eL+uBIijRpLH6aKvzOHKPbIaC6+1t3TiEV4GG1x+RWUKxlokEBm6b+zv
	QVjUV2l85EaHRMBayfXznWUWpv9lbUqy2kA2XLKWgVecl/89I4JGQKDKAPmAImVyOns4Xo4sUiR
	goOXslIMXiYt5OXi/ghygu/HiG2xp1l2FRveCcbCuAFYvN8RdDXlIseXy6cH66Q8Av7aiOc9hCj
	x70iHjSm5cWjCCne8NsZjqEPDUu4MFHxJ6DNuyAUT5jGhDCHVDLqAO8djAd9mbUWJbZK5+4Ktjz
	Y5qYsUNBTfWPFBoWVzOMfw7qAALmZ09bV9oDN7MY0GQjmDEAkmCrx1RHXL2h6K+q9eRgiNIm+Id
	Iao+d1cr6H3nrheoPXkR+BEW9NPj3hkOTmDRxMUC96dL1cl4FabK+RABZf5D5QarPs2DhIG3M2l
	7h26UKLdfu68VVxzgYEvuFbnGHcUaUh1rs3wwMcRshkS0iqSRiRWTJ9g14KMfTqg==
X-Received: by 2002:a17:902:c410:b0:2f1:73d2:801 with SMTP id d9443c01a7336-2f5212b083emr3699035ad.29.1797374279344;
        Tue, 15 Dec 2026 14:37:59 -0800 (PST)
X-Received: by 2002:a17:902:c410:b0:2f1:73d2:801 with SMTP id d9443c01a7336-2f5212b083emr3698825ad.29.1797374278888;
        Tue, 15 Dec 2026 14:37:58 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm29670505ad.7.2026.12.15.14.37.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:37:58 -0800 (PST)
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
Subject: [PATCH 5/7] drm/msm/gem: Fix leaked obj in error path cleanup
Date: Tue, 15 Dec 2026 14:37:36 -0800
Message-ID: <20261215223743.233144-6-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: Y7D8DYhz25gpGjIc2OTevEfmEqUQ0XpJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfXxAdLfSES2m2h
 irawg0a9donUsq+n+mV6EymleqSmOd8O8MpZYZgpeNDMJ6oyShFY/pAp3h3xny49ePrRHL4037X
 25vTeeRpzkpq7FAVz/9izomd6vcRsDw4lTQe67eE7LTGOL/Vsm6cPJfmqPc4/9Tusb+SduTCfrR
 V5PWNslnmZ4gEoMTLZeD39Gbqw3h99nFv1SMrJ+N6N8CzpDkfKX5GXiD/GDQ0oIjSsjUdJOV+2P
 pMG0UfCiIegfQorPtUBzIfyTQ2BZccNk4b0SFjJn+cOSxxkpVTJb8s5llptVrAeb7mwOWwngTnM
 JHqvaSKoEHN0i5oMv+5USezjcfX3neOFpymRSQBtcQEPMoWQz/K64dZpe110XLmw7F2zGaqV+gm
 BhU5ADYQ37vOEWSLRZ8ILr/wu5K5nhxdTWM9R6/Z2J/di44HmElU50nYwb0m1f7+lAhtQsQEkeF
 kOhppDF45NJzJwHBDew==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfXxctOeUg1Qo+A
 aIGzxAndTtyQx/GE02/D+8oRtTr9Qxe53PdadKOXjwzVyohcj+4zwVcofvAouFGryogs3lzSQz/
 e7ZCTQrKB2EUQKzfKMfoT240HwL60Fk=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b21c148 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=7sR3_NN6DYzHs1Jt7EUA:9 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-GUID: Y7D8DYhz25gpGjIc2OTevEfmEqUQ0XpJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150090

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

