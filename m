Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795528;
	b=apItbUZsxKSCcjJta9VjkX4u+z2zPUGEegu2/xOaW2gu/KFhnkCneUzE7mE1mpleDtEh
	 Cg16mq3xifWDeL6k+VgbqmLXRSpqJzcWAzZSnUfLrEOkYPUtPefv7bhG7/Z42xPDYCwfI
	 /isJDYBlm08oRGHsmOAO2Hn/lJnzr74ubNNXF1nyPyemgSvF5xljv1vBrP5OjB3D3fiBA
	 aGHDP49cCXpu9Xn1sv9pKnXNv3jrtvj+8ZVd6UcSbaVKhQSsplYPGcL6PUAZGFDqCEnoB
	 PmvWXB9imJG9/xvRJSiJjXWaXiO9lmhpNmhEJ9HZhlGa/+cb08wOTCtSqqyI4ezPE3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795528;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=8t3HRmx81+GXh83OiZ8k01/gDAmAsklxOPE/m2t7KBE=;
	b=1Y/ut/NgR1sj62sGjuRvcZaw3j5AAsZQGe4mpbrnQw54iyypdKHZDGdpLvnKGcu6hVV2
	 rGqYkg8VCx+JnoDflyI951+PLdlFPpUjIxerHh/I2T+lAnMLe+ScJK13QGmwyEQ7VWCQz
	 bN0ucjRg37trOxEJ079zn/U8/bA8iS0SaLEHDHFF9qcWQne2ZPBsAbKHeproxdINrxChh
	 EzULeZ4erjZe6VPvQuOQoeHyZe5saHIgCPRnWps7pq4qiOumBW0nmjSdTs2Cghq+knQF4
	 av+XY89V+uLsUrAkZfwto4D4RumSW+rVi16MG+0bCEpopzBQd8UkJAXKJ0Ccs0+rQsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=jP+muhEN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E68D606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 05:52:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=jP+muhEN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32F651F0092B;
	Wed,  9 Dec 2026 05:52:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796795528;
	bh=8t3HRmx81+GXh83OiZ8k01/gDAmAsklxOPE/m2t7KBE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=jP+muhENhRoqoKLnprmwfE6UCvzqzoGCccRTlr3bxf3SyQo8+r9QQJWhBxmN751y/
	 HQuE2fC5hir82C6aPRLzkLdx/ZjGZX38C61FQFqXaDqG+DO9BSZ4Mhka9MzP3t9NM5
	 z++zWoy2YeGKzSkJ327xfEfxr+ms6SgExXD4PDoI=
Date: Tue, 8 Dec 2026 21:52:07 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Ye Liu <ye.liu@linux.dev>
Cc: Uladzislau Rezki <urezki@gmail.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, Ye Liu <liuye@kylinos.cn>
Subject: Re: [PATCH v2 1/2] mm/vmalloc: drop VM_DMA_COHERENT from
 remap_vmalloc_range_partial
Message-Id: <20261208215207.500a98f5c4faf01ebc7fe395@linux-foundation.org>
In-Reply-To: <13fc687a-5573-4359-8410-1127112787f3@linux.dev>
References: <20261029-vmalloc_remap-v2-0-c4705cbf26c2@linux.dev>
	<20261029-vmalloc_remap-v2-1-c4705cbf26c2@linux.dev>
	<awMMuDowZKcMYc-8@milan>
	<13fc687a-5573-4359-8410-1127112787f3@linux.dev>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, 1 Dec 2026 10:07:04 +0800 Ye Liu <ye.liu@linux.dev> wrote:

> 
> >>
> > I think we should really clarify why а remap_vmalloc_range_partial() should
> > no longer accept VM_DMA_COHERENT mappings, because this change explicitly
> > disallows a previously supported behavior.
> > 
> > Could you please clarify why we should disallow this now?
> > 
> Hi Uladzislau,
> 
> Thanks for the review. Sorry for not making this explicit enough.
> 
> The key point is that "previously accepted by the check" is not the same
> as "previously supported behavior". No in-tree caller passes a
> VM_DMA_COHERENT area to remap_vmalloc_range[_partial](); all 13 callers
> use vmalloc_user()/vmalloc() areas with VM_USERMAP.
> 
> VM_DMA_COHERENT areas come from dma_alloc_coherent() internals and are
> freed via vunmap()/dma_free_coherent(), so they should not enter this
> remapping path at all. The flag was introduced by fe9041c245196 as a
> mechanical translation of ARM's VM_ARM_DMA_CONSISTENT, not as an API
> requirement.
> 
> So this change removes an unused/accidental allowance rather than a
> supported behavior. I can reword the changelog to make that clearer if
> you think it would help.

I pasted this straight into the changelog.  Ulad, is this OK?


From: Ye Liu <liuye@kylinos.cn>
Subject: mm/vmalloc: drop VM_DMA_COHERENT from remap_vmalloc_range_partial
Date: Thu, 29 Oct 2026 17:19:07 +0800

Patch series "mm/vmalloc: harden remap_vmalloc_range_partial against NULL
pages", v2.

remap_vmalloc_range_partial() passes vmalloc_to_page()'s result to
vm_insert_page() unchecked, oopsing via page_folio() if the page is
NULL. The NULL case never happens today because VM_USERMAP areas keep
every page mapped, but that assumption is nowhere checked.

Patch 1 drops VM_DMA_COHERENT from the allow-list -- a dead entry (no
caller maps a DMA-coherent area through this path).

Patch 2 fails the mapping with -EINVAL instead of oopsing if
vmalloc_to_page() ever returns NULL, with a WARN to mark the broken
invariant.

Patch 1 is a behavior change (no in-tree caller affected)
Patch 2 only changes a failure path that cannot be reached today.
The two are independent.


This patch (of 2):

No caller maps a VM_DMA_COHERENT area through this path: such areas
come from dma_alloc_coherent() internals and are freed via vunmap(),
never through remap_vmalloc_range[_partial](); all 13 callers pass
vmalloc_user()/vmalloc()-backed addresses.

The flag was added in commit fe9041c245196 ("vmalloc: lift the arm
flag for coherent mappings to common code") as a mechanical
translation of ARM's VM_ARM_DMA_CONSISTENT.

Drop it so DMA-coherent areas can never enter the path.

The key point is that "previously accepted by the check" is not the same
as "previously supported behavior".  No in-tree caller passes a
VM_DMA_COHERENT area to remap_vmalloc_range[_partial](); all 13 callers
use vmalloc_user()/vmalloc() areas with VM_USERMAP.

VM_DMA_COHERENT areas come from dma_alloc_coherent() internals and are
freed via vunmap()/dma_free_coherent(), so they should not enter this
remapping path at all.  The flag was introduced by fe9041c245196 as a
mechanical translation of ARM's VM_ARM_DMA_CONSISTENT, not as an API
requirement.

So this change removes an unused/accidental allowance rather than a
supported behavior

Link: https://lore.kernel.org/20261029-vmalloc_remap-v2-0-c4705cbf26c2@linux.dev
Link: https://patch.msgid.link/20261029-vmalloc_remap-v2-1-c4705cbf26c2@linux.dev
Signed-off-by: Ye Liu <liuye@kylinos.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Cc: Uladzislau Rezki (Sony) <urezki@gmail.com>

 mm/vmalloc.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/mm/vmalloc.c~mm-vmalloc-drop-vm_dma_coherent-from-remap_vmalloc_range_partial
+++ a/mm/vmalloc.c
@@ -5046,7 +5046,7 @@ int remap_vmalloc_range_partial(struct v
 	if (!area)
 		return -EINVAL;
 
-	if (!(area->flags & (VM_USERMAP | VM_DMA_COHERENT)))
+	if (!(area->flags & VM_USERMAP))
 		return -EINVAL;
 
 	if (check_add_overflow(size, off, &end_index) ||
_

