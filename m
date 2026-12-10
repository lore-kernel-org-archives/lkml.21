Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914056;
	b=f9fZmyJvpYNRAx+RbRMBbVe0C1qVFI8A4nTSOu+hsMlkaqO5WWN0SBQ4BX5qSIYEhJdh
	 89VsZi8t2xCPpIXjsKaso+x8OsazSd3sybfigfk6dh3FcS2q4fwaQOK/3W064B7aVx48e
	 V8qxIMXUAYXPdx/Jas4wi8NSvH1pFIrkRA2SSHCeINfUQprtYbm+6Ra2W7ji2/AQDf/4R
	 0F8KXStEjPlA+OiXRf1s3Bt9MTj9Ee22JALK6wDOzBVgCmBWX3Cyn/odPr85WB/crAcgR
	 uEG1a40thX3a4p6XWvE1MnfnJbAcVxHcOOrBymKMUvEFQmWxjvm+wuT8FPPfsQfUJ4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914056;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=19nmua7a4OfOlWFKvsAohIDpH/KxIhpbk6exXibNgzs=;
	b=KEJPo32+KDdz1dmvzc+UBgPVQAlhOD1rl+P8IeZeCeSGHB+/KfNK4PBtZ/y/BXp5R5Cl
	 XTiHKm/vl0Rv+OSXohu56g3CX9hj0xx23SabEEHrFAYfIzoTnxvRiy8RRQhl5osgDxrGX
	 7OAq9C0phEbd4rMuXJcWPcI4uBqAfD61rPNCBx3O2R64De3S/ERszbG4lpW3HObnyMLDv
	 uxRachn2FQ2FqzWL4c01DbjjwQj2CzrfaBhr4xTG0KIbhVrTw6ftA71wU67rSZke/sr63
	 IJsASlIpsFozv76znmoXP4Eq6e+95FFYYQHIpvvaVyX9y2fwmE+uvTD8TFytx2k+w6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CtvU2fKX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 829D1606A33F;
	Thu, 10 Dec 2026 14:47:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CtvU2fKX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A03581F00A04;
	Thu, 10 Dec 2026 14:47:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796914056;
	bh=19nmua7a4OfOlWFKvsAohIDpH/KxIhpbk6exXibNgzs=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=CtvU2fKX4I2+YD1/EeTxG1ClFvecKppa3nlJ1xmvXWsb9hhv/OwvGYIs8l7LLKlky
	 Ye27JRM9pmD5qZvzuTX/8/+hWlkEJi3wxEjcNj3ZSuhlbhFgS/bTH4PUaNjh4rdOFr
	 YLLqn5/rNPsJ7wRAkJTpweChJh7Hfq228PP7b6ED/rTkImOauWUF/W/d/ckVNT2VIv
	 zykEN2YKUsfjkXo3AUW2u9jqO/mfZx4faZmCw3v6YRUYHBB4Vwi8ZDf0SZMwD1coRo
	 u1bmBCP6Rit/UiumEjSXryfuKnsXWXG6X9hAB1oy4Wd3DSYy3bcoI/L+GLOI7vfZ4B
	 vhVYdKOyHD3UA==
From: Thomas Gleixner <tglx@kernel.org>
To: Alex Elder <elder@riscstar.com>, radu@rendec.net, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org
Cc: Daniel Thompson <daniel@riscstar.com>, p.zabel@pengutronix.de,
 mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
 danielt@kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] irqchip: introduce TC9564 SoC MSIGEN support
In-Reply-To: <20261209202354.2239914-3-elder@riscstar.com>
References: <20261209202354.2239914-1-elder@riscstar.com>
 <20261209202354.2239914-3-elder@riscstar.com>
Date: Thu, 10 Dec 2026 15:47:33 +0100
Message-ID: <87bj6ti456.ffs@fw13>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Wed, Dec 09 2026 at 14:23, Alex Elder wrote:

> +static void tc9564_msigen_irq_handler(struct irq_desc *desc)
> +{
> +	struct irq_domain *irq_domain = irq_desc_get_handler_data(desc);
> +	struct irq_chip *chip = irq_desc_get_chip(desc);
> +	struct irq_chip_generic *gc;
> +	unsigned long status;
> +	unsigned long hwirq;
> +
> +	gc = irq_get_domain_generic_chip(irq_domain, 0);
> +
> +	guard_chained_irq(chip, desc);
> +
> +	status = irq_reg_readl(gc, MSIGEN_INT_STS_OFFSET);
> +	for_each_set_bit(hwirq, &status, MSIGEN_HWIRQ_COUNT)
> +		generic_handle_demux_domain_irq(irq_domain, hwirq);
> +
> +	/*
> +	 * Unmask the MSI vector.  If any interrupts are still asserted
> +	 * then this will cause the MSI to be regenerated.
> +	 */
> +	irq_reg_writel(gc, MSI_MASK_VALUE, MSIGEN_MSI_MASK_CLR_OFFSET);

This unmask comment is confusing vs. actual mask()/unmask(). That's more
an EOI to the MSIGEN hardware, no?

> +
> +static void tc9564_msigen_irq_domain_exit(struct irq_domain *irq_domain)
> +{
> +	struct tc9564_msigen *msigen = irq_domain->host_data;
> +	unsigned int irq = msigen->irq;
> +
> +	irq_set_chained_handler_and_data(irq, NULL, NULL);
> +	synchronize_irq(irq);

This synchronize_irq() is a NOOP and therefore wishful thinking.

  1) chained handlers do not modify IRQD_INPROGRESS

  2) The irq_get_chip_state() callback is only valid for SGI/PPI
     interrupts but not for LPIs and PCI/MSI interrupts are mapped to
     LPI.

Aside of that the whole thing is racy as hell. The teardown order is the
reverse order of setup:

        domain_remove()
               domain->exit()
               gc->exit()
        pci_free_irq_vectors()

Domain exit runs first. It sets the data and the handler to NULL on an
interrupt, which is still allocated in the PCI device. It has zero
synchronization mechanism.

Ergo you can run into the following situation:

CPU0                                CPU1
domain_remove()                     
  domain->exit()                    interrupt()
    set_chained_handler()		desc = resolve_desc(irq);
      lock(desc)			desc->handler(desc)
      	desc->handler->data = NULL;
                                          dom = irq_desc_get_handler_data(desc);
                                          gc = get_gc(dom)
                                             -> NULL pointer dereference

There is more damage here:

CPU0                                CPU1
domain_remove()                     
  domain->exit()                    interrupt()
    set_chained_handler()		desc = resolve_desc(irq);
      lock(desc)			desc->handler(desc)
                                          chip = get_chip(desc);
      if (!handler)                         chained_enter()
         mask_ack()                            chip->ack()

which violates the guarantees of the interrupt core code that the low
level chip callbacks are serialized by desc->lock.

TBH. The whole chained handler thing is a historical design mistake and
we should have eliminated that long ago. Emphasis on should.

The initial idea was to avoid the overhead of the regular flow handlers
for low level entry interrupts.

That "overhead" was not really quantified and back in the days when this
was invented the systems were UP and those handlers were never torn down.

With SMP and modular users this became a "works by chance" mechanism:

  It relies on the assumption that such interrupts cannot be raised
  again while the handler is running thereby preventing handler
  concurrency.

  That's not true by design. Depending on the underlying
  architecture/subarchitecture implementation details the interrupt can
  be raised on more than one CPU.

  Up to 4.15 x86 supported multi CPU affinities which means that with
  edge type interrupts (like MSI) the device can raise another interrupt
  _before_ the first one is handled. If the routing picks a different
  CPU than the one which handles the first the second CPU will run the
  handler in parallel. There is a reason why regular handlers have the
  IRQD_INPROGESS protection.

  So yes, this "works" because of decisions which were made for
  completely different reasons and that's nothing drivers can rely on.

  Neither does it eliminate the issues I outlined above.

Now let's look at the actual up and down sides of chained handlers:

    UP			DOWN          

    "Faster"		No synchronization
    			Requires very careful shutdown instead of
                        relying on the core infrastructure
                        Prevents runaway interrupt detection
                        No exposure in /proc/irq/
                        No affinity control
                        No statistics in /proc/interrupts

The "Faster" argument is a strawman IMO. It might have made a difference
back in the days of ARM32 UP systems running with 40MHz, but today and
especially with your handler?

The spared "overhead" is a mostly uncontended locking of the descriptor
lock and a couple of sanity checks which are completely in the noise
compared to the MMIO access over PCIe to read the cause register and the
final MMIO EOI write. So I doubt you can even measure it.

Sure we could make that chained thing more "robust", but then the
"Faster" advantage will be even more diminished while many of the other
down sides still persist.

So something like the incomplete and uncompiled below should just work
and cure all of the above.

I hacked this up just to see how that works because after thinking about
this I need to actually look at the other existing instances of modular
drivers using chained handlers.

Thanks,

        tglx
---
 drivers/irqchip/irq-tc9564-msigen.c |   79 +++++++++++++++++-------------------
 1 file changed, 38 insertions(+), 41 deletions(-)

--- a/drivers/irqchip/irq-tc9564-msigen.c
+++ b/drivers/irqchip/irq-tc9564-msigen.c
@@ -45,8 +45,10 @@
  * @irq:	IRQ number for MSIGEN
  */
 struct tc9564_msigen {
-	void __iomem	*ioaddr;
-	unsigned int	irq;
+	void __iomem		*ioaddr;
+	struct irq_domain	*irq_domain;
+	struct pci_dev		*pci_dev;
+	unsigned int		irq;
 };
 
 #ifdef CONFIG_SMP
@@ -79,44 +81,53 @@ static void tc9564_msigen_irq_chip_exit(
 	irq_reg_writel(gc, 0, MSIGEN_MSI_OUT_EN_OFFSET);
 }
 
-static void tc9564_msigen_irq_handler(struct irq_desc *desc)
+static irqreturn_t tc9564_msigen_irq_handler(int irq, void *data)
 {
-	struct irq_domain *irq_domain = irq_desc_get_handler_data(desc);
-	struct irq_chip *chip = irq_desc_get_chip(desc);
-	struct irq_chip_generic *gc;
+	struct tc9564_msigen *msigen = data;
+	irqreturn_t ret = IRQ_NONE;
 	unsigned long status;
-	unsigned long hwirq;
 
-	gc = irq_get_domain_generic_chip(irq_domain, 0);
-
-	guard_chained_irq(chip, desc);
-
-	status = irq_reg_readl(gc, MSIGEN_INT_STS_OFFSET);
-	for_each_set_bit(hwirq, &status, MSIGEN_HWIRQ_COUNT)
-		generic_handle_demux_domain_irq(irq_domain, hwirq);
+	status = readl(msigen->ioaddr + MSIGEN_INT_STS_OFFSET);
+	// CHECKME: Does !status even need the EOI below?
+	if (status) {
+		struct irq_domain *irq_domain = msigen->irq_domain;
+		unsigned long hwirq;
+
+		for_each_set_bit(hwirq, &status, MSIGEN_HWIRQ_COUNT)
+			generic_handle_demux_domain_irq(irq_domain, hwirq);
+		ret = IRQ_HANDLED;
+	}
 
 	/*
-	 * Unmask the MSI vector.  If any interrupts are still asserted
-	 * then this will cause the MSI to be regenerated.
+	 * EOI the MSIGEN chip. If any interrupts are still asserted then this
+	 * will cause the MSI to be regenerated.
 	 */
-	irq_reg_writel(gc, MSI_MASK_VALUE, MSIGEN_MSI_MASK_CLR_OFFSET);
+	writel(MSI_MASK_VALUE, msigen->ioaddr + MSIGEN_MSI_MASK_CLR_OFFSET);
+	return ret;
 }
 
 static int tc9564_msigen_irq_domain_init(struct irq_domain *irq_domain)
 {
 	struct tc9564_msigen *msigen = irq_domain->host_data;
+	int ret;
 
-	irq_set_chained_handler_and_data(msigen->irq, tc9564_msigen_irq_handler, irq_domain);
-	return 0;
+	ret = pci_alloc_irq_vectors(msigen->pci_dev, 1, 1, PCI_IRQ_MSI);
+	if (ret < 0)
+		return ret;
+
+	msigen->irq = pci_irq_vector(pci_dev, 0);
+	ret = request_irq(msigen->irq, tc9564_msigen_irq_handler, IRQF_NO_THREAD, msigen);
+	if (ret < 0)
+		pci_free_irq_vectors(msigen->pci_dev);
+	return ret;
 }
 
 static void tc9564_msigen_irq_domain_exit(struct irq_domain *irq_domain)
 {
 	struct tc9564_msigen *msigen = irq_domain->host_data;
-	unsigned int irq = msigen->irq;
 
-	irq_set_chained_handler_and_data(irq, NULL, NULL);
-	synchronize_irq(irq);
+	free_irq(msigen->irq);
+	pci_free_irq_vectors(msigen->pci_dev);
 }
 
 /*
@@ -142,11 +153,6 @@ static struct pci_dev *tc9564_msigen_fin
 	return ERR_PTR(-ENXIO);
 }
 
-static void tc9564_msigen_free_irq_vectors(void *pci_dev)
-{
-	pci_free_irq_vectors(pci_dev);
-}
-
 static int tc9564_msigen_probe(struct platform_device *pdev)
 {
 	struct irq_domain_chip_generic_info dgc_info = {
@@ -173,7 +179,6 @@ static int tc9564_msigen_probe(struct pl
 	struct reset_control *reset;
 	struct pci_dev *pci_dev;
 	struct clk *clk;
-	int ret;
 
 	pci_dev = tc9564_msigen_find_pci_dev(dev);
 	if (IS_ERR(pci_dev))
@@ -195,21 +200,13 @@ static int tc9564_msigen_probe(struct pl
 	if (IS_ERR(reset))
 		return dev_err_probe(dev, PTR_ERR(reset), "failed to get/deassert reset\n");
 
-	ret = pci_alloc_irq_vectors(pci_dev, 1, 1, PCI_IRQ_MSI);
-	if (ret < 0)
-		return dev_err_probe(dev, ret, "failed to alloc irq vector\n");
-
-	ret = devm_add_action_or_reset(dev, tc9564_msigen_free_irq_vectors, pci_dev);
-	if (ret)
-		return ret;
-
-	msigen->irq = pci_irq_vector(pci_dev, 0);
+	msigen->pci_dev = pci_dev;
+	msigen->dev = dev;
 	info.host_data = msigen;
 
-	irq_domain = devm_irq_domain_instantiate(dev, &info);
-	if (IS_ERR(irq_domain))
-		return dev_err_probe(dev, PTR_ERR(irq_domain),
-				     "failed to instantiate IRQ domain\n");
+	msigen->irq_domain = devm_irq_domain_instantiate(dev, &info);
+	if (IS_ERR(msigen->irq_domain))
+		return dev_err_probe(dev, PTR_ERR(irq_domain), "failed to instantiate IRQ domain\n");
 
 	return 0;
 }
