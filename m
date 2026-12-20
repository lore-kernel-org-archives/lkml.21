Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727636;
	b=zMHf+meAdLQZjAXpxzSEx+ZAlPfmsiUXJoLhQI+pFr9ACmtt4WP9wmUoILdAFftlXTPy
	 TMA36jgIav8whzq/4kiBMAtS5ZyW8heYQV5P/pBBm4NIGy9SC6/ng6qheCjaHXGVZT+6D
	 5YDMzPrADikBgRyp5dF2lbNBWO41WFoxDQ6O9Nvl6Jjoav0HYxsxLScSdvigGvGreMuvj
	 Rt24zLP6xLbCHiBbVp5lnCLdq62acrSQ2oSxdWUODsoZD4XJR+NvckQ7l331Rr39VnKJX
	 d6mBrUsRSOCelAO8AwQDzyZOTmCu/gybJGDq864EDhbpGguhDGK18tp7X6Cl3S8zjDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727636;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=NWdrzhI8fZFELfi0scE7C4be/2lv12RoWt6QtH9hwvw=;
	b=1JC1MBOIGcWiZhKgNXJCxsdonI8Iiwbw+ptKlMzmKQHR8ugtdFlW1w5QS8Ub2Ld9UHyJ
	 1JnSAj4ybzRf+vr8FrIu4+/W+1bM80HQKLQLLLFHiS9gdg0LBuiI3l+9krKnjyc0K03kH
	 ZMLLImdh2UOJvuvjrSOsnI/hTaqNBhH8d1clXRL8tRcJaxCtoXhRWtX50l5Lfflr3+ZZi
	 J9rpKrrHRBwNNQxRsusVUBoaaTrOHtOlezUrtjvE3MBamNMUUEBSkCRGHfXveSGYc6VJ7
	 azYD7yAQGGf/u7ZByeqDxY6UHqIQ5UU438FiokpTuVGwMmgsOIOKKKgBfCPjTrsVX6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R5KkXlb+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FE03606A68B;
	Sun, 20 Dec 2026 00:47:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R5KkXlb+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD1FA1F000DC;
	Sun, 20 Dec 2026 00:47:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727636;
	bh=NWdrzhI8fZFELfi0scE7C4be/2lv12RoWt6QtH9hwvw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=R5KkXlb+s2JzqfQYhlJvSKJ2aSnAlwJYLzyvwg40OPZMcpjOrJidkKqgAKhABiLHV
	 jbi0eR5Dtil2bqbvmT+K4BkLhKdI5X7ilfmHa7vgGLbKBz6KuEL+Xj0Kcz9bmVZoPW
	 UCf1JLP1Zt28pKTG0wcI4xXu9SGZyMgQwOalNjCJb7G7OaYg+KRo86w04BkDn4aOlq
	 mnu5nnmyhRVhM1SI8bWkwx2RNNEulLx5NtmI6pdhlVOKovx671D2cM9X8Yzup6vs16
	 nMWjRJ9JiTwIlTtozxmLoY0Vj3Ruwnr6eQkoVm5gfrt3lJUNV3gjT1dVpsp+ao/XG1
	 LPOruOBBuPsYA==
Subject: Re: [PATCH net-next 6/6] gve: set up a mailbox task to clean messages
 from the mbx queue
From: netdev-bot+sashiko@kernel.org
To: hramamurthy@google.com
Cc: netdev@vger.kernel.org, joshwash@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 ziweixiao@google.com, willemb@google.com, jordanrhee@google.com,
 przemyslaw.kitszel@intel.com, maolson@google.com,
 linux-kernel@vger.kernel.org
Date: Sun, 20 Dec 2026 00:47:15 +0000
Message-ID: <179772763523.3147.10628624587913605472@kernel.org>
In-Reply-To: <20261217222336.3587200-7-hramamurthy@google.com>
References: <20261217222336.3587200-7-hramamurthy@google.com>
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

- [Medium] gve_probe() publishes priv to the mailbox poll task with a
  plain WRITE_ONCE(mailbox->priv, priv), which has no release ordering.
- [Low] The commit message describes only the new polling work item.

--

gve: set up a mailbox task to clean messages from the mbx queue

This patch adds a delayed work item on a dedicated ordered workqueue. The
work polls the mailbox RX ring every 1ms and cleans completed messages. It
is enabled in gve_mbx_start() and disabled in gve_mbx_stop(), and
gve_probe() and gve_remove() are adjusted so the work stops before priv
goes away.

> diff --git a/drivers/net/ethernet/google/gve/gve_mailbox.c b/drivers/net/ethernet/google/gve/gve_mailbox.c
> index 4992dda93b26a..c8877d65d8cd2 100644
> --- a/drivers/net/ethernet/google/gve/gve_mailbox.c
> +++ b/drivers/net/ethernet/google/gve/gve_mailbox.c

[ ... ]

> @@ -386,6 +389,17 @@ static void __maybe_unused gve_mbx_clean_rx_ring(struct gve_mailbox *mailbox)
>  	gve_mbx_post_rx_bufs(mailbox);
>  }
>  
> +static void gve_mbx_task(struct work_struct *work)
> +{
> +	struct gve_mailbox *mailbox = container_of(work, struct gve_mailbox,
> +						   task.work);
> +
> +	gve_mbx_clean_rx_ring(mailbox);
> +
> +	queue_delayed_work(mailbox->wq, &mailbox->task,
> +			   msecs_to_jiffies(1));
> +}

[Severity: Medium]
This work item now runs on another CPU from gve_mbx_init() onward, which
is before gve_probe() publishes priv. Is the publication in gve_probe()
ordered strongly enough for this new reader?

gve_probe() initializes priv and then publishes it with a plain
WRITE_ONCE():

	priv->gve_wq = alloc_ordered_workqueue("gve", 0);
	...
	INIT_WORK(&priv->service_task, gve_service_task);
	INIT_WORK(&priv->stats_report_task, gve_stats_report_task);
	spin_lock_init(&priv->stats_lock);

	if (mailbox) {
		priv->mailbox = mailbox;
		WRITE_ONCE(mailbox->priv, priv);
	}

The task reaches priv like this:

gve_mbx_task()
  gve_mbx_clean_rx_ring()
    gve_mbx_process_err_resp()
      gve_schedule_reset(priv)
        queue_work(priv->gve_wq, &priv->service_task)

where gve_mbx_process_err_resp() does:

	priv = READ_ONCE(mailbox->priv);
	if (retval == GVE_MBX_STATUS_UNAVAILABLE_ERROR && priv &&
	    !gve_get_reset_in_progress(priv))
		gve_schedule_reset(priv);

WRITE_ONCE() has no release semantics. On a weakly ordered CPU such as
arm64, the task could see a non-NULL priv while priv->gve_wq still holds
the zero from alloc_etherdev_mqs(), or before service_task has been
initialized. In that case, would queue_work() be handed a NULL workqueue
or an uninitialized work item?

On the reader side, READ_ONCE() plus the address dependency on priv
should be enough. Would the writer in gve_probe() need
smp_store_release(&mailbox->priv, priv) instead of WRITE_ONCE()?

The earlier commit "gve: add logic to receive mbx messages" initializes
gve_wq and service_task before setting mailbox->priv so that a mailbox
error can schedule a reset. On another CPU, WRITE_ONCE() alone does not
guarantee that ordering.

Before this patch gve_mbx_clean_rx_ring() was __maybe_unused and had no
callers, so this is the first reader that can run concurrently with
probe. The window requires the device to post an unsolicited
GVE_MBX_STATUS_UNAVAILABLE_ERROR descriptor during that part of probe.

[ ... ]

> @@ -632,7 +671,12 @@ int gve_mbx_init(struct gve_mailbox *mailbox, struct pci_dev *pdev,
>   */
>  void gve_mbx_teardown(struct gve_mailbox *mailbox)
>  {
> -	if (WARN_ON(gve_mbx_stop(mailbox)))
> +	int err = gve_mbx_stop(mailbox);
> +
> +	destroy_workqueue(mailbox->wq);
> +
> +	/* If reset failed, leak ring memory to avoid DMA use-after-free */
> +	if (err)
>  		return;
>  
>  	gve_mbx_free_rings(mailbox);

[ ... ]

> diff --git a/drivers/net/ethernet/google/gve/gve_main.c b/drivers/net/ethernet/google/gve/gve_main.c
> index f8acab25f8728..d524634b389dd 100644
> --- a/drivers/net/ethernet/google/gve/gve_main.c
> +++ b/drivers/net/ethernet/google/gve/gve_main.c
> @@ -3143,6 +3143,9 @@ static int gve_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
>  	if (mailbox)
>  		WRITE_ONCE(mailbox->priv, NULL);
>  	disable_work_sync(&priv->service_task);
> +	/* Stop the mailbox work before priv goes away */
> +	if (mailbox)
> +		gve_mbx_stop(mailbox);
>  	destroy_workqueue(priv->gve_wq);
>  
>  abort_with_netdev:
> @@ -3176,14 +3179,15 @@ static void gve_remove(struct pci_dev *pdev)
>  	unregister_netdev(netdev);
>  	disable_work_sync(&priv->service_task);
>  	gve_teardown_device(priv);
> -	destroy_workqueue(priv->gve_wq);
> -	priv->ctrl_ops->unmap_db_bar(priv);
>  
>  	if (mailbox) {
>  		WRITE_ONCE(mailbox->priv, NULL);
>  		gve_mbx_teardown(mailbox);
>  	}
>  
> +	destroy_workqueue(priv->gve_wq);
> +	priv->ctrl_ops->unmap_db_bar(priv);
> +
>  	free_netdev(netdev);
>  	kfree(mailbox);
>  	pci_iounmap(pdev, reg_bar);

[Severity: Low]
The commit message only describes the new polling work item. The patch
also makes three other behavior changes. Could the commit message mention
them?

In gve_remove(), destroy_workqueue(priv->gve_wq) and
priv->ctrl_ops->unmap_db_bar(priv) now run after gve_mbx_teardown()
instead of before it. Is the reordering needed because the mailbox task
can reach gve_schedule_reset(priv) through gve_mbx_process_err_resp()?
The commit message does not give a reason.

In gve_mbx_teardown(), the WARN_ON() around gve_mbx_stop() was dropped:

-	if (WARN_ON(gve_mbx_stop(mailbox)))
+	int err = gve_mbx_stop(mailbox);

Was that intentional? When the device fails to reset, the rings are now
leaked silently. The only trace is the dev_warn() in gve_pf_reset().

In the gve_probe() abort_with_wq path, gve_mbx_stop() is called with its
return value ignored. The code then falls through to abort_with_mailbox:

	if (mailbox)
		gve_mbx_stop(mailbox);
	destroy_workqueue(priv->gve_wq);
	...
abort_with_mailbox:
	if (mailbox)
		gve_mbx_teardown(mailbox);

gve_mbx_teardown() calls gve_mbx_stop() again, so the device goes through
gve_pf_reset() twice. Each reset polls for up to GVE_MBX_RESET_TIMEOUT_US
(10 seconds). On an unresponsive device, this error path could block for
about 20 seconds.

The gve_mbx_stop() kernel-doc does say the reset is repeated on an
already stopped mailbox. Is a full device reset needed here, though, when
the only goal is to stop the work item before free_netdev()?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217222336.3587200-1-hramamurthy%40google.com
