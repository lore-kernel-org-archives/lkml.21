Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798050026;
	b=sfDdMUK3G7Pbssu5yd76x4/8YYsydohdJJXvU5n2lnbt5LhkqwbCxPwYmzlBGnToq/iJ
	 sMpVV6sYbCLVGRUEpfqzuf6IAwGWIv/NAT3olDPIcdUluiRzMq0xI3UQM3GB3UOUVWp+j
	 pADNdrkEYNgh5hB5EjN2YUlvxZqg3YFkL8+IkZOW5CqmmMi/bbPFki6vTotVwHcLpg+bh
	 pmvm39COo5yYQhIWq93NSEmYewFmCvpBT8xl+iu7PP1NMHjaM31GbOemeNVb49HoFi/hn
	 ZAbvwhnV266johM3PYfYHCN0Xd4yF7rH1OwHGBUfNlAG9//PP4tlAAjcbz1kcdjCpEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798050026;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=dCS6refpwflkixvi+kYYhbtlEO+5RFePsefwxa/wtlA=;
	b=mwNccWgaiez4M71ab730jBD0LDowms2Ip22jbvE378c7s1y17zAzJAMBy3at2LL+TZza
	 jTx5yXVlhInMrzgh9bW7KFChyGQ8zzZ7U3sIL0K5HDoMMu10/xYdSF3Q9WdUNABAWljxh
	 pjUUz3LBgUM1/Rd+vugMuUXs4DO0vs3pUYAf8x1TAYPxP1bPi/7JlqmUSVOLs8bxU6G85
	 Rjh3Jhx3RHki3486clSbEF32Re5IJir9T1L9n/WeLPA3/EbjfpNW4UJWfnTFGrvf6jiFw
	 iOR3OzVl2u9fRItgD0AFXf/Gd2W39JmC4RJrKHq5GqqdGKAeR6lQ0pobVAVtCqlzlEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nA1Ml4fQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02F6A606A31A;
	Wed, 23 Dec 2026 18:20:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nA1Ml4fQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DD391F000D9;
	Wed, 23 Dec 2026 18:20:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798050025;
	bh=dCS6refpwflkixvi+kYYhbtlEO+5RFePsefwxa/wtlA=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=nA1Ml4fQFAsJAxSZE+2dWP5CP36cBpHlyIUcNW6OlDvrikwcsPT7GzKKDKR42y9Ut
	 YspIABUdYX0tkWL8ynenRCvKG70ZFXN6yYs3QkNJommR0VQTLbVsfAWxY9OjnZfjeK
	 kEZ0ITIJES6SyHbWJ1c5qLiWbPMuZGZCprtZbHL68KqjRJ9QAjmP2N9NdSsvpezjHG
	 JsbbJpfTK6XKC3qT2O2skoY2TNWlv+0Amkvbq5K4m8HjShxrO0jNAAqct/OF2g8rrP
	 awIdwzDvdVxh9j6Je62KOAXwa1BAYhFQuZk8ZfV0MQ6i6Hg4x3wTFyoY2hFprWEHq3
	 Ml5XsxyQtL/+Q==
Date: Wed, 23 Dec 2026 12:20:24 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: David Matlack <dmatlack@google.com>
Cc: Mark Brown <broonie@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>
Subject: Re: linux-next: manual merge of the liveupdate tree with the pci tree
Message-ID: <20261223182024.GA4042101@bhelgaas>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CALzav=e=uyZ_2n17VvvnPzKoMA1ShyTDMGX2rOUj0E-+LbAk2A@mail.gmail.com>

On Wed, Dec 09, 2026 at 03:46:08PM -0800, David Matlack wrote:
> On Tue, Dec 8, 2026 at 7:22 AM Mark Brown <broonie@kernel.org> wrote:
> >
> > Hi all,
> >
> > Today's linux-next merge of the liveupdate tree got a conflict in:
> >
> >   drivers/pci/probe.c
> >
> > between commit:
> >
> >   a9bc2749955f8 ("PCI: Free device name when pci_setup_device() fails")
> >
> > from the pci tree and commit:
> >
> >   829409039d8fb ("PCI: liveupdate: Track incoming preserved PCI devices")
> >
> > from the liveupdate tree.
> >
> > I fixed it up (see below) and can carry the fix as necessary. This
> > is now fixed as far as linux-next is concerned, but any non trivial
> > conflicts should be mentioned to your upstream maintainer when your tree
> > is submitted for merging.  You may also want to consider cooperating
> > with the maintainer of the conflicting tree to minimise any particularly
> > complex conflicts.
> >
> > diff --cc drivers/pci/probe.c
> > index adf29201acb9e,222ad696a1581..0000000000000
> > --- a/drivers/pci/probe.c
> > +++ b/drivers/pci/probe.c
> > @@@ -2215,11 -2212,6 +2221,12 @@@ int pci_setup_device(struct pci_dev *de
> >
> >         /* We found a fine healthy device, go go go... */
> >         return 0;
> >  +
> >  +free_name:
> >  +      kfree_const(dev->dev.kobj.name);
> > ++      pci_liveupdate_cleanup_device(dev);
> >  +      pci_release_of_node(dev);
> >  +      return err;

I think this is the wrong order.  I think it should be:

  pci_liveupdate_cleanup_device(dev);
  kfree_const(dev->dev.kobj.name);
  pci_release_of_node(dev);

which is the reverse of the initialization order:

  pci_set_of_node(dev);
  dev_set_name(&dev->dev, ...);
  pci_liveupdate_setup_device(dev);

In the PCI pull request, I will suggest resolving the conflict with
pci_liveupdate_cleanup_device() first unless someone suggests
otherwise.

pci_liveupdate_cleanup_device() does use pci_WARN(), which uses
dev_name().

> >   }
> >
> >   static void pci_configure_mps(struct pci_dev *dev)
> 
> Thanks Mark, this looks right to me.
> 
> Bjorn (PCI) and Pasha, Mike, Pratyush (Live Update): How do you want
> to handle this for 7.5?
