Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798041879;
	b=LlCC0hlxpzhjNReBNi8s8iUD7o4VYhRc6cEcT/kyyRaH+/EIpdMCCJzkhY8eXrbSYsA6
	 1TZXUGhQhl52MR2wMZxSh1zsepW+rU3bVVYyjY+TZFss36UoPZedLK+rdohJLG80cNmRw
	 CEbvrMO2l3TVJNuQv9pEJuB24drd1S+LNSx+H9F/fsEIm7J4b3Xo5W9ZIXigaah+CS0Wu
	 wqhNC1M0t+sWEKLNukpR+elQ49kEXaHNMDhSKDir2EkRuC2ooHo5RGno/ApBcZ4esh0lS
	 glTKPJO/P/ywwjEKo5+HOSotdzp//cUFBPPqALJAFdPrOuhxkVbxatNp9kwtdJrB2FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798041879;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=mtG7SUeZTqC/zEHLtQw/oBI11W7obToRUS+Q835qSdE=;
	b=QvJDl9KG5Ub0vVMI+ihqG1Vw1ctCzU3fP1Ix4InkCO5NsmVj53UEP1jIzwI9wLBCSHFY
	 fOEX1JnYXAeNZxZOrTp+JLSvXeFm02jO8kHnH66NWXeioz8ElTaQWGD+afEqLy594R908
	 vQM57wywjDTFGzke4T7W3YSKfe3NV5mmXwqCFtq6cq3jk275aa8KhIxFBMOKiAloQkMjw
	 3g8EvstwiHm6UhTep9zVCsnqe4O64Ghv9Bcscr8gLAr+LEDOhDX4vb0fbj0fg6bB/8oOi
	 DYaajgoWFfQmEfNVVKzphE7KbeRn83PmkTXcID8NVcNBfqYkD6UIXU3a7iFcWyyrVwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GKT3aC3Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41D11606A31A;
	Wed, 23 Dec 2026 16:04:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GKT3aC3Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13F8D1F000D9;
	Wed, 23 Dec 2026 16:04:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798041878;
	bh=mtG7SUeZTqC/zEHLtQw/oBI11W7obToRUS+Q835qSdE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=GKT3aC3QxyPLROyGWn1ZfUZYVlcsOaOrppNd+Lreku4kJK6tSXDsmyPnCVViXRNIO
	 UIMv5BlRsoYmXFmpgg+r3WZRbfsEEKNauhLXAR8Se/FulMACOl/seA3qCiGDwBM7u4
	 FYojN6CCXbM8aZlMBIUS0vSlrxVWtXlXQe7neLqqiINgX47TLKI4e6eRk4rudofY9k
	 xYwNSTLCwPD+s7zjr/WdRv8CGoH1UjIgBhN1GfYXMyVXWthk0Df8xASBBujktEuUbV
	 GS1BsS4CUaPe4FXCzqFhbmwVlz4Vakm27H+KDA7pdnkHejyRrHNiBtCfVXmwYtIvl+
	 X05G8t64UTHkQ==
Subject: Re: [PATCH net-next 1/2] net: ethernet: mtk_eth_soc: do not flush the
 PPE cache after binding an entry
From: netdev-bot+sashiko@kernel.org
To: coderbri@gmail.com
Cc: nbd@nbd.name, lorenzo@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
 pablo@netfilter.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Date: Wed, 23 Dec 2026 16:04:37 +0000
Message-ID: <179804187762.179043.13492314377604842707@kernel.org>
In-Reply-To: <20261220-mtk-ppe-cache-flush-v1-1-a5451d7e5269@gmail.com>
References: <20261220-mtk-ppe-cache-flush-v1-1-a5451d7e5269@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch removes the PPE entry-cache flush after a bind in
  every PPE generation, but the hardware property it relies on was only…
- [Low] After this patch, the dma_wmb() at the end of
  __mtk_foe_entry_commit() (drivers/net/ethernet/mediatek/mtk_ppe.c,…

--

net: ethernet: mtk_eth_soc: do not flush the PPE cache after binding an entry

This commit removes the mtk_ppe_cache_clear() call at the end of
__mtk_foe_entry_commit(), so the PPE entry cache is no longer flushed
after an entry is bound. The commit message says a commit only ever fills
an unbound slot. It also says that flushing at a high bind rate made
long-lived bound flows get relearned on MT7986.

> diff --git a/drivers/net/ethernet/mediatek/mtk_ppe.c b/drivers/net/ethernet/mediatek/mtk_ppe.c
> index c60aac7fcf039..73dd42d47ebb7 100644
> --- a/drivers/net/ethernet/mediatek/mtk_ppe.c
> +++ b/drivers/net/ethernet/mediatek/mtk_ppe.c
> @@ -648,7 +648,9 @@ __mtk_foe_entry_commit(struct mtk_ppe *ppe, struct mtk_foe_entry *entry,
>  
>  	dma_wmb();
>  
> -	mtk_ppe_cache_clear(ppe);
> +	/* No cache flush: the slot was not bound, and the PPE takes up a
> +	 * binding written over an unbound entry without one.
> +	 */

[Severity: Medium]
Is it safe to rely on this on every PPE generation, and not only on
MT7986?

A commit only runs after the PPE has just looked up this exact slot as
unbound. mtk_poll_rx() and mtk_wed call mtk_ppe_check_skb() only for
MTK_PPE_CPU_REASON_HIT_UNBIND_RATE_REACHED.

The PPE also writes the unbound ib1 fields itself
(MTK_FOE_IB1_UNBIND_TIMESTAMP, MTK_FOE_IB1_UNBIND_PACKETS and
MTK_FOE_IB1_UNBIND_PREBIND). So the slot may still be in the PPE entry
cache, possibly dirty, when the CPU writes BIND to DRAM.

The next patch in the series adds MTK_PPE_CACHE_STATE_DIRTY, so the cache
does seem to hold modified lines. Commit 6ed628e598a2 also describes the
PPE keeping an entry it read mid-commit "for as long as the PPE keeps it
cached".

If a PPE keeps using a cached UNBIND copy, the flow would stay on the CPU
path. Nothing would recover from that, because __mtk_ppe_check_skb()
reads the DRAM copy and returns early:

	if (FIELD_GET(MTK_FOE_IB1_STATE, hwe->ib1) == MTK_FOE_STATE_BIND)
		goto out;

mtk_flow_entry_update() would also report the flow as offloaded. If the
PPE writes the dirty line back instead, could that revert the BIND in
DRAM?

The invalidate path in __mtk_foe_entry_clear() still flushes after a CPU
write to a slot the PPE may have cached:

		dma_wmb();
		mtk_ppe_cache_clear(ppe);

The commit message reports testing only on MT7986, run together with the
next patch, plus a comparison with the SDK driver. This bind path also
runs on MT7621 and MT7623 (offload_version 1), MT7622, MT7981 and MT7988.
Has the behaviour been confirmed on those, or could the flush be kept for
the generations that were not tested?

[Severity: Low]
This isn't a bug, but with mtk_ppe_cache_clear() gone, does the
dma_wmb() above still order anything?

The wmb() before the ib1 store already orders the entry body before ib1.
No device-visible access comes after the ib1 store in this function.
After the call, __mtk_ppe_check_skb() continues its loop and
mtk_foe_entry_commit_subflow() just returns.

A barrier does not make the ib1 store visible any sooner. Should the
dma_wmb() be dropped along with the flush, so it does not suggest an
ordering requirement that no longer exists?

>  }
>  
>  void mtk_foe_entry_clear(struct mtk_ppe *ppe, struct mtk_flow_entry *entry)

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261220-mtk-ppe-cache-flush-v1-1-a5451d7e5269%40gmail.com
