Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797931701;
	b=Vmf2vUvCqP633h3vXU5xWfg/elsi0jTJ71iewrFh84TVttW6KIR5xedeXzeJBVzLWrbZ
	 yXKoXta/dhgMpwCm6nh14IeGT78zmqVBs1MX2g7t14mWEFsaBHGosC9d0S2GPYY0mlaZ5
	 g3h4L6yO101eUD0QufVrscz3B/AZUMgZpe8FYNdLHXu5DLt7sT4W5FyqYkfbtTO4X2K8G
	 /LreRTJRn8xv1d8M92To6mxTFS/DNvGTQFD0hg/URIjvo1Mpv3IbIEpnDZ9zWMTXxw244
	 aXh8oc2jm5cpVLi0ckq+DFpBjZmY5E9SULrl6CZpwSkmfLgcs0L6U1nyCQX5Jqscbgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797931701;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=V7Ag/QLTrcPjOyx92+9GvWu9kvnX/ixfx8hZMWISDuA=;
	b=3bM1RepsoVHLLXdudWms/cVSi9dSODMc0ruUhE2KZ5UD87DwQ1/1HeucFenO7FMTZdml
	 6Wzp6tKyu+koHfjnA8yTYimWEVB2BJd8Be1X2YNo9SalESs/ZjOzj2SYIHIlgmbFaYQ/H
	 CYUKlCsnNaxrYMo3Ypz4BcbLC5Be/jh4/oXmgDX80lJzPNPySaV2Wog5HYbdur6shLIP3
	 r1DNxw56p7agLdoRo3ex5fZWmExpuScE1wHZ3mIL83cZ1VTMU4UfbwO0kFemlhfTNOhz4
	 a9iPgk50pXCmnkrg8LUDLKPPtLFO9w3RvMcLPUQPR8wYC2SFuWL5Dna6C6IGF9A+jpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="jBh/FZpo";
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5155F606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:28:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5155F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jBh/FZpo
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38aa67866a5so81908eec.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 01:28:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797931700; x=1798536500; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V7Ag/QLTrcPjOyx92+9GvWu9kvnX/ixfx8hZMWISDuA=;
        b=jBh/FZporUj03h90d4qdS45fq8R9B+kEiX5W+rgIo8L7ayHTt0gClhhKuTn5GykoET
         6K1twA7on0HrgzRpN1djdHeuFzhbkVMuDzROYass279N/0shxPiHN6ho8185pBh2Op0a
         z1T5kgNmfjQ23cBUvS6VgJWzKWJ01F23sb53hl06sttBqv1jEldBG7o+Q5TcyDf3G+x5
         wlw6zVzGrv317W+rObmbXCPhM8Fm/q91jxfNgYmfJF4nUcpO9OHtXY4OK8fqdEygbhaS
         jm1qiv3kIi2MXupEwnxi8OOrU+qd0QCJt1UB7/Fno2J6ckhWNzS+5JnMV7t3gHeR34fO
         Sjyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797931700; x=1798536500;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V7Ag/QLTrcPjOyx92+9GvWu9kvnX/ixfx8hZMWISDuA=;
        b=JIdBtiOAftnPcH1c8Go4dSEnxij7gMocS5tOYFdnkDtiVq0EmgWsJSJxgZ8Dm2CPZt
         RR82YxbTIQ+jARL/rTZLkbBIEYGLC4gUPAlNeaUyhqCK7erK1XNfBCULSgQEZVnupxPt
         7yl/oYSVBT48NlXImaY550TVZ1cvYmlk1T4qO+96D+bZCuXpXVCiTailYMr+5B2F1TdD
         PtFar/ULdKV4OPfdu3BF03h/XN5DO+MvdZOFOf84yDa3PZzcBxsdmQiX1MtNO9dngS5V
         6tx3PGGKsP4feZfPeDAIRp8cBaXMBy2f1rcfL7Fqxu/2TFL80NPIPGjBMYLSS2N7+D4N
         88Ug==
X-Forwarded-Encrypted: i=1; AL+hErHRvwGRkdBAJkR3qjXF4tBCKpq7DkeeDhUFJJEXkcS4UjEeS9wiYSTWwi3XscvyiHYKMseaPQH0+cslxCY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqmitsHrqFUeL4f+dRsYFbbj2SxV15sIPasucBHRwZg3OMapQT
	9nNO1b2Y8j5BFwFxmJD4Cy5TA3P29/3zwCmMGPFN3gr4CM6vHdIjwg0+
X-Gm-Gg: AZFdTZep9ZKh3nsKo8LlPna2Y0A1PxDD06DsenTIaArbyHFOdyfF2zGDvIwFzcVgLC9
	JJ7rC1lziEL1STXIjzbc/Z8FXyoT3MlpspdSoqixnBmr8ps7SvPEGFK+YeE9zfn0Vy8FlqhnBOG
	iR35Km7sOuuxSMgzA57TxwI4ztqnlDtsj+Y8Ir0PLujH8/C0z3U7NO4E4WQSpiA4qmEH5oe67Sw
	M6Ur+Sh5k9NRqVQwqctXZUCHpxneDSvEg9ObKwDXk5j4ARTsN1cSe/TD6ACeQ89KkbdJgaKns5+
	2kcEflBY6UCKahd6ImMz7hLGFKRUCnJ9KqvfFvrLHsYrvra/xCHmHseZhifwXT4AmzzHLWTIhre
	bLUsbxpXOCcF4ZeiiXravTN4sJf8tIPbvEATtiZHYkk3LIbTQ2lGePZTNYHSrTSXsBgBnu8UF7y
	Nkw61dhhDyQ+PruRZD1JqBJwplFRVZp/epOSIbna8wlObtGklZh6hCA05LApMuSQM6aoAz4AP8U
	Y+ZqF/XGlVYzpRSn0BDRzOcTe+kuajJBfmnyv3aRb/EH0H0t2xcw71+rF43FAzMMCoX94vY8ouL
	b3R0hsLn+JfW4ls/cyhaN+hmoTJW2NLLWu23p6B0VxgTpw==
X-Received: by 2002:a05:7023:c9d9:10b0:1c6:e976:edb0 with SMTP id a92af1059eb24-1c9b590f6f7mr1907297c88.2.1797931700202;
        Tue, 22 Dec 2026 01:28:20 -0800 (PST)
Received: from [127.0.0.1] ([204.152.208.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm31008672c88.3.2026.12.22.01.28.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:28:19 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Matthew Brost <matthew.brost@intel.com>, =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH] drm/xe/svm: Wait for unbind fence before unmapping pages
Date: Tue, 22 Dec 2026 17:28:08 +0800
Message-ID: <20261222092808.2602344-1-wirsbf@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

__xe_svm_garbage_collector() calls xe_vm_range_unbind() and immediately
drops the returned dma_fence without waiting for it to signal before
calling drm_gpusvm_unmap_pages().

When __xe_svm_garbage_collector() was only invoked after
MMU_NOTIFY_UNMAP, xe_svm_invalidate() had already invalidated the GPU
TLBs and unmapped the pages. However, xe_svm_unmap_address_range() now
invokes __xe_svm_garbage_collector() directly from the madvise path on
ranges that still have valid GPU mappings. In that case
xe_vm_range_unbind() queues asynchronous page table unbind and TLB
invalidation fences, so dropping the fence allows
drm_gpusvm_unmap_pages() to tear down and free the IOMMU DMA mappings
while in-flight GPU accesses may still use them.

Wait for the unbind fence before calling drm_gpusvm_unmap_pages(). If
the range is not present on any tile, xe_vm_range_unbind() returns a
signaled stub fence, so the wait is a no-op.

Fixes: 6ad887f378c8 ("drm/xe: Allow CPU address mirror VMA unbind with gpu bindings for madvise")
Cc: stable@vger.kernel.org
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
Compile-tested drivers/gpu/drm/xe/xe_svm.o (x86_64 gcc, W=1); not
tested on Intel Xe hardware.

 drivers/gpu/drm/xe/xe_svm.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/xe/xe_svm.c b/drivers/gpu/drm/xe/xe_svm.c
index 0a2e2f847..34c84e9e2 100644
--- a/drivers/gpu/drm/xe/xe_svm.c
+++ b/drivers/gpu/drm/xe/xe_svm.c
@@ -327,6 +327,7 @@ static int __xe_svm_garbage_collector(struct xe_vm *vm,
 			drm_gpusvm_range_put(&range->base);
 			return PTR_ERR(fence);
 		}
+		dma_fence_wait(fence, false);
 		dma_fence_put(fence);
 
 		drm_gpusvm_unmap_pages(&vm->svm.gpusvm, &range->pages,

base-commit: 4c07419defdb41806bfb8d0d94264ac6e7ac76b9
-- 
2.56.1
