Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796246081;
	b=i2UNdoktBbBKTL47NEincgwGfMWY6Ew/Lp+UlHu1ZNpyAJyvNc1qCxxR3WJv3mzHtGIO
	 aQZ4/aTwQbzijM2gpkimbTl6dLKfpk7t1hgr5QtKBuEGR7wm6W7dzcu7ASDbkjyM2W7so
	 ALn3Q5OYUiyFJjCwBROruhYGrqKmMfH7nI84e+P8+QLp7HlW4+D93wkv/A7j4DwapyhC1
	 7RkiX3BzqaqwhtZHDkFIWkGev68yBabprw6ijeZiBOKZt9sJgyXv21p2VA6kbiLlKj0GW
	 zjQKj/i0XbsMr0f0c9V4o/K3gnvStmIMWryEUXVztxEuINcBlX59L0FdPwOxYLVnYKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796246081;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=cO/Zmm8WORL1Wczb0vltngW54PffKWzdzv5erQLDKuE=;
	b=M6jdsDXnz9P5zFa6NLZYIDE1cecwzQaHYKwgJWPr/NrKAuBbCcLloI4BwaOumOUv+7g8
	 bN9gGXscerPla32FU05ICvve2GmqperH37yLGN5QttTriyrpWDn52QWDExaWWxHJTGvx9
	 vl/XmgFl2tpW7nY40Ayv6C0hhlTN+LVZAX1a1q1xc0WdoM2HyN+SNCfDzdF0tp/ZH4RpF
	 eyveFoxauwmqIPKn89UVuFaAFHlYTiQpvRoHXXJwg12d0MXscbLgqyC9IRCnIwIJbkrg6
	 26jH45f65Vp9klZraIjqgT5NtpHCuiMgaeGWPxHh3C+Zyv3ocB6qa4tvjRHv2QCirMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=SWIUMGbl;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 525B1606A322;
	Wed,  2 Dec 2026 21:14:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 525B1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=SWIUMGbl
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 31A8B40E0242;
	Wed,  2 Dec 2026 21:14:38 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id rRkq2aTOnsAj; Wed,  2 Dec 2026 21:14:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796246075; bh=cO/Zmm8WORL1Wczb0vltngW54PffKWzdzv5erQLDKuE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=SWIUMGbl3vnu2EX7Y3CswnuyEoTf/LJBeAQi54vSg8bUXpOZkNjT9isC9TiF6TJH1
	 wPIL6+vEpXh6nbmL0xYiLM4jOU+tsVu4Kk4+nSjbfYK3BOKJ9Lh9Nous9oEtVxqreY
	 ftF4SHzTaJl6wjGXwxrB7UzoP7TwLJsoB9t15ebRuJPzei3WLBzkmy4TZi5NiR/ROh
	 UGsRk+WcnHptm1zq3fPwsqNpTQFXRunSM6rm9GdfhBXHgwLF+TBwO+Px0ZTrp/oStz
	 7dGGwe7GvkG7u8eJIsbl+2uReb12CFRjrNWKB2lr8QbFx2nNjq4G7syUBn3frxJbJC
	 N4meoffSCJzj9XJT23XvxtmguwbNyAbllI2y9VFZFVAj1JyZH/SHv7c5Yso9c/B846
	 BMQmVzcqKkl1qcuLeZEc4BWpLwuW2Syex8U/4uSEx7ostP/4kbLLT17dvCzqsC+nh0
	 Y63LMQHS3CFJacYqxQJ/TWA6RFNfx87J1aaihIJP+RxiYze/eny+qg0pRBTa9IvZGj
	 UU5dkiI8gr8Q9XCSCMIO9cSwMyffMlC50KwsNdj4CnnTLLr7o0YcDC1ScvFqQF46x2
	 2BephnpWzXnbJTVf3C8rA89wwKbI/lB1TmzSTCHDwqY9iY66mxzcCKhmtpskqS0ksZ
	 3xX5S8a7PVoLa3qhlnKdvXV4=
Received: by mail.alien8.de (SuperMail on ZX Spectrum 128k, from userid 1005)
	id 4E80040E0252; Wed,  2 Dec 2026 21:14:35 +0000 (UTC)
Date: Wed, 2 Dec 2026 21:14:35 +0000
From: Borislav Petkov <bp@alien8.de>
To: Aibing Chen <chenaibing@cmss.chinamobile.com>
Cc: Tony Luck <tony.luck@intel.com>, Qiuxu Zhuo <qzhuo@nvidia.com>,
	linux-edac@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] EDAC: enlarge the DIMM label buffer to cover the worst
 case
Message-ID: <20261202211435.GAaxCKO984UgP1llg5@fat_crate.local>
References: <20261126050905.1745-1-chenaibing@cmss.chinamobile.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261126050905.1745-1-chenaibing@cmss.chinamobile.com>

On Thu, Nov 26, 2026 at 01:09:04PM +0800, Aibing Chen wrote:
> The DIMM labels are assembled with snprintf() into label[EDAC_MC_LABEL_LEN
> + 1], a 32 byte array, with formats such as
> "CPU_SrcID#%u_MC#%u_Chan#%u_DIMM#%u" in skx_common.c and
> "CPU_SrcID#%u_Ha#%u_Chan#%u_DIMM#%u" in sb_edac.c.
> 
> The worst case gcc computes for these formats is 34 characters plus the
> terminator, i.e. 35 bytes, while the array only holds 32.  The labels fit
> in practice, but -Wformat-truncation is enabled for W=1 builds and
> COMPILE_TEST configurations turn it into an error through CONFIG_WERROR,
> so these two files do not build today:
> 
>   drivers/edac/skx_common.c:790:87: error: '_DIMM#' directive output may
>     be truncated writing 6 bytes into a region of size between 0 and 9
>     [-Werror=format-truncation=]
>   drivers/edac/skx_common.c:839:79: error: '_DIMM#' directive output may
>     be truncated writing 6 bytes into a region of size between 0 and 9
>     [-Werror=format-truncation=]
>   drivers/edac/sb_edac.c:1670:85: error: 'snprintf' output may be
>     truncated before the last format character
>     [-Werror=format-truncation=]
> 
> Raise EDAC_MC_LABEL_LEN to 34 so that label[] is 35 bytes and covers the
> worst case: struct dimm_info and struct edac_raw_error_desc grow by three
> bytes per label, 24 bytes for the eight labels of the latter, and the
> stack buffers that the drivers size with this constant grow by the same
> three bytes.

So you're basically saying that we should "fix" the code in order to
accomodate gcc's wrong estimate? I.e., wag the dog?

And a W= build should be -Werror?

That second one sounds particularly nuts. A W= build is there to issue
those additional, false positive warnings and -Werror should be explicitly off there.

IMNSVHO.
