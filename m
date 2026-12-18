Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559066;
	b=xqp1sg+kXC12vsk8iq+mv9Fcw/iC9Zow22eGs6uCwQN7yvJnVwn+iEl1qDvHK7G5VGOn
	 lrAYaokxJNtTe97Y/v/h+mCyQXWM8iu8kZ6vxuidxM4vLo/nt2w2D1TX0TEeIDiu9Yh0A
	 t693XNyuQ1pJ0NR1QIHawJFPGT1EtjZkDCFsmmGzVc+NPZK3T8suQlm6LrV5pyx1qXWQ+
	 ccnJ7Hw4SimJjnt+H/zo7i1fXCCFhgahiY4btSbaP5udUnqYBK8Ath1sQIuMlJ/rLpRBJ
	 +irNWtwaPvug/CXDC8ppULYZhB+6FBBCleyQUUX15sat2Um8Lgc7cRJ7hXOg60WdfCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559066;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ZB+SMIvy2CiYBHPb1HI0YpEtPgdxcfxWZPgrKG7aoyk=;
	b=nEEvidKPhqLxp6BhoEf44yrbfRAypun1bkD3EX4KUdgAofMBqR9sE7/LWzHmcJs+pNYh
	 a4R5JtCLwkvIlSfD04RJImwkeYN34mVgAtI1dXC8fthhXX2NotmdD3wmM17rzC2IAgZB3
	 7i7RXYFuMzwOe8zIt+AiLtXX2gQx9YjYBs2HmAUfaHLnEVWQf0aFkMmTmAhGItGrLTBtB
	 ZsDTzpu5K7uoc/UMkRf3WbOs2SiWEDb+4z95LBQb3LvVJn2SyzSU7JgELAAG1uOJ6i1ON
	 Slb4tBC30Q6bwnVfbQphtYuI3NNYkUpXczGkaoyP+0AieNecnoSBa7uO50pyAOnXeCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fNQ1I4HW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DDD3606A6B1;
	Fri, 18 Dec 2026 01:57:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fNQ1I4HW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE0301F000D9;
	Fri, 18 Dec 2026 01:57:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797559066;
	bh=ZB+SMIvy2CiYBHPb1HI0YpEtPgdxcfxWZPgrKG7aoyk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=fNQ1I4HWPkC+xb5spGKKEKw3y9CjrXkFgQ7pKhO0v9ujR0Zm6qt5reaAdR1t9a6E+
	 RGZsOJ4ams43NzJ0wHv8nxdiIB+qMtklrtJGLI9ErdspSfOUUY1NSyqnT9jM5JelS4
	 iYjZPgYfeNK7Sqpx+7cCAsvbTKldUUPGM8BQ9lZ7v/lQojEckAMPjLDNKBB58TTi7v
	 13V/dZyJ48uWrWG24sSx0jf04+J9XXK2e939uu1h2rDI9wK9VXVhsf1HC+vil3+xTd
	 z3Y1pJzi5e9B5enarF4FevMJ0nnFCQPge8m8hIJmE3q78FkOJEC0PbK4Ynv6w8LMTX
	 nJpIMM9O790iQ==
Subject: Re: [PATCH] nfc: nci: stop queuing cmd_work when unregistering device
From: netdev-bot+sashiko@kernel.org
To: naveh.me123@gmail.com
Cc: krzk@kernel.org, kuba@kernel.org, davem@davemloft.net, edumazet@google.com,
 pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 syzbot+c2d417f06523d8133c6a@syzkaller.appspotmail.com
Date: Fri, 18 Dec 2026 01:57:45 +0000
Message-ID: <179755906540.3147.11806346620541473108@kernel.org>
In-Reply-To: <20261214195737.105090-1-naveh.me123@gmail.com>
References: <20261214195737.105090-1-naveh.me123@gmail.com>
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

Critical: 0 · High: 1 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch breaks nfcmrvl firmware download.
- [Medium] The new NCI_UNREG check in nci_send_cmd() drops the
  CORE_RESET_CMD that nci_close_device() sends during device…
- [Medium] nfc: nci: nci_unregister_device() leaks queued cmd_q sk_buffs

--

nfc: nci: stop queuing cmd_work when unregistering device

This commit adds NCI_UNREG and NCI_UP/NCI_INIT state checks to
nci_send_cmd(), nci_cmd_timer() and the cmd_timer re-arm in
nci_cmd_work(), so that cmd_work is not queued during teardown. It also
cancels cmd_timer and cmd_work in nci_unregister_device() before it
destroys cmd_wq.

Closes: https://syzkaller.appspot.com/bug?extid=c2d417f06523d8133c6a

> diff --git a/net/nfc/nci/core.c b/net/nfc/nci/core.c
> index 73e3a96470ace..a0a404e341e38 100644
> --- a/net/nfc/nci/core.c
> +++ b/net/nfc/nci/core.c

[ ... ]

> @@ -1392,6 +1399,10 @@ int nci_send_cmd(struct nci_dev *ndev, __u16 opcode, __u8 plen, const void *payl
>  	struct nci_ctrl_hdr *hdr;
>  	struct sk_buff *skb;
>  
> +	if (test_bit(NCI_UNREG, &ndev->flags) ||
> +	    (!test_bit(NCI_UP, &ndev->flags) && !test_bit(NCI_INIT, &ndev->flags)))
> +		return -ENODEV;
> +

[Severity: High]
Does this break firmware download on nfcmrvl devices?

nfc_fw_download() only runs when the device is down:

net/nfc/core.c:nfc_fw_download() {
    ...
	if (dev->dev_up) {
		rc = -EBUSY;
		goto error;
	}
    ...
}

nfcmrvl_fw_dnld_start() does not set NCI_UP or NCI_INIT. The nfcmrvl
firmware download state machine then sends every step through
nci_send_cmd():

drivers/nfc/nfcmrvl/fw_dnld.c:process_state_reset() {
    ...
	priv->fw_dnld.state = STATE_INIT;
	nci_send_cmd(priv->ndev, NCI_OP_CORE_INIT_CMD, 0, NULL);
    ...
}

The call chain is:

nfc_fw_download()->nci_fw_download()->nfcmrvl_nci_fw_download()->
nfcmrvl_fw_dnld_start()

Then, when CORE_RESET_NTF arrives:

fw_dnld_rx_work()->process_state_reset()->nci_send_cmd()

With the new check, this CORE_INIT_CMD returns -ENODEV. The caller ignores
the return value, so the state machine stays in STATE_INIT until
fw_dnld_timeout() calls fw_dnld_over(priv, -ETIMEDOUT). The SET_CONFIG,
CONN_CREATE, CONN_CLOSE and PROPRIETARY_BOOT commands sent later from
process_state_init(), create_lc(), process_state_set_ref_clock(),
process_state_fw_dnld() and process_state_close_lc() would be rejected
the same way.

The driver seems to expect NCI exchanges outside UP/INIT here. While
fw_download_in_progress is set, it routes RX frames around the state
check in nci_recv_frame():

drivers/nfc/nfcmrvl/main.c:nfcmrvl_nci_recv_frame() {
    ...
	if (priv->ndev->nfc_dev->fw_download_in_progress) {
		nfcmrvl_fw_dnld_recv_frame(priv, skb);
		return 0;
	}
    ...
}

Would it be better to close the teardown race somewhere other than the
exported nci_send_cmd() helper?

[Severity: Medium]
Can this also drop the CORE_RESET_CMD that nci_close_device() sends
during unregister?

nci_unregister_device() sets NCI_UNREG before it closes the device:

	set_bit(NCI_UNREG, &ndev->flags);

	nci_close_device(ndev);

If the device is up, nci_close_device() then does:

	set_bit(NCI_INIT, &ndev->flags);
	__nci_request(ndev, nci_reset_req, (void *)0,
		      msecs_to_jiffies(NCI_RESET_TIMEOUT));

nci_reset_req() calls nci_send_cmd(ndev, NCI_OP_CORE_RESET_CMD, 1, &cmd)
and ignores the result. NCI_UNREG is already set, so the new check
returns -ENODEV and the reset is never queued.

__nci_request() has already called reinit_completion(). It therefore
waits in wait_for_completion_interruptible_timeout() for the full
NCI_RESET_TIMEOUT (5 seconds) while holding req_lock, and then discards
the -ETIMEDOUT. This happens on every unregister of a device that is up.

After that, ndev->ops->close() runs on a controller that was never reset.
Some drivers have a no-op close op, such as fdp_nci_close() and
nfcmrvl_i2c_nci_close(). On those, could the NFCC keep its last RF or
discovery configuration after the host side has torn down its NCI state?

Before this patch, nci_cmd_work() sent the queued reset, and
nci_recv_frame() accepted the response because NCI_INIT was set.

[ ... ]

> @@ -1329,6 +1333,9 @@ void nci_unregister_device(struct nci_dev *ndev)
>  
>  	nci_close_device(ndev);
>  
> +	timer_delete_sync(&ndev->cmd_timer);
> +	cancel_work_sync(&ndev->cmd_work);
> +
>  	destroy_workqueue(ndev->cmd_wq);
>  	destroy_workqueue(ndev->rx_wq);
>  	destroy_workqueue(ndev->tx_wq);

[Severity: Medium]
Does this leave command skbs behind in ndev->cmd_q?

nci_send_cmd() allocates the skb, appends it to ndev->cmd_q and then
queues cmd_work on cmd_wq. Before this patch, destroy_workqueue()
drained cmd_wq. A pending cmd_work would therefore still run
nci_cmd_work(), and with cmd_cnt at 1 it would dequeue the skb and
hand it to nci_send_frame().

With cancel_work_sync() here, a pending cmd_work is dropped without
ever running. That can happen in two ways:

- A caller of nci_send_cmd() tested the flags before NCI_UNREG was
  set, then slept in nci_skb_alloc() with GFP_KERNEL. The new flag
  test is not serialized against set_bit(NCI_UNREG).

- The device was not up, so nci_close_device() took the !NCI_UP
  early return. That path flushes cmd_wq and deletes the timers, but
  it never purges cmd_q.

Nothing frees those skbs afterwards. nci_unregister_device() does not
call skb_queue_purge(&ndev->cmd_q). nci_free_device() only drops
rx_data_reassembly before kfree(ndev). Anything still on cmd_q at
that point is leaked.

Should nci_unregister_device() purge cmd_q once cmd_timer and
cmd_work are known to be quiesced? Or is there a reason the queue is
guaranteed to be empty here that I am missing?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214195737.105090-1-naveh.me123%40gmail.com
