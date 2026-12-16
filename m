Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428083;
	b=nsuIpeWg0zHEVpFDKFy2myHTGMQbVrdl/0k+rlIaluNwcvH03UCjtp+HOGybcgmCcOqe
	 ck/f81bYBqLVmibuGOS2IEmaYNHS2N4Uqsjh77BiKsH7C/gCSzEC0um7X/XOVbsrHV4Qm
	 g2Xi9+D/lAyqgcBHXyxt/7krz1YhMFlecS2ey4RPeC+t30R5ViDAmPKznH+frdNOHm0M+
	 R84v29my4owz/pY9BD2AIazQBBfCFhHr034my1AA5q0+acC/MHS6+/PpR3YFP6SEaEHlh
	 +bQyx1hT/D3VCV7l5CGa/Yr09t6myZ/u/MFscjJks20zN/ZuzFkoviqnzOkNIpnhklQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428083;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EfrIik9EjcdNbyeE0xd1jKU9E9LD6XvkAOa3M1qKqVI=;
	b=Ce07xz1xEGSVJSKd3r9ycuWTAShJUCNdktTjEjdCDC3aE59sYYWPC7mwugTAvKs0jBPF
	 MC2aREjKOvCHYE2SZP+pb8VSwL4RVGhZXvk9L5U47ZmhYT+1FrvyQgOC423TtloY5U5z+
	 h/Nc4zdULOKG75Xpeu68Tgj0u/S9h06EoMkDtZ/4S/rxeKQH/L0DakO/j4FI5kkNtBv1A
	 J309e8pSCX84LKfPYrZIXR9jYGrlOl0PDGOdTed14p0FiyVHNeKqgImNvULiV8b5+zrOG
	 g7pIUInhknkp732JP0/IlGdm3FIaph6oXZdutEK/6k0ZDzIUFVqGFi9C/lvOXfW56Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YGQBNULC;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 319F5606A326
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:34:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 319F5606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YGQBNULC
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-53644b28706so22474381cf.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:34:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797428082; x=1798032882; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EfrIik9EjcdNbyeE0xd1jKU9E9LD6XvkAOa3M1qKqVI=;
        b=YGQBNULCU6/mPK67winlvuTCU/35sojurtaXkT3RLHOjJ+7h7+G33afRTLjO9+CePF
         pGPE9EY97aWj6U3XTkbKeZcDOtTVKFfuMHVhPdh+YAwSnpHB40bzD3zCesE4kT7XrmXF
         Td4MQg9/4WWp2Zu6GWOxcviem0z/C8PR2k/CoOVP6Z3VaxbjT6LxMKb4VPiywiVwBSsS
         tKx9QnCqUtdH92+/Co8Ehrsl2tUlchgjr3/eBj4hUp/aB07VMEkHAsd669qVIFiGODpH
         f9g0NuofbgmTVu3wW83n6t4344HxD24pm56hBfdLMcTYfvzzIGtz7RMCh7/a3tNrNcft
         TENQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428082; x=1798032882;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EfrIik9EjcdNbyeE0xd1jKU9E9LD6XvkAOa3M1qKqVI=;
        b=yDQczodHqDVbzD35U0qt0xreHLsQkdg5aIF73Asu40XU4LK9aQczjYYRKSfToBSY7x
         BKE4ZRo27zTfv7vFMHdVSRDXlFARmE0UiCjx3gU0noFY4USYTQUuhnsRJ7Kb5WQmpttY
         vJb3wB7g58q4RnIwgWppmoGmDkA8wS/AiVD5+xIM9v5kgbFJ2itt1ZDH6dc+joCUmxFJ
         8EjPs+XCRnxYm18FhHgqf+06CUeNIP7Ovupzgb9OfvQtxtWJyEZUiztB6qeXOoD99lVn
         uuAxB1u02/Ynx5rrQOf2JhzsTG7q7lPym+8WaS3MfboGsYkyeX4JUB1N0jlMSLX+AEmq
         NbxQ==
X-Forwarded-Encrypted: i=1; AL+hErG2X3XaxdSNT4mmWR1luJpJD8o1z2x3amvkPBSB8QMbGjXtws9iuwBGm+LJP97VCgNcfbmN2AebpsL6heY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFO/Kda2bO7E+54cApThD+BRBSG2qTMd7o9f7fwqyot1JSYaddK
	mjBnsjBydwiknFVIGc8qeN9nw1gYrrJG9xUqpOarDaKfJ7vym7jwbjCA
X-Gm-Gg: AZFdTZftKSJUwv2zaWlzBTgyPHYndlJfVIenoQD89xQHQVbN3d6JI7vRoIR0CUc6X8A
	WyhJq3zq4e/QvMDEMLOWxvCfzXBggnggrltChbSP7OHJFnkJTXHJWcF8dQaahQ3Un3dbICLcmEd
	RRu6vbRBngC+7qJRW8Ra9VIHrngQoU3IiAm/gmllDeJhGaeSKetDtK98qHIXC14fjPe1ORaLi+b
	Mx85LZ6fV6kBvEiidKc6P865Hln7He2vr6jHs+JquqDDVJsXcUQ+WY8xF8oYtQF0azsoA0iTzmh
	daAdfeW163ns8T/jN6P/23elWIaOR+K0yAPs2ZEt656r1DLiobINlpJvAS0+F9Mv2X2dZmqng5E
	C74m4riysC3aPnPK5yzZBWsWUs9pGlahaO5JheJiXgx/xN0rH3wOlPXG/oSiALIxxW+Lx+rRfpW
	FXYx4G9V7n8IUdIU70RiEU66jRk6CF6uDsYJwmy0f/ij+4qv1KAWXmnaL/jw1d9kkE8Nd+JgVin
	2SWGVf8Z4zEA6PbOz0nKFti3a1KAj86CgJizW3eVA2iR19aqdk70y5YVT20y1xda2+jHj2SMqQc
	VFm1ND3P+t4om5bxdEQ02ySTPF0qzNITApyCGD+sqdILy4rShQeC95715X3ZwCijVezwJl957It
	xybdDhg==
X-Received: by 2002:a05:622a:4086:b0:560:2f37:ca25 with SMTP id d75a77b69052e-5603dddac3bmr46802411cf.44.1797428082143;
        Wed, 16 Dec 2026 05:34:42 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:58::])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e09dd98sm19490081cf.10.2026.12.16.05.34.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:34:41 -0800 (PST)
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Shakeel Butt <shakeel.butt@linux.dev>,
	Kairui Song <kasong@tencent.com>,
	Alexandre Ghiti <alex@ghiti.fr>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: [PATCH v2 1/2] mm/swap: make swap table allocation more reliable for defrag_mode
Date: Wed, 16 Dec 2026 05:34:38 -0800
Message-ID: <20261216133440.3663947-2-joshua.hahnjy@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261216133440.3663947-1-joshua.hahnjy@gmail.com>
References: <20261216133440.3663947-1-joshua.hahnjy@gmail.com>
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

Since commit 4c0ed883e051 ("mm/page_alloc: fix defrag_mode for
non-reclaimable allocations"), allocations under vm.defrag_mode=1
that can't reclaim can only fall back to other migratetypes if they pass
__GFP_KSWAPD_RECLAIM. Because swap_cluster_populate() doesn't pass the
flag in its atomic attempt, it just fails whenever there are no free
unmovable pages and no free pageblock to claim, even when there is
plenty of free memory that can serve the allocation request.

Use GFP_ATOMIC instead of __GFP_HIGH for the atomic attempt, so that it
wakes kswapd and can fall back to other migratetypes under defrag_mode.
Keep __GFP_NOMEMALLOC though, so its watermark doesn't change.

In a VM with vm.defrag_mode=1, atomic attempt failure rate across 6M
attempts was 99.7% without this patch, and was 0.005% across 20k
attempts with this patch.

Fixes: 07adc4cf1ecd ("mm, swap: implement dynamic allocation of swap table")
Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
---
 mm/swapfile.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 29a53951b6283..778483e133bf2 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -587,7 +587,7 @@ swap_cluster_populate(struct swap_info_struct *si,
 		lockdep_assert_held(&si->global_cluster_lock);
 	lockdep_assert_held(&ci->lock);
 
-	if (!swap_cluster_alloc_table(si, ci, __GFP_HIGH | __GFP_NOMEMALLOC |
+	if (!swap_cluster_alloc_table(si, ci, GFP_ATOMIC | __GFP_NOMEMALLOC |
 					      __GFP_NOWARN, true))
 		return ci;
 
-- 
2.53.1-Meta

