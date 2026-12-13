Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797135233;
	b=ByLz2GHP8/h3w7LAQvUR6QFuOktOD/1ah6cXFx1SOmSokbB/fFXwYIvd3VIShpyvdh5A
	 jWWfdN9SYGKeu4dsz839H/4HYKuJP7f1ShMg60uvebEHyW0jnbZMNkPx7R35kNn8WYbZX
	 L0d7e6l6F/NrtkA5k6eTumc/q2FXv1zodonJhlMlIPZ9ASmEMQdp/pMq+QnSO5wm6p5Yw
	 jiMfCF54WQX2D8seqBhiNxvNzS6tEtU+il9iB+OxNhiHDv2dZEB7dQsq8mxLy4QUd4AQH
	 PgqKwWqF4HURP+UmkelFEDRmvcSIsRJ5WznqM+pIwtjQ6vlwKUtW4csvOSsiZUaWmWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797135233;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=d2ChN5iQqivMoH3GH6tpki+fra/hGESNNQO3yyx2PkA=;
	b=OcHCyteEOHgKKbKjlzv8s16CcTqVCGeM4TmsLABEtjoqxJtakgz+yHwBTfuPtdHlv1rT
	 ruR2lPUFBgub2QCc3YhKsPbusir0vfcjcToo/+5Tk2gcpz+wY+zm7g4uwjQJINNkO2QQ9
	 hujxEyQf/81WsHGewzk+lKzklcmGYwbf2W/XyMrELEZWkUygeQXq2M7h1z2oA4nZa7ncP
	 b+QAdPBPtA0H2L8US99E9ctqSkpepEdl4xi6g6V+WSQtckiRueu1pEcnJ97NNXWL+XV2F
	 47sD27fG1KvL0cGcMidk3QkaKPQuRxFEJTq0gDtVwZ8lC3snFdib/VGPUJONTT8M/Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AE9TbXim;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E414606A31D;
	Sun, 13 Dec 2026 04:13:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AE9TbXim
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F6561F01562;
	Sun, 13 Dec 2026 04:13:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797135232;
	bh=d2ChN5iQqivMoH3GH6tpki+fra/hGESNNQO3yyx2PkA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=AE9TbXimp0bAM6D6HqrkNz8Eq6rwDt6DXDpNs0fIqy8vt7yY2E3vA9BsRpvgUCWc1
	 xYS8xtSgfn/+06xmUWYtx09+hCmupWYE614XrXLgtRlyXVcKmKetj2Wf5kCXy4N9oA
	 l+ijEo8B3s1vNxv+OT/dyDVnDjw7HpuC/hqmmwVF7Yc/Dv3Q6/QQZXAaBJ9+9gO8QY
	 tfdcLP6gTzcKBnkw2THQd+t6QNVr8nWYkM17qsodcHChqFdFAOYt5uM/2bhrvV71ZJ
	 d/QJe+HsiJXhC3+cPN0IZWb0iluzpzkc7smCRA29kJUXdGvwXxPhaP77zoIa+GeCp7
	 tmsIglxaljRRg==
Subject:
 Re: [PATCH net] net: amd-xgbe: clear skb after freeing on RX error path
From: netdev-bot+sashiko@kernel.org
To: zihengw03@163.com
Cc: Raju.Rangoju@amd.com, PrashanthKumar.K.R@amd.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sun, 13 Dec 2026 04:13:51 +0000
Message-ID: <179713523164.3136.9337543110155201370@kernel.org>
In-Reply-To: <20261212040149.44311-1-zihengw03@163.com>
References: <20261212040149.44311-1-zihengw03@163.com>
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

- [Medium] The `skb &&` term added to the state-save condition in
  xgbe_rx_poll() (drivers/net/ethernet/amd/xgbe/xgbe-drv.c:2446) is not…
- [Low] net: amd-xgbe: Fixes trailer cites 7d9ca345b508 instead of
  23e4eef7cf56

--

net: amd-xgbe: clear skb after freeing on RX error path

This patch fixes a double free in xgbe_rx_poll(). A freed skb could be
saved into rdata->state.skb when an errored descriptor has CONTEXT_NEXT
set and the NAPI budget runs out. The patch clears skb after
dev_kfree_skb() on the error path and adds an skb check to the
state-save condition.

> diff --git a/drivers/net/ethernet/amd/xgbe/xgbe-drv.c b/drivers/net/ethernet/amd/xgbe/xgbe-drv.c
> index 2d6d00e3689ba..8be58cff79a9b 100644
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
> @@ -2442,7 +2443,7 @@ static int xgbe_rx_poll(struct xgbe_channel *channel, int budget)
>  	}
>  
>  	/* Check if we need to save state before leaving */
> -	if (received && (!last || context_next)) {
> +	if (received && skb && (!last || context_next)) {

[Severity: Low]
The Fixes tag looks like it points at the wrong commit.

Commit 7d9ca345b508 ("amd-xgbe: Rework the Rx path SKB allocation")
reworked xgbe_create_skb(). It also moved the incomplete and
context_next initialization in front of the loop and dropped
rdata->state.incomplete and rdata->state.context_next. It did not
touch the if (error || packet->errors) block, and it did not add the
state save after the loop.

The parts that combine into this double free seem to come from
23e4eef7cf56 ("amd-xgbe: Add hardware timestamp support"). That commit
added context_next for CDA and rdata->state_saved. It also added the
post-loop block that stores skb into rdata->state.skb when the budget
runs out in the middle of a frame.

The error branch already freed skb without clearing it at that point.
The drain check before it tested only error and not packet->errors.
So a stale skb could be saved across polls starting with 23e4eef7cf56.

Stable uses this tag to decide how far back to apply the fix. Could you
check whether the trailer should be:

Fixes: 23e4eef7cf56 ("amd-xgbe: Add hardware timestamp support")

[Severity: Medium]
Is the extra skb check needed here? The skb = NULL assignment in the
error path already keeps the freed pointer from being saved.

The save block stores error and len as well as the skb. On restore,
xgbe_rx_poll() also skips the memset of ring->packet_data:

	if (!received && rdata->state_saved) {
		skb = rdata->state.skb;
		error = rdata->state.error;
		len = rdata->state.len;
	} else {
		memset(packet, 0, sizeof(*packet));
		...

The restored error value drives the drain loop:

	/* Earlier error, just drain the remaining data */
	if ((!last || context_next) && error)
		goto read_again;

With the new gate, no state is saved when skb is NULL in the middle of a
frame. The next poll then runs the memset, clears error and len, and
parses the rest of a frame that is being dropped as if it were a new
frame.

Take the scenario from the commit message. The LD descriptor has
packet->errors and CDA=1, and the budget runs out. With only the
skb = NULL change, {skb=NULL, error=0} would be saved. The next poll
would restore without the memset, so LAST and packet->errors would stay
set and the context descriptor would be consumed as part of the errored
frame.

With the skb check, nothing is saved. After the memset, xgbe_dev_read()
handles the CTXT descriptor like this:

	if (XGMAC_GET_BITS_LE(rdesc->desc3, RX_NORMAL_DESC3, CTXT)) {
		/* Timestamp Context Descriptor */
		xgbe_get_rx_tstamp(packet, rdesc);

		XGMAC_SET_BITS(packet->attributes, RX_PACKET_ATTRIBUTES,
			       CONTEXT, 1);
		XGMAC_SET_BITS(packet->attributes, RX_PACKET_ATTRIBUTES,
			       CONTEXT_NEXT, 0);
		return 0;

LAST stays 0, so the descriptor is merged into the next frame through
read_again. A normal descriptor never clears RX_TSTAMP.

Could the next frame then be delivered with the dropped frame's hardware
timestamp if it has no context descriptor of its own?

Two other paths also leave skb NULL with error set.

The first is when xgbe_create_skb() fails on the first descriptor of a
multi-descriptor frame:

	if (!skb) {
		error = 1;
		goto skip_data;
	}

If dev_read() then reaches a descriptor that hardware still owns, the
loop breaks. Before this patch, {skb=NULL, error=1, len} was saved and
the rest of the frame was drained.

Now the continuation descriptors would be parsed as a new frame. That
allocates another skb while memory is already short. The frame is then
dropped only because the buf2_len > dma_len check trips at the LD, not
by the intended drain.

The second is the buf2_len > rdata->rx.buf.dma_len check. It can set
error = 1 on a single-descriptor frame with CDA=1 before any skb exists.
If the context descriptor is not ready yet, the drain state is lost in
the same way.

Saving state.skb = NULL looks safe. The restore path calls
xgbe_create_skb() when skb is NULL, and dev_kfree_skb(NULL) does
nothing.

Would it be enough to drop this hunk and keep only the skb = NULL
change?

>  		rdata = XGBE_GET_DESC_DATA(ring, ring->cur);
>  		rdata->state_saved = 1;
>  		rdata->state.skb = skb;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261212040149.44311-1-zihengw03%40163.com
