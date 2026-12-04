Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350476;
	b=T84XLHzhSxJ5DWOCAvI3o9ffDLGx+LA36T8wItzx8NKxD2urgiS/5S/n2h649kaeWy5V
	 sYPq5yI7xk8QRKZEmBrVkqXMWZVolIQFL9B1r1Sj3M+H66dX+kU6WybpChvqFD1GmiHaE
	 CrtEZ3mx2AuLrLoAjvlwxtzW+vbnfOcHhhinMgfQYYxiNqoQ4jaruGylqmEMSp50P1lWd
	 TVYZtgLCsD1VQLnBfWZuFoHzWqX0x1s/avnnFdb+OadRNHFPrMFyYjMJqy7vFQS0gUmS0
	 f5cuVhiBC/ntAqK4XTebP57kOg5yz7Dc4DKEHDjxu6B5U9C5w1uMJ/lTdYTZTRQ1FWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=CoA+QCPa8+XT3SUbbv6OKzxblYoy9qbg9CWtaPZPXvc=;
	b=vosFD5YEA0mnstpB267PIYh7lX+0is6aUliR5YZqpSvARbS02fWd+EAi7UHFWQeRQhWY
	 3iBl8l6dY54lhJuXgFpdPVvkJvkTPevsnOjbj8i3UQJea+NxqeEhHq4Zn6PkZpjvWxtsY
	 +AoT/hxfQwIZtxkt4n1FImShzPKrAytmu/GO6VJuV4PFrXzCnCaw7wCEXrWpcip4PYwXa
	 p0EM0niRJ6bbxR/js/vUmlcP1p0DV517ChJ+1TQjy5QYHqysg8fYurP2tHrcQcOOFiz0L
	 TIr50XiwVOdge4Rotnhm5ErdJeZb/vrZf8iiUDtA/DOSLMVaVwuk3FsTcV4hr9tZWQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KWgonbKC;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0001606A33F
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 02:14:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0001606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KWgonbKC
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cdd9d0c9bbdso338652a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 18:14:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1796350475; x=1796955275; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:mail-followup-to:message-id
         :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CoA+QCPa8+XT3SUbbv6OKzxblYoy9qbg9CWtaPZPXvc=;
        b=KWgonbKC/z0vfN9muFBi6ndIa2Rzjr02gcc4HkW5VVovHnMBe/7S25nEjK08HPThre
         NdlCv7gzA+3m/RpPKhWc+d5az13mTz0S01A2m4Ix3x1t/0Ai+HiTYeFmKelSwRRHU5AK
         HAMYWpdIv/hV1dKItboeC8bnWHJwhfXB9zKdmH+qit9Mky0j+ZAMQRRMBrXqdyoNgboM
         Kwc/0yI18B4CxTL9EQU8ywOXxFZsQxy7d9U/2LW1jDUIOFx5D2T72ztmQ2rlmQ4K7bAX
         ASoOXBvHTaZJ7epR/xReU+2/28Z/bvB/Dyd69poIQ7rbbzYnkZ5OGiu56e8fspvPxJb2
         imXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796350475; x=1796955275;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:mail-followup-to:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CoA+QCPa8+XT3SUbbv6OKzxblYoy9qbg9CWtaPZPXvc=;
        b=vY6+ByJQoY5906WBBowT79TL58FqgpoiYffYY9myPvIk/VxJmIB7IwFDSgfdHpT/lA
         X7p2V8XKR4c2Bc/WRfVLCLpwtFTk98cvUttxDS09ioznsig0fMbEOsUmvU0vCwpf6cuT
         UHr9xL/JaNSfZNd4iAWDWgSHcPLvlBngpRUR/I92wMEyMNy+s69PS1JOUb80gcivHUVH
         hc1hxkKC5i8tvomA8LUqDwrx4J8g2Y6ASo5bnff0MVGA0Z4ywxlFSrUbrK7B/10LTEiJ
         PHbObdmp+XMRGig4Au4MJPvCGuYjjFU+JrKty2k/IEkPw7A+g5KAa6lXkllP2CnpGjLk
         SP2Q==
X-Forwarded-Encrypted: i=1; AL+hErFEQIVxB9kbjQtxgGV1bohZhEc8yg/kLQ11sLw8E8AzKR9mex2hN0Ue+ZjmYjrhnkW6wdtfV3aVu6rb+Kk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/XrZb2AX6pe5dVw4tHiTD0H3vmYpBHFN5QbghmrscDi0ZxxUGA
	Tr6AK6b5nC0mjktv5cr+62QZnOEx0IHFtJ2KzpMFmaDrQlS2QFrbqMzWO8sv8rYa9q4=
X-Gm-Gg: AZFdTZcLTanAvCdi95u4sqQfmkS7VW0RbpBHEsrxfIn/vrmohSlx1AcEgkeCtUywE1Y
	BgvQcRXuxaT1VAK494Rc6q/AbJ+OavE3lHYMfayKSYbsr25XE0D6hg6X+U8w7sbSi1Yoqr9LHWt
	Laq6MUl9NFuYLzoectIcQTyrwZW2TYvpoP/xwmPMe2sUxlTPxgBF04JPwHB4wn3Z1Udh6s0kLPt
	ZhUa1IPmynL/H3v0DzoRMtpamQ7lfcTGE3jfc5gQ1r1rS9NF8vibJMm2s3YeugBcMSSB+wyfPc6
	82x6NNZkUAZA2DHalVXT5S70O0wEx5YRMbSiD8Jj05EqgE9ySvSIXY4pUqpzgOfn3xRBDpFZ1D+
	rKdWnhPGrdQeTNeFtEFFS6MHfuoano2kzG1+hd8nIs1egiJd+3tiDoJl/GKk+I6cwW4TtVZ2WuS
	311aec8Q8psAy/z3tQh13LfngFJFz5+FUjExkqv5Z9Aqh39zQjYtO3CRvYVGA8qlMO9pn3bfrSi
	LpqFxdQOhbPt3uyIzD3ep0b8aJ5MRANAsqYSe6kp6C92DYDVHbB3XtL3s7AVLlcqfoXP0FXr75/
	WAfCy8yg0+mhN3ljf+/BQlHXZerbER0nma/NLSxg4/A=
X-Received: by 2002:a05:6a21:3a46:b0:3f9:ceaa:90e with SMTP id adf61e73a8af0-41561744046mr669366637.23.1796350475143;
        Thu, 03 Dec 2026 18:14:35 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:5f::])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237e1730sm373150a12.23.2026.12.03.18.14.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:14:34 -0800 (PST)
Date: Thu, 3 Dec 2026 18:14:33 -0800
From: Joe Damato <joe@dama.to>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, michael.chan@broadcom.com,
	pavan.chebbi@broadcom.com, andrew+netdev@lunn.ch,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, prashant@broadcom.com,
	selvin.xavier@broadcom.com, kalesh-anakkur.purayil@broadcom.com,
	edumazet@google.com, horms@kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v7 1/4] bnxt_en: return the RING_FREE status to
 callers
Message-ID: <axIiCaiuGvJWLY/Q@devvm20253.cco0.facebook.com>
Mail-Followup-To: Joe Damato <joe@dama.to>, netdev-bot+sashiko@kernel.org,
	netdev@vger.kernel.org, michael.chan@broadcom.com,
	pavan.chebbi@broadcom.com, andrew+netdev@lunn.ch,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, prashant@broadcom.com,
	selvin.xavier@broadcom.com, kalesh-anakkur.purayil@broadcom.com,
	edumazet@google.com, horms@kernel.org, linux-kernel@vger.kernel.org
References: <20261202185628.847699-2-joe@dama.to>
 <179632543122.3146.2991834310660738786@kernel.org>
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
In-Reply-To: <179632543122.3146.2991834310660738786@kernel.org>

On Thu, Dec 03, 2026 at 07:17:11PM +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in case
> you want to address the nit picks below when you respin.
> 
> Low priority / nit picks for your consideration:
> 
> - [Low] The commit message says that from hwrm_ring_free_send_msg() and
>   the TX/RX/AGG ring-free helpers…
> 
> Pre-existing issues:
> - [Low] bnxt_hwrm_tx_ring_free(), bnxt_hwrm_rx_ring_free() and
>   bnxt_hwrm_rx_agg_ring_free() set ring->fw_ring_id (and for RX also…
> 
> --
> 
> bnxt_en: return the RING_FREE status to callers
> 
> This commit changes hwrm_ring_free_send_msg() to return the errno from
> hwrm_req_init() or hwrm_req_send() instead of always returning -EIO. It
> also makes bnxt_hwrm_tx_ring_free(), bnxt_hwrm_rx_ring_free() and
> bnxt_hwrm_rx_agg_ring_free() return that value. No caller acts on it yet.
> 
> > Return the errno instead. -EBUSY means the request was sent but no
> > response arrived: the wait timed out or was abandoned.
> 
> [Severity: Low]
> Is this always true? __hwrm_send() starts with rc set to -EBUSY. It
> returns that value from the BNXT_NO_FW_ACCESS() early exit, before
> anything is written to BAR0:
> 
> drivers/net/ethernet/broadcom/bnxt/bnxt_hwrm.c:__hwrm_send() {
>     ...
> 	int rc = -EBUSY;
>     ...
> 	if (BNXT_NO_FW_ACCESS(bp) &&
> 	    (req_type != HWRM_FUNC_RESET && req_type != HWRM_VER_GET)) {
> 		...
> 		goto exit;
> 	}
>     ...
> }
> 
> hwrm_ring_free_send_msg() runs its own BNXT_NO_FW_ACCESS() check first.
> The two checks are not atomic, though. BNXT_STATE_FW_FATAL_COND could be
> set, or pci_channel_offline() could become true, between them. In that
> case the helper returns -EBUSY for a RING_FREE that was never sent.
> 
> The opposite case also exists. After the doorbell has been rung, a device
> that is no longer enabled makes __hwrm_send() return -ENODEV, not -EBUSY:
> 
> 	writel(1, bp->bar0 + doorbell_offset);
>     ...
> 	if (!pci_is_enabled(bp->pdev)) {
> 		rc = -ENODEV;
> 		goto exit;
> 	}
> 
> The kernel-doc for hwrm_req_send() also gives EBUSY a wider meaning:
> 
>  *	EBUSY: The firmware is in a fatal state or the request timed out
> 
> Neither case seems to cause a functional problem in the series. A
> RING_FREE that was never sent leaves the ring owned by firmware, so later
> treating -EBUSY as stuck is still correct. -ENODEV only happens after
> pci_disable_device() has already cleared bus mastering.
> 
> Could the commit message be reworded so it matches what -EBUSY can
> actually mean here?

Yea, if I need to respin I can reword the commit message. Not sure it is worth
a v8 for this though.

> > diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> > index 85ce4b2e297ec..c3777e85a6d98 100644
> > --- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> > +++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
> > @@ -7674,55 +7674,62 @@ static int hwrm_ring_free_send_msg(struct bnxt *bp,
> 
> [ ... ]
> 
> > -static void bnxt_hwrm_tx_ring_free(struct bnxt *bp,
> > -				   struct bnxt_tx_ring_info *txr,
> > -				   bool close_path)
> > +static int bnxt_hwrm_tx_ring_free(struct bnxt *bp,
> > +				  struct bnxt_tx_ring_info *txr,
> > +				  bool close_path)
> >  {
> >  	struct bnxt_ring_struct *ring = &txr->tx_ring_struct;
> >  	u32 cmpl_ring_id;
> > +	int rc;
> >  
> >  	if (ring->fw_ring_id == INVALID_HW_RING_ID)
> > -		return;
> > +		return 0;
> >  
> >  	cmpl_ring_id = close_path ? bnxt_cp_ring_for_tx(bp, txr) :
> >  		       INVALID_HW_RING_ID;
> > -	hwrm_ring_free_send_msg(bp, ring, RING_FREE_REQ_RING_TYPE_TX,
> > -				cmpl_ring_id);
> > +	rc = hwrm_ring_free_send_msg(bp, ring, RING_FREE_REQ_RING_TYPE_TX,
> > +				     cmpl_ring_id);
> >  	ring->fw_ring_id = INVALID_HW_RING_ID;
> > +	return rc;
> >  }
> 
> [Severity: Low]
> This isn't a bug introduced by this patch, but the ring ID is cleared
> here even when hwrm_ring_free_send_msg() fails. The same happens in
> bnxt_hwrm_rx_ring_free() and bnxt_hwrm_rx_agg_ring_free(). Those two also
> clear bp->grp_info[grp_idx].rx_fw_ring_id and agg_fw_ring_id. Does this
> drop the driver's only handle to a ring the firmware may still own?
> 
> After an unanswered (-EBUSY) RING_FREE, the main risk is DMA into memory
> that has already been freed. Later patches in the series seem to cover
> that:
> 
>   "bnxt_en: stop DMA before releasing rings the firmware did not free"
>   makes __bnxt_close_nic() call bnxt_stop_dma() before bnxt_free_skbs()
>   and bnxt_free_mem().
> 
>   "bnxt_en: refuse to open a device with stopped DMA" then requires the
>   driver to be rebound.
> 
> That leaves a RING_FREE the firmware rejects, for example with -EAGAIN.
> It is not counted as stuck, and the ring ID is still thrown away. Is it
> known whether firmware can keep a rejected ring DMA-active?

This predates the series. An error reply means the firmware is alive
and handled the request, and Broadcom confirmed on v6 that only a
missing response should count as stuck. Every TX/RX/AGG failure in the
production logs was a missing response.
