Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796156136;
	b=MlhhAGCxmsp05kSeKJ8UICtXNsjgx/wpyyqgIK8x+Cz4wK2tgVDnjpJNVq84Rt85O3yK
	 aPN2axztWJGgLqBYc7pFERrMeBSE0bBCymtdHuilam1JiCIL0mpgdv4meU/gBnIEmt0QY
	 iCqE2G7WrM17BORjsE/S+BszMszG7ebiwWY/Lm7M206UyTeu0tWvJS0w1hl16C+gKAmsu
	 /h1uqVf+Khy7Cg3kygR749FeMd5y6h7gOg9V6ns1EDxVH7YRgvP/zJJTEoRzVMCn2jeQ/
	 k+2IHgukKT1ZHUVxuSaebsfSNxw83I2TuR8yLwKjjZwwF4PiIPNlnH9uoclqugjGIqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156136;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=k1N0q1ZuwlCcZvzoAwOZZX1MzogNqHpAvgYUCmZjdYg=;
	b=uYCks2R+BRsbOhuN5q9fGKDlCFUC9NPUv6ezF5H6rMcN+vouvu+RoOLFvY9qIFjlr/0c
	 8tfqXHz7qDr6GiJs6qT3KFQq+t671FbrvxE5mgNvRMNPIc6/NuTbCTkWDDlllU8aaUOI5
	 EVEx/cILUHWQTWBW0lUf6FCuMCuU4nLVAz8Q/HFtIFjNHQCOmDiDldeNvkltV+B5heV4r
	 ftIcFkCA5L5jMD9UudOwPLEVSf0Ik3O/jh0svhQJHnoYsDZ5OapaWCTRSek6X3d0t69sa
	 tMxx7kBtreh5eBoIla7NGN23hznmAxBDrT82DsI7x1x03Cnzru/PS6mORHKgMjs0Cfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=kb2O54Jk;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="qfF/gKzt";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84777606A683;
	Tue,  1 Dec 2026 20:15:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84777606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=kb2O54Jk;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=qfF/gKzt
Date: Tue, 01 Dec 2026 20:15:31 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796156132;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=k1N0q1ZuwlCcZvzoAwOZZX1MzogNqHpAvgYUCmZjdYg=;
	b=kb2O54Jk4h4sD92uvnTn4pP7KMlb7HYSf8hjG53KbeZ5QK7VOm1qO01Tha5ud/L7yHBOvg
	InNfZJoCKOo6giGJcktXJrM8A4EJcTC/+KrqR9Fs+PvoNcMUWj5T7hx3bnzz1NXVmrWJ5I
	XE115NT0Q4YiWQ75Tubl30C99nSkn+bMIDkxbnFQ25gaOe/G7D4kc1fLALF5s4kc5yvzN3
	Ku0o/tuTP2UWG4ahuezGsfqIAHM66M7RsyEcTb1aedQ8H6mYGO5Hg1adXEaB5fnczfqIqw
	P2ti5btTe765DA7Zv6V5yqhhqBOe8UyA8PKJaCitsJWpXQGR2Ptx2svHkVccJA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796156132;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=k1N0q1ZuwlCcZvzoAwOZZX1MzogNqHpAvgYUCmZjdYg=;
	b=qfF/gKztYkuN8k42278T53dv2PH4+be92i81YKHs8whNWN/TESqEs9iVeLwJPaqom7i4zB
	kqpvAeBJKj3ezrAA==
From: "tip-bot2 for Fuad Tabba" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: irq/drivers] irqchip/gic-v4.1: Clean the vPE table to PoC
Cc: Fuad Tabba <fuad.tabba@linux.dev>, Thomas Gleixner <tglx@kernel.org>,
 Zenghui Yu <yuzenghui@huawei.com>, Marc Zyngier <maz@kernel.org>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261130080856.636755-3-fuad.tabba@linux.dev>
References: <20261130080856.636755-3-fuad.tabba@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179615613123.1190409.16951133943376964608.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the irq/drivers branch of tip:

Commit-ID:     4f0f7f9f2f47dd350ab62b003f544e5810dd8ba3
Gitweb:        https://git.kernel.org/tip/4f0f7f9f2f47dd350ab62b003f544e5810d=
d8ba3
Author:        Fuad Tabba <fuad.tabba@linux.dev>
AuthorDate:    Mon, 30 Nov 2026 08:08:53=20
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Tue, 01 Dec 2026 21:12:23 +01:00

irqchip/gic-v4.1: Clean the vPE table to PoC

On a GICv4.1 system, allocate_vpe_l1_table() sets Z and Valid in
GICR_VPROPBASER and points it at a freshly zeroed vPE table, but leaves
the zeroes in the CPU's cache. A redistributor that accesses the table
as non-shareable reads it from memory, where it might not be zero, and
the spec makes that UNPREDICTABLE (GICR_VPROPBASER.Z, IHI 0069H.b
12.11.39).

Clean the table to PoC unconditionally, as the driver does for the
pending table. Testing rdists_support_shareable() isn't enough, since
GICR_VPROPBASER can read back as non-shareable even when the helper
returns true. allocate_vpe_l2_table() already cleans the level-2 pages
in that case. A vPE table inherited from an ITS is cleaned by
its_setup_baser() when the ITS is non-shareable.

Fixes: 5e5168461c22c ("irqchip/gic-v4.1: VPE table (aka GICR_VPROPBASER) allo=
cation")
Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Reviewed-by: Zenghui Yu <yuzenghui@huawei.com>
Reviewed-by: Marc Zyngier <maz@kernel.org>
Link: https://patch.msgid.link/20261130080856.636755-3-fuad.tabba@linux.dev
---
 drivers/irqchip/irq-gic-v3-its.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/irqchip/irq-gic-v3-its.c b/drivers/irqchip/irq-gic-v3-it=
s.c
index 9f45722..2137b04 100644
--- a/drivers/irqchip/irq-gic-v3-its.c
+++ b/drivers/irqchip/irq-gic-v3-its.c
@@ -3007,6 +3007,9 @@ static int allocate_vpe_l1_table(void)
 	pa =3D virt_to_phys(page_address(page));
 	WARN_ON(!IS_ALIGNED(pa, psz));
=20
+	/* Make sure the GIC will observe the zeroed table */
+	gic_flush_dcache_to_poc(page_address(page), np * PAGE_SIZE);
+
 	val |=3D FIELD_PREP(GICR_VPROPBASER_4_1_ADDR, pa >> 12);
 	if (rdists_support_shareable()) {
 		val |=3D GICR_VPROPBASER_RaWb;
