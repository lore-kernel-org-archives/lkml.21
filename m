Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797545603;
	b=pwxRKsUrEnPvkmX8I1IAN6cvq1+fxyDtIRnG4gflE/auzunU99JsK3lHXkq2Cx6BLymc
	 ai0sxzc9P8vAATmL8fp6ENuSaTIFBajFsMwrwbQFNSiodwTaqbc3M9t7lZPJXehN3+NVX
	 rAaLoBEjGFG6XwVHhbEUq2aGd4QkOCeuvIKAgT2aoVfDC5Xh6NeoabLwTQSZC53m5zge6
	 TI6Z+aT0r3DWzNOKYvDy0X5mvfNyn2CbGKdbIcaiH/YNcUr47nzUr7z4S7Px9ccoyWmWr
	 lBaH6d9o8NwqepitdSREvJVhT8da8H7wN7wa5sngIvGYb+GMPzbqqmCpFCUmUjoN4lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797545603;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=US8hfYF1gWurrnNk8u8w+LLeUUHVivwv5wnIjDYlUMw=;
	b=ZCCrFPgJ1GraWHHowgK0Fhjf+Oz9Qq2NhsdsxElbNoTGTHXH4JTq63/5fA236Yedt1u9
	 MZVOP20qt9Wnfg/CuYhPi9QCR2L3gHWbFzOhiRThzeXuAi6QDKzRVIf+N8w5kynRwD34A
	 14XzfogXykXmg08/WZCTeuBErhr3vkPQosYKO8L71x5u9fjRApfIjSUfEdTqT+58JuyLz
	 SJmE7pf93qVFm9lEe/VfgKse2boFvqcs/RoicISqh9tNutAi5I0cj+J1lFTUtF1sS6T3X
	 n1hH33LyGT3tRGkQZy2Dxo2a1HmQ/VvLVv+LbOfPNB6MMEZzuAZ4U8aSq+FUOb3c29w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ky4QGsal;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5320606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:13:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5320606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ky4QGsal
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b40e7f4fa2so1663154a91.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:13:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797545601; x=1798150401; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=US8hfYF1gWurrnNk8u8w+LLeUUHVivwv5wnIjDYlUMw=;
        b=Ky4QGsal80864cSb8+BiBaARwf88Zn7duLG4pDmGOtSrD8ZPtRqLJ4eih8bUX+UZdI
         /ujqeMM4ffZKJZqjZxTRHlxUP5S2i1BBrruf3IvKOKZtFF4s0a08MQEHNX8+GQ9km8go
         37RlX14mXoIBl+GUsvbP/uJMogwCLQJ/H7MKFRWcZaaWH9yvYD9d1zcl0FNftx+x8Ons
         TU258sw7OynGhmJQKY0VeE5rfr6KNi3Ro2qZZpWKExjGiVFy0lJz7Lpj27D+RaL+HcUk
         pQMnbh7CumkcavxSZWLwmWNqCIeABQnbGcNJ7e7U9D/wQmsp7gDVoRiySN6GS5jik0sC
         6z+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797545601; x=1798150401;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=US8hfYF1gWurrnNk8u8w+LLeUUHVivwv5wnIjDYlUMw=;
        b=h5npQlMXksMJw3zJiQieyn15REdt58ctT2CNNbBKA6BPk0PNdXTGwMur1EnGu0dnNX
         FmEMOrEt5PkvJB6AY3Hc69MgoxbLR58RyG01xz70HGOMx63n8ZRrf4ImssNUcFMIyLnV
         eBFYRn4ZTPjgNZNh+xjio9R7n430/20WbntU1ljv28DiL2+4Lt4HmrkP4Ny+T3zq0WDn
         S87NzWgk8xD9KAz9ZWmwNwOc3G5yhQhrXV2szRPe4giS1jCMOmw59RPAyFQZxwescc7O
         ZcCl4D9I6MTn61bf+IB8ePiHFCgN8BVvLIQtLuLgbRkYO7Sn9Z0OgzoaKMZlPbPMf5LL
         IUGw==
X-Forwarded-Encrypted: i=1; AL+hErH3Q0gebZMGdx/MsDSvsXPHs6Ieyk9kwapIjJtvW4x3Mg69nfj5EUX79zOEloELjm2Q9ivyEZQFCW6vmiY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvs14NIx+BZF2FqhDAgGiJC35Bg3F5734gLdTn2THRkjMqxtik
	k9fvJ6ipOca8z1R/YuncWbM5wUNgBeggue+cOwtoWjOyQL8INs1G5fTfHU0mm4CWpoQyGuH+dn/
	2TbstUuHxyIsr2F7gfpD+WXCjvUpv0UClxw==
X-Received: from pjbnp18.prod.google.com ([2002:a17:90b:4c52:b0:3b4:f037:c63a])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2681:b0:3b4:e19:e127 with SMTP id 98e67ed59e1d1-3b9700298a0mr2740772a91.63.1797545601001;
 Thu, 17 Dec 2026 14:13:21 -0800 (PST)
Date: Thu, 17 Dec 2026 22:13:20 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217221320.2220719-1-rathodpriyank@google.com>
Subject: [PATCH] PCI: Keep first-pass assignments when only optional resources fail
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: "=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In __assign_resources_sorted(), the early-exit check when only optional
resources fail in pass 1 is gated on list_empty(realloc_head).  Because
optional resources (SR-IOV VF BARs, disabled Expansion ROMs, and bridge
windows with add_size) populate realloc_head, an optional failure falls
through to release assigned resources and repack them in LIFO order via
reassign_resources_sorted(), fragmenting tight windows and causing
unrelated VF BAR assignments to fail with -ENOMEM.

- Track whether pass 1 applied realloc_head and restore unassigned
  save_head entries before inspecting failures so purely optional bridge
  windows return to size 0 for pci_resource_is_optional().
- Take the early-exit path whenever pass 1 applied realloc_head and no
  required resource failed, removing only this bus's entries from
  realloc_head.
- When falling through after pass 1 applied realloc_head, compute
  fail_type from required failures only and drop unaffected unassigned
  optional resources from realloc_head.

Fixes: 2499f5348431 ("PCI: Rework optional resource handling")
Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
Notes:
I originally hit and verified this fix on real x86_64 and arm64 servers
with a multi-function SR-IOV NIC (75+ VFs with 64-bit above-4G VF BARs
and an optional 32-bit Expansion ROM) during sysfs remove, Secondary Bus
Reset, and PCI rescan: without this patch, failing to place the optional
32-bit ROM caused already-assigned 64-bit VF BARs to be released and
repacked in LIFO order, failing subsequent SR-IOV VF enablement with
-ENOMEM; with this patch, first-pass VF BAR assignments are preserved
and VF enablement succeeds.

I also reproduced and verified this exact commit on QEMU q35 with:

  00:02.0 Root Port (32-bit window fe800000-fe9fffff,
                     64-bit pref window fc00000000-fdffffffff)
   01:00.0 Switch USP -> 02:00.0 Switch DSP
    03:00.0 igb (SR-IOV, 2MB Expansion ROM added after boot)

followed by removing 01:00.0 and rescanning (the 2MB ROM does not fit in
the DSP's 1MB non-prefetchable window):
- Before: bus 03 released all 5 assigned MMIO BARs and swapped VF BAR 0
  and VF BAR 3 during LIFO repacking.
- After: only the optional ROM fails on bus 03, 0 assigned BARs are
  released, all BARs keep their first-pass assignments, and
  sriov_numvfs=7 succeeds with no warnings.

 drivers/pci/setup-bus.c | 71 ++++++++++++++++++++++++++++++-----------
 1 file changed, 52 insertions(+), 19 deletions(-)

diff --git a/drivers/pci/setup-bus.c b/drivers/pci/setup-bus.c
index 1a2050fe0403..99a99b15c809 100644
--- a/drivers/pci/setup-bus.c
+++ b/drivers/pci/setup-bus.c
@@ -521,14 +521,22 @@ static void assign_requested_resources_sorted(struct list_head *head,
 	}
 }
 
-static unsigned long pci_fail_res_type_mask(struct list_head *fail_head)
+static unsigned long pci_fail_res_type_mask(struct list_head *fail_head,
+					    bool required_only)
 {
 	struct pci_dev_resource *fail_res;
 	unsigned long mask = 0;
 
 	/* Check failed type */
-	list_for_each_entry(fail_res, fail_head, list)
+	list_for_each_entry(fail_res, fail_head, list) {
+		int idx = pci_resource_num(fail_res->dev, fail_res->res);
+
+		if (required_only &&
+		    pci_resource_is_optional(fail_res->dev, idx))
+			continue;
+
 		mask |= fail_res->flags;
+	}
 
 	/*
 	 * One pref failed resource will set IORESOURCE_MEM, as we can
@@ -617,6 +625,7 @@ static void __assign_resources_sorted(struct list_head *head,
 	struct pci_dev *dev;
 	unsigned long fail_type;
 	resource_size_t align;
+	bool realloc_applied = true;
 
 	if (!realloc_head)
 		realloc_head = &dummy_head;
@@ -630,6 +639,7 @@ static void __assign_resources_sorted(struct list_head *head,
 		if (pci_dev_res_add_to_list(&save_head, dev_res->dev,
 					    dev_res->res, 0, 0)) {
 			pci_dev_res_free_list(&save_head);
+			realloc_applied = false;
 			goto assign;
 		}
 	}
@@ -688,35 +698,58 @@ static void __assign_resources_sorted(struct list_head *head,
 		goto out;
 	}
 
-	/* Without realloc_head and only optional fails, nothing more to do. */
-	if (!pci_required_resource_failed(&local_fail_head, 0) &&
-	    list_empty(realloc_head)) {
-		list_for_each_entry(save_res, &save_head, list) {
-			struct resource *res = save_res->res;
+	/*
+	 * Restore unassigned resources before inspecting failures so
+	 * purely optional bridge windows (size0 == 0, add_size > 0) return
+	 * to size 0 and pci_resource_is_optional() classifies them properly.
+	 */
+	list_for_each_entry_safe(save_res, tmp_res, &save_head, list) {
+		res = save_res->res;
 
-			if (resource_assigned(res))
-				continue;
+		if (resource_assigned(res))
+			continue;
 
-			pci_dev_res_restore(save_res);
-		}
+		pci_dev_res_restore(save_res);
+		list_del(&save_res->list);
+		kfree(save_res);
+	}
+
+	/*
+	 * When pass 1 already applied realloc_head and only optional
+	 * resources failed, all required resources succeeded and optional
+	 * resources were already tried in descending alignment order.
+	 */
+	if (realloc_applied &&
+	    !pci_required_resource_failed(&local_fail_head, 0)) {
+		list_for_each_entry(dev_res, head, list)
+			pci_dev_res_remove_from_list(realloc_head,
+						     dev_res->res);
 		pci_dev_res_free_list(&local_fail_head);
 		pci_dev_res_free_list(&save_head);
 		goto out;
 	}
 
 	/* Check failed type */
-	fail_type = pci_fail_res_type_mask(&local_fail_head);
+	fail_type = pci_fail_res_type_mask(&local_fail_head, realloc_applied);
 	/* Remove not need to be released assigned res from head list etc */
 	list_for_each_entry_safe(dev_res, tmp_res, head, list) {
 		res = dev_res->res;
 
-		if (resource_assigned(res) &&
-		    !pci_need_to_release(fail_type, res)) {
-			/* Remove it from realloc_head list */
-			pci_dev_res_remove_from_list(realloc_head, res);
-			pci_dev_res_remove_from_list(&save_head, res);
-			list_del(&dev_res->list);
-			kfree(dev_res);
+		if (resource_assigned(res)) {
+			if (!pci_need_to_release(fail_type, res)) {
+				/* Remove it from realloc_head list */
+				pci_dev_res_remove_from_list(realloc_head, res);
+				pci_dev_res_remove_from_list(&save_head, res);
+				list_del(&dev_res->list);
+				kfree(dev_res);
+			}
+		} else if (realloc_applied &&
+			   !(res->flags & fail_type &
+			     (IORESOURCE_IO | IORESOURCE_MEM))) {
+			int idx = pci_resource_num(dev_res->dev, res);
+
+			if (pci_resource_is_optional(dev_res->dev, idx))
+				pci_dev_res_remove_from_list(realloc_head, res);
 		}
 	}
 

base-commit: 403f34154288a368cfbf97fc654ecfdb1894b60e
