Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798146030;
	b=pIZHPHF8a044sovIZwfYJUkRKBATCYnLF/X+whCpI1vjdgG1D4jdvhauyO69ZfuzD9hi
	 L/6DMl292rW2Xa5flZaC3WolSCF67iukTCluYkSKNxKLEIXKsSmbkpOyDcAI9V0D1u9FA
	 S/acAKr6tX/sewOKMcRlEfR7LehUm1RhzI+V1e1If4Yq+VH6zWzQa3+lFRMTExc0s/yOn
	 vham1UHoiC2olSEiSDR+/JBkf4xO6XBXcnJQhz/MyKHCA2IGnW+k5RRGcP/8R37LsSfx7
	 Hu2gxvf20zQiLiIYvLi6ziiMVun2H6rNn5B7hyNg6mjVHVCBZZv9X8ajG8+kVMyTAWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798146030;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=wdrdYlMnUJlrSA2hirugeCnB7ElEE78aWPC61/lMwU4=;
	b=bo/NMGcqRD/pZiTNRXwDy1YiT14OctZEHu1rU2w3W6/3sX4kLHl5Y0sidLRqWYFU9UD+
	 gTD5WG9cRY+wbEX4pLaNoABACRPSr+8dYuTJKy7ZqprlMhiDGWytpA+23jCR1F2zfS9Kt
	 8OlPmIyxDyJRe9QAWVZw48qWkZR9mi053Wv4nosI/4shB2evz116dLb3UFPQy8f5DFjCH
	 pDhsgEvS0nQsm8aDcJjSMvT4fmbzOL1NKAUzpHiARJ8HlCj0HoePWvOuU9m4pbeR5LuGS
	 g0k3I/2nF1SBgi3kmZfYnarfkUh5RBshIxrITXI5C+yrDfBtunRi097EnMWVShtVHoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M8vef7G3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92058606A31A;
	Thu, 24 Dec 2026 21:00:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M8vef7G3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84A2B1F000D9;
	Thu, 24 Dec 2026 21:00:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798146030;
	bh=wdrdYlMnUJlrSA2hirugeCnB7ElEE78aWPC61/lMwU4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=M8vef7G3dTHzh6/YfGJa3Wle8US4j6hX1b7C9i776zn7wu7ehHI87yZ39kZ4LiX69
	 ivBv3SYOcSsJBCvP2cJViirM14G3fUIrcGMZsN0sJquOpiIdoh0NvxsUto5Ka2pkmc
	 +1VnfB3btakvJMHAs438wn/uxJvj7n6TSFwwn+H8Cd/9eu25uPrumA0DjS/U2U5kDO
	 veGadYhCaSLtGXEJceNMPo8RFk4dh1ZGvwOI/spNvjRcj3WOtAIgc9av/wU7QM+MCS
	 Io8pHcvOdy8C7Vm79Jza4+nvhBk9wVWmd6MzP3EponI4X+vu0ngs1JpV5EGrjytS43
	 8ZAS1i24xiRnw==
Subject:
 Re: [PATCH net v2 1/3] seg6: reject malformed SRH during decapsulation
From: netdev-bot+sashiko@kernel.org
To: 1578597627@qq.com
Cc: andrea.mayer@uniroma2.it, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, dsahern@kernel.org,
 idosch@nvidia.com, horms@kernel.org, stefano.salsano@uniroma2.it,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 21:00:29 +0000
Message-ID: <179814602908.179043.2422945258078681940@kernel.org>
In-Reply-To: <tencent_CFF67F8E46CE3D8137CD8B04637C86464607@qq.com>
References: <tencent_CFF67F8E46CE3D8137CD8B04637C86464607@qq.com>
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

Critical: 0 · High: 1 · Medium: 0 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] seg6_get_srh() only looks at the first Routing Header, because
  it calls ipv6_find_hdr() with flags == 0.
- [Low] The commit message says that before the patch a malformed SRH
  lets a packet bypass "both the Segments Left check and the HMAC…
- [Low] The new comment in seg6_get_srh() (net/ipv6/seg6.c) says "An
  unrecognized Routing Type with SL == 0 must be ignored (RFC 8200…

--

seg6: reject malformed SRH during decapsulation

This patch makes seg6_get_srh() return an error pointer when a Routing
Header is present but can't be parsed or validated. It keeps NULL for the
no-RH case and for a non-type-4 RH with Segments Left == 0. Callers in
seg6_local.c, seg6.c and net/core/filter.c are updated to drop or ignore
the error pointers.

> decap_and_validate() treats NULL as "no SRH" and continues with the
> decapsulation, so a malformed SRH with Segments Left > Last Entry+1 is
> decapsulated instead of being dropped, bypassing both the Segments Left
> check and the HMAC validation required by seg6_require_hmac.

[Severity: Low]
Does the HMAC part of this description overstate the impact? Both before
and after this patch, decap_and_validate() skips both checks for any
packet that has no SRH:

net/ipv6/seg6_local.c:decap_and_validate() {
    ...
	if (srh && srh->segments_left > 0)
		return false;

#ifdef CONFIG_IPV6_SEG6_HMAC
	if (srh && !seg6_hmac_validate_skb(skb, srh))
		return false;
#endif
    ...
}

A sender who can build the malformed-SRH packet gets the same
decapsulation by leaving the SRH out. Sending a valid SRH with SL == 0 and
no HMAC TLV also works.

The next patch in the series, "seg6: enforce seg6_require_hmac on
decapsulation without SRH", says this directly: "Omitting the SRH
therefore bypassed the mandatory HMAC policy." Once that patch makes the
HMAC call unconditional, a malformed SRH folded to NULL would be dropped
under seg6_require_hmac=1 anyway.

Could the commit message describe this as a robustness and RFC
conformance fix, since malformed SRHs are accepted instead of dropped?
Calling it an HMAC policy bypass fix could mislead stable and CVE triage.

> diff --git a/net/ipv6/seg6.c b/net/ipv6/seg6.c
> index 8c2b156c227a7..dd45a333f6f7f 100644
> --- a/net/ipv6/seg6.c
> +++ b/net/ipv6/seg6.c
> @@ -79,28 +79,37 @@ bool seg6_validate_srh(struct ipv6_sr_hdr *srh, int len, bool reduced)
>  struct ipv6_sr_hdr *seg6_get_srh(struct sk_buff *skb, int flags)
>  {
>  	struct ipv6_sr_hdr *srh;
> -	int len, srhoff = 0;
> +	int len, ret, srhoff = 0;
>  
> -	if (ipv6_find_hdr(skb, &srhoff, IPPROTO_ROUTING, NULL, &flags) < 0)
> +	ret = ipv6_find_hdr(skb, &srhoff, IPPROTO_ROUTING, NULL, &flags);
> +	if (ret == -ENOENT)
>  		return NULL;
> +	if (ret < 0)
> +		return ERR_PTR(ret);
>  

[ ... ]

> +	/* An unrecognized Routing Type with SL == 0 must be ignored
> +	 * (RFC 8200 section 4.4); a non-zero SL is an error.
> +	 */
> +	if (srh->type != IPV6_SRCRT_TYPE_4)
> +		return srh->segments_left ? ERR_PTR(-EINVAL) : NULL;

[Severity: High]
Can this NULL return hide a type-4 SRH that comes after the first Routing
Header?

decap_and_validate() and end_flv8986_core() call seg6_get_srh(skb, 0), so
ipv6_find_hdr() stops at the first Routing Header. If that header is a
type 0, 2 or 3 RH with SL == 0, this returns NULL and the later SRH is
never examined.

Consider a packet sent to an End.DX4/DX6/DT4/DT6/DT46/DX2 SID:

  IPv6 | RH type 0, SL = 0 | SRH (SL > 0, or SL > LastEntry+1, or a bad
  HMAC TLV) | inner packet

In decap_and_validate(), srh is NULL. The IS_ERR() check, the
segments_left > 0 check and the srh-guarded HMAC check are all skipped.
Then this code walks past both Routing Headers:

	if (ipv6_find_hdr(skb, &off, proto, NULL, NULL) < 0)
		return false;

	if (!pskb_pull(skb, off))

The packet is then decapsulated and forwarded. The commit message says
this outcome is being removed, but isn't it still reachable with a
one-header prefix?

RFC 8200 section 4.4 says that when a Routing Header is ignored, the node
must "proceed to process the next header in the packet". Here the next
header is the SRH, so the packet should not be treated as having no SRH.

get_and_validate_srh() in the same file uses IP6_FH_F_SKIP_RH, so it finds
the later SRH on the End/End.X/End.T paths. The decap paths do not find
it.

The follow-up patch "seg6: enforce seg6_require_hmac on decapsulation
without SRH" would make seg6_require_hmac=1 drop the NULL srh case. Even
then, the SL > 0 drop and the malformed-SRH rejection would still be
bypassed for every sysctl value. With seg6_require_hmac <= 0, a bad HMAC
TLV in the hidden SRH would also go unchecked.

end_flv8986_core() maps the same packet to SEG6_LOCAL_PKTINFO_NOHDR. That
pktinfo has no flv8986_act_tbl entry, so the packet is dropped there. The
bypass is only in decap_and_validate().

Would it work to move on to the next Routing Header when ignoring a
non-type-4 one, instead of returning NULL?

[Severity: Low]
Is "unrecognized" accurate here? The condition covers every type other
than 4. That includes IPV6_SRCRT_TYPE_2 (MIPv6) and IPV6_SRCRT_TYPE_3
(RPL), which ipv6_rthdr_rcv() in net/ipv6/exthdrs.c does recognize.

Before this patch, those headers failed seg6_validate_srh() and returned
NULL, so decapsulation went ahead. Now a type 2 or 3 RH with SL != 0
returns ERR_PTR(-EINVAL), and decap_and_validate() and end_flv8986_core()
drop the packet.

Dropping seems reasonable, because a decap SID cannot do the processing
that an RH with SL != 0 requires. However, the RFC rule for unrecognized
types doesn't cover these types. Could the comment and the commit message
say "non-SRH Routing Header" and give the actual reason?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/tencent_0A28E05B355AB17B71C071620BC869EA240A%40qq.com
