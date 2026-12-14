Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238808;
	b=RKgt9mKvlUdnBpFukK8bcIDSqHArwMLeBGsGWxv+nLtDtx/KssnxIdphSjzV9d+rp87r
	 awOaXUyHdvv5AtddIHqseJNttrl5sqSqI59y0EgQk1ZnlDSrPG6jLINQDnj54kAJ8Rmlu
	 YC78fWIL2OSzevqAMhx7kUcPNLKyBlILR6pYbQ03G/YOxEZdsZKRWaEOQNY6PBhPxwq2y
	 I0GDhQJ4cKtYxCnPkvNjVrbs5BJp77KICAacMy/5BpmV8mNs34R4ABOa82ctahSvAz2js
	 Vil5qxn6SF7Hw2f7Ug54mXetKZdkb508yY7Y51hNwQDKqmmHSPbno+BlyFlzNRoWWXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238808;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=FFfwCRK1sThQeJmhUvwNo+bBMf9YPO2nbfYNre6VRr8=;
	b=scFwwflSP2VaUu7IcfWlZk3G3Gcf2lSOzkLO0jahZxZ6CwN/nagauLEIWJUVKVVN33xH
	 CpnJzWIqwkO/sswjnrg9J/qB47lYNeJYWiQD4F+fFibFzyO8WZAP7+7RGUgyElkiwrthG
	 CMGl7cZVjy+IcBo6hpYoBYidu/srT2dmAdY6uvGXnxDk9JJYPej9NLhzPqCKGk0BRxJhG
	 sbR3cavmiC9/Pfg7SPDC6OvUmnoV7fLrmXtWbe7Wk9Xv5yq3cbG8SaEQ4LyygR9H0CN9F
	 Kckt/CD5MWTQt4JOG+hMCbHdnUzV4FJO5eh9Boskos8G7Q4C5StZ15UT6l16A2w3sew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OigLj21g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CB09606A31D;
	Mon, 14 Dec 2026 09:00:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OigLj21g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FC7D1F00936;
	Mon, 14 Dec 2026 09:00:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797238808;
	bh=FFfwCRK1sThQeJmhUvwNo+bBMf9YPO2nbfYNre6VRr8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=OigLj21gwfJBmu5TDsLu8Z8rGn0S9IHGYa+B/AMLJlRXgvbOOV1rF9lCEwZKM8WoE
	 3dRnQYNtfpTDBCsModEmTHH30HmQDyVaUk34RPIfuWkka1xR4Xk5egZFL79Ugq5OjK
	 jmnPdCdU5oH4CX/eZ9CkIMoKrwlHuoS1QxpyGlVchDwMyCIQZxctmbY+gBrEJNj20o
	 ylkHcWlj/0vBEBPHDaNXq/SaPS5/b27XwFU2ZnCeSmklGWVvFM2FeSotKlNgHBrygU
	 glhvVX0/cko8R8tN+Tr6zp1troJRI0YDhfwa58rM8I0rFZnC2MPs20jneZxYrJjNDL
	 m3OVKUmXHuolA==
Subject:
 Re: [PATCH net] net: dsa: ar9331: free parent IRQ before removing IRQ domain
From: netdev-bot+sashiko@kernel.org
To: yuanfuxie@stu.pku.edu.cn
Cc: andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 kees+treewide@kernel.org, vivien.didelot@gmail.com, o.rempel@pengutronix.de
Date: Mon, 14 Dec 2026 09:00:07 +0000
Message-ID: <179723880702.3136.6502142625212160064@kernel.org>
In-Reply-To: <20261210080153.4191709-1-yuanfuxie@stu.pku.edu.cn>
References: <20261210080153.4191709-1-yuanfuxie@stu.pku.edu.cn>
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

- [High] The patch fixes the handler-side use of the freed irq_domain but
  leaves the same freed object reachable through a different path, and…
- [Low] In ar9331_sw_remove() the patch replaces
  cancel_delayed_work_sync() with disable_delayed_work_sync().

--

net: dsa: ar9331: free parent IRQ before removing IRQ domain

This patch creates the IRQ domain before requesting the parent interrupt,
and stores the parent IRQ in priv->irq. Both teardown paths now free the
parent IRQ with devm_free_irq() before irq_domain_remove(). In
ar9331_sw_remove(), dsa_unregister_switch() now runs first and the MIB
work is quiesced with disable_delayed_work_sync().

> diff --git a/drivers/net/dsa/qca/ar9331.c b/drivers/net/dsa/qca/ar9331.c
> index 0222cba5b3670..93028d91b02eb 100644
> --- a/drivers/net/dsa/qca/ar9331.c
> +++ b/drivers/net/dsa/qca/ar9331.c

[ ... ]

> @@ -830,6 +825,16 @@ static int ar9331_sw_irq_init(struct ar9331_sw_priv *priv)
>  
>  	irq_set_parent(irq_create_mapping(priv->irqdomain, 0), irq);
>  
> +	ret = devm_request_threaded_irq(dev, irq, NULL, ar9331_sw_irq,
> +					IRQF_ONESHOT, AR9331_SW_NAME, priv);
> +	if (ret) {
> +		dev_err(dev, "unable to request irq: %d\n", ret);
> +		irq_domain_remove(priv->irqdomain);

[Severity: High]
Does this leak the virq mapping for hwirq 0 and leave its irq_desc
pointing at the freed domain?

irq_create_mapping(priv->irqdomain, 0) above allocates an irq_desc.
ar9331_sw_irq_map() then sets chip_data to priv and chip to
&ar9331_sw_irq_chip. Nothing calls irq_dispose_mapping() before
irq_domain_remove(), so ar9331_sw_irq_unmap() is never reached.

The domain is linear with size 1, so hwirq 0 lives in revmap[] and not in
revmap_tree. That means this check in irq_domain_remove() stays silent:

    WARN_ON(!radix_tree_empty(&domain->revmap_tree));

and irq_domain_free() still kfree's the domain. The kernel-doc of
irq_domain_remove() says the caller must dispose of all mappings before
calling it.

The leaked desc keeps three stale pointers: irq_data.domain points at the
freed domain, chip_data at the devm-freed priv, and chip into module data.
With CONFIG_GENERIC_IRQ_DEBUGFS, a read of
/sys/kernel/debug/irq/irqs/<virq> goes through:

irq_debug_show()->irq_debug_show_data()

That reads data->domain->name and data->domain->ops->debug_show from the
freed domain. It also calls through ops->debug_show when that pointer is
non-NULL. irq_debug_show_chip() reads chip->name as well.

Before this patch, a devm_request_threaded_irq() failure returned before
any domain or mapping existed, so this error branch is new.

The same pattern shows up in two other places:

- the err_remove_irq rollback in ar9331_sw_probe(), which can be hit
  repeatedly when dsa_register_switch() returns -EPROBE_DEFER
- the reordered ar9331_sw_remove()

Each of these leaks one irq_desc.

Would calling irq_dispose_mapping(irq_find_mapping(priv->irqdomain, 0))
before each irq_domain_remove() fix this? Where a parent IRQ was
requested, the call would go after it is freed.

> +		return ret;
> +	}
> +
> +	priv->irq = irq;
> +
>  	return 0;
>  }

[ ... ]

> @@ -1096,14 +1102,16 @@ static void ar9331_sw_remove(struct mdio_device *mdiodev)
>  	if (!priv)
>  		return;
>  
> +	dsa_unregister_switch(&priv->ds);
> +
>  	for (i = 0; i < ARRAY_SIZE(priv->port); i++) {
>  		struct ar9331_sw_port *port = &priv->port[i];
>  
> -		cancel_delayed_work_sync(&port->mib_read);
> +		disable_delayed_work_sync(&port->mib_read);

[Severity: Low]
Is disable_delayed_work_sync() needed here?

It was added in v6.10 by commit 86898fa6b8cd ("workqueue: Implement
disable/enable for (delayed) work items"). The Fixes: tag points at
ec6698c272de, which is from v5.7. Stable backports to 6.6, 6.1, 5.15 and
5.10 would not build.

With dsa_unregister_switch() now running first, the only way mib_read can
be re-armed is the self-requeue in ar9331_do_stats_poll().
cancel_delayed_work_sync() already handles that case.

ar9331_sw_phylink_mac_link_up() does:

    schedule_delayed_work(&priv->port[port].mib_read, 0);

but it cannot run once dsa_unregister_switch() has torn down phylink.

Would keeping cancel_delayed_work_sync() fix the same bug and still
backport cleanly?

Also, moving dsa_unregister_switch() first closes a separate, older race.
In the old order, link_up could re-arm the work after the cancel loop and
before the unregister. The commit message doesn't mention this. Could it
be noted there?

>  	}
>  
> +	devm_free_irq(priv->dev, priv->irq, priv);
>  	irq_domain_remove(priv->irqdomain);
> -	dsa_unregister_switch(&priv->ds);
>  
>  	reset_control_assert(priv->sw_reset);
>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210080153.4191709-1-yuanfuxie%40stu.pku.edu.cn
