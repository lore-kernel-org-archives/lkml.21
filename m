Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351693;
	b=i7iDQqRNSenZpoFTdJ8OFUYWjVt1vL7JxXbWUSxmY5WH4RUtSIsWc67bEj20FuIUkzyM
	 DKDHIkbvTpGv36P57JpClqAyLvaf8Sf4bM37l1WQD5TFI0Ji+CeX7t/U0rveJIWqefxN6
	 5kqqhW/yhNJWES1chy70GiZs7imFpkfkMe8JDjx4PBvL2+BPn8/HlpM/yQUP1dsTyV02G
	 Fx2JKRNRQyBYmLgKGygQvoDdRmAQmuS76nyjOQppNsxIus2z6g3Bsfw8nCbqoIPcrVJR2
	 elz7X/QswJVcXvLTTFXx3Xhu3nuYYPUm183DcELHK4b7RquE2xmUGUYLPwALohGNkdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351693;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:Organization:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=8osGFXnG7ZP/2QJM+3S/ftGtNoVss9GptNw1wTp5KUM=;
	b=MqedGjYBA15MLWAXg2/HzDAWPAVSVkwyN6k6cc2rFpfSKjOzNBgCWY36DIcHT7+3VCly
	 Uwt4q6tVkJHPB7fyBgazi77g/6KLBo6eOwzLreN+fWyTbwNpYUx563ZQjUHelIsrxWCpP
	 t57jXYQn9mgAYZnff04YIa8XJUiZAcB2CO1elpeHsKSz6R+fzzvtsn/Q0sv/wSeleiizO
	 Szfzv9iDiaZjnUTlnZS1+byUcjKEb2yPLCITGXULySxMlQeqNE5fLTAdN9SOA2c4RS8FK
	 gho5v0D2OPuxHmxKUdlGt8ipiyKOtflew28pzi++yVqLcsD+I+y04q60mAUWMs6YIPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b="kLkmzW/r";
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1EAB606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:21:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1EAB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=kLkmzW/r
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797351691;
	bh=Ad2/rj9KSj/9PTrW0TYX2ZTc8mKdMUXYPxregy/cYU8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=kLkmzW/rTcBh3Utf+7/gREvNlTC/sG0IOQMClJZgkwbGKVoH1iqmYedAA4ZwzR8BK
	 bONGZ4jGAaidB8+h82fRXnlvbERlmzu8PKP5YSiw125TD8NQNv8nO4SbO1DtxGHe4z
	 ZXT1TiQ1mS4umrogUpxgofvbC8FFkhsB0KOyziXhcEjGDIqEx6kWbLusye0stC2js3
	 gIJF9Oc7IGHI1Zc/IkCEkzaHajWK3ha7CRxewG424gs8OFMFfMdYTCxWJoIPKL4KIm
	 aFAu4nZ25relOyMUS4a59d4Om0icICmzc+h7ja4d2WVpzru054hMzHwDDSEuDd1JHk
	 KYnCw8wEQBwpA==
Received: from fedora-25.home (unknown [100.64.0.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bbrezillon)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 9759F17E0183;
	Tue, 15 Dec 2026 17:21:30 +0100 (CET)
Date: Tue, 15 Dec 2026 17:21:18 +0100
From: Boris Brezillon <boris.brezillon@collabora.com>
To: Liviu Dudau <liviu.dudau@arm.com>
Cc: Steven Price <steven.price@arm.com>, Akash Goel <akash.goel@arm.com>,
 Karunika Choo <karunika.choo@arm.com>, Lukas Zapolskas
 <lukas.zapolskas@arm.com>, Chris Diamand <chris.diamand@arm.com>, Daniel
 Almeida <daniel.almeida@collabora.com>, Alice Ryhl <aliceryhl@google.com>,
 Laura Nao <laura.nao@collabora.com>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/panthor: Ignore FAULT_ADDRESS on SHAREABILITY and
 CACHEABILITY faults.
Message-ID: <20261215172118.5801079e@fedora-25.home>
In-Reply-To: <ayFC1hTIvK95FsR4@e142607>
References: <20261211174144.259762-1-liviu.dudau@arm.com>
	<20261214100118.5c33295d@fedora-25.home>
	<ayFC1hTIvK95FsR4@e142607>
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

On Tue, 15 Dec 2026 13:38:30 +0000
Liviu Dudau <liviu.dudau@arm.com> wrote:

> On Mon, Dec 14, 2026 at 10:01:18AM +0100, Boris Brezillon wrote:
> > Hi Liviu,
> > 
> > On Fri, 11 Dec 2026 17:41:44 +0000
> > Liviu Dudau <liviu.dudau@arm.com> wrote:
> >   
> > > On GPUs before v15 the FAULT_ADDRESS information reported when
> > > a SHAREABILITY or CACHEABILITY fault occurs is corrupted and
> > > should not be trusted. Zero the value before printing it.
> > > 
> > > Related to CVE-2025-14818.  
> > 
> > Here it says the physical address is disclosed, and the spec seems to
> > confirm that, so it's not really a corruption, more something we don't
> > want to expose through kernel logs.
> >   
> > > 
> > > Signed-off-by: Liviu Dudau <liviu.dudau@arm.com>  
> > 
> > We should probably have a Fixes tag here.
> >   
> > > ---
> > >  drivers/gpu/drm/panthor/panthor_gpu.c | 10 +++++++++-
> > >  1 file changed, 9 insertions(+), 1 deletion(-)
> > > 
> > > diff --git a/drivers/gpu/drm/panthor/panthor_gpu.c b/drivers/gpu/drm/panthor/panthor_gpu.c
> > > index d5666264c1fe6..7bc272c1b211e 100644
> > > --- a/drivers/gpu/drm/panthor/panthor_gpu.c
> > > +++ b/drivers/gpu/drm/panthor/panthor_gpu.c
> > > @@ -104,9 +104,17 @@ static void panthor_gpu_irq_handler(struct panthor_irq *pirq, u32 status)
> > >  	if (status & GPU_IRQ_FAULT) {
> > >  		u32 fault_status = gpu_read(gpu->iomem, GPU_FAULT_STATUS);
> > >  		u64 address = gpu_read64(gpu->iomem, GPU_FAULT_ADDR);
> > > +		u32 exception_type = fault_status & 0xFF;
> > >  
> > > +		/*
> > > +		 * For GPU_SHAREABILITY_FAULT and GPU_CACHEABILITY_FAULT
> > > +		 * address data is corrupted and cannot be trusted  
> > 
> > It's not so much that they are corrupted, the problem is that this register
> > reflects a physical address instead of a virtual address.
> >   
> > > +		 */
> > > +		if (exception_type == DRM_PANTHOR_EXCEPTION_GPU_SHAREABILITY_FAULT ||
> > > +		    exception_type == DRM_PANTHOR_EXCEPTION_GPU_CACHEABILITY_FAULT)  
> > 
> > Hm, it seems that GPU_BUS_FAULT and SYSTEM_SHAREABILITY_FAULT are also
> > exposing a physical addresses. I'd rather make this an opt-in so we don't
> > have more of these "physical address exposed by mistake" situations:
> > 
> > 		u64 va = 0;
> > 
> > 		...
> > 
> > 		switch (exception_type) {
> > 		case TRANSLATION_FAULT_0..TRANSLATION_FAULT_4:
> > 		case PERMISSION_FAULT_0..PERMISSION_FAULT_3:
> > 		case ACCESS_FLAG_0..ACCESS_FLAG_3:
> > 		case ADDRESS_SIZE_FAULT_IN:
> > 		case ADDRESS_SIZE_FAULT_OUT0..ADDRESS_SIZE_FAULT_OUT3:
> > 		case MEMORY_ATTRIBUTE_FAULT_0..MEMORY_ATTRIBUTE_FAULT_3:  
> 
> BTW, the values that you've listed here are actually only valid for MMU_AS_CONTROL
> and not for GPU_CONTROL and the spec says that the FAULT_ADDRESS is a VA for them.
> 
> I am tempted to change the patch into checking that only the relevant exception
> types (BUS_FAULT, GPU_SHAREABILITY, GPU_CACHEABILITY and SYSTEM_SHAREABILITY)
> are handled here and set the address to zero regardless as we don't want to
> expose the physical address to user space.

Yep that makes sense. I was confusing GPU_FAULT_ADDR and
AS_FAULTADDRESS.
