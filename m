Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463163;
	b=tmlvMsnbA/UJlQ6Hnqxas00IsOvX8mnEE4N6UTPBxBXx+CBDQZqCAbFZ6Bew8ZT8N95p
	 ggRd6uKaLyVKUNDu0NwPa4mq+ymgQJVujv15dpfA8/SGhr/IpQ02kOykR++9luziIMpi1
	 anahrUmqmZeX6vpw4dmeKDn41T2x757L5JiPcTAkXz8ZdSIAnky1irfZU1nFFbkm0Fp02
	 UdsZ49FNDS3zYncXWIyhZzXhoSuRZzNUfk6kflR9b3AetO3qex6rPS5H+eJCHiOynQc9n
	 Q5AQ28uz/OnizxqHJP13clwTcq8gk2X0y2rIS26znpYvaIvK09z7dQQWe/hZOnymtYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463163;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VX9/ewZEYWtY0ArVXenjmWeAyr6zdHyvYA3qIHOt1t8=;
	b=mgtCjm/dNoUBct+7UWboTXsJdGLKWR20Plrwizz4KzfHYQ/wmdxs/Aohqb4HKdag1p02
	 weBzAg2Gqok7o+qBwci2aQ8NCHrKnbqbJioPgQJsTeSwr5v8uVLLljfgv+UMA/dnU+u+o
	 DnhCsVNNijxw48oLbNW7+k9boPdpDSJYWzmCKqutaNDC0mv+9M1kw7kq4CgcT9H3Gl6Uk
	 gJU0PBCksWS4DpH6NWqZ7exrOUl0oP+cdMFVss65uUHELEqFGoI88emauNvOWczIMhUqu
	 QudpUD0hU2ev6RhtkDhnaA/5FvSvpwILzhIUVBYd93HF81rFVJWFHEAPA60V8iF+ukA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AHczxJMW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L9gI9Vqz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 471A2606A33E
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:19:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 471A2606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AHczxJMW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L9gI9Vqz
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6fA81238305
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:19:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=VX9/ewZEYWt
	Y0ArVXenjmWeAyr6zdHyvYA3qIHOt1t8=; b=AHczxJMW0+wG1RG8XvfWZU55Xoa
	4HC8H8qI2bEARDfbJU5wObIpidKLAaxDqOKj98XiJYWVdl/aU4rfVOH9gJIvAEjV
	G38BhyVIoFuIfeDRn65WfkR8WNJsOnBJjAsYzqk6D97Vnng8yPJONwnbis1lVrRJ
	Q/99NdRyksv5dJOoof4MheKPg+quTER/ZKzzdoZLxbCgq6g25ZA0RhO+i9TUXOMy
	dnSbnYhomOE7Av1UrxvZ+00JB1Lao/uCPzrETTuYw3GtVMhZN2JJ2kV5EeK2FIL8
	xs8b7NOEuMy51HxNaUxxnLAlLdwAVTO0ettGn4g58gwG13E1w2aQt5ekMzg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e12ge-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:19:22 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b959e3574aso67055a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:19:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797463161; x=1798067961; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VX9/ewZEYWtY0ArVXenjmWeAyr6zdHyvYA3qIHOt1t8=;
        b=L9gI9VqzmbSXQ2cQRYQrIcZ87eF5U/oTHZ6SXbaU4swLHmPrQjNc+f0EyHwZOEFpuw
         M6nJ+wEBqXETlRMYCyeL01GdP+1M/ld8TNC6/UtQYHWn0iEnpG7zRU/RBB+aeZlhUWep
         dnrnC312R7J9zqQ7k4JwUcQrzSypqI7CuGDDqjGLZWDE67wwA4s8mtolTjhDiOohXcsL
         /uMqDcpbQZbcYGTa+3YTLGKjdUepAqy7P8C7djR8klIJk2WgqBb/FAdUEQw9yVnHuQnU
         xZUdrqMphy4OnCXLMKJ0Qax7SBrKIiZeKJF/2UuXp/043roW2byZOCGuMswyzvLfk0sM
         45HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797463161; x=1798067961;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VX9/ewZEYWtY0ArVXenjmWeAyr6zdHyvYA3qIHOt1t8=;
        b=Mg4V+gIlfERnl4VdAkVrupUkmI38cQ7D4MEbO6O0xeYDLRmKBj5oBTnO/XUZVFP+WU
         o5tSJqXdZQ5F1wTc2zpkbPafGfId8iDj+xTQlNXT3XgMhKjD18IMofMkGowpY79S6bNX
         MGKwfz7K1ENqzGQwNDCEUEH3wYlsZZYN+H/yez9sycfHFgplr307fPFqRnGa8mmeCOSn
         AxmJzHuU6G/v4S/Xc7C37jNdIlGT+nt7j6kbs96pJf5zGEYHw/ggqaWTG8M3B26Q7wb4
         LwPXOvEC1PLyZ6rEL/nsMDk1UE/EzAiW2M4Z0RzNj/Q5f1Xau3OgCEvEEHsaEGcNW7ri
         wZDA==
X-Forwarded-Encrypted: i=1; AL+hErHVmFtdttkHK+Y7gly9BQWiHPD/nfyrd137d2tVoyzNdd7gphxT1xwsKXCvTNpxRm8RJKSUlpZ5s/w7Ymc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMldKvOpptPYfcdMpopLRPmwcvm6RwtUUqf6JrmoieeX4OopeQ
	vXi4ok040yHKZnvH1bLkcO685QLrXuYNtC4dc/VPDThfOJhg/1YVCZBvPoSUNv+lyLOg1ABhdey
	wWVo+YzztmA29zLlQVCJhSv+fvCilSblx9mVolDVmOqmZ2ndpvcOcy2jBem1J6kHVcw4=
X-Gm-Gg: AZFdTZfVSboGVX0D1Cp/UcixUEuFqTwOF6ZTqIusp/98J3KDs74TIlHsmUF1neBTH86
	5c2SaxtUr28HAj8v0TpH+viQxHf9UtKcGZ52JcyinSfMc/Jr1uvNYWAX33X6+pJqcxYJsorjkUN
	PLQRaIF9zEJGSAUDYCXQu7/O2gvzZfAAjwW/VFOYeZ5/q7bzjo1o7gRQcdoMWSQKrkmn9mcwStf
	qe8iqkiP2YYA9MIUgrIuMBH3SJG9uLP9vuJWf81LxQqQtJ9Xxnqid19Dq7pVPpG8pahBOWbgUjb
	ujdEfkXRW41AoRUKLAORkle/2G24FR/N6CAhjibi337O9qsmoCumKS6eq24XoJFyCk9nK5txmCc
	Qh6XvEcZ3EErHN/g3h7uDOWqDQcB0xoDhDzN+FgTxEcoIA6rVESCF52XgB684TSJpmgN2k+U+Ds
	UxIhpiprboUN170OCfeQUdJw5bFRJE/tDOIZFtD1acEbQJEeAxQ19R2ki45VHY+MlaEu0PIt+0
X-Received: by 2002:a17:90b:530c:b0:3b8:ade8:7e33 with SMTP id 98e67ed59e1d1-3b94c93bdc7mr3391168a91.26.1797463161226;
        Wed, 16 Dec 2026 15:19:21 -0800 (PST)
X-Received: by 2002:a17:90b:530c:b0:3b8:ade8:7e33 with SMTP id 98e67ed59e1d1-3b94c93bdc7mr3391149a91.26.1797463160694;
        Wed, 16 Dec 2026 15:19:20 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9457f67cdsm4280772a91.0.2026.12.16.15.19.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:19:19 -0800 (PST)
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
        Sumit Semwal <sumit.semwal@linaro.org>,
        Philipp Stanner <phasta@kernel.org>,
        linux-kernel@vger.kernel.org (open list),
        linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK:Keyword:\bdma_(?:buf|fence|resv)\b),
        linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK:Keyword:\bdma_(?:buf|fence|resv)\b)
Subject: [PATCH v2 7/7] drm/msm/gem: Add VMA map_fence
Date: Wed, 16 Dec 2026 15:18:52 -0800
Message-ID: <20261216231856.42175-8-robin.clark@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b231c7a cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=LWG0dx5XpHXsQSBOVywA:9 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: grZBj9PwZy7nBPRjpei8f2SicImA85g6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXyBBQyeb/6qOF
 Wv9S4k/ugHL5wq+XflMnEt0tvlWpL+vPCNEJRMTDpY3afeFMUCp6U/nmGBRg7eJe+gfO11AyAPx
 0wHPihAgkRPzaO3mPslsMm0MS+vNU0g=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX688jMQXzqFVM
 l33zCi3IbPVU0KF/68z3htN9aJp3iN2DuhANFjxuDW9c+W+9Rm4gRQFcoqWn64wsJnBNw5vi+2r
 TwiCxUxlGGDQTfalOUpbQcVvzGqPNf3gfNaSGk4dvTB2vHS2asXf+1DVyoigWyMdO4NwDcm5vcE
 oGB5q8DFrotoBP4c/YjbH8csMsDzlStK3zDyMVOZ9Itqzn3TO2SbVyW9YHFZhOS4uRHYrX5Zzjn
 gHXIxwRIUK/pnGOkNgKMlW8K0a7Cl/HlhyAnBINwULZdrY02NYoux4AS0HC8+ejFTMxPgHyH0Bz
 Zo4WeW6ct5zl3X0WC3my19n8tZZrOVKWT+1kGnd0CCc9jCbuD0vYpsjINWIOJCnFQwGIYWcUUO5
 1bH0p0W2ZMKaJ7VZKzbZ5W1iwYCU64QgDbKuMrsaGWNxkz3630g1tYngCRqmo8ZkDGBcmLb3wPU
 YYZkgR8eJSPjQdOgKeQ==
X-Proofpoint-ORIG-GUID: grZBj9PwZy7nBPRjpei8f2SicImA85g6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

Use the existing job fence to detect if an unmap on a different queue
races ahead of a map job.  This way, any failed unmap is legitimately
a kernel bug.

Reported-by: Jiwoo Kim <arpe1618@gmail.com>
Fixes: 2e6a8a1fe2b2 ("drm/msm: Add VM_BIND ioctl")
Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_gem.h     | 46 +++++++++++++++++++---
 drivers/gpu/drm/msm/msm_gem_vma.c | 64 +++++++++++++++++++++++++++++--
 2 files changed, 100 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_gem.h b/drivers/gpu/drm/msm/msm_gem.h
index 3825e8f07a14..3865953117f8 100644
--- a/drivers/gpu/drm/msm/msm_gem.h
+++ b/drivers/gpu/drm/msm/msm_gem.h
@@ -176,12 +176,46 @@ struct msm_gem_vma {
 	/** @base: inherit from drm_gpuva */
 	struct drm_gpuva base;
 
-	/**
-	 * @node: mm node for VA allocation
-	 *
-	 * Only used by kernel managed VMs
-	 */
-	struct drm_mm_node node;
+	union {
+		struct {
+			/**
+			 * @vm_bind_link: temporary link for newly created VMAs
+			 *
+			 * Link for newly created VMAs in a VM_BIND which need to
+			 * have their map_fence populated.  New VMAs are created
+			 * before drm_sched_job_arm(), which is when the map_fence
+			 * becomes available.  Note that a VMA can be created and
+			 * deleted in the same VM_BIND ioctl, in which case the
+			 * VMA removes itself from the list.  In this case, no
+			 * map_fence is needed, as no other ioctl sees the VMA,
+			 * so this is fine.
+			 *
+			 * Only used by userspace managed VMs (!vm->managed).
+			 *
+			 * Protected by the VM's drm_gpuvm_resv_obj() lock.
+			 */
+			struct list_head vm_bind_link;
+
+			/**
+			 * @map_fence: Fence signaled when async map completes
+			 *
+			 * If not NULL, the fence indicates the status of an async map
+			 * job.
+			 *
+			 * Only used by userspace managed VMs (!vm->managed).
+			 *
+			 * Protected by the VM's drm_gpuvm_resv_obj() lock.
+			 */
+			struct dma_fence *map_fence;
+		};
+
+		/**
+		 * @node: mm node for VA allocation
+		 *
+		 * Only used by kernel managed VMs (vm->managed).
+		 */
+		struct drm_mm_node node;
+	};
 
 	/** @mapped: Is this VMA mapped? */
 	bool mapped;
diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_gem_vma.c
index 563eb36735ba..3dac06f6df04 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -57,6 +57,9 @@ struct msm_vm_unmap_op {
 	/** @reason: The reason for the unmap */
 	const char *reason;
 
+	/** @map_fence: Should be signaled before unmap runs */
+	struct dma_fence *map_fence;
+
 	/**
 	 * @queue_id: The id of the submitqueue the operation is performed
 	 * on, or zero for (in particular) UNMAP ops triggered outside of
@@ -119,6 +122,8 @@ struct msm_vm_bind_job {
 	struct msm_mmu_prealloc prealloc;
 	/** @vm_ops: a list of struct msm_vm_op */
 	struct list_head vm_ops;
+	/** @vma_list: a list of newly created VMAs */
+	struct list_head vma_list;
 	/** @bos_pinned: are the GEM objects being bound pinned? */
 	bool bos_pinned;
 	/** @nr_ops: the number of userspace requested ops */
@@ -360,8 +365,13 @@ void msm_gem_vma_close(struct drm_gpuva *vma)
 	if (vma->gem.obj)
 		msm_gem_assert_locked(vma->gem.obj);
 
-	if (vma->va.addr && vm->managed)
-		drm_mm_remove_node(&msm_vma->node);
+	if (vm->managed) {
+		if (vma->va.addr)
+			drm_mm_remove_node(&msm_vma->node);
+	} else {
+		list_del(&msm_vma->vm_bind_link);
+		dma_fence_put(msm_vma->map_fence);
+	}
 
 	drm_gpuva_remove(vma);
 	drm_gpuva_unlink(vma);
@@ -403,6 +413,8 @@ msm_gem_vma_new(struct drm_gpuvm *gpuvm, struct drm_gem_object *obj,
 
 		range_start = vma->node.start;
 		range_end   = range_start + obj->size;
+	} else {
+		INIT_LIST_HEAD(&vma->vm_bind_link);
 	}
 
 	if (obj)
@@ -484,6 +496,10 @@ vm_op_enqueue(struct op_arg *arg, struct msm_vm_op _op)
 		return -ENOMEM;
 
 	*op = _op;
+
+	if (op->op == MSM_VM_OP_UNMAP)
+		dma_fence_get(op->unmap.map_fence);
+
 	list_add_tail(&op->node, &arg->job->vm_ops);
 
 	if (op->obj)
@@ -495,6 +511,8 @@ vm_op_enqueue(struct op_arg *arg, struct msm_vm_op _op)
 static void
 vm_op_free(struct msm_vm_op *op)
 {
+	if (op->op == MSM_VM_OP_UNMAP)
+		dma_fence_put(op->unmap.map_fence);
 	drm_gem_object_put(op->obj);
 	list_del(&op->node);
 	kfree(op);
@@ -503,8 +521,12 @@ vm_op_free(struct msm_vm_op *op)
 static struct drm_gpuva *
 vma_from_op(struct op_arg *arg, struct drm_gpuva_op_map *op)
 {
-	return msm_gem_vma_new(arg->job->vm, op->gem.obj, op->gem.offset,
-			       op->va.addr, op->va.addr + op->va.range);
+	struct drm_gpuva *vma =
+		msm_gem_vma_new(arg->job->vm, op->gem.obj, op->gem.offset,
+				op->va.addr, op->va.addr + op->va.range);
+	if (!IS_ERR(vma))
+		list_add_tail(&to_msm_vma(vma)->vm_bind_link, &arg->job->vma_list);
+	return vma;
 }
 
 static int
@@ -573,6 +595,9 @@ msm_gem_vm_sm_step_remap(struct drm_gpuva_op *op, void *arg)
 	vm_dbg("orig_vma: %p:%p:%p: %016llx %016llx", vm, orig_vma,
 	       orig_vma->gem.obj, orig_vma->va.addr, orig_vma->va.range);
 
+	struct dma_fence *map_fence __free(dma_fence) =
+		dma_fence_get(to_msm_vma(orig_vma)->map_fence);
+
 	if (mapped) {
 		uint64_t unmap_start, unmap_range;
 
@@ -583,6 +608,7 @@ msm_gem_vm_sm_step_remap(struct drm_gpuva_op *op, void *arg)
 			.unmap = {
 				.iova = unmap_start,
 				.range = unmap_range,
+				.map_fence = map_fence,
 				.queue_id = job->queue->id,
 			},
 			.obj = orig_vma->gem.obj,
@@ -623,6 +649,7 @@ msm_gem_vm_sm_step_remap(struct drm_gpuva_op *op, void *arg)
 
 		vm_dbg("prev_vma: %p:%p: %016llx %016llx", vm, prev_vma, prev_vma->va.addr, prev_vma->va.range);
 		to_msm_vma(prev_vma)->mapped = mapped;
+		to_msm_vma(prev_vma)->map_fence = dma_fence_get(map_fence);
 		prev_vma->flags = flags;
 	}
 
@@ -633,6 +660,7 @@ msm_gem_vm_sm_step_remap(struct drm_gpuva_op *op, void *arg)
 
 		vm_dbg("next_vma: %p:%p: %016llx %016llx", vm, next_vma, next_vma->va.addr, next_vma->va.range);
 		to_msm_vma(next_vma)->mapped = mapped;
+		to_msm_vma(next_vma)->map_fence = dma_fence_get(map_fence);
 		next_vma->flags = flags;
 	}
 
@@ -690,6 +718,7 @@ msm_gem_vm_sm_step_unmap(struct drm_gpuva_op *op, void *_arg)
 		.unmap = {
 			.iova = vma->va.addr,
 			.range = vma->va.range,
+			.map_fence = msm_vma->map_fence,
 			.queue_id = job->queue->id,
 		},
 		.obj = vma->gem.obj,
@@ -745,6 +774,9 @@ msm_vma_job_run(struct drm_sched_job *_job)
 				ret = vm_map_op(vm, &op->map);
 			break;
 		case MSM_VM_OP_UNMAP:
+			if (op->unmap.map_fence && !ret &&
+			    !dma_fence_is_signaled(op->unmap.map_fence))
+				ret = UERR(EINVAL, dev, "out of order unmap!");
 			vm_unmap_op(vm, &op->unmap);
 			break;
 		}
@@ -812,6 +844,17 @@ msm_vma_job_free(struct drm_sched_job *_job)
 		vm_op_free(op);
 	}
 
+	dma_resv_lock(drm_gpuvm_resv_obj(job->vm)->resv, NULL);
+	while (!list_empty(&job->vma_list)) {
+		struct msm_gem_vma *vma =
+			list_first_entry(&job->vma_list, struct msm_gem_vma, vm_bind_link);
+		struct dma_fence *fence = vma->map_fence;
+		vma->map_fence = dma_fence_get_stub();
+		dma_fence_put(fence);
+		list_del_init(&vma->vm_bind_link);
+	}
+	dma_resv_unlock(drm_gpuvm_resv_obj(job->vm)->resv);
+
 	wake_up(&vm->prealloc_throttle.wait);
 
 	/*
@@ -1009,6 +1052,7 @@ vm_bind_job_create(struct drm_device *dev, struct drm_file *file, struct drm_gpu
 	job->vm = vm;
 	job->queue = queue;
 	INIT_LIST_HEAD(&job->vm_ops);
+	INIT_LIST_HEAD(&job->vma_list);
 
 	return job;
 }
@@ -1462,6 +1506,8 @@ vm_bind_job_prepare(struct msm_vm_bind_job *job)
 static void
 vm_bind_job_attach_fences(struct msm_vm_bind_job *job)
 {
+	struct msm_gem_vma *vma;
+
 	for (unsigned i = 0; i < job->nr_ops; i++) {
 		struct drm_gem_object *obj = job->ops[i].obj;
 
@@ -1471,6 +1517,16 @@ vm_bind_job_attach_fences(struct msm_vm_bind_job *job)
 		dma_resv_add_fence(obj->resv, job->fence,
 				   DMA_RESV_USAGE_KERNEL);
 	}
+
+	list_for_each_entry (vma, &job->vma_list, vm_bind_link) {
+		/*
+		 * A VMA created by a remap step splitting an existing VMA
+		 * will already hold a fence from the original VMA
+		 */
+		if (vma->map_fence)
+			continue;
+		vma->map_fence = dma_fence_get(job->fence);
+	}
 }
 
 int
-- 
2.56.1

