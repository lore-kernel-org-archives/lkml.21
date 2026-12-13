Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161677;
	b=QEpf77rAUWya5tQmRle1B5EOCz7lp3JZjT6UBWdcwa9y40Udkgd/TaJYOZIpCLc0Crmj
	 F279iVaHOEAF5qcxdQEKKG195d9J5CUFNEoMbOXn/yOmb8/i7YQ3s3CcN7FKFNtbXGGwa
	 5XoeA2B6RvEdH9TKkVljOvG5GeWquGTXVuvnGx9eINXAmCdKecJZZY/zoXHZ1Q6hHxj/K
	 J/7sevbadRSTWnHekPNYGG8H2GZ6rsuSUCpoh6/2FWAzThHUKKHVMs1qlhxa9mBwTyRj0
	 Roa7XibDgj8j89wUgdcV60KpEhpn+XcWLA3KVZ1gEjhOQjzAoT6f/Eckl77YgBVxFww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YPfOIysDLpH7IDRapEBRRSYEA6qvoW3RHl5f0TzPbSY=;
	b=G31Q/51EOhJCUE87do+vAfvYivOYBUXcOu8vG2RaKEYjsypyXVmG9PEAGfyyFNS+Uthq
	 qpAxX9ClujSt33xQAL2UAewa7ySj3DHr/EQO3tgU8nSCxDgyU6m9n9YqjBWLd+muZ6Jxl
	 l/RKrEjI16a0TZd2yHt4Nc2HZNb78xtUlyekEnURQTpouDYXQc975ymiSjwwOFBp0lepQ
	 8juYO8IQCrUfb3PizsWECZyud6lneG8n23OBUmTErOpBb/V92eukI0vtUgMM7/uTQc+al
	 WlMU0BszPuI4UaiQBdfrrKjdVrst5i522e1yNrozwaN08f95Fu2hWVODO29OizPY4tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zw3kSK91;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B13AD60A2625
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 11:34:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B13AD60A2625
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zw3kSK91
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so3051294a12.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 03:34:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161675; x=1797766475; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YPfOIysDLpH7IDRapEBRRSYEA6qvoW3RHl5f0TzPbSY=;
        b=zw3kSK91NTHOKIULZxfVzCuHVtR8nTljKE3dngDhJWHG/NBjNmcybBW/pdpRKm7N70
         6pZsOhINSX3onJGTVDnoO5x2htR4WS7m05yK8q3lOlInFgXOamZkuGhoDGvQyu4uCBYb
         ayc/9aerWfzHe+BkTVfCn85FKtT6q9+bA/Xj1tpZmaSWYhWs4C4kuYLY89yIzEpYHJEO
         Qwx+mrTuRNQA9OGlJEDh49CzTB34ooZjipwp9vajcidN42Eo4ATRJtncFUcyfCBRzX10
         qPKzYVITZ/M7v6dksOZAWNR7nP8Ym/yrw2gvKr4oU+Q/gNdeArN+7zR9/1QNHwM05MX7
         r0lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161675; x=1797766475;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YPfOIysDLpH7IDRapEBRRSYEA6qvoW3RHl5f0TzPbSY=;
        b=uGp/XOU8LsOFjmCbf/A8faNLBRCLfjZuxN1v9kx6Er2clyMo/2cdR53S6m/aXU4IX3
         JPANHQwB0EKstS/DMQJhx0DRKi5RvjDApMaLKxM6SKJ80kT36iQtHgMl8Rx9rUpXndc8
         GFZeM3lWWq8riNcFAG/pbP5zv1FW77fKbWbJTqSGlgI+pntSShA+PSJnRdnjftIYY8eW
         cBzV/2wEhzgJsfpHgKoPtIsWdeMMx6+Z+TrLtIaKZqlSBFNsUqKzg8X4ofYDNF02K41R
         cgWS9vSsNf6WM1B0cCHbuZPI2HBkv2cuqggD4bIsl3lkYd3e5SdiBhDurEkmnybz5tra
         dPRA==
X-Forwarded-Encrypted: i=1; AL+hErFVTzuoKKRr+uR5rO3Fn/cq3kXZdG62SIOC43wT2qMtqWZi7Ga3kt/VgB22rkbIapZfoR6mo/co2+G2Uj8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnzTGVuuojW7ac1M67xx06OLgkwBiJ0uknC7FYBu/LB849nduZ
	kQNxtzonEuOqvXMV0z2noWv9Z3IVRGR08J/MtQYWODgphqdeRWIs6Ns1
X-Gm-Gg: AZFdTZe4Skb/wF5ocRqB/AR4kwHYbHqf/t78zdy6zaOAnzsp6eRxeqWEBVgD2NPwz2p
	KTjecYANhWNuIDAm5CzuPyL0SkdqQTcIzhd8oOrCjZmX8ojx6u7l5jiJnOVJaBFUlbPzXkzV877
	rqcPYXrEExc6JZffs0RzOzmRpklUuDE/w7RERoyxQb4fmYIHGSjEHadQJ9eUo7JNja1RLQSmtzV
	MeZCnmgNHrS1kX3YjTbMZdRK+XUjhqkw1+8xnWoAZQmHfeGun8PDJgwQg396p+rkuInhfggE9KB
	4wgxgkUBH0m7qd3BFj0DSduL1zHaqT3XUHz6ZA3bUeUBAcB0PwDra4l1aWI7ArZPQ3ant0FxIkD
	NWH4soR8qZdiA+b3ijmUzWRizaMpFZzSCoed6EJu1c/DFGfPeCcDrZwr2Mj2gNbwPXBN9IKXyMZ
	CTjul+ubHMoa5+uyR4i87Bla+jUJGUzFYunkRXy/N2tv4wi3aXR6RGWitGkBgCoCVsfOP55hV2/
	EU4yPGcZc0o++HCo22vXK7iJ0ezdHqsAoTJXK4on9KOeisugLOfwsLiqsUnzlLnQ6gHY1MwGHj6
	hNIL/A/F1ZUwjR3PTrop8CXcyw==
X-Received: by 2002:a05:6402:4504:b0:6bc:ab23:6f79 with SMTP id 4fb4d7f45d1cf-6c3c3abc80dmr1455697a12.5.1797161675091;
        Sun, 13 Dec 2026 03:34:35 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40e0fa309sm1031457a12.31.2026.12.13.03.34.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:34 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 11/25] bcma: Reset the second master wrapper
Date: Sun, 13 Dec 2026 12:33:46 +0100
Message-ID: <20261213113411.2139181-12-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213113411.2139181-1-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The d11 core on the BCM47622 WLAN bus has two master wrappers. The
vendor driver puts both into reset and takes them out again, the
second one first. bcma only knew the first one.

Remember the second master wrapper, map it on the BCM47622 WLAN bus
and handle it in bcma_core_enable() and bcma_core_disable().

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/bcma/core.c       | 70 +++++++++++++++++++++++++++++----------
 drivers/bcma/main.c       |  2 ++
 drivers/bcma/scan.c       | 18 ++++++++++
 include/linux/bcma/bcma.h |  2 ++
 4 files changed, 74 insertions(+), 18 deletions(-)

diff --git a/drivers/bcma/core.c b/drivers/bcma/core.c
index 37a5ffe673d5..1cda615a5a21 100644
--- a/drivers/bcma/core.c
+++ b/drivers/bcma/core.c
@@ -9,14 +9,30 @@
 #include <linux/export.h>
 #include <linux/bcma/bcma.h>
 
-static bool bcma_core_wait_value(struct bcma_device *core, u16 reg, u32 mask,
-				 u32 value, int timeout)
+static u32 bcma_wrap_read32(struct bcma_device *core, bool second, u16 offset)
+{
+	if (second)
+		return readl(core->io_wrap2 + offset);
+	return bcma_aread32(core, offset);
+}
+
+static void bcma_wrap_write32(struct bcma_device *core, bool second,
+			      u16 offset, u32 value)
+{
+	if (second)
+		writel(value, core->io_wrap2 + offset);
+	else
+		bcma_awrite32(core, offset, value);
+}
+
+static bool bcma_core_wait_value(struct bcma_device *core, bool second,
+				 u16 reg, u32 mask, u32 value, int timeout)
 {
 	unsigned long deadline = jiffies + timeout;
 	u32 val;
 
 	do {
-		val = bcma_aread32(core, reg);
+		val = bcma_wrap_read32(core, second, reg);
 		if ((val & mask) == value)
 			return true;
 		cpu_relax();
@@ -39,37 +55,55 @@ bool bcma_core_is_enabled(struct bcma_device *core)
 }
 EXPORT_SYMBOL_GPL(bcma_core_is_enabled);
 
-void bcma_core_disable(struct bcma_device *core, u32 flags)
+static void bcma_core_disable_wrap(struct bcma_device *core, bool second,
+				   u32 flags)
 {
-	if (bcma_aread32(core, BCMA_RESET_CTL) & BCMA_RESET_CTL_RESET)
+	if (bcma_wrap_read32(core, second, BCMA_RESET_CTL) & BCMA_RESET_CTL_RESET)
 		return;
 
-	bcma_core_wait_value(core, BCMA_RESET_ST, ~0, 0, 300);
+	bcma_core_wait_value(core, second, BCMA_RESET_ST, ~0, 0, 300);
 
-	bcma_awrite32(core, BCMA_RESET_CTL, BCMA_RESET_CTL_RESET);
-	bcma_aread32(core, BCMA_RESET_CTL);
+	bcma_wrap_write32(core, second, BCMA_RESET_CTL, BCMA_RESET_CTL_RESET);
+	bcma_wrap_read32(core, second, BCMA_RESET_CTL);
 	udelay(1);
 
-	bcma_awrite32(core, BCMA_IOCTL, flags);
-	bcma_aread32(core, BCMA_IOCTL);
+	bcma_wrap_write32(core, second, BCMA_IOCTL, flags);
+	bcma_wrap_read32(core, second, BCMA_IOCTL);
 	udelay(10);
 }
+
+void bcma_core_disable(struct bcma_device *core, u32 flags)
+{
+	if (core->io_wrap2)
+		bcma_core_disable_wrap(core, true, flags);
+	bcma_core_disable_wrap(core, false, flags);
+}
 EXPORT_SYMBOL_GPL(bcma_core_disable);
 
-int bcma_core_enable(struct bcma_device *core, u32 flags)
+static void bcma_core_enable_wrap(struct bcma_device *core, bool second,
+				  u32 flags)
 {
-	bcma_core_disable(core, flags);
+	bcma_core_disable_wrap(core, second, flags);
 
-	bcma_awrite32(core, BCMA_IOCTL, (BCMA_IOCTL_CLK | BCMA_IOCTL_FGC | flags));
-	bcma_aread32(core, BCMA_IOCTL);
+	bcma_wrap_write32(core, second, BCMA_IOCTL,
+			  BCMA_IOCTL_CLK | BCMA_IOCTL_FGC | flags);
+	bcma_wrap_read32(core, second, BCMA_IOCTL);
 
-	bcma_awrite32(core, BCMA_RESET_CTL, 0);
-	bcma_aread32(core, BCMA_RESET_CTL);
+	bcma_wrap_write32(core, second, BCMA_RESET_CTL, 0);
+	bcma_wrap_read32(core, second, BCMA_RESET_CTL);
 	udelay(1);
 
-	bcma_awrite32(core, BCMA_IOCTL, (BCMA_IOCTL_CLK | flags));
-	bcma_aread32(core, BCMA_IOCTL);
+	bcma_wrap_write32(core, second, BCMA_IOCTL, BCMA_IOCTL_CLK | flags);
+	bcma_wrap_read32(core, second, BCMA_IOCTL);
 	udelay(1);
+}
+
+int bcma_core_enable(struct bcma_device *core, u32 flags)
+{
+	/* Like the vendor code: second wrapper first */
+	if (core->io_wrap2)
+		bcma_core_enable_wrap(core, true, flags);
+	bcma_core_enable_wrap(core, false, flags);
 
 	return 0;
 }
diff --git a/drivers/bcma/main.c b/drivers/bcma/main.c
index 4b35604260b7..9b67b3db6ae0 100644
--- a/drivers/bcma/main.c
+++ b/drivers/bcma/main.c
@@ -123,6 +123,8 @@ static void bcma_release_core_dev(struct device *dev)
 		iounmap(core->io_addr);
 	if (core->io_wrap)
 		iounmap(core->io_wrap);
+	if (core->io_wrap2)
+		iounmap(core->io_wrap2);
 	kfree(core);
 }
 
diff --git a/drivers/bcma/scan.c b/drivers/bcma/scan.c
index 7c4dbac4206d..70a037addedf 100644
--- a/drivers/bcma/scan.c
+++ b/drivers/bcma/scan.c
@@ -185,6 +185,12 @@ static int bcma_scan_xlate_core(struct bcma_bus *bus, struct bcma_device *core)
 			goto out;
 	}
 
+	if (core->wrap2) {
+		core->wrap2 = bcma_scan_xlate(bus, core->wrap2);
+		if (!core->wrap2)
+			goto out;
+	}
+
 	return 0;
 out:
 	bcma_warn(bus, "Core 0x%03X is outside of the bus window, skipping\n",
@@ -446,6 +452,8 @@ static int bcma_get_next_core(struct bcma_bus *bus, u32 __iomem **eromptr,
 			} else {
 				if (i == 0 && j == 0)
 					core->wrap = tmp;
+				else if (i == 1 && j == 0)
+					core->wrap2 = tmp;
 			}
 		}
 	}
@@ -484,6 +492,16 @@ static int bcma_get_next_core(struct bcma_bus *bus, u32 __iomem **eromptr,
 				return -ENOMEM;
 			}
 		}
+		/* Only tested on the BCM47622 WLAN bus so far */
+		if (core->wrap2 && bus->embedded_wlan) {
+			core->io_wrap2 = ioremap(core->wrap2, BCMA_CORE_SIZE);
+			if (!core->io_wrap2) {
+				if (core->io_wrap)
+					iounmap(core->io_wrap);
+				iounmap(core->io_addr);
+				return -ENOMEM;
+			}
+		}
 	}
 	return 0;
 }
diff --git a/include/linux/bcma/bcma.h b/include/linux/bcma/bcma.h
index 74ff88ef0bec..aa306df8a53d 100644
--- a/include/linux/bcma/bcma.h
+++ b/include/linux/bcma/bcma.h
@@ -281,9 +281,11 @@ struct bcma_device {
 	u32 addr;
 	u32 addr_s[8];
 	u32 wrap;
+	u32 wrap2;	/* second master wrapper, 0 if none */
 
 	void __iomem *io_addr;
 	void __iomem *io_wrap;
+	void __iomem *io_wrap2;
 
 	void *drvdata;
 	struct list_head list;
-- 
2.56.1

