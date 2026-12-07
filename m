Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667104;
	b=YxnBgTp0TXRT4rTC0VhSKHUW945j3PcvKWClVaqgIWIIwv0XLtTUzxg7yprEe/xgLgJK
	 8xIA9TVRIjEHRT+bLL+nBjl8JDcvjm0SZwFA9rS/CLCkayBFCIHjCRDrg+6tmXaZW0Xs6
	 9wRSMW0P7291yeIcmogCxe1k7cmlSFK9PUn/zGYe/T6Y84kUjrbETW/FiQSZfALfs8cil
	 roOR+2nxRkzvXdG4kxT7qL5u9N+ks5FQ2AgmMc0l0zm3IjnnYKPa90mjWncP3SlI6kfmY
	 w19wg3l+rad93bS88NyifP3GjpIJ1RDkdd997SM7KN/4QajMZN66f/j8kgCZW/i7sIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667104;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=+g8f3ISBEgtUiBdXc1H8B0WNYS3O5U+MQjQDMVl1qt8=;
	b=w8ySwBuHm4XvIPxgyZ6xBPk/+JjXj/edgXq/vsZ+zrzAQuVFLwcTjc8jRbkUFFvFINVF
	 px9bSPPFaGFBLZcC6bfEAlAhJXPbEQ9pfDPq1FkzNC/qVUD79JjIecIGiukLdL1Nog+sc
	 AHSFC1h3ct4d5fT3pbEK+/nwySwy66/ThIw5w7YdzNWVoiqoH3+mp/6HE3H03rSux5k8p
	 gzmCxouzpOdkj06dmBHNJFBCkoUPXl6aFPUl611rmvrr+vU9At2d4elasCZt5BpP7h7qO
	 PPc2b5/51Du5EPsoqOk0uEZqQ+38p+s9htflEan9EyciUvY9mO3VmLKd6ckYx50oEpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PXs5Ui0o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E0B2606A335
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:11:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PXs5Ui0o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF8711F00A10;
	Mon,  7 Dec 2026 18:11:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796667104;
	bh=+g8f3ISBEgtUiBdXc1H8B0WNYS3O5U+MQjQDMVl1qt8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=PXs5Ui0oipjUjI/1G5TbLi/f8k11q961274/WHwy/ps9wkmKqAXPvTteaZ1bJmp9t
	 GTSfLwu+eo39HSbA1+SMKOGgJXsjjyphCPlgMregxFDACdDb9kKoGj8fZqNjzGgN0U
	 B5u0lY1QjySIdkpBf87p1jq1qapEfwiRDwSA7s5ZBfZAkqIdiSfi6UmPWyDfyVhuKw
	 pypnEBIvjdbFL6lbhCuVONTS0GEQPlOU4WOLpTqTCz9T33GsT8dLz8xE2cf9pN8TgY
	 7HfZmXnyzA0QHTzkCnf84pi5LphsH2DISdrTto9gCmZu+uXRnT/UtfsztZxmxkXZN5
	 oM/QWNvHjXQIA==
From: David Hildenbrand <david@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, Hengyu Liang <hengyul@cs.unc.edu>
Cc: Baoquan He <baoquan.he@linux.dev>, Jason Gunthorpe <jgg@ziepe.ca>, 
 John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261207171526.1621748-1-hengyul@cs.unc.edu>
References: <20261207171526.1621748-1-hengyul@cs.unc.edu>
Subject: Re: [PATCH v2] mm/gup: fault in ranges that start at address 0
Message-Id: <179666710155.4440.11261215664580771482.b4-ty@b4>
Date: Mon, 07 Dec 2026 19:11:41 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0

On Mon, 07 Dec 2026 12:15:26 -0500, Hengyu Liang wrote:
> Commit a7797e74bd39 ("mm/gup: clean up codes in fault_in_xxx()
> functions") made the loops of fault_in_readable(), fault_in_writeable()
> and fault_in_safe_writeable() stop when the current address is 0, to
> detect an overflow.
> 
> However, the loops then do not run at all for a range that starts at
> address 0, and the functions report that nothing was faulted in. As of
> now, a write() from a buffer at address 0 fails with EFAULT when the
> page is mapped but not present yet. Mapping address 0 is uncommon today,
> and usually only root can do it, because of vm.mmap_min_addr.
> 
> [...]

Applied, thanks!

tree: mm/core.git
branch: gup-7.5.misc

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[1/1] mm/gup: fault in ranges that start at address 0
      https://git.kernel.org/mm/core/c/af050ef4

-- 
Cheers,

David

