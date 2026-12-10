Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928176;
	b=3DNWoLi9S3vuGb+XGYCj/xBICfLf7yr7YVYT5Jp+dWmvn7ZFjEDhBHNgTiS4ZQuq0jmz
	 8YeqjO9w2Brsmnuh92e9FDnsQXBEy7O/vcT8A2H6cxHZSwvfKGSwsVLOB6MSrVBKrph/D
	 6u9+548C308OOxCQK9lauYHmdNzDNs6rivxyThF3vJ/koJbtDTEMXVyozNdkuHpYKkKfL
	 7uKZ+qAI162HnDmclNZtfmng24QiKdtzbgeZX2vNXwwn3MlxbBxPMqNbJJid5l3fmIoiZ
	 QC14Dc98uiexqV57rnfoyWfXUVpV874ucsucp+PTMjuha/uA1jlSJeFng0SWkC7Lflw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928176;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=v9mSLh3kfwkT/yynAUSN1GrLy7M0drHkds/rKDxUfS8=;
	b=ioNRuDkC6ggu50/yaRnOfsOljrgPEwUZMYcWk+KwIrFyylddFh1nt3+c5hSicEc7RjwH
	 oJ1id7LLz4Bo9P28W6tRgntzVMZAFrnof0m7mlxK/tN3zkaynGo3Q7B7qDiBFbGxqqDyP
	 MoV4hflLtHFBJls27y8HmL5kB7ySQDhz2f545gh3sS7E8mKkx1hAHAIku8jSTC2exc0yU
	 syRxLQ/L24fQ2JxkrLsUkeb4nXg7aaYqO8yuV7qe2g2L2cO+EEuuiC+rEgh8QN2sozAd7
	 bBa/sSoHK+6aZ51sdQDK8ZdMv3p4NzoGldQMoITw62gGobaasAnE3Z4NQBHEIGQwEbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XUHR+tCk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B130606A31A;
	Thu, 10 Dec 2026 18:42:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XUHR+tCk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A106F1F0092B;
	Thu, 10 Dec 2026 18:42:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796928176;
	bh=v9mSLh3kfwkT/yynAUSN1GrLy7M0drHkds/rKDxUfS8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=XUHR+tCkXot/YFdgPfil5P1Ww6FsEgVE3+QzdSYh6V5zSQrlO6emjE/04FF7ZZiY2
	 HSRtHbaMKw4eXQb/7bGfA2ncHflSDziQXIHrPMJBxcpbcf/RJg+Ih0gdTImDJzJgOc
	 3O5iCoY7+lmLq1KOoWgd17i+NhvihUx6JkD0kpBHv0v4Sa5VeSZC2JGmU95PrUhvJB
	 MHl/3K0DFI3faBPo7fKz1pRtsY6sj6BxDYpabtdlTAq0Sw2h0K7s9Uu/sqQk/7idk9
	 jHlxC5j8xDu0BsL+Da9Z8E/xxBpE2YXGpcrh5bY+gKbGrX+SF8kzmHEgLFwx4xk06e
	 fjGyRV9/XeOgw==
Subject:
 Re: [PATCH net v2 3/3] net/packet: reject oversized skb head allocations
From: netdev-bot+sashiko@kernel.org
To: zhaogongyi@bytedance.com
Cc: netdev@vger.kernel.org, willemb@google.com, jasowangio@gmail.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 yanhaishuang@cmss.chinamobile.com, narcisav.kernel@gmail.com,
 linux-kernel@vger.kernel.org
Date: Thu, 10 Dec 2026 18:42:55 +0000
Message-ID: <179692817518.3148.17898212834002749448@kernel.org>
In-Reply-To: <20261208064041.21819-4-zhaogongyi@bytedance.com>
References: <20261208064041.21819-4-zhaogongyi@bytedance.com>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The Fixes: tag and the commit message name the wrong root
  cause, so stable trees older than v6.6 will not get this fix.

--

net/packet: reject oversized skb head allocations

This commit adds a check in packet_alloc_skb() that rejects requests whose
aligned linear head size, including skb_shared_info, exceeds
KMALLOC_MAX_SIZE. Such requests fail with -EMSGSIZE before
sock_alloc_send_pskb() is called. This avoids the warning from the
pfmemalloc retry in kmalloc_reserve().

> packet_alloc_skb() moves payload beyond the page-fragment capacity into
> the linear head. If the resulting allocation exceeds KMALLOC_MAX_SIZE,
> the retry in kmalloc_reserve() for pfmemalloc reserves can warn.

[ ... ]

> Fixes: ae6db08f8b56 ("net/packet: change packet_alloc_skb() to allow bigger paged allocations")
> Suggested-by: Willem de Bruijn <willemb@google.com>
> Cc: stable@vger.kernel.org

[Severity: Medium]
Is ae6db08f8b56 the only way to get an oversized linear head here?
packet_alloc_skb() has an older branch that puts the whole payload into
the head:

net/packet/af_packet.c:packet_alloc_skb() {
    ...
	/* Under a page?  Don't bother with paged skb. */
	if (prepad + len < PAGE_SIZE || !linear)
		linear = len;
    ...
}

This branch dates from bfd5f4a3d605 ("packet: Add GSO/csum offload
support").

In packet_snd(), linear is computed as:

	linear = __virtio16_to_cpu(vio_le(), vnet_hdr.hdr_len);
	linear = max(linear, min_t(int, len, hard_header_len));

On a device with hard_header_len == 0, such as an IFF_TUN tun device,
linear is 0 when the vnet header also has hdr_len == 0.
__packet_snd_vnet_parse() only rejects hdr_len > len, and it raises hdr_len
only when VIRTIO_NET_HDR_F_NEEDS_CSUM is set. So hdr_len == 0 is accepted.

With a non-zero gso_type, packet_snd() skips the MTU check:

	if (!vnet_hdr.gso_type &&
	    (len > dev->mtu + reserve + VLAN_HLEN + extra_len))
		goto out_unlock;

That leaves len bounded only by the sendmsg iov size. The !linear branch
then sets linear = len, so a head of prepad + len bytes is requested along
this path:

packet_snd()
  packet_alloc_skb()
    sock_alloc_send_pskb()
      alloc_skb_with_frags()
        kmalloc_reserve()

The tree before ae6db08f8b56 has the same linear computation in
packet_snd(), the same !linear branch, and the same pfmemalloc retry in
kmalloc_reserve(). It looks like the warning can be triggered there too.

The new SKB_HEAD_ALIGN() check comes after both assignments, so in mainline
it covers both paths. However, ae6db08f8b56 was first released in v6.6 and
it is the only Fixes: tag. Would stable backports then skip older trees
such as 6.1, which stay exposed through the !linear path? Those trees would
also need an adapted backport, because the ae6db08f8b56 context lines are
missing there.

Should the Fixes: tag also reference bfd5f4a3d605? Should the commit message
also mention the linear == 0 case?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208064041.21819-1-zhaogongyi%40bytedance.com
