Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834486;
	b=c2E6t4Fmk67TqL21+xKdbsmvAYn3vIzFfII6pfg8OvvP2gqzd73tUaeAMrs/OYN8zqkJ
	 MKARTFkiYjx3IBdnSgB/+s1myGIeWDd2tJeMiHQaEdlL+i6FY+sSXamTIcNXxCiAH8u++
	 08AHXIRPC+IHkIfVvjtOT5eNk25m6T70ow3PnxxN9mA4feBLB6ayPvx0g2SoBqYVURAYb
	 /DdDR8U6XCKHKqT5IV85SVMTOkUuqRBT2OPw/iB+5mnZJCasnauEre6nD+LyJsiRuMk5v
	 vwzAsY9Wcs+20KNblAbWTfOXAUCQP95tGFdfJjSl+NSuRhyIS9NT7jtE9xLQmABySLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834486;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=kviVC4JWl0o9muxNRy3qCE2fX4JYru2uJU+B8ASDZHk=;
	b=TZR67gkObgUtsLdKIeoWEZY4Xljof1WlUX+Mo3gXvWbOf9kmYNlPZlNBF/JIcD+bY+ew
	 /2AgTWwI2yqt7+d2pAaFf5w3C/YKevdhpdG3vM/0j/Dw33NUWfs/FAwkwb/F1sdyGlv9I
	 jEfdUG43dbpxgH6gx27ucWVtEbsaautuy7eflpnQzI7jHvSi7hXzK69xVLvQR+eEmzdrJ
	 z+bTv0g6GOJRX7kDcmqV48irWjo3HjMgc6lRa1DnOBtGAav9RJ2qlKO0Buxa9hOacicei
	 At3Zrq/SLLuP97PWUcZMxKy7fFd4nM3wrTpBk2fRy+7UFyFc1y+b24WX/ZmkCytMuzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=DNalcZrL;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 01919606A6A2
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:41:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01919606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=DNalcZrL
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B2B0B1477;
	Wed,  9 Dec 2026 08:41:22 -0800 (PST)
Received: from e133894.arm.com (e133894.arm.com [10.2.80.62])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id BBD4C3F7B4;
	Wed,  9 Dec 2026 08:41:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796834485; bh=1pmAzMr64M7xPn+Wf6f4nHLlobx52NgJ2xCxjHzN7Ds=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=DNalcZrLBpCYPDIOtp2Y/LyngGTZ5zEEDIG8DUo1fpPnDsfB1p3z2I3p6Ub11M2AD
	 HKtiNI+9rSHSi9LbBetGLmmOSomxQVWOivZia3+3O5Xqk5FS40MS/n/BR9L0IWVilD
	 Ps7Qq7ux3+N03yQxTaWl92p7zi69/hUCnuTVjf3w=
From: Sascha Bischoff <sascha.bischoff@arm.com>
Date: Wed, 09 Dec 2026 16:40:57 +0000
Subject: [PATCH v5 04/13] irqchip/gic-v5: Use linear DT and ITT when L2
 covers all IDs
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
Message-Id: <20261209-host_gicv5_fixes-v5-4-1adf97b363aa@arm.com>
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

The DT and ITT level selector incorrectly chooses a two-level table
when the selected L2 table has exactly enough entries to cover the
full ID space. There are no L1 index bits in this case. ITT allocation
correctly rejects the layout and device registration fails; the DT
path instead allocates an unnecessary one-entry L1 table.

Select a linear DT or ITT when the L2 width equals the ID width.

Fixes: 57d72196dfc85 ("irqchip/gic-v5: Add GICv5 ITS support")
Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
Acked-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
Cc: stable@vger.kernel.org
---
 drivers/irqchip/irq-gic-v5-its.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/irqchip/irq-gic-v5-its.c b/drivers/irqchip/irq-gic-v5-its.c
index 88d18822a1ff4..5f9fa80ea6aa6 100644
--- a/drivers/irqchip/irq-gic-v5-its.c
+++ b/drivers/irqchip/irq-gic-v5-its.c
@@ -337,7 +337,7 @@ static bool gicv5_its_l2sz_two_level(bool devtab, u32 its_idr1, u8 id_bits, u8 *
 
 	l2_bits = gicv5_its_l2sz_to_l2_bits(l2_sz);
 
-	if (l2_bits > id_bits)
+	if (l2_bits >= id_bits)
 		return false;
 
 	*sz = l2_sz;

-- 
2.34.1

