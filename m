Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904916;
	b=Qi5pGgpgTZTmTC74AMlb4o1wf3IouOY2Wrtv7lMAFFN1VrbaG3pEAnAzav3YoG8nnv/T
	 DoBAzO8WiphqWAjxtZOLgLrdvMwvfBvt/1equaNCvd6mcd5VnjBSVrH0xbftCKs4K62UC
	 SCGmt+RYt53slJS6gwd6DAK8DyqejmnCHeeQOuNL2L40TxGjZ9RDXCNS9iPbgNbYiB5wI
	 PPDum669X3oR8u1TdIQnV03Ft6qmDWeQC1Edo+GDusKgGFIjqIFLfJq9sXx2xjOK0JeND
	 MrjR6CO4KzCireM4HF9bDfQkrZoUmaHILlTmD26YllclF+4957RhKGWnqRHpsMmQdJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904916;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Fq2Ti5DXNxEVLK02y32WgE8YjYoKl8uGOIKFe0W5Ho8=;
	b=OZktNu3dkV6u9vEF4XE1MX6CY1z6+szV53PYMgoGxiWFpf2AsAFrd8rmfUeuZTcWf9bi
	 Z7uNJG0EdjlwgDA47KTO2MOH7DYL1MHLKn0s/zsgGjP9/RR/NK25znXUbeGHbFf5d+IsX
	 JHJcnO5n+7cI0qt+kgL9SVwK0pXp9flmkU9LGo58CmsRIccC9bOeOEI9xHU2daG97Chgz
	 uiSML1XyvrlxEbu7NnkgLDBrjUrY601WmKYcZ0QnMYZz9ME4u41g99vlAPA/2HHJEhHV9
	 8WNDL7D9vjvADCxGdT0cvUdMUGQCCTOUjc+FgFr+nXhCPAv1pQWT7gGmJgginnXldUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sagfscm6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5219D606A68B;
	Thu, 10 Dec 2026 12:15:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sagfscm6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B71D1F00A11;
	Thu, 10 Dec 2026 12:15:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904916;
	bh=Fq2Ti5DXNxEVLK02y32WgE8YjYoKl8uGOIKFe0W5Ho8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Sagfscm6HViqW10kOFCunJE1XTBcL6hKsC0sAPen2wUN7gTKuo8m5W0XgRh0jK6fc
	 B553SDThsbIYQVHojRZbAlwuZmuLEgg4izvtCGPx4Pai+IXxu4maPs7V6FHAYkVlVM
	 jMhjUZ3L2t4rXJvALT8WLDL5X02xo2X1zDEuOIO/bGy3J38Jr5TYAec2kOTakngAZq
	 AK2OIiuCh8xykbQvlrxyQcmtolO4NB0uz+PWwX2SUJJctRzq6u368wdoMWIJkAzMvn
	 LOuQAcl7C0wHsDRUdhctJmbMkrxOQ9JQgEhauQH+mAwNBe63DK8W002pRo9DnDdd/v
	 omHQ0CBFF9eBA==
Subject: Re: [PATCH net-next 2/3] net: airoha: npu: attach a coherent pool in
 the NPU window
From: netdev-bot+sashiko@kernel.org
To: gilroyscott1970@gmail.com
Cc: netdev@vger.kernel.org, lorenzo@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 pawlik.dan@gmail.com, zhengping.zhang@airoha.com
Date: Thu, 10 Dec 2026 12:15:14 +0000
Message-ID: <179690491475.3148.15887349878694486335@kernel.org>
In-Reply-To: <20261207120955.88611-3-gilroyscott1970@gmail.com>
References: <20261207120955.88611-3-gilroyscott1970@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The PPE flow-stats buffer is shared with the NPU, but the new
  NPU coherent pool does not cover it.
- [Medium] airoha_npu_reserve_mem_region() attaches a fixed-size coherent
  pool to the NPU device with no fallback once full.

--

net: airoha: npu: attach a coherent pool in the NPU window

If the EN7581 NPU node has an optional "dma" reserved-memory region, this
commit attaches it to the NPU device as its coherent pool. Coherent
buffers allocated on the NPU device, including the ones mt76 allocates
through dma_dev, then come from the 0x80000000-0xbfffffff window that the
NPU can address. Streaming mappings are not affected.

Link: https://lore.kernel.org/r/atCRsquzA1UxSpCc@mediatek.com

> diff --git a/drivers/net/ethernet/airoha/airoha_npu.c b/drivers/net/ethernet/airoha/airoha_npu.c
> index edec6b1118956..00f4e30550c3e 100644
> --- a/drivers/net/ethernet/airoha/airoha_npu.c
> +++ b/drivers/net/ethernet/airoha/airoha_npu.c
> @@ -693,6 +693,31 @@ static const struct regmap_config regmap_config = {

[ ... ]

> +static int airoha_npu_reserve_mem_region(struct device *dev,
> +					 struct resource *res)
> +{
> +	int err;
> +
> +	err = of_reserved_mem_region_to_resource(dev->of_node, 0, res);
> +	if (err)
> +		return err;
> +
> +	if (of_property_match_string(dev->of_node, "memory-region-names",
> +				     "dma") < 0)
> +		return 0;
> +
> +	err = of_reserved_mem_device_init_by_name(dev, dev->of_node, "dma");

[Severity: High]

Does this pool cover every coherent buffer that the NPU writes to? The
PPE flow-stats buffer looks like it is shared with the NPU, but it is
allocated on the ethernet device, not the NPU device:

drivers/net/ethernet/airoha/airoha_ppe.c:airoha_ppe_init() {
    ...
		ppe->foe_stats = dmam_alloc_coherent(eth->dev, foe_size,
						     &ppe->foe_stats_dma,
						     GFP_KERNEL);
    ...
}

Its DMA address is then passed to the NPU firmware:

airoha_ppe_offload_setup()
  npu->ops.ppe_init_stats(npu, ppe->foe_stats_dma, ...)
    airoha_npu_ppe_stats_setup()
      ppe_data->stats_info.foe_stats_addr = foe_stats_addr;
      (sent with PPE_FUNC_SET_WAIT_FLOW_STATS_SETUP)

The NPU appears to maintain this buffer:

  - airoha_ppe_foe_entry_get_stats() reads ppe->foe_stats[index].packets
    and .bytes as the upper 32 bits of the counters.
  - The driver itself only memsets the buffer, in
    airoha_ppe_foe_flow_stats_reset().

eth->dev has a 32-bit DMA mask and no pool. On the 2 GiB boards with low
DRAM reserved that motivate this patch, can foe_stats end up at or above
0xc0000000?

If it can, on EN7581 with CONFIG_NET_AIROHA_FLOW_STATS, would the NPU
write the stats into the page aliased 1 GiB lower? The upper halves of
the counters reported to TC/flowtable would then also be wrong.

[Severity: Medium]

The pool has no fallback once it is full. Can repeated mt7996 bind cycles
use it up?

mt76_npu_init() sets dev->dma_dev = npu->dev. mt76 then makes devres
allocations on the NPU device that its own teardown never frees:

drivers/net/wireless/mediatek/mt76/dma.c:mt76_dma_alloc_queue() {
    ...
	q->desc = dmam_alloc_coherent(dev->dma_dev, q->ndesc * size,
				      &q->desc_dma, GFP_KERNEL);
    ...
}

drivers/net/wireless/mediatek/mt76/mt7996/npu.c:mt7996_npu_hw_init() {
    ...
		if (!dmam_alloc_coherent(dev->mt76.dma_dev, 256 * size,
					 &dev->npu_txd_addr[i], GFP_KERNEL))
    ...
		if (!dmam_alloc_coherent(dev->mt76.dma_dev, 256 * 1024,
					 &dev->npu_txd_addr[i + 2],
    ...
}

Only the HW-RRO buffers are released, through mt7996_wed_rro_free() in
mt7996_unregister_device(). Everything else stays on the NPU device's
devres list until the NPU itself unbinds. airoha_npu_get() creates the
link with DL_FLAG_AUTOREMOVE_SUPPLIER, so unbinding mt7996 only removes
the link.

The TXD buffers alone are about 1.25 MiB per probe on MT7996 and about
2.5 MiB on the other chips, plus the ring descriptors. Each of these
cycles would then permanently take part of the 16 MiB pool:

  - rmmod/modprobe of mt7996e
  - PCIe remove/rescan
  - sysfs unbind/bind

The commit message gives a working set of about 10.7 MiB. Would mt7996
probe start failing with -ENOMEM after a few cycles? The mailbox
allocations come from the same pool, so they would be affected too.

Before this patch, the same leak only used general memory and later
probes still worked.

> +	if (err)
> +		return err;
> +
> +	return devm_add_action_or_reset(dev, airoha_npu_rmem_release, dev);
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207120955.88611-1-gilroyscott1970%40gmail.com
