Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.80.4.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798338453;
	b=J+i0ItJVx4QSQ0O+w88428QBqOl25yI73ecthOCXvH9T2FvDQWv5bryEIfuJd/IeTW2w
	 w6XCGQdR/dVo2D5zuBCnT3rNBnOyphKmv/wgYIx6p7cRw7Cf4q00/ho8vVaAOQ8woZcpr
	 TpZnJf/FV5d+D8JGn2hTvhlwznPQdvzerMg2Xa1Ddavup0/Y+ixXV1xGz7hRTJrjaouTX
	 Us8m9TyKpgPBHvf6Qu5Us1YZj/jXNYxr5UBg7zzM5RjuvS/9SLYdpgSJe7sKFIxZqpX13
	 pIcrpz98fqXwDvwZ3HiDgFvPDwyJV3ubytKfBAKaOlT68ZzqUFieSp2dazUNUE4zi/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798338453;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:Date:
	 From:To:Cc:Subject:Message-Id:In-Reply-To:References:X-Mailer:
	 Mime-Version:Content-Type:Content-Transfer-Encoding:X-Virus-Scanned:
	 X-Virus-Status;
	bh=Q5puYFd77A/6QRExvs2GlZoCEG55z3+z9yER4vamJMo=;
	b=Z1WLOHLVrOGUNJ53hdQCJj2SSv6Tn6xnNCkAFrwtWMAuOnIKtyWK3ZYqSOZCjZSV9joI
	 nXYt8cyZUY56ALpOTmOwk94hXYq9M96AJSKHs947lzLFBKcgcLlDnQ8np1Ql8xKLps/X8
	 rb8TfUY3nwU+xGTpzmhg16b0trw6gA9rLSEmvJiWHsrO4Hh/O8lFZyO6JYiEnLi/NXwed
	 RXN92xfUTsZFSub5mtAuLNwobGG5mi+dH/aInOgnZeCbeD+0b5lz1O9VrK3Zdqvqy85Y/
	 X8ADRezeEb/YgC0OzJXPRXI38jPvqYVQbsJ+LgyXib0eloHSQteozwbgTNuPyEtXA4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniroma2.it;
	spf=pass smtp.mailfrom=uniroma2.it;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=ed25519-sha256 header.s=ed201904 header.b=9TTzHUYl;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=rsa-sha256 header.s=rsa201904 header.b=oyRdTeYp;
	arc=none smtp.remote-ip=160.80.4.32
Received: from smtp.uniroma2.it (smtp-2015.uniroma2.it [160.80.4.32])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 047F3606A31A;
	Sun, 27 Dec 2026 02:27:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 047F3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniroma2.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniroma2.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=ed25519-sha256 header.s=ed201904 header.b=9TTzHUYl;
	dkim=pass (2048-bit key, unprotected) header.d=uniroma2.it header.i=@uniroma2.it header.a=rsa-sha256 header.s=rsa201904 header.b=oyRdTeYp
Received: from smtpauth-2019-1.uniroma2.it (smtpauth-2019-1.uniroma2.it [160.80.5.46])
	by smtp-2015.uniroma2.it (8.14.4/8.14.4/Debian-8) with ESMTP id 6BR2QNFr015500;
	Sun, 27 Dec 2026 03:26:29 +0100
Received: from lubuntu-18.04 (unknown [160.80.103.126])
	by smtpauth-2019-1.uniroma2.it (Postfix) with ESMTPSA id 5CA061209F4;
	Sun, 27 Dec 2026 03:26:18 +0100 (CET)
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=uniroma2.it;
	s=ed201904; t=1798338378; h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Q5puYFd77A/6QRExvs2GlZoCEG55z3+z9yER4vamJMo=;
	b=9TTzHUYlDMVyK+uRRMOXNmH6NMEz3kT0Phl286dfQDTRYHtPOVnPs5v+ocH6D0ZuB3ALvs
	gkD+/QbTYHjQXwCw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniroma2.it; s=rsa201904;
	t=1798338378; h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Q5puYFd77A/6QRExvs2GlZoCEG55z3+z9yER4vamJMo=;
	b=oyRdTeYpwisMm4SetobKjK4zjpUfzCUMgmCmcjt+9qJJfhdXfYLXFnQw8+s88E7WxxYME4
	xVtJfL9KXMC48A3hKf/rOAVdGRBTpo/oYKFmUXHR10pk5We4lVokvOuGMZL92JTh0k4YQu
	vVxbpYp/+DNsilWf3rXTk7+XMed6CSMQky0WNlxKSalzQeWOjdss3jqLRb0JmEUS/RQxMW
	aonpzpXaPAGkkUTALQnXO0H9jhfG9eMGEVFrYu3DFLM9PAcFQ72idB49rLYFS8mgKeaQ2l
	UJ05+tRp9919gR0vv53Kc8NUZhgZb0u+6tRUXL/uT/rMJCNlQAKVOl2KG1JKQg==
Date: Sun, 27 Dec 2026 03:26:18 +0100
From: Andrea Mayer <andrea.mayer@uniroma2.it>
To: Yunzhi Ke <1578597627@qq.com>
Cc: "David S . Miller" <davem@davemloft.net>,
        Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni
 <pabeni@redhat.com>,
        Willem de Bruijn <willemb@google.com>,
        David Ahern
 <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>,
        Simon Horman
 <horms@kernel.org>,
        Stefano Salsano <stefano.salsano@uniroma2.it>, netdev@vger.kernel.org,
        linux-kernel@vger.kernel.org, Jonathan Corbet
 <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap
 <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
        Andrea Mayer
 <andrea.mayer@uniroma2.it>
Subject: Re: [PATCH net v2 2/3] seg6: enforce seg6_require_hmac on
 decapsulation without SRH
Message-Id: <20261227032618.20edac2a8a32f45087b69374@uniroma2.it>
In-Reply-To: <tencent_D10C27874083664C82217E5723007B2B0706@qq.com>
References: <tencent_0A28E05B355AB17B71C071620BC869EA240A@qq.com>
 <tencent_D10C27874083664C82217E5723007B2B0706@qq.com>
X-Mailer: Sylpheed 3.5.1 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Virus-Scanned: clamav-milter 0.100.0 at smtp-2015
X-Virus-Status: Clean

On Mon, 21 Dec 2026 16:59:45 +0800
Yunzhi Ke <1578597627@qq.com> wrote:

> When seg6_require_hmac is set to 1, a node must not decapsulate an SRv6
> packet unless it carries a valid HMAC TLV. However, a packet without any
> Routing Header was decapsulated without any check: the sysctl was only
> consulted by seg6_hmac_validate_skb(), which was skipped when the SRH
> pointer was NULL. Omitting the SRH therefore bypassed the mandatory HMAC
> policy.

Hi Yunzhi,

As far as I can see, seg6-sysctl.rst does not say this today. There, 1 is
"Drop SR packets without HMAC, validate SR packets with HMAC", and packets
without an SRH are not mentioned. End.DX6 has accepted them since
140f04c33bbc ("ipv6: sr: implement several seg6local actions"), the commit
in your Fixes tag. The comment added there says "this function accepts IPv6
encapsulated packets, with either an SRH with SL=0, or no SRH".

RFC 8986, section 5.2 (H.Encaps.Red) allows the SRH to be omitted when
there is only one segment and no flag, tag or TLV is needed. In
encap.red mode, the kernel does this with one SID and no HMAC. The HMAC
TLV is used to verify the SRH, and in these packets there is no SRH to
verify.

>
> Make seg6_hmac_validate_skb() accept a NULL srh (no HMAC TLV can be
> present) and call it unconditionally from decap_and_validate(). With
> seg6_require_hmac > 0 this rejects all packets without a valid HMAC TLV,
> including SRH-less packets and reduced encapsulation, at every decap
> behavior that uses decap_and_validate(): End.DX2, End.DX4, End.DX6,
> End.DT4, End.DT6 and End.DT46. With the default value 0 the previous
> behaviour is preserved (no SRH is accepted), and -1 still ignores HMAC.
>
> Update Documentation/networking/seg6-sysctl.rst to describe the new
> meaning of the sysctl.
>
> Note that the RFC 8986 End flavors path does not need a separate check:
> SEG6_LOCAL_PKTINFO_NOHDR has no entry in flv8986_act_tbl, so it already
> reaches the default drop.
>
> This fix was developed with AI assistance (DeepSeek
> deepseek-v4-1-flash-261017): the model analyzed the code path, wrote the
> reproducer and the initial patch, and the human submitter reviewed,
> built it and ran the A/B/C/D/E/F reproducer plus the SRv6 selftests on
> v7.4-rc7.  Reproducing the issue does not require any kernel modification.

This patch changes what happens with seg6_require_hmac=1. The srv6_*.sh
selftests in the tree do not set it.

>
> Fixes: 140f04c33bbc ("ipv6: sr: implement several seg6local actions")

All this looks like a behavior change to me, rather than a fix.

> Signed-off-by: Yunzhi Ke <1578597627@qq.com>
> ---
>  Documentation/networking/seg6-sysctl.rst | 3 ++-
>  net/ipv6/seg6_hmac.c                     | 2 +-
>  net/ipv6/seg6_local.c                    | 2 +-
>  3 files changed, 4 insertions(+), 3 deletions(-)
>
> diff --git a/Documentation/networking/seg6-sysctl.rst b/Documentation/networking/seg6-sysctl.rst
> index 1b6af4779..7fade1ea5 100644
> --- a/Documentation/networking/seg6-sysctl.rst
> +++ b/Documentation/networking/seg6-sysctl.rst
> @@ -21,7 +21,8 @@ seg6_require_hmac - INTEGER
>  
>  	* -1 - Ignore HMAC field
>  	* 0 - Accept SR packets without HMAC, validate SR packets with HMAC
> -	* 1 - Drop SR packets without HMAC, validate SR packets with HMAC
> +	* 1 - Drop packets without a valid HMAC TLV (including packets
> +	      without an SRH) and validate SR packets with HMAC

This sysctl is exported to user space. Today, a node with 1 on the
interface used for the check decapsulates the packets that encap.red sends
with one SID and no HMAC. After this change it drops them. I do not see how
this can be compatible with the configurations that use 1 and receive these
packets.

>  
>  	Default is 0.
>  
> diff --git a/net/ipv6/seg6_hmac.c b/net/ipv6/seg6_hmac.c
> index bd2704d4c..ec20c5cb8 100644
> --- a/net/ipv6/seg6_hmac.c
> +++ b/net/ipv6/seg6_hmac.c
> @@ -186,7 +186,7 @@ bool seg6_hmac_validate_skb(struct sk_buff *skb, struct ipv6_sr_hdr *srh)
>  	if (!idev)
>  		return false;
>  
> -	tlv = seg6_get_tlv_hmac(srh);
> +	tlv = srh ? seg6_get_tlv_hmac(srh) : NULL;
>  
>  	require_hmac = READ_ONCE(idev->cnf.seg6_require_hmac);
>  	/* mandatory check but no tlv */
> diff --git a/net/ipv6/seg6_local.c b/net/ipv6/seg6_local.c
> index b76e98eff..1124d34a9 100644
> --- a/net/ipv6/seg6_local.c
> +++ b/net/ipv6/seg6_local.c
> @@ -262,7 +262,7 @@ static bool decap_and_validate(struct sk_buff *skb, int proto)
>  		return false;
>  
>  #ifdef CONFIG_IPV6_SEG6_HMAC
> -	if (srh && !seg6_hmac_validate_skb(skb, srh))
> +	if (!seg6_hmac_validate_skb(skb, srh))

This is the check that drops the packets described above. With
seg6_require_hmac=1 on the interface used for the check, this is a
regression for a setup that receives them, and we should avoid it.

>  		return false;
>  #endif
>  

Thanks,
Andrea
