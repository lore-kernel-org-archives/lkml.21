Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798471352;
	b=RKR2gz0QmivNh2elATAJrrXp40vDq1mU1cfjA82RIqbhdM5VQqcA4rnWh9aQtm2VVYTy
	 OU2abrdzMYI4UdJO5wkXiDXecM9po+xZtm8fci/tH7IDW9/bOjoLgABtgYa17Mvjlmt3Y
	 n72gjVSLZDWL9r8GckXrAkRRMqYtUt1WR3yUWDplbRev4F+srVifu8OUHl1ckPnCIZIzN
	 8A+LnDWGm1nPfduRLxpUZdPs20Kcd5mHdHqhH0VqTAEGY+SHu2eMXZwYvTR5VXPu8K5qF
	 FSE2CK9n1r9CVkFAXDEPfYUfWKM5Di6IPK9y50YieALvsSx9lp2nCeHp8p1aErCzOkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798471352;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=9EKyDdedszC8fP/DruM2GRbiKNjQfJKTIic0ts+tP30=;
	b=ckV2S9ytJtJbN3YlTd5nBc5+STHL89kiUy9tv2RGrvUXtxHhiWcJmBxkcVEH9WCa5Ky+
	 UDvOowzA6WCX5i3PbsajD0gTUN0hPYSyHtLqTvUnd9pO9Jd3pAkjRSi+C4vS3j1GziMqu
	 dULl8lmQ5pXubGtznFuKXN5oEwh7hIAgyifvEHMoQguJxp+8kP6SE6oifmkApcHo17GKb
	 uZdmgRBt34IXP04WJvrCv08lWiA/TY3tZ24RTQBwv/emfguCl+YjjQM61MpxqdsIIs99d
	 8sHvY7jTVuCQqAvgD0KWOQXQGV7vUSqJTrHCDzY3XG7SgWPTom/R1xAHSkVxAeGVwZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EAG4a+aX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91CC7606A31F;
	Mon, 28 Dec 2026 15:22:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EAG4a+aX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA61F1F000DA;
	Mon, 28 Dec 2026 15:22:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798471352;
	bh=9EKyDdedszC8fP/DruM2GRbiKNjQfJKTIic0ts+tP30=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=EAG4a+aXwTO0b6fQUal5GWGZzTJ9mAJe7OKG+q34jsgd11QbHUc/1p/dXb1x3LLMW
	 5uKPvRTldUSRb3nUQG9R797YV45z5yj0WCNIUjnTimSUPDokaPbMoj2mqkeephq/Ut
	 N7zkd9RedW+NmihnNLyJGZ/fELbGsggk6b+bYFUdk1slMerX7a6boGvSuKWJYncrFl
	 0yhi1PBOPUwxSUPFLUHrsNXiWgFZ2c9zPbjx9tDRXceUAq2mNrDzWG6QYrjNbsOloN
	 l/xZ5EYfDx7+KFJgcLMn0XRN/io/x+eaGiQynSBAB/i7vXckT9xsdrXuPQGqk0bxb4
	 f+DT6NPMPs+7A==
Subject:
 Re: [PATCH net v5] nfc: nci: stop queuing work when unregistering device
From: netdev-bot+sashiko@kernel.org
To: naveh.me123@gmail.com
Cc: krzk@kernel.org, kuba@kernel.org, davem@davemloft.net, edumazet@google.com,
 pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, lkp@intel.com,
 syzbot+c2d417f06523d8133c6a@syzkaller.appspotmail.com
Date: Mon, 28 Dec 2026 15:22:31 +0000
Message-ID: <179847135123.179043.4512430253780208876@kernel.org>
In-Reply-To: <20261224151104.21180-1-naveh.me123@gmail.com>
References: <20261224151104.21180-1-naveh.me123@gmail.com>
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

Critical: 0 · High: 2 (2) · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] nci_recv_frame() in net/nfc/nci/core.c is the main producer of
  rx_work, but it still calls queue_work(ndev->rx_wq, &ndev->rx_work)…
- [High] nci_unregister_device() takes spin_lock(&ndev->tx_q.lock) while
  holding spin_lock_irq(&ndev->cmd_q.lock).
- [Medium] nci_send_data() in net/nfc/nci/data.c adds the skb, or its
  fragments via nci_queue_tx_data_frags(), to ndev->tx_q before it…
- [Medium] The new -ENODEV return from nci_send_cmd() is discarded by the
  void request callbacks, such as nci_core_conn_create_req().
- [Low] The commit message does not describe the failure accurately.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  hci_dev->msg_rx_work is scheduled on the system workqueue by…
- [High] This problem wasn't introduced by this patch, but
  nxp_nci_remove() mishandles removal of a device that is still up.

--

nfc: nci: stop queuing work when unregistering device

This commit adds an NCI_DESTROYING flag, set in nci_unregister_device() after
nci_close_device() returns, and checks it before queuing cmd_work, tx_work or
rx_work and before re-arming cmd_timer or data_timer. It also cancels both
timers, cmd_work and tx_work, and purges cmd_q and tx_q before the workqueues
are destroyed.

Closes: https://syzkaller.appspot.com/bug?extid=c2d417f06523d8133c6a

> workqueues, concurrent callers in nci_send_cmd(), nci_send_data(),
> nci_rsp_packet(), nci_core_conn_credits_ntf_packet(), or expiring
> cmd_timer/data_timer can still queue work before destroy_workqueue()
> runs. Also, nci_cmd_work() and nci_tx_work() can restart cmd_timer and
> data_timer after teardown has started.

[Severity: Low]
Is this description of the "pwq busy" warning accurate? Work queued before
destroy_workqueue() runs is drained before the pwq_busy() check:

kernel/workqueue.c:destroy_workqueue() {
	...
	/* drain it before proceeding with destruction */
	drain_workqueue(wq);
	...
		if (WARN_ON(pwq_busy(pwq))) {

For the warning to fire, a caller would need to pass the workqueue flag check
in __queue_work() before __WQ_DESTROYING is visible, and then insert its work
after the drain. Could the message describe that interleaving?

The message also mentions the timer re-arming only in passing. Before this
patch, nci_cmd_work() or nci_tx_work() running during the drain could call
mod_timer() and leave cmd_timer or data_timer pending when nci_free_device()
frees ndev.

Should that use-after-free be mentioned as well?

> diff --git a/net/nfc/nci/core.c b/net/nfc/nci/core.c
> index 73e3a96470ace..e4d9abd29c7ce 100644
> --- a/net/nfc/nci/core.c
> +++ b/net/nfc/nci/core.c

[ ... ]

> @@ -1329,6 +1339,19 @@ void nci_unregister_device(struct nci_dev *ndev)
>  
>  	nci_close_device(ndev);
>  
> +	spin_lock_irq(&ndev->cmd_q.lock);
> +	spin_lock(&ndev->tx_q.lock);
> +	set_bit(NCI_DESTROYING, &ndev->flags);

[Severity: High]
Will lockdep report "possible recursive locking detected" here in
nci_unregister_device() on CONFIG_PROVE_LOCKING kernels?

nci_register_device() initialises all the queue locks through the same static
inline:

net/nfc/nci/core.c:nci_register_device() {
	...
	skb_queue_head_init(&ndev->cmd_q);
	skb_queue_head_init(&ndev->rx_q);
	skb_queue_head_init(&ndev->tx_q);

skb_queue_head_init() expands spin_lock_init() once, so the static
lock_class_key is shared by all three locks in this translation unit. Nothing
in net/nfc assigns them separate classes.

check_deadlock() compares lock classes rather than instances, and tx_q.lock is
taken here under cmd_q.lock without a nesting annotation. This isn't a real
deadlock, but the path is unconditional, so the first NCI device unregister
would trigger the report and turn lockdep off for the rest of that boot.

Could the flag be set first, followed by a separate lock/unlock of each queue
lock? Using spin_lock_nested() or separate lock classes would also avoid the
report.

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
Can rx_work still be queued while rx_wq is being destroyed, or after it is
gone? The commit message lists rx_wq as one of the affected queues, and
nci_data_timer() is now guarded, but nci_recv_frame() doesn't check
NCI_DESTROYING:

net/nfc/nci/core.c:nci_recv_frame() {
	...
	if (!ndev || (!test_bit(NCI_UP, &ndev->flags) &&
	    !test_bit(NCI_INIT, &ndev->flags))) {
		kfree_skb(skb);
		return -ENXIO;
	}

	/* Queue frame for rx worker thread */
	skb_queue_tail(&ndev->rx_q, skb);
	queue_work(ndev->rx_wq, &ndev->rx_work);

nci_unregister_device() also doesn't cancel rx_work or purge rx_q.

As an example, fdp_nci_i2c_probe() in drivers/nfc/fdp/i2c.c uses
devm_request_threaded_irq(), so the handler stays registered throughout
nci_unregister_device(), and fdp_nci_close() just returns 0. Could this
happen?

irq thread
fdp_nci_i2c_irq_thread_fn()
  nci_recv_frame()
    sees NCI_UP or NCI_INIT set
    <preempted>

remove thread
nci_unregister_device()
  nci_close_device()
  set_bit(NCI_DESTROYING)
  destroy_workqueue(rx_wq)

irq thread
    skb_queue_tail(&ndev->rx_q, skb)
    queue_work(ndev->rx_wq, &ndev->rx_work)

Depending on timing, this looks like it would either hit the "pwq busy"
warning, hit the "cannot queue" warning in __queue_work(), or use a freed
workqueue. The skb left on rx_q would also be leaked, since nci_free_device()
doesn't purge that queue.

Would it make sense to check NCI_DESTROYING and enqueue in nci_recv_frame()
under a lock that the flag setter also takes, and to cancel rx_work and purge
rx_q here?

[Severity: High]
This isn't a bug introduced by this patch, but is there another work item that
teardown misses? nci_hci_data_received_cb() in net/nfc/nci/hci.c schedules
msg_rx_work on the system workqueue, not on one of the three workqueues
handled here:

	skb_queue_tail(&ndev->hci_dev->msg_rx_queue, hcp_skb);
	schedule_work(&ndev->hci_dev->msg_rx_work);

Nothing in net/nfc/nci cancels or flushes it before the memory is freed:

st_nci_remove()
  nci_unregister_device()
  nci_free_device()
    nci_hci_deallocate()
      kfree(ndev->hci_dev)
    kfree(ndev)

If an HCI command or event arrives shortly before removal, can
nci_hci_msg_rx_work() then run on the freed hci_dev and ndev? The final rx_wq
flush in nci_close_device() can itself schedule this work.

The skbs on msg_rx_queue and rx_hcp_frags don't appear to be purged either.
For comparison, nfc_hci_unregister_device() in net/nfc/hci/core.c calls
cancel_work_sync(&hdev->msg_rx_work) and purges both queues.

[Severity: High]
This is a pre-existing issue, but can nxp_nci_remove() in
drivers/nfc/nxp-nci/core.c deadlock on itself when it calls
nci_unregister_device() for a device that is still up?

drivers/nfc/nxp-nci/core.c:nxp_nci_remove() {
	...
	mutex_lock(&info->info_lock);

	if (info->phy_ops->set_mode)
		info->phy_ops->set_mode(info->phy_id, NXP_NCI_MODE_COLD);

	nci_unregister_device(ndev);

With NCI_UP set, nci_close_device() calls ops->close(), which takes the same
mutex again:

nxp_nci_remove()
  mutex_lock(&info->info_lock)
  nci_unregister_device()
    nci_close_device()
      nxp_nci_close()
        mutex_lock(&info->info_lock)

Before reaching that point, nci_close_device() also sends the reset command to
a chip whose enable GPIO has already been driven low. info->mode is still
NXP_NCI_MODE_NCI, so the check in nxp_nci_send() doesn't stop the write, and
the reset request waits for a reply that can't arrive.

No race seems to be needed, only removal of an nxp-nci device while it is up.

>  	destroy_workqueue(ndev->tx_wq);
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
Does this -ENODEV from nci_send_cmd() reach synchronous callers? The request
callbacks return void, so nci_core_conn_create_req() drops the result, and
__nci_request() then waits for a command that was never queued:

net/nfc/nci/core.c:__nci_request() {
	...
	req(ndev, opt);
	completion_rc =
		wait_for_completion_interruptible_timeout(&ndev->req_completion,
							  timeout);

One path that seems able to get here after NCI_DESTROYING is set is the st-nci
loopback vendor command, when no loopback connection exists yet:

nfc_genl_vendor_cmd()
  st_nci_loopback()
    nci_nfcc_loopback()
      nci_core_conn_create()
        __nci_request()
          nci_core_conn_create_req()
            nci_send_cmd()

nci_core_conn_create() calls __nci_request() directly, so it bypasses the
NCI_UP check in nci_request(). nci_req_cancel() has already run at the start
of nci_close_device(), so nothing completes the new request.

The caller would then sleep for the full NCI_CMD_TIMEOUT and get -ETIMEDOUT
instead of -ENODEV. It would also be waiting on ndev->req_completion while
removal goes on to free ndev.

The wait and the exposure to a freed ndev both existed before this patch, but
the new rejection path doesn't shorten the wait. Could the pending request be
cancelled when submission fails?

> +	__skb_queue_tail(&ndev->cmd_q, skb);
>  	queue_work(ndev->cmd_wq, &ndev->cmd_work);
> +	spin_unlock_irq(&ndev->cmd_q.lock);
>  
>  	return 0;
>  }

[ ... ]

> diff --git a/net/nfc/nci/data.c b/net/nfc/nci/data.c
> index 4253edea5c8db..1527a3a729b7a 100644
> --- a/net/nfc/nci/data.c
> +++ b/net/nfc/nci/data.c
> @@ -197,7 +197,10 @@ int nci_send_data(struct nci_dev *ndev, __u8 conn_id, struct sk_buff *skb)
>  	}
>  
>  	ndev->cur_conn_id = conn_id;
> -	queue_work(ndev->tx_wq, &ndev->tx_work);
> +	spin_lock_irq(&ndev->tx_q.lock);
> +	if (!test_bit(NCI_DESTROYING, &ndev->flags))
> +		queue_work(ndev->tx_wq, &ndev->tx_work);
> +	spin_unlock_irq(&ndev->tx_q.lock);

[Severity: Medium]
Can this leak the skb when NCI_DESTROYING is set? By this point
nci_send_data() has already put the skb on tx_q, either directly:

	skb_queue_tail(&ndev->tx_q, skb);

or as fragments through nci_queue_tx_data_frags(), which doesn't check the
flag either.

If that happens after the single skb_queue_purge(&ndev->tx_q) in
nci_unregister_device(), nothing drains or frees the queue again, and the
function still returns 0.

Two callers look able to reach this while the workqueues are being destroyed
and conn_info_list is still populated:

nci_hci_msg_rx_work()
  nci_hci_cmd_received()
    nci_hci_send_data()
      nci_send_data()

st_nci_se_wt_timeout()
  nci_hci_send_event()
    nci_hci_send_data()
      nci_send_data()

The first runs from the system workqueue, and the second from an st-nci timer
that isn't cancelled during removal. nci_hci_send_data() only stops on a
negative return, so for a multi-packet message it would keep allocating and
queuing packets.

nci_send_cmd() tests the flag and enqueues under one lock, then frees the skb
and returns -ENODEV. Could nci_send_data() and nci_queue_tx_data_frags() do
the same?

>  
>  	goto exit;
>  

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224151104.21180-1-naveh.me123%40gmail.com
