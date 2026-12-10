Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796886152;
	b=DsUmHycXJPluoExgKqV5ga104fCmZxsMUXHV+57S9maGHyHX9wK5nMcRZvgjhBmHTuSK
	 nnj2bA3sJ93YF8uTPFl5WsUcezLfbjdWAdiq9JZvLJMejbMIz59seTCo/DXfRF7IIM+TJ
	 eko1UgTITeD8jJ44gNgXenSCVWlhgHcFyS8JCkkH6hgUFjqFmko/ln7VTnKQNcomdvm7C
	 rwo7/nCjmJN5DzBs4HDqMDCJk+Q6Tt3Bre/4shFaTlDKI8nc0hOEvEuwaCLt6/ImAdAx9
	 66qSSjOj95wL2PydUGi3nVh39XEzhKL+H41f3GTSUY/1VRffo8H1OU2p7CydIP6BZiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886152;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=yax8s58EMI+asfDwQ7JhwVBcNE95uF+NFEf9PUAvFVI=;
	b=pSuKkpPZpYRhRaIOdAyfYHh9VjEuk+QtTII4u2QbJR3FgFWZs8liN/1h9j4DkLC0ONKs
	 JylRNE6g4cEFYhr8YWpPA1h0C9aepqd/N9uTA3WHDBEx6IENm7v5my8iWsPkfU6BEwpOI
	 5oX8rZDkoDRke0LUZnOSucpYdoMWKbIVAeIvzHphhDgyqXuJ/b7xii8teDQnXILwrddBv
	 etwy/oKbz1XMZ6NJIYurX9S+yoQx4uOmIdIF48Ds0qgR0ZaMemtIWuXa0fozVpGDynpis
	 qzS19FdEO+Y26rdTodsyRkGMFzw/TEmqUR2b3TWfhbJpCVGI0im+Cj8JMV1NOJHBQQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HY8+Q9te;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B5F8606A33F;
	Thu, 10 Dec 2026 07:02:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HY8+Q9te
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 549251F0092B;
	Thu, 10 Dec 2026 07:02:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796886151;
	bh=yax8s58EMI+asfDwQ7JhwVBcNE95uF+NFEf9PUAvFVI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=HY8+Q9te9xzLVsRgzXqoPY1fX4PKEbPjP1a/6VywG5uZ3v6Byz4feygXTX11p4tVz
	 SAmHUMPPMRNPlJRCNW3XCur5OOiEFyiwLDH+6kWPlMulBK1oNh64IYxT5w1xHycKIs
	 sdOL14RRacOnxAJDj6/Q6YGG83rivc3BnUGHtAtDqZZussh4SolQnYf7RzKJBmOgsj
	 ZHWHAhAaR1KYPEiBwJRB90pDgkGR0jVH0V9KUeYr9zGBhkmfwClzxmI0ov1udGpJxu
	 rG79KMwt4jUiYg/ApkjDB78hzlzj/uXNa4sRl0wV//2dwJT0rnlATO8AeWSEUPIuV2
	 OZkk/LN3n/rrQ==
Subject: Re: [PATCH net] net: qla3xxx: init workqueue and timer before
 register_netdev()
From: netdev-bot+sashiko@kernel.org
To: yuanfuxie@stu.pku.edu.cn
Cc: GR-Linux-NIC-Dev@marvell.com, netdev@vger.kernel.org,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, linux-kernel@vger.kernel.org
Date: Thu, 10 Dec 2026 07:02:30 +0000
Message-ID: <179688615088.3148.4630534709931180308@kernel.org>
In-Reply-To: <CC87EAE3-A7E3-49C7-B04D-0FF426E1C58B@stu.pku.edu.cn>
References: <CC87EAE3-A7E3-49C7-B04D-0FF426E1C58B@stu.pku.edu.cn>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] ql3xxx_probe() in drivers/net/ethernet/qlogic/qla3xxx.c still
  calls netif_carrier_off(ndev) and netif_stop_queue(ndev) (lines…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  link_state_work is never cancelled anywhere in…

--

net: qla3xxx: init workqueue and timer before register_netdev()

This patch moves the creation of qdev->workqueue, the three delayed works
and qdev->adapter_timer ahead of register_netdev() in ql3xxx_probe(). The
goal is to stop a concurrent ndo_open() from reaching a NULL workqueue. The
workqueue is now named after the PCI device and is destroyed if
register_netdev() fails.

> diff --git a/drivers/net/ethernet/qlogic/qla3xxx.c b/drivers/net/ethernet/qlogic/qla3xxx.c
> index 1466ec85de247..3d59e0962cf23 100644
> --- a/drivers/net/ethernet/qlogic/qla3xxx.c
> +++ b/drivers/net/ethernet/qlogic/qla3xxx.c

[ ... ]

> @@ -3869,6 +3862,17 @@ static int ql3xxx_probe(struct pci_dev *pdev,
>  	timer_setup(&qdev->adapter_timer, ql3xxx_timer, 0);
>  	qdev->adapter_timer.expires = jiffies + HZ * 2;	/* two second delay */
>  
> +	err = register_netdev(ndev);
> +	if (err) {
> +		pr_err("%s: cannot register net device\n", pci_name(pdev));
> +		goto err_out_destroy_workqueue;
> +	}
> +
> +	/* we're going to reset, so assume we have no link for now */
> +
> +	netif_carrier_off(ndev);
> +	netif_stop_queue(ndev);

[Severity: Medium]
Should netif_carrier_off() and netif_stop_queue() also move ahead of
register_netdev()?

The commit message says ndo_open() can run on another CPU while the rest
of probe() is still pending. If that happens here, the open path can bring
the link up before probe() reaches these two calls:

ql3xxx_open()
  ql_adapter_up()
    mod_timer(&qdev->adapter_timer, jiffies + HZ * 1);

ql3xxx_timer()
  queue_delayed_work(qdev->workqueue, &qdev->link_state_work, 0);

ql_link_state_machine_work()   /* case LS_DOWN, curr_link_state == LS_UP */
  ql_finish_auto_neg()
    qdev->port_link_state = LS_UP;
    netif_start_queue(qdev->ndev);
    netif_carrier_on(qdev->ndev);

When probe() resumes, it turns the carrier off and stops the queue again.

ql_finish_auto_neg() is the only place in the driver that calls
netif_carrier_on() and netif_start_queue(), and it runs only on the
LS_DOWN to LS_UP transition. Once port_link_state is LS_UP, the LS_UP case
of ql_link_state_machine_work() can only move back to LS_DOWN:

	case LS_UP:
		if (curr_link_state == LS_DOWN) {
			netif_info(qdev, link, qdev->ndev, "Link is down\n");
			qdev->port_link_state = LS_DOWN;
		}
		if (ql_link_down_detect(qdev))
			qdev->port_link_state = LS_DOWN;
		break;

Could the interface then stay carrier-off with TX stopped while the PHY
link is up, until the link flaps or the interface is taken down and up?

ql_adapter_initialize() already calls netif_carrier_off() on every open.
netif_carrier_off() also handles NETREG_UNINITIALIZED by only setting
__LINK_STATE_NOCARRIER. Given that, would it work to call both of these
before register_netdev(), alongside the workqueue and timer setup?

> +
>  	if (!cards_found) {
>  		pr_alert("%s\n", DRV_STRING);
>  		pr_alert("Driver name: %s, Version: %s\n",
> @@ -3879,6 +3883,8 @@ static int ql3xxx_probe(struct pci_dev *pdev,
>  	cards_found++;
>  	return 0;
>  
> +err_out_destroy_workqueue:
> +	destroy_workqueue(qdev->workqueue);

[Severity: High]
This isn't a bug introduced by this patch, but since this patch touches
the workqueue and timer lifetime, here is a related teardown problem.

link_state_work is never cancelled anywhere in qla3xxx.c, and
ql_link_state_machine_work() re-arms adapter_timer on every path:

	/* Restart timer on 2 second interval. */
	mod_timer(&qdev->adapter_timer, jiffies + HZ * 1);

Suppose ql3xxx_timer() has just queued link_state_work and ql3xxx_close()
then runs:

ql_adapter_down()
  timer_delete_sync(&qdev->adapter_timer);   /* timer not pending */

ql_link_state_machine_work()
  mod_timer(&qdev->adapter_timer, ...);      /* re-armed after close */

Can the timer and the work then keep re-arming each other every second on
a down adapter?

On unbind or rmmod, ql3xxx_remove() does this:

	unregister_netdev(ndev);
	ql_disable_interrupts(qdev);
	if (qdev->workqueue) {
		cancel_delayed_work(&qdev->reset_work);
		cancel_delayed_work(&qdev->tx_timeout_work);
		destroy_workqueue(qdev->workqueue);
		qdev->workqueue = NULL;
	}
	...
	free_netdev(ndev);

It never cancels link_state_work and never calls timer_shutdown_sync() on
adapter_timer. The drain in destroy_workqueue() can also run
link_state_work once more, which re-arms the timer.

Can ql3xxx_timer() then fire after free_netdev()? It would read the freed
qdev and pass a NULL or stale qdev->workqueue to queue_delayed_work().

>  err_out_iounmap:
>  	iounmap(qdev->mem_map_registers);
>  err_out_free_ndev:

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/CC87EAE3-A7E3-49C7-B04D-0FF426E1C58B%40stu.pku.edu.cn
