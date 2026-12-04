Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350899;
	b=G3F98yZPYD7gvQyqzNbZHTKHHWMz4tviObK5j6qX6rQwsZ4plG/urZtpTBb7LRU9MR78
	 IkwIjxqbM1TVmPDGyp4xWjzFv0xa+AVmoLXnQCI+AAfLNgu5A29ZJ8y5oPSfNqA4MvTdV
	 VDYC/WzPH9kA55stS8MZjSV1QuGBdfWVLhFzWJj2z8f3BZOKp07tMtYxTWqx0nQSNxa0T
	 8/SjOMc3j5L1lOIJNHGEHIXsTOuaJUBTUffh72HngEZ2w2sYSdkfFlrZ3XcacdcqbmWwX
	 pm8X43iIyU8ZaKZicacSAt/6JvfSFm66qO3tY6lIlcCntmklmeUahtXiZijh5BSWpFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=ZsbYpcoSqYN0iFW4ol3c4nNg1SKjc6dSPHYns6RxtUg=;
	b=zcgfSi/hb7IMeFvrPsk65P4PvKpnXxeiPMrwjecAXGlvSCPObiLCYEh0/KxQ4dNVGoXm
	 9OzCooKVWTxwYksoBA4kAWEVeieqRARJGpQ0PQ6N0QUQoR4X2m3+p2+ij8dyRVkk+NdzW
	 s14PBG0OE0SgjI0i9w5zRukyNmQ+Ec6X2OP4Mwl0TCTRY1P7OTJxoNFEoxqArlVUI4qYW
	 riCVg4dQT9cySOsASO/wLmlx2PvissB1c//NncXlXGiXQWJQML+B+0cMQbOO3K9jqNIBr
	 lw04vcWtc+QMsuThWz1ihqWOiL9leAOamwVBOOJIjytniUFGLUI1Wsf0qHYaGjRwFsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=kuDq7Bgx;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3F6C606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 02:21:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3F6C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=kuDq7Bgx
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b09a83d12aso321426a91.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 18:21:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1796350898; x=1796955698; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:mail-followup-to:message-id
         :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZsbYpcoSqYN0iFW4ol3c4nNg1SKjc6dSPHYns6RxtUg=;
        b=kuDq7BgxwoGYOmGRRnXP8ck5PAok1YnqFiF4Yqr/gqx+DvK82iA2j/7nI5iOcCGnWX
         d81Qn5ghIm2c7Il+rLXL0RFBU/egteLFq+lockk47Yb5Pn7PGyEIwDhdUqCAywW+YHEu
         c//g6EOyONZlOYej0ZR69SntwDyeA78O2RxAVeluRUSvtN8jnOvWtgk4ojLPqMxhsvFw
         8alhkJKNk4pMJj8RAXnkuKKrBV+iWTAgc9VKz5/vCbXJEFzOtaA4seHMAa6+Q6RY9OD+
         GOP+8Gx5VXRSJJNLPHdQWTnpWcvb729WgsHz5SU+5KcwHs3d5YTSGK0ShvQHZEIM0Jfa
         pNlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796350898; x=1796955698;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:mail-followup-to:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZsbYpcoSqYN0iFW4ol3c4nNg1SKjc6dSPHYns6RxtUg=;
        b=Hs8sfzEVGr+vViqhcD3z6RTDYKnSlf4wp6N7dnzBt4nv7nAsVJcTx5QtQz0Nw+JmaS
         adBM3jUEt5x3yJChBEka5Qp3uwZe9bj1JWlA1GywhvAdx8qPSU4F6pD+w7GWQuDYcc3x
         VmVjuafKlwVb6y9/b6ZcnuJ/oeMNlUWotZ/NrskWq8t2lngOBJNS40JvsI7xE078NEv9
         TYBqv0JWsgesO9zsWWQpTc4lZiOr8CeaMtueuqCSJyJ7knfNuK1lIODI/D5Fzb+iQM9l
         Fs0oSof1EfQ5yvBmQFpQ4uZHJitZ2PCLMI4SJ55arBJX5Olc9TM8MDPKcCFN3m20WctO
         tgEA==
X-Forwarded-Encrypted: i=1; AL+hErG7bBLj9o7vOQ7KJjecIA+6QzJV30lMnqFuMJm51/kuUeuqoOCrHA87UD8E9vdwYm3qmYCLtVs9MsyEM+c=@vger.kernel.org
X-Gm-Message-State: APuU4Z+34JAEMz07j1e+4ifOl5DK4zIcS2qVcfVuL7f1sG13oL/nwXAn
	PBzNeF1pGvXXIyY+XYFU9DYDkJvPfth2X1tH0sEe+25Wllkb+FwHCEWyGmwFbalGeb4=
X-Gm-Gg: AZFdTZfa/08bJBU/U4TLRueHWZ0hGqgjqiq/RHVBtqtWu2EzU1JvqbX4wOikWwsSwGx
	PC/NmajhPmEalZRw+c112KlUuPQtJUC8GTW/A2PhtRMMd+BpIUgYQh2+NhFOtFO87Ztat0QLuRy
	Eg6cWxa5NEd6oJbkasmB8KLsFnqK9TicrwDsfJJvPmel/+9JAJd/pU+MUnbhoIm7ciyzCH9VRoL
	qoh2vSXGUedoBzvTQ/DzkZakiNsmiybDLP+VBoNpWmOElXQb47MpSeWVHrhlXQieVltce4RRzMd
	+nvCVL9PhsdDQt8ImN5bUOLJNTGdjDGnxOVagZtWD/HuVwT3+oxAovMgFJ+W0tyDw4Bcicu7ku2
	r5xH8Qqt7nyj732lb+1G22CiI13GXV/ZrwEicnHB8m6BoQ+DMg0fxarCWnu4knCR4Vn0PkkHN2B
	YchPfaJXVA6XznA5YaLnJoZmy6R0YE87ybkH/eHiPeKcIW8tFnUsavumv3KYsg3wfY9Bj45JJtA
	4bJrOm9C9DOMJrMpxC0WP0zZI6nfFWn74EFHduSMpqsLtNw9cmsMzqrGiEhW4j8qNeqHHm2RfzN
	2GseUry3MwcZInzefxeyqU4rbdPdshcM5DCM4ydz
X-Received: by 2002:a17:90b:4b8f:b0:3b4:1714:5bfc with SMTP id 98e67ed59e1d1-3b5e06aae54mr428658a91.61.1796350897787;
        Thu, 03 Dec 2026 18:21:37 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:2::])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm7011392a91.0.2026.12.03.18.21.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:21:37 -0800 (PST)
Date: Thu, 3 Dec 2026 18:21:36 -0800
From: Joe Damato <joe@dama.to>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, michael.chan@broadcom.com,
	pavan.chebbi@broadcom.com, andrew+netdev@lunn.ch,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, prashant@broadcom.com,
	selvin.xavier@broadcom.com, kalesh-anakkur.purayil@broadcom.com,
	edumazet@google.com, horms@kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v7 3/4] bnxt_en: stop DMA before releasing rings the
 firmware did not free
Message-ID: <axIjsMtWTUfIg4ts@devvm20253.cco0.facebook.com>
Mail-Followup-To: Joe Damato <joe@dama.to>, netdev-bot+sashiko@kernel.org,
	netdev@vger.kernel.org, michael.chan@broadcom.com,
	pavan.chebbi@broadcom.com, andrew+netdev@lunn.ch,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, prashant@broadcom.com,
	selvin.xavier@broadcom.com, kalesh-anakkur.purayil@broadcom.com,
	edumazet@google.com, horms@kernel.org, linux-kernel@vger.kernel.org
References: <20261202185628.847699-4-joe@dama.to>
 <179632543268.3146.6290940877356562929@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179632543268.3146.6290940877356562929@kernel.org>

On Thu, Dec 03, 2026 at 07:17:12PM +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 1 · Medium: 2 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [High] bnxt_en: bnxt_stop_dma() leaves DMA enabled on reset and fatal
>   error paths
> - [Medium] In bnxt_hwrm_ring_free()
>   (drivers/net/ethernet/broadcom/bnxt/bnxt.c), a TX, RX or AGG ring is…
> - [Medium] bnxt_en: unbind/rebind and resume re-enable DMA to unreset FW
>   after stop
> 
> --
> 
> bnxt_en: stop DMA before releasing rings the firmware did not free
> 
> This commit makes bnxt_hwrm_ring_free() count the TX, RX and AGG rings
> whose HWRM_RING_FREE got no response (-EBUSY) and return an error in that
> case. The close, half-close and bnxt_init_chip() error paths then call
> bnxt_stop_dma(), which clears bus mastering before the ring memory is
> released.
> 
> > diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> > index c3777e85a6d98..c1c58f5c930a0 100644
> > --- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> > +++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> > @@ -7775,21 +7775,31 @@ static void bnxt_clear_one_cp_ring(struct bnxt *bp, struct bnxt_cp_ring_info *cp
> >  			memset(cpr->cp_desc_ring[i], 0, size);
> >  }
> >  
> > -static void bnxt_hwrm_ring_free(struct bnxt *bp, bool close_path)
> > +static int bnxt_hwrm_ring_free(struct bnxt *bp, bool close_path)
> >  {
> > +	int stuck = 0;
> >  	u32 type;
> >  	int i;
> >  
> >  	if (!bp->bnapi)
> > -		return;
> > +		return 0;
> >  
> > +	/* -EBUSY means the firmware never answered, so it may still own
> > +	 * the ring.
> > +	 */
> >  	for (i = 0; i < bp->tx_nr_rings; i++)
> > -		bnxt_hwrm_tx_ring_free(bp, &bp->tx_ring[i], close_path);
> > +		if (bnxt_hwrm_tx_ring_free(bp, &bp->tx_ring[i],
> > +					   close_path) == -EBUSY)
> > +			stuck++;
> >  
> >  	bnxt_cancel_dim(bp);
> >  	for (i = 0; i < bp->rx_nr_rings; i++) {
> > -		bnxt_hwrm_rx_ring_free(bp, &bp->rx_ring[i], close_path);
> > -		bnxt_hwrm_rx_agg_ring_free(bp, &bp->rx_ring[i], close_path);
> > +		struct bnxt_rx_ring_info *rxr = &bp->rx_ring[i];
> > +
> > +		if (bnxt_hwrm_rx_ring_free(bp, rxr, close_path) == -EBUSY)
> > +			stuck++;
> > +		if (bnxt_hwrm_rx_agg_ring_free(bp, rxr, close_path) == -EBUSY)
> > +			stuck++;
> 
> [Severity: High]
> The comment here says a firmware reset resets the device and the fatal
> error path already disables it. Are there cases where neither happens
> after this early return? I can see three.
> 
> The first is a non-fatal firmware reset. bnxt_fw_reset_close() only
> calls bnxt_fw_fatal_close() when BNXT_STATE_FW_FATAL_COND is set.
> Otherwise it calls __bnxt_close_nic(bp, true, false) with bus mastering
> still enabled. If a RING_FREE times out there, bnxt_stop_dma() returns
> because BNXT_STATE_IN_FW_RESET is set. bnxt_free_skbs() and
> bnxt_free_mem() then release the rings while the device can still DMA.
> Bus mastering is not cleared until pci_disable_device(), which only
> runs after bnxt_vf_reps_free(), bnxt_clear_int_mode() and a blocking
> bnxt_hwrm_func_drv_unrgtr().
> 
> The second is a firmware reset that gets aborted. With active VFs,
> bnxt_fw_reset() sets BNXT_STATE_IN_FW_RESET and moves to
> BNXT_FW_RESET_STATE_POLL_VF while the device is still open. If
> bnxt_close_nic() runs in that window (ndo_stop, or bnxt_reset_task()
> after a TX timeout), it sets BNXT_STATE_ABORT_ERR and calls
> __bnxt_close_nic(). A -EBUSY ring free then skips pci_clear_master().
> bnxt_fw_reset_task() sees BNXT_STATE_ABORT_ERR and gives up without
> calling bnxt_fw_reset_close() or resetting anything.
> 
> The same happens when bnxt_init_chip() fails during
> BNXT_FW_RESET_STATE_OPENING. By then the reset task has already called
> pci_set_master() again, and the failure ends in bnxt_fw_reset_abort()
> with bus mastering left on.
> 
> The third is BNXT_STATE_FW_FATAL_COND getting set while
> bnxt_hwrm_ring_free() is running, for example from
> bnxt_async_event_process() or bnxt_fw_exception(). __hwrm_send() then
> abandons the in-flight HWRM_RING_FREE with -EBUSY, so this path is
> taken. But __bnxt_close_nic() has already cleared BNXT_STATE_OPEN, and
> it is also clear in bnxt_half_close_nic() and the bnxt_init_chip()
> error path. bnxt_sp_task(), bnxt_force_fw_reset() and bnxt_fw_reset()
> all return early when BNXT_STATE_OPEN is clear. As a result
> bnxt_fw_fatal_close() is never called, and nothing clears bus mastering
> before the ring memory is freed.
> 
> I see the cover notes list this early return as out of scope. Still,
> these are the same -EBUSY condition the patch is fixing, and they end
> in the same DMA into freed memory. pci_clear_master() is cheap. When a
> reset does go ahead, the reset task calls pci_set_master() again in
> BNXT_FW_RESET_STATE_ENABLE_DEV.
> 
> Would it work to clear bus mastering unconditionally here, and only
> skip the "must be rebound" message when a reset is expected to bring
> the device back? Or is there a reason clearing it in the middle of a
> reset is harmful?

These are the cases the early return gives up, which is why it is in the
notes. I answered the same point on v6; all three need a FW reset or a fatal
event to overlap a RING_FREE timeout during close.

I haven't seen that and in each case the ring memory is freed with DMA on,
which is what happens today without this code, so I think this makes it better
even if there is still a small race window.

In the non-fatal case the reset task calls pci_set_master again even when
bnxt_reset_all fails. In the aborted cases nothing turns DMA back on so the
next open would run with it off.

Fixing that means changing the reset task, which I think is net-next material
and not part of this series, IMHO (but Broadcom can feel free to correct me on
this).

> [Severity: Medium]
> The log message tells the administrator to rebind the driver to
> recover, but does the unbind/rebind cycle actually leave the device in
> a safe state?
> 
> After bnxt_stop_dma() the firmware has not been reset and may still
> hold the DMA addresses of the stuck TX/RX/AGG rings. On unbind,
> bnxt_remove_one() calls bnxt_hwrm_func_drv_unrgtr(). That call cannot
> complete once bus mastering is off, because the HWRM response is DMA'd
> into host memory. The next patch in the series also makes __hwrm_send()
> refuse it up front through BNXT_NO_FW_ACCESS(). The return value is
> ignored, and bnxt_remove_one() goes on through bnxt_cleanup_pci() to
> bnxt_free_ctx_mem(bp, true). That releases the backing-store context
> memory, which the firmware also still references.
> 
> bnxt_shutdown() handles the same failure by falling back to pcie_flr()
> when bnxt_hwrm_func_drv_unrgtr() fails. Nothing on the remove side
> resets the function.
> 
> On rebind, bnxt_init_one() -> bnxt_init_board() calls pci_set_master()
> before bnxt_fw_init_one_p1() reaches bnxt_hwrm_func_reset(). During
> bnxt_hwrm_ver_get() and the other early HWRM calls, an unreset function
> therefore has bus mastering back. The ring and backing-store pages it
> was given have been freed and possibly reused by then. Isn't that the
> same IO_PAGE_FAULT or memory corruption this patch is trying to
> prevent, just moved to the recovery step?
> 
> bnxt_resume() has a similar shape. It calls pci_set_master() before
> bnxt_hwrm_ver_get() and bnxt_hwrm_func_reset(), and returns with bus
> mastering enabled if either of them fails.
> 
> I see the cover notes defer the pci_set_master() callers and the probe
> ordering. But rebinding is the recovery this patch documents. Should
> bnxt_remove_one() at least do a pcie_flr(), as bnxt_shutdown() does,
> when DMA was stopped or the unregister fails? That would quiesce the
> function before its memory is freed and before the next probe turns
> bus mastering back on.

Same answer as on v6: not completely. Probe turns DMA on before
HWRM_FUNC_RESET, which is in the notes. On unbind, DMA is already off and
bnxt_cleanup_pci() disables the device before bnxt_free_ctx_mem(), so the
firmware can't reach that memory then.

An FLR in bnxt_remove_one() when DMA was stopped looks like a reasonable
way to close the probe window, but it's not clear to me if that's a net or
net-next thing. It feels like a net-next followup, IMHO.

> [Severity: Medium]
> What happens when HWRM_RING_FREE is never sent to the firmware at all?
> 
> hwrm_ring_free_send_msg() passes through errors that occur before the
> request reaches the firmware:
> 
> drivers/net/ethernet/broadcom/bnxt/bnxt.c:hwrm_ring_free_send_msg() {
>     ...
> 	rc = hwrm_req_init(bp, req, HWRM_RING_FREE);
> 	if (rc)
> 		goto exit;
>     ...
> exit:
> 	if (rc || error_code) {
> 		...
> 		if (rc)
> 			return rc;
>     ...
> }
> 
> __hwrm_req_init() can return -ENOMEM when its DMA pool allocation fails:
> 
> drivers/net/ethernet/broadcom/bnxt/bnxt_hwrm.c:__hwrm_req_init() {
>     ...
> 	req_addr = dma_pool_alloc(bp->hwrm_dma_pool, GFP_KERNEL | __GFP_ZERO,
> 				  &dma_handle);
> 	if (!req_addr)
> 		return -ENOMEM;
>     ...
> }
> 
> __hwrm_send() can also return -ENOMEM before it writes the request to BAR0
> and rings the doorbell:
> 
> drivers/net/ethernet/broadcom/bnxt/bnxt_hwrm.c:__hwrm_send() {
>     ...
> 	token = __hwrm_acquire_token(bp, dst);
> 	if (!token) {
> 		rc = -ENOMEM;
> 		goto exit;
> 	}
>     ...
> }
> 
> In either case the firmware never sees the request, so it definitely still
> owns the ring. Even so, bnxt_hwrm_tx_ring_free(), bnxt_hwrm_rx_ring_free()
> and bnxt_hwrm_rx_agg_ring_free() set ring->fw_ring_id to
> INVALID_HW_RING_ID without checking rc. The -ENOMEM also fails the
> == -EBUSY check, so stuck is not incremented.

This is in the notes on patch 1 and was discussed on v6. As you say, these
allocations only fail under OOM, and I haven't seen it in production.

I think this is also part of the net-next followup to improve this all (?).
