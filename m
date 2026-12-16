Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385204;
	b=nEQ/viCCqIYG/NpBIxxJE8w9OXAWVTybmr2/hvTUr/e58Aoajyl4t+0FILInTL1gH+Md
	 1nYJIKLvyEZQQ5iXYKJquV0xNt4Y9TGbmR5hmCsmv8BL2di+lDn2aNZWxnHTk6n+H+btl
	 u6QAOCpJs6ybFvvnl9hFTkAJhMCvY/OkEb4La8CzV6fNdor5zhtGUfJMTfOAhckms5XSs
	 BFiSAqVGiKevNDyMhWarukHOpJqpG5DALGNEqKPE4nmkKIoqejkVcAYDBIoYJ98ZpwC9d
	 fd+qjyRBh3eL8XerEtpNJLnh/4Hc9cduxKFwdfynZlXssWNm2k07NhsbgZdPIoI1/Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=s76WDNmN6BYT9GEmwsH3CLVA+rXU782YAjshetvNYmo=;
	b=MPQc5JMu2OxaE0am4V/ZbofeiHXGTQdA9XFvHe2BQUw8DS39Mgg4byhMjUAckxh5ho7r
	 2SdkhXtINMSeL57B7rXV8Y3c9AOAr5Kr4GmajoN5uo+IHTpqkZ7SE9k1Pyo5XS5C2S5ES
	 OROLOn5Of4HFDcOu4vZ3aMtBYvYH4sVjdeEXE/I+Ss2RcVRTayGvK6hrDGZIDCJhL15ks
	 WX+yNRpv3JsaaAGD+EipTPgWZNu7nSvOx6kxN0zbeF6Gx+iACb96Xj2LmBDLe50PFvh2X
	 RtRWvKk+QaeogtIXRGS3uwS0SVIZNkPFw0D96peSwLqr2pjqfYR5/ydC8ckiGLf4wpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PihNnmsk;
	arc=none smtp.remote-ip=209.85.222.200
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC000606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:40:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC000606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PihNnmsk
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-947a607ec40so160893685a.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:40:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797385203; x=1797990003; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=s76WDNmN6BYT9GEmwsH3CLVA+rXU782YAjshetvNYmo=;
        b=PihNnmskf9qgSC0Cq7YusO5l1F6Tjgb6/OFUX6rLmMIyjqQG8n4faky3kHKYdXq0C2
         4ucex8XGw/VRsYrgT09fuXSdfIn663ySgvzlMD0TUmq1YxUXXljAQ9nQCLnpwgONYw7j
         g68zYP/xPR4TOCD0OGV7j82XZWrli6QEGxdWL/NGsWatcZO4C0s+KOagFL4Op/SofUX/
         XD16N37gdOOeL/If9UDMo/amXhH1WfQVk+/LX6P/RJJqRHDV6XIImhz535HJNt+oUVJf
         MKO97cvT9gokszEngi2VpqdMINRtgRlX+la4v0TAtyFOBwAjF0Ez5KWLVGsuAKnRGQCu
         ct3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385203; x=1797990003;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s76WDNmN6BYT9GEmwsH3CLVA+rXU782YAjshetvNYmo=;
        b=QQOouRPDn8pOuLS3OaCeftob1cpXrN4oqVM+FDXLVfPCBV/wLymZF3+IviT55RNzJ6
         9COMuSj3pdnfVlf8UIbKMCpQOYG2zovfaObXwrysPSj22WaaHl2+aY3JLtYH/cRVhTms
         1IH60A/3e79CaaaZKeTHc7d6iPcIIkleCjG//nB8mtufmeCQafE/wm6Tf1YpMnCIRVHT
         qG8baR19GoT4Q4q4kI7dtcNxKHcRwMnwu6ODUAIe9vNKoJXqvZfMMwlgXSK+Qa7TkqEH
         9UZZYUgfjAm1Ree8TVQqo8GynzUe65gEO/WG7WKOG31vEP1OqXfiugQi3F1b46qmHiM8
         3RGg==
X-Forwarded-Encrypted: i=1; AL+hErGXloExI7GieL4m5sBg4wfGVsufBjTqDJwYJZ9brOl2ipm90kJU/5CL6CQ3kxeaGNHa1R2567uLbqYM6KU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyaAfQVn5Rgn7UqGW7sQuhVfXj2dFozO46Tu6hv0q3IiWHrWit
	5OxngF/cLPzjnXRAoJ/svBvlW+J/XRMkfNC5rjnuTukGzz8Va0svhEtwiJiznMjwxCG6NWPLBp+
	V4C+N9gI8PQ==
X-Received: from qknse16-n2.prod.google.com ([2002:a05:620a:8710:20b0:947:82e7:f23b])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:4725:b0:94c:92aa:f9c6
 with SMTP id af79cd13be357-94d8071cf88mr105934285a.52.1797385202460; Tue, 15
 Dec 2026 17:40:02 -0800 (PST)
Date: Tue, 15 Dec 2026 20:40:01 -0500
In-Reply-To: <179694851211.3148.9563199201360939111@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <AF615ABC-67A9-4961-AE7D-53EA4BC02465@stu.pku.edu.cn> <179694851211.3148.9563199201360939111@kernel.org>
Message-ID: <willemb.300b286be523a@google.com>
Subject: Re: [PATCH net] net: wan: pc300too: request irq after the ports are
 set up
From: Willem de Bruijn <willemb@google.com>
To: netdev-bot+sashiko@kernel.org, yuanfuxie@stu.pku.edu.cn
Cc: khc@pm.waw.pl, netdev@vger.kernel.org, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

netdev-bot+sashiko@ wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>=20
> Critical: 0 =C2=B7 High: 1 (2) =C2=B7 Medium: 0 =C2=B7 Low: 0
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>=20
> - [High] The new register_hdlc_device() failure path in
>   pc300_pci_init_one() (drivers/net/wan/pc300too.c:458-463) brings back=
=E2=80=A6
>=20
> Pre-existing issues:
> - [High] This problem wasn't introduced by this patch, but
>   drivers/net/wan/pci200syn.c has the same probe-ordering NULL=E2=80=A6
> - [High] This problem wasn't introduced by this patch, but card_t
>   declares the IRQ as 'u8 irq;' (drivers/net/wan/pc300too.c:99).
>=20
> --
>=20
> net: wan: pc300too: request irq after the ports are set up
>=20
> This patch moves request_irq() in pc300_pci_init_one() after the port
> setup loop, so sca_intr() cannot run while port->card is still NULL.
> register_hdlc_device() moves into a second loop after request_irq().
> The failure paths clear port->card for unregistered ports before calling
> pc300_pci_remove_one().
>=20
> > diff --git a/drivers/net/wan/pc300too.c b/drivers/net/wan/pc300too.c
> > index a91564e53caa6..131be703807f7 100644
> > --- a/drivers/net/wan/pc300too.c
> > +++ b/drivers/net/wan/pc300too.c
>=20
> [ ... ]
>=20
> > @@ -448,9 +440,25 @@ static int pc300_pci_init_one(struct pci_dev *pdev=
,
> >  			port->iface =3D IF_IFACE_V35;
> > =20
> >  		sca_init_port(port);
> > +	}
> > +
> > +	if (request_irq(pdev->irq, sca_intr, IRQF_SHARED, "pc300", card)) {
> > +		pr_warn("could not allocate IRQ%d\n", pdev->irq);
> > +		for (i =3D 0; i < card->n_ports; i++)
> > +			card->ports[i].card =3D NULL;
> > +		pc300_pci_remove_one(pdev);
> > +		return -EBUSY;
> > +	}
> > +	card->irq =3D pdev->irq;
>=20
> [Severity: High]
> This is a pre-existing issue, but card_t declares the irq field as u8:
>=20
> typedef struct card_s {
> 	...
> 	u8 irq;			/* interrupt request level */
> 	...
> } card_t;
>=20
> request_irq() registers the handler on the full unsigned int pdev->irq.
> card->irq keeps only the low 8 bits.
>=20
> pc300_pci_remove_one() uses that truncated value both as the "irq was
> requested" flag and as the free_irq() argument:
>=20
> 	if (card->irq)
> 		free_irq(card->irq, card);
>=20
> If pdev->irq is a multiple of 256, free_irq() is skipped. For other
> values above 255, free_irq() gets the wrong irq number. It warns, and
> the real action stays installed. Irq numbers of 256 or more are common
> with irq domains on arm64, or on x86 servers with many IOAPICs.
>=20
> In both cases pc300_pci_remove_one() then iounmaps scabase and calls
> kfree() on card.
>=20
> Can this leave sca_intr() registered with a freed dev_id (and, after
> rmmod, pointing at freed module text)? The next interrupt on the shared
> line would then run on freed memory.
>=20
> The new register_hdlc_device() failure path relies on
> pc300_pci_remove_one() releasing the irq through card->irq, so it
> inherits this.
>=20
> Also, dev->irq now takes pdev->irq directly. The netdev therefore
> reports a different irq number from the one the driver frees.
>=20
> pci200syn.c has the same u8 irq field in its card_t.
>=20
> > +
> > +	for (i =3D 0; i < card->n_ports; i++) {
> > +		port_t *port =3D &card->ports[i];
> > +		struct net_device *dev =3D port->netdev;
> > +
> >  		if (register_hdlc_device(dev)) {
> >  			pr_err("unable to register hdlc device\n");
> > -			port->card =3D NULL;
> > +			for (int j =3D i; j < card->n_ports; j++)
> > +				card->ports[j].card =3D NULL;
> >  			pc300_pci_remove_one(pdev);
> >  			return -ENOBUFS;
> >  		}
>=20
> [Severity: High]
> Does this failure path bring back the NULL dereference that the patch is
> fixing?

Please address or rebut the unanswered High-severity Sashiko finding in
v2: the new register_hdlc_device() failure path clears
card->ports[j].card before the shared IRQ is freed, reintroducing the
NULL dereference. If this is untested on hardware, please also target
net-next without Cc: stable.

pw-bot: cr
=20
> By this point request_irq() has succeeded and card->irq is set, so
> sca_intr() is live on the shared line.
>=20
> The loop clears card->ports[j].card for the failed port and every later
> port. Then pc300_pci_remove_one() does:
>=20
> 	for (i =3D 0; i < 2; i++)
> 		if (card->ports[i].card)
> 			unregister_hdlc_device(card->ports[i].netdev);
>=20
> 	if (card->irq)
> 		free_irq(card->irq, card);
>=20
> When i =3D=3D 1, unregister_hdlc_device() on port 0 can sleep before
> free_irq() runs.
>=20
> pc300too's get_port() only checks n_ports:
>=20
> #define get_port(card, port)	     ((port) < (card)->n_ports ? \
> 					 (&(card)->ports[port]) : (NULL))
>=20
> So sca_intr() still gets a non-NULL port whose ->card is NULL. If ISR0
> has bits set for that port, the handler goes through:
>=20
> sca_intr()
>   disable_intr(port)
>     sca_inl(IER0, port->card)
>=20
> That loads card->scabase through a NULL pointer in hardirq context.
>=20
> sca_init_port() has already enabled RX DMA and DIR_EOME on both channels
> by then. The port that failed to register can therefore have ISR0 status
> pending.
>=20
> With CONFIG_DEBUG_SHIRQ, __free_irq() also calls the handler once more
> for IRQF_SHARED, after ports[j].card has already been cleared. That
> makes this deterministic.
>=20
> Would it be safer to call free_irq(card->irq, card) and set card->irq to
> 0 before clearing ->card? Another option is to track registration in a
> separate field instead of the pointer the handler dereferences.
>=20
> [Severity: High]
> This isn't a bug introduced by this patch, but drivers/net/wan/pci200syn.=
c
> includes the same hd64572.c. It appears to have the same probe-ordering
> problem.
>=20
> pci200_pci_init_one() requests the irq before sca_init(), and before the
> port loop sets port->card:
>=20
> 	/* Allocate IRQ */
> 	if (request_irq(pdev->irq, sca_intr, IRQF_SHARED, "pci200syn", card)) {
> 	...
> 	card->irq =3D pdev->irq;
>=20
> 	sca_init(card, 0);
>=20
> 	for (i =3D 0; i < 2; i++) {
> 		...
> 		port->card =3D card;
> 		sca_init_port(port);
> 		if (register_hdlc_device(dev)) {
> 			pr_err("unable to register hdlc device\n");
> 			port->card =3D NULL;
> 			pci200_pci_remove_one(pdev);
> 			return -ENOBUFS;
> 		}
>=20
> card comes from kzalloc_obj(), and pci200syn's get_port() does no
> checking at all:
>=20
> #define get_port(card, port)	     (&(card)->ports[port])
>=20
> Can sca_intr()->disable_intr() dereference a NULL port->card there in
> the same way? This could happen in the window after request_irq(). It
> could also happen in the register_hdlc_device() failure path, which
> likewise unregisters before free_irq().
>=20
> The commit message mentions a static analysis of probe() ordering, but
> it does not cover this second user of sca_intr(). Should pci200syn get
> the same fix?
>=20
> --=20
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/AF615ABC-67A9-4961-AE7D-53EA4BC02465%40stu.pku.edu.cn


