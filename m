Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798103999;
	b=1fFiQ1wLOUV6xNsTV4m8fDBQn2BN8xbhQ4iNdIzAAHDLPqyKOc2V8HM5IHltdwslEeeW
	 ytLH9c8FaeynnUTB4Q8WimKkTy4takpdKDjd9qdlSdDlDllJoGZnMsv8r2IgRtAdxqUOL
	 sGenCBMxXUXQzq1ccAoXqWHkGi6LQ/ZR2soAWo353K/hCyZcun4Wrt/bsiYFMeMxUvNrW
	 gy9apz5NlVTXMQbUrqnKoABBlNvgwDu8EE5lY6lKG6/J8P8BmVxxEUA/o9bHJ7Q55hqDj
	 0cBrBJO2pT7zgD3R/Vy9zIdexM7Ds0z1Bf2hna1ExF1I+5o/oGcrj7N2RlnnSlXkdww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798103999;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=omP9i7JaCevaWaMFo7z+omnyAK3YTXSDmiQELOx3IwI=;
	b=wlM/xPOF5J0ZwCEIUpAVmfKYr0WwYuFhCi/9+iAkIe5ZpyK1NJl/joqCIHreDH4XZA7+
	 RzD6NIkb8+VIWrrX/dqMXXED/5c3ybJUQqhztpjWvYC62Sl9pYeHW2H8ucSgwimjMmfY/
	 gXDVLTClEpgYIzOrjOMf6ReI8PZFsVqzTIw/p1jZ+jOqryVw9LS4ObPleiRuomrWVi6Kp
	 X3StpeGBLQ+YwZlF5Pt63LURtPVhL9qIKbW2Bkqf8mYg8bLOfC6witX+FDfU228k3ISXx
	 nSp3rk06pjEWCB6JDqCAaKBjZltzGAfBWM6iCU6n+QbelDOcFwv9s6iyzES42bln4IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OIwIxSHg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A536C606A31A;
	Thu, 24 Dec 2026 09:19:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OIwIxSHg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64F1A1F000DA;
	Thu, 24 Dec 2026 09:19:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798103999;
	bh=omP9i7JaCevaWaMFo7z+omnyAK3YTXSDmiQELOx3IwI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=OIwIxSHg7WMTVQjdV2WGW6eyg2Az0n8gP5WzGV/N2l/tgnQiYpepgPxhci0HSKYG4
	 9GkSOMe+NGGGKFze+jFmLugXYizrDXbRRTz6Pz6iHx/7kPKzuMKavcur9IQNnPgFRq
	 BNYimpE2C4kipSJEGerLWVQjpyumLZ1SushA6C0CDdLTSh4emfCU0ycwwl31GwUmRv
	 EvNFWdBf+pYw5LSZwywCRceY5QUFl10nnxH8S/D6USSvGnO1iK1OO5HLp7MIxYIn7i
	 3KpANpVm75VV0dDlrpQi66gYyqVk9Pv+eOZAnSmlWSFeMXbMZkQ6As+tUssdRVf7n5
	 RxQ4dlNgAeEFw==
Subject: Re: [PATCH net v3 04/11] net: ftgmac100: Reload nr_frags after TX
 checksum preparation
From: netdev-bot+sashiko@kernel.org
To: william@wkennington.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org,
 joel@jms.id.au, andrew@codeconstruct.com.au, ryan_chen@aspeedtech.com,
 billy_tsai@aspeedtech.com, jacky_chou@aspeedtech.com,
 benh@kernel.crashing.org, linux-aspeed@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 09:19:57 +0000
Message-ID: <179810399795.179043.8075459546907389070@kernel.org>
In-Reply-To: <20261220083800.1-5-william@wkennington.com>
References: <20261220083800.1-5-william@wkennington.com>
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

- [Low] The code change is correct, but the commit message gets the
  trigger wrong.

--

net: ftgmac100: Reload nr_frags after TX checksum preparation

This commit moves the read of skb_shinfo(skb)->nr_frags in
ftgmac100_hard_start_xmit() so it happens after ftgmac100_prep_tx_csum().
If the skb_checksum_help() fallback linearizes the skb, the TX loop no
longer walks stale frags[] entries.

> When TX checksum preparation falls
> back to skb_checksum_help() (which linearizes the skb, for example on
> IPv6 checksums or non-TCP/UDP IPv4) or pulls header bytes, nr_frags
> shrinks or becomes 0.

[Severity: Low]
The code change looks right, but is this description of the trigger
accurate?

skb_checksum_help() only linearizes when the skb has shared frags:

net/core/dev.c:skb_checksum_help() {
    ...
	if (skb_has_shared_frag(skb)) {
		ret = __skb_linearize(skb);
		if (ret)
			goto out;
	}
    ...
}

So an IPv6 or non-TCP/UDP IPv4 CHECKSUM_PARTIAL skb with private frags
keeps its nr_frags.

The only other change it makes to the skb is skb_ensure_writable(). A
check that the write stays inside the linear area comes right before it:

	if (unlikely(offset + sizeof(__sum16) > skb_headlen(skb))) {
		...
		goto out;
	}
	ret = skb_ensure_writable(skb, offset + sizeof(__sum16));

Because write_len is within skb_headlen(), pskb_may_pull() never pulls
frag data. The pskb_expand_head(skb, 0, 0, GFP_ATOMIC) done for cloned
skbs also keeps every frag.

Can the "pulls header bytes" case ever reduce nr_frags?

The real trigger looks narrower. It needs an skb that
ftgmac100_prep_tx_csum() passes to skb_checksum_help() (IPv6 TCP/UDP, or
IPv4 with another L4 protocol) and that also carries shared frags.

tcp_sendmsg_locked() sets SKBFL_SHARED_FRAG for MSG_SPLICE_PAGES and
sendfile. ftgmac100 enables NETIF_F_HW_CSUM and NETIF_F_SG by default on
AST2500, and on AST2600 when NC-SI is not used.

> Using the stale nfrags count then iterates past the valid entries in
> skb_shinfo(skb)->frags[], mapping garbage or freed pages and corrupting
> TX descriptors or hanging TX DMA.

On the impact: in that case __pskb_pull_tail() drops the frag page
references and sets nr_frags to 0, but the frags[] entries stay in
place.

The old code would then DMA-map those released pages in the TX loop and
leave the head descriptor without LTS. The NIC could then send the
contents of freed or reused pages on the wire.

Could the commit message name the shared frag trigger (for example, IPv6
TCP sendfile by an unprivileged user) and the possible leak of kernel
memory to the network? That would help stable backporters judge and
reproduce this.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261220083800.1-1-william%40wkennington.com
