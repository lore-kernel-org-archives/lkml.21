Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904914;
	b=1fNJ5ZUW8Ocxm9M+z94Yw64yOCUttvzOOAimC82Nsr65ULsQtiFS2x9UrTPEMQr+8rg2
	 wJL9SlIMTc3WWSl+m94TMLc2XnfRdFzB3c7pjL+yiWA+VipebePqKyrPF/257y2fPa4RA
	 ya9UjCJCueOU7ZplG61IHxVN/7Y6OD+k75UjpQ8aek4wBVBIijl2CMpRazkrywFbjTiSm
	 uxxQ6gE5LoGDGqMelmaGy15DHvu2fWACrlceY4zIgiEZm6+eTkFDvyv6kgjRJkVOKJb2s
	 gwLOkeDyMAQx+282lnrEQ5Rv5eS7Ccflw4NrDdOUKY8Oix4DJkGOgLnuBCIAula0lZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904914;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=tEq3KcI4p9RdoGfgMZICGFvzhxFcPPoUBcliQCPhMNM=;
	b=vDxkzaHKh3sC8Ep7R1Z7wFpd+Hfi6NxNVEBylR/XK4CyY1qNpUeSzTxPG2xiKGqGTKyH
	 Kqtt5yIfTLff/6u/9vDmJZg2bnxzc1dmDaL5PrNHEH/hdBndLdQi9PD/05LkcDIY5wL7N
	 O1fMO2Bjyw2Ar1i4TUfl++VOeOH8ROqx0INVMeULXFU6GwAd7RnvKHxrAOyGFqfWwpTki
	 1X4/41hwuslPBJutxq6RNmbs6QFia7Vh9h+6VZkeB1OBwiuhI3YpAdHiZg7cGLGsNk/29
	 7iuP7j59HaDRIjptrDDV8Gym6TQupU/0PbegFhZ03cRlTd5gPiTHkT7Nnpbj4LZ4rQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDTXiyFC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFC19606A329;
	Thu, 10 Dec 2026 12:15:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDTXiyFC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7348A1F00A06;
	Thu, 10 Dec 2026 12:15:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904914;
	bh=tEq3KcI4p9RdoGfgMZICGFvzhxFcPPoUBcliQCPhMNM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=gDTXiyFC8nnGoIrz4legL83eupOtR4euY3BjkV1md8CRF8slEKiEjjLbPMIoLnCeH
	 C4FcGueSwNmWtppfqpjF8rsY3IxFcrhaBEjTjkLhoc8hrMTEb4359snz8MMKNNvffa
	 9D/BXpq2Q15uOE+H2U3nVZ5zUZEIzOxRVfqj1ktvQ1C/1zU5Gvk7afhsR4exb5FXBn
	 n8R/hjGDSYA3ZY85ys9Ytay//Dv7k6UvyMTI/ADCMjXvuZPWENl+SvGSJZ6DuNEHdj
	 5SQEu0Qcq/lfVE3AjRkCsXqfmuHBcBIQsBsVas8qMv9t0xLmbn4QpoEqq7BbGyyhX7
	 fohZz1smSDSEQ==
Subject: Re: [PATCH net-next 1/3] dt-bindings: net: airoha: npu: add DMA pool
 memory region
From: netdev-bot+sashiko@kernel.org
To: gilroyscott1970@gmail.com
Cc: netdev@vger.kernel.org, lorenzo@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 pawlik.dan@gmail.com, zhengping.zhang@airoha.com
Date: Thu, 10 Dec 2026 12:15:12 +0000
Message-ID: <179690491298.3148.2533095225684207829@kernel.org>
In-Reply-To: <20261207120955.88611-2-gilroyscott1970@gmail.com>
References: <20261207120955.88611-2-gilroyscott1970@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The series handles the EN7581 NPU's 0x80000000-0xbfffffff
  window by attaching an optional 'dma' shared-dma-pool to the NPU…
- [Low] The memory-region/memory-region-names schema has been tightened,
  and the commit message does not say so.
- [Low] The new 'dma' memory-region entry is described only as "Coherent
  DMA pool for buffers shared with the NPU" (airoha,en7581-npu.yaml…
- [Low] dt-bindings: airoha: npu: memory-region-names optional for multi-
  region nodes

--

dt-bindings: net: airoha: npu: add DMA pool memory region

This patch adds an optional "dma" memory-region entry to the EN7581 NPU
binding. The entry is a coherent DMA pool that can follow the firmware
region or the WLAN regions. Its purpose is to keep buffers shared with
the NPU inside the 0x80000000-0xbfffffff window that the NPU can address.

Link: https://lore.kernel.org/r/atCRsquzA1UxSpCc@mediatek.com

> diff --git a/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml b/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
> index aefa19c5b4246..85d1b2b58d6df 100644
> --- a/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
> +++ b/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
> @@ -42,22 +42,35 @@ properties:
>        - description: wlan irq line5
>  
>    memory-region:
> -    items:
> -      - description: NPU firmware binary region
> -      - description: NPU wlan offload RX buffers region
> -      - description: NPU wlan offload TX buffers region
> -      - description: NPU wlan offload TX packet identifiers region
> -      - description: NPU wlan Block Ack buffers region
> -    minItems: 1
> +    oneOf:
> +      - items:
> +          - description: NPU firmware binary region
> +          - description: Coherent DMA pool for buffers shared with the NPU

[Severity: Medium]
Does this pool cover all the coherent buffers that the NPU writes? A
shared-dma-pool attached to the NPU node only serves
dma_alloc_coherent() and dmam_alloc_coherent() calls made on the NPU
device.

The PPE flow-stats table is allocated on the ethernet device instead:

drivers/net/ethernet/airoha/airoha_ppe.c:airoha_ppe_init() {
    ...
		ppe->foe_stats = dmam_alloc_coherent(eth->dev, foe_size,
						     &ppe->foe_stats_dma,
						     GFP_KERNEL);
    ...
}

Its bus address is then passed to the NPU firmware:

airoha_ppe_offload_setup()
    npu->ops.ppe_init_stats(npu, ppe->foe_stats_dma, ppe_num_stats_entries)
        airoha_npu_ppe_stats_setup()
            ppe_data->stats_info.foe_stats_addr = foe_stats_addr;

The address goes out in the PPE_FUNC_SET_WAIT_FLOW_STATS_SETUP mailbox
message. foe_stats_dma is never written to any PPE/FE register. The host
reads ppe->foe_stats[index].packets/bytes as the upper 32 bits of each
flow counter. Taken together, this suggests the NPU is the one writing
this buffer.

eth->dev only has a 32-bit DMA mask, so on a 2 GiB board nothing keeps
this allocation below 0xc0000000.

Take EN7581 with CONFIG_NET_AIROHA_FLOW_STATS=y and DRAM above
0xc0000000. If foe_stats lands above the window, could the NPU's stats
writes alias into the lower 1 GiB and corrupt unrelated memory?

The rest of the series seems to cover the other shared buffers:

- The mailbox messages now use a coherent buffer from the pool ("net:
  airoha: npu: use coherent memory for mailbox messages").
- The FOE table is written through PPE registers rather than through
  the NPU.
- dma-ranges and restricted-dma-pool were ruled out because of the
  swiotlb cost on TX.

That leaves the flow-stats table as the one shared coherent buffer this
pool can't serve. Would it work to allocate foe_stats on the NPU device,
so that it also comes from this pool?

> +        minItems: 1
> +      - items:
> +          - description: NPU firmware binary region
> +          - description: NPU wlan offload RX buffers region
> +          - description: NPU wlan offload TX buffers region
> +          - description: NPU wlan offload TX packet identifiers region
> +          - description: NPU wlan Block Ack buffers region or coherent DMA
> +              pool for buffers shared with the NPU
> +          - description: Coherent DMA pool for buffers shared with the NPU

[Severity: Low]
With this change the fifth memory-region entry no longer has a fixed
meaning. It can be the Block Ack buffers or the DMA pool. The pool
itself can sit at index 1, 4 or 5 depending on the layout. The only
thing that tells these apart is memory-region-names.

The binding still only requires compatible, reg, interrupts and
memory-region. A node with, say, five memory-region phandles and no
memory-region-names passes dt_binding_check. Nothing in the DT then
says whether index 4 is ba or dma.

The driver doesn't fall back to positions either.
airoha_npu_wlan_init_memory() looks up pkt, tx-pkt, tx-bufid and ba by
name. Later in the series, airoha_npu_reserve_mem_region() only
attaches the pool when memory-region-names contains "dma", through
of_reserved_mem_device_init_by_name().

So without names the pool is silently ignored and WLAN offload setup
fails, while the schema reported nothing wrong. Since the pool exists
to keep shared buffers inside the NPU's addressable window, silently
skipping it is the worst outcome.

Before this patch each index had a single meaning, so the names were
redundant as far as the DT ABI was concerned. Now that position is
ambiguous, should the binding require memory-region-names whenever
memory-region has more than one entry?

An if/then on memory-region minItems: 2 that adds memory-region-names
to required would keep existing firmware-only nodes valid. It would
also reject the ambiguous layouts.

[Severity: Low]
Should these descriptions say that the referenced reserved-memory node
must be a shared-dma-pool, and that it must lie entirely within
0x80000000-0xbfffffff?

That window is the reason this region exists. dt-schema can't check
where the referenced node sits in physical memory, so the binding text
is the only place this constraint can be recorded.

On the driver side of the series, airoha_npu_reserve_mem_region()
attaches whatever pool the DT names and does not check where it is:

    err = of_reserved_mem_device_init_by_name(dev, dev->of_node, "dma");

Suppose a pool is placed above 0xbfffffff or straddles the boundary.
dt_binding_check still passes and probe reports no error. The NPU rings,
HW-RRO buffers and mailbox buffers would then come from addresses the
NPU decodes as aliases in the lower 1 GiB.

> +        minItems: 4
>  
>    memory-region-names:
> -    items:
> -      - const: firmware
> -      - const: pkt
> -      - const: tx-pkt
> -      - const: tx-bufid
> -      - const: ba
> -    minItems: 1
> +    oneOf:
> +      - items:
> +          - const: firmware
> +          - const: dma
> +        minItems: 1
> +      - items:
> +          - const: firmware
> +          - const: pkt
> +          - const: tx-pkt
> +          - const: tx-bufid
> +          - enum: [ ba, dma ]
> +          - const: dma
> +        minItems: 4

[Severity: Low]
This isn't a bug, but the oneOf split rejects some layouts the old
schema accepted. The old schema was a single 5-entry items list with
minItems: 1, so any prefix was valid, for example [firmware, pkt] or
[firmware, pkt, tx-pkt].

With the new branches:

- a 3-entry list matches neither the 1-2 entry branch nor the 4-6
  entry branch
- a 2-entry list must now end in dma rather than pkt

DTs with these layouts passed dtbs_check before this patch and fail it
now. The commit message says:

  "The firmware region stays first for existing users."

That reads as a purely additive change. Could the commit message say
that these partial layouts are no longer accepted?

The impact looks limited to schema validation. The driver looks regions
up by name, WLAN init needs pkt, tx-pkt and tx-bufid together, and no
in-tree DTS has an NPU node.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207120955.88611-1-gilroyscott1970%40gmail.com
