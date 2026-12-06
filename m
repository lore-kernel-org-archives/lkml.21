Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796519325;
	b=VgHnxYU2XaF3B66+6nI7EeWrXKU4ztWgQKERFA5+RjDH5L1Y9qw0lIVfMRoyZKalDL8/
	 czDyua5sZ+M1f0nDJ1hTDcTsaoEZKFF2HfvvJuI34xuSEDO5QcYdW6QWZdAW58WHn9wVI
	 79UGRaAEewli1ZzfxRrSCPumdFKyLFwBaAN/4E2RYFuklf2jofKTgy1tjSIbh3qatq3HI
	 8E+KsXVXTolM+a7U0M3uRrPnnHOteasRNKl6SAdijZh8M7fiTwmXJ5lyY9jMYseGEqX6G
	 UC6NZ9QzY0PmFQLsqGjbzp/mAQqAi8h6xDUMo/Jhkj0xD7OjiQKARRdDlCsoDPmzy7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796519325;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rwTOMtoexMJn3us2xxBOSU+CHduPXIzvXOcxrJX9R9M=;
	b=A/JN/kydxGsbyQpgWSjJCGBh+uJMxDXJGF/7sP9tUYBVaA3pQW9SqlQeS0c5NhdfXl+l
	 NoabezCTqTPrx5Y+s33BwWLgNdBD3KgmfZz1S3DCCtrWeHdrgoZ4o2V+dMovzbay2ww22
	 44R9nbU0zSztTU2fwVdq0p/Hz4d69AXM0f0fcXnI5cpfFz81Lq4Olr5BEKM2yvk/nmFZD
	 FOcraYFuOlkvZi7n8qaECWikifZqHrCrFRNCGhPd3Lrru+LycYncXPO0TNaD+p2NYPe38
	 UfIaKJaTvAkLWqoGAE3ueaTutw65xpMA0/oPkBRDw5d8TbdsQXl3n0cuMuig7me8qPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sakamocchi.jp;
	spf=pass smtp.mailfrom=sakamocchi.jp;
	dkim=pass header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=AvoBUxVP;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=WlpDsWs3;
	arc=none smtp.remote-ip=103.168.172.158
Received: from fhigh-a7-smtp.messagingengine.com (fhigh-a7-smtp.messagingengine.com [103.168.172.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66049606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 01:08:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66049606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=AvoBUxVP;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=WlpDsWs3
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 74FFD1400100
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 20:08:43 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Sat, 05 Dec 2026 20:08:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sakamocchi.jp;
	 h=cc:cc:content-type:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1796519323; x=
	1796605723; bh=rwTOMtoexMJn3us2xxBOSU+CHduPXIzvXOcxrJX9R9M=; b=A
	voBUxVPkv85lvT6833FOgyIGkX5bZd2UdHldNd4bFsfLGE34kAIaGpd1OISITukt
	8qPeUky/aWtJ1UplADnBZ0wCs+C0mxNHZn4Dchhn407bDsZEY5sgjZ+pU2cttrcT
	6GaEpk4VIR+SyMxkFa1JRJlIes9qwk2ZU53O1tcmXqA40uI6lP68yn1KIth50K1C
	+qrrYfToRd/5GtMKO32hKa5EbcKo0WYGFRLZfTO3Lta6B8SPwZbe0N9YN8HpDASe
	kXSKHaUMO1rFCJ+qWcbUE+xjaVUCzFLW1leqIVyh9/J0di1MM0OBsrDU9pi7fuCu
	6GQDA4hbfkYYEdBrOqhDA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796519323; x=1796605723; bh=rwTOMtoexMJn3us2xxBOSU+CHduPXIzvXOc
	xrJX9R9M=; b=WlpDsWs35SUIvI13CY7bfEHw3EDJGCtKGcL60qsAAJjRJbtaiBi
	PeX5t0PewpBdKKBm1/3lj5vOMz1qln0oin96SIGhVn4T9wXec0YXjLIqKvRhGd3f
	1xXsIz6GsUl0MC/kXbsCvzRCqHzWWfkr4nnzDSsOX8nhD5MTmNJrC4QTs7rumfv0
	61eBalEi5qm4RtCxGrj6NH+mpSPlT5tRtv33k+PwfhweTV+6n0+lSc2WdKeoUZpl
	EuuyxIsTvX/pAVmcYU5pxhRVo0XEKqQN6RtKyER5awV338O4W8lyOighgaDgJx3r
	SCF9uyvqnmsrXehfNj1nKwqPcxHZ1u8RJsA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=sakamocchi.jp a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796519323; d=sakamocchi.jp;
	mf=PG8tdGFrYXNoaUBzYWthbW9jY2hpLmpwPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:dQR/to1khpjfcCEg45eWkAN50l/gr9GE/Cku53I1aLsaVMt
	YnKbTXJQunolpZw8WQW3TZwIqoaMR7EvC70Y2LwhVoKZAERTZFeIBZpOhK2xpR9w
	Je5MUHWdTl/8ciWYmVNY7JS3auGFOonsv0sgwQAYLqSzBzck1ETdQLY1AU/iBvaz
	R+ykeOS6wYwvyEmFf46hmmhUorkKrcKGJwGf57KO3KfauDg2nxRBKGkT8fcHPwd5
	QC0o4Id2OWr91UKqLVAio8dPBWc2QlifBGRBisEaSy7nelYDGR0SzZwV1SxT5CUA
	hZVNIubrsQzFHqzNX7DT7jnAPIE0VQaze2PI5xw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,mail-followup-to,message-id,mime-version,references,
	subject,to;
Message-Instance: m=1; h=sha256:kBy+RIvDI/GHJohP4DQau6qWWThjE2JaDrYRu5xWzKE=:p3ENvFrTnTIgHc1YH9SkXkJ1nO+6yW4G9JtL5RitcIQ=;
X-ME-Sender: <xms:m7UUa5UCbwRz2Tp7g3NWkV2nqs6FphOyNoI1O-76q7Jhds7SQkRMBQ>
    <xme:m7UUa3hAzF77llLBNQWtdAX6iwbJe9VLEVkQtirX-WVn7N1UDYo9LSLhlpq7p2I-L
    VbThXsjG1R9oRq8-B3dCN2qDXiW64FGkIojRQX7VoRKN2eGHsWHhQ>
X-ME-Received: <xmr:m7UUa8_ASUdsYOLRRsHBqUbDmpOXjWuZZz78x5yw1y93r4vcvNdFWQRFxLJjXPJ5R4BICRA6H20RM5uAYECL-7dDIsYu87A>
X-ME-Proxy-Cause: dmFkZTFgDzyU8gLnAFF7R2Y8ZCIFT5uqTaC4te4s6zjfjmNSM20NzZyXsoq6ZB0C+VWi0N
    /W2rcbYMWSq2x4nXmXJTix6x0ehKGhW89P61bcVADLKAICGWOjAyGdJbkNzdu+5N5ZdsxN
    n7yE3SUM3F0ZwX/idL9pumn0jH3Frdgxcj6u8XJDSC5MXVazhFAOSux39BtBp/49Yy3poH
    fNQvQ7mFeFDVZUKa+FNKewdhFX06mDNJWnoHEwX8GbeDaG+LtjXWQPN/WiuxRKdluq03CO
    UVs/Or3wAzUCG3YCvnr6soYCBOxkO+Gv7ryBTdFFVtuO16zdiQ5bBZNTqmVV6bRkYXpVtQ
    AoPNXdRpGbRCnQKXMzqzwXHkmnHnFekji7RL2LYyFt3FnP70zctbnZ5k9xVgLqJBqrIm1g
    6VE21Rvj58JXH5U400RjzKT/XwpumERm2s8pp2Ib5dbTuHvKjUJi9KwBWVgJdZBoQGu6P8
    jCDGmsFRZtLVNtUaM1JrAJAtoUnYSL9Ebslr1zd0xt5L3t44mDYdrjR0l/I/hkWGvpfTKa
    y0uVx2ms7x/UyFeUgjqNppYhcNfhovCfXYvC04ebiNwR8xws77ZvUY1E+2YBgk018Qa1qT
    XZG29XqunaiJN3SrozNlUyvSGBA0zmJLbCjngUx043p/GwrwZooHa8CibPBQ
X-ME-Proxy: <xmx:m7UUa5D9DHxr4-oG0Fg6UC9CQjiJyioTc6UQD5OTpihwSYGBJJT9zA>
    <xmx:m7UUaxIJrPl_SWo4lG4IREFe1rFZWnyaleeXvbELyWmbG8Yon1Iasw>
    <xmx:m7UUa0kA0IieuRhAi7N3z--gg7FhPN1k35fNXgDbYVSt5eT9wSjRDg>
    <xmx:m7UUa3G9m-Zi7WIXPNZYYn2mTLWrzHP9JnYDXmudbcRs6B4O6PfgKQ>
    <xmx:m7UUa5pppwQyGYE-8TFgE_XZetkYDEG6fBQDy1iioFhnksaupA2ScNR2>
Feedback-ID: ie8e14432:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 5 Dec 2026 20:08:42 -0500 (EST)
Date: Sun, 6 Dec 2026 10:08:39 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org
Subject: Re: [PATCH] firewire: core: use macro instead of magic number for
 mismatched gap count
Message-ID: <20261206010839.GA93461@sakamocchi.jp>
Mail-Followup-To: linux1394-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org
References: <20261205080243.73769-1-o-takashi@sakamocchi.jp>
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
In-Reply-To: <20261205080243.73769-1-o-takashi@sakamocchi.jp>

On Sat, Dec 05, 2026 at 05:02:42PM +0900, Takashi Sakamoto wrote:
> GAP_COUNT_MISMATCHED represents a gap count of 0. Use it instead of the
> magic number.
> 
> Signed-off-by: Takashi Sakamoto <o-takashi@sakamocchi.jp>
> ---
>  drivers/firewire/core-card.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Applied to for-next branch.

> diff --git a/drivers/firewire/core-card.c b/drivers/firewire/core-card.c
> index df1e25548a5f..9b0a3e71a2af 100644
> --- a/drivers/firewire/core-card.c
> +++ b/drivers/firewire/core-card.c
> @@ -548,7 +548,7 @@ static void bm_work(struct work_struct *work)
>  		 * may treat it as two, causing a gap count inconsistency
>  		 * again. Using a long bus reset prevents this.
>  		 */
> -		reset_bus(card, card_gap_count != 0);
> +		reset_bus(card, card_gap_count != GAP_COUNT_MISMATCHED);
>  		/* Will allocate broadcast channel after the reset. */
>  	} else {
>  		struct fw_device *root_device = fw_node_get_device(root_node);
> 
> base-commit: 33fc113b2ccb4e34a504f59d0af017ac313ddc8a
> -- 
> 2.55.0

Regards

Takashi Sakamoto
