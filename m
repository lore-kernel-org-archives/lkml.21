Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798007377;
	b=FBJFAC3XDGaSfuWX1FvJ4RQzer/h0YSi3dQl3K84Dryt7m4PQiJyNDEi3e4UKN5vDohT
	 TZgYqxsOND+IWRld98HDFFamEPjWlB+zujgbp/GIe820MS/djZgJlBO9MtQGS/K/5+U9Z
	 Yg91n4PkondA5LROK9SBvGLi5+eVy0hddhxsPCzm0XMHF6mvH5XtcgzEwB7aO7HpxBEFD
	 UrRQ16KWMrjNdWrcfQxk4uTx+wGrdzRRYM9RbIx0a93JUc3efx6W8z2Q8jeSdxWf+1zeK
	 j7OVbC3UTXXaH2DPuizJCzr9eNYExmuZ4kQTMmk4faWHsCBLVbxpovNXGMtYT2DBMKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798007377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=l2shKqtDAaf8L/ZzTvirtYzIPedAe061BWGCcFx4p0I=;
	b=wbAvMCi/G3HX7th1PiPB25J3YKLEx0K4eXYBtVEgSNmmFaPDEy3Pz1f8cLe2ZBiapRBf
	 iiKINwJpIswtCP6jPW1/SVOIUFqhiMIOPvxDpHpQPtCqxJBzBKZT9B5QtaoOim5f1nJVy
	 Tq1F0t6+Mwr0pB8QC5xt17Z/tsNNHN2qqEGxdjGV25OBOFEEcQ7zEbL6jOsYGlnI8mPBx
	 rf4rOcm8gv+5FHT/KaPs6fbrRYXOJGZaD1ZXhBJMXDmRZ/77pdO84F8NXre7YVWHTlCPs
	 ADReM8vXlGeYvBqcuUjTCHNlDUxVLVemqkV5AeSdA+lGXPC9y8bvD/Rb2S97jejwgLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y88apjvk;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0475B606A337
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 06:29:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0475B606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y88apjvk
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-389c0b3ede3so97845eec.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 22:29:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798007376; x=1798612176; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=l2shKqtDAaf8L/ZzTvirtYzIPedAe061BWGCcFx4p0I=;
        b=Y88apjvkxPnEmU2eSD3Wscf4YaO8x15BIS9XIWCdKe1zrc2CEOl00aqZIi2qC5yTLI
         WLXMYlCwfgJjsp9f+Q/YHFBJKP95R6W5aCdTFoDR2epTLtn4KZdn+8ff7kHPLjAz4OKC
         OR76bseZEUA5dvUhRvK41qNPlDrT4GVl/MA2ouKYYw1sLbrI6JjxPLqty9JCczCyvwLR
         A3MT2v15W4Vxmo4nCr7PZD1hhPt+UDTWss7QOBrqubaIMSon0Ppc+7ufGIZCzTdVn3gN
         ssRqQnuePl6G1J+/1BlFLIRp5R0A7v9y3bhuAdAUlAZfvcfkZSPpEmmJyDlBSqtdcRC0
         9KVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798007376; x=1798612176;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=l2shKqtDAaf8L/ZzTvirtYzIPedAe061BWGCcFx4p0I=;
        b=rO3ydyaJEWT155rNr6sju+PYOrOoc+Jvc3+krsxEdj29xEouLKmAzgnafPw/a2AY8I
         v0w3HAk6JfVfW8VA+s54PMxBTNCcxICDQ49+m8GKoIk6AJj1yaOJC2P4z1SRTo1ZwpIj
         FtU00uoWU4KNXaFsOtf2pV/+RgLMSPVev/syIMQ/liCDftL32X/JIx1R4FU1tBK8UPka
         BSCnSat6trhUxbMcDiFA7BZCsrU77NrGuS/J0APzuynpkdpuUPQTx5qQxo0gqWhjKwvw
         eugcBynqAFsohk6BHRLp+VSj5c6Ar45CrD5Da4rlYRxajutwdiD0yUxEwkq9wiQHYKJZ
         TXyg==
X-Forwarded-Encrypted: i=1; AL+hErGGs93IRG2ObVg2mgKPIaJ2GqxoUoPRcv54QLM2BYLjs3abnwRA0Lbp/li3VChf1J0c5BtaujQQ0Zz3Wpc=@vger.kernel.org
X-Gm-Message-State: AB4q+uF38Umh/DVTqQXQlUcqQv6N7JXXhZ269DojNehKXPX6sX5V16rz
	CRQ2DvFmAqxBE8HXMJQsgxOtNZ4C2pQ6L02DNlDQbWA91q9EcC6nPuXF
X-Gm-Gg: AZFdTZfdYo0XTbReaa38f5LxCPdpooTFcq5cg9OWlCRD8jaUwSNH3NcfPdnO9ZQ6DQO
	nIN2uIpT/cbxlJ+Mrhu03DJiVzpLJ3+O+xXaLTUVDT9s5gnvlmI0nTbeP+u/QcErUnG86t6rG8k
	bh+1qjgd+4iRvEWQVWmhMaiVV1q8AL31yNKog+MRPGdLHJYtVJcWfSPqIAXNEBqUfFlSG5z54lw
	AOOKp0RFQKVwPGnTOZipk4/yz/yjTD9lF9rzdgrdLSAhLul3LjFOLidTuenQ5m3jGv+cN2eCBl6
	IbfJnJk7incOEaQG1e0gzZjCwrdOaZ1TQylgKfoVPtyhOD70qHY0E3b22EVelkMidWnrR1zhwLw
	WjYs+/4VnMfy91rCO0mQiTYPnpt0hapqkzkWExH+df7/wlU+0ZqOY4eqEnMoPlJWe7RHqqIBp86
	2YcOg7ZxpRaaOF3qyE7IDMRYptwBVu74fWsrRmBYaBHjDjf6o+2naOiC7uOGiCkblpwQBEmvzBR
	kx0gfPX929yKD5JLMtRPZZ6MKtamfa6BpUs80TITQmhX+ZqOBSSXkXCz39aIDjYhSwC4BDuDJtQ
	11X7XbVkZz5ReN04JqPBZjfze736G5WpwtXxrQ1NDxzLzccykCVCX01/xAtVqh+HJKBD28+2vrb
	UwyElqxjklhS3nQ==
X-Received: by 2002:a05:7022:b185:20b0:1b7:721e:ec1d with SMTP id a92af1059eb24-1c9adca511amr5893399c88.0.1798007375748;
        Tue, 22 Dec 2026 22:29:35 -0800 (PST)
Received: from [127.0.1.1] ([49.36.209.147])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm38783016c88.1.2026.12.22.22.29.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:29:35 -0800 (PST)
From: Rahul Kumar Rai <learn.rahul.rai@gmail.com>
Date: Wed, 23 Dec 2026 11:56:42 +0530
Subject: [PATCH] drm/xe/userptr: Wait for the deferred TLB invalidation
 before unmapping
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-userptr-tlb-wait-v1-1-57cd101144d6@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ5AMBBA4avIrE3SFl24ili0DEYEaesnEXdXL
 L/Fexd4ckweyuQCRzt7XuYImSbQDGbuCbmNBiWUlkpluMVgDQ7DZPEwHFBoWwihcyN1BzFbHXV
 8fsuq/u03O1IT3g/c9wMIXfqUdAAAAA==
X-Change-ID: 20261223-userptr-tlb-wait-06b50064a16f
To: Matthew Brost <matthew.brost@intel.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>
Cc: intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Rahul Kumar Rai <learn.rahul.rai@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798007372; l=4530;
 i=learn.rahul.rai@gmail.com; s=20260822; h=from:subject:message-id;
 bh=v4FznM/qRhmipZ3ZxV51kknL54a7v7mJkk3c7BSZjz8=;
 b=RkUNnZZz8g5r+vjqBsO0MTqA6wxGlTopDGkxi8WMK4+lXtMPfsl+HW5205n0rdlhN9lhLmotp
 jD6Z07lbh4jBmfkBbQ0mGhAooZCJ924/88p/YRRxeRz+Q7naS2MwmSX
X-Developer-Key: i=learn.rahul.rai@gmail.com; a=ed25519;
 pk=FKMDyIZj21KmruJbeSaCjxqun1AusvFUl0dM21tRMF4=

In fault mode, xe_vma_userptr_do_inval() lets an invalidation that finds
userptr->finish free defer its TLB wait: it zaps the PTEs, submits the
TLB invalidation into userptr->inval_batch, marks the finish in use and
returns it, and xe_vma_userptr_invalidate_finish() waits for the batch
before unmapping the pages. A concurrent invalidation of the same
userptr that finds the finish in use falls back to
xe_vm_invalidate_vma(), which is meant to be the synchronous path.

That fallback waits for nothing when the finish owner deferred its TLB
wait. xe_vm_invalidate_vma_submit() already set vma->tile_invalidated
for the owner, so xe_pt_zap_ptes() returns false for every tile,
tile_mask stays 0, no TLB invalidation is submitted and the batch wait
returns at once. The fallback then unmaps the pages and invalidate_start
returns without a finish pass, so the notifier core lets its caller free
or migrate the pages while the owner's TLB invalidation may still be in
flight and the GPU may still reach the pages through stale TLB entries:

  invalidation A                    invalidation B, same userptr
  invalidate_start
    finish free: zap PTEs,
    submit TLB inval into
    inval_batch, return &finish
                                    invalidate_start
                                      finish in use: fallback,
                                      xe_vm_invalidate_vma():
                                      nothing to zap, no wait
                                      unmap pages, return NULL
                                    caller frees the pages
  (TLB invalidation in flight)
  invalidate_finish
    wait inval_batch, unmap pages

The interval notifier covers the whole userptr VMA, so two threads
unmapping or discarding different pages of one userptr at the same time
are enough for both invalidations to reach it.

In the fallback, wait for userptr->inval_batch when tlb_inval_submitted
is set, before invalidating and unmapping. The fallback,
xe_vma_userptr_invalidate_finish() and
xe_vma_userptr_complete_tlb_inval() all run with the notifier lock held
for write, so the batch cannot change under the waiter.
xe_tlb_inval_batch_wait() leaves the batch empty, so the owner's later
wait returns at once, and the owner still clears tlb_inval_submitted and
finish_inuse in its finish pass.

The problem was found by reading the code. It has not been reproduced:
no hardware running fault mode VMs was available. A TLA+ model of the
notifier passes for one userptr hit by concurrent invalidations, checked
with the TLC model checker, reaches a state where an invalidation has
returned while the TLB invalidation covering the pages is still in
flight. With this change no such state is reachable for two or three
concurrent invalidations, every invalidation returns, and the
xe_assert()s on finish_inuse and tlb_inval_submitted hold. The change
was built with W=1 and DRM_XE_DEBUG=y on x86_64 and passes
checkpatch.pl --strict. It has not been run.

The issue was found, and the model, this change and this message were
drafted, with the help of AI coding assistants (including Claude Code,
Anthropic).

Fixes: f7093ebf612f ("drm/xe/userptr: Defer Waiting for TLB invalidation to the second pass if possible")
Signed-off-by: Rahul Kumar Rai <learn.rahul.rai@gmail.com>
---
 drivers/gpu/drm/xe/xe_userptr.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_userptr.c b/drivers/gpu/drm/xe/xe_userptr.c
index 39806ca9f54a..f99e90a98578 100644
--- a/drivers/gpu/drm/xe/xe_userptr.c
+++ b/drivers/gpu/drm/xe/xe_userptr.c
@@ -166,6 +166,16 @@ xe_vma_userptr_do_inval(struct xe_vm *vm, struct xe_userptr_vma *uvma, bool is_d
 			XE_WARN_ON(err);
 			return &userptr->finish;
 		}
+		/*
+		 * A concurrent invalidation owns userptr->finish. If it
+		 * deferred its TLB wait, its PTE zap already marked the
+		 * tiles invalidated, so xe_vm_invalidate_vma() below zaps
+		 * nothing and submits no TLB invalidation. Wait for the
+		 * deferred one here, or the pages would be unmapped while
+		 * the GPU may still reach them through stale TLB entries.
+		 */
+		if (userptr->tlb_inval_submitted)
+			xe_tlb_inval_batch_wait(&userptr->inval_batch);
 		err = xe_vm_invalidate_vma(vma);
 		XE_WARN_ON(err);
 	}

---
base-commit: 98209c0af1b6728dbf0f9092b0c970016ad9faaf
change-id: 20261223-userptr-tlb-wait-06b50064a16f

Best regards,
--  
Rahul Kumar Rai <learn.rahul.rai@gmail.com>

