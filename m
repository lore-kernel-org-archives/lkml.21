Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351577;
	b=USkSiVswbMQ8kGJgSSpqXd4aoCYYzErOCHzVVVujt0byOLM0MCHfrWytU4uRrdu7+U0S
	 Tiu0Ayv58Jl36irRe27rC8tzZMz0jN5GLPOsC44+dwRWO21fs9Owsyz5om/RgQ+uBqmTk
	 ovl2yv9tR26oUNvzp+Tkot3DmDF9xQC/aoFWFT4GC0Q1WQ76RFatrrP9R30GPvkRHtLC/
	 ZOdxmUFGozvEeJH16iDh+e6DmZ15Fdtgk6m+GAKnazOeCDPyZ8+vQvYmN7g5lU/aib/sy
	 TB0yUBvrLYVy1BIRazsbBLh0g3iBaDLPpFPuZz5nbNlKlCB5Mo5kCaWL2PtQqIMszSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351577;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:Organization:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=4lasKalf64FfWl1iNzLdqgiX4N8G5bamvE95JoMXxnk=;
	b=QtdzI5wkLP1em9RojEja3UOJ3iaY27ugXspzMfw3FTPpfz4HD9IMPqQIvnsQAJsPal4A
	 TEzDgnVwOiulQDtITCuUopZa6UR4lgGFg7ON2Wy41No9uYg47Z9kgs+RBYy+Fr5HdcpYW
	 FNay2v8sD51xDhn8cFN80v6rMCFnWHQhDIB9VWEXZPe9o5p9GbujlgfOlOTQ7exOyvGzx
	 mMPtpaQiWsfqU8++hAvjtLr1cKWoMJhE+sFOw8I16cJrtWQSoi9BEObbYiyD0Mhyj9cHD
	 6QDkR/sDJy7n0dVk7XdSjK9u2R00do1NcboiLp3zsszQ53UhzpffYTvm0/kmeUIBACw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=qX+2Nvvd;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D86C9606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:19:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D86C9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=qX+2Nvvd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797351569;
	bh=/1/bQ58sIKevMXfQ7dtqWifvs5htpk5EH7sqg4L/f5Y=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=qX+2NvvdnSZVI9C2HlxoncM8G1RthpmNtLfaDjuMuhhoKuZljW8UK7YS7McyMPdpl
	 UmSnCNPrDfsY5gx4oynuYnA9Pv1AQR1pSBeKFZF7ubFZ2DogbG1grm9Lb7UHU1+83J
	 TZyPPJ8dEcH4eOVN2CyAN3pyu9AYCw/pH22aJR/nJxRkrPjRi++CpmbAhvRemTeRM5
	 7GqHRfab+AatdHnjCzkqZdVHgqc6J70lDYeA+1QCyKHiZW3tPBAzG15qjxhqOHoBwS
	 ULFza6FgUenXJanfJ8FBpYo3KzXt+k0S7MLsh+KDnzZuNSUfZy1nWuuWTbPensbquM
	 l+Lbqd1Fzgaag==
Received: from fedora-25.home (unknown [100.64.0.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bbrezillon)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id F10CB17E05BD;
	Tue, 15 Dec 2026 17:19:28 +0100 (CET)
Date: Tue, 15 Dec 2026 17:19:20 +0100
From: Boris Brezillon <boris.brezillon@collabora.com>
To: Liviu Dudau <liviu.dudau@arm.com>
Cc: Steven Price <steven.price@arm.com>, Akash Goel <akash.goel@arm.com>,
 Karunika Choo <karunika.choo@arm.com>, Lukas Zapolskas
 <lukas.zapolskas@arm.com>, Chris Diamand <chris.diamand@arm.com>, Daniel
 Almeida <daniel.almeida@collabora.com>, Alice Ryhl <aliceryhl@google.com>,
 Laura Nao <laura.nao@collabora.com>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] drm/panthor: Don't disclose the fault physical
 address.
Message-ID: <20261215171920.746a0ccc@fedora-25.home>
In-Reply-To: <20261215153339.509670-1-liviu.dudau@arm.com>
References: <20261215153339.509670-1-liviu.dudau@arm.com>
Organization: Collabora
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 15 Dec 2026 15:33:39 +0000
Liviu Dudau <liviu.dudau@arm.com> wrote:

> GPU_FAULTADDRESS register contains the physical address of
> the instruction that caused a global fault. Printing that
> in the kernel log is a security issue.
> 
> In addition, on GPUs before v15 the information reported when
> a SHAREABILITY or CACHEABILITY fault occurs is corrupted and
> should not be trusted.
> 
> Fix for CVE-2025-14818.
> 
> Fixes: 5cd894e258c4 ("drm/panthor: Add the GPU logical block")
> Signed-off-by: Liviu Dudau <liviu.dudau@arm.com>
> ---
> Changes in v3:
> - Use a switch instead of bit mask, as pointed out by sashiko.
> - Link to v2: https://lore.kernel.org/dri-devel/20261215141602.489845-1-liviu.dudau@arm.com
> 
> Changes in v2:
> - Don't read the address at all, printing it is a security issue anyway

Ah, yeah, I was confusing the trace we have in panthor_mmu.c with this
one. Indeed, there's no good reason for printing the address here.

> - Add a mask with the expected types of faults, print a warning if
>   we see other types.
> - Link to v1: https://lore.kernel.org/dri-devel/20261211174144.259762-1-liviu.dudau@arm.com
> 
> ---
>  drivers/gpu/drm/panthor/panthor_gpu.c | 19 ++++++++++++++-----
>  1 file changed, 14 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/gpu/drm/panthor/panthor_gpu.c b/drivers/gpu/drm/panthor/panthor_gpu.c
> index 2e1b00e86cdea..ea9cb9b53e1e7 100644
> --- a/drivers/gpu/drm/panthor/panthor_gpu.c
> +++ b/drivers/gpu/drm/panthor/panthor_gpu.c
> @@ -102,11 +102,20 @@ static void panthor_gpu_irq_handler(struct panthor_irq *pirq, u32 status)
>  
>  	if (status & GPU_IRQ_FAULT) {
>  		u32 fault_status = gpu_read(gpu->iomem, GPU_FAULT_STATUS);
> -		u64 address = gpu_read64(gpu->iomem, GPU_FAULT_ADDR);
> -
> -		drm_warn(&ptdev->base, "GPU Fault 0x%08x (%s) at 0x%016llx\n",
> -			 fault_status, panthor_exception_name(ptdev, fault_status & 0xFF),
> -			 address);
> +		u32 exception_type = fault_status & 0xFF;
> +
> +		switch (exception_type) {
> +		case DRM_PANTHOR_EXCEPTION_GPU_BUS_FAULT:
> +		case DRM_PANTHOR_EXCEPTION_GPU_CACHEABILITY_FAULT:
> +		case DRM_PANTHOR_EXCEPTION_GPU_SHAREABILITY_FAULT:
> +		case DRM_PANTHOR_EXCEPTION_SYS_SHAREABILITY_FAULT:
> +			drm_warn(&ptdev->base, "GPU Fault 0x%08x (%s)\n",
> +				 fault_status, panthor_exception_name(ptdev, exception_type));
> +			break;
> +		default:
> +			drm_warn(&ptdev->base, "Unexpected GPU Fault 0x%08x (%s)\n",
> +				 fault_status, panthor_exception_name(ptdev, exception_type));

Let's add a break here, for consistency.

Other than that, this is

Reviewed-by: Boris Brezillon <boris.brezillon@collabora.com>

> +		}
>  	}
>  	if (status & GPU_IRQ_PROTM_FAULT)
>  		drm_warn(&ptdev->base, "GPU Fault in protected mode\n");

