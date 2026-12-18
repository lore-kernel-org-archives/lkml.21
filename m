Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797561521;
	b=VB2LWkD1Ew0T+qdUe7Ah6Cryk1io3EiEWOjf/jxe2U2NJ/pz1+DxBy/9FWBVUQ9iPFyS
	 TyfhGeEfGXhguJrUsTGsVnRr2ISZOjOq0uivD5wHT7Q4oXKS7ozmZM44huRZVXWU/WOHp
	 u10QLgD50kfXL/objSS3NYz46SOjUUZ617m5eaLHp2iraqNNF9u1OXa9vHtEhiRJjtRQt
	 U9ydXt6o959gt+Oa7X+6dwjb+vsLFMyKEpnvQtKpE/dxqN0Sqpzx4gT60Pcx6wUAYL/FW
	 U8IQlcDejW01H0A+6W21Ux9SyqCR5dwdTHF3Y66RX18uesCLoRwPwx7Hmheyr3dgsPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797561521;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Y1Ofui+3TAYDyCz6jew6Nu3C+uThoK0nkLgg7uCtP20=;
	b=e65ArXCMeQdCPgJVXdMNgM4uwcN2aMlpSogiiWi8WCVkgHmaNgzYUYrZjg+JuoP3tgcT
	 Sj78rH3lY16Cmto198orDjmz1hKLuzLwDtldglgjnFQqpDg4VWRC0rWlqOQsF1WnTN6a9
	 mzws2hGrdOxMo3remaGO8QtUJ1jLsYSyKSS+ZF2CUMVfBZ8fZigd3Y+en4CXz7IU57MKm
	 NAQ4ZdnEoxKTQtyawICoJNblWFxWsg9dG7IsNqgfnNThTCpFK8jB2EVwKPc1eeIDUxg8P
	 qRA6ACPhAENj9fwXJobG+Lq+/oNf8FfH30RyIqPC5sREUqkIME/VsVX4M9j5OlbT3Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="FvEyI8/G";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1308606A68C;
	Fri, 18 Dec 2026 02:38:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FvEyI8/G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 735D31F00AC4;
	Fri, 18 Dec 2026 02:38:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797561521;
	bh=Y1Ofui+3TAYDyCz6jew6Nu3C+uThoK0nkLgg7uCtP20=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=FvEyI8/Gi2m7F5ZZpkXPhW/QcXAM3Z9LUDwrE+dZ6RvlEE8YiCLjjqmrUdKIrHaRx
	 zMOl2Mk4MYJ8/rJNoVzBdiNBufxULgieKRcqCMfeO3amdwhrYewGPoExTOxTaDPaxg
	 pn8yk5He5Qvs88LIoZhJb4TcK0bD59HvVNiNqypgCsUFYfWVLZdJgChJfsnfmr076P
	 y/wZQCXXCvjYhYM6b70dPKTy3XTE2fjtWfP8cvt0O4LXeDSHoCNu551m7B7UnLs8oX
	 nSBKNtilFj4uTeA292OHaPZ4I+mK7PRsbOOwEaN94AsRYZkK2Ql93pzTYeRhB7EfrP
	 RY2w5sepc72bQ==
Subject: Re: [PATCH net 4/5] octeontx2-pf: size the RQ buffers to the XSK
 frame for zero-copy queues
From: netdev-bot+sashiko@kernel.org
To: nshettyj@marvell.com
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, sgoutham@marvell.com,
 gakula@marvell.com, rkannoth@marvell.com, sbhatta@marvell.com,
 bbhushan2@marvell.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me, sumang@marvell.com
Date: Fri, 18 Dec 2026 02:38:40 +0000
Message-ID: <179756152005.3147.10363784904370496010@kernel.org>
In-Reply-To: <20261214233809.55946-5-nshettyj@marvell.com>
References: <20261214233809.55946-5-nshettyj@marvell.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete for unaligned UMEM pools, and correct
  aligned-mode behaviour depends on a recent helper change that the…
- [High] On OcteonTX2 (CN9K) silicon, otx2_init_hw_ops() picks
  otx2_hw_ops because CN10K_LMTST is not set.
- [Medium] Before this patch the LPB size for XSK RQs was
  DMA_BUFFER_LEN(rbsize), normally 1920 bytes.

--

octeontx2-pf: size the RQ buffers to the XSK frame for zero-copy queues

For RQs that have an XSK pool, this patch takes the RQ lpb_sizem1 from
xsk_pool_get_rx_frame_size() instead of the page pool buffer size. It
also clamps the value to the maximum of the 12 bit field. The intent is
to stop the NIX from writing a received frame past the end of a UMEM
chunk.

> diff --git a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c
> index a8d4848595369..b476c86792658 100644
> --- a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c
> +++ b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c
> @@ -887,9 +887,18 @@ void otx2_sqb_flush(struct otx2_nic *pfvf)
>  
>  int otx2_rq_init(struct otx2_nic *pfvf, u16 qidx, u16 lpb_aura)
>  {
> +	u32 lpb_sizem1 = (DMA_BUFFER_LEN(pfvf->rbsize) / 8) - 1;
> +	struct otx2_pool *pool = &pfvf->qset.pool[lpb_aura];
>  	struct otx2_qset *qset = &pfvf->qset;
>  	struct nix_aq_enq_req *aq;
>  
> +	if (pool->xsk_pool) {
> +		u32 frame_sizem1 = xsk_pool_get_rx_frame_size(pool->xsk_pool) / 8 - 1;

[Severity: High]

Can this size still overrun the chunk for a UMEM registered with
XDP_UMEM_UNALIGNED_CHUNK_FLAG?

xsk_pool_get_rx_frame_size() measures the frame from the XSK data
start. The address given to the NIX is rounded up first:

otx2_xsk.c:otx2_xsk_pool_alloc_buf() {
    ...
	*dma = OTX2_DATA_ALIGN(xsk_buff_xdp_get_dma(xdp));
	/* Adjust xdp->data for unaligned addresses */
	delta = *dma - xsk_buff_xdp_get_dma(xdp);
	xdp->data += delta;
    ...
}

otx2_aura_init_ptrs() posts XSK buffers without OTX2_HEAD_ROOM, and the
RQ has first_skip of 0. So the NIX starts writing at the rounded address,
and only frame_size - delta bytes are left in the chunk. lpb_sizem1 does
not subtract delta.

In aligned mode, xsk_pool_get_rx_frame_size() returns
ALIGN_DOWN(frame_size, 128), which comes out equal to frame_size - delta.
In unaligned mode, xp_init_xskb_dma() does:

	xskb->dma = xskb->frame_dma + pool->headroom + XDP_PACKET_HEADROOM;

Here frame_dma comes from an arbitrary fill address, so delta (0..127)
has nothing to do with the frame size.

Take 2048 byte chunks, UMEM headroom 256, and (addr + 512) % 128 == 1.
lpb is programmed as 1536 bytes, but only 1409 bytes are left after the
rounded pointer. A 1514 byte frame would then be written 105 bytes past
the end of the chunk. It would land in the next UMEM chunk, or past the
end of the UMEM for the last chunk.

Nothing in otx2_xsk_pool_enable() rejects unaligned pools. Could the
worst case shift (OTX2_ALIGN - 1) be subtracted for unaligned pools? The
pointer rounding could also be dropped, or unaligned pools rejected.

Aligned mode is only correct because of the ALIGN_DOWN(frame_size, 128)
in xsk_pool_get_rx_frame_size(). That was added by commit 1ee1605138fc
("xsk: respect tailroom for ZC setups"), which came after efabce290151
in the Fixes tag. Without 1ee1605138fc, the helper returns
chunk - 256 - headroom.

Take a stable tree without that commit, aligned mode and headroom 300.
lpb would be 1488 bytes, the pointer would move from chunk+556 to
chunk+640, and only 1408 bytes would be left. The NIX could then write
80 bytes into the next chunk.

Should this dependency be noted for stable, or handled in the driver?

> +
> +		/* lpb_sizem1 is a 12 bit field */
> +		lpb_sizem1 = min_t(u32, frame_sizem1, GENMASK(11, 0));
> +	}

[Severity: High]

On CN9K silicon, is the NIX still told about more space than the chunk
holds once XSK buffers are refilled?

otx2_init_hw_ops() picks otx2_hw_ops when CN10K_LMTST is not set. Its
refill callback always adds OTX2_HEAD_ROOM, including for buffers that
come from otx2_xsk_pool_alloc_buf():

otx2_txrx.c:otx2_refill_pool_ptrs() {
    ...
	while (cq->pool_ptrs) {
		if (otx2_alloc_buffer(pfvf, cq, &bufptr))
			break;
		otx2_aura_freeptr(pfvf, cq->cq_idx, bufptr + OTX2_HEAD_ROOM);
		cq->pool_ptrs--;
	}
    ...
}

cn10k_refill_pool_ptrs() and otx2_aura_init_ptrs() both skip the
headroom for XSK pools:

	ptrs[num_ptrs] = pool->xsk_pool ?
			 (u64)bufptr : (u64)bufptr + OTX2_HEAD_ROOM;

The new lpb_sizem1 assumes the NIX writes from the aligned frame start.
Take 2048 byte aligned chunks with UMEM headroom 256. lpb is 1536 bytes,
but a refilled pointer sits at chunk+640, which leaves 1408 bytes. A
frame of up to 1538 bytes could then be written up to 128 bytes into
the next UMEM chunk.

The XSK RX path also reads from xsk_buff->data and not from
cqe->sg.seg_addr. On CN9K, these refilled buffers would therefore
deliver data at the wrong offset.

The mismatch in otx2_refill_pool_ptrs() is older than this patch. Since
this patch aims to close the chunk overrun, should
otx2_refill_pool_ptrs() be changed to match cn10k_refill_pool_ptrs() as
part of the fix?

[Severity: Medium]

The LPB size can now be smaller than the NIX maximum receive length.
Does that make the hardware split packets across buffers on XSK RQs?

Before, the XSK RQ LPB size was DMA_BUFFER_LEN(rbsize), normally 1920
bytes. That is always above maxlen while XDP is attached:

otx2_common.c:otx2_hw_set_mtu() {
    ...
	req->maxlen = mtu + OTX2_ETH_HLEN + OTX2_HW_TIMESTAMP_LEN;
    ...
}

With MAX_XDP_MTU, maxlen is at most 1538. With 2048 byte chunks and a
UMEM headroom of 512, the new LPB size is 1280 bytes. A standard 1514
byte frame would then be split over more than one LPB buffer from the
same aura.

The XSK branch of otx2_xdp_rcv_pkt_handler() assumes one buffer per
packet:

	if (pool->xsk_pool) {
		xsk_buff = pool->xdp[--cq->rbpool->xdp_top];
		if (!xsk_buff)
			return false;

		xsk_buff->data_end = xsk_buff->data + cqe->sg.seg_size;
		act = bpf_prog_run_xdp(prog, xsk_buff);
		goto handle_xdp_verdict;
	}

When a packet is split, this code would:

- deliver only the first segment to the AF_XDP application.

- pop one xdp[] entry and increment cq->pool_ptrs once. The aura would
  lose a buffer for each extra segment, and RX would eventually stall.

- let the pool->xdp[] LIFO drift away from the buffers the NPA aura
  hands out. Later CQEs would then map to the wrong xdp_buff.

otx2_xsk_pool_enable() never compares xsk_pool_get_rx_frame_size() with
the programmed maxlen. Should pools whose RX frame size is below maxlen
be rejected there? The other option is for the XSK RX path to handle
multi-segment CQEs.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214233809.55946-1-nshettyj%40marvell.com
