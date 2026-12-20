Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727727;
	b=KIoZAzkHk31PVISmsjrIp2UBs4xWXfrLiJSyAZ0cIy0sANRrppdItBqF+ZanG9BPjsr4
	 gGOdmk/zbYZlGDhRY9RNcE4TQiKKZ4sY4gyTf0GzudzPUgwjNTiGhe8Aa4WPcLfy8PU84
	 DyMDxsyNvL3HYDNum99VHOjOpgC4nKyh5FWHvHnDyOlAdVYUxlmeqNB5OzBYzW0ynIyFr
	 RhYFk+7neqfkECUPhTKSSkTWoW0TZrsn7J3h7ihhvB6Ojx3DeufDhEeqbQ4fFJPBLRSUa
	 kXYBaM5WtIi6TRJYYDnmpKErpA1qxeZeGlRnygk74EifCXpliOyTKeqjSuopNp//LTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727727;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=A77z3XTwQ2fl8JKJQ8lV6CSssZSV2pXbr+iXkjwzVZg=;
	b=3CXwvGTXEj4/0/BVYMB2ldTD7HjLyhGgBbbY/Ijf94RMBaFamb9Dy4GD+spyDh6182KZ
	 2FsZoQ25zOtTaIJBhDB2CKT5vjLEZxQnmwik9MeKjF6k/VKJnJTGJDUPppIcQTwlBE4rg
	 YSPW8wLrofExAjEKOHj+bc4O6gg+MH6iQMBU0X/s1dT2VBkbUI96d3y0fChOUHR8Gek6d
	 WX3qPjQy37Iiw9oPUicsPykyg1vPZu3T4v5Skr4/CsuyfE9viRznXjy773mLoY+ecBb0V
	 8emGKNT5Hi5lyeY+5hLVc0XDdBTL3xpDZKRS/c6aXknxoET3dVCkg1KKObS8Q1FTf3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VTHG5fMg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CB51606A691;
	Sun, 20 Dec 2026 00:48:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VTHG5fMg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3129E1F000E4;
	Sun, 20 Dec 2026 00:48:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727727;
	bh=A77z3XTwQ2fl8JKJQ8lV6CSssZSV2pXbr+iXkjwzVZg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=VTHG5fMgACvDoBB1k51aMQvY71xSI9zpTvYKwfAljchWwBAIbA9ohh4GAwQujxxOU
	 4nhJwcDbx1Shi+K5FY8fZOU/obu9LZf9hNEc+UjS57jeHoOBRihbN761r86oEvtcxT
	 ygawxUOkqSyedqxB2RKu0QD7cO3+b16FK/EPdT+iDsBTssVTuKwQnDGPoBf1Z8uct9
	 hPRVaiGQm4pAtrrIWNRl3UxpfqG8p4mEej8R5fChQ30rFjbRt1ya1w0B0K0Z40Ib1D
	 rlk35ixuybdgvuuLM6xGhkmats2tXBorfSeP/REXl3EiCr07q6XpXF0ueWsO9Ca/nO
	 CbcR86Qoc8xWQ==
Subject: Re: [PATCH v36 net-next 4/8] net/nebula-matrix: add chip-wide
 hardware init/deinit implementation
From: netdev-bot+sashiko@kernel.org
To: illusion.wang@nebula-matrix.com
Cc: dimon.zhao@nebula-matrix.com, alvin.wang@nebula-matrix.com,
 sam.chen@nebula-matrix.com, netdev@vger.kernel.org, andrew+netdev@lunn.ch,
 corbet@lwn.net, kuba@kernel.org, horms@kernel.org, linux-doc@vger.kernel.org,
 pabeni@redhat.com, vadim.fedorenko@linux.dev, lukas.bulwahn@redhat.com,
 edumazet@google.com, enelsonmoore@gmail.com, skhan@linuxfoundation.org,
 hkallweit1@gmail.com, linux-kernel@vger.kernel.org
Date: Sun, 20 Dec 2026 00:48:45 +0000
Message-ID: <179772772572.3147.10577794979333521042@kernel.org>
In-Reply-To: <20261218010807.4605-5-illusion.wang@nebula-matrix.com>
References: <20261218010807.4605-5-illusion.wang@nebula-matrix.com>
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

- [Medium] nbl_uvn_init() sets NBL_UVN_QUEUE_ERR_MASK_DIF_ERR_MASK
  (BIT(5)) in the chip-wide NBL_UVN_QUEUE_ERR_MASK register (`mask |=…
- [Low] The NBL_QUIRK_KNOWN_MASK whitelist in nbl_hw_get_quirks() does
  not provide the protection the commit message and the in-code comment…
- [Low] nbl_hw_init_module() programs chip-wide datapath state from a
  port bitmap that is re-read without validation, not from the bitmap…
- [Low] The firmware per-PF cleanup started by the driver_status 1->0
  transition is ordered against the next probe only by fixed…

--

net/nebula-matrix: add chip-wide hardware init/deinit implementation

This commit adds the Leonis chip-wide init_module() and deinit_module()
hooks. On the control PF they program the datapath registers (DPED, UPED,
SHAPING, DSCH, USTORE, DSTORE, DVN, UVN, UQM, PADPT) and drive the
driver_status handshake with firmware. It also adds a firmware quirk word
read and a probe-time clear of a stale driver_status bit.

> diff --git a/drivers/net/ethernet/nebula-matrix/nbl/nbl_hw/nbl_hw_leonis/nbl_hw_leonis.c b/drivers/net/ethernet/nebula-matrix/nbl/nbl_hw/nbl_hw_leonis/nbl_hw_leonis.c
> index 790ba1a955b97..35901ddcfa2af 100644
> --- a/drivers/net/ethernet/nebula-matrix/nbl/nbl_hw/nbl_hw_leonis/nbl_hw_leonis.c
> +++ b/drivers/net/ethernet/nebula-matrix/nbl/nbl_hw/nbl_hw_leonis/nbl_hw_leonis.c

[ ... ]

> @@ -155,6 +183,770 @@ static void nbl_hw_get_fw_eth_map(struct nbl_hw_mgt *hw_mgt, u32 *eth_map)
>  	*eth_map = FIELD_GET(NBL_FW_BOARD_DW6_ETH_BITMAP_MASK, data);
>  }
>  
> +static u32 nbl_hw_get_quirks(struct nbl_hw_mgt *hw_mgt)
> +{
> +	u32 quirks = 0;
> +
> +	/*

[ ... ]

> +	 * The register survives a kexec without FLR, so a word left behind
> +	 * by an older firmware cannot be told apart from a real bitmap by
> +	 * the word alone.  That is what the known-bit whitelist is for:
> +	 * anything outside NBL_QUIRK_KNOWN_MASK is reported and masked off,
> +	 * so a stray bit cannot silently select a non-default UVN prefetch
> +	 * mode.

[ ... ]

> +	nbl_hw_read_mbx_regs(hw_mgt, NBL_LEONIS_QUIRKS_OFFSET, &quirks,
> +			     sizeof(u32));
> +
> +	if (quirks == ~0u || quirks == 0)
> +		return 0;
> +
> +	if (quirks & ~NBL_QUIRK_KNOWN_MASK) {
> +		dev_warn_once(hw_mgt->common->dev,
> +			      "unknown quirk bits 0x%08x, ignoring\n",
> +			      (u32)(quirks & ~NBL_QUIRK_KNOWN_MASK));
> +		quirks &= NBL_QUIRK_KNOWN_MASK;
> +	}

[Severity: Low]
The comment above says the known-bit whitelist stops a stale word, left
behind by a kexec without FLR, from silently selecting a non-default UVN
prefetch mode. Does the mask change anything here?

NBL_QUIRK_KNOWN_MASK is defined as exactly the one quirk bit:

#define NBL_QUIRK_UVN_PREFETCH_ALIGN	BIT(1)
#define NBL_QUIRK_KNOWN_MASK		NBL_QUIRK_UVN_PREFETCH_ALIGN

The only consumer, nbl_uvn_init(), tests only that bit:

	(quirks & NBL_QUIRK_UVN_PREFETCH_ALIGN) ? 0 : 1);

So the mask only clears bits that nothing reads. A stale word with BIT(1)
set gets through the whitelist and still switches UVN prefetch to sel=0.
The only thing that keeps this from being silent is the dev_info() print,
not the mask.

The commit message makes the same claim:

  "the driver trusts only NBL_QUIRK_KNOWN_MASK and reports the rest once,
  so a stray bit cannot silently flip the UVN prefetch mode."

Could the comment and commit message describe what the mask actually does?
Or is some other handling of a stale BIT(1) intended?

[ ... ]

> +static int nbl_shaping_init(struct nbl_hw_mgt *hw_mgt, u8 speed)
> +{
> +	struct nbl_shaping_net_u net_shaping = { 0 };
> +	u32 eth_bitmap = 0;
> +	u32 reg_val;
> +	int ret;
> +	int i;
> +
> +	nbl_hw_get_fw_eth_map(hw_mgt, &eth_bitmap);
> +	for (i = 0; i < NBL_MAX_ETHERNET; i++) {
> +		if (!(eth_bitmap & BIT(i)))
> +			continue;
> +		ret = nbl_shaping_eth_init(hw_mgt, i, speed);
> +		if (ret)
> +			return ret;
> +	}

[ ... ]

> +	reg_val &= ~NBL_DSCH_PSHA_EN_MASK;
> +	reg_val |= FIELD_PREP(NBL_DSCH_PSHA_EN_MASK,
> +			      eth_bitmap & GENMASK(3, 0));

[Severity: Low]
nbl_res_chip_init_module() passes down only eth_speed and eth_num from the
validated board_info snapshot:

	eth_speed = res_mgt->resource_info->board_info.eth_speed;
	eth_num = res_mgt->resource_info->board_info.eth_num;
	return nbl_hw_init_module(res_mgt->hw_mgt, eth_speed, eth_num);

However, nbl_shaping_init(), nbl_ustore_init() and nbl_dstore_init() each
re-read DW6 from the mailbox BAR through nbl_hw_get_fw_eth_map(). Is that
intended?

The resource layer is the only place the bitmap is validated.
nbl_res_wait_board_words() and nbl_res_board_words_ready() require it to
be non-zero with hweight equal to eth_num.
nbl_res_ctrl_dev_setup_eth_info() checks that it fits in NBL_MAX_ETHERNET.
None of these three re-reads gets those checks.

If a re-read returns 0, every per-port loop is skipped and PSHA_EN is
written as 0 for all ports. nbl_shaping_init() still returns 0, so
nbl_hw_init_module() goes on to set driver_status.

If a re-read differs from the snapshot, nbl_ustore_init() applies a drop
threshold chosen from the snapshot eth_num to a different set of ports.
SHAPING, USTORE and DSTORE could also each program a different bitmap.

This seems to contradict the struct nbl_board_words comment that "every
table it builds derives from the same generation of firmware state". The
code is unchanged at the end of the series.

Would it be better to pass the validated bitmap, or eth_info->eth_id[],
down into nbl_hw_init_module()?

[ ... ]

> +static void nbl_uvn_init(struct nbl_hw_mgt *hw_mgt)
> +{

[ ... ]

> +	nbl_hw_rd_regs(hw_mgt, NBL_UVN_QUEUE_ERR_MASK, &mask, sizeof(mask));
> +	mask |= FIELD_PREP(NBL_UVN_QUEUE_ERR_MASK_DIF_ERR_MASK, 1);
> +
> +	nbl_hw_wr_regs(hw_mgt, NBL_UVN_QUEUE_ERR_MASK, &mask, sizeof(mask));

[Severity: Medium]
What does setting NBL_UVN_QUEUE_ERR_MASK_DIF_ERR_MASK do here? Neither the
code nor the commit message explains why DIF errors are masked chip-wide.

If this bit has the usual error-mask meaning, DMA interface errors would no
longer be latched or acted on for any UVN queue on the chip. Examples are
UR/CA completions, IOMMU faults, poisoned TLPs, and reads after Bus Master
Enable is cleared.

If a UVN queue's descriptor or avail-ring reads fail, could it keep running
on all-ones or poisoned completion data? Could it then DMA packet data to
addresses taken from garbage descriptors?

This looks relevant to the kexec-without-FLR cases the commit message
discusses, since stale queues are a likely source of such errors. The mask
is unchanged at the end of the series.

Is there an erratum or hardware reason to mask this error class? If so,
could it be documented next to the write?

[ ... ]

> +static void nbl_hw_clear_stale_status(struct nbl_hw_mgt *hw_mgt)
> +{

[ ... ]

> +	status = nbl_hw_rd32(hw_mgt, NBL_DRIVER_STATUS_REG);
> +	if (!(status & BIT(NBL_DRIVER_STATUS_BIT)))
> +		return;

[Severity: Low]
This early return relies on the previous unbind's nbl_hw_deinit_module()
having waited out the firmware pass. That wait is the same best-effort
usleep_range(2000, 3000). There is no completion handshake, so these fixed
sleeps are the only ordering between the reclaim and the next probe's
programming.

The commit message says:

  "That case is detected rather than prevented: the read-back
  verification in nbl_dev_setup_chan_qinfo(), added later in the series,
  fails the probe instead of leaving a dead mailbox behind."

The comment above NBL_FW_CLEANUP_SYNC_MIN_US also says
nbl_dev_setup_chan_qinfo() "reads the QINFO entries back and fails the
probe if they did not stick". That read-back does not exist yet at this
commit.

Later in the series, several changes mitigate the early-return case:

- nbl_hw_cfg_mailbox_qinfo() and nbl_hw_config_mailbox_queue() read back
  with three retries.
- nbl_dev_setup_chan_qinfo() returns -EPROBE_DEFER.
- nbl_hw_sync_fw_cleanup() adds one more bounded wait when
  fw_words_settled is clear.

Each read-back is still only a point-in-time check, though.

If the asynchronous pass reclaims the QINFO routing or the queue cfg
entries after the read-back has passed, would anything detect it? It looks
like the inter-PF mailbox would still be left dead, and sibling probes
would time out.

Could the commit message and comment be adjusted so they don't claim this
case is always detected?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218010807.4605-1-illusion.wang%40nebula-matrix.com
