Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834500;
	b=hc2uw7k+Vl6jVvUYU4oiR02UBnuQoC4KpNZbIMAgrQHWStIdfT3wI1HD5w3fIIizClUR
	 GiLDpOrS1JTtOaZg2nvl+3Kw0+Dq8EvJoL1GDI5atJ6rv7V7qbXBa8HyGuc4cvYa1tJvV
	 vL26phwOFOoj2mtZqiobb0pAPmsj+5xgbfkc/i0V12sQnV5f6o1/BwhQqOg784vBZWrDp
	 Fsi/zXcGOZggOiLOgbn4mo/G1AiyWBPkj5JXznlTpWpiXhceUU+rdW4N/PH1qTH4pSjQt
	 o56CI7Hq52xaiWA4FIy55xjva1K4fxoX5foiZJzWxFQPKFi5RFV75TqghuJmZSk6kWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834500;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=iNoTqzDKw64R6fPWNtmP+/I7biPqR+qT38Af2rSUtpw=;
	b=lXs80dLmdL2m/7IbB1LLCI/MDlhwbXkALwUvamflX6ZN9Kst8hMPiQ4ksM/eC2wz20R1
	 UW1mHrd5J6mUF0SMAt1unfEaVV1UI1TVSz2n7sWJcZpDAgYGowuge3fxfyYeBKP6FeFGH
	 IrJlvuW65pHuE3LMVOQ/b4lp94lene5GUIQG9ZMSl9ezbR3fSWQ1OBcTXN1AJAIgP2jlg
	 6CylPCVGqik62FKFuDi9gdRBA7Tk5cCSTfXBoQdiJH8a8jQ9fklhy3qRNDYYe5eJcXiu9
	 5G0fZLM8jOZUAMSY149uitPbjbc+UM0Cs3+g0QKTLbBTnuILXfn9r9iK9sESlOBoaPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=HLWXQE8M;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4DDD460A6F64
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:41:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DDD460A6F64
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=HLWXQE8M
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E3D061691;
	Wed,  9 Dec 2026 08:41:36 -0800 (PST)
Received: from e133894.arm.com (e133894.arm.com [10.2.80.62])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id EBCAA3F7B4;
	Wed,  9 Dec 2026 08:41:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796834499; bh=C8CcUWU8pU6Up0wfGwDluugDCobiblF3ImcmE9V1gAY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=HLWXQE8MGhhw4dQJzDyAEkHzFkXQ8bK2IkQoiF2GvLIuK0ynJKna+WdBVlXu+TjNM
	 yB0iFxFEJck5gUUA5PCNLODhV7pPwUA0JIcR8xzwfHHGPAzCRBGvsFf16xRjarpZvY
	 Vm5KrW+5BsQKyBoeFW6VW4J18TDEbWjAZT4VVpEk=
From: Sascha Bischoff <sascha.bischoff@arm.com>
Date: Wed, 09 Dec 2026 16:41:04 +0000
Subject: [PATCH v5 11/13] irqchip/gic-v5: Clean a level 2 device table
 before making it valid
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-host_gicv5_fixes-v5-11-1adf97b363aa@arm.com>
References: <20261209-host_gicv5_fixes-v5-0-1adf97b363aa@arm.com>
In-Reply-To: <20261209-host_gicv5_fixes-v5-0-1adf97b363aa@arm.com>
To: Marc Zyngier <maz@kernel.org>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
 Timothy Hayes <timothy.hayes@arm.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, 
 Jonathan Cameron <jic23@kernel.org>, 
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Fuad Tabba <fuad.tabba@linux.dev>, 
 Sascha Bischoff <sascha.bischoff@arm.com>
X-Mailer: b4 0.15.2

From: Fuad Tabba <fuad.tabba@linux.dev>

gicv5_its_alloc_l2_devtab() allocates a zeroed level 2 device table and
writes the level 1 DTE that points to it with VALID set. Unlike the
other ITS tables, the new table isn't cleaned to the PoC first. On a
non-coherent ITS, the zeroes can still sit in the CPU caches when the
ITS reads the table, so it can take stale memory as a valid level 2 DTE
for a DeviceID that nothing has registered.

Clean the table before the level 1 DTE is written.

Fixes: 57d72196dfc85 ("irqchip/gic-v5: Add GICv5 ITS support")
Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
Acked-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
Cc: stable@vger.kernel.org
---
 drivers/irqchip/irq-gic-v5-its.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/irqchip/irq-gic-v5-its.c b/drivers/irqchip/irq-gic-v5-its.c
index 229713b3fd4da..d2fb2835c164f 100644
--- a/drivers/irqchip/irq-gic-v5-its.c
+++ b/drivers/irqchip/irq-gic-v5-its.c
@@ -433,6 +433,8 @@ static int gicv5_its_alloc_l2_devtab(struct gicv5_its_chip_data *its,
 	if (!l2devtab)
 		return -ENOMEM;
 
+	gicv5_its_dcache_clean(its, l2devtab, BIT(span) * sizeof(*l2devtab));
+
 	its->devtab_cfgr.l2.l2ptrs[l1_index] = l2devtab;
 
 	l1dte = FIELD_PREP(GICV5_DTL1E_SPAN, span)			|

-- 
2.34.1

