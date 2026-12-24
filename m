Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798077895;
	b=IhmPlYlrkXrMfFDsVfUHG9HUjCRhGfWUlShnrwiHhu9OkRC/0suxygukwuePq9t0vdUy
	 YZaiPiNGjmftvTNM4yxkcaZf3v+PXJQo30FtzO8a+2Zp/IbZt0VHQutAdy0/pVU7PSYmX
	 QwGf7mX8+Kp4L1Cg2aJ6zF4gaXAEi9cf4xa3qBhad51hPouz/4tpQOXG6gi1e3Xn7kO72
	 l6Lzg54oHOtWfk6Z5hTFFJMDIUk1nFwr6YshYy3NOVhbwgVncM9ktW7Y7koSsz8yEWVUV
	 3pUk1FtQwmKSVWrTZ2ORlVTK6tbowGZ1RdOb2MjJpKqak880GBfCt/rbdV9bguenGuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798077895;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=G1ETbZyHN89ZyB5dvPmcyg8mgXui2z3wze/M5zyg1ts=;
	b=Etw5mTobr2lCst1dHWAFTl2DcCaKNW0CVBVzVjOgdRtNcDBYFBH+HPBL5UdByiyS8uMt
	 GLdwyBnJbnl4JNa9lr+iPml5nCDfUO7ukZtCqbPtzg1JmL+QzI+Bp1/TsAItAIwH/DblT
	 Z5QHLrrLTzIYaD1P/GKDpTlSj7FsjSXGLxFR32Fex7mcTA6WsZIObHMhqqdAeGzFjbiyU
	 tgQcj/LYy1zgkBiRXKHXxs+792IhdADBPxPDKAjtJ6YV3i7Zarl6jkuOIGUbYgbjtC6v6
	 /o2Xl4CbfxFwCsOCFLOHsnQ+HVr74rk3cgWqB5c3I74dfwaVV5XIKjNL3RWJ6dq+VSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bu6pu9Jw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DE47606A31A;
	Thu, 24 Dec 2026 02:04:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bu6pu9Jw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6ACC01F000D9;
	Thu, 24 Dec 2026 02:04:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798077894;
	bh=G1ETbZyHN89ZyB5dvPmcyg8mgXui2z3wze/M5zyg1ts=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=bu6pu9JwiJxe/R12re/pkkyW0mVtfPX2jsdbxRGFufTf0PCEKTZOPZxTeRUjPZevJ
	 pvs+XIF3FKhQ5+MYGw4GzcXZTDJr76qTVR1foJ+fYYzr5EVu0rn/087hTdCNfo4QVR
	 c2bRjE0cGxM0Zrj6kGOl28qVLtpj+QBRNYsDz1ZRNu9PE35jyoD1hcc9ADFX7PJrfp
	 qFlJD4hKMKTDbFAnJX39J7FLBw/Bxet84DkuMYdCqy0Z0WS0M4+nL5AynKKCOIG54y
	 pJtUVTk2ZTCaxbK1EtEAfvQg4UWreX0l1wB60dSr4TiXYYSzL3PpJ1rNcaX7TBMUaD
	 2QB3Ag3ng3I5w==
Subject: Re: [PATCH] net: jme: replace smp_wmb() with smp_mb__after_atomic()
 in jme_stop_queue_if_full()
From: netdev-bot+sashiko@kernel.org
To: wangyang25@otcaix.iscas.ac.cn
Cc: cooldavid@cooldavid.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, kuba@kernel.org
Date: Thu, 24 Dec 2026 02:04:54 +0000
Message-ID: <179807789401.179043.17726474774936528640@kernel.org>
In-Reply-To: <179782946957.3834726.2329080068939711782@otcaix.iscas.ac.cn>
References: <179782946957.3834726.2329080068939711782@otcaix.iscas.ac.cn>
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

Critical: 0 · High: 1 · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch only fixes half of the store-buffering (Dekker) pair,
  so the lost TX wakeup it claims to close can still happen.
- [Low] The commit message is missing information a maintainer or stable
  backporter needs, and includes material that does not belong in a…

--

net: jme: replace smp_wmb() with smp_mb__after_atomic() in jme_stop_queue_if_full()

This patch replaces the smp_wmb() after netif_stop_queue() in
jme_stop_queue_if_full() with smp_mb__after_atomic(). The goal is to close
a store-buffering (Dekker) race between stopping the TX queue and
rechecking nr_free.

> Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>

[Severity: Low]
Should this carry a Fixes: tag? The stop side smp_wmb() changed here and
the wake side smp_wmb() in jme_wake_queue_if_stopped() both come from the
original driver commit:

Fixes: 95252236e73e ("jme: JMicron Gigabit Ethernet Driver")

The changelog doesn't describe the user visible effect. That effect is a
lost TX wakeup, which leaves the queue stopped until the TX watchdog calls
jme_tx_timeout() and resets the device.

It also doesn't say which architectures are affected. On x86, set_bit()
and atomic_add() are LOCK prefixed and smp_mb__after_atomic() is only
barrier(), so the change does nothing there.

Kernel changelogs don't usually include a GitHub URL, a version string, a
file:line reference, a pasted code block or markdown formatting. Could
these be replaced with a short description of the race?

The Verification section cites a herd7 result but leaves out the litmus
test. Could the test be included? It would show whether the "Never 0 3"
outcome depends on a full barrier on both threads. This patch only adds
one on the stop side.

> diff --git a/drivers/net/ethernet/jme.c b/drivers/net/ethernet/jme.c
> index acb4d41f56e10..ee26740b63c05 100644
> --- a/drivers/net/ethernet/jme.c
> +++ b/drivers/net/ethernet/jme.c
> @@ -2172,7 +2172,7 @@ jme_stop_queue_if_full(struct jme_adapter *jme)
>  	if (unlikely(atomic_read(&txring->nr_free) < (MAX_SKB_FRAGS+2))) {
>  		netif_stop_queue(jme->dev);
>  		netif_info(jme, tx_queued, jme->dev, "TX Queue Paused\n");
> -		smp_wmb();
> +		smp_mb__after_atomic();
>  		if (atomic_read(&txring->nr_free)
>  			>= (jme->tx_wake_threshold)) {
>  			netif_wake_queue(jme->dev);

[Severity: High]
Does this fix only one half of the store-buffering pair? The wake side is
unchanged. Here is jme_tx_clean_tasklet():

	atomic_set(&txring->next_to_clean, i);
	atomic_add(cnt, &txring->nr_free);

	jme_wake_queue_if_stopped(jme);

And jme_wake_queue_if_stopped() still has:

	smp_wmb();
	if (unlikely(netif_queue_stopped(jme->dev) &&
	atomic_read(&txring->nr_free) >= (jme->tx_wake_threshold))) {

atomic_add() is a void RMW with no ordering. smp_wmb() only orders stores
against later stores. So nothing orders the nr_free store before the
netif_queue_stopped() load.

Can this sequence still lose the wakeup on arm64, POWER or RISC-V?

CPU0 jme_start_xmit()->jme_stop_queue_if_full()
  reads nr_free < MAX_SKB_FRAGS+2
  netif_stop_queue() sets XOFF

CPU1 jme_tx_clean_tasklet()
  atomic_add(cnt, &txring->nr_free)    (still in the store buffer)
  jme_wake_queue_if_stopped()
    smp_wmb()
    netif_queue_stopped() sees XOFF clear, skips the wake

CPU0
  smp_mb__after_atomic()
  atomic_read(&txring->nr_free) sees the old low value,
  skips the fast wake

The queue then stays stopped even though descriptors are free. If that
was the last outstanding completion, nothing wakes the queue. It stays
stopped until dev_watchdog calls jme_tx_timeout() after TX_TIMEOUT and
resets the device.

The commit message's own herd7 result says DMB ISHST allows this outcome.
The "Never" result needs a full barrier on both threads.

The in-tree helpers follow the same rule. netif_txq_try_stop() in
include/net/netdev_queues.h uses smp_mb__after_atomic(), and its comment
says it pairs with a barrier in __netif_txq_completed_wake(). That
function gets an smp_mb() through netdev_txq_completed_mb().

Should the smp_wmb() in jme_wake_queue_if_stopped() become smp_mb()? The
other option is to add smp_mb__after_atomic() right after the atomic_add()
in jme_tx_clean_tasklet(). Converting both sides to the
netif_txq_maybe_stop() and netif_txq_completed_wake() helpers would also
work.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/179782946957.3834726.2329080068939711782%40otcaix.iscas.ac.cn
