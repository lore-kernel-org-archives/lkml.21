Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649444;
	b=EwDAlZhrYI0wc5Iq0/GXjU/qf1KXQ3KN5e43bEFWZ8IM8yTJReCqWdcitw9ObLXOJNza
	 IvC5n2RPvjbVl7wkViafm36GZczG49fhW1HDruSa3+u+WbxeYADtTT4ZItyydCQ98XagI
	 hZz67V0zsWffPS1tet7yXxg1vyXHWBaESGQm2b/3y28JL9jEo6AU/9ULds4aHDXchZ4yR
	 G+YlNG1IzFjRL4Qcm/+IyflvgBza8bnnSOz9zrFdt8kYnj3649LCuRSt3OhMN0ckdPEU6
	 5SlmipCOk2F6QLcJR/BuTSji89R18d7svtR8GnwU2dLJAafotat3e7LovQtlCi9QbDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649444;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=iO9PquGcKK4MFUdlaIEzjtJgknTViopg9XvpiaqH6Z0=;
	b=c5u96LHFPB11uzkKR1kWeGVyetNUxri2vrORHKH+jeeKTG+Gwsjpqs9UejTDJj3RLwFT
	 5a2GZJdg325jEzMP2GIR8e2t5wVQvtCIBa4LNGWj5xKcchKl6VxorgF4xiwnlyeBnqAnt
	 kgE3ERzocXqIqcLcpUfG9eKkniuzeU8goVq2bEhhqMUXsa7PW5ag09GJ0Iwn0PdmqOdte
	 L9nAy+bsU2fn+QYBxuDYMC1pu6pKoQfJ2rLcR+0mGIEsKfJ6lULPOYMD2mLgyISai+vBH
	 8deDUEYgDMJUIA1ecgQ/BSMYz/PKy3Wx/GmJvHDr0+tSvw9WbI5MhaLMab2Jk9aUHyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FBydbgOx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7459F606A31F;
	Wed, 30 Dec 2026 16:50:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FBydbgOx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B53A11F000C2;
	Wed, 30 Dec 2026 16:50:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798649444;
	bh=iO9PquGcKK4MFUdlaIEzjtJgknTViopg9XvpiaqH6Z0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=FBydbgOxSlPUI5MIv23LxQSxNzvB6E+bCyl2httC1kbrYaHxnbazsxYkWbEGdKIoG
	 7r+p2E3epajpHE3I4PAl6aG07gpNtZ1101Zlyq3KJ2tlXS+t/D7m0gV5AaiKqSft+p
	 5dJQudZSsvDNoHLJ4PP70dpmKJM54l+EWW+K7NTJ2pxuKMV1Oo57SiWV4tFwOjmS5Y
	 WoMup1nIQRopNup2FC8QMejs5lOSbwjRe+4Swg802iANDnZ7vz+BN47uE+4vqBlriK
	 bFGZ1JlSri7zwEhy+Uk1YjjmklSQ0IU17RcqRY1Q8rnMLzuOUTErb+uZS8qkLZ2Rvl
	 WvJtJcpQuBe4A==
Subject:
 Re: [PATCH net v6] nfc: nci: stop queuing work when unregistering device
From: netdev-bot+sashiko@kernel.org
To: naveh.me123@gmail.com
Cc: krzk@kernel.org, kuba@kernel.org, davem@davemloft.net, edumazet@google.com,
 pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, lkp@intel.com,
 syzbot+c2d417f06523d8133c6a@syzkaller.appspotmail.com
Date: Wed, 30 Dec 2026 16:50:43 +0000
Message-ID: <179864944328.2435140.15946321452866038198@kernel.org>
In-Reply-To: <20261226163710.12402-1-naveh.me123@gmail.com>
References: <20261226163710.12402-1-naveh.me123@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 2 (3) · Medium: 2 (3) · Low: 1 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] nci_recv_frame() in net/nfc/nci/core.c, the main producer of
  rx_work, is not converted to the NCI_DESTROYING protocol.
- [High] nci_unregister_device() takes ndev->tx_q.lock with plain
  spin_lock() while holding ndev->cmd_q.lock.
- [Medium] The commit message says the race window exists "After commit
  4527025d440c", and the Fixes: tag names that commit.
- [Medium] The new NCI_DESTROYING branch in nci_send_cmd() returns
  -ENODEV without queuing a command, but the void request callbacks used…
- [Low] The two branches of nci_send_data() in net/nfc/nci/data.c report
  teardown differently.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  hci_dev->msg_rx_work is scheduled on the system workqueue from…
- [High] This problem wasn't introduced by this patch, but the fdp and
  nxp-nci I2C drivers free the nci_dev while their IRQ handlers are…
- [High] This problem wasn't introduced by this patch, but
  nci_queue_tx_data_frags() uses conn_info->max_pkt_payload_len as its…
- [Medium] This problem wasn't introduced by this patch, but
  nci_core_conn_credits_ntf_packet() returns as soon as one entry names…
- [Medium] This problem wasn't introduced by this patch, but skbs still
  queued on hci_dev->rx_hcp_frags or hci_dev->msg_rx_queue are leaked…
- [Medium] This problem wasn't introduced by this patch, but
  nci_tx_work() charges every packet to the connection named by…
- [Low] This problem wasn't introduced by this patch, but a comment in
  nci_close_device() says rx work that is still running "will see that…

--

nfc: nci: stop queuing work when unregistering device

This commit adds an NCI_DESTROYING flag that nci_unregister_device() sets
under cmd_q.lock and tx_q.lock once nci_close_device() has completed. Most
paths that queue cmd_work, tx_work or rx_work, or re-arm cmd_timer and
data_timer, now check the flag under the matching lock. Teardown then cancels
the timers and work items and purges cmd_q and tx_q before destroying the
workqueues.

Closes: https://syzkaller.appspot.com/bug?extid=c2d417f06523d8133c6a

> After commit 4527025d440c ("nfc: nci: fix circular locking dependency in
> nci_close_device"), there is a small window where new work can still get
> added to cmd_wq, tx_wq, or rx_wq during teardown.

[ ... ]

> Fixes: 4527025d440c ("nfc: nci: fix circular locking dependency in nci_close_device")

[Severity: Medium]
Is 4527025d440c the commit that introduced this window?

In net/nfc/nci/core.c, the parent of that commit already had the same ungated
sequence. nci_unregister_device() called nci_close_device() and then
destroy_workqueue() on all three workqueues, while nci_cmd_timer() and
nci_data_timer() queued work unconditionally.

4527025d440c only moved this flush in nci_close_device() from before the
device reset to after req_lock is released:

	/* rx_work may take req_lock via nci_deactivate_target */
	flush_workqueue(ndev->rx_wq);

The early return taken when NCI_UP is already clear flushes only cmd_wq, and
it is the same before and after that commit.

Could the message explain how moving the flush opened the race, or could the
Fixes: tag name the older commit that added the unguarded teardown? With the
current tag, trees without 4527025d440c could be skipped for backport.

> diff --git a/net/nfc/nci/core.c b/net/nfc/nci/core.c
> index 73e3a96470ace..e4d9abd29c7ce 100644
> --- a/net/nfc/nci/core.c
> +++ b/net/nfc/nci/core.c

[ ... ]

> @@ -1329,6 +1339,19 @@ void nci_unregister_device(struct nci_dev *ndev)
>  
>  	nci_close_device(ndev);

[Severity: Low]
This is a pre-existing issue, but is this comment in nci_close_device() in
net/nfc/nci/core.c accurate?

	/* After this point our queues are empty
	 * rx work may be running but will see that NCI_UP was cleared
	 */
	ndev->ops->close(ndev);

nci_rx_work() never tests NCI_UP. It loops on skb_dequeue(&ndev->rx_q) and
dispatches every queued frame to nci_rsp_packet(), nci_ntf_packet() or
nci_rx_data_packet() regardless of that flag.

>  
> +	spin_lock_irq(&ndev->cmd_q.lock);
> +	spin_lock(&ndev->tx_q.lock);

[Severity: High]
Will this trigger a "possible recursive locking detected" report from lockdep
on the first NCI device unregister with CONFIG_PROVE_LOCKING?

nci_register_device() in net/nfc/nci/core.c initialises the queues with:

	skb_queue_head_init(&ndev->cmd_q);
	skb_queue_head_init(&ndev->rx_q);
	skb_queue_head_init(&ndev->tx_q);

skb_queue_head_init() is a static inline that calls spin_lock_init(), so all
three locks share one static lock_class_key in this file. Nothing in
net/nfc/nci/ gives them separate classes.

Taking tx_q.lock with plain spin_lock() while holding cmd_q.lock then looks
like same-class recursion to check_deadlock(). The lock instances differ, so
this isn't a real deadlock, but lockdep disables itself after the report.

Each checker only needs to serialise against its own queue lock. Could the
flag be set under cmd_q.lock, followed by a separate lock and unlock of
tx_q.lock? Alternatively, would spin_lock_nested() with SINGLE_DEPTH_NESTING
or distinct lock classes work here?

> +	set_bit(NCI_DESTROYING, &ndev->flags);
> +	spin_unlock(&ndev->tx_q.lock);
> +	spin_unlock_irq(&ndev->cmd_q.lock);
> +
> +	timer_delete_sync(&ndev->cmd_timer);
> +	timer_delete_sync(&ndev->data_timer);
> +	cancel_work_sync(&ndev->cmd_work);
> +	cancel_work_sync(&ndev->tx_work);
> +	skb_queue_purge(&ndev->cmd_q);
> +	skb_queue_purge(&ndev->tx_q);
> +
>  	destroy_workqueue(ndev->cmd_wq);
>  	destroy_workqueue(ndev->rx_wq);

[Severity: High]
Can nci_recv_frame() still queue rx_work while rx_wq is being destroyed, or
after it has been freed?

The commit message says the flag is checked before queuing rx_work, but only
nci_data_timer() does that. nci_recv_frame() in net/nfc/nci/core.c, the main
producer of rx_work, is unchanged:

	if (!ndev || (!test_bit(NCI_UP, &ndev->flags) &&
	    !test_bit(NCI_INIT, &ndev->flags))) {
		kfree_skb(skb);
		return -ENXIO;
	}

	/* Queue frame for rx worker thread */
	skb_queue_tail(&ndev->rx_q, skb);
	queue_work(ndev->rx_wq, &ndev->rx_work);

The state test takes no lock, so this sequence looks possible:

CPU1 (driver receive thread)         CPU2 (device removal)
nci_recv_frame()
  NCI_UP or NCI_INIT is set
                                     nci_unregister_device()
                                       nci_close_device()
                                         clears NCI_UP and NCI_INIT
                                         flush_workqueue(rx_wq)
                                       set NCI_DESTROYING
                                       destroy_workqueue(rx_wq)
  skb_queue_tail(&ndev->rx_q)
  queue_work(ndev->rx_wq)

__queue_work() would then either warn and drop the work, or read wq->flags
from a freed workqueue. An skb added to rx_q at that point is never freed,
since teardown neither cancels rx_work nor purges rx_q.

Several in-tree drivers keep their receive path live across
nci_unregister_device():

  - drivers/nfc/fdp/i2c.c and drivers/nfc/nfcmrvl/i2c.c use devm-managed
    threaded IRQs
  - drivers/nfc/s3fwrn5/uart.c closes the serdev only after s3fwrn5_remove()
  - drivers/nfc/st-nci/ndlc.c can schedule sm_work again through ndlc_close()
    after ndlc_remove() has cancelled it

Would it work to check NCI_DESTROYING in nci_recv_frame() under a lock that
teardown also takes when setting the flag, such as rx_q.lock, and queue both
the skb and the work under it? nci_unregister_device() could then cancel
rx_work and purge rx_q as it does for the other queues.

>  	destroy_workqueue(ndev->tx_wq);

[Severity: High]
This isn't a bug introduced by this patch, but can hci_dev->msg_rx_work still
be pending or running when hci_dev and ndev are freed?

nci_hci_data_received_cb() in net/nfc/nci/hci.c puts it on the system
workqueue, so draining cmd_wq, rx_wq and tx_wq does not wait for it:

	skb_queue_tail(&ndev->hci_dev->msg_rx_queue, hcp_skb);
	schedule_work(&ndev->hci_dev->msg_rx_work);

Nothing in net/nfc/nci/ cancels or flushes msg_rx_work. After
nci_unregister_device(), the driver calls nci_free_device(), where
nci_hci_deallocate() does kfree(ndev->hci_dev) and ndev is freed next.

If the work runs after that, nci_hci_msg_rx_work() uses the freed
msg_rx_queue. For HCI commands it can also reach the freed ndev:

nci_hci_msg_rx_work()
  nci_hci_hcp_message_rx()
    nci_hci_cmd_received()
      nci_hci_send_data()
        nci_send_data()
          spin_lock_irq(&ndev->tx_q.lock)

Could msg_rx_work be cancelled synchronously after rx_wq is destroyed and
before hci_dev and ndev are freed?

[Severity: Medium]
This is a pre-existing issue, but are the skbs on hci_dev->rx_hcp_frags and
hci_dev->msg_rx_queue leaked when the device is freed?

nci_hci_data_received_cb() in net/nfc/nci/hci.c holds non-final fragments
like this:

	if ((packet->header & ~NCI_HCI_FRAGMENT) == 0) {
		skb_queue_tail(&ndev->hci_dev->rx_hcp_frags, skb);
		return;
	}

That queue is purged only after a final fragment arrives and the reassembly
allocation succeeds. Messages on msg_rx_queue are freed only if msg_rx_work
runs.

If the device is removed first, nci_hci_deallocate() only calls
kfree(ndev->hci_dev) and purges neither queue.

[Severity: High]
This isn't a bug introduced by this patch, but can the fdp and nxp-nci I2C
interrupt handlers use ndev after it has been freed?

In drivers/nfc/fdp/i2c.c, fdp_nci_i2c_probe() uses
devm_request_threaded_irq(), so the IRQ is released only after remove()
returns. fdp_nci_i2c_remove() does:

	fdp_nci_remove(phy->ndev);
	fdp_nci_i2c_disable(phy);

fdp_nci_remove() calls nci_unregister_device() and nci_free_device(). If an
interrupt arrives after that, fdp_nci_i2c_irq_thread_fn() calls
nci_recv_frame(phy->ndev, skb), which reads ndev->flags from freed memory.

In drivers/nfc/nxp-nci/i2c.c, nxp_nci_i2c_remove() has a similar ordering:

	nxp_nci_remove(phy->ndev);
	free_irq(client->irq, phy);

An interrupt between those two calls makes nxp_nci_i2c_irq_thread_fn() call
nci_get_drvdata(phy->ndev) on the freed ndev. phy->ndev is not cleared, so
the NULL check there does not help.

NCI_DESTROYING can't cover either case because the flag lives in the freed
object.

> @@ -1411,8 +1434,15 @@ int nci_send_cmd(struct nci_dev *ndev, __u16 opcode, __u8 plen, const void *payl
>  	if (plen)
>  		skb_put_data(skb, payload, plen);
>  
> -	skb_queue_tail(&ndev->cmd_q, skb);
> +	spin_lock_irq(&ndev->cmd_q.lock);
> +	if (test_bit(NCI_DESTROYING, &ndev->flags)) {
> +		spin_unlock_irq(&ndev->cmd_q.lock);
> +		kfree_skb(skb);
> +		return -ENODEV;
> +	}

[Severity: Medium]
What happens to this -ENODEV when nci_send_cmd() is called from a request
callback?

The callbacks used by __nci_request() in net/nfc/nci/core.c return void and
drop the result, for example in nci_core_conn_create_req():

	nci_send_cmd(ndev, NCI_OP_CORE_CONN_CREATE_CMD, data->length, data->cmd);

__nci_request() then waits anyway:

	req(ndev, opt);
	completion_rc =
		wait_for_completion_interruptible_timeout(&ndev->req_completion,
							  timeout);

No command was queued, so no response can arrive. The caller blocks for the
full timeout and gets -ETIMEDOUT instead of an immediate -ENODEV.

nci_request() checks NCI_UP, but this path bypasses it:

nfc_genl_vendor_cmd()
  st_nci_loopback()
    nci_nfcc_loopback()
      nci_core_conn_create()
        __nci_request()

nfc_genl_vendor_cmd() calls cmd->doit() without a shutting_down check or
device_lock. The request can therefore start after nci_req_cancel() in
nci_close_device() has run and NCI_DESTROYING is set, but before
nfc_remove_device(). No later nci_req_cancel() ends the wait.

A closed device already led to a timeout on this path before the patch. Could
the new error be propagated, or the pending request be completed with it?

> +	__skb_queue_tail(&ndev->cmd_q, skb);
>  	queue_work(ndev->cmd_wq, &ndev->cmd_work);
> +	spin_unlock_irq(&ndev->cmd_q.lock);

[ ... ]

> diff --git a/net/nfc/nci/data.c b/net/nfc/nci/data.c
> index 4253edea5c8db..28ae39128c213 100644
> --- a/net/nfc/nci/data.c
> +++ b/net/nfc/nci/data.c
> @@ -148,6 +148,11 @@ static int nci_queue_tx_data_frags(struct nci_dev *ndev,
>  
>  	/* queue all fragments atomically */
>  	spin_lock_irqsave(&ndev->tx_q.lock, flags);

[Severity: High]
This is a pre-existing issue, but can the fragmentation loop just above this
in nci_queue_tx_data_frags() in net/nfc/nci/data.c fail to make progress when
conn_info->max_pkt_payload_len is 0?

	while (total_len) {
		frag_len =
			min_t(int, total_len, conn_info->max_pkt_payload_len);
		...
		data += frag_len;
		total_len -= frag_len;

With a limit of 0, frag_len is 0 on every pass and total_len never decreases.
Each pass allocates another GFP_ATOMIC skb until an allocation fails.

The limit comes from the NFC controller with no zero check in either place
that stores it. In nci_rf_intf_activated_ntf_packet() in net/nfc/nci/ntf.c:

	conn_info->max_pkt_payload_len = ntf.max_data_pkt_payload_size;

and in nci_core_conn_create_rsp_packet() in net/nfc/nci/rsp.c:

	conn_info->max_pkt_payload_len = rsp->max_ctrl_pkt_payload_len;

Any later nci_send_data() call with a non-empty skb then takes the
fragmentation path. Could a zero payload size be rejected when it is parsed?

> +	if (test_bit(NCI_DESTROYING, &ndev->flags)) {
> +		spin_unlock_irqrestore(&ndev->tx_q.lock, flags);
> +		rc = -ENODEV;
> +		goto free_exit;
> +	}
>  
>  	while ((skb_frag = __skb_dequeue(&frags_q)) != NULL)
>  		__skb_queue_tail(&ndev->tx_q, skb_frag);

[ ... ]

> @@ -194,10 +208,14 @@ int nci_send_data(struct nci_dev *ndev, __u8 conn_id, struct sk_buff *skb)
>  			pr_err("failed to fragment tx data packet\n");
>  			goto free_exit;
>  		}
> -	}
>  
> -	ndev->cur_conn_id = conn_id;
> -	queue_work(ndev->tx_wq, &ndev->tx_work);
> +		spin_lock_irq(&ndev->tx_q.lock);
> +		if (!test_bit(NCI_DESTROYING, &ndev->flags)) {
> +			ndev->cur_conn_id = conn_id;
> +			queue_work(ndev->tx_wq, &ndev->tx_work);
> +		}
> +		spin_unlock_irq(&ndev->tx_q.lock);

[Severity: Low]
Should the fragmented branch of nci_send_data() in net/nfc/nci/data.c also
return -ENODEV when NCI_DESTROYING is found set here?

nci_queue_tx_data_frags() drops tx_q.lock after adding the fragments and
returns 0. If nci_unregister_device() sets the flag before this second check,
tx_work is not queued and the fragments are purged from tx_q, but rc stays 0.

The unfragmented branch returns -ENODEV for the same condition, and the v6
changelog describes both paths as "returning -ENODEV on teardown".

Nothing leaks here, and the window is narrow with the in-tree callers. Would
setting cur_conn_id and calling queue_work() inside the locked section of
nci_queue_tx_data_frags() make the branches agree and remove the second
check?

[Severity: Medium]
This isn't a bug introduced by this patch, but can nci_tx_work() in
net/nfc/nci/core.c charge these fragments to the wrong connection?

nci_tx_work() looks up one connection and uses it for every skb it dequeues:

	conn_info = nci_get_conn_info_by_conn_id(ndev, ndev->cur_conn_id);
	...
	while (atomic_read(&conn_info->credits_cnt)) {
		skb = skb_dequeue(&ndev->tx_q);
		...
			atomic_dec(&conn_info->credits_cnt);

In the fragmented path, the fragments become visible on tx_q in one
tx_q.lock section and cur_conn_id is updated in a later one. If tx_work runs
in between, it sends the new connection's fragments on the previous
connection's credits. The patch makes the two steps atomic only for the
unfragmented path.

The mismatch can also happen without that window. If packets for connection A
are waiting for credits and a send on connection B sets cur_conn_id to B,
tx_work sends A's packets on B's credits.

Could nci_tx_work() select conn_info from the connection ID in the NCI header
of the skb at the head of tx_q?

> +	}

[ ... ]

> diff --git a/net/nfc/nci/ntf.c b/net/nfc/nci/ntf.c
> index f5c9a8ab7ec10..39b19a08d2f08 100644
> --- a/net/nfc/nci/ntf.c
> +++ b/net/nfc/nci/ntf.c
> @@ -91,8 +91,11 @@ static int nci_core_conn_credits_ntf_packet(struct nci_dev *ndev,
>  	}
>  
>  	/* trigger the next tx */
> -	if (!skb_queue_empty(&ndev->tx_q))
> +	spin_lock_irq(&ndev->tx_q.lock);
> +	if (!test_bit(NCI_DESTROYING, &ndev->flags) &&
> +	    !skb_queue_empty(&ndev->tx_q))
>  		queue_work(ndev->tx_wq, &ndev->tx_work);

[Severity: Medium]
This is a pre-existing issue, but can queued data stall because
nci_core_conn_credits_ntf_packet() in net/nfc/nci/ntf.c returns before
reaching this queue_work()?

The loop above it stops at the first entry that names an unknown connection:

		if (!conn_info)
			return 0;

		atomic_add(ntf->conn_entries[i].credits,
			   &conn_info->credits_cnt);

Suppose nci_tx_work() stopped at zero credits with skbs still on tx_q. If the
first entry restores credits for that connection and the second names one that
is not in conn_info_list, the function returns without queuing tx_work and
skips any remaining entries.

The queued data then waits until another send or a later credit notification
schedules tx_work. Could the loop skip the unknown entry and continue
instead?

> +	spin_unlock_irq(&ndev->tx_q.lock);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261226163710.12402-1-naveh.me123%40gmail.com
