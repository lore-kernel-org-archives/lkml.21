Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834492;
	b=hnlnsQ7gzKQbmgAoYnn2OJuYYpE8Qm9PWgA3hFS4VvL/jFguNPK8VkPh77r+yBuwNmE9
	 2H5Fw+DuKJrE3xhpCQ2NBm3v0V4sU02CLzERFpSg/wqc3lyd0qgghuq5u5IXsDZtcCA5E
	 QEVM5wwxPbnFHqb6Ff3C39mU6M2GdVPoDeAHVkjnL3cBS+yj2RsfCN+R8Mw8f1rBSRHoX
	 W+1MgOWnNHPXYFLadDL8rSZZ8yZ4+HqqOH96CcrUlPvSA0FsimiIwT3QMcCrFofOwVI82
	 p7UaT6a8icLpATHRO0CylCkvoAb4J+/YizSBx05SJ4CfjF11l5BXT37xYXYf2ViiMbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834492;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=s9OiK7XZbqN58k/1AOeZ3vf4lErjkhfMsq4l7s8jCZ8=;
	b=iLZ/WJxpw7rXzkIqQdrXTUsjvXbw9/5lyqOwQVDp/UyFoYtZj4rbf0elNec3lWD/C+Rl
	 xPM54oaLRsENruGpBIgslZYWl89E8ceT/ldIm4BoJxVjzJXo0naJqyvrcbOK7bA36dESl
	 VVdjGCyB0UVeXQwNY+hf4sLCh2DqpbgTWvrEc2AZ/csZK2Z629rmT9r9wz0KlVAOq5Cwv
	 UoGd7tpERUfV3zRfD/lYEgeSK3DveTN8y3zXGkzu6JM8IzUDUmy/TXe6T5MQwzrU5N9Nj
	 Smp6MsHSjk9hO141UcqzXvJor98MJaXBgp0r0k0TwtpSlONdqJD1y7RIcVX8DFe8pIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=NycRRlXd;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1D47260A5BDC
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:41:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D47260A5BDC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=NycRRlXd
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C7F9E1476;
	Wed,  9 Dec 2026 08:41:28 -0800 (PST)
Received: from e133894.arm.com (e133894.arm.com [10.2.80.62])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D06673F7B4;
	Wed,  9 Dec 2026 08:41:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796834491; bh=Al4xsptWr+4iWLgzFm8fc+KePHps6bOzxxpz02r3Bko=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=NycRRlXdoqPROQhIB5HCOFpgW9mtvK3ORtuKhI+smjv25c9+wDzNbXaAw+Sw3iIwj
	 H//UVdOKY1RkKJQPvpFJ1LcurWBZKMSW+i3bwrWhc/FQ8fDiZXr63iXFh4qie2mflc
	 yJ+DbkIJk0luUyxBXqNy7zeftJCZP+SBTgVvqgn4=
From: Sascha Bischoff <sascha.bischoff@arm.com>
Date: Wed, 09 Dec 2026 16:41:00 +0000
Subject: [PATCH v5 07/13] irqchip/gic-v5: Invalidate ITS device cache
 before freeing ITT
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
Message-Id: <20261209-host_gicv5_fixes-v5-7-1adf97b363aa@arm.com>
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

A cached device table entry can still reference the ITT after its
memory is freed via kfree(), even if the DTE has been marked as
invalid. Once the memory has been released, it could be reallocated,
and it would be unfortunate for the hardware to interpret this as a
valid ITT.

Invalidate the device cache and wait for completion before freeing the
ITT during device teardown.

Fixes: 57d72196dfc85 ("irqchip/gic-v5: Add GICv5 ITS support")
Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
Acked-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
Cc: stable@vger.kernel.org
---
 drivers/irqchip/irq-gic-v5-its.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/irqchip/irq-gic-v5-its.c b/drivers/irqchip/irq-gic-v5-its.c
index 876437017ccc5..dce5bfd1a78dd 100644
--- a/drivers/irqchip/irq-gic-v5-its.c
+++ b/drivers/irqchip/irq-gic-v5-its.c
@@ -556,6 +556,7 @@ static int gicv5_its_device_unregister(struct gicv5_its_chip_data *its,
 				       struct gicv5_its_dev *its_dev)
 {
 	__le64 *dte;
+	int ret;
 
 	dte = gicv5_its_devtab_get_dte_ref(its, its_dev->device_id, false);
 
@@ -568,9 +569,10 @@ static int gicv5_its_device_unregister(struct gicv5_its_chip_data *its,
 	/* Zero everything - make it clear that this is an invalid entry */
 	its_write_table_entry(its, dte, 0);
 
+	ret = gicv5_its_device_cache_inv(its, its_dev);
 	gicv5_its_free_itt(its_dev);
 
-	return gicv5_its_device_cache_inv(its, its_dev);
+	return ret;
 }
 
 /*

-- 
2.34.1

