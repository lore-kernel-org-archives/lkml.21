Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429303;
	b=phJ9UCZnJrN2Rc40oWMqYaNseUriAy/FA3RGLkejPonRBS+yQ5gj/LzgIC+9UgpOnFgR
	 xG38rz+6PWtHFzM5ZnskP0ZFqKaZJ1odphCAiRR5AIMjIJ5LC19OIoFdg37EwgC82tMpQ
	 CVS/GHWxsi2MHL81oU1kA2m5hXrUSIhxRwoo0OWbGC5W6WleD8xuWLSJPjFzbppH8ZcT9
	 SkrB1gQpWAx2FRJdmIC8McMZEINR0ym22qqElt31g8vVOEe02uNKIiqsgHXib/bnq/AN5
	 UY+EO55aOKZzvgle5aaYgUqlNhEclY4JhxzcEqVO+fbdYr9EsmjwszWmwnQ2KH10inA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429303;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=d9hTINNlAWatUw0pyRcYq2n/98iI+ioDFdCyi/DyW5s=;
	b=GL5/UmR6pO3hRopMISc1yC1xb/zLVYb/W4CVVlrjnDjfvkgNdTSjZevJYSuRNQ2Lx3Cg
	 6jfBfna0q0UnbtoM1JU4vDhTq+DRlIYdpXZM7GS4a0yPEDtCNIQlBj3ADgQzZMe1nF+C5
	 N0z17jIY8a8/KNRv5IuZCaa2XvSvOaPXQUyZfeZxCgpO4BnMsq4Ti0t11GNqDYkpvfgKV
	 u8Sn2fuy8BzpuwFmmmVUYom3eRYzhnineI+DcOGk49hFUDvggFbZeV5gDBkDTMtYcdAlS
	 39okbYK8JMnVfNBCDjIf02mUiWZZtxwF9erckDXWnFeqARNaUPWHzcusfSHoJYQB/Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N9a03LIp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1544606A320;
	Wed, 16 Dec 2026 13:55:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N9a03LIp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F238A1F00936;
	Wed, 16 Dec 2026 13:55:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797429303;
	bh=d9hTINNlAWatUw0pyRcYq2n/98iI+ioDFdCyi/DyW5s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=N9a03LIplu7/vjAjdHRn1A65b5yHfs4q9gTGW2529skB8jSgRsec7A7NbgVo0+1dn
	 fK6gjujAL3awux5nR5zo7bRTwaPA73hETOkWRBAlkT/fyrZVwFj5n7kvsTRhauex6o
	 8B9TqC2KWJoLUNxAcstSyukHGbODSflMVx03B9d73eEgGUvyaTKht2A5d7GZpEQhR+
	 rN4jQG8SRDor/P+pQVfFvBk97Qtay9LS6fKNE++Q4uRfq1Y+G5s/+OFztKaYnYn3r5
	 EWUCQRDrigcz9z7RETQqx376IZdkEo9HJYO7PM1hRu4fsh84n2YIxnrsz/8u2GsnwX
	 RGSVAOMIIFqOQ==
Date: Wed, 16 Dec 2026 13:54:58 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, David Hildenbrand <david@kernel.org>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, Linux Next Mailing List <linux-next@vger.kernel.org>, 
	Pasha Tatashin <tatashin@kernel.org>, Vlastimil Babka <vbabka@kernel.org>
Subject: Re: linux-next: manual merge of the liveupdate tree with the mm tree
Message-ID: <ayKYIc6p_bS0EPDK@gremlin>
References: <ayKWIoSwHzjlJlrn@sirena.org.uk>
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
In-Reply-To: <ayKWIoSwHzjlJlrn@sirena.org.uk>

On Wed, Dec 16, 2026 at 01:46:10PM +0000, Mark Brown wrote:
> Hi all,
>
> Today's linux-next merge of the liveupdate tree got a conflict in:
>
>   MAINTAINERS
>
> between commit:
>
>   af35ee2075c18 ("MAINTAINERS: remove inactive KHO reviewer")
>
> from the mm tree and commit:
>
>   a7177cc5af244 ("MAINTAINERS: update mailing list for live update")
>
> from the liveupdate tree.
>
> I fixed it up (see below) and can carry the fix as necessary. This
> is now fixed as far as linux-next is concerned, but any non trivial
> conflicts should be mentioned to your upstream maintainer when your tree
> is submitted for merging.  You may also want to consider cooperating
> with the maintainer of the conflicting tree to minimise any particularly
> complex conflicts.

LGTM, thanks!

>
> diff --cc MAINTAINERS
> index 637b99be9848d,bbd8d7748bd75..0000000000000
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@@ -14608,10 -14430,8 +14608,11 @@@ M:	Pasha Tatashin <tatashin@kernel.org
>   M:	Pratyush Yadav <pratyush@kernel.org>
>   L:	kexec@lists.infradead.org
>   S:	Maintained
> + C:	irc://irc.oftc.net/liveupdate
>   T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
>  +F:	Documentation/ABI/obsolete/sysfs-kernel-kexec-kdump
>  +F:	Documentation/ABI/testing/sysfs-kernel-kexec-kdump
>  +F:	Documentation/ABI/testing/sysfs-kernel-vmcoreinfo
>   F:	Documentation/admin-guide/kdump/
>   F:	fs/proc/vmcore.c
>   F:	include/linux/crash_core.h
> @@@ -14971,11 -14792,13 +14977,12 @@@ F:	tools/testing/selftests/kexec
>
>   KEXEC HANDOVER (KHO)
>   M:	Mike Rapoport <rppt@kernel.org>
> - M:	Pasha Tatashin <pasha.tatashin@soleen.com>
> + M:	Pasha Tatashin <tatashin@kernel.org>
>   M:	Pratyush Yadav <pratyush@kernel.org>
> - L:	kexec@lists.infradead.org
>  -R:	Alexander Graf <graf@amazon.com>
> + L:	liveupdate@lists.linux.dev
>   L:	linux-mm@kvack.org
>   S:	Maintained
> + C:	irc://irc.oftc.net/liveupdate
>   T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
>   F:	Documentation/admin-guide/mm/kho.rst
>   F:	Documentation/core-api/kho/*



--
Cheers, Lorenzo
