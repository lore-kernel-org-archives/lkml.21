Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.245.196.96
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631132;
	b=WwRVDbwwCxoHjR6CcVUtLEsnGAwwJN5fuImZ3p8OCts1lQ6HDK5LnwRQus+z2JKee60k
	 FprIsIhxsOa0KHiwAnFA/e+mhAeF+PwWnRs4CH8vW+Kmec8UWXmuNpG6NgfQ0mxh/mqFP
	 dN5bqcedAj8Fk/Zaqpkg2xEhF/6rf9xoMov6tx1wKPTbUsCk+fvVZEZVE9kJJ1pwZE7+A
	 g5N3Sl8Zn2Q1YiwHKPnK1UmtA6Fkl0APnZf23P+lIjISulKDnDUcoeThBW/vhM7wsxXuI
	 bA1GtMwBKjnO8iXYgonUnRi0UKYd2Xk7O755jEI/uPDVRVh++7yxwTfyFNRKk300QtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631132;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=cUKHGy4o++mKiYUl1gZv+iCHwr9aXtc0zklHl7yW3fw=;
	b=gulnE57VlygM2hMwekkEuctvlO8l7CX/nqKPJuYurm9pof8beB9AZwgEz4nQozl0EDtF
	 e3Ah9ouBQtrzxgB1IwsGAaBXzCVYsY0rigyHBT+AFN2ctmpUAIBLfM8+P0PDfP/mc3LGD
	 qVriYOE/4FfR3h7mHIBM4FE4CqKi5EDjHG8noTosNBKgDeLkMddk7xsP20SF4yON/kn5J
	 XaxgQsMRXxAqJNburxmq7AIeGryzyLQol2YKgskbqAFpL+GM/SGieaevB4/vUfvbQ/wht
	 yOzb2z8Ydf25OPv1PGoZ0E4E3wgMklf8llXmiLhxfU6qf96NkoM67BMjmRTTLytWNow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nod.at;
	spf=fail smtp.mailfrom=nod.at;
	dkim=pass header.d=nod.at header.i=@nod.at header.a=ed25519-sha256 header.s=v1-ed25519-20260901 header.b=ccPo6ZmP;
	dkim=pass header.d=nod.at header.i=@nod.at header.a=rsa-sha256 header.s=v1-rsa-20260901 header.b=OrCx1t0p;
	arc=none smtp.remote-ip=188.245.196.96
Received: from calculus.sigma-star.at (calculus.sigma-star.at [188.245.196.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82669606A31D;
	Mon,  7 Dec 2026 08:12:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82669606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nod.at
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nod.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=nod.at header.i=@nod.at header.a=ed25519-sha256 header.s=v1-ed25519-20260901 header.b=ccPo6ZmP;
	dkim=pass (2048-bit key, unprotected) header.d=nod.at header.i=@nod.at header.a=rsa-sha256 header.s=v1-rsa-20260901 header.b=OrCx1t0p
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20260901; d=nod.at; c=relaxed/relaxed; r=y;
	h=Date:Message-ID:Subject:To:From; t=1796631104; bh=cUKHGy4o++mKiYUl1gZv+iC
	Hwr9aXtc0zklHl7yW3fw=; b=ccPo6ZmPxbARE1LhQ+cRCICv7B/LbM3gFVttkZOgo0z0y8qOyf
	b+NuCpJxjbTyoJjNLQxA6CD55bk+olXgsTAg==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20260901; d=nod.at; c=relaxed/relaxed; r=y;
	h=Date:Message-ID:Subject:To:From; t=1796631104; bh=cUKHGy4o++mKiYUl1gZv+iC
	Hwr9aXtc0zklHl7yW3fw=; b=OrCx1t0p2d1AjW70KV59VIBxqa1V4Vu93vbzUndOkqo8uD90fX
	HxF1s7u62loYyXcXmG2Bi1tF+Imt2abt540N0Oz+jAZjJwedXPabStoAWXxywy69Ekf9MYf5K4J
	rfoCIpydzM3IkKnniG1C8eiy8pz/OUfhe9XrjNW30c5Q+Zi/v8wCzNm6zWIePsi/iIqWsbP1WyP
	imGmCeQmh9tS3d3tDFlHgZThsHw5aF9fEfRb7aCBrbRqaJauv+QzCa07nW6saTEhrkffq+YKYmY
	kXaUouob/wDWNsRUcSLefUPhyDGOgy0vsRF6qQhniSSJ+IzLlGjbgJwMQtJcIucMRDQ==;
From: "Richard Weinberger" <richard@nod.at>
To: "Markus Elfring" <Markus.Elfring@web.de>, "Fil Dunsky"
 <filipp.dunsky@gmail.com>, <linux-mtd@lists.infradead.org>,
 <devicetree@vger.kernel.org>, "Conor Dooley" <conor+dt@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Miquel Raynal"
 <miquel.raynal@bootlin.com>, "Philipp Zabel" <p.zabel@pengutronix.de>,
 "Rob Herring" <robh@kernel.org>, "Vignesh Raghavendra" <vigneshr@ti.com>
Cc: "LKML" <linux-kernel@vger.kernel.org>
Subject: AW: [PATCH v9 3/4] mtd: rawnand: Add Cortina CS7542 controller
 support
Message-ID: <mxczrsgc.6a6ea406-2766-4423-a05d-43b92e3f044b@nod.at>
In-Reply-To: <82937e33-6051-48c7-8fdb-5a20c2549b96@web.de>
References: <20261206-b4-cs7542-nand-v9-3-b79bd1478bec@gmail.com>
 <82937e33-6051-48c7-8fdb-5a20c2549b96@web.de>
Date: Mon, 7 Dec 2026 08:11:44 +0000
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
Content-Transfer-Encoding: quoted-printable

Fil Dunsky,

Am Mon, Dec 7, 2026, 07:39 schrieb Markus Elfring <Markus.Elfring@web.de>:
> I suggest to reduce the scope a bit for the local variable =E2=80=9Cflash=
=E2=80=9D.

Feel free to ignore everything Markus Elfring says.

To quote Google AI Overview on him:
Markus Elfring is a prolific Linux kernel contributor whose patches and mai=
ling list messages are widely ignored=E2=80=94and explicitly filtered out=
=E2=80=94by maintainers like Greg Kroah-Hartman (Greg KH) due to repetitive=
, low-value submissions and uncooperative communication.

Why Maintainers Ignore Him:

- High-Volume, Low-Value Churn. Elfring frequently uses automated static an=
alysis tools (such as Coccinelle) to generate thousands of trivial, stylist=
ic, or micro-optimization patches across the kernel (e.g., removing redunda=
nt return statements or tweaking error-handling goto labels). Maintainers o=
ften view these as unnecessary code churn that introduces regression risks =
without fixing real bugs.

- Ignoring Maintainer Feedback. Over many years on the Linux Kernel Mailing=
 List (LKML), Elfring has repeatedly ignored subsystem rules, formatting gu=
idelines, and direct requests from maintainers to stop sending certain type=
s of patches or to combine related changes.

- Terse and Pedantic Arguments. When maintainers reject ("NACK") his patche=
s or ask for revisions, threads frequently devolve into long, pedantic exch=
anges where Elfring argues over phrasing, mailing list etiquette, or docume=
ntation technicalities rather than addressing the technical feedback.

Thanks,
//richard
