Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727634;
	b=UUKWvvvNw/cBv5lZQHzAHwb5sU9gBcYkl/DTzWhBuYDx5mBebjKEcuAQXwxCXCzUIaq0
	 OFhHb20Ux5DBS+1voBdg5R0BUBuPzAnZ1W3HPma3DwzmEsqaWzdi+m8qqzfWtnEI5xdYd
	 NFBCmcihYmTjjr8Cyb9LMMrWvpCVaLiZ78hWiwoyMkysnNSHw/KpGI1ROxVE05HYBrctD
	 y0x8JybVNti9jx0rJlz7m7qTpkToWQwnYapzIJFS3013OvK6oyReL6CHK+1mPBHnmTv5S
	 gWZthgO2zS2owO5ry7WDFmoSDzHWeGrfI+3K8Q65A8M0fQI5dTurGlq4fyKuJgoWOyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727634;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=RDuhS2XBst4Rx/qo+w/g3kKOlcFynH+X0mEwkQ15oXc=;
	b=nyF4/kId2ssLaNr4ElmFLQiwL6k0q0x/ly5EmsJtiWwjO9GsWeYOZ0mppB+Y+rVFjLP/
	 c0HbuDEa1Xe8/8JsCZVXWdV1BsrlA6qBxjy7eU5BALejt9RX6TicNbEo+9/+1mEnhzIb1
	 IVW3zXwAux9EivBrVNaOR3ZFj4t49ofosUB2sd1S31PSNTVFg9VgMY4HjRkuOF46XtImd
	 k9XpfgT46tjwSfu481rE6Ajq9xoKw8hCAIPSO1xsWDAcb3dCRJYbpTihpSIN5nKSQnkA+
	 IbFCyMyIegSK0oLxnp0GjD3qSMf929O61Hde9smegPdxztBZG+7iQgMm/MrgP9VdNmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bCZMafJK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBFFB606A33F;
	Sun, 20 Dec 2026 00:47:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bCZMafJK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2388F1F000D9;
	Sun, 20 Dec 2026 00:47:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727633;
	bh=RDuhS2XBst4Rx/qo+w/g3kKOlcFynH+X0mEwkQ15oXc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=bCZMafJKmhpiBnpUnrcl84byG3soRhXI/1LXt1seqodt1xxQdmM349f7Z/hnKEggO
	 Ln88enivXLZpjMzFDzKLaJd7UFNKgyDkqCFSqqy+fVb6NASgMFHbMvXi/1Uo/ukrFk
	 9bMUMHglVl6Y+Q/atevH5tWx4sqFL6xOkruiEJPT49BWXUcNhaakyqQdSz5sm38unB
	 G0hE7Z0MahVFqLnBeMVsJnPzP9qHqxrnVqjcLku18jCcdkn8HpaTnu8GeQQLph/REs
	 b/NvN/K+RsEMTorksuL5Op54+K565CH9FrOls0g3xdwA3sdQMkMfoEMSPGdmTxMK3w
	 oUUsJ5BeZXHbg==
Subject: Re: [PATCH net-next 4/6] gve: add logic to receive mbx messages
From: netdev-bot+sashiko@kernel.org
To: hramamurthy@google.com
Cc: netdev@vger.kernel.org, joshwash@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 ziweixiao@google.com, willemb@google.com, jordanrhee@google.com,
 przemyslaw.kitszel@intel.com, maolson@google.com,
 linux-kernel@vger.kernel.org
Date: Sun, 20 Dec 2026 00:47:12 +0000
Message-ID: <179772763271.3147.5591557471210815422@kernel.org>
In-Reply-To: <20261217222336.3587200-5-hramamurthy@google.com>
References: <20261217222336.3587200-5-hramamurthy@google.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] gve_probe() publishes the back-pointer with a plain
  `WRITE_ONCE(mailbox->priv, priv)` (gve_main.c:3083).
- [Medium] gve_mbx_clean_rx_ring() (gve_mailbox.c:105-116) treats an RX
  descriptor as a valid message response as soon as GVE_MBX_FLAG_DD is…
- [Low] The commit message does not mention a change that affects every
  gve device, including AdminQ-only ones.
- [Low] The comment added in gve_service_task() says "The probe routine
  can call service task before the ctrl_ops are set.

--

gve: add logic to receive mbx messages

This patch adds mailbox status codes and gve_mbx_clean_rx_ring() to
process mailbox RX completions. On GVE_MBX_STATUS_UNAVAILABLE_ERROR it
schedules a device reset through a new priv back-pointer in struct
gve_mailbox. Probe now sets up gve_wq and the service task before it
publishes mailbox->priv. The probe-in-progress check also moves from
gve_handle_reset() to the top of gve_service_task().

> diff --git a/drivers/net/ethernet/google/gve/gve_mailbox.c b/drivers/net/ethernet/google/gve/gve_mailbox.c
> index bb95e11810ebd..81ec909e07504 100644
> --- a/drivers/net/ethernet/google/gve/gve_mailbox.c
> +++ b/drivers/net/ethernet/google/gve/gve_mailbox.c
> @@ -66,6 +66,68 @@ static void gve_mbx_post_rx_bufs(struct gve_mailbox *mailbox)

[ ... ]

> +static void __maybe_unused gve_mbx_clean_rx_ring(struct gve_mailbox *mailbox)
> +{

[ ... ]

> +		recv_desc = gve_mbx_get_desc(mbx_rx, ntc);
> +
> +		/* check if desc is marked as done */
> +		if (!(le16_to_cpu(READ_ONCE(recv_desc->flags)) &
> +		      GVE_MBX_FLAG_DD))
> +			break;
> +		/* Read the descriptor only after seeing DD */
> +		dma_rmb();
> +
> +		retval = le16_to_cpu(recv_desc->cmd_retval);
> +		opcode = le32_to_cpu(recv_desc->cmd_opcode);
> +
> +		/* check for error status code in response */
> +		if (retval != GVE_MBX_STATUS_PASSED)
> +			gve_mbx_process_err_resp(mailbox, retval, opcode);

[Severity: Medium]
Should this loop also check GVE_MBX_FLAG_ERR and the retval field in the
descriptor?

This patch defines GVE_MBX_FLAG_ERR in gve_mailbox.h, but nothing reads
it, either here or later in the series. Nothing reads the retval field
(in the union with pfid_vfid in struct gve_mbx_desc) either. The loop
only checks DD and only looks at cmd_retval.

If the device writes back DD|ERR, cmd_retval may still hold the 0 that
the memset in gve_mbx_prep_rx_desc() left there (GVE_MBX_STATUS_UNSET).
The driver would then log "Mailbox error 0x0000 for opcode 0x...". If
the device puts GVE_MBX_STATUS_UNAVAILABLE_ERROR in the descriptor
retval instead of cmd_retval, no reset gets scheduled.

Later in the series, gve_mbx_process_resp_completion() also completes
the waiting message using this cmd_retval and cookie. Would the waiter
then get -EIO or time out instead of seeing the error the device
reported?

Whether this happens depends on the device ABI, which I couldn't check
from the driver code.

> diff --git a/drivers/net/ethernet/google/gve/gve_main.c b/drivers/net/ethernet/google/gve/gve_main.c
> index ba5225a526883..f8acab25f8728 100644
> --- a/drivers/net/ethernet/google/gve/gve_main.c
> +++ b/drivers/net/ethernet/google/gve/gve_main.c
> @@ -2322,13 +2322,6 @@ static void gve_handle_status(struct gve_priv *priv, u32 status)
>  
>  static void gve_handle_reset(struct gve_priv *priv)
>  {
> -	/* A service task will be scheduled at the end of probe to catch any
> -	 * resets that need to happen, and we don't want to reset until
> -	 * probe is done.
> -	 */
> -	if (gve_get_probe_in_progress(priv))
> -		return;
> -
>  	if (gve_get_do_reset(priv)) {
>  		rtnl_lock();
>  		netdev_lock(priv->dev);
> @@ -2422,7 +2415,16 @@ static void gve_service_task(struct work_struct *work)
>  {
>  	struct gve_priv *priv = container_of(work, struct gve_priv,
>  					     service_task);
> -	const struct gve_ctrl_ops *ops = priv->ctrl_ops;
> +	const struct gve_ctrl_ops *ops;
> +
> +	if (gve_get_probe_in_progress(priv))
> +		return;

[Severity: Low]
This changes what the service task does during probe for every gve
device, including AdminQ-only ones.

Before this patch, only gve_handle_reset() returned early during probe.
If gve_mgmnt_intr() queued the service task during probe, the task still
ran gve_handle_status() and the link status reporting:

    gve_handle_status(priv,
                      ioread32be(&priv->reg_bar0->device_status));
    ...
    ops->report_link_status(priv);
    gve_handle_link_status(priv);

Now the whole task does nothing until probe finishes. The window is also
wider: gve_set_probe_in_progress() used to run after map_db_bar() and
now runs before gve_adminq_init().

The work does not appear to be lost, because gve_probe() queues
service_task again after gve_clear_probe_in_progress(). However, the
commit message only describes the mailbox back-pointer and the earlier
workqueue allocation.

Could the commit message mention this change to the AdminQ path?

> +
> +	/* The probe routine can call service task before the ctrl_ops are set.
> +	 * So, ensure ctrl ops are set only when probe is finished to avoid
> +	 * null pointer dereference.
> +	 */
> +	ops = priv->ctrl_ops;

[Severity: Low]
This isn't a bug, but is this comment accurate?

The code here doesn't set priv->ctrl_ops. That only happens in
gve_probe():

    priv->ctrl_ops = &gve_adminq_ops;

This code only waits until the probe check passes before it reads
priv->ctrl_ops into ops.

Also, the probe routine doesn't queue the service task before ctrl_ops
is set. It queues it only after gve_clear_probe_in_progress(). The early
runs come from the mailbox error path,
gve_mbx_process_err_resp()->gve_schedule_reset(), which runs from
gve_mbx_task() later in the series. Later in probe, gve_mgmnt_intr() can
also queue it.

Perhaps the comment could say that the service task can be queued before
probe sets ctrl_ops, so ctrl_ops is not read until probe is finished?

[ ... ]

> @@ -3064,13 +3066,28 @@ static int gve_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
>  	priv->ethtool_flags = 0x0;
>  	priv->rx_cfg.packet_buffer_size = GVE_DEFAULT_RX_BUFFER_SIZE;
>  	priv->max_rx_buffer_size = GVE_DEFAULT_RX_BUFFER_SIZE;
> -	priv->mailbox = mailbox;
> +
> +	gve_set_probe_in_progress(priv);
> +	priv->gve_wq = alloc_ordered_workqueue("gve", 0);
> +	if (!priv->gve_wq) {
> +		dev_err(&pdev->dev, "Could not allocate workqueue");
> +		err = -ENOMEM;
> +		goto abort_with_netdev;
> +	}
> +	INIT_WORK(&priv->service_task, gve_service_task);
> +	INIT_WORK(&priv->stats_report_task, gve_stats_report_task);
> +	spin_lock_init(&priv->stats_lock);
> +
> +	if (mailbox) {
> +		priv->mailbox = mailbox;
> +		WRITE_ONCE(mailbox->priv, priv);
> +	}

[Severity: Medium]
Is WRITE_ONCE() enough to publish priv here?

Nothing orders the stores to priv->gve_wq, priv->service_task,
priv->stats_report_task, priv->stats_lock and priv->service_task_flags
before the store to mailbox->priv. The reader in
gve_mbx_process_err_resp() then uses those fields:

    priv = READ_ONCE(mailbox->priv);
    if (retval == GVE_MBX_STATUS_UNAVAILABLE_ERROR && priv &&
        !gve_get_reset_in_progress(priv))
            gve_schedule_reset(priv);

gve_schedule_reset() then does:

    queue_work(priv->gve_wq, &priv->service_task);

Later in the series, this reader runs from gve_mbx_task() on
mailbox->wq. gve_mbx_init()->gve_mbx_start() starts that task before
alloc_etherdev_mqs(), so the reader can run at the same time as this
store.

On a weakly ordered CPU such as arm64, could the mailbox task see a
non-NULL mailbox->priv before it sees the gve_wq and INIT_WORK() stores?
It would then call queue_work() with a NULL workqueue or an uninitialized
work_struct.

To hit this, the device has to post a GVE_MBX_STATUS_UNAVAILABLE_ERROR
response in that short window, most likely an unsolicited one. At this
commit the reader is still __maybe_unused. It becomes reachable with
"gve: set up a mailbox task to clean messages from the mbx queue", and
the last patch in the series still uses a plain WRITE_ONCE() here.

Would it be safer to use smp_store_release() here and smp_load_acquire()
in gve_mbx_process_err_resp(), or rcu_assign_pointer() and
rcu_dereference()?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217222336.3587200-1-hramamurthy%40google.com
