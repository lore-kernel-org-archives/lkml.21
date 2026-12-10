Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904917;
	b=ttbsMSCL2t0jQxjymEfFZqLQtLPlyKBdDjC6NKiPRVhjy1VSEVPW/j09Ct6eJMHEzhN1
	 02SSK9Gau2v3pLWKh2IxDe1M8yGbhJOO4bOvA0SOYX3ANK9f79Y1W6ZK1wjIoLgwM/Ves
	 a/inho4RrbHIlrmdOKG0y9+dcswkEZ4aQ4fV3rBU5V2olv7WxKC7fV/K8/zF4JCVQf910
	 IUUhszPHsw4AY0NsdBK08EH4Jio/fZb49CoxuzSQkG+8eNeQQcxxuklRWzWYivo+a8SzK
	 YuwTtjhdOzEbL/FORGsxk+ipgh4JXA+7TvkgwXn4RvM8J9vTP18hH9sLDl+zpeHPJnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904917;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=y5WvJQoLDoPj8IxO7NzP2F346ox5KQNq9ZBNISf8rYM=;
	b=xPQRgiYUFZrNogwE4MSGAWLrxUqL2PdloEWHjULd3KXVW4wPtoVtuZfsy6kHecPvQf8N
	 edkjC73+6qhk0nPEXzJKiJqIHZzk6Rg00avrFI4piId595YB2hMxBwwBZTIOG5ar1E1Er
	 d9j6JH9YppcRdmydMLyMl+qKSNhEvlLktEmBsOy4cR/cu05jw1bICS6NfW7ZDIrqSspup
	 RxaB5v8DlaTwsIBRHw/p7uLlZ9XyTfOAWOf/3PIbP6NlPgSXDfe7s4CGMwxNE3RbpydJR
	 nAVvYJCOgI8I1GreY7hAxIfpbdaLtH267B17iLXgAtq3/jDupjPH8IdB9P7L889EdDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SuDnWtu3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5DE7606A691;
	Thu, 10 Dec 2026 12:15:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SuDnWtu3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA1661F00A1B;
	Thu, 10 Dec 2026 12:15:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904917;
	bh=y5WvJQoLDoPj8IxO7NzP2F346ox5KQNq9ZBNISf8rYM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=SuDnWtu3ZkI4R6f4zg9siSMEFsz1v6rWAOnQJNeloHH4cpSMVuNjj3zlQuOux0LS6
	 gYInr/ClkKsN1f23V+ZBoH1GabxBLsQOWm60+yv8Pgb7Ccg7ebiK0vTHn2lVYxf14N
	 IpWZ7oAjl4vtGMnsXiyClAQlfn1BRHM/l1M+P1LF2kJpxhJwGvvgbPiT1UmF9jHCDe
	 fjttGHZt0+5vO/crf1t3uzRqq5E3UhzXgWuSLdS+DATKUc7uCxVEJps7p7cQ6k/gd6
	 OyX0CE9QOO9zqDruKaYuiRzEqqc78Dn4dJt3EJwMpF+xecRFzUpmE7cx6G7Hmm9mDB
	 OhT2tdM//2wNg==
Subject: Re: [PATCH net-next 3/3] net: airoha: npu: use coherent memory for
 mailbox messages
From: netdev-bot+sashiko@kernel.org
To: gilroyscott1970@gmail.com
Cc: netdev@vger.kernel.org, lorenzo@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 pawlik.dan@gmail.com, zhengping.zhang@airoha.com
Date: Thu, 10 Dec 2026 12:15:16 +0000
Message-ID: <179690491627.3148.8857666894910096017@kernel.org>
In-Reply-To: <20261207120955.88611-4-gilroyscott1970@gmail.com>
References: <20261207120955.88611-4-gilroyscott1970@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch only fixes the mailbox addressing when the device
  tree declares the optional "dma" reserved-memory pool.
- [Low] The patch fixes a user-visible bug on real hardware: on W1700K +
  MT7996, WLAN_FUNC_GET_WAIT_NPU_VERSION reads back 0.0 and mt76 does…
- [Low] airoha_npu_probe() allocates a coherent mailbox buffer for every
  one of the NPU_NUM_CORES (8) cores.

--

net: airoha: npu: use coherent memory for mailbox messages

The mailbox buffer passed to the NPU is now a coherent buffer allocated per
core at probe time. The old code made a streaming mapping of the caller's
kzalloc() buffer, which could bounce through swiotlb outside the NPU's
addressable window. A new __airoha_npu_send_msg() takes an optional reply
buffer, so only GET callers and airoha_npu_ppe_stats_setup() copy the
response back.

Link: https://lore.kernel.org/r/20260809152813.585797-1-pawlik.dan@gmail.com
Link: https://lore.kernel.org/r/atCRsquzA1UxSpCc@mediatek.com

> On W1700K + MT7996 this makes
> WLAN_FUNC_GET_WAIT_NPU_VERSION read back 0.0 and mt76 does not bind
> NPU offload.

[Severity: Low]
This fixes a user-visible failure on real hardware. Should it carry a Fixes:
tag?

git blame on the baseline shows that the streaming dma_map_single() and
dma_unmap_single() of the caller's buffer in airoha_npu_send_msg() come from
commit 23290c7bc190 ("net: airoha: Introduce Airoha NPU support"). Commit
6f884eb87a79 only changed the direction to DMA_BIDIRECTIONAL.

The fix only fully works once the optional "dma" pool from earlier in this
series is in place:

  dt-bindings: net: airoha: npu: add DMA pool memory region
  net: airoha: npu: attach a coherent pool in the NPU window

Could the commit message mention that dependency for backporters?

> diff --git a/drivers/net/ethernet/airoha/airoha_npu.c b/drivers/net/ethernet/airoha/airoha_npu.c
> index 00f4e30550c3e..93bd22377565f 100644
> --- a/drivers/net/ethernet/airoha/airoha_npu.c
> +++ b/drivers/net/ethernet/airoha/airoha_npu.c

[ ... ]

> @@ -161,23 +167,32 @@ struct wlan_mbox_data {

[ ... ]

> +	/*
> +	 * The NPU only reaches DRAM at 0x80000000-0xbfffffff; a streaming
> +	 * mapping of the caller buffer may bounce through swiotlb outside
> +	 * that window. Use the probe-time coherent buffer, which comes from
> +	 * the NPU DMA pool when one is declared.
> +	 */
> +	spin_lock_bh(&core->lock);
>  
> -	regmap_write(npu->regmap, REG_CR_MBQ0_CTRL(0) + offset, dma_addr);
> -	regmap_write(npu->regmap, REG_CR_MBQ0_CTRL(1) + offset, size);
> +	memcpy(core->buf, data, len);
> +
> +	regmap_write(npu->regmap, REG_CR_MBQ0_CTRL(0) + offset, core->addr);

[Severity: Medium]
The comment says the buffer comes from the NPU DMA pool "when one is
declared". What happens when no pool is declared?

If memory-region-names has no "dma" entry, airoha_npu_reserve_mem_region()
returns without attaching a pool:

	if (of_property_match_string(dev->of_node, "memory-region-names",
				     "dma") < 0)
		return 0;

The binding makes the "dma" entry optional, and the binding example does not
declare it. There are also no in-tree DTS users of airoha,en7581-npu or
airoha,an7583-npu, so no existing DT has the pool.

Without a pool, the dmam_alloc_coherent() calls in airoha_npu_probe() fall
through to the generic allocator. The only limit is
dma_set_mask_and_coherent(dev, DMA_BIT_MASK(32)), which allows addresses up
to 0xffffffff.

core->addr is then written into REG_CR_MBQ0_CTRL(0) without any check
against 0x80000000-0xbfffffff. If it lands at or above 0xc0000000, would the
NPU read commands from, and write replies into, an aliased address in the
low 1 GiB?

That is the failure described in the commit message, and it could also
corrupt unrelated memory. It would now hit every mailbox message, including
the PPE foe_commit path.

Whether the generic allocator returns such an address depends on page
placement. The old swiotlb path had the same problem, so this is no worse
than before, but the patch does not close the gap either.

Could probe check core->addr through core->addr + AIROHA_NPU_MBOX_SIZE
against the NPU window and fail or warn? Another option is to require the
"dma" pool on SoCs with this limit.

[ ... ]

> @@ -801,6 +824,15 @@ static int airoha_npu_probe(struct platform_device *pdev)
>  	if (err)
>  		return err;
>  
> +	for (i = 0; i < ARRAY_SIZE(npu->cores); i++) {
> +		struct airoha_npu_core *core = &npu->cores[i];
> +
> +		core->buf = dmam_alloc_coherent(dev, AIROHA_NPU_MBOX_SIZE,
> +						&core->addr, GFP_KERNEL);
> +		if (!core->buf)
> +			return -ENOMEM;
> +	}

[Severity: Low]
This allocates a coherent buffer for each of the NPU_NUM_CORES (8) cores.
__airoha_npu_send_msg() only ever uses core 0:

	struct airoha_npu_core *core = &npu->cores[0]; /* FIXME: core */

Are the other seven buffers needed?

__dma_alloc_from_coherent() hands out whole pages, so each 256-byte request
takes at least one page from the "dma" reserved pool. That is 8 pages where
1 would do: 32 KiB with 4K pages, or 512 KiB with 64K pages.

When a device pool is attached, dma_alloc_from_dev_coherent() does not fall
back to the generic allocator if the pool is exhausted. The unused buffers
therefore come out of a pool that has no fallback, and they give probe one
more way to fail with -ENOMEM.

>  	err = airoha_npu_run_firmware(dev, base, &res);
>  	if (err)
>  		return err;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207120955.88611-1-gilroyscott1970%40gmail.com
