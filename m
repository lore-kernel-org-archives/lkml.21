Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124898;
	b=VQsZ2327yzobNJmS96acdyTHWiIepfwnpQdChEqT3TAdiMt6ZE+N5v1evJuEldsUVr0S
	 xS7RmzkLgxtkn/C6AJDqfa9+v/8UTqZVNhPXnAFLp1r21+mWQn6Q3pKU2JOsiCKsbmi5W
	 QyHwN/FRb7JjczcX/sjp9oIjWAVevdSvWE6BOOr0CJLWuvAHLnFwApC7r1VH9xIN6szFg
	 oTqQw2s4Ju0IeFFyQOCm4KoXihB4vxbixzqz+MdKCgOF0JGiOB/XkZf4HQmNbftdajNOE
	 kndr7y7/3KxPiA/E0f4L4U0Tk+a9lPmpobtMI/GRWQg3An+/P32uAvONT9wJLmOlqBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124898;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=THjxPHqnNrYj5ltrSaUs1KdZj7wxQSk84cK2YGc+Ve0=;
	b=GIEda8ErOfmW4VsrNmVf4moz0R43uYjCfk4hRFcqQx2QSku+6ZVg5NF61r54YRaPWykQ
	 w62bsPOVyH+5qt8N9mxsE0H4zsxrxfYCRdGyqZCyOumTu9YCBjOiCjKCjnTM3UpejIzHX
	 RgGBLMritf7T4jCQkAPYc1ImoM5IcaHY/u6UFAnFlWeS6a/mw6PQpvp2wxEcrkN+0Qu99
	 8fvfZMuIT5vmc66C0g4fj5N842awiqAu12fIUQtR9ijSl15ihlmLJTa1dE0h2jX2C7QTX
	 Q84aK9LatE+m5nqwIoHwGZ9CYTgkfen+DDm6M1IUFzz5STwdv8ccdQLy7/XwE5AqWqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S+wb3jlw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44A75606A31A;
	Tue,  1 Dec 2026 11:34:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S+wb3jlw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A060C1F00893;
	Tue,  1 Dec 2026 11:34:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796124898;
	bh=THjxPHqnNrYj5ltrSaUs1KdZj7wxQSk84cK2YGc+Ve0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=S+wb3jlwvRGn5g/+C+KsAuy4e2VJcAY5S1muKUdAafhAzXycZdQwsZnwsT4NDxa39
	 1SIWa4hIVvFfy2aNL57Ro9meKE6ZH8ANpKggJ4upM0N7u7Ipu0j0WK/g7/jfGkypKs
	 4k3gegM+zP911LHeCsQY2gEU/VziWxI0pMAyaLMf6n8AOQv1q5+dfQO/T34WnKEZTz
	 0zNS/HvtMcSEES0jWKdjhkanTo2D54StcAisOWH2icDX0+weAdnIriX7YpLlB/u3Or
	 ohFP5GLqzAuFQcgUIYXuBRh8bRoizFIhGW0P59hDF6if2NaiWeccX4bWCn1PmXFPYl
	 3ksXqssr7vZfw==
Date: Tue, 1 Dec 2026 13:34:51 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	"Srivatsa S. Bhat" <srivatsa@csail.mit.edu>
Subject: Re: linux-next: manual merge of the liveupdate tree with the kexec
 tree
Message-ID: <aw6w23rRZ8yGvSb7@kernel.org>
References: <aw29bp0QNi0Tt6x7@sirena.org.uk>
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
In-Reply-To: <aw29bp0QNi0Tt6x7@sirena.org.uk>

On Mon, Nov 30, 2026 at 06:16:14PM +0000, Mark Brown wrote:
> Hi all,
> 
> Today's linux-next merge of the liveupdate tree got a conflict in:
> 
>   MAINTAINERS
> 
> between commit:
> 
>   ee5e175816e01 ("MAINTAINERS: Add missing files to KEXEC and KHO subsystems")
> 
> from the kexec tree and commits:
> 
>   50ae3858fa14e ("kho: use acronym for KHO .c files")
>   419644f1b6e4c ("kho: move kho_{block,radix_tree}.h into include/linux/kho/")
> 
> from the liveupdate tree.
> 
> I fixed it up (see below) and can carry the fix as necessary. This
> is now fixed as far as linux-next is concerned, but any non trivial
> conflicts should be mentioned to your upstream maintainer when your tree
> is submitted for merging.  You may also want to consider cooperating
> with the maintainer of the conflicting tree to minimise any particularly
> complex conflicts.

Oops, sorry about that.

I'll fix it in the trees.

-- 
Sincerely yours,
Mike.
