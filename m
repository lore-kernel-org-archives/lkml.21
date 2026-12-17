Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507700;
	b=OR0uRgFH87+RSqVtdLOPVfNJROCoczqj6XK8SyrBJiuPSpReNb2iQu2ueF5wiSTp1p7Z
	 P49Qj48qZivTZ+2ZJJfPQqMWrsLsJuYXi/DfX+gbRukGW8lHue1MLc52nuPUugL0lUDca
	 xxcHov9CF6EYGqnJAJ4AU0wSJ3oZH/BgGxfV2EM1c4kVQBJzxz6AIyb/YqlRt9Q2R9TCl
	 6Sn5wIKUAFpCgxzDWw2EZvKk3+eBufQe5tqWfR5xCJ0s629gZfu8vJ+Z5C5NEiKF6zlJu
	 X5yPNtxUd9NJJAWvxRr/lq4+8dQrsxtl77Mw9jFDgFE/wPgIw7P2dvTHjsMBTJ6FmMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507700;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=6Ihno+mN0hB76eNLgQSTYiaqOXFtj6tEEiUjVmFj3dI=;
	b=gy916OVXnrvUA+oR6e3Y7AQDXGrT8poeFZo5iskYRQ7m0oXhvZJvl+n95FhB5JQhaJGj
	 rT+F0+M5x6JnRZXpxcJOvYG8JfT/EZBlybZxCdVjSV108g26QfTJdIZhqvMp8KiasNJmU
	 MhrJy0OAplZIwMKaayi2gmtFOb+Qg1TMivLkbEI+lW+TeWxHFPHeDBQGiIQB+4DmwGIgC
	 KBnZpMNyWc0p5O5MRwEUmwFxMR/70ZCxmKB4F/mdXiiqKq/YV+vPJgxUnC9tpkCZilsrG
	 trZzNKGVGmHXw8d4yKtUwjbpqsv9eNYRpxkYSYpmBaq2dgPDeMBK0q0SOqqjP7iNfDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=dvH9QSJQ;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D30B4606A329;
	Thu, 17 Dec 2026 11:41:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D30B4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=dvH9QSJQ
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 573C0C072A0;
	Thu, 17 Dec 2026 11:41:55 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BB1BD604ED;
	Thu, 17 Dec 2026 11:41:37 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B7B74103C1A0C;
	Thu, 17 Dec 2026 12:41:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797507692; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=6Ihno+mN0hB76eNLgQSTYiaqOXFtj6tEEiUjVmFj3dI=;
	b=dvH9QSJQW/GnKjfDIb0LewclWot5JI/a+TxZeOf3hrE3uW+K0zFh++OqjW3iuu10RnXHcA
	XHvsiu0+xDzerCTbPfBDcpsF1pd2KnbLBlKsiekIbIVTZIeBQsfKKmBEY4pCI0k4XaXuOn
	qleNxns/QqRJrT1GK/ByLARKyql9qeNlCcS68qHTCKuY18Ikk/tqI/JQX50WNEnzb8Sev3
	mMUoCcZIbPk7MeUXRxOlvoNS4p7Z10ZhNA2W+/9USsxTvcBJbm3lF19aTLYxboiMz4Ga+K
	NqRdKsShqG6/wYhSSGRer8NeTWsqhu9hI+wQCVEEPv+D2baJaqYT+bq0lqeZzA==
Date: Thu, 17 Dec 2026 12:41:25 +0100
From: Herve Codina <herve.codina@bootlin.com>
To: Thomas Gleixner <tglx@kernel.org>
Cc: LKML <linux-kernel@vger.kernel.org>, Marc Zyngier <maz@kernel.org>,
 Gregory Clement <gregory.clement@bootlin.com>, Radu  Rendec
 <radu@rendec.net>, Alexandre Mergnat <amergnat@baylibre.com>, Fil Dunsky
 <filipp.dunsky@gmail.com>, Ghennadi Procopciuc
 <ghennadi.procopciuc@oss.nxp.com>, Alex Elder <elder@riscstar.com>, Mark
 Brown <broonie@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, Talel
 Shenhar <talel@amazon.com>, Bjorn Helgaas <bhelgaas@google.com>, Johan
 Hovold <johan@kernel.org>, Jiri Slaby <jirislaby@kernel.org>,
 linux-arch@vger.kernel.org, Jonathan Corbet <corbet@lwn.net>,
 linux-doc@vger.kernel.org
Subject: Re: [patch 4/5] Documentation: irq/irq-domains: Document
 setup/teardown ordering
Message-ID: <20261217124125.345a8438@bootlin.com>
In-Reply-To: <87mrq5dms5.ffs@fw13>
References: <20261211162752.390735087@kernel.org>
	<20261211163655.911058663@kernel.org>
	<20261216103140.7bfacf1c@bootlin.com>
	<87mrq5dms5.ffs@fw13>
Organization: Bootlin
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Thomas,

On Wed, 16 Dec 2026 20:54:18 +0100
Thomas Gleixner <tglx@kernel.org> wrote:

> On Wed, Dec 16 2026 at 11:20, Herve Codina wrote:
> > On Fri, 11 Dec 2026 17:38:32 +0100
> > Thomas Gleixner <tglx@kernel.org> wrote:  
> >> +The exit() callback can be used to reset the chip into a default state. It
> >> +is copied into the generic chip from gc_info. The only information
> >> +available in the exit() callback is domain->host_data.  
> >
> > I am not sure that the only infomation in the exit() is domain->host_data.
> >
> > void (*exit)(struct irq_chip_generic *gc);
> >
> > All the irq_chip_generic is available. The chip will be removed after the
> > exit() call.
> >
> > Driver specific data has to be retrieved from the gc
> >   gc->domain->host_data
> >   gc->private  
> 
> Right.
> 
> >> +On teardown the exit() callback is invoked first. It's not allowed to
> >> +fail. The exit() callback pointer is copied from struct irq_domain_info
> >> +into the domain.  
> >
> > Yes, exit() is called first and the sequence here after is not fully
> > correct.  
> 
> You are right...
> 
> > ...  
> >> +
> >> +The ordering on domain removal is
> >> +
> >> +1) Unpublish domain
> >> +2) Invoke irqdomain->exit() if not NULL  
> 
> .. but this would be the correct ordering. Let me have a look.

Yes, I agree, unpublish should be done before exit() call.

Looking again at the code, I think the irqdomain->exit() call can be done
after the mutex locked block in irq_domain_remove() without any issue and
so fix the "unpublish / call exit()" ordering issue.

I let you double-check on your side.

Best regards,
Hervé
