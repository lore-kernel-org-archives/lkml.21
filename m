Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514190;
	b=UEQLaxhnNftrW3NvW9zTjGrYLw9BAHEtFhnQX3QD6Oa8J0YoTGGx/FtbZsK3GeXgUD+K
	 UJoyKvOoRwf/1IoAveVaFs8hA2qKAfhIGgRSSC0hvxKNv4TjjC2h6tEPWF5hMT3MxyH8e
	 wHZ9mzn96hNHbHCqsTBN4feb1+A6SPqXTb7uvG7H+TeGJOntvOJMstZ9E5inUBJrkqc04
	 KJoZiYGcAlCIwVLA1n6lCLNKVd29oeg8UD5tTI95ysEt0Dr7Suz/G4fksLRknBbQ5IWEt
	 XxLP/9pOtt8yQjcApZZpSQel+fVorqBord9Cjyr0DoWJkJuuOwomhQC/3Qwgdbkhc1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514190;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=2qPsKgKAEvqiJLWEz8eNXVLwYGtGVxTG85FHBjNt5Tw=;
	b=Y7K5+AZ9hX6zXcaDdHyqhpLB+HtoWwXmt4XWfJNTbOATF0GNEpzODp2vl/3pDin/JWKA
	 WD2KcNjyypKTqt9Hv0Qw9HSNpBEdpMwzHud3WWfb4a67pJqLfKMVbdIW1ATG7CbCIDf/m
	 OhYngMGD5joq+AX6ZzmZe10Qe2mYMezvWSifXd/OhSMM75KBvols43zs+WlFL2LyURd8j
	 n7YWParR9JG73geM+EpeMxXXcbHniYtGqmBwDOwYvEbddg4CZV5dG/2E6lq2AprXJ/DG6
	 xgRQdE17TrxeNdQmXxli4uSSVH1Sq0EwvqEIJqqpo79ZCNkC08MRh8vHGwVh7I3XIwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="FOq/X+8d";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 914DE606A31D;
	Thu, 17 Dec 2026 13:29:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FOq/X+8d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7F3D1F00936;
	Thu, 17 Dec 2026 13:29:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514190;
	bh=2qPsKgKAEvqiJLWEz8eNXVLwYGtGVxTG85FHBjNt5Tw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=FOq/X+8dhuzj/gBJulijY2J7Og2nS4V/U+RkEeyNmwBIVeOTVKsALFpLTUnzSHgs/
	 sTV4RzpeCZcq4xHTjh4foF9KzVJPPjkd96AN1sUEDnSS5Fr022LnYtO4uc4hwJLECn
	 O7jpApkHGtb0Vy7AJp62BmCKQru9M7MAwo2Wzv6oElrFaQtaXg2IO/AOve4jJECJ2O
	 htxYwUufwxtWkS1/a8HXFTT1hA7Ii5Lo8nV1QIR/x+gumN7UlcMZIYGLpdvCocLfLJ
	 w28ptXkeZIvRjJgCC2jWkbdtRRjGK53vKM8Ks45bWZJFY5wWBpd6/MsrMztrIdEKze
	 TTJXTixNZyxfg==
Subject:
 Re: [PATCH net v2] net: amd-xgbe: clear skb after freeing on RX error path
From: netdev-bot+sashiko@kernel.org
To: zihengw03@163.com
Cc: Raju.Rangoju@amd.com, PrashanthKumar.K.R@amd.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 17 Dec 2026 13:29:49 +0000
Message-ID: <179751418950.3147.12388514332602945369@kernel.org>
In-Reply-To: <20261214132926.228160-1-zihengw03@163.com>
References: <20261214132926.228160-1-zihengw03@163.com>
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

Critical: 0 · High: 0 · Medium: 1 (3) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] net: amd-xgbe: xgbe_rx_poll() fails to drain context desc on
  packet->errors
- [Low] The commit message body, above the `---` line, says: "v1 was
  reproduced with KASAN in QEMU; v2 drops the extra state-save guard…

Pre-existing issues:
- [Medium] The same double free this patch fixes in amd-xgbe is still
  present in the derived driver drivers/net/ethernet/synopsys/dwc-…
- [Medium] In xgbe_rx_poll() (drivers/net/ethernet/amd/xgbe/xgbe-drv.c),
  a frame whose last descriptor has a frame error (packet->errors set by…
- [Medium] A partly assembled RX skb that xgbe_rx_poll() parks in
  rdata->state.skb across NAPI polls is never freed at teardown.

--

net: amd-xgbe: clear skb after freeing on RX error path

This patch sets skb to NULL after dev_kfree_skb() on the error path in
xgbe_rx_poll(). Without it, a freed skb can be saved in rdata->state.skb
and freed a second time on the next poll. This happens when an errored
descriptor also has CDA set and the NAPI budget runs out on it.

> Found by LLM-assisted static analysis. v1 was reproduced with KASAN in
> QEMU; v2 drops the extra state-save guard (pending x86_64 compile and
> runtime verification).

[Severity: Low]
This isn't a bug, but this paragraph is above the --- line, so it will
end up in the git history. Could the testing status and the v1/v2 notes
move below the --- line?

The text also says the submitted version has not yet been compile or
runtime tested. Can that be confirmed before the patch is applied?

QEMU doesn't appear to have an AMD XGBE device model. How was the
hardware condition produced for the KASAN reproduction? The condition
is an errored last descriptor with CDA=1 and the budget running out on
that descriptor.

It may also be worth saying in the message that CDA is only set when RX
hardware timestamping is enabled.

> diff --git a/drivers/net/ethernet/amd/xgbe/xgbe-drv.c b/drivers/net/ethernet/amd/xgbe/xgbe-drv.c
> index 2d6d00e3689ba..edfc8944f013f 100644
> --- a/drivers/net/ethernet/amd/xgbe/xgbe-drv.c
> +++ b/drivers/net/ethernet/amd/xgbe/xgbe-drv.c
> @@ -2333,6 +2333,7 @@ static int xgbe_rx_poll(struct xgbe_channel *channel, int budget)
>  
>  		if (error || packet->errors) {
>  			dev_kfree_skb(skb);
> +			skb = NULL;
>  			goto next_packet;
>  		}
>  

[Severity: Medium]
Does this fix the root cause, or only the budget-exhausted symptom?

The frame dropped here can have the local error at 0, with the error
coming only from packet->errors (ES=1 with a non-checksum ETLT on the
LD=1 descriptor). The drain check just above only tests the local
variable:

	/* Earlier error, just drain the remaining data */
	if ((!last || context_next) && error)
		goto read_again;

With context_next set, the frame is retired here before its timestamp
context descriptor has been consumed. That happens whatever the
remaining budget is.

If the budget runs out on this iteration, the save block at the end of
xgbe_rx_poll() stores state.skb = NULL (with this patch) and
state.error = 0. The commit message says state.error is preserved for
draining, but here it is 0.

The next poll only drains the context descriptor because
ring->packet_data is not cleared on restore, so packet->errors and
LAST are still set. That path calls dev_kfree_skb(NULL) and increments
packet_count again. The same dropped frame is therefore charged against
the NAPI budget twice.

If budget remains, the memset() at the top of the loop clears
packet->errors and LAST. xgbe_dev_read() then parses the orphan context
descriptor as the start of a new frame. xgbe_get_rx_tstamp() sets
RX_TSTAMP and packet->rx_tstamp while LAST stays 0, so the descriptor
is merged into the next frame. That frame can then be delivered with
the dropped frame's timestamp.

The same thing happens if dev_read() returns 1 because hardware still
owns the context descriptor. In that case the zeroed packet is what
gets saved, together with the stale local context_next.

Would it be better to also test packet->errors in the drain check, so
the context descriptor is consumed in the same iteration as the errored
frame? The frame would then only reach next_packet after its context
descriptor, and the save block would not see context_next set for it.

With that change, is the skb = NULL still needed as a defensive
measure, or does it become unnecessary? Either way, could the commit
message say which descriptor sequences are actually fixed?

[Severity: Medium]
This is a pre-existing issue, but what happens to the timestamp context
descriptor that belongs to this errored frame?

Suppose the error comes only from packet->errors, so the local error is
0, and context_next is 1. Then the drain check just above this branch
doesn't fire:

	/* Earlier error, just drain the remaining data */
	if ((!last || context_next) && error)
		goto read_again;

The frame is retired here before the context descriptor in the next
slot has been consumed.

If budget remains, the next loop iteration clears packet with memset().
xgbe_dev_read() then parses the orphan context descriptor as the start
of a new frame:

xgbe_dev_read()
	if (XGMAC_GET_BITS_LE(rdesc->desc3, RX_NORMAL_DESC3, CTXT)) {
		/* Timestamp Context Descriptor */
		xgbe_get_rx_tstamp(packet, rdesc);
		...
		return 0;
	}

xgbe_get_rx_tstamp() sets RX_TSTAMP and packet->rx_tstamp, and LAST
stays 0. xgbe_rx_poll() therefore goes back to read_again and merges
this descriptor into the next real frame.

The same thing happens on the next poll if hardware still owned the
context descriptor and a zeroed packet state was saved. The descriptor
is only drained correctly when the budget runs out exactly on the
errored frame, because only then is packet restored without the
memset().

Nothing on a normal descriptor clears RX_TSTAMP. Wouldn't the next
delivered skb then get the dropped frame's timestamp?

xgbe_rx_poll()
	if (XGMAC_GET_BITS(packet->attributes,
			   RX_PACKET_ATTRIBUTES, RX_TSTAMP)) {
		hwtstamps = skb_hwtstamps(skb);
		hwtstamps->hwtstamp = ns_to_ktime(packet->rx_tstamp);
	}

Two things have to be true for this to happen: RX hardware timestamping
is enabled, and an errored frame reaches the ring.

[Severity: Medium]
This is a pre-existing issue in a separate driver and is not introduced
by this patch. Does xlgmac_rx_poll() in the derived dwc-xlgmac driver
have the same double free?

drivers/net/ethernet/synopsys/dwc-xlgmac-net.c:xlgmac_rx_poll() {
	...
	if (error || pkt_info->errors) {
		if (pkt_info->errors)
			netif_err(pdata, rx_err, netdev,
				  "error in received packet\n");
		dev_kfree_skb(skb);
		goto next_packet;
	}
	...
	if (received && (incomplete || context_next)) {
		desc_data = XLGMAC_GET_DESC_DATA(ring, ring->cur);
		desc_data->state_saved = 1;
		desc_data->state.skb = skb;
	...
}

Suppose the last descriptor has both ES and CDA set and the budget runs
out on that iteration. The freed skb is then saved in
desc_data->state.skb.

The next poll restores it without the memset(), so pkt_info->errors is
still set when the context descriptor is read. dev_kfree_skb() is then
called on the stale pointer a second time.

dwc-xlgmac doesn't seem to program MAC_TSCR or have a hwtstamp
configuration path, so it isn't clear whether CDA can ever be set on
that hardware. If it can, should the same skb = NULL change go there
too?

[Severity: Medium]
This isn't a bug introduced by this patch, but is a partly built skb
that was saved in rdata->state.skb ever freed at teardown?

The save block at the end of xgbe_rx_poll() stores a live skb, with
frags already added by skb_add_rx_frag(), in two cases:

- dev_read() hits a descriptor that hardware still owns in the middle
  of a multi-descriptor frame.
- The budget runs out on a good frame with CDA=1.

	if (received && (!last || context_next)) {
		rdata = XGBE_GET_DESC_DATA(ring, ring->cur);
		rdata->state_saved = 1;
		rdata->state.skb = skb;

On ifdown, restart, MTU change or ring reconfiguration,
xgbe_free_rx_data() calls xgbe_unmap_rdata() on every rdata. That
function only drops the pointer:

drivers/net/ethernet/amd/xgbe/xgbe-desc.c:xgbe_unmap_rdata() {
	...
	if (rdata->state_saved) {
		rdata->state_saved = 0;
		rdata->state.skb = NULL;
		rdata->state.len = 0;
		rdata->state.error = 0;
	}
}

Does this leak the skb and its frag pages? xgbe_rx_refresh() can't
release it either, because it only unmaps entries in [dirty, cur) and
the saved state sits at cur.

Adding dev_kfree_skb() to xgbe_unmap_rdata() would not be enough on its
own. The restore at the top of the loop never clears state_saved or
state.skb:

	if (!received && rdata->state_saved) {
		skb = rdata->state.skb;
		error = rdata->state.error;
		len = rdata->state.len;

A slot that has already been restored would still hold a stale pointer,
and freeing it at teardown would be a double free. Would the restore
path also need to clear the saved state when it uses it?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214132926.228160-1-zihengw03%40163.com
