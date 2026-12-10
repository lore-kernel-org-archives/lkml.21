Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905888;
	b=wr5MHualQ3Q78eOUS383Qa5KoiUvjwzwb+MVkD3d6XLxErgge9/VmttTkqv4nRXr4yKX
	 CXf3I5uZpU6ZhVY/+9iD8Qxvv0ZmCM1g9+PCOQ0Q/S11eMIVrtHncdr2UxOwyl871zAyW
	 FbmdHUVJSh0HeoSq2dt047wKaNI0UpkgwYVetjxgsB49naTn6jJdrYvtoV2+jm4DbhPD0
	 ESfx+EVnGDwklO1JAxGWJ6uk0hKfaelV9oyR+viXRVJwrp7Mql7xue7dKCpz2cHMTV7sx
	 YYF+dzOQvuQWvdeKzJciRpbUZfqtonlfD3lajNSBaq61HtiiHyrj5l1xH08Z9M6NAQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sfl15xG2L5heBnQDAmPqGjFHmdxa48ModnpkbJBbqgc=;
	b=oQXIBJhdKHDQebdtRxuXDwzUuMbEbt6Odk9/MnwkPiYWb4BZkjK5kuo1CsP0TlO2Db9Q
	 Eg1mVsHTLzF+VWUYo0QN1vMZB35P8Njj8+oosRoOLwY7ASsKkpCsVQXoPdrhWhd0A+hmJ
	 gO6LPHaiisX0bTWsXLwmUpyCjdTCPLwVuhuBOywUIHDzuZcgg3OsAxTastzZ5pg8tVG4E
	 0X5e/fd8sweE5yFf/IiPzWJo3tGqbvgG7nF4PLOKHmBD+eg1u6zruxU6F/kyjR4xITYuk
	 d9xygvC4ek0tZHh+3LIrk1tqgbCS4cQeDaWvYu1CLcXM/vMkS3s6k/onSGzqu7W6k7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rs72mseJ;
	arc=none smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A970606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:31:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A970606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rs72mseJ
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-679a2b5fe87so1793562d50.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:31:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796905887; x=1797510687; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sfl15xG2L5heBnQDAmPqGjFHmdxa48ModnpkbJBbqgc=;
        b=Rs72mseJUYgpBiNJ83UdZr5rTlEaRKHk76B1xppPIAlqFXN6CmLKlRiObhgbToRndO
         c7gOWMo3WTZ0e4sNHE1+y9NCQRKqvR2ntNBXAR+IfNAPwkAFKCf/6BBiHOe5RwKwlUoP
         i8hcotXjZ0CoMOSnTWXErkOyOSac9H64BOgOKfEIUcG3hr2Vb9/yQx90CegQYDt6i1a8
         rUjeOMqSyG9Nkl9OhYItZRPRR4ItBo/aWG/kXvT1ziRKdSXN62GqEmYESlCM2Jc04Jx2
         gAWPDJzYiS10P1c5ZtBuqGcK1lqAv00U73dQlmCg1Oe9EqQeYDdjjFF3tG/mKK48xysg
         hEPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905887; x=1797510687;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sfl15xG2L5heBnQDAmPqGjFHmdxa48ModnpkbJBbqgc=;
        b=Uk+i/tPY9MuX9E6pwVyLFxvzBM5654GeiVOsEP3OhNq/nRvWIqH23Vg2Vl0wdEL+Rr
         tYGVpl9i1wqvrusYP7Nszgr8hFkcSrZE4AtrKAh1mg0W0Ep8hmwHCp35f11OoMEMqL6k
         HUBrBAN703Af/aT5/ZwsgLSFwbodUGPjEQQ07CtXapPvBRcO883HFnzqKE025D0Kd3ks
         R6eanA5d8H52oYkdxjRE6MPnWTWk8a4KqKvGrqgkAZ6u/YvLuqk6MYsgBKowB7BmzSF0
         77d8DuXCBYtydoTnUwFUr4F5iM2SOYqLclw/wxTum/94HIvDgBxvj2j4YricthfeStoU
         T0UA==
X-Forwarded-Encrypted: i=1; AL+hErGo9P8YZkCOXVjHMBEK3gJJXRFHpUZb5wjFU4A46TUNkLf9Av0bIykfG6X+Y2nkOf0h6cDW6qsOWkPKf/8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/JNO92O/encGpUNhp/1h4JtP2TM0WmwBLH0cTIk4QRkmnPtJZU
	/R1Meg8W9pJhA3MsobTEL7wi8lflzWaTDbAWPuuc2fR6MqciSLYK6tG+
X-Gm-Gg: AZFdTZe2DgQc+MSm5+rm1K9ohl3YHhLmQ3AC2huvOz+uCoW8eYxgGHz5JuiKuPaL0+Z
	3G0S6CU/SraCUtvafoAt2AQShVyMeQpuF3yOzrOJIGPS6kDvphJw5+ZzkdbrQNtggYej0qw+vov
	k0fqwzuQnRsXfVpmOhxNqsRYRRhEshTxd2Zh2TKNzBKJ+G/s1HOxyRN04RhYhKRv2A10soNsk7l
	pVx92XUkWkr4Ua0EXo7vZWg3A+Q2rRaWpkF88OKnYw9VxuB18z1FtQHaMaR3KBU/oB9Pbl/2Ks4
	AlDTvLAQZtgjh2SoiBi4Gib3dRr7OdJOa8U7ePCkE/+vt7RamXntlO9c4sluSxutK7Fb2DGzqrh
	X5f+zcK+F1pyF2J0FXcHstYtVAb//D/+llHiXEymC69CNeumFl8wJbjriuBw4wPGSYgx8zw7OJA
	fjufZPoGYFI3Bf2xPbHuKN/QxXLE8wHBkjALfTZbaR3ylNhQhaR0yqJVD3o4akL/Lljto5+Ffww
	IeEjo2C5Mxh2RTGRcXSZBAlsOLXZnWfbuA/qD9YmvJ2TwGZrOJj02NopXpvMjfkKdJQQn4Ko7LH
	VilNZ38HKUbLA6jjiifGZYLGAZuxbEPG5D+sAufVef4F8sOsjJrYLa9dri8DAW/9bxTzm2wLd0P
	6tsGygw3/2vhJGfeIFXzpoNvaXcDcWBkYf5fxxE7U70eBnueSWahQvl+To5gs5SWPlACP/OUPmz
	6tCJPZYlACvZKGNtYbNmXUjo7O0wGp2LJ9S4ak+M3t
X-Received: by 2002:a05:690e:4890:20b0:67d:afae:b056 with SMTP id 956f58d0204a3-6802dab6066mr1406134d50.72.1796905886991;
        Thu, 10 Dec 2026 04:31:26 -0800 (PST)
Received: from mando.xantu-atlas.ts.net ([2600:1006:b06e:3429:3008:2ff2:3872:bb61])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802caf4b83sm2754002d50.16.2026.12.10.04.31.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 04:31:26 -0800 (PST)
From: Jorge Barnaby <jorge.barnaby@gmail.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
	linux-pci@vger.kernel.org
Cc: Lukas Wunner <lukas@wunner.de>,
	Daniel Stodden <dns@arista.com>,
	Krzysztof Wilczynski <kwilczynski@kernel.org>,
	Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/1] PCI/ASPM: Release a bridge's link state when the bridge is removed
Date: Thu, 10 Dec 2026 07:31:17 -0500
Message-ID: <20261210123117.53988-1-jorge.barnaby@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210122521.17130-1-jorge.barnaby@gmail.com>
References: <20261210122521.17130-1-jorge.barnaby@gmail.com>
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

A pcie_link_state describes the link between a bridge and the bus below
it.  It is released when the pci_dev of function 0 on that bus is
removed: pcie_aspm_exit_link_state() matches the device against
link->downstream.  If that never happens, the link state outlives the bus
it describes.  It stays on the global link_list while the bridge is
destroyed, and a later pcie_update_aspm_capable() walks it and
dereferences link->pdev->subordinate after pci_remove_bus_device() has
cleared the pointer.  That walk runs for every removal under the same
root, so one leftover link state is enough to take the machine down.

Reap the bridge's own link state in pci_remove_bus_device(), after its
children are gone and before its bus is released.  At that point the
bridge is still valid, so the link state cannot outlive its pdev however
it was left behind; log it, because reaching the hook means the normal
function-0 path missed it.

Observed on a MacPro6,1 with an Apple Thunderbolt Display.  Hibernate
(S4) is the only sleep state there; pciehp tears the display's bridge
tree down after a resume and the box oopses in the pciehp IRQ thread:

  BUG: kernel NULL pointer dereference, address: 0000000000000028
  #PF: supervisor read access in kernel mode
  CPU: 0 PID: 132 Comm: irq/46-pciehp
  RIP: 0010:pcie_update_aspm_capable+0xae/0x120
  Call Trace:
   pcie_aspm_exit_link_state+0xfd/0x150
   pci_remove_bus_device+0x112/0x170
   pciehp_unconfigure_device+0x1a7/0x210
   pciehp_disable_slot+0x66/0x100
   pciehp_handle_presence_or_link_change+0x73/0x380
   pciehp_ist+0x1bd/0x1d0
  note: irq/46-pciehp[132] exited with irqs disabled
  Fixing recursive fault but reboot is needed!

The faulting instruction is the second loop of
pcie_update_aspm_capable():

  mov 0x0(%rbp),%rax     ; link
  mov 0x18(%rax),%r13    ; link->pdev->subordinate == NULL
  mov 0x28(%r13),%rbx    ; &subordinate->devices  -> CR2 = 0x28

Cc: <stable@vger.kernel.org>
Signed-off-by: Jorge Barnaby <jorge.barnaby@gmail.com>
---
 drivers/pci/pci.h       |  2 ++
 drivers/pci/pcie/aspm.c | 44 +++++++++++++++++++++++++++++++++++++++++
 drivers/pci/remove.c    |  1 +
 3 files changed, 47 insertions(+)

diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index 77efa4c5c..8ab417249 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -1145,6 +1145,7 @@ void pci_restore_aspm_l1ss_state(struct pci_dev *dev);
 void pcie_aspm_remove_cap(struct pci_dev *pdev, u32 lnkcap);
 void pcie_aspm_init_link_state(struct pci_dev *pdev);
 void pcie_aspm_exit_link_state(struct pci_dev *pdev);
+void pcie_aspm_remove_bridge(struct pci_dev *bridge);
 void pcie_aspm_pm_state_change(struct pci_dev *pdev, bool locked);
 void pcie_aspm_powersave_config_link(struct pci_dev *pdev);
 void pci_configure_ltr(struct pci_dev *pdev);
@@ -1154,6 +1155,7 @@ void pcie_encode_t_power_on(u32 t_power_on_us, u8 *scale, u8 *value);
 static inline void pcie_aspm_remove_cap(struct pci_dev *pdev, u32 lnkcap) { }
 static inline void pcie_aspm_init_link_state(struct pci_dev *pdev) { }
 static inline void pcie_aspm_exit_link_state(struct pci_dev *pdev) { }
+static inline void pcie_aspm_remove_bridge(struct pci_dev *bridge) { }
 static inline void pcie_aspm_pm_state_change(struct pci_dev *pdev, bool locked) { }
 static inline void pcie_aspm_powersave_config_link(struct pci_dev *pdev) { }
 static inline void pci_configure_ltr(struct pci_dev *pdev) { }
diff --git a/drivers/pci/pcie/aspm.c b/drivers/pci/pcie/aspm.c
index b039b57f8..d86dc1eb1 100644
--- a/drivers/pci/pcie/aspm.c
+++ b/drivers/pci/pcie/aspm.c
@@ -1375,6 +1375,50 @@ static void pcie_update_aspm_capable(struct pcie_link_state *root)
 	}
 }
 
+/**
+ * pcie_aspm_remove_bridge - drop a bridge's link state before its bus goes
+ * @bridge: bridge whose subordinate bus is about to be released
+ *
+ * A link state normally goes away when the pci_dev of function 0 on the
+ * bus below @bridge is removed.  If that did not happen, the link state
+ * would outlive the bus it describes: it stays on the global link_list
+ * while @bridge is destroyed, and later walks of link_list dereference
+ * link->pdev->subordinate after pci_remove_bus_device() cleared it.
+ *
+ * Reap it here, while @bridge is still valid, so that no link state
+ * outlives the bridge that owns it.
+ */
+void pcie_aspm_remove_bridge(struct pci_dev *bridge)
+{
+	struct pcie_link_state *link, *root, *parent_link;
+
+	link = bridge->link_state;
+	if (!link)
+		return;
+
+	down_read(&pci_bus_sem);
+	mutex_lock(&aspm_lock);
+
+	link = bridge->link_state;
+	if (link) {
+		root = link->root;
+		parent_link = link->parent;
+
+		pci_info(bridge, "ASPM: freeing leftover link state\n");
+
+		list_del(&link->sibling);
+		free_link_state(link);
+
+		if (parent_link) {
+			pcie_update_aspm_capable(root);
+			pcie_config_aspm_path(parent_link);
+		}
+	}
+
+	mutex_unlock(&aspm_lock);
+	up_read(&pci_bus_sem);
+}
+
 /* @pdev: the endpoint device */
 void pcie_aspm_exit_link_state(struct pci_dev *pdev)
 {
diff --git a/drivers/pci/remove.c b/drivers/pci/remove.c
index e711ac1d4..fc5724a4d 100644
--- a/drivers/pci/remove.c
+++ b/drivers/pci/remove.c
@@ -104,6 +104,7 @@ static void pci_remove_bus_device(struct pci_dev *dev)
 					 &bus->devices, bus_list)
 			pci_remove_bus_device(child);
 
+		pcie_aspm_remove_bridge(dev);
 		pci_remove_bus(bus);
 		dev->subordinate = NULL;
 	}
-- 
2.56.1

