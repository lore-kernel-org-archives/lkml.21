Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796156130;
	b=x2XD6mT3/43VcHIPzHpt8b14QhSGZBz6oPfejxqU76W2KOT4hpMSKVoofT8Svzpc2Zl6
	 t7UQBew+df6KIfEkfFTpuxvwEvRiZPYW7k6vpde1t1EROV8EtbZPvrKUgTP5Stcmrh1wf
	 QOJufGsfISlh3nzZTks9ckD5q84uYCDSsN+BqtLJvM7eNcMkvodSla8lO4fn8iuVQujD1
	 p9DRx/17R/jDJ9Z/PrpPuimOG01ux36/Camz9DGtFHmsXW+HQuOkEMYw0bLdsMZC/HG3j
	 zZUa0lU+gPs4rtqQ4DnoFE0Xy7qFMu8Xs/YPSJkUt6HjeJjpn368P8DriT37fU7ym5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156130;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=rPQA4ZmLawAVmyx/hINF0SClxuPARLmXD00ikcSGi8A=;
	b=VGnhuSJAEwWd17GXKtTNWk1g2hjoeLJzoOeIXa3kLGXJ7OT3CwOidT+4c/86gXdde5Xr
	 CNNTjryQRBNOtucuhc06wIc9x9WBrWS0irR5YXjOD66e7+E09TYxa1a022L7MBgrpnP1s
	 wPz4CKW1IzHYY0bY1I7WHpcvMy6v0n7ZraDbxbCaNtR+grpZCk//UgBuMElX5UA9bGb8e
	 HhE4cWi8D86XfTmorMI44DEn5HxX58Q7swDmJ1g4YORFly8ZncCoVlXAf4OV6pNKNEMJs
	 PjBmzTFiVkELFSnpIIEMYUg2IhnuyqDy6Tdk0BnLqKFBRMZ4Me2m1Hh8h0c7sp+se0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=GkOYhVEn;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="O/q3aMKd";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACFCB606A32A;
	Tue,  1 Dec 2026 20:15:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACFCB606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=GkOYhVEn;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=O/q3aMKd
Date: Tue, 01 Dec 2026 20:15:26 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796156128;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rPQA4ZmLawAVmyx/hINF0SClxuPARLmXD00ikcSGi8A=;
	b=GkOYhVEnJOIRrmnHFa0Ghkvq0OmQJFDZS+nIlwJkSha3CbJy1e5UbDjq0MyTWbF9FijamQ
	5dHlsvdk9ecbqPbR37bCYWdI471c5ie+AYCtmosKjZver5ZRWCu93cVGpSWpV3puqhZzUl
	Njuv0BrsHiWaQWGziukrkwXu9jFaFE5SV+QUNJp+5xf3MGut48B4enaZPlFsD8eQE6cYHp
	l/LWZSEBODPEqeAMn6APt34TRspf6QwIN34DKbctTS81hHdK0cnxQtGibaUeJIsDolHCdZ
	F/s3ibfOWGJH134qv3BJpka9V1y108FP3B4S591x8drdNLSGoUYCp5pys2C7TQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796156128;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rPQA4ZmLawAVmyx/hINF0SClxuPARLmXD00ikcSGi8A=;
	b=O/q3aMKdGp286qESAZa/vzry4it/Ht+fxdzc6wx7f5LRQYdGjn78o0RQHcN71I1Di89jM2
	txR2wb4y7CH1q6Cg==
From: "tip-bot2 for Fuad Tabba" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: irq/drivers] irqchip/gic-v3-its: Free the page when
 gen_pool_add() fails
Cc: Fuad Tabba <fuad.tabba@linux.dev>, Thomas Gleixner <tglx@kernel.org>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>,
 Marc Zyngier <maz@kernel.org>, x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261130080856.636755-6-fuad.tabba@linux.dev>
References: <20261130080856.636755-6-fuad.tabba@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179615612623.1190409.2349467769646799188.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the irq/drivers branch of tip:

Commit-ID:     67306fd91ba9bc8cadb66c154bb9f0658734a57b
Gitweb:        https://git.kernel.org/tip/67306fd91ba9bc8cadb66c154bb9f065873=
4a57b
Author:        Fuad Tabba <fuad.tabba@linux.dev>
AuthorDate:    Mon, 30 Nov 2026 08:08:56=20
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Tue, 01 Dec 2026 21:12:23 +01:00

irqchip/gic-v3-its: Free the page when gen_pool_add() fails

When the ITT pool has no room, itt_alloc_pool() grows it by a page and
retries. gen_pool_add() fails when it cannot allocate its chunk
descriptor, but its return is ignored, so the page is leaked and the
retry allocates another page to leak, until an add succeeds or a page
allocation fails.

Free the page and fail the allocation instead.

Fixes: b08e2f42e86b5 ("irqchip/gic-v3-its: Share ITS tables with a non-truste=
d hypervisor")
Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
Reviewed-by: Zenghui Yu <yuzenghui@huawei.com>
Reviewed-by: Marc Zyngier <maz@kernel.org>
Link: https://patch.msgid.link/20261130080856.636755-6-fuad.tabba@linux.dev
---
 drivers/irqchip/irq-gic-v3-its.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/irqchip/irq-gic-v3-its.c b/drivers/irqchip/irq-gic-v3-it=
s.c
index 9a1b8da..dc78214 100644
--- a/drivers/irqchip/irq-gic-v3-its.c
+++ b/drivers/irqchip/irq-gic-v3-its.c
@@ -279,7 +279,10 @@ static void *itt_alloc_pool(int node, int size)
 		if (!page)
 			break;
=20
-		gen_pool_add(itt_pool, (unsigned long)page_address(page), PAGE_SIZE, node);
+		if (gen_pool_add(itt_pool, (unsigned long)page_address(page), PAGE_SIZE, n=
ode)) {
+			its_free_pages(page_address(page), 0);
+			break;
+		}
 	} while (!addr);
=20
 	return (void *)addr;
