Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467056;
	b=iQIOH48IxALBwT58mN47xtg0b4Ph92QMfgE9WSOK4ThuL3aIgMskx09LD/kD35m0bxNv
	 P7NnFE3ptjXnUDU5GlMVZvBnVzLJUOmTcs4vl6QYM6SlCWJP1lgeKY8X/03lKm02Tqkkx
	 8MRAOZZtL5kUDIQ1W320LoP0qngmfmssxW939VJvP0WbytcJqOboa9+avsPgyqAurUcih
	 0tqVmdJUKa6NBruCdzSe2+SWfx7f4At+cAaXIV54QNPfCHGHiIbqEdASZOwn21A48CAPS
	 hdbKy1SDpGY4xVGq68RvO2qGJOlk5IYf0XhgZ3TIsVC8lTyv46NHfd66/iDpsawIdZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467056;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qUHI68Gbbv4V7nnSqa9a0+3CzkebSd1Kpln/O1GwCOo=;
	b=dXAEDS7g2RjXvhiN77JaYMDFrt7G+OeCfQTpxByYSAshMrUNFBugFHsnYLU2WIVIpEFS
	 cwA2NogsZw/HE7o0viN4Sw67bszqLMXejGqErajZcGwBuxjvwCaPgw0s6VkIJIBzQ0BW3
	 6MzcwBn4CE4bBJMzBc/hCbhsWSDf26HUGbn2iOUyKNDzagfG8/d0H3RGos0ajlRSHoPrt
	 xMTwRJjwsdlHrxAVfAtjD+Adl/FqoEvLjkvUDTybMnhStfakmOJkz0fzvJRFoz43lpxOF
	 LJGmkY2vA/VoRLs55YQRp1W4dexk5wLMi59rd2Pz93L76AylKZUwiaSuhMnLfthJvgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oEwbyZb1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EA93606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:10:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oEwbyZb1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 569971F000D9;
	Mon, 28 Dec 2026 14:10:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798467055;
	bh=qUHI68Gbbv4V7nnSqa9a0+3CzkebSd1Kpln/O1GwCOo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oEwbyZb1LX7H19ks8jybPpC9eHVeV5TQKA4fh3j3SQxJPEU3vxcgoooYv0pS2H3gf
	 vHDp2qsBMZuab6C3HpnAuddL6LO17OEbavRbJElm6ZEidfkwqmIkI5fmi2LL4UyIgq
	 l4kz/GtwioPAESCxfIQ0tkUDlMBjF+p6LRwII9nU=
Date: Mon, 28 Dec 2026 15:11:29 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Arnd Bergmann <arnd@arndb.de>, linux-kernel@vger.kernel.org
Subject: Re: [GIT PULL] Char/Misc/IIO driver changes for 7.5-rc1
Message-ID: <2026122832-uptake-undertone-45bc@gregkh>
References: <azJhO2yF7pV5nz-l@kroah.com>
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
In-Reply-To: <azJhO2yF7pV5nz-l@kroah.com>

On Mon, Dec 28, 2026 at 02:16:43PM +0100, Greg KH wrote:
> The following changes since commit c283b6cbdd9cc1c8e658d629297abf7a8a309273:
> 
>   Merge tag 'char-misc-7.4-rc7' of git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/char-misc (2026-12-11 08:53:59 -0800)
> 
> are available in the Git repository at:
> 
>   git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/char-misc.git tags/char-misc-7.5-rc1
> 
> for you to fetch changes up to 56eb0eec6fcfae309096f144903b85a7923352bd:
> 
>   misc: microchip: pci1xxxx: use a raw spinlock for GPIO IRQs (2026-12-18 08:45:00 +0100)
> 
> ----------------------------------------------------------------
> Char/Misc/IIO and other driver subsystem updates for 7.5-rc1
> 
> Here is the big set of char, misc, iio, interconnect, and other small
> driver subsystem updates for 7.5-rc1.  Lots of little stuff in here,
> highlights are:
>   - Usual huge set of IIO driver updates, fixes, and device tree
>     additions
>   - interconnect driver updates
>   - issei driver updates
>   - mei driver updates
>   - fastrpc driver updates (hopefully this one will go away "soon" with
>     the rewrite to the accel subsystem api instead)
>   - nvmem driver updates
>   - spmi driver updates
>   - huge set of nitro enclaves driver updates and changes.  Might have
>     some conflicts with the -mm tree but everything seems to build
>     properly here so far for me
>   - w1 driver updates and fixes
>   - zlib maintainership and start to sync with upstream changes, more to
>     come in the next kernel release, but this is a good start.
>   - lots of other minor driver fixes and updates as well
> 
> All of these have been in linux-next for a while with no reported issues

Oops, nope, there is a -mm merge issue as pointed out here:
	https://lore.kernel.org/r/aylRLzGVXHE_k7th@sirena.org.uk
So when merging that tree (or this one), something will break, it should
be a pretty simple nitro driver update as Mark points out in that
thread.

thanks,

greg k-h
