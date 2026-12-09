Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834494;
	b=lGMoLYawOPBUishI6ER0qwmZ+nAUBHotzVIu++xKwxXV8GTms6box+MUjWy2S7xje429
	 6+Xn1E2mSYr5F9xVX2P+4Is2P0U7OTnTOIfVMmsATh+WCfE/X8fDKS4VJGeZd+msJ6aXW
	 ssNgCpW2bpm0Gg2zIuFaqPUJS4V5hIpoiogXAniaPSafNE1ZyavTKx/os6L/rWPQpRs9U
	 BNI26IbpK4j83V6+gHPD4UZdgxEQKRixGGt1V+0xCH6FuLjCYzmqK3ddUXtHfgwgoMD4z
	 vZyOZQ2xDwkT8RbsMkEhdg797CGLNWHAvSmo/Ld9sF+CK0XgE2N4XDcZMSBwqXsFYMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834494;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=VT9LkqhzOHQFN1iDCtpH+zfPydJuyCt/H8xiuwTa2l4=;
	b=qj9Z23tPhqKUEiEn7g68scBl5Xjf7dsWMjJ7BYqH07B1T8+FPoRlLH8Rns7lZVttUYAE
	 2zh7rqD2cwvUmWyVMVfs/TZ4PIszxPvynox2P4B/VrONCr6LHJoVDOVkpqaVZ0E/NXl1r
	 0ckG9U3x68/nDJVmYyC6WRHv79v4nI9bUx1m+aDUihkmrN725aGttBX5qxJmfNDePxpWs
	 JaP8A9HRKPdnMgzh6OtweDXkiystKDX8ekO/27dU9H7KMp2ZcugB6Ru98InDo3mnzCrZo
	 QjKNW0w5jINIKFc7EBC8pcB8Co7pfhNsQNvOy8hv6rL87l9SpvfFfeUnXjrjMBUEnWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="U/WPvAic";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2B92460A6F44
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:41:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B92460A6F44
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=U/WPvAic
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id CC4691691;
	Wed,  9 Dec 2026 08:41:30 -0800 (PST)
Received: from e133894.arm.com (e133894.arm.com [10.2.80.62])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D725A3F7B4;
	Wed,  9 Dec 2026 08:41:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796834493; bh=LmRLuNdc3fqPSsO8HRh9mu6qoDE7vVRq+38FFP+zYgw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=U/WPvAic2/3+q2wC0DLXl5agJFjdn73yTgk3bIGHdw9eZgVOucluEtrORsqyV1tBn
	 gwcw7hrOXDaTrUoKad80TSlD9A1rEVY5vqPPK/vNq5UOYVIf2PuiENJ2vc9fqKADkb
	 GUoOFy6mpB7wKuPT5zGu0THNnrdD8788AXWa8qR0=
From: Sascha Bischoff <sascha.bischoff@arm.com>
Date: Wed, 09 Dec 2026 16:41:01 +0000
Subject: [PATCH v5 08/13] irqchip/gic-v5: Clean the allocated linear device
 table size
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
Message-Id: <20261209-host_gicv5_fixes-v5-8-1adf97b363aa@arm.com>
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

When the linear device table exceeds the kmalloc limit, the driver
caps the DeviceID width before allocation but keeps the original size
for cache maintenance. On a noncoherent ITS, this cleans beyond the
allocated table.

Recalculate the size after capping the DeviceID width.

Fixes: 57d72196dfc85 ("irqchip/gic-v5: Add GICv5 ITS support")
Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
Acked-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
Cc: stable@vger.kernel.org
---
 drivers/irqchip/irq-gic-v5-its.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/irqchip/irq-gic-v5-its.c b/drivers/irqchip/irq-gic-v5-its.c
index dce5bfd1a78dd..819eb55092a3b 100644
--- a/drivers/irqchip/irq-gic-v5-its.c
+++ b/drivers/irqchip/irq-gic-v5-its.c
@@ -594,14 +594,14 @@ static int gicv5_its_alloc_devtab_linear(struct gicv5_its_chip_data *its,
 	 * kmalloc limits so that the system can chug along with a linear
 	 * device table.
 	 */
-	sz = BIT_ULL(device_id_bits) * sizeof(*devtab);
-	if (sz > KMALLOC_MAX_SIZE) {
+	if (BIT_ULL(device_id_bits) * sizeof(*devtab) > KMALLOC_MAX_SIZE) {
 		u8 device_id_cap = ilog2(KMALLOC_MAX_SIZE/sizeof(*devtab));
 
 		pr_warn("Limiting device ID bits from %u to %u\n",
 			device_id_bits, device_id_cap);
 		device_id_bits = device_id_cap;
 	}
+	sz = BIT_ULL(device_id_bits) * sizeof(*devtab);
 
 	devtab = kzalloc_objs(*devtab, BIT(device_id_bits));
 	if (!devtab)

-- 
2.34.1

