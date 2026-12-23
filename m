Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012093;
	b=J7oiSl2bdOBfvvESqV9Ej/wmO9kA8dpWHE+ZerJaa4GlwJoYks6nOEeG5JEOWrOHujDa
	 8zsPZZaGSqmkSIpImI4aasf4jOrnrzvi3jD/I0F4ZTuMGp85oKj6rx3tnqO85reeIwlg0
	 lL7sPadcJdPfRYZy1sb0+3yhbk4qr+JzGFxAOJ6XvmOEOCA0XY3MBVlJ9gHKj5RP2qqBv
	 ar4GRajvg4zVVEqaFu5D3BmM7SkYn0Vdyuo59YMVD3yiwKZNO/WIfFXXX8rMwPlgPjxIB
	 Hf8w+cxH9JUQgD4qIzt96BRXknZbBynlzzGDIETkTcxUtDnz+GRDAbmanHgIO/19CYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012093;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=8psReBuZ2+9bJywXLp8hDMHdzGslhoCBb6dQDxvFJMg=;
	b=p2MksPUlHn/udsW2v52a8hqZVgGC4IkLNjEoYet3Z4jyRfWwf2rVbXjVCd0aLd6Zj4Im
	 DK7pEn/IPUFXpTfaz11UZgWAc1TRmDpCeFCmMBtKMcqL2cULGotzqzMSIjjxlZD7EN67j
	 eBz+uYGt14kA2qDVK404xbN4mT2zKtKuKuIMxtJvfHGykTm4axtPTiQUm8AlDYvMWv6nz
	 mvEeC0+R+pZpPRQgFyhEL+ix4LdwpabqvnRuehFEI+Jm965PF2Mg7CkqVyHR4gJFSNDOQ
	 YrNnB8aPC8Qn9yAbHHlzhXPxNZ77ORsOe7vDxuUbmd9v+2CNX/AC5OpJdqQ4ME/X6Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AVhRuWjn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67F35606A33F;
	Wed, 23 Dec 2026 07:48:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AVhRuWjn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88EE71F000D9;
	Wed, 23 Dec 2026 07:48:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798012093;
	bh=8psReBuZ2+9bJywXLp8hDMHdzGslhoCBb6dQDxvFJMg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=AVhRuWjnh8dp4uJjdPF46TLsR4/sW8lBBpYkIL4e60kgWrSt52TlWTqqPvy4dKfSP
	 hZdGa8rIkRcjLWbXh7q17Birqfxgwc1HYGD9v163ttNCruikJtpIcN86tXKqw8aUP5
	 KDjsNfC5kgxDD7icThB6OBfEOX6lzsEtsXayRkFrawvWhE95jyf1Hg0A45/oJpNCoy
	 yM9mlJNAxfpXSXIX+V6Utf66EBwcO8ZN9guCX9hxJPcxM2iP9wIwkkggt50kp6QSpf
	 Jsny2RIba/N6O9oea0Wmz5EgQKM2C/8PJCv0w7c/APQSSVcgahHk1q3/rQCNNMAY8W
	 j2JSfIthTDb5w==
Subject: Re: [PATCH net v2 04/13] net: ftgmac100: Reload nr_frags after TX
 checksum preparation
From: netdev-bot+sashiko@kernel.org
To: william@wkennington.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org, joel@jms.id.au,
 andrew@codeconstruct.com.au, ryan_chen@aspeedtech.com,
 billy_tsai@aspeedtech.com, jacky_chou@aspeedtech.com,
 benh@kernel.crashing.org, linux-aspeed@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 07:48:12 +0000
Message-ID: <179801209213.179043.15576374230151614809@kernel.org>
In-Reply-To: <20261219070147.2228631-5-william@wkennington.com>
References: <20261219070147.2228631-5-william@wkennington.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message and the new comment describe code that this
  commit does not contain, and they state the trigger too broadly.

--

net: ftgmac100: Reload nr_frags after TX checksum preparation

This patch moves the read of skb_shinfo(skb)->nr_frags in
ftgmac100_hard_start_xmit() to after the ftgmac100_prep_tx_csum() call.
The reason given is that skb_checksum_help() may linearize the skb, which
leaves the cached fragment count stale.

> diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
> index 8994c06cd8d2e..86aaeb0b46a1e 100644
> --- a/drivers/net/ethernet/faraday/ftgmac100.c
> +++ b/drivers/net/ethernet/faraday/ftgmac100.c
> @@ -775,17 +775,17 @@ static netdev_tx_t ftgmac100_hard_start_xmit(struct sk_buff *skb,
>  		goto drop;
>  	}
>  
> -	/* Do we have a limit on #fragments ? I yet have to get a reply
> -	 * from Aspeed. If there's one I haven't hit it.
> -	 */
> -	nfrags = skb_shinfo(skb)->nr_frags;
> -
>  	/* Setup HW checksumming */
>  	csum_vlan = 0;
>  	if (skb->ip_summed == CHECKSUM_PARTIAL &&
>  	    !ftgmac100_prep_tx_csum(skb, &csum_vlan))
>  		goto drop;
>  
> +	/* Read fragment count after csum prep, which may linearize
> +	 * or pull fragments from the skb.
> +	 */
> +	nfrags = skb_shinfo(skb)->nr_frags;
> +

[Severity: Low]
The code change looks correct. Do the new comment and the commit message
match what this revision actually does, though?

The commit message says:

    When TX checksum preparation falls
    back to skb_checksum_help() (which linearizes the skb, for example on
    IPv6 checksums or non-TCP/UDP IPv4) or pulls header bytes, nr_frags
    shrinks or becomes 0.

At this commit ftgmac100_prep_tx_csum() does not pull anything. It reads
the IP header directly:

drivers/net/ethernet/faraday/ftgmac100.c:ftgmac100_prep_tx_csum() {
	if (skb->protocol == cpu_to_be16(ETH_P_IP)) {
		u8 ip_proto = ip_hdr(skb)->protocol;
    ...
	}
	return skb_checksum_help(skb) == 0;
}

The pskb_may_pull() call first appears in the next patch in the series,
"net: ftgmac100: Validate IP header before reading protocol in TX csum".
The same goes for "or pull fragments" in the new comment above.

Also, skb_checksum_help() only linearizes the skb when its frags are
shared:

net/core/dev.c:skb_checksum_help() {
    ...
	if (skb_has_shared_frag(skb)) {
		ret = __skb_linearize(skb);
		if (ret)
			goto out;
	}
    ...
}

This means an ordinary IPv6 or non-TCP/UDP IPv4 CHECKSUM_PARTIAL skb with
private frags keeps its nr_frags, and the old cached value was correct for
it.

The stale count only seems to happen with SKBFL_SHARED_FRAG payloads.
Examples are sendfile, splice, MSG_SPLICE_PAGES and the software GSO
segments built from them. These have to go out over IPv6 or non-TCP/UDP
IPv4 with NETIF_F_SG and NETIF_F_HW_CSUM enabled.

Could the commit message describe the shared frag trigger and drop the
"pulls header bytes" wording? The "or pull fragments" part of the comment
could also move to the patch that adds the pull.

>  	/* Add VLAN tag */
>  	if (skb_vlan_tag_present(skb)) {

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261219070147.2228631-1-william%40wkennington.com
