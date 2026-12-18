Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797616776;
	b=i33P0TSyx1dXch63DLRJZRDfZawi1lq793Kh22q2MunFINRLcCwLNvo0E5yXdZfkmgdl
	 1HjXqQhvL9LijQUKfWCIuHwyUj8oDCSwKRNWGkLMRPzIdn3lUn/FQA/SV+QirMgoFOcpy
	 VoalEdgjHfN7c53L0xqMQtZcrgUCRwyLZemapzBYva85+kp+igciKj5U/MHiI3efYKGa9
	 0os7o78bff06CxSo/m8PgpyWPfRjMlPjy6JXImAbtbS0h/iRAxb6oaAA7T04E8DpLlXPz
	 LNvx3K7lOBpjnV4OUsakIU02gj/QCIEsnh09arHmjg6wfZq8iFuS6qPCYzshFN0EPeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616776;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Zoho-Virus-Status:X-Zoho-AV-Stamp;
	bh=86b5RZa1KJ8S4CBnBE69WTOYbLtUHVnYN21jKA/4xrY=;
	b=b2r1hqT7NRJw+rHKfAKmFKFwGKbLOmNm+TT7IDa+bsIEo/P5geT9NjC+NH7tMxEDclBE
	 oIosHcbWP3Dc2kFU7OLvsYGexdtXtu0hIgkaepNFJmGpO+2KU04U7cG09uESGtPm2RnOX
	 Je7x9y1T4Qbs46ci/3kcVt4pBGa94m5HoF1h2gR1ZamntMWNaeodgM9m/Ghgcd0V8h8j8
	 bk3ZKREyjY+u0KoxoEYQH3Ml4DTsxmWiwn6e1YkvtlHWCTJt0RrvNK28RoJXj2+/CA2Xa
	 NTR1LvqRQJ8aNH3oFPURiNQ7uG8wmk9t9hhAGiAevPbYVzqAZ9LyO68nQ50khHYzG5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=h490OwPH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
Received: from sender5-op-o14.zoho.com (sender5-op-o14.zoho.com [165.173.182.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59E5E606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:59:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59E5E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=h490OwPH
ARC-Seal: i=1; a=rsa-sha256; t=1797616765; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=X9g0YWTNuSF7rBHwaIwvUPPkgN5JL/C/5v6SGIVzYxe4JLtSvm634lCXKObBwBznYme/4IvbgGMqspH05cncp8CmlfodiPu5dbFdCBcXu/BCU6L16FDsgLDFiL6quv01+G66tEHjjhR01ja1NcC6ovQ4DxkcD/WvIj41at3gqwY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797616765; h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=86b5RZa1KJ8S4CBnBE69WTOYbLtUHVnYN21jKA/4xrY=; 
	b=du7nke5gz1enO77ZZYjMm2H4od9hislwTnRBEC6NwXjK/SxmnnaNKpsGLiYGqJ1fogfpueXLbtDPDv25FQeQFftWgx+yfM60Z/+D7AI5abPVwdBvtfVaw9/8V2v1yrcqCybfnDbJhVMsDIvh+sVn+sns9cZmUAH35F+coeQxzRM=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=adrian.larumbe@collabora.com;
	dmarc=pass header.from=<adrian.larumbe@collabora.com>
DKIM-Signature: a=rsa-sha256; b=h490OwPHJnoiNwbaJFIUkIR9tg2wuVsMZ9yANXhKGUeiXxj6LfTBibodTFX4MLXM+D3TEmwOj6Tr10ImBsUFyqhLo5PEd+uBAYKqfvkDGwv/zeINmILkH8abriFEQQRiJNHVDIno0nw7Y8EUOp+YzWDJYk6bMlY8mgJCWyE2On4=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=86b5RZa1KJ8S4CBnBE69WTOYbLtUHVnYN21jKA/4xrY=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797616764030517.0126325761851;
	Fri, 18 Dec 2026 09:59:24 -0800 (PST)
Date: Fri, 18 Dec 2026 17:59:20 +0000
From: =?utf-8?Q?Adri=C3=A1n?= Larumbe <adrian.larumbe@collabora.com>
To: Dracen W <dracen1111@gmail.com>
Cc: Boris Brezillon <boris.brezillon@collabora.com>, 
	Steven Price <steven.price@arm.com>, Rob Herring <robh@kernel.org>, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 0/2] drm/panfrost: add SUBMIT2 ioctl with timeline
 syncobj support
Message-ID: <ayV0Dk3Q_ziB0xOx@sobremesa>
References: <20261216052702.79263-1-dracen1111@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261216052702.79263-1-dracen1111@gmail.com>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/297.605.65

Hi Dracen, thanks for the patches.

I'm unable to review them at the moment because I've no time left until early
next year, but I'll make a point of reading through them as soon as I'm
back from the winter break.

In the meantime, like Boris pointed out, you could have a look at the work
I'm doing at present which is a superset of your proposal:

https://gitlab.freedesktop.org/larumbe/mesa/-/commits/pangu-kmod-backend
https://gitlab.freedesktop.org/larumbe/drm-misc/-/commits/panfrost-vmbind-heaps

Kind Regards,
Adrian

On 16.12.2026 13:27, Dracen W wrote:
> Panfrost's existing DRM_IOCTL_PANFROST_SUBMIT interface only takes an
> array of binary wait syncobj handles and a single binary out_sync
> handle, so userspace cannot submit jobs with 64-bit timeline syncobj
> wait or signal points directly.  As a result, panfrost has remained
> without DRIVER_SYNCOBJ_TIMELINE and Mesa panvk on JM GPUs (arch < 10)
> currently masks out VK_SYNC_FEATURE_TIMELINE and emulates timeline
> semaphores in userspace, while Wayland explicit sync
> (wp_linux_drm_syncobj_v1) also benefits from native kernel timeline
> syncobj support.
> 
> This RFC proposes a minimal, incremental DRM_IOCTL_PANFROST_SUBMIT2
> UAPI modeled after drm/panthor's extensible sync_op design:
> 
> - Patch 1 factors out BO lookup (panfrost_lookup_bos()) and job
>   allocation/initialization (panfrost_job_create()) from
>   panfrost_ioctl_submit() with no functional change to legacy SUBMIT.
> - Patch 2 adds DRM_IOCTL_PANFROST_SUBMIT2 (0x0e), struct
>   drm_panfrost_sync_op (16 bytes, stride-extensible via
>   copy_struct_from_user()), and struct drm_panfrost_submit2 (48 bytes,
>   reusing panfrost 1.5's jm_ctx_handle), unwraps container wait fences
>   via dma_fence_unwrap_for_each() to preserve drm_sched deduplication
>   and pipelining, pre-allocates dma_fence_chain nodes before
>   panfrost_job_push(), bumps driver minor 1.7 -> 1.8, and advertises
>   DRIVER_SYNCOBJ_TIMELINE.
> 
> Relationship to the 2021 batch-submit series & RFC questions
> ------------------------------------------------------------
> 
> This builds on the motivation of Boris Brezillon's earlier 2021 series
> [1], where submit queues (4/7) have since been superseded upstream by
> panfrost 1.5's JM_CTX_{CREATE,DESTROY} ioctls.  Rather than bundling
> multiple large UAPI changes at once, this RFC intentionally keeps the
> scope focused on timeline syncobj submission while keeping the struct
> extensible (sync_op_stride + reserved flags).
> 
> Before sending a non-RFC v1, feedback on two UAPI questions would be
> very welcome:
> 
> 1. Is a minimal single-job SUBMIT2 ioctl (reusing jm_ctx_handle and
>    panfrost's existing BO handle list) preferred for JM panfrost, or
>    would maintainers prefer per-BO access flags (READ / WRITE /
>    NO_IMPLICIT_SYNC) and/or multi-job batching folded into SUBMIT2 so
>    we do not need another submit ioctl later?
> 2. Is bumping minor 1.7 -> 1.8 and gating Mesa panvk native timeline
>    support on driver version >= 1.8 the preferred discovery mechanism?
>    (Note: if another pending series claims 1.8 first, this can rebase
>    to 1.9.)
> 
> Userspace (Mesa panvk)
> ----------------------
> 
> Companion Draft Mesa MR (2 patches: drm-uapi sync + panvk/jm SUBMIT2
> and threaded QueueWaitIdle support, preserving legacy SUBMIT on
> kernels < 1.8):
>   https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/47491
>   Branch: https://gitlab.freedesktop.org/Dracen-W/mesa (main)
> 
> Testing
> -------
> 
> Tested on Xiaomi Redmi Note 9 (merlinx, MT6768, Mali-G52 r1 MC2 /
> Bifrost v7), Arch Linux ARM aarch64, Linux 7.4 (base verified
> byte-for-byte identical to current drm-misc-next):
> 
> - Standalone DRM_IOCTL_PANFROST_SUBMIT2 UAPI test: 30/30 passed
>   (driver 1.8, DRM_CAP_SYNCOBJ_TIMELINE == 1, 16 negative validation
>   cases covering EINVAL/E2BIG/EFAULT/ENOENT, and 7 hardware Bifrost v7
>   NULL job submissions covering stride=32 forward-compat, duplicate/
>   out-of-order signal dedup, timeline chaining, and HW DONE status).
> - Standalone Vulkan 1.2 timeline test on debugoptimized panvk
>   (assertions enabled): 11/11 passed, including wait-before-signal
>   triggering VK_QUEUE_SUBMIT_MODE_THREADED + vkQueueWaitIdle(), 0-job
>   multi-wait merge + point-0 skip, mixed binary+timeline+fence,
>   VkEvent trailing empty cmdbuf, and 50-iteration stress loop.
> - Wayland explicit sync rendering (vkcube, vkmark, 1080x1080 fifo,
>   glmark2) verified SUBMIT2 (0x4030644e) + SYNCOBJ_TIMELINE_* active
>   via strace with zero dmesg errors; unpatched Arch vulkan-panfrost
>   26.3.2 verified backward-compatible on the 1.8 kernel.
> 
> Note: Patches were prepared with AI assistance and manually audited
> and hardware-tested on Mali-G52.
> 
> [1] https://lore.kernel.org/all/20210701091224.3209803-1-boris.brezillon@collabora.com/
> 
> Dracen W (2):
>   drm/panfrost: factor out BO lookup and job creation helpers
>   drm/panfrost: add SUBMIT2 ioctl and advertise DRIVER_SYNCOBJ_TIMELINE
> 
>  drivers/gpu/drm/panfrost/panfrost_drv.c | 461 +++++++++++++++++++++---
>  include/uapi/drm/panfrost_drm.h         |  98 +++++
>  2 files changed, 514 insertions(+), 45 deletions(-)
> 
> -- 
> 2.54.0 (Apple Git-157)
