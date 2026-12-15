Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374285;
	b=xYvcMfeS0r8ZYLgAExA45g8TTxSAn9nwvfE0gtlNM1ujM7PFuM/j/z4Q8Puk7BFmf2gX
	 HfWdznmdkGt3GmGu1zVzoGopEdAl9FLmWkup++iM2DJKVMK1M2bmoTIpRvtbCwjpF4bQc
	 /sswDNWJz2Wi5AgRi5g4S98u+z2eVGVwkoIrkH01ajjKtyMT00KNQd0kQj3Do6nAyMUJA
	 PLlDHarfFSy//B1aOZzmQGTTczzoI+/tE08SQCFnN3Eb0mPc+0ureDerH7ibaiRbE97HX
	 rI+w58vSfVwfpFQw13RtepXMo+t7lQGZJ1BDGkl9X1UhMYhGWNX5xndCBiNTwACrz4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374285;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qkngkjGlLC+widqW2Ke5U/t+GmBbzjFZZ5I1f7XoNRY=;
	b=AgcSRipmBOuDFAZVidVlW642aaCgvaZcmGe6d+igtL3u9ggHwVaXk+g2cWySYrqPCsUh
	 BTJpR0ttnvEbbIjpio0/o5bFyadTbHCItoFNTbXO8N3xUMFwb0ITmfbWhFj5mwTkOsKd0
	 lVyypoQ+Ah8GXIi6AUfdVlP4fQvjZRisQAk8vEe+BgfTb/EN/GpWNBqGBMTUMUTgyfYik
	 BjmPHBx/UzOaDqcqxtGqaU37lmSaEUMov0affdDHx0zNcir5/UW3IsNlTl3NEQW8mTPDb
	 SZ5fcb9vw09aTDd3hKuW3Y40T76ypsqV0gXpIxN7JP40LbDeereGVKeP+WCLfE6rO2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UqCGuT1f;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WIIhDvF6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 070AA606A69D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:38:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 070AA606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UqCGuT1f;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WIIhDvF6
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLHYIu3169452
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:38:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=qkngkjGlLC+
	widqW2Ke5U/t+GmBbzjFZZ5I1f7XoNRY=; b=UqCGuT1fJlV1mgorq8otUGl5XLI
	ljYs8uU4mghRg1TXT+Br2aCPHdBngjUtPyWiYGVHmKPjeeepIPRUmzbEHwMsgleg
	J3dt8mxSV2QIKqhS45mmm5Terq4L9vByLr1ClbPafvl/oLnurNADztdEH3Y1/DeI
	U1qUdC4PlJwliOHAQqUr2AIrk2K5xDbA7xF2kB37NLOLRoflPCY/n/soSuiq5bxQ
	0QzsSKsR3FV7z/ZZw2bLeHF7ikzCmYj1HR+BKlrsiRIpk0ugPLsJtVzd8SUd2YLn
	vJaz5w9LYT679hjdtHZeJq2RqMcB0GqCxS/wAb22nHXEE8zhTWBptv2RxIQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk6yy9xe6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:38:03 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f51aeea895so7076705ad.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:38:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797374283; x=1797979083; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qkngkjGlLC+widqW2Ke5U/t+GmBbzjFZZ5I1f7XoNRY=;
        b=WIIhDvF6VypZ3LQ7YKeIACvWGoZpBq48FNv0qrXPWn9bunuXZtn7yHUtZjL/zfDw/P
         6jc8N/xn2G9QMAbH3OUF0MIycKuAZmNAT6u6WqLEfyPXTTlwtMQl98wQGrsCOZ25N9q/
         eq0/NSmwjQ1sKObQ9EE5Z/fMX0dYYWlaKKzyYJMoXX9oq1ywV6gEjuwePlq5FP21jLBw
         jmkHYbtRVBxcjHkzoB8e4LS3pM0+RbSZ1cnbZbe189B5QDxd2t1iLobmkCOEFxsArHYI
         KnTnRUMHqzFV84Wh9PAylD9+8VnkJcUzpuhkb//FHlUApgUFGP+r3nZeJOY8Thve36Kz
         gFbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374283; x=1797979083;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qkngkjGlLC+widqW2Ke5U/t+GmBbzjFZZ5I1f7XoNRY=;
        b=ETael3+iBGLFWYXNDm8irfgo+g+nozDAbHaZqIVSbqYVZJiD3sNZ+3Kr4jC3rCcQs5
         6R6eu9pShPWpH8WLmraBdNtNPhmHn3RtVQIPO9Och1o23jnrwv1IhtiOR9BV9BUdOMKF
         H4lfN/2H7yp8lz7gBuHpwJWYvT2lDKoJTztEQbjFdJJ64Q3Ox6pKHVc3CY9XISypTk2z
         8gmR9koVfm0oxC8AqAhrKHOvR+3Z7DI5SiKAB01nXyl+0S2kbx0uh/JQVxOPmg+LREY7
         c3s8mZe7d1K1w7SrlRKISgM2q2mfNWJMz/X09GL0Om+aJd38hgQ/Eqe543bQNZh8VAGd
         XpfQ==
X-Forwarded-Encrypted: i=1; AL+hErFndSwln6+GaS9tZuEaEPMXm0GeqiDvphpv5tSnSlftIqhcRcAEP8Sbd8pUR7bfdzn+bOVzULmJw6za92o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLEkoB/1e5XqgkW84dbGlAF4ZmG+HWHiBqMCwGCoP2R6NZMXS3
	skpDBL8N/aeE7yXLZzbD4f3nfAZKkYRxnwyVafoqL2g+2j23n6h2zwyaql98k+oWwRaeO+F0DQ6
	iLstjEehkYGfR0i5qh/htGUOOo1ofBF8dyvaGVSr9IuSWJYo1Dvexvc4oatLvahWSNfc=
X-Gm-Gg: AZFdTZd7Oia1nlP1rkus7CSCd96CVtN6NVRLLCRmcFkG6OwCgJEXzoIYtxsJDbEMeSJ
	8N6UkEJq+6IWGBN6aFim5Hdymn5eqbnSmhD8DUl2+SO8TBA60tC5T54cK7HmJt2VstDS8Y4frUn
	xdmLBdzjkOBk/LQ94/JA15Yuj/lzpSAFfbdY97QBhhRrLrFa3Vmu9dn1XBa7QY9aNjnKeBeX0Ye
	4R09rdC0T7y8EPyBbcPlw2pPC0oWfoacb5u7ZSfJMfcn74oCjovlnDXSVqIMci4NmcRODHG4ZVz
	Osh17J06JVJ2Nh0SYrethm9XY1u1JG3YEPUMaWDH1v65+OMq+9AIYiIzce7bGgn941P1uisW9tW
	4NdSMTEqjGd5mdNG8eeTKiGd5+jiNShPmQhp8dUCj5Uepu6xtC16AZmtQ+g0Tgowep54M2CibcR
	hsCrwik4sixhk07U1MviqB3TJ75G0r21vCD+pbbexi7dFaV3kA3NuardCy8k0lzQ==
X-Received: by 2002:a17:902:ffcb:b0:2ed:3ca1:848d with SMTP id d9443c01a7336-2f521278f0amr3340515ad.25.1797374282430;
        Tue, 15 Dec 2026 14:38:02 -0800 (PST)
X-Received: by 2002:a17:902:ffcb:b0:2ed:3ca1:848d with SMTP id d9443c01a7336-2f521278f0amr3340405ad.25.1797374281888;
        Tue, 15 Dec 2026 14:38:01 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28e5bsm29399535ad.15.2026.12.15.14.38.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:38:01 -0800 (PST)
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
        Sumit Semwal <sumit.semwal@linaro.org>,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        linux-kernel@vger.kernel.org (open list),
        linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK:Keyword:\bdma_(?:buf|fence|resv)\b),
        linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK:Keyword:\bdma_(?:buf|fence|resv)\b)
Subject: [PATCH 7/7] drm/msm/gem: Add VMA map_fence
Date: Tue, 15 Dec 2026 14:37:38 -0800
Message-ID: <20261215223743.233144-8-robin.clark@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=JJWuIMKb c=1 sm=1 tr=0 ts=6b21c14b cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=LWG0dx5XpHXsQSBOVywA:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: bTWaHb02PqDBzMuOEWvyyXt90VgtG9Fo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfXw4ei1kEPv0d0
 zVOZu51qmAyN3QSOa3Kd3CGeU0prge/2SYiBbX7cu+SBnIIZbwG7xesz+kUanv4b/DMZ4pWrSWA
 3QaHwWewxxEv2f9tTVHvQa8M8iXOWJUExeEWhKYlOk2UhPmcEUpao0I3glZmCU3FoDqzkcVD3M1
 yJ/21dCcxbI3X+W3PYDKS17C4k4h/zu4kOn35iC4ngcJNn409sQJ9NtUnms9Bp2uTevaxuiNyB3
 1rnRgTV7I97Ak4is8YGCa7fVCjQsYJMnr0EBdROPHMD79aw7T9MxQkTSP3FDht4/orjeZTDjR3P
 Wd6HgEF0YyME+XHVpVnUpXYtplhxai1xmgQvxwD+h7SCldFCnBRTh6f4d5mQljB60ALOMqwa0BD
 NjBQjoTIYF8DsHfDQL5J+VFnEU8gya/m/6ynExsz6B+sKzKMrJwOX3VQSVpnvwkQa7IcrWgraXB
 fOl+nd2z2JlVK6uNA4Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfX2TqHMk0ExP1w
 1oKg4VEgBQV5glv2PHOKSW+Mc7t73UAqERhA8eCLHXbYproqrH1YAhr2fGf/toBV3J2EkpIheNe
 bxcuCkXL6oxapRGmaCoeJsZAslnmNlM=
X-Proofpoint-GUID: bTWaHb02PqDBzMuOEWvyyXt90VgtG9Fo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 suspectscore=0 phishscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150090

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
index 563eb36735ba..46137a677322 100644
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
+		vma->map_fence = NULL;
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

