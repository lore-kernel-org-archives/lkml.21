Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796599406;
	b=kvGr3S8YjafnuTi8f58rgR94BH4lIOJ1Ibj3cb1k+ptth6EtHL/CDiQJXO0b4L/y3L1h
	 l5Uqu4O8gzk60CLE+haXpYCSG3UyqoDUMc4c40JZp4xjhyixpSTtxvwl6rmextxTCOofB
	 EVfVZJxAO1Pk9ESsQR49aNirr5NUBEJmRyY5ZTZJgiJOQLoJ2PCQ57+43FIV4a8D/wQ0M
	 Qqm4Ji0L/WQMvc/cGtFsdzL/Z5i8R7DlSnisVOApwzbwK976UU+U58GJlhgSGxkwJMylp
	 gVe5NeJsksDzBSMXf9DovoVbErW0dwD71IEsLWoqKm4iQMzn2yNV/UF2PTNzcG1vGCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599406;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+ttOrehitPLY8UUG3ZvVhoDZiP3aXr3IwPEsPEGoNhI=;
	b=HQCU42U2tMg1V1bTWXhYhi7px2hamEH4WZ8Fg2kOmlqYBHwmc0W6DWziQII8Y6STFvgB
	 LwcGnfzbCHWZ9Xb/5KQOBdbBL7TXdiLUSHMrXiqX14YgO+G5MCqlYl+5IwFXTzBiTp218
	 XGKK1Trx7hUQVxYuiMxufgFVz/jK3xO3H0Y64AnPCdu5bpT2HLK6pkNjgFI/KkmEOjryU
	 ps9tcqYC94FuknR0xylD3z4w2KcV79CvMeNIPF3Hj4mBVq656m6qKF7LXMm53139f512Q
	 ya5BWKO8KTtc12gsZjSAs+bhhzEDQ/dG/eSMFD26WLIaVdqZbJKxU2dFNA665muEuQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HQ+3Nq8e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92C9A606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 23:23:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HQ+3Nq8e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 096861F0092B;
	Sun,  6 Dec 2026 23:23:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796599406;
	bh=+ttOrehitPLY8UUG3ZvVhoDZiP3aXr3IwPEsPEGoNhI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HQ+3Nq8eh2SVBxpkDEL0D0iYpM87kYW5bf/TU4IEUjc0Zh3P2XZrJRV0Be0K+Tte8
	 PwMzIXNGCK1zw9B50d8flr1q3RdZnyFFWG7EGR0RMUrmDO2lHHpl5gXEoFDT4zu5UY
	 BtKhYlARMhgLdftO5z+vVH9YCye24FI8Th4zJ98k=
Date: Mon, 7 Dec 2026 08:23:21 +0900
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: yihany5@illinois.edu
Cc: Parthiban Veerasooran <parthiban.veerasooran@microchip.com>,
	Christian Gromm <christian.gromm@microchip.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] most: configfs: reject link names that do not fit in
 mdev_link->name
Message-ID: <2026120732-rockslide-rectangle-d4bd@gregkh>
References: <20261206-kbug-l964-most-common-make-item-v1-1-5a5cc6d167c1@illinois.edu>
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
In-Reply-To: <20261206-kbug-l964-most-common-make-item-v1-1-5a5cc6d167c1@illinois.edu>

On Sun, Dec 06, 2026 at 04:40:40PM -0600, Yihan Yang via B4 Relay wrote:
> From: Yihan Yang <yihany5@illinois.edu>
> 
> most_common_make_item() and most_snd_grp_make_item() copy the name of
> the new configfs directory into mdev_link->name with strcpy(). The
> field is MAX_STRING_SIZE (80) bytes, but the name comes from mkdir(2)
> in configfs and can be up to NAME_MAX (255) bytes. Nothing checks its
> length before the copy.
> 
> A name of 80 characters or more therefore writes past name[] into the
> device and channel fields that follow it in the same object, and a
> name of 240 characters or more also into comp. With
> CONFIG_FORTIFY_SOURCE the copy is caught and the kernel BUG()s:
> 
>   strcpy: detected buffer overflow: 201 byte write of buffer size 80
>   kernel BUG at lib/string_helpers.c:1044!
>   Call Trace:
>    __fortify_panic
>    most_common_make_item
>    configfs_mkdir
>    vfs_mkdir
> 
> Without it, the overflow goes unnoticed: in most_common_make_item()
> the component name set just before the copy can be overwritten, and
> in both callbacks the name stored for the link runs on into the
> device field.
> 
> Reject such names with -ENAMETOOLONG before allocating anything, and
> use strscpy() for the copy.

Why not just bump up the string size to match the size that could be
passed to it instead of attempting to add truncation logic?

thanks,

greg k-h
