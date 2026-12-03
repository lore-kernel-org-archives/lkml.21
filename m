Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325433;
	b=sSZwpxZCUhmKroruF02qaNLBVZYjBuq6keuZ6gND0zN34BDeh5ku7AnskVLM3OorqiUO
	 pEZCdYomtbsnua8gN8l+ogv3MbjAIW1F0qfyyKZ7HOPkX3Pp41RC41Ra/nUgdOPUaR3GE
	 9WSNIDjLlNCfuTX5iWz4rmuE7u869+sPS4x1YnAqEisBPg5SxAzSUn5IzANvkS0q9oByt
	 SGCiWSO7SU5hQ8FNXVbWwE18RNsGNCth6WQowKRl2wbeNGwwJMamQUYGrwVFzqB2Fw0Qi
	 PfZhVushpWmAEAnOJky3bpBbkyvTAT1wvwQ0qIBzDKMcSk9PlL1qmKSVYTDQC39SGig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325433;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=cdFbYnHDliSNOoAFxsXNh4ECSXul+judjab17U7zyPg=;
	b=zs4EnXGEpzGJXpegl7IbVdJ+esC0+99rU1cBcWfHpFMBLIEZfp9E4j17/gvE/R4qGuEI
	 KeJjKDUznn/ME/DNNwyMrjkAXwuVzu67Pd9vkQNYJTu6ZbhRAITEz2QG/8VZqUt2rGvXC
	 Od0tRaR9i14lSZH5RH8Wt7MQwkPL6es+uwoddGSkqmJrAgBPZEmBwVDc8rSyXtzO3m/JG
	 7ukd7RoLnBi+7mbWykiFgiXX/+gU8n62F4A28hNQItwkVwnQh5bjH2iS2AnvctnC9VC2R
	 u0iqMzp30nShJDMGNwfuKMX00vhEv7S83f5pqYZDFCmEMAE6nPG3dLNR0iD8n1VnW/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vup5U3r8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3AA6606A322;
	Thu,  3 Dec 2026 19:17:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vup5U3r8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADE781F000C2;
	Thu,  3 Dec 2026 19:17:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796325432;
	bh=cdFbYnHDliSNOoAFxsXNh4ECSXul+judjab17U7zyPg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Vup5U3r8fSBSJXeIDD+O67bIQKwkTMtG3boBTD9hEMPEc+h3GxZ/LaXnKiPtXzO6D
	 Q/Y7dAJSsmOt9lG2vzRwpaUhrR/4BoBS4t0GO0uwQHjOKQoVvrIPkczq6biHIS2mVq
	 fnvJh2vkji1RtwdXB4UiD9acWknMvsT6zN691CwEdQZZkCZYsMNDYbf9j4V2/7h/Tp
	 sQ3b7N7r0TZB/x2/5wO8ML+kJw/J95jzAyq+MdcUQ7OeF6BhVmrsX9/YcA8eMy8Ww/
	 FSlA9aCay4Ozbvw2dGhU9tTLaXCqNOew0qSXs7u75XuNIas+atX5iS/HiPaa3vv7ae
	 5TNGvq82Q8D2A==
Subject:
 Re: [PATCH net v7 1/4] bnxt_en: return the RING_FREE status to callers
From: netdev-bot+sashiko@kernel.org
To: joe@dama.to
Cc: netdev@vger.kernel.org, michael.chan@broadcom.com,
 pavan.chebbi@broadcom.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 prashant@broadcom.com, selvin.xavier@broadcom.com,
 kalesh-anakkur.purayil@broadcom.com, edumazet@google.com, horms@kernel.org,
 linux-kernel@vger.kernel.org
Date: Thu, 03 Dec 2026 19:17:11 +0000
Message-ID: <179632543122.3146.2991834310660738786@kernel.org>
In-Reply-To: <20261202185628.847699-2-joe@dama.to>
References: <20261202185628.847699-2-joe@dama.to>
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

- [Low] The commit message says that from hwrm_ring_free_send_msg() and
  the TX/RX/AGG ring-free helpers…

Pre-existing issues:
- [Low] bnxt_hwrm_tx_ring_free(), bnxt_hwrm_rx_ring_free() and
  bnxt_hwrm_rx_agg_ring_free() set ring->fw_ring_id (and for RX also…

--

bnxt_en: return the RING_FREE status to callers

This commit changes hwrm_ring_free_send_msg() to return the errno from
hwrm_req_init() or hwrm_req_send() instead of always returning -EIO. It
also makes bnxt_hwrm_tx_ring_free(), bnxt_hwrm_rx_ring_free() and
bnxt_hwrm_rx_agg_ring_free() return that value. No caller acts on it yet.

> Return the errno instead. -EBUSY means the request was sent but no
> response arrived: the wait timed out or was abandoned.

[Severity: Low]
Is this always true? __hwrm_send() starts with rc set to -EBUSY. It
returns that value from the BNXT_NO_FW_ACCESS() early exit, before
anything is written to BAR0:

drivers/net/ethernet/broadcom/bnxt/bnxt_hwrm.c:__hwrm_send() {
    ...
	int rc = -EBUSY;
    ...
	if (BNXT_NO_FW_ACCESS(bp) &&
	    (req_type != HWRM_FUNC_RESET && req_type != HWRM_VER_GET)) {
		...
		goto exit;
	}
    ...
}

hwrm_ring_free_send_msg() runs its own BNXT_NO_FW_ACCESS() check first.
The two checks are not atomic, though. BNXT_STATE_FW_FATAL_COND could be
set, or pci_channel_offline() could become true, between them. In that
case the helper returns -EBUSY for a RING_FREE that was never sent.

The opposite case also exists. After the doorbell has been rung, a device
that is no longer enabled makes __hwrm_send() return -ENODEV, not -EBUSY:

	writel(1, bp->bar0 + doorbell_offset);
    ...
	if (!pci_is_enabled(bp->pdev)) {
		rc = -ENODEV;
		goto exit;
	}

The kernel-doc for hwrm_req_send() also gives EBUSY a wider meaning:

 *	EBUSY: The firmware is in a fatal state or the request timed out

Neither case seems to cause a functional problem in the series. A
RING_FREE that was never sent leaves the ring owned by firmware, so later
treating -EBUSY as stuck is still correct. -ENODEV only happens after
pci_disable_device() has already cleared bus mastering.

Could the commit message be reworded so it matches what -EBUSY can
actually mean here?

> diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> index 85ce4b2e297ec..c3777e85a6d98 100644
> --- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> +++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> @@ -7674,55 +7674,62 @@ static int hwrm_ring_free_send_msg(struct bnxt *bp,

[ ... ]

> -static void bnxt_hwrm_tx_ring_free(struct bnxt *bp,
> -				   struct bnxt_tx_ring_info *txr,
> -				   bool close_path)
> +static int bnxt_hwrm_tx_ring_free(struct bnxt *bp,
> +				  struct bnxt_tx_ring_info *txr,
> +				  bool close_path)
>  {
>  	struct bnxt_ring_struct *ring = &txr->tx_ring_struct;
>  	u32 cmpl_ring_id;
> +	int rc;
>  
>  	if (ring->fw_ring_id == INVALID_HW_RING_ID)
> -		return;
> +		return 0;
>  
>  	cmpl_ring_id = close_path ? bnxt_cp_ring_for_tx(bp, txr) :
>  		       INVALID_HW_RING_ID;
> -	hwrm_ring_free_send_msg(bp, ring, RING_FREE_REQ_RING_TYPE_TX,
> -				cmpl_ring_id);
> +	rc = hwrm_ring_free_send_msg(bp, ring, RING_FREE_REQ_RING_TYPE_TX,
> +				     cmpl_ring_id);
>  	ring->fw_ring_id = INVALID_HW_RING_ID;
> +	return rc;
>  }

[Severity: Low]
This isn't a bug introduced by this patch, but the ring ID is cleared
here even when hwrm_ring_free_send_msg() fails. The same happens in
bnxt_hwrm_rx_ring_free() and bnxt_hwrm_rx_agg_ring_free(). Those two also
clear bp->grp_info[grp_idx].rx_fw_ring_id and agg_fw_ring_id. Does this
drop the driver's only handle to a ring the firmware may still own?

After an unanswered (-EBUSY) RING_FREE, the main risk is DMA into memory
that has already been freed. Later patches in the series seem to cover
that:

  "bnxt_en: stop DMA before releasing rings the firmware did not free"
  makes __bnxt_close_nic() call bnxt_stop_dma() before bnxt_free_skbs()
  and bnxt_free_mem().

  "bnxt_en: refuse to open a device with stopped DMA" then requires the
  driver to be rebound.

That leaves a RING_FREE the firmware rejects, for example with -EAGAIN.
It is not counted as stuck, and the ring ID is still thrown away. Is it
known whether firmware can keep a rejected ring DMA-active?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261202185628.847699-1-joe%40dama.to
