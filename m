Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796376454;
	b=dfxkdtO1M+dFSBnUNp0p93uTlFO1JcVrtehRe03zR3r+J+XseGjELviSsAfYWzkxEdT0
	 YVb2PsOrwJtfPZwAaQ04Mihz1ocw4dPWjUBlOAW9AkhzYPg3HWEwD2vyrBtMadDq3am+q
	 e6kW5ip+zK4pHO5x5PBl+2K5II03fICd0ZXoTPjSOFmIYFxzoeqEYKv3rXYu2mXenqZZx
	 9lRGQ3H5VNQdu4hNLxGcMRmxxCSpQhc3cybb9gWBrsnAFi95phqoIHrAKmjKxBJiULITz
	 wytzX5pQrLiRN34jnMRBUl9v7c8FovBByaiSm0PBL+nITHchUBCLcX6HrjLPG/TJ1xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376454;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=vRStuMcttz03h53UlbhaVz+4gKVlI5Si5RMZa2/gTDA=;
	b=R8BTm4XTnpt4tJgYo/zwFdyFogTNoq6Hu2eWkbzuT0xZfYArwE2QzX7nfpRARngKKj6c
	 L9ScQEEF4mz62zzBvKoYXcLCwFVsqJ/Y75gqwUg+OYj4LlYWaBOx0to8glIloQ3CKKXIL
	 490PCLJHCLu2XX5hI887mfa5YrMZkNqNiw8cQiRqTL51KRvHQCfHntEIhD/zyd1GU6s9V
	 UdOZgM79iIXCYi4CohejLuLfutzS9EynBYaTovK2ZWh6rbM2yJYk1rIRClkjpgxlJz5xL
	 elf3vtCiRdJsdGHQrGuIC/Dor4yNHpm07uIGtUMfTqwWfvQq/di4BOKCnvFvo7Uj1vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GCrCauhm;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="TDjK5/Ds";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 760F9606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 09:27:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 760F9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GCrCauhm;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=TDjK5/Ds
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796376452;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=vRStuMcttz03h53UlbhaVz+4gKVlI5Si5RMZa2/gTDA=;
	b=GCrCauhmvFVzqA5i2/ZyhdP6z+qz0XBaI4jwPy17gQOyyV+0Ds+XBPlw7xevdNE7WARoBn
	8siocgurUcnmagKUObrg7LedstdVpPKL0K0GgKViE08MuqdGB1hDP2hjZboSGYhQE96A/5
	2pUFI3cJ5D7xpNOYLiAZQMEO2Qa0hcU=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-518-S50ec8gMPgm5_PoycMAtPw-1; Fri, 4 Dec 2026 09:27:30 +0000
X-MC-Unique: S50ec8gMPgm5_PoycMAtPw-1
X-Mimecast-MFC-AGG-ID: S50ec8gMPgm5_PoycMAtPw_1796376449
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4a204ac318aso3393825e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 01:27:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796376449; x=1796981249; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vRStuMcttz03h53UlbhaVz+4gKVlI5Si5RMZa2/gTDA=;
        b=TDjK5/DsaH5NExaZGkTJzica2En2jhnhufcghSXUrJwN2r7vQB53J80WLfCtrN+Mmx
         Ahmmry09KnS6ffSNsYmypbSAM4gt/K83le2ho+9Zbmat8zYgCYVX6oWcyOFE6mFp2ELy
         MPyZn4mxwj06/RrS976ZPOCOIXAi7ifV+XfxB/N1yo8btXJe4/QLAAlm7RHhywsZbAGK
         sILotQXTDmXbRifJzZaFJMHTGk5Oj/Npov2PabaNd9JiFK6SCvh1DeIgrwVi+OvdlDaE
         lGmOIFYlN4pBYC6JOBSudjKuTHo5NWYXdEcMSmpx01q+i8Nv0NWFPEUWbQhaChi7Mdpy
         gfBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796376449; x=1796981249;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vRStuMcttz03h53UlbhaVz+4gKVlI5Si5RMZa2/gTDA=;
        b=1zwDr4+WHJmp7CESkKUkLGTHWT4wekg8+irC5KMwoBXpYEvCZ5sv5H1iLMA7d9O4XB
         Q6NyCHv94T6hFCO7VsmnXHihn9xUI1N7zIJe3L78EzHDJ0YKEeQ0dlXTaDvTOCvZy1ME
         G+aRVZvu3bZzurgsXyjJcuGp2ZkoEt8tx6qoe8zbcZHzrHFzzlIXGa2b3gihPsE31bIU
         sWAQpskLtNImjaMmWR2tS74DdrBSh739pBxYh31oOlxDSd7qHgsfOyNEDBO2qSjkv5Eo
         EjYD/XcqmfKUDWdepMr/+8j8gAbZFdHgakTtnMQD8vmORrBh0yn/STrgGYwSGzMvJEgw
         Z5gg==
X-Gm-Message-State: APuU4Z+hgRiax4QQALH6WmJvRaXghBhVWuMqAUXLe/mVH0h78/8dsWnG
	pQl+FujusOwWzbg9hfLOYpKtxI2AqbxRXDK5N7zTV/3TwmL/IvlQFdyXkPbJtT/2wfG1aKSgTko
	AQe4aTCtXHa/y4N+lS79XOcRQsAShuwj13v5T9saB8UuW5qDDJvmw6d7cNjIcvRTe9A==
X-Gm-Gg: AZFdTZdICwQ0R/MtdWYKl7wHYhhVDyD/o+s7Y1izOEk0OOZhg7Z9C5pWXVX9lGKYV9H
	S+cpy5/ybaGfEFLDeN7N9Fce9qr/KqX6/12Iosq6VQ8Nm0y9tNEWPV1y9n7s/I7OLvXSfvzdR4x
	Hf7DwaEjEN5A8RTLFjSwx/E8pb8XTz8wP1tM4AG5vIy+Wm4jK9N18BPhu8yx2MVE9f/gsE7a0gb
	hAUY3svwahZl9D05XMtKlfp7vWqbLwlOffZOVuC8fUTdZs4G8qc4UOVrZ9kRy1+DIdcDj4sLA8y
	2k2RVzGjTKI0oQi0gz9sEBu+0LOZs/SbqdLWh5uQ5iO4Sq+LGkRtQEcL2/+XZDDwwKsozKrot54
	XIo9aOK+e//tujHQPGM5T6Z1NJO1wvJk6OCZuUKZaVw==
X-Received: by 2002:a05:600c:500f:b0:4ba:59fa:510e with SMTP id 5b1f17b1804b1-4bbeb8edbd7mr22990305e9.23.1796376448692;
        Fri, 04 Dec 2026 01:27:28 -0800 (PST)
X-Received: by 2002:a05:600c:500f:b0:4ba:59fa:510e with SMTP id 5b1f17b1804b1-4bbeb8edbd7mr22989625e9.23.1796376448073;
        Fri, 04 Dec 2026 01:27:28 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:153a:4c00:6468:7acf:febf:a046])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea09a089sm77125055e9.1.2026.12.04.01.27.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:27:27 -0800 (PST)
Date: Fri, 4 Dec 2026 04:27:25 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Alex Williamson <alex@shazbot.org>
Cc: linux-kernel@vger.kernel.org, kvm@vger.kernel.org
Subject: Re: [PATCH v3] vfio/pci: expose ACPI _ROM through a device region
Message-ID: <20261204041456-mutt-send-email-mst@kernel.org>
References: <147be6bed8795824d27429a8c717e2d1d08ad89f.1796307888.git.mst@redhat.com>
 <20261203145709.29c06f89@shazbot.org>
 <20261203173520-mutt-send-email-mst@kernel.org>
 <20261203190309.153e2b7f@shazbot.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203190309.153e2b7f@shazbot.org>

On Thu, Dec 03, 2026 at 07:03:09PM -0700, Alex Williamson wrote:
> On Thu, 3 Dec 2026 18:06:34 -0500
> "Michael S. Tsirkin" <mst@redhat.com> wrote:
> 
> > On Thu, Dec 03, 2026 at 02:57:09PM -0700, Alex Williamson wrote:
> > > On Thu, 3 Dec 2026 09:35:01 -0500
> > > "Michael S. Tsirkin" <mst@redhat.com> wrote:  
> > > > +void vfio_pci_register_acpi_rom(struct vfio_pci_core_device *vdev)
> > > > +{
> > > > +	acpi_handle handle = ACPI_HANDLE(&vdev->pdev->dev);
> > > > +	union acpi_object args[] = {
> > > > +		{ .integer = { .type = ACPI_TYPE_INTEGER } },
> > > > +		{ .integer = { .type = ACPI_TYPE_INTEGER, .value = SZ_4K } },
> > > > +	};
> > > > +	struct acpi_object_list params = { ARRAY_SIZE(args), args };
> > > > +	size_t size = 0, capacity = 0;
> > > > +	void *rom = NULL;
> > > > +	acpi_handle method;
> > > > +	int ret = -EIO;
> > > > +
> > > > +	if (!handle || ACPI_FAILURE(acpi_get_handle(handle, "_ROM", &method)))
> > > > +		return;
> > > > +
> > > > +	/*
> > > > +	 * Some firmware requires 4 KiB-aligned requests. Snapshot the image
> > > > +	 * at open so reads never invoke AML and the size and contents agree.
> > > > +	 */  
> > > 
> > > Can you cite some firmware that has this requirement?  I don't want to
> > > come back to this in the future without an example of firmware that
> > > imposes this requirement.  
> > 
> > Yes, it's in nouveau history:
> > 
> > In 2012 Ben Skeggs changed the initial ACPI ROM header probe
> > from _ROM(0, 3) to _ROM(0, 4096) for firmware compatibility.
> > 
> > https://github.com/torvalds/linux/commit/d1626a965141
> 
> Let's cite the history in the comment then.
> 
> > > That alone also doesn't feel like it justifies allocating up to 16MB of
> > > kernel memory and holding it for the whole user session.  
> > 
> > 16M of virtually contiguos memory a problem?
> > 
> > Well I started with reading exactly what userspace requested.  I then
> > got a comment that userspace reading byte by byte will invoke 4K ACPI
> > calls per page. So now I am caching it all.  It is simple, at least.
> 
> I think this was sashiko's comment on v1, where every call to
> vfio_pci_bar_rw() performed a brute force read of the full _ROM image
> to reevaluate the length.  The example it provided was a user simply
> trying to read a 128KB ROM image with 4-byte accesses would trigger the
> sizing loop 32,768 times.  Extrapolating, each loop would make 32 _ROM
> calls, plus another for the access itself, results in over a million
> _ROM calls.
> 
> We can actually strategically size the ROM with just a few _ROM reads,
> cache that size, then perform one _ROM access for each of those 4-byte
> accesses.  That's a one time sizing and 33x fewer _ROM calls to read
> the full image.  That 33x scales linearly with the ROM size.  This is
> what my v1 reply demonstrated.
> 
> 16MB of kernel memory, that isn't even using GFP_KERNEL_ACCOUNT, that
> is rarely accessed, and doesn't even have a userspace that uses it yet,
> does seem excessive, IMO.
> 
> > >  We can
> > > perform reads with 4K alignment and return short reads to get the user
> > > onto the alignment we require.
> > > 
> > > Sashiko notes a couple issues, particularly in this method of sizing
> > > the ROM.  Why shouldn't we walk the ROM image chain read through _ROM
> > > to determine the size, save only that size in the init phase, then do
> > > aligned reads (if necessary), on demand as the user accesses?  
> > 
> > I don't mind, but didn't you worry about malformed firmware earlier?
> > Something about firmware burners?
> 
> It's the same algorithm that pci_get_rom_size() uses on ROM BARs.  On
> the PCI side the extent is bounded by the ROM BAR resource size, so
> we'd need some pragmatic limit to replace that.  A short read or error
> walking the image chain should fail and generate a pci_info().  Probably
> also a good idea to test reading the last byte of the image chain.

I actually have a fairly simple idea. How about we just declare
that the size value is unavailable for this region? Set it to 0.
Let's have userspace walk the PCIR chain. QEMU already knows the format.
Drastically less kernel code.  I'll post v4 with this idea.



> The burners issue was that some users update device firmware from the
> VM, so the previously proposed fall through (v2) could result in
> presenting an inconsistent view of the ROM BAR.  Maybe the ROM BAR,
> maybe the _ROM.  This isn't an issue with the separate device specific
> region, especially where the ROM image isn't provided by the device
> itself.  It becomes a userspace problem not to repeat the fall-through
> trap.
> 
> > > Aside from the alignment, and the device specific region proposed here,
> > > I basically proposed those mechanics in
> > > https://lore.kernel.org/all/20261015112719.20d08b4c@shazbot.org/  
> > 
> > You actually complained about "letting the user so easily
> > monopolize the ACPI interpreter lock". If we invoke ACPI
> > in response to userspace system calls we do exactly that.
> > Confused.
> 
> I believe that was my reiteration of the sashiko finding above, where I
> replied with the example code that does both the strategic and cached
> sizing, and on-demand _ROM calls for user access.
> 
> I have waffled in my own thinking whether to use cached or on-demand
> access, but I think a few points skew in the direction of on-demand:
> 
>  - _ROM methods likely only exist for onboard devices
>  - The known use cases are laptops
>  - Laptops are often memory constrained
>  - Laptops are rarely multi-tenant VM hosts
> 
> Additionally, with the device specific region we can define our own
> access semantics and deprecate mechanisms that don't work.  We could
> even define a read-once semantic if we needed to, versus being governed
> by the PCI spec for the ROM access semantics.  Thanks,
> 
> Alex
