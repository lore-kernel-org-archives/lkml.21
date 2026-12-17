Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515057;
	b=OmXGwUaPD1dp/2z22HhaRyNTg8znUmXLY/f7GscYFP7pbaiqmCrGFmvxqrn7yytnz5u5
	 hSl3e7Otg76xv34kUZSXH4p9S+7dkiA5TvjnH3cAfNN0wCc1ANx272iy45RycPXnF3Msv
	 QRnektng+e0gk17XlVRFQ4GAKwqILKOHiM9Go5w2cp5j2STX7UhAjJhHtT+qkI66coTEy
	 5x2wkxLHgf1NiuyfGLXME/FVeewnvGD1VtAeRHVBwFBm3DJJ6oaQCeVhXcqL05RbSW2qQ
	 SmAFrlEu+YL9v9N3TAFyxRrDtucK+IPC5+YYvEglAan16tX1GEMUNJa1MqGKTksb7Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515057;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=jtN2Az5F1bZ8MFiT7ooPVFCtfYFL7iWKuOE9C0a9V5s=;
	b=wHtXeBvmDPc1rVfaAjWwSyJo7aNNMM9mFhLSL904khpdRLgjFpmuLCoUdkjq694/l+nz
	 0iaChvv4I90Q8DNqBc+WGo204GCAOeb3xhXj/bHjGpoI0wE0LzjaDKbIdx/shsxO3oJIS
	 kJoVEDH0fcAjJPcOICoG7itYemuM7JeHEtCD+qz2L7uWw5f2V51E3JuySDbvmQgI1ZABE
	 RHWTAxZEykoOtu6XR0VolyAKbuFB2CkloNPoP9SSznIp63REN/+O5X9prVn4PqIrkXP/I
	 yjpqXJIUBa3ZTR3ue2tZ+/I/s6ww+sEbMCtYQMvdngL7QjwbAWCGZMZJ3Lg/uW8kYnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G+DBTRs1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70ED7606A31D;
	Thu, 17 Dec 2026 13:44:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G+DBTRs1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3BD31F00936;
	Thu, 17 Dec 2026 13:44:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797515057;
	bh=jtN2Az5F1bZ8MFiT7ooPVFCtfYFL7iWKuOE9C0a9V5s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=G+DBTRs1VYFlFuoaqOS7p5NLCtZErTJz8KIl4alEDQ6oZgr0SIgoxJ56CayEA/6+i
	 xgTOCkxjhw9ayzDFc2xwWKndx9Fx6biHX2R78FjrgDZaUHQJMF3gkiE+L4BrTYd225
	 d9zNvmdLt8eJ1qNJEvBBshnGLpPUEjkzMfTysSfXLRf9gS64JXrzbctUJaPGagySMo
	 eCVbZ+yRBUV0dZ21FZ/Msfz72jtcC181V/CFxb89nMnP/wR9oQDj/04uz0tJbMqIJ7
	 ePjNltakNMwidK5Wfz8Elq20dJLpWoM6+7snydoYc04hQzDFXi/wigjJ02XHWLbVHO
	 DmgXvrQsx5CnQ==
Date: Thu, 17 Dec 2026 15:44:08 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Mukesh Pilaniya <mpilaniy@redhat.com>, Jonathan Corbet <corbet@lwn.net>,
	Andrew Morton <akpm@linux-foundation.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	Pratyush Yadav <pratyush@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	kexec@lists.infradead.org, kernel-team@meta.com
Subject: Re: [PATCH] mm/memtest: don't overwrite KHO preserved memory
Message-ID: <ayPnKKOKxFps9886@kernel.org>
References: <c703bd46244910a2af6dda58277c4bb101204103.1796785170.git.chris@chrisdown.name>
 <17071821-3202-4010-9e69-11786b35192e@redhat.com>
 <axmSHD658nhKrC8r@chrisdown.name>
 <6ec93cc3-c6a0-42b1-9e01-23526ee7e13a@redhat.com>
 <axxK87BxpolmhEgv@chrisdown.name>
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
In-Reply-To: <axxK87BxpolmhEgv@chrisdown.name>

On Fri, Dec 11, 2026 at 02:11:47PM -0500, Chris Down wrote:
> Hi Mukesh,
> 
> Mukesh Pilaniya writes:
> >I hadn't checked your other patch at the time. Feel free to use
> >Reviewed-by: Mukesh Pilaniya <mpilaniy@redhat.com>
> 
> Thanks for the review!
> 
> We may also want to hold to see what people think about my other patch [0].
> It makes for_each_free_mem_range() only walk memory that memblock itself
> can allocate, so it fixes this for everything that uses the walk rather
> than only for memtest, and then memtest.c doesn't need to know about KHO at
> all.
> 
> If we go that way then this patch isn't needed, so I think it should wait
> until Mike has said which way to go.
>
> The two do behave differently for users, but not in a way that matters too
> much: with this patch memtest= is skipped on a KHO boot and with the other
> it still runs, but it only tests the KHO bootmem.

I don't think it makes sense to memtest KHO bootmem, but OTOH a KHO
condition in early_memtest goes against David's preferences.

I like the idea to have a free memory iterator that walks the same regions
as memblock uses for allocation, but I wasn't happy with the proposed
implementation [1].

Let's revisit it next year :)

And I think there are other related issues that we need to solve so that we
won't be piling fixes on fixes on fixes.

- cma_declare_contiguous_multi() is quite a hack and we need to deal with
  it so that we could abstract hugetlb_cma allocations similarly to how
  Pratyush abstracted "normal" hugetlb.

- It's not entirely clear what calc_nr_kernel_pages() should count. The
  only user of the counters it sets is alloc_large_system_hash() that's
  supposed to scale the large hashes according to system capacity. But that
  capacity does not take into account things like hugetlb or ZONE_MOVABLE
  that could significantly reduce the amount of memory available to the
  kernel. I'm looking into cleanups in that area and will post something
  after the merge window. This might eliminate memblock scan from
  calc_nr_kernel_pages() or whatever it becomes.

[1] https://lore.kernel.org/all/ax6gvorystz9ohV6@kernel.org/
 
> Thanks!
> 
> Chris
> 
> [0]: https://lore.kernel.org/r/21a9ce57421b8b8ed1989300da1bfce6cdecd994.1796965745.git.chris@chrisdown.name

-- 
Sincerely yours,
Mike.
