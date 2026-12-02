Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796227257;
	b=QEgGZUzmIdWc+nHR2NlzkacB1w7yDPgYu9UXS1yQO3a+/fT6tJRQL5t16C0MmKgYs0mY
	 zbeDYB6PHJZTnOui9oSfiPoLR/LPViRt6hY3/fqwwHII21S4wVeLdOl7ozIk/3MQEIFFg
	 V/LOpag5vaaBSggzMGtW0ToI7Dac/FVy4l0wIhxGWrm2Zr8UMFjlc71xlJteFxFDuXeY2
	 eeIWT4sDYzdb64wJeNIgWfPBUiIKEly1h0pxXOi5iI0YIKXOODLw5Z4oXPtFnufwNahQG
	 t8ZW1dbHLu5ZmstKs0DMJuUWJolmS6YGL88RhlW8JgDgd+zCB1kK8ejJisrCgydGuxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227257;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+ZFqmf1VF5I59AlWFtjy5thzvMVoy0ntZIz9nTAJus8=;
	b=RVrjheW5wkDqmf23TWQuINqeSQ6tND7ippTPYAVniArnfyMa7MA52A+W6X0AQ/ePHiyH
	 IKxid5gWMZxx4btq5E5uQh34kxviLWqWk/tPIFrFAqaN7G0gGFz991ddybmSkRS3VStZv
	 6zxHyxnfCA6PjFk7gO109xpVNanmDACffkeIIJ7FLpSWWo+MH8sWST0D2+otPIVazFHFm
	 WSpaPESFyGJ+kujN0X9Qm3qmOWVRMRVkYQNdnowiH+chFZkIv0kzZIpwDyqDh0jm7l8NG
	 B2+bdOGWYW35/jK3i0bzvuecLtk/xebwtJTepF04dGtUGXpATKs0fDtQVZWQ/NP+IYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TO3WNnue;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C2A4606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:00:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TO3WNnue
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 968741F00893;
	Wed,  2 Dec 2026 16:00:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796227257;
	bh=+ZFqmf1VF5I59AlWFtjy5thzvMVoy0ntZIz9nTAJus8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TO3WNnuebQwBjUZTrEwEnYpYr58mcrdLry5GtJe33qvWwFCCv1Wjdpm2ZA4x4El/t
	 O8nd3VTFp+FVjEWJ9ggqrQBvXakOl549HXWP4K3lRpOvaUHrzBYJr+HoXW/ZnMY4Wv
	 5j2+mS2azpbreFHBdf9T9xxp1/PXA/oa9c00lHlGaw6RkCve4XRwC1KQcAuWYkKv3+
	 uswBu+qbtYq1cQXtskXE3hTnTmVSFEx3k3pRgS7DNjnTaCMrhAcxef2WcWZuGlMHjL
	 7jofc7BcdSL1D3T8MOVsrhGfQFREjii9LzSaXhiR2QTo+I+eJUIlBrZwkTz2vQ2SGw
	 aTEm301apEARg==
Date: Wed, 2 Dec 2026 18:00:51 +0200
From: Mike Rapoport <rppt@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org,
	linux-mm@kvack.org, Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH] mm/secretmem: disable memfd_secret() if secretmem_init()
 fails
Message-ID: <axBAs1J30yJf3zI3@kernel.org>
References: <20261202113847.1412019-1-rppt@kernel.org>
 <c5a883ed-5d8c-4fad-a911-4c09b1a70acb@kernel.org>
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
In-Reply-To: <c5a883ed-5d8c-4fad-a911-4c09b1a70acb@kernel.org>

On Wed, Dec 02, 2026 at 01:44:34PM +0100, David Hildenbrand (Arm) wrote:
> On 12/2/26 12:38, Mike Rapoport wrote:
> > From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
> > 
> > If kern_mount() fails in secretmem_init(), secretmem_mnt holds an error
> > pointer, but secretmem_enable remains set. A later memfd_secret() call
> > then dereferences secretmem_mnt in secretmem_file_create() and oopses.
> > 
> > At fs_initcall time kern_mount() of a pseudo filesystem realistically
> > fails only when a memory allocation fails, so this is unlikely to happen
> > in practice.
> > 
> > Clear secretmem_enable when kern_mount() fails, so that memfd_secret()
> > returns -ENOSYS as if secretmem was disabled.
> > 
> > Reported-by: Sashiko <sashiko-bot@kernel.org>
> > Closes: https://sashiko.dev/bug/linux-ad411cd2-f343-445a-b61d-9fb3eb712762
> > Fixes: 4eb5bbde3ccb ("mm: fix dereferencing possible ERR_PTR")
> > Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
> > ---
> 
> Unlikely to happen, so I guess no need for stable.

Indeed
 
> Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
> 
> -- 
> Cheers,
> 
> David

-- 
Sincerely yours,
Mike.
