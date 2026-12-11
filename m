Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796971914;
	b=tXnyFIcsZQdr51FKjmXXXqU3KUCZ/zBq/4nn8Zf5PzKA0bv+K6nUhBldpdpD66MdH8Je
	 H0lYXoXSg0WnGdNHcmQxKkcq+FglfuHAxgcBctcNYCBNyzPMSiTzYl/SyUfymf4ro5UjH
	 KGdSIvMBfLg6VVJIRJL6UNX9VQUl+jxu8HDo6xspZ/JQLwGLstbx1G1yvyBe137wmlGFx
	 Wm7nKLL70va4KQT7fkdcl1DVz7cITAFjEvYx50J/X/++9ru+W9SpqcI/GkcaHAEPhXpqX
	 ZC2+Yc3btSNnydljMchXqhnndvaH7g/W4wEQkw7hkpbhUHFPdTCP2ysOUYpEONwcMmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796971914;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=uMorPuESXrW65Hf2Z/WwUgQAlmbQWWid8Ualk7l/g7E=;
	b=FBP4O5x00zH6WN0ELgQDRlT6rSdyU3i6Hz+5c+z4XFauaIBRNuEqkhTzTZ6U+cgJYCuP
	 xp+Zi2xPVZF9nuXcBMfZyOoqY/lV3gkEhlMeTE5Octa1aCjGwmXQmOrPob8AUtmxFcZif
	 ljpem7Z2r+lov+86DvI7nqwcRzeSAPS+Ivk/StiUsF5ok09CaPf3xfuLbfazO1u8S0kPt
	 vH/SQJl6GvvX7b+XSg3zWadby64w2EObtRUKTfucUYOokCv7bJobZ3ijw7ImNr6ILmLAn
	 1cVUWfN7QLStxgH+/47bLqBR7ySd5iSZtnjq9uYd0aIRdoYk0YoMOUvzDZaGqP5SUMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="iD5N/Rw1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DAA7606A336;
	Fri, 11 Dec 2026 06:51:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iD5N/Rw1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D1C91F0092B;
	Fri, 11 Dec 2026 06:51:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796971913;
	bh=uMorPuESXrW65Hf2Z/WwUgQAlmbQWWid8Ualk7l/g7E=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=iD5N/Rw15hW51BJwyVbyb3y22fxZ4C6odlJ669AgBGTTcz/9ZVkQQmvukSh3d2ApA
	 kMyyHbzruN4XwdGy0uxr8nwkO4NUsvh6W1Rq4rnk9Gwu9993a9Imb/GGYkyQ/atIFr
	 1hRUQxdtVh7CuAiwA5I3JiiMLsGp4/8mGaOwJg6iKnAssy6Gr3RESDHDdT+FkOwjrM
	 r+KlZJosPVNoDali04NuKbp3N68MtTsPtt9nANRDBYyYDeQ60r6mS05hWd0op0EkwC
	 3WhAFylgZ4mudIqp0LhSO3NqpUZiy343qmRDDfmNPA6Qtx8a2wiHdNF2CPDHjT8MRm
	 hdOn265dkT/Gg==
Subject: Re: [PATCH net v2 2/2] fsl/fman: Free the MAC in mac_remove()
From: netdev-bot+sashiko@kernel.org
To: yigejiang86@gmail.com
Cc: madalin.bucur@nxp.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 sean.anderson@linux.dev, amishin@t-argos.ru, linux@armlinux.org.uk,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Fri, 11 Dec 2026 06:51:52 +0000
Message-ID: <179697191264.3148.17160563367931760460@kernel.org>
In-Reply-To: <20261208-fman-mac-free-v2-2-a547990b9607@gmail.com>
References: <20261208-fman-mac-free-v2-2-a547990b9607@gmail.com>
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

Critical: 0 · High: 1 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] This patch has mac_remove() call mac_dev->free(): memac_free(),
  dtsec_free() or tgec_free().
- [Medium] The commit message says the new mac_dev->free() call in
  mac_remove() makes removal 'undo mac_probe() in reverse order'.

--

fsl/fman: Free the MAC in mac_remove()

This commit makes mac_remove() call mac_dev->free() after it unregisters
the Ethernet platform device. It also moves the put_device() calls on the
FMan and FMan port devices to the end. The goal is to stop stale MAC
interrupt handlers from using unmapped registers and the freed mac_dev
after the MAC device is unbound.

> diff --git a/drivers/net/ethernet/freescale/fman/mac.c b/drivers/net/ethernet/freescale/fman/mac.c
> index 6421e1bb554fd..1d3d30ab28587 100644
> --- a/drivers/net/ethernet/freescale/fman/mac.c
> +++ b/drivers/net/ethernet/freescale/fman/mac.c
> @@ -330,11 +330,12 @@ static void mac_remove(struct platform_device *pdev)
>  	struct mac_device *mac_dev = platform_get_drvdata(pdev);
>  	int		   i;
>  
> +	platform_device_unregister(mac_dev->priv->eth_dev);
> +	mac_dev->free(mac_dev->fman_mac);

[Severity: High]
Can a MAC interrupt handler that is already running on another CPU still
use the fman_mac after it is freed here?

memac_free(), dtsec_free() and tgec_free() all call
free_init_resources(), which calls fman_unregister_intr(). They then
kfree() the fman_mac. fman_unregister_intr() does only plain stores:

drivers/net/ethernet/freescale/fman/fman.c:fman_unregister_intr() {
    ...
	fman->intr_mng[event].isr_cb = NULL;
	fman->intr_mng[event].src_handle = NULL;
}

It takes no lock, uses no RCU and calls no synchronize_irq().

On the reader side, fman_irq() and fman_err_irq() run in hardirq context
and get here without taking any lock:

drivers/net/ethernet/freescale/fman/fman.c:call_mac_isr() {
	if (fman->intr_mng[id].isr_cb) {
		fman->intr_mng[id].isr_cb(fman->intr_mng[id].src_handle);
    ...
}

Consider this sequence:

CPU0                                  CPU1
fman_irq()
  call_mac_isr()
    memac_exception(memac)            sysfs unbind
                                        mac_remove()
                                          mac_dev->free()
                                            fman_unregister_intr()
                                            kfree(memac)
      uses memac->regs
                                        devres iounmaps vaddr and
                                        frees mac_dev
      ioread32be()/iowrite32be()
      on regs
      memac->exception_cb(
          memac->dev_id, ...)

Wouldn't CPU0 then touch the freed memac, the unmapped registers and the
freed mac_dev?

call_mac_isr() also loads isr_cb and src_handle separately. With other
timing, could it call through a NULL isr_cb, or pass a NULL src_handle?

The commit message says the patch fixes a stale handler using the
unmapped registers and the freed mac_dev after unbind. That still seems
possible whenever a handler is running at the time of the unbind.

The probe error path added by the previous patch in the series,
"fsl/fman: Clean up the MAC when dpaa_eth_add_device() fails", appears
to have the same gap.

Could the code wait for running handlers after the unregister? Two
options would be synchronize_irq() on the FMan irq and err_irq inside
fman_unregister_intr(), or a lock or RCU around the intr_mng dispatch.
The MAC's imask would need to be masked first, while the registers are
still mapped.

[Severity: Medium]
Once the handlers are gone, are the MAC interrupt sources still unmasked
in hardware?

The commit message says removal now "undoes mac_probe() in reverse
order". However, init() also sets the MAC's own interrupt mask, and the
free ops do not undo that. For mEMAC:

drivers/net/ethernet/freescale/fman/fman_memac.c:init() {
    ...
	/* clear all pending events and set-up interrupts */
	iowrite32be(0xffffffff, &regs->ievent);
	set_exception(regs, exceptions, true);
    ...
}

dTSEC and TGEC set imask the same way. The TGEC defaults in
tgec_config() include TGEC_IMASK_REM_FAULT and TGEC_IMASK_LOC_FAULT.

In all three MAC drivers, free_init_resources() only calls
fman_unregister_intr() and frees the hash tables. Nothing writes
regs->imask or regs->ievent. After mac_remove() returns, devres unmaps
the registers, so nothing can mask the source later either.

The MAC ISR is the only code that acknowledges MAC events, and it has
just been unregistered.

Suppose an enabled event latches after unbind, for example a TGEC local
fault after the cable is pulled on the unbound port. call_mac_isr() then
sees a NULL isr_cb and returns IRQ_NONE, and the source is never
cleared.

If the FMan interrupt stays asserted until the MAC source is cleared,
could genirq end up disabling the shared FMan IRQ as "nobody cared"?
The other MACs and QMI on that FMan would then lose their exception and
error interrupts.

Would it be better to mask imask and clear ievent while the registers
are still mapped, before unregistering the callbacks and freeing
fman_mac?

>  
>  	for (i = 0; i < PORT_NUM; i++)
>  		put_device(mac_dev->fman_port_devs[i]);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208-fman-mac-free-v2-0-a547990b9607%40gmail.com
