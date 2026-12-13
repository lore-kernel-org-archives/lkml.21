Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797155250;
	b=IZDb6t/G+GOY5OHHUnhZp+E3d4UzGNLmpcIUWciwuAmxv7cCBKHLeMrepUqtpiWra3Gg
	 M/i99nQybUwfp8tAQplxtvqsdHT9QVoeMNdocMRAe9jzi2qqR90YqsG7TRYAv73TkUWr5
	 LJHylJ5aRgB8SZptn5YqR8JlRjJLJhT9Z3uW7a/sDgYSAbV9K702hZ8YMGnhIEiulR3he
	 n97nEZqxJ+LtUna/9eCQkk5SdvntTjUuYO+IjU6ak2P4pBe/S66IFQQicJM8bwrdGLPFs
	 IPGB0/INR0yaFI8IzEW2tMOYAEZlbFK8cBzNljAalX8+vyKgKwR8hlfsoYQinNl/jyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797155250;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=77pzvoc9HrJcum97nw6KHn0Zi17RUl9kL1hSwQsqSj4=;
	b=CCt7l5HYQaL2IMTkbdDEE9bcTNA7DNz7OtfzIcNqJ5KiHpNqIzRhWJR8/iyfuafOPIGC
	 cjITEs2JOJ7fPlxjDgWFjqvCUSLlu8SRHz2yJQvCEDF3D6rz8dMt2Um15CNKh6HSOa+kn
	 CiLgS1/r+Z36a+cG9BA+wLk55Zc3wdJio7b0M/0wQhyum4zG0j9tWou8Fg+zFTmg4Ay3o
	 m8goLl6bfPKGVW6ajWlVBEIcYGM+bMu03ABGxsb2IoJqsyz1/jq8Ajr3n8rqYFQfx3sRB
	 Dhu4nUEhcEaRC3yLQr9Dd1XKVVMUxXwTynnQg2vLans2kQ8gSwaHJvpB4e42srtP6CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iiuh7mQ7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04F2B606A68E;
	Sun, 13 Dec 2026 09:47:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iiuh7mQ7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 087CC1F01562;
	Sun, 13 Dec 2026 09:47:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797155249;
	bh=77pzvoc9HrJcum97nw6KHn0Zi17RUl9kL1hSwQsqSj4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Iiuh7mQ7SX2FbCpEbIT4MxFEPKJDCDrnVt6Bv1HZPAp8xcJP1IX+eSqIdDWmKDJbz
	 bRq9lo/o1/jgRfLp/EDjAzsbkXOEMoHguM+th/k3uDMN1R5TbL7DD39OWvtMJskTSo
	 i351iWM2B4DIlk7ywpedMADjz5kEIWW3lB6TzU819xwtJYf+5imrWNgCy5pNZ9i+qj
	 Bnkj7jcDUe0Z9IQQvb0A5FhPSiCfRcAiNs0tfr7fTrif0R2Q0/uhWCCypvwSki8YRy
	 bm8k14G4Vf2BJSQ1X0M53rS7F/e9HNcUXWNPkvZIGdS+6op2CRQbvessDx5ZEpueNE
	 rF3VgzfIv9AxA==
Subject: Re: [PATCH net-next 3/5] bnge: keep NQs across open and close
From: netdev-bot+sashiko@kernel.org
To: vikas.gupta@broadcom.com
Cc: davem@davemloft.net, edumazet@google.com, kuba@kernel.org,
 pabeni@redhat.com, andrew+netdev@lunn.ch, horms@kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 bhargava.marreddy@broadcom.com, rahul-rg.gupta@broadcom.com,
 vsrama-krishna.nemani@broadcom.com, rajashekar.hudumula@broadcom.com,
 dharmender.garg@broadcom.com, ajit.khaparde@broadcom.com
Date: Sun, 13 Dec 2026 09:47:28 +0000
Message-ID: <179715524858.3136.17904768301143393923@kernel.org>
In-Reply-To: <20261212085541.500764-4-vikas.gupta@broadcom.com>
References: <20261212085541.500764-4-vikas.gupta@broadcom.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] This patch renames every bnge IRQ shown in /proc/interrupts, and
  the commit message never says that existing names change.
- [Low] The new comment above bnge_nq_request_irq() in
  drivers/net/ethernet/broadcom/bnge/bnge_netdev.c (line 2595) says "Its…

--

bnge: keep NQs across open and close

This patch creates the NQ structures once at probe and frees them at
remove, instead of on every open/close cycle. It adds struct bnge_dev_mem
so that all ring memory for a layout is built before it is published into
struct bnge_net, and it gives every NQ a fixed size of 4096 entries. Data
NQ IRQs are now requested at open and freed at close, each with its NQ as
dev_id, and the IRQs get new names.

> diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c b/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c
> index 264f29a0ce059..9845b294a53b7 100644
> --- a/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c
> +++ b/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c

[ ... ]

> @@ -2709,68 +2555,73 @@ static void bnge_nq0_seed_cpu_rmap(struct bnge_net *bn)

[ ... ]

> +/* Register the handler of @bnq on the IRQ reserved for it. The NQ is its own
> + * dev_id. Its structure exists and its NAPI context is added before this runs.
> + */

[Severity: Low]
Is the second sentence of this comment true for NQ0?

NQ0 reaches this function at probe:

bnge_netdev_alloc()->bnge_nq0_init()->bnge_nq_request_irq(bn, bn->nq0)

The only place any NQ gets a NAPI instance, NQ0 included, is the
netif_napi_add_config_locked() loop in bnge_init_napi(). That loop runs
only at open, and bnge_del_napi() removes the NAPI again at close. So the
NQ0 handler is registered before NQ0 has a NAPI context, and NQ0 has no
NAPI context while the interface is down.

This is safe today only because bnge_nq0_msix() checks the state bit
before it reaches napi_schedule():

	if (test_bit(BNGE_STATE_NQ0_NAPI, &bn->state))
		return bnge_msix(irq, dev_instance);

Could the comment say that NQ0 is the exception and that
BNGE_STATE_NQ0_NAPI is what protects it? The final patch of the series
still has the same comment.

>  static int bnge_nq_request_irq(struct bnge_net *bn, struct bnge_nq_info *bnq)
>  {
>  	int map_idx = bnq->nq_ring.ring_struct.map_idx;
>  	struct bnge_dev *bd = bn->bd;
> +	irq_handler_t handler;
>  	struct bnge_irq *irq;
>  	int rc;
>  
>  	irq = &bd->irq_tbl[map_idx];
> -
> -	rc = request_irq(irq->vector, irq->handler, 0, irq->name, bnq);
> -	if (rc)
> +	handler = bnq == bn->nq0 ? bnge_nq0_msix : bnge_msix;
> +	bnge_irq_set_nq_name(bd, irq, bnq->index);
> +	rc = request_irq(irq->vector, handler, 0, irq->name, bnq);

[ ... ]

> diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_resc.c b/drivers/net/ethernet/broadcom/bnge/bnge_resc.c
> index 48863fad0662a..f3bcb4c7e906d 100644
> --- a/drivers/net/ethernet/broadcom/bnge/bnge_resc.c
> +++ b/drivers/net/ethernet/broadcom/bnge/bnge_resc.c

[ ... ]

> @@ -367,6 +389,31 @@ int bnge_alloc_irqs(struct bnge_dev *bd)

[ ... ]

> +/* Name shown in /proc/interrupts for NQ @nq_id. Data NQs are requested at
> + * open and carry the netdev name. NQ0 is requested at probe, before the
> + * netdev has a name, so the PCI name tells the functions apart.
> + */
> +void bnge_irq_set_nq_name(struct bnge_dev *bd, struct bnge_irq *irq, int nq_id)
> +{
> +	if (!nq_id)
> +		snprintf(irq->name, sizeof(irq->name), "bnge-%s-nq0",
> +			 pci_name(bd->pdev));
> +	else
> +		snprintf(irq->name, sizeof(irq->name), "%s-%d",
> +			 bd->netdev->name, nq_id);
> +}

[Severity: Low]
Is renaming every bnge IRQ meant to be part of this patch?

Before this patch, bnge_setup_msix() in bnge_netdev.c named the data
vectors like this, with attr set to "TxRx", "rx" or "tx":

	snprintf(bd->irq_tbl[map_idx].name, len, "%s-%s-%d", dev->name,
		 attr, i);

bnge_nq0_init() named NQ0 "%s-nq0" from pci_name(). With
bnge_irq_set_nq_name(), the data vectors become "<ifname>-<n>" and NQ0
becomes "bnge-<pci>-nq0".

The commit message says:

  "Data IRQs are named <ifname>-<id> when they are requested at open. NQ0
  is requested at probe, before the netdev has a name, so it is named
  bnge-<pci>-nq0."

It gives only the new names. It doesn't say the old names go away, why
the TxRx/rx/tx role tag was dropped, or why NQ0 gained the "bnge-" prefix.

The probe-time reason only explains why NQ0 uses the PCI name, which it
already did. The data IRQs were already named at open.

Scripts that match on "<ifname>-TxRx-" would quietly stop matching. In
non-shared mode the name also no longer shows whether a vector serves RX
or TX.

Could the rename be split into its own patch, or at least be described in
the commit message? The final patch of the series still uses these names.

>  void bnge_free_irqs(struct bnge_dev *bd)
>  {
>  	pci_free_irq_vectors(bd->pdev);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261212085541.500764-1-vikas.gupta%40broadcom.com
