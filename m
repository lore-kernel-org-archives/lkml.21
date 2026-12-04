Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420030;
	b=ehi+/jN1SAOMmhZSaWTTYgLOUVO5EVJ3fK+ovAzqp79/3yK93Pe+Hc8Pom5IFwl+0svR
	 76iQ2MfXxcjWOF2MoqFc/Wmz+YjHMNXQP9AakpzkIX3pfOHjf499mqJTcWEhH7zdBsX+l
	 dp6sdR+aZz+ZO7dWv+J0eUaSAYxavx8hpfYsMHTaIfW0Z5pqeVPooV8q4NROQ3B92nbyU
	 hlwHogKzZzrGRvTdUeGhKkhi5bs5otII/4cBpP0rQCFhinGMhueGdaDSi1wElxnyC289B
	 e8sy9Hn14MkqO5asaOb9aTB0svEd6GdZwJ2yHSc7SqtUCbUM4qtklwPUCldpdUm8EhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420030;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=f+hP2skA/zPVEb7IAYyGV77NbGCX2VZpY6mDELI1NXU=;
	b=LaRWd3C4O0I1N0cNNlVRC2QbjGBTNN3Sf37N58Z1a4mjOObPSsFfCtF3hFMEY+9U3Yl1
	 yX/OhJ5781WYoVU+GPt4MnETLkavY3dxWocd3qnfh3Wa55VoTCGl5Xg7HxyMqQAUYqouD
	 QiHIxVXRzUJBLdBtD66u7PD7vGRDHMjq0dIf0DwG+3dmxfvBINW505tgMY5fh9W6hZwyX
	 eqkz+EaD5M4623pOBPbOrJiLRe5hRbvIFHy9+8wWQqDMRZO//G/Y6COrrZWANV9HRMIHn
	 v8UXqE2qoPoAkWsIeHUcXr61H1HbspEo076jqlrlazc9nqI3/smSPwKLI2UUuv2mrpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=DLYOYQXL;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82698606A333
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 21:33:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82698606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=DLYOYQXL
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 300194E418A0
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 21:33:48 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 039CD603C4;
	Fri,  4 Dec 2026 21:33:48 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id BEC8411EA1940;
	Fri, 04 Dec 2026 22:33:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796420027; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=f+hP2skA/zPVEb7IAYyGV77NbGCX2VZpY6mDELI1NXU=;
	b=DLYOYQXLNL+AkEm/AM8pIK3N9/L+YYKLKpnkPhPOz3dQYmqcFeVT/WsmCG+/TsHEyGte7G
	W6gX0mNVdhAWdrHNEMrxOdffFD2oVOCn5rBwo3jMasEBWPaHGOghnIUYP/ChuODdmldap4
	fJsHZS25SG9lZFn9UfyqnKr0leajnxhTXzuM7wsTds7L2QBDZWYE9t4tsb35k5vNLsXJsJ
	fB3SENiaKkHk1GUZJZIdDC5TrNcByNQTQajRDSgb+ZJj0hTcSKkSXKTwalMBb/6S4keY2B
	ZovI0sTfj8HrU2mGkmPMAWB86eyOYHXrgBS0vWc1wXfFczLXeUInkLZ5xwiB7Q==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Mehmet Fide <mehmet.fide@gmail.com>
Cc: Stefan Agner <stefan@agner.ch>, Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Boris Brezillon <bbrezillon@kernel.org>, 
 Brian Norris <computersforpeace@gmail.com>, 
 Alexey Klimov <alexey.klimov@linaro.org>, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, mehmet.fide@screeningeagle.com
In-Reply-To: <20261119131246.187406-1-mehmet.fide@gmail.com>
References: <20261119131246.187406-1-mehmet.fide@gmail.com>
Subject: Re: [PATCH v3 0/3] mtd: rawnand: vf610_nfc: fix the OOB of written
 pages and command timeouts
Message-Id: <179642002462.1379194.105234453667647447.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:33:44 +0100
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

On Thu, 19 Nov 2026 14:12:43 +0100, Mehmet Fide wrote:
> From: Mehmet Fide <mehmet.fide@screeningeagle.com>
> 
> Three fixes for the vf610_nfc driver. All three were pointed out by
> Sashiko, on the large-OOB series [1] and on v1 of this one [2].
> 
> 1/3: the ECC page write transfers the spare area out of the controller
> SRAM but nothing ever puts chip->oob_poi there, so every written page
> gets whatever the previous transfer left behind as its OOB.
> 
> [...]

Applied to nand/next, thanks!

[1/3] mtd: rawnand: vf610_nfc: write the OOB bytes on page writes
      commit: 3995451a71863ea3f346a240ce826a7d0e051c8c
[2/3] mtd: rawnand: vf610_nfc: keep a timed-out command from completing the next one
      commit: cfd4e51d08a7b0d1a69dec2d13a7600b41db2096
[3/3] mtd: rawnand: vf610_nfc: return an error when a command times out
      commit: fbd8710447501bc14046ab253bb0bfc8f98db404

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

