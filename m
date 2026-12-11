Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989343;
	b=hA1UlV0F0gVpbbFPgIVJIgHEUxLzrJWqjyfXGDw9+nxjW3O5yhohPfzp2gOFt6LtG7nq
	 CQA7LfJg3tueVs7ssBfSIe3hO9RSl+nJSEROIa5yJchvAYs04rpZWyvKy1HFB4unFwnRb
	 iP2DYiu7ITm92ki9xcqllcmc+el2MpsxfffIaZQOOrFpyHrQIqUAgz0+af5Wu1mYlSO25
	 8RKT8302HoMWYZm4tLYaozbxeLHl2ksiozPBGrIHLp/LW4HcRThcmGatVFPp/5i9o+lBy
	 EsPrtDbv6TKdY+ckzAuZ3Jug9Pf9S6FyxMhjcDUhnUkuAOK6nxaij9MBg0gavPFN6nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989343;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=x+m3CAdKJLDQJaLQbyh+K/7y/Sa6QUeX5jUqcVAmc5E=;
	b=3hElK7jsH23b+vXtJLlibBT/8hik8m4MKg5vm6+qsrTTDRLMROb57SO+TvpjYue4lTnS
	 rPsDLN0JznPFZIEBBy5/PscnG7xcDWM5tRp2Tu5blq0QbVZl34x0Ln8HHnYL3+Kh7yaSt
	 qHt01XpmCkVxI0zb+3Js59SUs53AE7G6ecPQAsRedSGN32nrDlO9Xz5YMkFykM3BgCkj4
	 QKOvKMHkRUkm/dHDie8lCqPrjbW42Rw7jl+HKx2tMgKW37yy/X6csFXn/1x5b4DXDC1XK
	 cokibj+br/ktHc2eyC3Is6sUzQW+sIgP3S6xwAyG7K4jg6goIYCDOFiaKrPzO51BA6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RZDZ0WnH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76C56606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:42:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RZDZ0WnH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5ECD71F0092B;
	Fri, 11 Dec 2026 11:42:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796989343;
	bh=x+m3CAdKJLDQJaLQbyh+K/7y/Sa6QUeX5jUqcVAmc5E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RZDZ0WnHpjxxGrNAEkBUBkL3Z9qWBUMZrOWPwsNRLVprG4Yndy4GzCktRjytCLhRw
	 gct5i70H52+0ZZflv615SfaClcW0hq3HWG1P5qe34SJ7U+lQVwpiek2SYiZayIJ/sQ
	 7pZSIZcYQ7INkuNNv+FOXVVsFdE4iNkFTpGL6gsi33H8fPaNaYs/HkcgWrcBPEiN4u
	 4xc4ZDX3RxndtiMktrANQJV1Dj42EfuzN+toui+MeB2aSMzturBdNWXPnBcCsHZcu0
	 E1o7RioHITy3nClMmEiaUAs7hAECSRvWFfeTgDBsTq/oGfvo54zQN9jmKGXiMnE1Ju
	 CxHdbVzNsfr8A==
Date: Fri, 11 Dec 2026 12:42:19 +0100
From: Thorsten Blum <blum@kernel.org>
To: Rosen Penev <rosenp@gmail.com>
Cc: linuxppc-dev@lists.ozlabs.org, open list <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] macintosh: macio_asic: fix macio_add_one_device()
 kernel-doc
Message-ID: <axvhm9HUXIvQF4_5@kernel.org>
References: <20261004234025.524281-1-rosenp@gmail.com>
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
In-Reply-To: <20261004234025.524281-1-rosenp@gmail.com>

On Sun, Oct 04, 2026 at 04:40:25PM -0700, Rosen Penev wrote:
> The kernel-doc comment for macio_add_one_device() does not describe
> @parent and @parent_res or the return value, and describes @in_bay as
> a flag although it is the media-bay device the new device sits in.
> 
> Document the missing parameters and the return value, and correct the
> @in_bay description.
> 
> Assisted-by: LLM
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---
>  drivers/macintosh/macio_asic.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)

Reviewed-by: Thorsten Blum <blum@kernel.org>

If applied, the earlier version of this patch can be marked as
superseded in Patchwork:

https://lore.kernel.org/r/20260528202710.136904-1-rosenp@gmail.com
