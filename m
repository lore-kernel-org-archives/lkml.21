Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796770817;
	b=rQQp2Jrk74dEfeC4WqxtyiWwrCJL/HtBWB5STI9hhBqdGmotpoV716dvf9HD2DY7VB7a
	 C87jSPTp3VYGT2WbkyJPW1wZ/p6XktJQTTCtt2uehWLX0WGW+rJnqfvJl9A/0S3CQLPZb
	 t96KjUj/FeVbQ7kR5s2J/fMRiwSbof+lIVlWroXkTeuTmUi/pQGVHqyJdw8JhylynWKS1
	 jdNVkkePm84Ntet84mJJp+5eRt1d9hhu3av00tkuLsCUka5INXwEynL7ftkaWkfG26ofM
	 qGkjiyu8aJ5qBM5aqzjrHOtT9LgpLJWg2EYXIjWZEeILwYepoa1BxoeroffT9yJcnlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796770817;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=YTsO4V9252Z48/PumrfoL6l+b5eW3nhncHKfpstRHuA=;
	b=0vceiqj27XFHURHR7AJaS0okV9B5DyKBNVGgCkqgTot6AS36kZzys2opM77MpbJq+yoK
	 Z4Z5RsZ1tEcnasn2eDUu2DmpXXgMxPep7xGpzpK49TMtSVAEoHCP2Ou0Fwf9xmFBclx9M
	 8dK8CK95Ib64ozZZnx+/jszSugVtMnDQdd8kRpPB9aHXEBQX2hG3gl7ck76EwOkLCOb7j
	 WLSahjoU9MGE0gb2RDr1T+L/cMEIyFXRO7Xev0OoLzLG6i7HPUOfdT3cwtV5O1egbnsqm
	 X3r1EwmrlYXmJJoc7fv7NsupdUmEDeKAXYedvjlpYMrbvzCws+WBeXbSSuaj7K/06JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g0SVIR30;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 0AD27606A32D;
	Tue,  8 Dec 2026 23:00:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g0SVIR30
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id EB7B11F00A07;
	Tue,  8 Dec 2026 23:00:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796770816;
	bh=YTsO4V9252Z48/PumrfoL6l+b5eW3nhncHKfpstRHuA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=g0SVIR30eDnPAbkDvwQuSjWm6vJf3+DVCadPknzboc/do+ztsbGOG4FZGVjEaQMjF
	 DuRNiHPG7Rz887u4xOrh85zcxgIWQKONYu/g9JYZZkSkDO5EosQk02Nd5Uh4IDOTvc
	 jgEQcZmbUA01eQkT05aAzEuOKNyv//kjABJVtbzS0n/i4RKhGcNeX/WD/wbRQQOejW
	 ne1fWCXY7sWhHHTdj9pwyZS4e+ninfU4I5jZ2e+z3BfhRKT/nuWI8rz5K3Y4NUJeDh
	 zWmz2T3qQc+qErBwdXDmBJ3ZzZyJSbdYe+ArXBPdhKjcYhKGmIwmjcloEdJSf1wUsP
	 Cz9VK7ZNkaHEw==
Date: Wed, 9 Dec 2026 01:00:12 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: Christian Brauner <brauner@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: Re: linux-next: manual merge of the tpmdd-keys tree with the
 vfs-brauner tree
Message-ID: <axiL_AruMXTsPcjz@kernel.org>
References: <axgOhllFmMLhPlyz@sirena.org.uk>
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
In-Reply-To: <axgOhllFmMLhPlyz@sirena.org.uk>

On Tue, Dec 08, 2026 at 02:04:54PM +0000, Mark Brown wrote:
> Hi all,
> 
> Today's linux-next merge of the tpmdd-keys tree got a conflict in:
> 
>   Documentation/core-api/index.rst
> 
> between commits:
> 
>   d6d5b8979e5d3 ("netfs: Remove folio_queue")
>   ca90a27f2d942 ("iov_iter: Add an API document for the bvecq structure")
> 
> from the vfs-brauner tree and commit:
> 
>   f2ca43e063d16 ("lib: Remove assoc_array")
> 
> from the tpmdd-keys tree.
> 
> I fixed it up (see below) and can carry the fix as necessary. This
> is now fixed as far as linux-next is concerned, but any non trivial
> conflicts should be mentioned to your upstream maintainer when your tree
> is submitted for merging.  You may also want to consider cooperating
> with the maintainer of the conflicting tree to minimise any particularly
> complex conflicts.
> 
> diff --cc Documentation/core-api/index.rst
> index bfc2f1afc2851,d56c60663b0c4..0000000000000
> --- a/Documentation/core-api/index.rst
> +++ b/Documentation/core-api/index.rst
> @@@ -38,8 -38,7 +38,7 @@@ Library functionality that is used thro
>      kobject
>      kref
>      cleanup
> -    assoc_array
>  -   folio_queue
>  +   bvecq
>      xarray
>      maple_tree
>      idr


Lemme check this, will be right back...

Br, Jarkko
