Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798776522;
	b=bgvQNxLjPZeQ9NenJ4hUv7xbOGdN8OtsPMXMLq7+3Ugkrn7e0TAB60LqamOhfMGLDLGZ
	 vZxfIHESM3JB/6IPDnOixH1sHZ4HVGp7IFvp3EW3sGrd22v+3s/TQ1aKPMf7ymThN+3Ew
	 K6JrGchlq00MZwxZ8H6DIVBij2tWtjidKe6RK36Gr0dplVZ9zYhBWnmKKzKJzpjKy253g
	 z3xyG6kxKYWyZ9qNX8uyeiS4ymXJSEICQzVWINV5x7EBIsWYr6iKAEPUyP43csjBotV0f
	 4MvDhelICq50IvOJB9wkAN0TIrXnSXmNf/CyL5Nl6zmxAJBmA/d5KoYlJO92RIqCexw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798776522;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=17CKRZYb+toaRhah25NmM7F3Vtk20UkQ5q+wclmipBw=;
	b=NWH4xdDMrDzDhbx9bpFBACzP8tmv/cGzypTSNPQAco9flSftHfrM3y1j1JQgpiLyLgyH
	 tE7DDLkfmxp1zk8A9a4sGHTgCajjujUknf663e/33QKhrKeYR+P5yTrrYXe7Hk7AEu0+j
	 qkMKdIFkAPfOvPnTEyX2uxBGYtZXfZOkGPORHmgfLR3so9zh+0nqaiuF3DA2FYjmsQjnq
	 TTIVirSPag+r1YQ36bzk5W+OIMjrvXl0kHhrVPCQzx2eePKCXYbYf04R+1tXPpx8N//Sg
	 bFGWr7A6XL8xR6G6aBmElCHDl0jLKHM+UlIbLjY2x/mLfKkFHCeM+yyqUUCXUEyLZ5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ln89lW1V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5706A606A31F;
	Fri,  1 Jan 2027 04:08:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ln89lW1V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59A4E1F000C4;
	Fri,  1 Jan 2027 04:08:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798776521;
	bh=17CKRZYb+toaRhah25NmM7F3Vtk20UkQ5q+wclmipBw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Ln89lW1VQJvu6tx4TXakaRMbxb1ImNGB8H/oa0TqhOQiWxqTdtKNYFisUrq9u8BgN
	 pHv5Mz9YWwrpGKGaehsGwG4KBk1ZelRgxfeyi9MrsjqhONcDxJN+W6m8o4JcjSupRn
	 +tT7rPfALkaPz4RXEwTAkOpTVBgRBabiPXQ7xPTPZwg2o+naLtXzfWCeh2MEa8pjJ+
	 qrkZM4dp8qQ9PiPf2Xtj6ENR5UKD3YAuQoy/BehHtYVIBh+Md7esigAtWI6Zcx4dfI
	 O0LROqw6patpODi4ydym4DqHEagt+dDkkfvZUmPsDSINc+/k1BWR76vRbKqUgVFz5D
	 V66nP9Y+kGV6g==
Subject:
 Re: [PATCH net v7] nfc: nci: stop queuing work when unregistering device
From: netdev-bot+sashiko@kernel.org
To: naveh.me123@gmail.com
Cc: krzk@kernel.org, kuba@kernel.org, davem@davemloft.net, edumazet@google.com,
 pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, lkp@intel.com,
 syzbot+c2d417f06523d8133c6a@syzkaller.appspotmail.com
Date: Fri, 01 Jan 2027 04:08:40 +0000
Message-ID: <179877652092.2435140.2598257444855110135@kernel.org>
In-Reply-To: <20261228160751.17176-1-naveh.me123@gmail.com>
References: <20261228160751.17176-1-naveh.me123@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 2 (5) · Medium: 1 (2) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] nci_recv_frame() now takes rx_q.lock with
  spin_lock_irq()/spin_unlock_irq() instead of the irqsave locking…
- [High] nci_send_cmd() now returns -ENODEV once NCI_DESTROYING is set,
  but the void request callbacks (nci_core_conn_create_req(),…
- [Medium] nfc: nci: split tx_q.lock in nci_send_data() returns 0 and
  races cur_conn_id
- [Low] nfc: nci: use timer_shutdown_sync() and disable_work_sync() on
  unregister

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  nci_queue_tx_data_frags() never makes progress when the connection's…
- [High] This problem wasn't introduced by this patch, but
  nci_recv_frame() can run on a freed nci_dev when a transport driver…
- [High] This problem wasn't introduced by this patch, but a received
  data skb is leaked when the NCI data status byte reports an error.
- [High] This problem wasn't introduced by this patch, but
  conn_info->rx_skb has no consistent owner.
- [High] This problem wasn't introduced by this patch, but
  nci_unregister_device() removes entries from ndev->conn_info_list with…
- [Medium] This problem wasn't introduced by this patch, but
  nci_core_conn_credits_ntf_packet() returns 0 as soon as it meets an…
- [Medium] This problem wasn't introduced by this patch, but in the
  fragmented path of nci_send_data() the fragments become visible on…

--

nfc: nci: stop queuing work when unregistering device

This commit adds an NCI_DESTROYING flag that nci_unregister_device() sets
after nci_close_device(), and checks it under the relevant queue lock before
work is queued or timers are re-armed. It then cancels the timers and work
items and purges the remaining skb queues before the workqueues are destroyed.
The aim is to fix a syzbot "pwq busy" warning in destroy_workqueue().

Closes: https://syzkaller.appspot.com/bug?extid=c2d417f06523d8133c6a

> diff --git a/net/nfc/nci/core.c b/net/nfc/nci/core.c
> index 73e3a96470ace..8c5e3a860ae6d 100644
> --- a/net/nfc/nci/core.c
> +++ b/net/nfc/nci/core.c

[ ... ]

> @@ -1329,6 +1339,33 @@ void nci_unregister_device(struct nci_dev *ndev)
>  
>  	nci_close_device(ndev);
>  
> +	set_bit(NCI_DESTROYING, &ndev->flags);
> +

[Severity: Low]
This isn't a runtime bug, but could the teardown use the existing
shutdown helpers instead of a new flag?

NCI_DESTROYING, the four empty lock/unlock pairs in
nci_unregister_device() and the checks at each producer in core.c,
data.c, hci.c, ntf.c and rsp.c all exist to stop two timers and four
work items from being re-armed or re-queued. timer_shutdown_sync() and
disable_work_sync() already provide that:

	timer_shutdown_sync(&ndev->cmd_timer);
	timer_shutdown_sync(&ndev->data_timer);
	disable_work_sync(&ndev->cmd_work);
	disable_work_sync(&ndev->tx_work);
	disable_work_sync(&ndev->rx_work);
	if (ndev->hci_dev)
		disable_work_sync(&ndev->hci_dev->msg_rx_work);

After timer_shutdown_sync(), a later mod_timer() does nothing. After
disable_work_sync(), queue_work() and schedule_work() return false
without touching the workqueue, so a late caller cannot trip the
destroy_workqueue() warning.

The open-coded scheme has to be repeated correctly at every current and
future site that queues work or arms a timer. It is also how
nci_recv_frame() ended up with spin_lock_irq() in place of the
irq-saving skb_queue_tail().

Late producers could still add skbs after the purges here, so the queues
would also need purging in nci_free_device() and nci_hci_deallocate().
Late senders would no longer get -ENODEV either. Is there something that
depends on that early error, or another reason these helpers do not fit
here?

[ ... ]

> +	skb_queue_purge(&ndev->cmd_q);
> +	skb_queue_purge(&ndev->tx_q);
> +	skb_queue_purge(&ndev->rx_q);
> +
>  	destroy_workqueue(ndev->cmd_wq);
>  	destroy_workqueue(ndev->rx_wq);
>  	destroy_workqueue(ndev->tx_wq);

[Severity: High]
This is a pre-existing issue, but can the conn_info_list teardown that follows
these destroy_workqueue() calls race with callers still walking the list?

net/nfc/nci/core.c:nci_unregister_device() {
    ...
	list_for_each_entry_safe(conn_info, n, &ndev->conn_info_list, list) {
		list_del(&conn_info->list);
    ...
}

nci_get_conn_info_by_conn_id() walks the same list with a plain
list_for_each_entry(), with no lock or RCU. In net/nfc/nci/data.c,
nci_send_data() does that lookup before it takes tx_q.lock and tests
NCI_DESTROYING, so the new flag and barriers do not wait for a caller that is
still in the walk.

Two callers that look able to run at this point are:

nfc_genl_vendor_cmd()
  st_nci_loopback()
    nci_nfcc_loopback()
      nci_get_conn_info_by_dest_type_params()

st_nci_se_wt_timeout()
  nci_hci_send_event()
    nci_hci_send_data()
      nci_send_data()

The second is the st-nci bwi_timer callback, and st_nci_remove() does not
delete that timer.

If a walker is on an entry when list_del() poisons it, would it then
dereference LIST_POISON1? nfc_remove_device() also frees the devm-allocated
conn_info objects through device_del(), so could a slower walker touch freed
memory?

> @@ -1359,8 +1396,15 @@ int nci_recv_frame(struct nci_dev *ndev, struct sk_buff *skb)
>  	}
>  
>  	/* Queue frame for rx worker thread */
> -	skb_queue_tail(&ndev->rx_q, skb);
> +	spin_lock_irq(&ndev->rx_q.lock);
> +	if (test_bit(NCI_DESTROYING, &ndev->flags)) {
> +		spin_unlock_irq(&ndev->rx_q.lock);
> +		kfree_skb(skb);
> +		return -ENODEV;
> +	}
> +	__skb_queue_tail(&ndev->rx_q, skb);
>  	queue_work(ndev->rx_wq, &ndev->rx_work);
> +	spin_unlock_irq(&ndev->rx_q.lock);

[Severity: High]
Can nci_recv_frame() be called with interrupts already disabled? The
skb_queue_tail() being replaced saved and restored the interrupt state, while
spin_unlock_irq() enables interrupts unconditionally on both the normal path
and the NCI_DESTROYING path.

The Marvell USB transport calls it synchronously from its bulk-in URB
completion handler:

usb_hcd_giveback_urb()
  __usb_hcd_giveback_urb()
    nfcmrvl_bulk_complete()
      nfcmrvl_nci_recv_frame()
        nci_recv_frame()

On host controllers that do not set HCD_BH, such as OHCI, UHCI and MUSB, the
completion handler runs directly in the controller's hard interrupt handler.
Any successful bulk-in transfer would then turn interrupts back on in the
middle of that handler, with no device removal needed.

These controllers re-take their own lock on the assumption that interrupts are
still off, for example in drivers/usb/host/uhci-q.c:

	spin_unlock(&uhci->lock);
	usb_hcd_giveback_urb(uhci_to_hcd(uhci), urb, status);
	spin_lock(&uhci->lock);

This is also reached from uhci_hub_status_data() inside a spin_lock_irqsave()
section. Could uhci_irq() then arrive on the same CPU and spin on a uhci->lock
that CPU already holds?

Would spin_lock_irqsave() and spin_unlock_irqrestore() work here, as already
used in nci_cmd_timer() and nci_data_timer()?

[Severity: High]
This isn't a bug introduced by this patch, but can nci_recv_frame() still run
after ndev has been freed? The NCI_DESTROYING flag and rx_q.lock both live
inside ndev, so they cannot protect against that case.

In drivers/nfc/fdp/i2c.c, fdp_nci_i2c_probe() requests the interrupt with
devm_request_threaded_irq(), so it is released only after the remove callback
returns. The remove callback frees ndev first:

static void fdp_nci_i2c_remove(struct i2c_client *client)
{
	struct fdp_i2c_phy *phy = i2c_get_clientdata(client);

	fdp_nci_remove(phy->ndev);
	fdp_nci_i2c_disable(phy);
}

fdp_nci_remove() ends in nci_free_device(), and phy->ndev is never cleared. If
the chip raises an interrupt after that, does fdp_nci_i2c_irq_thread_fn() pass
the stale phy->ndev to nci_recv_frame(), which then reads ndev->flags from
freed memory?

Should the driver disable or free its interrupt before unregistering and
freeing the device?

>  
>  	return 0;
>  }
> @@ -1411,8 +1455,15 @@ int nci_send_cmd(struct nci_dev *ndev, __u16 opcode, __u8 plen, const void *payl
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

[Severity: High]
What happens to a requester that hits this new -ENODEV return? The request
callbacks return void and discard the result of nci_send_cmd(), for example
nci_core_conn_create_req(), nci_generic_req() and nci_nfcee_mode_set_req().

__nci_request() then waits for the full timeout even though no response can
arrive:

net/nfc/nci/core.c:__nci_request() {
    ...
	req(ndev, opt);
	completion_rc =
		wait_for_completion_interruptible_timeout(&ndev->req_completion,
							  timeout);
    ...
	ndev->req_status = ndev->req_result = 0;
    ...
}

A command queued just before the flag is set looks similar, since
nci_unregister_device() cancels cmd_work, deletes cmd_timer and purges cmd_q
without cancelling the pending request.

One path that gets here without req_lock or the NCI_UP check is:

nfc_genl_vendor_cmd()
  st_nci_loopback()
    nci_nfcc_loopback()
      nci_core_conn_create()
        __nci_request()

Nothing appears to wait for that sleeper, so st_nci_remove() can go on from
nci_unregister_device() to nci_free_device(). Can the sleeper then wake up on
a completion in freed memory and write ndev->req_status and ndev->req_result?

A waiter could already outlive ndev before this patch, but the failure is now
known at this point and then lost.

Could the send error be propagated so that __nci_request() returns at once,
and any pending request be cancelled after NCI_DESTROYING is set? Teardown
would also need to wait for unlocked requesters before ndev is freed.

> +	__skb_queue_tail(&ndev->cmd_q, skb);
>  	queue_work(ndev->cmd_wq, &ndev->cmd_work);
> +	spin_unlock_irq(&ndev->cmd_q.lock);
>  
>  	return 0;
>  }

[ ... ]

> diff --git a/net/nfc/nci/data.c b/net/nfc/nci/data.c
> index 4253edea5c8db..28ae39128c213 100644
> --- a/net/nfc/nci/data.c
> +++ b/net/nfc/nci/data.c
> @@ -148,6 +148,11 @@ static int nci_queue_tx_data_frags(struct nci_dev *ndev,
>  
>  	/* queue all fragments atomically */
>  	spin_lock_irqsave(&ndev->tx_q.lock, flags);
> +	if (test_bit(NCI_DESTROYING, &ndev->flags)) {
> +		spin_unlock_irqrestore(&ndev->tx_q.lock, flags);
> +		rc = -ENODEV;
> +		goto free_exit;
> +	}

[Severity: High]
This is a pre-existing issue, but can the fragmentation loop just above this
hunk in nci_queue_tx_data_frags() fail to make progress when
max_pkt_payload_len is 0?

	while (total_len) {
		frag_len =
			min_t(int, total_len, conn_info->max_pkt_payload_len);
    ...
		data += frag_len;
		total_len -= frag_len;

With a limit of 0, nci_send_data() takes the fragmentation branch for any
non-empty skb and frag_len is always 0. The loop would then keep allocating
and queuing empty skbs with GFP_ATOMIC until an allocation fails.

The limit comes from the NFC controller, and neither
nci_core_conn_create_rsp_packet() in net/nfc/nci/rsp.c nor
nci_rf_intf_activated_ntf_packet() in net/nfc/nci/ntf.c rejects 0.

Should a zero payload limit be rejected when it is received, or before
entering this loop?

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

[Severity: Medium]
Can nci_send_data() return 0 here for data that was never sent?

nci_queue_tx_data_frags() puts the fragments on tx_q, drops tx_q.lock
and returns 0. nci_send_data() then takes tx_q.lock again. If
nci_unregister_device() sets NCI_DESTROYING between the two sections,
this test skips the cur_conn_id update and queue_work(), but rc is still
0. The fragments are purged from tx_q and the caller is told that the
send succeeded. The unfragmented path returns -ENODEV when it sees the
flag.

Callers use the return value to unwind, for example nci_transceive():

	rc = nci_send_data(ndev, NCI_STATIC_RF_CONN_ID, skb);
	if (rc)
		clear_bit(NCI_DATA_EXCHANGE, &ndev->flags);

With rc == 0, NCI_DATA_EXCHANGE stays set. nci_close_device() has
already run by then, so what would complete the exchange?
nci_hci_send_data() would likewise count the bytes as sent.

The window is narrow, and most callers that can exceed
max_pkt_payload_len look serialized against unregister, but
nci_send_data() is exported and this patch sets out to cover this path.

The same gap lets a concurrent nci_tx_work() see the new fragments while
cur_conn_id still names an earlier connection.

Could the cur_conn_id update and queue_work() move into
nci_queue_tx_data_frags(), under the spin_lock_irqsave() section that
already checks NCI_DESTROYING? That would remove the second lock
round trip and make both paths behave the same. Fragments queued just
before the flag is set would still be purged after a 0 return, so does
that case need handling as well?

[Severity: Medium]
This isn't a bug introduced by this patch, but can nci_tx_work() see the
fragments before cur_conn_id is updated here? nci_queue_tx_data_frags() puts
them on tx_q and drops tx_q.lock, and nci_send_data() sets cur_conn_id in a
later critical section.

nci_tx_work() reads cur_conn_id once, without the lock, and uses that
connection's credits for every skb it dequeues:

	conn_info = nci_get_conn_info_by_conn_id(ndev, ndev->cur_conn_id);

With two logical connections in use, tx_work may already be running, or
nci_core_conn_credits_ntf_packet() may queue it between the two sections. Can
it then send one connection's fragments while decrementing the other
connection's credits?

The unfragmented path now does both steps under one lock hold. Could
cur_conn_id be set inside the critical section in nci_queue_tx_data_frags() as
well? The unlocked read in nci_tx_work() would still need attention.

> +	}
>  
>  	goto exit;
>  
> diff --git a/net/nfc/nci/hci.c b/net/nfc/nci/hci.c
> index c03e8a0bd3bd6..2a6471a6a766f 100644
> --- a/net/nfc/nci/hci.c
> +++ b/net/nfc/nci/hci.c
> @@ -500,8 +500,15 @@ void nci_hci_data_received_cb(void *context,
>  		nci_hci_hcp_message_rx(ndev, pipe, type,
>  				       NCI_STATUS_OK, hcp_skb);

[Severity: High]
This is a pre-existing issue, but who owns conn_info->rx_skb once a response
is dispatched from here? nci_hci_resp_received() overwrites the field without
freeing the previous skb:

	conn_info->rx_skb = skb;

nci_hci_set_param(), nci_hci_open_pipe(), and nci_hci_send_cmd() with a NULL
skb argument never free it. nci_hci_get_param() and nci_hci_send_cmd() hand
the pointer to callers that free it, but leave the field pointing at the freed
skb. nci_unregister_device() also unlinks each conn_info without handling an
outstanding rx_skb.

Can these functions also dereference rx_skb when no response was stored? For
example, in nci_hci_get_param():

	message = (struct nci_hcp_message *)conn_info->rx_skb->data;

nci_rsp_packet() does not check that a response matches the outstanding
request. If the controller sends an unsolicited CORE_SET_CONFIG_RSP with
status OK while this request is pending:

nci_core_set_config_rsp_packet()
  nci_req_complete(ndev, rsp->status)

the request returns NCI_STATUS_OK with rx_skb still NULL. On the
st_nci_discover_se()->nci_hci_dev_session_init() path, an earlier unsolicited
response would also be needed to complete nci_hci_open_pipe().

If the pointer is stale rather than NULL, would this be a use-after-free
instead?

Could rx_skb be cleared when it is handed over, freed otherwise, and checked
before use?

>  	} else {
> -		skb_queue_tail(&ndev->hci_dev->msg_rx_queue, hcp_skb);
> +		spin_lock_irq(&ndev->hci_dev->msg_rx_queue.lock);
> +		if (test_bit(NCI_DESTROYING, &ndev->flags)) {
> +			spin_unlock_irq(&ndev->hci_dev->msg_rx_queue.lock);
> +			kfree_skb(hcp_skb);
> +			return;
> +		}

[Severity: High]
This isn't a bug introduced by this patch, but while this new path frees
hcp_skb, does the error path at the top of nci_hci_data_received_cb() leak the
received skb?

	if (err) {
		nci_req_complete(ndev, err);
		return;
	}

In net/nfc/nci/data.c, nci_add_rx_data_frag() jumps to exit with skb still
valid when the NCI data status byte is non-zero:

	if (status) {
		err = status;
		goto exit;
	}

In initiator mode it then calls nci_data_exchange_complete(), which passes
both the skb and the error to the callback and does not free the skb:

	cb(cb_context, skb, err);

rawsock_data_exchange_complete() in net/nfc/rawsock.c looks affected too,
since its error label sits after the kfree_skb() call.

These skbs are no longer on any queue, so the purges added in
nci_unregister_device() cannot recover them. Would freeing the skb and passing
NULL when status is non-zero cover both callbacks?

> +		__skb_queue_tail(&ndev->hci_dev->msg_rx_queue, hcp_skb);
>  		schedule_work(&ndev->hci_dev->msg_rx_work);
> +		spin_unlock_irq(&ndev->hci_dev->msg_rx_queue.lock);
>  	}
>  }
>  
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
> +	spin_unlock_irq(&ndev->tx_q.lock);

[Severity: Medium]
This is a pre-existing issue, but can nci_core_conn_credits_ntf_packet() skip
this block after it has already added credits? The loop above returns as soon
as it meets an unknown connection ID:

		if (!conn_info)
			return 0;

		atomic_add(ntf->conn_entries[i].credits,
			   &conn_info->credits_cnt);

If a notification has a valid entry followed by an unknown one, the valid
connection gets its credits but tx_work is not queued. When nci_tx_work() had
stopped because that connection ran out of credits, would its packets stay on
tx_q until something else schedules tx_work?

Could the unknown entry be skipped with continue instead?

>  
>  	return 0;
>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228160751.17176-1-naveh.me123%40gmail.com
