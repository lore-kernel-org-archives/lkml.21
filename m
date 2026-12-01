Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796156136;
	b=qHJR9fmQCFns7CP2BQikuORu0aFrXPKOveX9o4tXdMszEb9lxcU1X6EZzkRLWtSK7p1L
	 mK2KX8ELvUFBK4BS+FB/+FdKS4E46w6BtN8jMhWpXgsvdOtf35+Dc0a+FaGnDCTBUIS45
	 aHHrE3aAndGHZte6sMzoUXGGT8YPGt/gvUb3gS8Jd4t9rRC/uGuh3LGoG3wtKYUQJ0/VA
	 ruVZ0ATOBxf318GmPqJmvgqxhksMAQO5I4Zjvfy6mq0j4UjEen9dtsNaBMD14eGZyrEow
	 pglQtgM84/jEFM66y+Qgt7cMsFUy/auqoFB5ft99CGy5Ihn4KLtBjp/eJWJ0qzPVRQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156136;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=0iZUmi0LI+hW6bx7Aps8It9NokgYAoE5A+p2wUqK7B8=;
	b=46LJWfCktOH0sEl8W7vP32sr3iGBAj4vil9pxAFPzntJPl+UwA/gU/TZoULnju/5J8+0
	 nK7vZrTm7vD+X/u5vy5iZF1+2CCoHMghA68L46nVf/0/KsxT7Eexc/FTIzve+YvCBRdgN
	 S3B2n/N6IlJAENzDRJlV6kDoDBH6DvGrObulWMsXUtPsDAiwoh09iKQM76n6NcAyK55nM
	 JxR2U3xsuN/MZJmKKi/GhUnFMeUWwrNvtvac/rb80SG2/o+u0g/kUfJHriHddVZEA+FzO
	 FccPvnN1Ekv/mS0aquN/cSwGcz4PtpEd5f6SCKH8t4dYMBtWCN6NV20J/UAqpkWxWOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=EVlI69Xy;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=bf+am2+v;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CD80606A32F;
	Tue,  1 Dec 2026 20:15:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CD80606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=EVlI69Xy;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=bf+am2+v
Date: Tue, 01 Dec 2026 20:15:32 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796156134;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0iZUmi0LI+hW6bx7Aps8It9NokgYAoE5A+p2wUqK7B8=;
	b=EVlI69Xy1rJebBBvFXE29cQnptdkCw891tuEi4p7KDFBgX9F9Y1k+pgtrUJrU8D4M0P4eG
	BM1bqCvFEJ0mqBJGfYaZL4R4sSB2iMR5H8AQuQ2YsVZ1rEf2+Et5A0fNEj+y/VmyiD0W4J
	Ty+7UTVEwyHokzTnddCQw75rZeP1Qqm3cKXucCucukN/ndZgSSXqPM27/jjgumHhKNY+JF
	cIrKRrUXY+lSjI6BehiC20VTZhX566pv+o1XzuhC6hyMcN5HjsfHvb33j4+F2OkpFOzzUl
	JoOwCaM4Gj51aDFIncFtVoomWagl55R2kI6df/3ehVc5t/8gd96csSopT8c+wQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796156134;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0iZUmi0LI+hW6bx7Aps8It9NokgYAoE5A+p2wUqK7B8=;
	b=bf+am2+v4LCxob+M5/nPlBcgaa0meXJfbI13xt4ka+gNPPy1z7rq7T0TmePjy2oq4UwbpR
	BWtdpR/FUGKCS6CA==
From: "tip-bot2 for Fuad Tabba" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: irq/drivers] irqchip/gic-v3-its: Order table zeroing before the
 GIC can see it
Cc: Fuad Tabba <fuad.tabba@linux.dev>, Thomas Gleixner <tglx@kernel.org>,
 Zenghui Yu <yuzenghui@huawei.com>, Marc Zyngier <maz@kernel.org>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261130080856.636755-2-fuad.tabba@linux.dev>
References: <20261130080856.636755-2-fuad.tabba@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179615613278.1190409.1337166945094410422.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the irq/drivers branch of tip:

Commit-ID:     3441c4fdcd3822326392e1afd1bdccf8dc72a535
Gitweb:        https://git.kernel.org/tip/3441c4fdcd3822326392e1afd1bdccf8dc7=
2a535
Author:        Fuad Tabba <fuad.tabba@linux.dev>
AuthorDate:    Mon, 30 Nov 2026 08:08:52=20
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Tue, 01 Dec 2026 21:12:23 +01:00

irqchip/gic-v3-its: Order table zeroing before the GIC can see it

The ITS driver allocates the ITS tables and the vPE tables as zeroed
pages. It exposes each table with a single store: a relaxed
GICR_VPROPBASER write with Valid set, the relaxed GITS_CTLR write that
enables the ITS, or a valid level-1 entry for a level-2 page.
However, on a shareable table the zeroing isn't ordered before that
store, so the GIC can read the page's previous contents as table
entries, which the spec makes UNPREDICTABLE (IHI 0069H.b 5.2.1, and
GICR_VPROPBASER.Z in 12.11.39). A level-2 page is exposed at runtime,
when the GIC may already be walking the level-1 table for other IDs.

Add a dsb(ishst) at the end of its_alloc_pages_node(), as
its_flush_cmd() does for a command. The allocator doesn't take a
shareability argument, so the barrier is unconditional. On a
non-shareable table it doesn't hurt.

Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Reviewed-by: Zenghui Yu <yuzenghui@huawei.com>
Reviewed-by: Marc Zyngier <maz@kernel.org>
Link: https://patch.msgid.link/20261130080856.636755-2-fuad.tabba@linux.dev
---
 drivers/irqchip/irq-gic-v3-its.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/irqchip/irq-gic-v3-its.c b/drivers/irqchip/irq-gic-v3-it=
s.c
index 3cf94c2..9f45722 100644
--- a/drivers/irqchip/irq-gic-v3-its.c
+++ b/drivers/irqchip/irq-gic-v3-its.c
@@ -233,6 +233,9 @@ static struct page *its_alloc_pages_node(int node, gfp_t =
gfp,
 	if (ret)
 		return NULL;
=20
+	/* Order the zeroing before any store that exposes the page to the GIC */
+	dsb(ishst);
+
 	return page;
 }
=20
