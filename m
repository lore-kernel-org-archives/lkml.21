Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796421020;
	b=lZMj41Vn/jwUEU4iEOxgzP8DiZy+CE3yUpVWIM0Gbqy6i/VrSouMOCvsyuvFA2Xme7KJ
	 sb7PtYiDldGXQDCismxBp9rDNcbxmVRkOjnNNaYal8bSTELGOYn5MPc4uO7MuhP/itZco
	 8RnGzZwrXWalLV6r1iboh3EwHlQIqI5j2OGvxeuKywofcTDbFBpGoCmY6OS7U+V2kcQy/
	 3pAF10hdcLglXMjULmuaU7CAKieT2z7WX8JkATPf7Inorio3ZaTLdTvY/VG6flHLI0uwz
	 X+k5QtiUTPRJkaBt8WY8Bl7BFtOWcuYJtFo+UuOo2iZvKJcrsdZba7V2IKADGGNPi/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796421020;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=UF+QaG4qmCFopWDk3Lo3kdwk14SdcIeC+abl4F3laRI=;
	b=OYRHt97zO75gCO244iGvwhIjAsOqVFwyKbX8CRxXSgirJxUOB0GaWTmhe9/mj9LMhPXd
	 9o81Cid0jaLgYMI3Y4CarbzhQAbVpccfHo1xXKWsBsEtKM8gxk4+vpv5khUb8T67LTypH
	 3AuRhio5JH7Yixp9CkL47SPDGP33Opko+I+pxOE5nv9rWaIIGwPIszg2v7lQ+r7YZ6I6q
	 qrr92v8okMkfEI1O6VGXg/8bDkiKPZawnjcTwQMpmOIMk8QEvwzzJyriHSKfnmIzqlXt+
	 cwYvRm3PQOA2F2lM0th1/VeikwukpN1VahtkOfA9whGcFq3RV3dbsRf0Eem7YRuiR6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="2bC/Azcy";
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7470606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 21:50:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7470606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=2bC/Azcy
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id D7BAFC026E0;
	Fri,  4 Dec 2026 21:50:29 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D750F603C4;
	Fri,  4 Dec 2026 21:50:17 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 68A7011EA17E9;
	Fri, 04 Dec 2026 22:50:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796421013; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=UF+QaG4qmCFopWDk3Lo3kdwk14SdcIeC+abl4F3laRI=;
	b=2bC/AzcyR4RlHU1ow1xxofv/NmoGaTr5pDtx399sKRa/THJnzrKHbWZiSAVo4eIj5jysb6
	EoUHcS8Z7+hKUabVl8iPdRnTyDW8jRVF6fxADXXXJmhPLEY0CfFiGryDMYeJxXERQFV2s5
	ZAZKfIQWcW2glZshdTIJgoqXNsH4LKiXrmQJkXVVLXZXLEvBXI3/ozlusB8WqgiY2+aaPF
	T4He3nx5yH3PUXMlfrQKhFvsbEnabF3O9PyToTBkswRUX6tCF6CsgtK14X702lSvznUluN
	4BuhAa80Qtg2foEq2eRC5dnNKfFh0nPk+fgLz+9GML2R7ML/EiV/vRO9JhNK5w==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Julius Bairaktaris <julius@bairaktaris.de>
Cc: Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261129212242.3471386-1-julius@bairaktaris.de>
References: <20261129212242.3471386-1-julius@bairaktaris.de>
Subject: Re: [PATCH] mtd: concat: include <linux/mtd/mtd.h>
Message-Id: <179642101219.1389060.9504767364065073956.b4-ty@bootlin.com>
Date: Fri, 04 Dec 2026 22:50:12 +0100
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

On Sun, 29 Nov 2026 22:22:42 +0100, Julius Bairaktaris wrote:
> Since commit 59509da0cb51 ("mtd: Move struct mtd_concat definition to
> header file"), <linux/mtd/concat.h> embeds a struct mtd_info in struct
> mtd_concat, and its declarations use bool, but the header includes
> nothing. It builds only after <linux/mtd/mtd.h> has been included; a
> file that includes concat.h first fails with
> 
>   include/linux/mtd/concat.h:19:25: error: field 'mtd' has incomplete type
> 
> [...]

Applied to mtd/next, thanks!

[1/1] mtd: concat: include <linux/mtd/mtd.h>
      commit: 3461745d980035ab8f93d2aefafb4af942ac51c5

Patche(s) should be available on mtd/linux.git and will be
part of the next PR (provided that no robot complains by then).

Kind regards,
Miquèl

