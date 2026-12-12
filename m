Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797036400;
	b=gnTob938HRFGzDQnnduVO3IUI3/lu99xr3E6HFoUd+ld0mnwUIV7w/OMdebsXDSI1txN
	 f+mc9DLU+e8ZaL5bNji5WZWlUuWbCYDU1P0tHlE4CmLoXZsh/f4O2338avzCNSxcwrYNB
	 d4CaqE2I6UvzGcHM5qfzTjEKbyCBzZ8MktIxrIQLGl2zPYBxx1FoCK3bh7WGgpyWDwRAm
	 UswVUdxIlN+OxdapOcp0eV5FOLDOSdRj+CCCJX9jn1tB6M7Voep/yqSXRmCLHzYFfUkhj
	 JkbrSDnwcjFf80zjznKG6dLyJ/0r7+yZgAD6ZaXWgom8L3FjUTFbX4NDJj7WjGHbEwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797036400;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=f0Y+IpSvTqyOVNrg1veXUYHnvipxzXornKXEu0YB51c=;
	b=Irr6FX7J9j0zWiIEgxPZlBp8vCbGXon++ZJOhPWzlm1tuUBEjJXraY7wvR4CC2j5VIMz
	 wAJm/VMvrF9BYjjJTstyEdvoH63cB4iTsNJxskYl22HZ9u3moCrpDOvSJttlbxZLwjC4e
	 zfDRcEWp6wQGF4UXXHd2zWy/epR9MyNEEqb134dZcOQANHwS4dnyz52XCNcWn6lGfxH/1
	 nMVCp8vUztiV6mxXWfYvNWXOFH9IjF5x2O5mjuGuULXf+fYPngxPr3s6QKdMi+fy56NMv
	 KjZonyV09LfWySilayFUiKJV7FIPFesDI8aDTbelo+GNXocxfTO6jSG3besSgNLL7Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=qY3rJ2LW;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="taGzCr/5";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 145F4606A31D;
	Sat, 12 Dec 2026 00:46:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 145F4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=qY3rJ2LW;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=taGzCr/5
Date: Sat, 12 Dec 2026 00:46:37 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797036398;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=f0Y+IpSvTqyOVNrg1veXUYHnvipxzXornKXEu0YB51c=;
	b=qY3rJ2LWdYEhy1TTJlzvdB+Tn+nb/mWTcTdGJJdfSGoLTs7oWEAPZe3ibQATH+BiumwghK
	UZXGd4KclMkysWcUsUouI28QnBAx4SH9AdY34Vep6z4P6gFZVK3LsPkaCO5Ov8lPmdOZqF
	U86FYk5Sa9I0KBCYVpvDAiLxIey7RqCu4IwEnRaL/ki/dsyeV7zLJAMtzS69iPfli9pbaw
	jAoZncUlOrqZ+H6j1dSc9jZhRFITK5EEX3BULwewCt1DKBH0bHR5ahc2RY2MfISSwH8CX8
	rC2sPCZUrFDJ2Ii+kQxvbdhLEZlK59qAH9+rXAfdjC2XGdGsE9mZRsuEj9eVpA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797036398;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=f0Y+IpSvTqyOVNrg1veXUYHnvipxzXornKXEu0YB51c=;
	b=taGzCr/54dYM0OyBrFo68ly9Z3IRZJnq4RyiEqAAX/Tsc4qsh6WWNdHdMGjgRbUgqTgaQa
	mGTxDGK1MPGqTpCA==
From: "tip-bot2 for Zenghui Yu" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: irq/drivers] irqchip/gic-v5: Move the ISTE/IST size helpers to
 the shared header
Cc: Zenghui Yu <yuzenghui@huawei.com>, Thomas Gleixner <tglx@kernel.org>,
 Marc Zyngier <maz@kernel.org>, x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261211040141.213-2-yuzenghui@huawei.com>
References: <20261211040141.213-2-yuzenghui@huawei.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179703639783.3159326.15252209978370424722.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the irq/drivers branch of tip:

Commit-ID:     096f601b6fd20840be35e39781302b27b29d5d35
Gitweb:        https://git.kernel.org/tip/096f601b6fd20840be35e39781302b27b29=
d5d35
Author:        Zenghui Yu <yuzenghui@huawei.com>
AuthorDate:    Fri, 11 Dec 2026 12:01:40 +08:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Sat, 12 Dec 2026 01:41:52 +01:00

irqchip/gic-v5: Move the ISTE/IST size helpers to the shared header

Move GICV5_ISTE_SIZE() and GICV5_LINEAR_IST_SIZE() from KVM to arm-gic-v5.h
so that they can be shared by both the host and KVM code.

Signed-off-by: Zenghui Yu <yuzenghui@huawei.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Reviewed-by: Marc Zyngier <maz@kernel.org>
Link: https://patch.msgid.link/20261211040141.213-2-yuzenghui@huawei.com
---
 arch/arm64/kvm/vgic/vgic-v5-tables.c | 4 ----
 include/linux/irqchip/arm-gic-v5.h   | 4 ++++
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/kvm/vgic/vgic-v5-tables.c b/arch/arm64/kvm/vgic/vgic-=
v5-tables.c
index d577e48..ac797ed 100644
--- a/arch/arm64/kvm/vgic/vgic-v5-tables.c
+++ b/arch/arm64/kvm/vgic/vgic-v5-tables.c
@@ -75,10 +75,6 @@ static DEFINE_XARRAY(vm_info);
 #define GICV5_ISTL2E_PRIORITY		GENMASK(15, 11)
 #define GICV5_ISTL2E_IAFFID		GENMASK(31, 16)
=20
-#define GICV5_ISTE_SIZE(istsz)		BIT((istsz) + 2)
-#define GICV5_LINEAR_IST_SIZE(id_bits, istsz)	\
-	(BIT(id_bits) * GICV5_ISTE_SIZE(istsz))
-
 /*
  * The LPI and SPI configuration is stored in the 2nd and 3rd 64-bit chunks =
of
  * the VMTE (0-based). We call this a section here in an attempt to simplify=
 the
diff --git a/include/linux/irqchip/arm-gic-v5.h b/include/linux/irqchip/arm-g=
ic-v5.h
index 34e22e7..734a106 100644
--- a/include/linux/irqchip/arm-gic-v5.h
+++ b/include/linux/irqchip/arm-gic-v5.h
@@ -252,6 +252,10 @@
 #define GICV5_IRS_IST_CFGR_ISTSZ_8	0b01
 #define GICV5_IRS_IST_CFGR_ISTSZ_16	0b10
=20
+#define GICV5_ISTE_SIZE(istsz)		BIT((istsz) + 2)
+#define GICV5_LINEAR_IST_SIZE(id_bits, istsz)	\
+	(BIT(id_bits) * GICV5_ISTE_SIZE(istsz))
+
 #define GICV5_IRS_IST_CFGR_L2SZ_4K	0b00
 #define GICV5_IRS_IST_CFGR_L2SZ_16K	0b01
 #define GICV5_IRS_IST_CFGR_L2SZ_64K	0b10
