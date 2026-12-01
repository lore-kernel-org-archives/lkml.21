Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796156131;
	b=sCNnyOg4wUeSuUHPE3A5lQPOS27g4ywaHZ/yO2GS/F+E0VhoFD7MZpvKuYE8v2S3iF5n
	 BjxKxZQWfOFsojA0YFM4UK5K9STXzreLfnB4ZJoBeFVwh3SgLVaN9vZZxoXTmnmkL1MoU
	 u+6sYmxiqNapObqs/6TqzuWhD/bCtSFymC/4IsOVHXT50TVlMKe+aQ/X1Z6k6G04hOaAO
	 Y8J//OLenUG+NpmO0qgYh4hDG6YN14dZWavTOtBoHn5GCHehJNpc4xVvFxlE1XrvuEtt1
	 4nLG8j/DUeTouS1yVI6QeEtQF+wRl1GVRXNZe+F2UUEydmNDzs6P2QZvC6KgouVnuTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156131;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=25e8bF/ISO6QoMebYqpFFBjVxV2yvmr7VR30t5/3DoY=;
	b=g4dCodmVd5jFx/wmV/OtzYtJrhG5aK07xDotlaACKmRva7UHI3yo4RgZ6r2DcQV1DYj3
	 Ru/3M8FmDNIGtkPOXMmWce2KufdX7TkJrnNcAuCYDt3jhsHF182Lmty81xsk8sjPctdIy
	 4x2oMFKCGwgmeDYYlvsDl8+SEj5GgnR34VYKhBpKEME7+RDPP4r228wzIZSFtRxN6EwAV
	 zn62KN6fGWlJf2/MbPvdZ6D5H7uHkJbMEDCOcMGxKG2w3TLDQ8sIoerHRLpsSWIY+1B9R
	 e+29rf3Dm1mQkpmbYeVvNk+0vm4uYNX8VjwQL+x6lpFvH7ZzALQ4eULaxf/0vlSanPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=w0osfZOi;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=2ZTJR7V9;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45318606A337;
	Tue,  1 Dec 2026 20:15:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45318606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=w0osfZOi;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=2ZTJR7V9
Date: Tue, 01 Dec 2026 20:15:27 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796156129;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=25e8bF/ISO6QoMebYqpFFBjVxV2yvmr7VR30t5/3DoY=;
	b=w0osfZOisE1zoCb+zSQMxKuv4n70JKXh6ANpBCU3PN+iiFSjazX4bMxAGQWtWe4Inrsiyv
	sfZ+RvGj00wQMMtLZHcFJtahQj1Se3yADjSzJkTF+dp028v/CF397mgo9fuVW+Dg8VbgsO
	fhnaAHeph/mw8TY37oF5J5IJHfcPObziCVzHBcuEs6VUI1wN2pLnUzJbVr80i+VNTZ4Vnh
	CMBCFCHmgzq+21BHjFN+vczBXOC93j+BfVcPE0IRyOx8Tj4MFsWdpTj27uYKQt3LjSL7UY
	rBAqSapWfTNI11T89zRmEcMsxj1RXRuCt17SenYKNCZjG2KXUMMYAHSCCJVgqw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796156129;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=25e8bF/ISO6QoMebYqpFFBjVxV2yvmr7VR30t5/3DoY=;
	b=2ZTJR7V9A2PHY+Nhs01/pIqVFdB01vnSAr2IWO+wNc0R2KP9I5PNah1AiXDKso4rFXNX0v
	N8o7CSBu0GNSyuDg==
From: "tip-bot2 for Fuad Tabba" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: irq/drivers] irqchip/gic-v3-its: Zero ITTs reused from the ITT pool
Cc: Fuad Tabba <fuad.tabba@linux.dev>, Thomas Gleixner <tglx@kernel.org>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>,
 Marc Zyngier <maz@kernel.org>, x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261130080856.636755-5-fuad.tabba@linux.dev>
References: <20261130080856.636755-5-fuad.tabba@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179615612797.1190409.16251152222279036356.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the irq/drivers branch of tip:

Commit-ID:     853487832e4ed90b588697b938e8e6f9ca2ceefc
Gitweb:        https://git.kernel.org/tip/853487832e4ed90b588697b938e8e6f9ca2=
ceefc
Author:        Fuad Tabba <fuad.tabba@linux.dev>
AuthorDate:    Mon, 30 Nov 2026 08:08:55=20
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Tue, 01 Dec 2026 21:12:23 +01:00

irqchip/gic-v3-its: Zero ITTs reused from the ITT pool

Commit b08e2f42e86b5 ("irqchip/gic-v3-its: Share ITS tables with a
non-trusted hypervisor") moved sub-page ITTs from kzalloc_node() to a
genpool. An ITT freed back to the pool goes to the next device as the
previous one left it. MAPD is then UNPREDICTABLE: "When V =3D=3D 1, the
specified ITT does not contain all zeros" (IHI 0069H.b, 5.3.10).

Zero every ITT that comes from the pool. The ITS then no longer needs
the pages added to the pool zeroed, so drop __GFP_ZERO from their
allocation.

Fixes: b08e2f42e86b5 ("irqchip/gic-v3-its: Share ITS tables with a non-truste=
d hypervisor")
Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
Reviewed-by: Zenghui Yu <yuzenghui@huawei.com>
Reviewed-by: Marc Zyngier <maz@kernel.org>
Link: https://patch.msgid.link/20261130080856.636755-5-fuad.tabba@linux.dev
---
 drivers/irqchip/irq-gic-v3-its.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/irqchip/irq-gic-v3-its.c b/drivers/irqchip/irq-gic-v3-it=
s.c
index 5a1544f..9a1b8da 100644
--- a/drivers/irqchip/irq-gic-v3-its.c
+++ b/drivers/irqchip/irq-gic-v3-its.c
@@ -270,10 +270,12 @@ static void *itt_alloc_pool(int node, int size)
=20
 	do {
 		addr =3D gen_pool_alloc(itt_pool, size);
-		if (addr)
+		if (addr) {
+			memset((void *)addr, 0, size);
 			break;
+		}
=20
-		page =3D its_alloc_pages_node(node, GFP_KERNEL | __GFP_ZERO, 0);
+		page =3D its_alloc_pages_node(node, GFP_KERNEL, 0);
 		if (!page)
 			break;
=20
