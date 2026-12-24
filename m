Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798146033;
	b=0do2fg95UNRCq8N3VhDcO2rsvtDJNqKslMNwJ2l7VScev4G3An07/h7WZubduzJXPhAQ
	 wTOZIod5Y8fDfrGlW0Fx/sjZtAMz1Apo1YHEc4+y2miBTJECTr5Z7wdK5ctq+jMGW5nsp
	 +TGrb036FZ3tmO2D3zQxunrr7BjycyU6HyvSDrCyWeRybAKpOjXFnzzdt/1hNDCD+a2nM
	 z6TCR9RR8u982KtYIMDIkJeQVhkA5iXZ0cNTiD4y3nqvedqSIZH2rEBs7k/vG/1+1QM9A
	 r7h5fbbs+2okVBHEEYvkJV3kzGezIldCwRX4Fa8rEYThEsyRo9kTK8+eee4VWiq3UcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798146033;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=qhbP3aTd4cB8bPr58EeyJpntp03M7+Jk4F3gpPuc8lE=;
	b=eIIwxG0gknQH/4C7cNnylqpquUB1aALSuiRgAvX8q8tCw5cBvmYJv0/zPBupzCkTpv40
	 pbts3xEsqRWlM0AZbeeMVhp1HX3vGV621BoqYmYQ0UamYNMRpsa2+Dhr9w4lTGDO4vx4x
	 gD3t9e0q+3DZa11yeSDPuAndRVimXFpmLUkZyj6P4p/NRVIdjdylo6d3en++6oWCoaxU6
	 Gu/B8ivkNWwoSxdx9JvVMJk5f3Kk81Og6h4cm6Bps6Ga4TQZME/U9Q5VKF9LqS3wBTVsa
	 8xT4+Sto1RdCaZyKd3vlYHn4FLo67ToMDqgFClmU+w1iHsP2ZsXFBhZtGRYif9/noiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nSON2UqF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 071BB606A321;
	Thu, 24 Dec 2026 21:00:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nSON2UqF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 007FD1F000D9;
	Thu, 24 Dec 2026 21:00:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798146032;
	bh=qhbP3aTd4cB8bPr58EeyJpntp03M7+Jk4F3gpPuc8lE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=nSON2UqFKMGbpP4ZW6fy/1IvDQCaE0JfA7jfZl9WZbYq3ZZQEAOHTsMdE8tqcGKID
	 4x8f+knoaiKOG6I2dHus8YIGeVVjw01x0A7lnHrC1LufR0LjORfbV8sXLfaAoilPtc
	 /753pfHuvmu4Isc/Ry2M3m0xMnFsR1XvDV1jzoqSKh9n9j/xm6OUe/MfSReKDXWqUw
	 ISwAzOWbWL+hQzudCzGWsSXTHUh6ZF89GMJvYq2lMCDT6gkIf3FNbqovtPGk1TJ9b2
	 Brfi/I3SwRWtRM3OEg1TITwe06c3ggTk/ZKiZzMEvcBxXyboPF1/KPkacUYP9SA1Md
	 lBsLCFhi6z7aw==
Subject: Re: [PATCH net v2 3/3] seg6: enforce seg6_require_hmac in NEXT-C-SID
 End/End.X
From: netdev-bot+sashiko@kernel.org
To: 1578597627@qq.com
Cc: andrea.mayer@uniroma2.it, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, dsahern@kernel.org,
 idosch@nvidia.com, horms@kernel.org, stefano.salsano@uniroma2.it,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 21:00:31 +0000
Message-ID: <179814603158.179043.10721436531097571694@kernel.org>
In-Reply-To: <tencent_089F1270F01F1BCDD8E5384038C905523409@qq.com>
References: <tencent_089F1270F01F1BCDD8E5384038C905523409@qq.com>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] seg6: seg6_next_csid_hmac_check() stops at first SL==0 routing
  header
- [Medium] The new seg6_next_csid_hmac_check() (net/ipv6/seg6_local.c)
  adds SRH parsing to the non-zero-argument NEXT-C-SID End/End.X path…
- [Medium] seg6: seg6_next_csid_hmac_check() leaves DA.Argument
  unauthenticated

--

seg6: enforce seg6_require_hmac in NEXT-C-SID End/End.X

This commit adds an HMAC check to end_next_csid_core() and
end_x_next_csid_core() for packets whose SID argument is non-zero. The
goal is to honour seg6_require_hmac on the NEXT-C-SID End and End.X paths.
A new helper, seg6_next_csid_hmac_check(), is built only with
CONFIG_IPV6_SEG6_HMAC. It calls seg6_get_srh() and seg6_hmac_validate_skb()
before the DA argument is advanced.

> diff --git a/net/ipv6/seg6_local.c b/net/ipv6/seg6_local.c
> index 1124d34a96bd5..ee9e4cb0e67f2 100644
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
> +	if (!seg6_hmac_validate_skb(skb, srh)) {
> +		kfree_skb_reason(skb, SKB_DROP_REASON_NOT_SPECIFIED);
> +		return -EINVAL;
> +	}
> +	return 0;
> +}
> +#endif

[Severity: High]
Why does this helper pass 0 as the flags to seg6_get_srh()? On the
argument-zero path of the same two functions, get_and_validate_srh()
uses IP6_FH_F_SKIP_RH.

With flags == 0, ipv6_find_hdr() returns the first routing header even
when its segments_left is 0. Then seg6_get_srh() does one of two
things:

  - if that header is not type 4, it returns NULL;
  - if it is an exhausted type 4 SRH, it returns that SRH.

In both cases a later active SRH is never examined.

Once the argument reaches zero, input_action_end_core() and
input_action_end_x_core() call get_and_validate_srh(). That function
skips SL == 0 routing headers and validates the next active SRH. The
NEXT-C-SID path also forwards the packet with every routing header left
in place. So the two halves of the same behaviour can end up looking at
different SRHs.

This seems to cause both wrong drops and bypasses.

With seg6_require_hmac=1, a legitimate packet is dropped if a signed
active SRH is preceded by either:

  - an ignored routing header (type != 4, SL == 0), or
  - an exhausted outer SRH, for example after End.B6 or inline SRH
    insertion.

The drop happens because seg6_hmac_validate_skb() is given NULL or the
unsigned outer SRH.

With seg6_require_hmac=0, a sender can put an empty non-type-4 routing
header, or an SL == 0 type 4 SRH without a TLV, in front of an active
SRH that carries a bad HMAC TLV. seg6_hmac_validate_skb() sees no TLV
and returns true, so this node never checks the bad HMAC.

With seg6_require_hmac=1 on a domain edge router, there is a further
problem. seg6_hmac_compute() covers neither segments_left nor nexthdr.
An attacker who has seen one valid signed SRH for a source address can
do the following:

  - set segments_left of that SRH to 0;
  - set its nexthdr to NEXTHDR_ROUTING;
  - append a forged, unsigned SRH with SL > 0.

This helper validates only the first SRH, so the packet is forwarded
into the domain. A later hop where the argument is zero goes through
get_and_validate_srh(). It skips the first SRH and executes the forged
one if that hop runs with seg6_require_hmac <= 0.

Switching to IP6_FH_F_SKIP_RH does not look sufficient on its own. For
the last container of a single-SRH NEXT-C-SID packet,
advance_nextseg() has already decremented segments_left to 0 while
DA.Argument is still non-zero. A lookup with IP6_FH_F_SKIP_RH would
find no SRH at all there.

How should the lookup choose the SRH on this path? Should it prefer an
active SRH (SL > 0) when one exists, and otherwise fall back to the
SL == 0 type 4 SRH, skipping ignored non-type-4 routing headers in
both cases?

[Severity: Medium]
With seg6_require_hmac=1, does this check bind the forwarding decision
to anything that was actually authenticated?

seg6_hmac_compute() covers the source address, first_segment, flags,
the HMAC key id and segments[0..first_segment]. It does not cover
ipv6_hdr(skb)->daddr. On the classic End and End.X path that is fine.
advance_nextseg() overwrites daddr with
srh->segments[--srh->segments_left], so the next hop always comes from
the signed segment list.

On the NEXT-C-SID path the next hop comes from DA.Argument instead.
seg6_next_csid_hmac_check() only verifies that some SRH with a valid
HMAC for saddr is present. It does not look at srh->segments_left. It
also does not check that the current daddr is related to the active
entry of the signed segment list. After that,
seg6_next_csid_advance_arg() shifts whatever argument is in daddr, and
input_action_end_finish() or input_action_end_x_finish() routes on the
result.

An on-path attacker can therefore pass this check in two ways. They can
rewrite DA.Argument of a signed packet in flight. Or they can replay any
captured signed SRH for that saddr, even one with segments_left == 0,
with a DA of their choice. Either way they can steer the packet to any
C-SID inside the Locator-Block, for example to skip a service SID or to
land on an End.DT4 or End.DT6 SID. This works even though
seg6_require_hmac=1 is set.

Is seg6_require_hmac=1 meant to authenticate the path taken through
this node? If so, the check probably needs to tie daddr to
srh->segments[srh->segments_left]. I am not sure what that comparison
should look like, because earlier C-SID hops have already shifted
daddr. Could you say how you intend to handle this? If the intent is
only to require that a signed SRH is present, could the commit message
state that DA.Argument is not covered by the HMAC?

[Severity: Medium]
Is this claim in the commit message accurate?

  With the default seg6_require_hmac=0 the behaviour is unchanged, so
  reduced encapsulation and SRH-less NEXT-C-SID packets keep working

Before this patch, the non-zero argument path in end_next_csid_core() and
end_x_next_csid_core() did no SRH parsing and forwarded every packet.
With CONFIG_IPV6_SEG6_HMAC=y, this helper adds two new ways to drop a
packet.

First, seg6_get_srh() can return an ERR_PTR. This happens on a
pskb_may_pull() failure, on a routing header with type != 4 and
segments_left != 0, or when seg6_validate_srh() fails:

net/ipv6/seg6.c:seg6_get_srh() {
    ...
	if (srh->type != IPV6_SRCRT_TYPE_4)
		return srh->segments_left ? ERR_PTR(-EINVAL) : NULL;

	if (!seg6_validate_srh(srh, len, true))
		return ERR_PTR(-EINVAL);
    ...
}

The helper drops the skb before seg6_hmac_validate_skb() runs, so
seg6_require_hmac is never read. Doesn't that mean these packets are
dropped even with seg6_require_hmac=-1? The documentation in
Documentation/networking/seg6-sysctl.rst describes -1 as "Ignore HMAC
field".

Second, with seg6_require_hmac=0, seg6_hmac_validate_skb() still checks
an HMAC TLV if one is present:

net/ipv6/seg6_hmac.c:seg6_hmac_validate_skb() {
    ...
	/* check only if present */
	if (require_hmac == 0 && !tlv)
		return true;

	/* now, seg6_require_hmac >= 0 && tlv */

	hinfo = seg6_hmac_info_lookup(net, be32_to_cpu(tlv->hmackeyid));
	if (!hinfo)
		return false;
    ...
}

A C-SID hop that only shifts the DA argument would now drop a packet with
an HMAC TLV if the key is configured only on other nodes, or if the HMAC
does not match. Before this patch these packets were forwarded. Is that
intended at the default setting?

The SRH parse also happens only under CONFIG_IPV6_SEG6_HMAC. With HMAC
compiled out, the same malformed-SRH packets are still forwarded on this
path. By contrast, decap_and_validate() calls seg6_get_srh()
unconditionally and puts only seg6_hmac_validate_skb() under the ifdef:

net/ipv6/seg6_local.c:decap_and_validate() {
	srh = seg6_get_srh(skb, 0);
	if (IS_ERR(srh))
		return false;
	...
#ifdef CONFIG_IPV6_SEG6_HMAC
	if (!seg6_hmac_validate_skb(skb, srh))
		return false;
#endif
	...
}

Should the handling of malformed SRHs on the NEXT-C-SID path depend on a
Kconfig option?

If these drops are intended, could the commit message describe them? Right
now it says nothing changes at the default setting.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/tencent_0A28E05B355AB17B71C071620BC869EA240A%40qq.com
