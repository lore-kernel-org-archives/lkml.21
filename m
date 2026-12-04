Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420024;
	b=GpXl8iUvs0BDY8HR04NNeD4klkvL7THKIW81KaMIJTmiYpHLfuJ6s5jlgmjz+F9lTNkX
	 OfGa4DBeLxbLgx3O+k1GxxVHuCAQOCDF9r5mdkTng2AhWtQo2PZczVhXOUqZt3sIF1vBA
	 HXsxmbMYox5TFfv4BN5+EL3i22M4BDJc1NJ2hWtUJ6Zw6zHmOTcsQRIrjpmLvbBufOMJs
	 w04vjZ5NYrFiFsnS8o2pWo8S1lbGwDWjMcQBigwcEr/KG2oTBIo9DCkaqX5CMKlKlMpLE
	 Wgg9p+wIVZiYd6U41Sz148F18P7BmNmZhjuONoZt92kPH27elfizQKVVI9BQ/eolwqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420024;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=dWnPo7wzk6JzzikWA0eKIRtxMls8VfNl+nRbMUxee8w=;
	b=iHRIKWMt5CJVgxiYP7zd1nZgQrdCpDX7hu9C9ryrakuonQ+uJElve7Qu4qeQ0jXOrhsh
	 uf62sMOpi2meyZfVLf1XeMP5ZDV9+LdBj1yQoKuShiQCVjDnqqnHSv1UobkopeR4seR5b
	 iEOCcWuk02wwUsDMi1mMVDOQ3rG9FjD3waphibrG/rCi/lvRxsWdazz1pHSYoO3sgU5ZF
	 +FESukR6qjWfQtgF+XXCe8gcsEpBRLr3qEo7SSD06WUHpV8Qkx0SFDR91ksRHCDFUVqfj
	 rzMcUybC1yHm9GawQuSUKN2QCu1TIKLOPmLD7JSGMGZDDe5k55ZeYQFzCZ+f4PjFn7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=HY9KZY6K;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8B69606A33D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 21:33:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8B69606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=HY9KZY6K
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 1F186C026DD;
	Fri,  4 Dec 2026 21:33:54 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 1FD2D603C4;
	Fri,  4 Dec 2026 21:33:42 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9397811EA0CC9;
	Fri, 04 Dec 2026 22:33:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796420021; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=dWnPo7wzk6JzzikWA0eKIRtxMls8VfNl+nRbMUxee8w=;
	b=HY9KZY6KDtXSLaHyDUDIA+rQVFpSWA/piBTDvodmlCNNvpYJ+ezeiDy2G0bCl4D3dCh+Pq
	HWw2c8SYVVW0M18I0vvEP5CBkl27o31LHtjHghf/5lO4NeNvz8RaeInFhdxcE6OZEAbgue
	kJgJrBtbtCybVuLzUR0exAndAgcBBsDMeEgBkWsTvJ76aOot7FXGpXpCEO82GCve7kbE8G
	Las9dPqslTrBCR1yuHOesH8tFuh32SUbEJWwnRrVrKBp/dQWUw2UZ8RoagmGrMrAIh7KMo
	tJP9DK0IXlKBkDzqJo7+IOmkGCGLSC/oiEO5wKrmvd4oyAzDNDmSC+YEsAz4BQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 James Hilliard <james.hilliard1@gmail.com>
Cc: Maxim Levitsky <maximlevitsky@gmail.com>, 
 Boris Brezillon <bbrezillon@kernel.org>, 
 Brian Norris <computersforpeace@gmail.com>, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261108-submit-r852-smartmedia-attach-v1-v1-0-56d08c0571a2@gmail.com>
References: <20261108-submit-r852-smartmedia-attach-v1-v1-0-56d08c0571a2@gmail.com>
Subject: Re: [PATCH 0/4] mtd: rawnand: restore SmartMedia setup in r852
Message-Id: <179642001918.1379194.7886280145645539511.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:33:39 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3

On Sun, 08 Nov 2026 18:29:19 -0700, James Hilliard wrote:
> r852 installs its own NAND controller, but the shared SmartMedia setup is
> still attached to the unused legacy dummy controller. Run that setup from
> r852's attach_chip callback so the media-specific OOB layout, bad-block
> handling and page-size checks take effect. Restore the hardware-ECC
> default during probe so the PCI path selects a valid engine without a
> NAND device-tree node.
> 
> [...]

Applied to nand/next, thanks!

[1/4] mtd: rawnand: sm_common: restore the first ECC region offset
      commit: 947c468e00eec862ccccd0dd67cabc9bbd686458
[2/4] mtd: rawnand: sm_common: avoid recursive locking when marking bad blocks
      commit: f7e00d3f4a984d706a7088b0e54768f6fbd0d9b4
[3/4] mtd: rawnand: r852: use the standard OOB write operation
      commit: d8bdef80662286c5dd7db2b608583bbfd1953c4d
[4/4] mtd: rawnand: r852: restore SmartMedia and ECC initialization
      commit: cfb2d8b8cc6fa577ff0ff55f6064c5592b5f4b52

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

