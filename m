Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.68.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798889667;
	b=sbH1sf3jEN/VlQgx1mmF+oGl46HN+bdjT7VKEUqUG4JsL76AMklUQuIRqnMdwDUfMIm5
	 Z3wDQl3TNj0odW966yEMthbFFZqk2I/gDhb238nxD/E1C2pnz2WlhO+J9VwrQxHe/8mQV
	 uv2RpRQr0KJeY6e9TYSY9Kkwz/3nJ1KZCAZNQ9W0Lz1OznG5KwmefRVCQbCOacl305BUd
	 0EIVd8tmvyo4V+jJrh6D36Gp0BREhTpodhKVg0baeHxcV0ShH2VaV0rjN537ftcJuIegN
	 nvBRdmsfawbIkd3nY4ow8sNGsCnfrtEx367lzPoTEp7g00saagr3FBElILSCQtYIEEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798889667;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=9o70cqjfmJ+ILtoWZJMZhj92oUXzpWYuf4LZOIdoOdY=;
	b=Ub1MxWZ65YVXrtQO/KMIulVs5r3bHq0AnxSs7Y0uL153e4dlR5DOGF0jKD2Me0zwOYd+
	 Hb6Z6KB7UR2Nfig29nflUYXUGwiiifoYSP9vrd2jO+rrvAKDtxWEol5Fl7SnA504op7TI
	 iPifrzKxXyNA0NyGNZOWFH69pEo7WAXKcUYI5sDlqQeYLIEzfkq1SkRhJ3LBl5rMy2Myg
	 Z9Ljjv+fl5czLuyGnXmW3eOdR3mFjtyAlwITz50Na5msH6ArUWo/9sUeNl9HzIp3n6vap
	 RkZlfDZfyVRJy7rLSs74yA0IYsvKGSnUB8KSxVMdkIR7ndZ8/j5jhhPEVy4kWf5MyiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=YOuCkgWL;
	arc=none smtp.remote-ip=44.246.68.102
Received: from pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.68.102])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61E0A606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 11:34:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61E0A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=YOuCkgWL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1798889667; x=1830425667;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=9o70cqjfmJ+ILtoWZJMZhj92oUXzpWYuf4LZOIdoOdY=;
  b=YOuCkgWLh0Pue05o3fQS2cZ3dJy7cLtCBoTqu3/TPnAbl5ekatwHMkDI
   i7kvVShlRPZT64k1iXo6aFDsgvIYpahayTEvfcKPg+OZm5uWzEfWmxvij
   FUCECfsRg+cPNJyGD3QGb0fG2coXHrhwlwhJMSHlnc86+qH0HSd2qResf
   khitdgF0/IiH9qIqC5X3memK4CLCHVtCTC1MFmdQITEHRAgUm5XvNeTxt
   RnI4vJHAwla4LQYBcQVv+a2/a9efyhXftOXuP95E1g7Givk3i3RP3WMdp
   INKClgHAR6lzMnp47oqYL97Kd0yG6n33P4NW6rKbjDeXZzS/WXoPrEpgZ
   Q==;
X-CSE-ConnectionGUID: RckKQI26Th2JKe1fjiMdgA==
X-CSE-MsgGUID: 1IDKzM6SSBemiLQmqh2Xkw==
X-IronPort-AV: E=Sophos;i="6.29,142,1794873600"; 
   d="scan'208";a="38543308"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Jan 2027 11:34:26 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:9626]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.27.171:2525] with esmtp (Farcaster)
 id 7a1424c9-b1a1-46e3-a498-aed49f8d2225; Sat, 2 Jan 2027 11:34:26 +0000 (UTC)
X-Farcaster-Flow-ID: 7a1424c9-b1a1-46e3-a498-aed49f8d2225
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Sat, 2 Jan 2027 11:34:26 +0000
Received: from dev-dsk-siakmun-60002.pdx1.corp.amazon.com (10.191.224.191) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Sat, 2 Jan 2027 11:34:25 +0000
From: Zhuowen Chen <siakmun@amazon.com>
To: Marc Zyngier <maz@kernel.org>
CC: Thomas Gleixner <tglx@kernel.org>, Lorenzo Pieralisi
	<lpieralisi@kernel.org>, Radu Rendec <radu@rendec.net>, Narayana Murty N
	<nnmlinux@linux.ibm.com>, <linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <nh-open-source@amazon.com>
Subject: Re: [PATCH] irqchip/gic-v3-its: Release LPIs with unused PCI device MSI domains
Date: Sat, 2 Jan 2027 11:34:15 +0000
Message-ID: <20270102113415.95954-1-siakmun@amazon.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <87o6a1fldy.wl-maz@kernel.org>
References: <20261231012016.76912-1-siakmun@amazon.com> <87o6a1fldy.wl-maz@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC001.ant.amazon.com (10.13.139.241) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

On Thu, 31 Dec 2026 16:46:49 +0000, Marc Zyngier <maz@kernel.org> wrote:
> > GICv5 allocates LPIs per interrupt and is not affected.
> 
> Is there any scheme other than allocating one LPI per interrupt?

Sorry, that was badly worded. I meant to say that the GICv5 driver
allocates an LPI only when the interrupt is allocated. The v3 ITS driver
reserves LPIs for the whole MSI-X table from the beginning. I will reword
this in v2.

> > Fixes: 713335b6ee29 ("irqchip/gic-v3-its: Implement .msi_teardown() callback")
> 
> How can this Fixes: tag be accurate, given that the quoted commit is
> not doing anything on its own? It merely introduces a helper that, at
> that particular point, is unused.

The callback is unused at that point, but the same commit also removes the
code in its_irq_domain_free() which released the LPIs when the last
interrupt was freed. Since 03c298760ed9, they are released with the domain,
but PCI/MSI retains that domain when MSI-X is disabled.

I reproduced the regression in QEMU with 40 vfio-pci functions with a
2048-entry MSI-X table each. For each function in turn, I enabled four
vectors and then disabled MSI-X:

  28026cf2dd84 (parent)   all 40 work
  713335b6ee29            fails from the 29th on
  with this patch         all 40 work

So I think the Fixes: tag is correct.

> Irrespective of that, how is that not breaking the nvme issue reported
> in this commit changelog?

The issue there was that the ITS driver freed the its_device with the last
LPI, while the MSI domain stayed. As Narayana explained, the MSI core now
removes the whole per-device domain, which calls .msi_teardown(). A
subsequent allocation creates a new domain and invokes .msi_prepare()
again.

I ran the test Narayana suggested with this patch and an nvme device using
5 MSI-X vectors in QEMU: 200 idle resets, 100 resets with reads running and
30 driver rebinds. There were no I/O errors and no lockdep or KASAN
reports, and the device got all 5 vectors each time.

But I do see a downside: Now we free the LPIs when nvme is being reset. If
another device takes the last ones in between, nvme may get fewer queues,
or the reset fails without INTx. This is the same as before 713335b6ee29.

It may also trigger the WARN_ON_ONCE in 713335b6ee29 earlier (when MSI is
disabled), if the number of MSI vectors is not a power of two. Thomas'
patch [1] avoids that.

Thanks,
Zhuowen

[1] https://lore.kernel.org/all/87ik14kdrf.ffs@fw13/
