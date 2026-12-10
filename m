Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902875;
	b=mBIAQL7jNpsXgtEo8MRi35XdnwecFvD0n+uZVAcpfOrShw2TeJW26II5kA8lt7RNCaP2
	 f3MllDeXGX4Q1KiVeHbR3OSZ0sufCA1/2jX7CfZH51xLYLFQdFP8WADd53WWvc2kRPJV2
	 rAIE6/cPFp1VZIvbKIVj872KvWJDdDvjtXRlOz2w1ytsOvt0it82uxG/pt/8ld5iRnDHU
	 8MF4tAT77ZtxlDSkEW3dVaY83gHFT+4D0YCUO7I1OktODavlnvlTH8R2jQsdq0M/T04ou
	 XhkMATpnryETbjwXbSalgLw+FwHL3DEH5f9sZL/SfQ8c2VHIky+XyOdjjH25jJXPTiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902875;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=JYOs6t88USkYMQcgsmxx+4hHgUD9RBwJDbSr74Gck1A=;
	b=m1HEfNhmy1PpnvtduiVQJd8dDhFsbZP3bReWxtYIaR4TAQDqDrLdwp3SbjMjn/qoC1P6
	 GxEWemgeYcMSrc9/O6nNOi0XQEOtJ7+ETvxYozLToYMZWHHU9HfDywjhbZ9RJz1ksEQ46
	 y/eIALhTTcaS+BeB0llQ0/nz32wfsCKJmOJxGD57XCc2hq+0Nvhu9F4uCdFcsOq+1SvOv
	 04Jbih7lDeq7NT+pOYR3IHnK4hlWSaY9tD12dkZ/XuFAmIcAc1ZmixqTx98OgIjSofDKH
	 Ewz+3MlNqbHVurGlphILUNii77GKaIeHuQs+S+uwtUbAXQrPJuQmjvZYHMf5+K0VRbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cs1HJZfV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34763606A335;
	Thu, 10 Dec 2026 11:41:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cs1HJZfV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1887B1F00A07;
	Thu, 10 Dec 2026 11:41:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796902875;
	bh=JYOs6t88USkYMQcgsmxx+4hHgUD9RBwJDbSr74Gck1A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cs1HJZfVv24HC4jyNkQUKF7rq4feRkFMtZAhWv/dJTAZwHoBTcSkJ3fhAr0WqypJn
	 G8Twd7V1KfTkGXH5eflfLRSP5o4ZAfaOAIUaTRZRpUqZTmTppDKTZzISJ60kM7FmTS
	 uPNQiYZKVnyLWUOE54B/ojZRgYMy8tEQ9a44hloAaFum+FaaI/hwPFNkfxwkSu13Rk
	 QvWPzkytGnlFRC66IKUxvSccgWsLnRWhB2xeL+x/hzqaifg82DxTgkUhq7IKTLWlp5
	 DvQ+dGCQTF2RONf2rGQoesxctvuw8Z8TbUGHCsMP7qodrwPMfOzXqb/nqvbGbp4YMo
	 BI5mf2TWdy8WA==
Date: Thu, 10 Dec 2026 11:41:08 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: david@kernel.org, hughd@google.com, ziy@nvidia.com, liam@infradead.org, 
	nico.pache@linux.dev, ryan.roberts@arm.com, dev.jain@arm.com, baohua@kernel.org, 
	lance.yang@linux.dev, usama.arif@linux.dev, kas@kernel.org, linux-mm@kvack.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm: shmem: don't expose 'deny' and 'force' via the
 kernel command line
Message-ID: <axqN6ZniqCtgcmIL@gremlin>
References: <5cbfef77032c2c5e69ee7b4df68d209c8e4f26c3.1796808953.git.baolin.wang@linux.alibaba.com>
 <axmNiIUpdt0W8bao@gremlin>
 <2ce41558-c8a1-490f-b1ea-fe8aa4901279@linux.alibaba.com>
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
In-Reply-To: <2ce41558-c8a1-490f-b1ea-fe8aa4901279@linux.alibaba.com>

On Thu, Dec 10, 2026 at 01:36:39PM +0800, Baolin Wang wrote:
>
>
> On 12/10/26 1:43 AM, Lorenzo Stoakes (ARM) wrote:
> > On Wed, Dec 09, 2026 at 05:42:41PM +0800, Baolin Wang wrote:
> > > Based on the previous discussion with Lorenzo[1], the 'deny' and 'force'
> > > options are testing-only configurations and shouldn't be exposed via the
> > > shmem kernel command line. Instead, they can only be configured through
> > > the top-level 'shmem_enabled' interface now.
> > >
> > > So drop these debug options from the shmem kernel command line and update
> > > the documentation to make this clear.
> > >
> > > [1] https://lore.kernel.org/all/6e4aae7b-2c71-4109-945c-6481efde3636@linux.alibaba.com/
> > > Suggested-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> > > Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>
> >
> > Thanks :)
> >
> > The clanker points out that this was already all totally broken anyway. So if
> > somebody sets transparent_hugepage_shmem=deny that's parsed in:
> >
> > start_kernel()
> >    -> parse_args()
> >      -> __setup()
> >
> > Which happens before:
> >
> > vfs_caches_init()
> >    -> mnt_init()
> >      -> shmem_init()
> >
> > Which does:
> >
> > 	if (has_transparent_hugepage() && shmem_huge > SHMEM_HUGE_DENY)
> > 		SHMEM_SB(shm_mnt->mnt_sb)->huge = shmem_huge;
> > 	else
> > 		shmem_huge = SHMEM_HUGE_NEVER; /* just in case it was patched */
> >
> > So transparent_hugepage_shmem=deny would just end up as never before. Which is fun :)
> >
> > For force shmem_parse_huge() does:
> >
> > 	if (huge == SHMEM_HUGE_FORCE &&
> > 		huge_shmem_orders_inherit != BIT(HPAGE_PMD_ORDER))
> > 		return -EINVAL;
> >
> > And huge_shmem_orders_inherit is still zero there unless thp_shmem= set it
> > somewhere previously.
>
> Yes, before my patch, 'transparent_hugepage_shmem=force' could not be parsed
> either.
> > I think probably worth mentioning that this was already totally broken here?
>
> Good point. Will metion this.
>
> > But now we have an issue in that transparent_hugepage_shmem=deny previously
> > would set shmem to never, but now it sets it to SHMEM_HUGE_DEFAULT, which could
> > be set to e.g. always if CONFIG_TRANSPARENT_HUGEPAGE_SHMEM_HUGE_ALWAYS is set.
> >
> > I wonder in general whether it's worth having a shmem_parse_huge() failure
> > fallback to 'never' rather than to the default?
>
> Sigh, there is always some contradiction here. Before my patch, parsing
> 'transparent_hugepage_shmem=force' failed and it will fallback to the
> default.

Yeah I know, it's a real pain :) sorry, I really appreciate your change
here, but obviously the kernel makes everything tricky especially when it
comes to THP which is riddled with all sorts of weird legacy stuff...

>
> Moreover, as you said, both 'force' and 'deny' were broken before, so I
> think the semantics of falling back to the default on a parse failure sound
> reasonable.

I think better to go to 'never' AND fail the parse rather than the default
mode.

I think arguably you should set to 'never' on parse fail _in general_
actually. If you can't tell what the user wants, disable seems sensible to
me.

Thanks again for the patch :) I think if you tweak it a bit it's all good.

--
Cheers, Lorenzo
