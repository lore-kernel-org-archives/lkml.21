Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.80.4.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798341769;
	b=uvsATPcxEUR9WuIPUC88Kha8XJPEAHS69QHNMIn21yFR9ni1jChwvoRQ1INnoJa1w6nh
	 pJwoW9dUA359o64G7j9C0oYd7T14hjvSN4s6u9+daG4ySAX3prLJGDGP+kZ/bZ6EVt+b2
	 6nCS6oA+L53j3IsjyQPc3WuXrvWWR24X5+ZZh9Z7tkT+KLwZKY5zxYkuc+8wQPqZwQtqH
	 eNqltNUQC8de/Oyjv5umjrdLjOEjZTFQnGt1bGPJgMDTaJ3MkSL41xOYbdjCQRG/LBDvc
	 h9VYAkNf1opHGcreIT2Kc7k5mnoD5LXeeZwsgVwRkG7Xiwypc+1H6M4J4Ll8XHHGRqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798341769;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:Date:
	 From:To:Cc:Subject:Message-Id:In-Reply-To:References:X-Mailer:
	 Mime-Version:Content-Type:Content-Transfer-Encoding:X-Virus-Scanned:
	 X-Virus-Status;
	bh=0HNLxRRo60DPwj8miXsIvYferhXedk7IQOOhU7f86tE=;
	b=sOrh8yXBPvXSqmRhp0cHg7veQ+jc7+FL1PhPIykb3z8k4T+VTuv0MzVSpPf8bhT/Xq+L
	 DkxvZ24VpDEaYpPaf4W4CBcvY3BM/OscI4jhvZwrcOIbUz23tl45DYEp795YD/Gf9Oc8b
	 377ljjWKz4S2uZo8DYptirMOeBxvFhsxnMe4gchFYBYSZ2ELXN/aYtJL2e3IgbuSo7dmN
	 WvzwsS0WdmxLdQ+3WzE/rPAHlHQlkLPCO/w/qXA4JJYSQEu4T6ropvnF8cXYTjOISlpFe
	 3Z/LnGkmyA1NfWKSKcIVv7E+BUn9cKZFkjbCPyZZtGQzxRyaE7S7+UzrIiMdGjCSN7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniroma2.it;
	spf=pass smtp.mailfrom=uniroma2.it;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=ed25519-sha256 header.s=ed201904 header.b="P/dqVlF0";
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=rsa-sha256 header.s=rsa201904 header.b=CTerLzah;
	arc=none smtp.remote-ip=160.80.4.32
Received: from smtp.uniroma2.it (smtp.uniroma2.it [160.80.4.32])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AFB33606A31A;
	Sun, 27 Dec 2026 03:22:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFB33606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniroma2.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniroma2.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=ed25519-sha256 header.s=ed201904 header.b=P/dqVlF0;
	dkim=pass (2048-bit key) header.d=uniroma2.it header.i=@uniroma2.it header.a=rsa-sha256 header.s=rsa201904 header.b=CTerLzah
Received: from smtpauth-2019-1.uniroma2.it (smtpauth-2019-1.uniroma2.it [160.80.5.46])
	by smtp-2015.uniroma2.it (8.14.4/8.14.4/Debian-8) with ESMTP id 6BR3MFgg015843;
	Sun, 27 Dec 2026 04:22:21 +0100
Received: from lubuntu-18.04 (unknown [160.80.103.126])
	by smtpauth-2019-1.uniroma2.it (Postfix) with ESMTPSA id C7EA31209F4;
	Sun, 27 Dec 2026 04:22:10 +0100 (CET)
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=uniroma2.it;
	s=ed201904; t=1798341732; h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0HNLxRRo60DPwj8miXsIvYferhXedk7IQOOhU7f86tE=;
	b=P/dqVlF0GuX/z0s4mTZTPc3PCxH9uNGVJctjC47Bz5etsvHFWnqB9MWe1amrhB7V3b8etc
	5BcGxpHTux8cbLDw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniroma2.it; s=rsa201904;
	t=1798341732; h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0HNLxRRo60DPwj8miXsIvYferhXedk7IQOOhU7f86tE=;
	b=CTerLzahzg+HdAABeSbXBeK8f+ZyfGUipucWvRfbhON8iMWfYRep209KehuHjRHXEdrEYd
	ScD+VajzrRXQB7hmcnuOGVFmL2mUmeHfOed8yeQ2w8fyebd9jNr3PoNbdsEuHdi+GcD0L7
	M5cQOttDdOzTVE4otUh6cJuGwPDiVc/ZT6Bd6b04uDWSr94yvJ++Exugn7dhz6F2zBga9L
	iV7jc9mato1+iCflfyo9kbGbo1KrOxm3IMSRkpWdtoslCvYhfrdoOC54UDkRlo4udTIXsV
	zlTlStRrAkP6mBCAottyIjU4ujdktvrKq4fXuzoaKTlRHqYCuWmgv2kELBExnQ==
Date: Sun, 27 Dec 2026 04:22:05 +0100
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
        linux-kernel@vger.kernel.org, Andrea Mayer
 <andrea.mayer@uniroma2.it>
Subject: Re: [PATCH net v2 3/3] seg6: enforce seg6_require_hmac in
 NEXT-C-SID End/End.X
Message-Id: <20261227042205.a42c621d783ce22d71ff002d@uniroma2.it>
In-Reply-To: <tencent_089F1270F01F1BCDD8E5384038C905523409@qq.com>
References: <tencent_0A28E05B355AB17B71C071620BC869EA240A@qq.com>
 <tencent_089F1270F01F1BCDD8E5384038C905523409@qq.com>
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

On Mon, 21 Dec 2026 16:59:51 +0800
Yunzhi Ke <1578597627@qq.com> wrote:

> The NEXT-C-SID flavor is handled by end_next_csid_core() and
> end_x_next_csid_core() before end_flv8986_core() is reached. When the
> SID argument is non-zero, these functions advance the compressed SID
> list and forward the packet without calling seg6_get_srh(),
> get_and_validate_srh() or seg6_hmac_validate_skb(), and without reading
> seg6_require_hmac. A packet sent to a NEXT-C-SID End or End.X SID with a
> non-zero argument and either no SRH or an SRH without an HMAC TLV was
> therefore forwarded even when seg6_require_hmac=1.

Hi Yunzhi,

The current seg6-sysctl.rst does not mention packets without an SRH, it is
patch 2 that adds them. With seg6_require_hmac=1 on the interface used for
the check, End and End.X with a non-zero argument forward these packets
today, and with this patch they are dropped. For an SRH without an HMAC
TLV, seg6-sysctl.rst does say that 1 drops SR packets without HMAC. But
this patch also changes what happens with 0, see below.

>
> Run the HMAC check in both functions after the argument-zero shortcut
> and before advancing the SID argument. A small helper,
> seg6_next_csid_hmac_check(), is shared by the two call sites and is
> compiled only with CONFIG_IPV6_SEG6_HMAC. With the default
> seg6_require_hmac=0 the behaviour is unchanged, so reduced encapsulation
> and SRH-less NEXT-C-SID packets keep working; with seg6_require_hmac=1
> they are rejected like on the decapsulation path.

With seg6_require_hmac=0 the behavior does change. Today, End and End.X
with a non-zero argument forward the packets without reading the SRH. With
this patch, seg6_hmac_validate_skb() checks the HMAC if it finds one. A
node that does not have the key drops the packet, even if the HMAC is
valid. This happens with encap and with encap.red. This is a regression for
a setup that has such a node, and we should avoid it.

>
> This fix was developed with AI assistance (DeepSeek
> deepseek-v4-1-flash-261017): the model analyzed the code path, wrote the
> reproducer and the initial patch, and the human submitter reviewed,
> built it and ran the A/B/C/D/E/F reproducer plus the SRv6 selftests on
> v7.4-rc7.  Reproducing the issue does not require any kernel modification.
>
> Fixes: 848f3c0d4769 ("seg6: add NEXT-C-SID support for SRv6 End behavior")
> Fixes: 7458575a07f1 ("seg6: add NEXT-C-SID support for SRv6 End.X behavior")
> Signed-off-by: Yunzhi Ke <1578597627@qq.com>
> ---
>  net/ipv6/seg6_local.c | 34 ++++++++++++++++++++++++++++++++++
>  1 file changed, 34 insertions(+)
>
> diff --git a/net/ipv6/seg6_local.c b/net/ipv6/seg6_local.c
> index 1124d34a9..ee9e4cb0e 100644
> --- a/net/ipv6/seg6_local.c
> +++ b/net/ipv6/seg6_local.c
> @@ -498,15 +498,41 @@ static int input_action_end_core(struct sk_buff *skb,
>  	return err;
>  }
>  
> +#ifdef CONFIG_IPV6_SEG6_HMAC
> +static int seg6_next_csid_hmac_check(struct sk_buff *skb)
> +{
> +	struct ipv6_sr_hdr *srh;
> +
> +	srh = seg6_get_srh(skb, 0);
> +	if (IS_ERR(srh)) {
> +		kfree_skb_reason(skb, SKB_DROP_REASON_NOT_SPECIFIED);
> +		return PTR_ERR(srh);
> +	}

With seg6_require_hmac=-1 the HMAC is ignored. But also in this case, a
packet is dropped here when seg6_get_srh() returns an error. The commit
message does not say this.

> +	if (!seg6_hmac_validate_skb(skb, srh)) {
> +		kfree_skb_reason(skb, SKB_DROP_REASON_NOT_SPECIFIED);
> +		return -EINVAL;
> +	}
> +	return 0;
> +}
> +#endif
> +
>  static int end_next_csid_core(struct sk_buff *skb, struct seg6_local_lwt *slwt)
>  {
>  	const struct seg6_flavors_info *finfo = &slwt->flv_info;
>  	struct in6_addr *daddr = &ipv6_hdr(skb)->daddr;
>  	enum skb_drop_reason reason;
> +#ifdef CONFIG_IPV6_SEG6_HMAC
> +	int err;
> +#endif
>  
>  	if (seg6_next_csid_is_arg_zero(daddr, finfo))
>  		return input_action_end_core(skb, slwt);
>  
> +#ifdef CONFIG_IPV6_SEG6_HMAC
> +	err = seg6_next_csid_hmac_check(skb);
> +	if (err)
> +		return err;
> +#endif

RFC 9800 does not say how to verify the HMAC with NEXT-C-SID, and RFC 10094
does not mention NEXT-C-SID. If we change this now and the specification
says something different later, we need to change it again, and the same
setups can break twice. IMO it is better to wait until this is specified.

>  	/* update DA */
>  	reason = seg6_next_csid_advance_arg(skb, finfo);
>  	if (reason) {
> @@ -555,10 +581,18 @@ static int end_x_next_csid_core(struct sk_buff *skb,
>  	const struct seg6_flavors_info *finfo = &slwt->flv_info;
>  	struct in6_addr *daddr = &ipv6_hdr(skb)->daddr;
>  	enum skb_drop_reason reason;
> +#ifdef CONFIG_IPV6_SEG6_HMAC
> +	int err;
> +#endif
>  
>  	if (seg6_next_csid_is_arg_zero(daddr, finfo))
>  		return input_action_end_x_core(skb, slwt);
>  
> +#ifdef CONFIG_IPV6_SEG6_HMAC
> +	err = seg6_next_csid_hmac_check(skb);
> +	if (err)
> +		return err;
> +#endif
>  	/* update DA */
>  	reason = seg6_next_csid_advance_arg(skb, finfo);
>  	if (reason) {

Thanks,
Andrea
