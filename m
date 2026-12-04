Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420041;
	b=Il+OTe2iHwHqKQhm+lIxb9tgF0kQNN33fe860gECEQYWxBtwOsDuD6Pv16/Kn4CgM82w
	 ixqQ6i/EJYVqGZ2KHHIIa7dONHl+3gnZP8MHKoQXe9y8RAT+4Ko4nbHMYW0oHdOo7Na4n
	 VkOMe2gUu2+TLKskCDkr6i20Yp0FMfXX7PjKUgCKav9vRlMLszTBL5e15Kut+C3drUHJ8
	 Hb+1vt37ORPe5LIv1mKXJkg7PwstVGO4jT1y1dTCX0inL77Ka7dCPUiR9Be2UqRbpkUaz
	 1ZxBw0DxO1bmpQdP/Jd/Py7y+RYT3YUNL/sB3ek+DkFM3AV5mpKO2g4QBAWNS+NmcEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420041;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=NLY5bjcRJ/+FatNTTRiuN33lNpi6b5JjrtZR82OCFGQ=;
	b=rgDN1CFCfY0uUQNLgp33hZ/C9tiW9GMcpo+jBmhMqSZa/Z/GbMgE6r/rpbi4od9PVdcs
	 f0+Gg+EDlh+eTlGzlQWGTiv1dashqK6GhQaJDLasyzb170KBgxk/0w7G2SX7rPUEgtcqq
	 evpT2hDrEXwbWSVYeeNg1f8DhwgKB6MX+7zRwGE2yuq0pIDHJnyYDANiviiolAAzfLHt4
	 MLZhAHaji3OIMvfSOOm1L7zXjY/THJKrWdbnKubCiUSIpAOjKDdBcPvTJfdXv830RY8xh
	 vR2BjU7/rQcgCXMkiOJO8F/scOSmvt1qbFN1y9XsrblKSF6fI0UxtxtKppjyNunp+dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=oXsel76O;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C34B606A32F
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 21:34:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C34B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=oXsel76O
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 3138D1A1943;
	Fri,  4 Dec 2026 21:34:00 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 055A5603C4;
	Fri,  4 Dec 2026 21:34:00 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D2EBF11EA0CC9;
	Fri, 04 Dec 2026 22:33:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796420039; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=NLY5bjcRJ/+FatNTTRiuN33lNpi6b5JjrtZR82OCFGQ=;
	b=oXsel76OKsQdgUDjXRc1o5wENwaDRS2znPiWKWecYgr7bcGnAc6LlDpNSJap9dT+64HFWs
	B5kvaS4e2FGF2Pi8MdlmAZZxdd8QViV4B4N/afLMl8hgtg4BBUfJr5W91BXrTB1fALcHlt
	eOYJ8qebNf329joNMJXI8UVcsA2AjmTA0lROSzQQvYSfZwMZisrnRgN9A9yf/U1U31A3MT
	SRxyDmgJT9xDKjfcwwGOu6/XvYo4Oo4nOXClYHcDEkLI63wy6SvSXbUprprusu4Br1PgAv
	qI8bkR6kDHDPNMSfx5LclvCyP2hxL16gAqYSTTwMbMEPXxBHgfNEEnA73vOKxg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: richard@nod.at, vigneshr@ti.com, Ping Li <leeonion.muyu@gmail.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261125122135.44696-1-leeonion.muyu@gmail.com>
References: <20261125115108.4147741-1-leeonion.muyu@gmail.com>
 <20261125122135.44696-1-leeonion.muyu@gmail.com>
Subject: Re: [PATCH v5 0/3] mtd: rawnand: protect DMA engines from
 vmalloc'd buffers
Message-Id: <179642003874.1379194.1550309232456991743.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:33:58 +0100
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

On Wed, 25 Nov 2026 20:21:32 +0800, Ping Li wrote:
> While discussing a proposal to also allocate the mtdchar read/write
> bounce buffers with kvmalloc() [1], an audit showed that raw NAND
> controllers may DMA the buffers handed by the NAND core without
> declaring NAND_USES_DMA, so nand_base never bounces non-linear-map
> buffers for them (see the use_bounce_buf logic in
> nand_do_read_ops()/nand_do_write_ops()).
> 
> [...]

Applied to nand/next, thanks!

[1/3] mtd: rawnand: intel: declare NAND_USES_DMA
      commit: 9c6cf2bb11ca99bdbf789d17d59f5cc3044c0459
[2/3] mtd: rawnand: intel: unmap the DMA buffer in ebu_dma_start()
      commit: c408988a803b0bc2ebbc9402210d7a1f5a35cb48
[3/3] mtd: rawnand: r852: declare NAND_USES_DMA
      commit: bb29c651f8ecb8aa005630d7739859bbc2760714

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

