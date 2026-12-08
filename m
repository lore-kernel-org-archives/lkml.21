Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691138;
	b=pTo1etXPbfdcBOlflTqGbr+/8VuJcKnyhRgqLleDfD2UYjdUFLX8DMqkeka/Mm5hlLn8
	 ixvTuAJEBtEso0DyVrpZP+fjZsltOsn2qUn3rUrwkgXTt1Xxsjqri9DSgSNoMeNsXW7Ec
	 f294/umljjAtH4QhLoHcz8Oxv1pn4LB1XTC0a7EiJ3NjdbVRtlL1vSIg0WpVpgpQK8/vS
	 7jVSGIVvkuAm4jFac57m8n/35r/UT7nh7MQN1NcaCVjIFN/QQsMF+ARswdQ8aCl+DEcLT
	 DETHNZ0cJOIHX5ewZEvwpLjWKmBItAUM0s8GbK+JHvWgSQE5ZY7l9Tx3nkzM1xpkbaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691138;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KvuNvaOF8v34mdyPOamItKaiCGPjhnG3LDSLY7iU17Q=;
	b=AuXv87b0eTDG7M3G/wj18ZruiEeWih/9mp0zl+e8VoaGcz2qY9g+hSSRZuVe/Gotomy3
	 VXUlSSqFIVEhvru5jcZbgcAiGueJ4kBqrN3AR6rLdwVEDewp/kycu2HSkny/jNW4jBOPS
	 mSw33mElcUyViFyz3QmXP3PuZm3+WKiBQpJKsoGoK1kFUvWtHjAJSiD+3G2OmNTmj2gfI
	 CwZ0aaxL/1/L4QtlRl/MnLNBbahUWEsiB+PMFg17zJ5XdqBONl0IfDMducOH5Kfi/7zJS
	 YRLACWDqofYkjDzvxxuXiIYWRlU1u/RidoP8dj1nrOIIryCUQPSqnzHfOpTX2KzqXmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sEGvE3uT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 690C5606A336
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 00:52:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sEGvE3uT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9228E1F00936;
	Tue,  8 Dec 2026 00:52:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796691138;
	bh=KvuNvaOF8v34mdyPOamItKaiCGPjhnG3LDSLY7iU17Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=sEGvE3uT1Vtj/1iB1zcgc9rP5MZ/HP7IacZbsUSoWMBt/6CJAc6lN1d/SIcTH+FwV
	 VHkZadNk+vLtAovkHeU2q3ocwKsbpnAaPGKVdhy4AjjSjvgCGCcO/6bI00af8qBEx/
	 EKUvJkMzkMHRdDoxrvxCrO09ORm/yoNKfYrIXZ1c=
Date: Tue, 8 Dec 2026 09:52:15 +0900
From: Greg <gregkh@linuxfoundation.org>
To: Cody Wu <Cody.Wu@mbzuai.ac.ae>
Cc: Andrew Morton <akpm@linux-foundation.org>, Gao Xiang <xiang@kernel.org>,
	"linux-erofs@lists.ozlabs.org" <linux-erofs@lists.ozlabs.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 0/3] lib/zlib_inflate: sync inflate_fast() with zlib's
 faster loops
Message-ID: <2026120841-chaste-camper-a446@gregkh>
References: <20261207235224.1685-1-cody.wu@mbzuai.ac.ae>
 <DX6P273MB2314FF6A0764F103F2953D86C9562@DX6P273MB2314.AREP273.PROD.OUTLOOK.COM>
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
In-Reply-To: <DX6P273MB2314FF6A0764F103F2953D86C9562@DX6P273MB2314.AREP273.PROD.OUTLOOK.COM>

On Tue, Dec 08, 2026 at 12:05:22AM +0000, Cody Wu wrote:
> Adding Greg.
> 
> I missed his series of Dec 3 ("lib/zlib: start to bring
> the in-kernel version in sync with upstream"), which lists him for
> lib/zlib_inflate/, so this should have gone to him as well.
> 
> 
> 
> Greg, these patches touch only lib/zlib_inflate/, so they don't conflict
> with your deflate updates.  They take zlib's inflate_fast() changes from
> its development branch (since November, not yet in a zlib release), so
> they will conflict with a release-by-release update of inflate.  I can
> rebase them on top of your inflate updates when those land, or you can
> take them first, whichever is easier for you.
> 


I have a bunch of inflate changes to import as well, I'm still 160+
patches behind in getting this up to date.

For "speedups", let's hold off until we can get all of these changes
merged please, as there are lots of other fixes that need to get in
first before we worry about speed.  So after we catch up to the released
versions, we can then worry about the zlib development patches to show
up in newer releases, ok?

So can you hold off for now?

thanks,

greg k-h
