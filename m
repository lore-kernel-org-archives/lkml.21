Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796971912;
	b=IxYsJS6/P2jTw3KfN2Smn5texXOmR8Acoe5fwTgoyhYRt6Kqfxak+IwvKADJD6FYEotJ
	 8ww0yyKCUOog2bBc1ib2Mk9iJwJ9HOre3J1Pm+DMs1vHjEJ2fz1QFaZrRilEPI6iqncZH
	 0lFr3h0qGuRggsO8IxdisXyFT3l+7eJTodb71onOF2FYTQOO5J78AyFjCS8RvdkwOaMI4
	 Eyi9NWykxLFJsVd51SlDtfI9gKM5U0adtFvuVXw4iRPLnNBnyzVDTgxsNW4kRj57r8Wr0
	 3EAvVg3xk7WxLuCQLsu805VyOwMetsu4D3qzshlhVREqKxLpKpd3m24yrZT8xLp15MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796971912;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=BMnIv/c7R6exepX2fB/zaoOs1QTn9W0Kq7A6yUO1z70=;
	b=cuc7BZNwbn6Q6sBdpjQ2pYUvqb787f64mUocUViz82kiYBf2psBVAJ0Ei4PtnWUncawG
	 o79nFOJYN1l3F+zug1GNgrLW21Ab8XTT7MP8QpCQqNR3Mu+CVkGuk+gUNwNqDOg4YA1Fj
	 SufV7Grfs7stWb2/5lPm16irrPNXkGH2dDCsTkw5cmPhTidSTFL30pNVFO3uLcBQeMlo7
	 v67cSrhJd7BmKgTJrih3yie/wleu66UFhH8ZOwpqzE4uOEsIj7lcm8q4RWp7q++4sc+s9
	 GdtjZclFJGXchWPY1KMG1e4RKLCOrxlL0oEVckpTIWjDPwX+lUqRTeq35UrzF+yDJdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jx2Sp1mw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD8B3606A31D;
	Fri, 11 Dec 2026 06:51:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jx2Sp1mw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3EDA1F0092B;
	Fri, 11 Dec 2026 06:51:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796971912;
	bh=BMnIv/c7R6exepX2fB/zaoOs1QTn9W0Kq7A6yUO1z70=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=jx2Sp1mwFy29FfkmsmofpZ+0UMPsOKdB9VZmTsAyUs7bw3YklvdLlOVtu4h1ZQcuM
	 RKNC5kIGu9FOGQJRC/L8x7FQaz3OP0SwAjZKmf/U1Wedn6IpPfJb8KNUHdTjGigruo
	 EGF2fWkfKzQe5T1cJ1rkhN9zbCY9S79/Fr0fpcre32mJB755PtU3zlj70B91p551Bm
	 orA07JjVsgpmf14MaZVjka2iA/nT5BnjZwHTNguGwBWtRhNs6aY5RcBJxn1gQ8DSI0
	 UAzyYMjHhR2CeSHyG6pmmQ+4H5vKmn6Y83yKPei2hId6eVK5QPzyskC2Jhitxob+kA
	 iPWF1UDPQLkJw==
Subject: Re: [PATCH net v2 1/2] fsl/fman: Clean up the MAC when
 dpaa_eth_add_device() fails
From: netdev-bot+sashiko@kernel.org
To: yigejiang86@gmail.com
Cc: madalin.bucur@nxp.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 sean.anderson@linux.dev, amishin@t-argos.ru, linux@armlinux.org.uk,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Fri, 11 Dec 2026 06:51:51 +0000
Message-ID: <179697191129.3148.15688302731988076903@kernel.org>
In-Reply-To: <20261208-fman-mac-free-v2-1-64835ff26542@gmail.com>
References: <20261208-fman-mac-free-v2-1-64835ff26542@gmail.com>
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

Critical: 0 · High: 0 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new probe error path in mac_probe() (label
  _return_mac_free, drivers/net/ethernet/freescale/fman/mac.c:315-316)…
- [Medium] The new _return_mac_free path in mac_probe()
  (drivers/net/ethernet/freescale/fman/mac.c:315-316) calls…

--

fsl/fman: Clean up the MAC when dpaa_eth_add_device() fails

This patch adds a free op to struct mac_device and points it at
memac_free(), dtsec_free() or tgec_free(). mac_probe() calls it from a
new _return_mac_free label when dpaa_eth_add_device() fails. That path
then falls through to drop the FMan and port device references.

[ ... ]

> diff --git a/drivers/net/ethernet/freescale/fman/mac.c b/drivers/net/ethernet/freescale/fman/mac.c
> index 29c2fa2be8378..6421e1bb554fd 100644
> --- a/drivers/net/ethernet/freescale/fman/mac.c
> +++ b/drivers/net/ethernet/freescale/fman/mac.c
> @@ -307,10 +307,13 @@ static int mac_probe(struct platform_device *_of_dev)
>  		dev_err(dev, "failed to add Ethernet platform device for MAC %d\n",
>  			priv->cell_index);
>  		priv->eth_dev = NULL;
> +		goto _return_mac_free;
>  	}
>  
>  	return err;
>  
> +_return_mac_free:
> +	mac_dev->free(mac_dev->fman_mac);

[Severity: Medium]

Does this fully undo what init() set up? The commit message says "init()
unmasks the MAC exceptions and registers the MAC interrupt handlers".
However, memac_free(), dtsec_free() and tgec_free() only call
free_init_resources(), and that only unregisters the handlers:

drivers/net/ethernet/freescale/fman/fman_memac.c:free_init_resources() {
	fman_unregister_intr(memac->fm, FMAN_MOD_MAC, memac->mac_id,
			     FMAN_INTR_TYPE_ERR);

	fman_unregister_intr(memac->fm, FMAN_MOD_MAC, memac->mac_id,
			     FMAN_INTR_TYPE_NORMAL);
    ...
}

The exception mask written by init() stays set. The dTSEC init() does
this:

	iowrite32be(exception_mask, &regs->imask);

The TGEC init() does this:

	iowrite32be(ioread32be(&regs->imask) | exception_mask, &regs->imask);

The mEMAC init() does the same through set_exception(regs, exceptions,
true).

IEVENT is only acknowledged by the MAC ISRs: dtsec_isr(),
memac_exception(), memac_err_exception() and tgec_err_exception(). Once
isr_cb is NULL, call_mac_isr() returns IRQ_NONE without touching the MAC:

static inline irqreturn_t call_mac_isr(struct fman *fman, u8 id)
{
	if (fman->intr_mng[id].isr_cb) {
		fman->intr_mng[id].isr_cb(fman->intr_mng[id].src_handle);

		return IRQ_HANDLED;
	}

	return IRQ_NONE;
}

fman_irq() and fman_err_irq() read fm_npi/fm_epi but never clear them.

Suppose this MAC raises an exception after the failed probe. Would the
event stay pending, so the shared FMan IRQ keeps firing and returning
IRQ_NONE? This assumes the FPM pending bits reflect IEVENT & IMASK at
level.

If so, the spurious IRQ detector could disable the FMan interrupt line.
Exception reporting would then stop for the other MACs, ports and
QMI/DMA modules on that FMan.

Should this path also clear IMASK (and tmr_pemask for dTSEC) and
acknowledge IEVENT before the handlers are unregistered?

[Severity: Medium]

Can a handler already running on another CPU still be using the
fman_mac when this frees it?

mac_dev->free() ends up in fman_unregister_intr(), which does two plain
stores with no lock and no synchronize_irq():

	fman->intr_mng[event].isr_cb = NULL;
	fman->intr_mng[event].src_handle = NULL;

memac_free() then frees the object right away (dtsec_free() and
tgec_free() do the same):

	kfree(memac->memac_drv_param);
	kfree(memac);

After mac_probe() returns, devres also unmaps the registers and frees
mac_dev.

call_mac_isr() can run from fman_irq()/fman_err_irq() on any CPU. It
reads isr_cb twice and src_handle once, all with plain loads. The
exceptions are still unmasked, so could this interleaving happen?

CPU0                               CPU1
                                   fman_irq()
                                     call_mac_isr()
                                       memac_exception(memac)
mac_probe()
  mac_dev->free()
    fman_unregister_intr()
    kfree(memac)
                                         uses memac->regs,
                                         memac->exception_cb,
                                         memac->dev_id

Depending on timing, CPU1 could:

- use the freed fman_mac, and then the unmapped registers and the freed
  mac_dev passed to mac_exception()
- see isr_cb as non-NULL in the check and NULL on the reload, then call
  through a NULL pointer
- call the handler with src_handle set to NULL

For this to happen, an exception from this MAC (for example an ECC
error) has to be serviced on another CPU during the error path.

The commit message says this patch fixes the stale handler use-after-free
on this path. Would it make sense to do the following before freeing?

- mask the exceptions
- make the unregister visible to call_mac_isr(), using READ_ONCE()/
  WRITE_ONCE() or a lock shared with call_mac_isr()
- call synchronize_irq() on the FMan IRQs

The follow-up patch "fsl/fman: Free the MAC in mac_remove()" frees the
MAC the same way in mac_remove(), without synchronization, so the series
doesn't seem to address this either.

>  _return_dev_arr_put:
>  	/* mac_dev is kzalloc'ed */
>  	for (i = 0; i < PORT_NUM; i++)

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208-fman-mac-free-v2-0-a547990b9607%40gmail.com
