Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938329;
	b=VUBSRHq5InjBT6CzxO1TncUV4Flhi9JjwLaNKygGkEvKos9U2nTCw6WVrAN//KVt/Fvk
	 jUj2NWwPgy6gBObrOYzkTcAj+nFIO81hBi+Weyj4NzzsYlxpCmpjGzHxDuPe0QVSYvwXm
	 VcmYvWljsAH5UxoYMWMOlLLf/V3c4CR+q3y278GHKu1CRH2GZJx15e+QwDZucY3SqoU5D
	 8ebtMa88u/pU1/QTkghUj2+BnLvkgiXVGMASNhq5Cdou77AFNuwO1KG2z4n2ootqLzeGk
	 hf5094vli9d1RrUATMzJhj/G8sc1sFliVMxPRu3L8Ws2QpceuxH4lY5CWLF2EbR4zdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UJfGOmsoN4M09pZUVbPraI9BzmIE0KKXpnx3ntzy/R8=;
	b=cS44kMdjnLGgWH4yo/KxiXcK1tn1wpG5ZxAFesqRUXchvy8sfx+ejc59Eo3qSUyoOBJx
	 jgfatjd+rpkeP/AZxZYtpiwOj2mSslzBnc7kUy9nPvxGU8tXjsXycSn0CVG7TQwf2L4Cm
	 Qc7nk6oDKP93rzb1cP5XE65jZTAC5VP/HPZlm6jUHGPi0TI04OSoycQerFJK420GqPn1O
	 YSkcEZSDOhQ/3qC3XLKaRGhP9cQVyf105C3CWXS0BKhZzlw5YTEmmma4ujb29OeTfDeST
	 rLIiVfFgiZqQg5kZDwqa613azljr1qEg/T/J67geMO6u/5YA2KdGcS+CZWKFXMmCO5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qzNPRNXf;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 913DC606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:18:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 913DC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qzNPRNXf
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso608166f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:18:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797938327; x=1798543127; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UJfGOmsoN4M09pZUVbPraI9BzmIE0KKXpnx3ntzy/R8=;
        b=qzNPRNXf2BM7YgeP1tSaYhRhCUoVpU7d0RkFFU5EbLEgKM+EiJsZpBvah8aBr+pBlQ
         5O5+SvkgTGjlB0JLADhAnJ0oVSVamem/mWGzXS+Mho/DPIq8Ktkpryab8zpe6x7dBG49
         SHjedfawh9VEkmtr+DEAUUqb1WzQl2ikIsJ7emPxHusJSOdtwwXjBMVKObIeCej4MGgI
         1kEpaQ5Dpx4e8NsJChoWS7vp232lcHeuF1rCncgoA+zXkqDOslTs7lrzgcratD07YTU5
         ou5fIWOwpdk8nUzls+2lmslNyBLrEmRb9OkKH8BnHDQGMcjUB9bhbU58IFOJTrLsOQHo
         IF6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797938327; x=1798543127;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UJfGOmsoN4M09pZUVbPraI9BzmIE0KKXpnx3ntzy/R8=;
        b=f5zeFtzrLmLXMhYBvtQ8iDYuMCFTvgHUxgYKKJzU4KaiCQPjxo6PsvnGQF4ptdKuaL
         ceCkN1w01QcifsA+YxoZbSoWJ3z+7A46CreQGFsl3LESM4Hc0nb/F+5Exk16fiPVDur7
         osFDcEkwUlu0pvd/ZlA1w5pUf5/B5mhNnOKKcaAL8R3MCvB6iMsgzYHLwue350nB7jW+
         ALwsxHrwKWqNWE6BxVuc7YQmhClreKfnahUX9WS7est1WD1fCAn0pxzI9UBQP5YEYteA
         esG/1n3zuhBwB47N1/yzXeAlS1eKvrr8eDWglxG6E6wBSxfak/F5/6xFC2ZekAaTAvb4
         DrUA==
X-Forwarded-Encrypted: i=1; AL+hErEwbp51BxGl0CfE8OrdzOdVCZNaqJMURt7DHbAR4StXK/Zw042gOKi+tZmCSkNq9bxX/XH4wsRDm1NZvSM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEs78OgQyFnbjv97PoWwz8kgwsTdON44AMCDPu2OR+niuW6FYL4
	M0KAUTE8jh+okhCztlQz1on4EZjOaQmLnGSA/aL4hNJ7uZIMrPqcMzPlYucPV0tP
X-Gm-Gg: AZFdTZcE3tuWY2eDFUJ43j9wdsS+V2J7gHJnZNcP1pOplcDBLuhgHfxxLRCPTjKdkPi
	J7pk38P2AmEPH7IB2SZbOeDlvnCd4b1AGvd/3KBaCf6BnC6U3TM3t9lLJLzR8iE+aLOa38TygYl
	XT1Rh/P3kJcgTNPFfjt3VmVsCrRjjCrVcE4NPVR/3WmvWZ5/oip7jZlqnaAq/7h1N6lhq1s72D5
	i5XKc9KUfxzVXWdiMxAItHhLZJ5H/sHUugKR/Vsq2rtzz1dGRlXQfwhV8I/iIr8uEFsInTABcQ3
	tzDPcbFqEMG5WkdOhCJ5z/xRvYWe3GA/f+D/mVTxi563t3BQdOgDhfgE2BIE2x8/XiqYOg+0DlI
	s7z6aYPsLTWPj5XNGDPMq4HFQ+vGvJ13PjvdGi3joIsiRfiQbmRnJPHuj9nvSxEoB/mRHuUyxMQ
	N5wm/nL7Gnawpq7sktwuxhwBiYKlxmnRUBST3D1lQ1kBD9FygWe2Pru6S2KPKX44L3vmhD8D7hy
	cD0wXGWd3otNdcg891arZnY7k5vg4/xqoOm/feH3snnd/87cpSSEwhw1bffAmjtKMSy7GZ3J7Ea
	P8V2Qn0jXAa/9Nl86+Dc3eKxHBbRkf70OfWyc7nlk3jS5KjeQ1X5/wRCxM1Ex+SUwFTB5MWcyo5
	nv5Nxu+EIkWkQM9ypzFJoK//loL/oW8ZoJ4ciq5aJkv1FiEP3rBVBw7TJ/7Ro92hl4VFMjsknG7
	FsLkD1ETaW30+nZ3gyw4+ho/QueQk9LvWn3N4=
X-Received: by 2002:a05:600c:4049:b0:4bd:d10f:ff0b with SMTP id 5b1f17b1804b1-4bdd1100130mr19473005e9.32.1797938326654;
        Tue, 22 Dec 2026 03:18:46 -0800 (PST)
Received: from fedora.tail98ccd.ts.net (p200300e12744f50086a5c995564dea67.dip0.t-ipconnect.de. [2003:e1:2744:f500:86a5:c995:564d:ea67])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm263743545e9.15.2026.12.22.03.18.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:18:46 -0800 (PST)
From: Christoph Loy <loy.christoph@gmail.com>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: linux-pci@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Christoph Loy <loy.christoph@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] PCI: hotplug: Assign bridge windows when rescanning non-hotplug bridges
Date: Tue, 22 Dec 2026 12:18:03 +0100
Message-ID: <20261222111803.35010-1-loy.christoph@gmail.com>
X-Mailer: git-send-email 2.56.1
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

On a Dell XPS 15 9570 with an Alpine Ridge Thunderbolt 3 controller,
hot-plugging a Thunderbolt dock after boot left the Thunderbolt host
controller (NHI, 8086:15d9) unusable: boltctl list did not show the dock
and the thunderbolt driver failed to probe the NHI.  Booting with the
dock already attached worked.

The root port is managed by pciehp.  The NHI sits behind 03:00.0, a
non-hotplug bridge that pciehp does not enumerate.  The Thunderbolt
firmware powers the NHI up a few seconds later and sends an ACPI Notify
event, which makes acpiphp_native_scan_bridge() rescan that bridge.
Because the bridge was empty during the initial scan, its memory window
had been disabled as unused:

  pci 0000:03:00.0: disabling bridge window ... (unused)

acpiphp_native_scan_bridge() then only sized and assigned resources for
the subordinate bus:

  pcibios_resource_survey_bus(dev->subordinate);
  pci_bus_size_bridges(dev->subordinate);
  pci_bus_assign_resources(dev->subordinate);

pci_bus_size_bridges() turns the bridge window into a request with a
size and alignment but no parent, and pci_bus_assign_resources()
allocates the NHI BAR inside that unallocated window.  The allocator
treats the sizing value as a real address and places the BAR at
0x00100000, inside system RAM, while the bridge hardware does not
forward that range at all:

  pci 0000:04:00.0: BAR 0 [mem 0x00100000-0x0013ffff]
  thunderbolt 0000:04:00.0: BAR 0: can't reserve [mem 0x00100000-...]
  thunderbolt 0000:04:00.0: error -EBUSY: cannot obtain PCI resources

Assign resources for the bridge itself as well, using the helper that
pciehp and shpchp already use.  pci_assign_unassigned_bridge_resources()
sizes the bus below the bridge, allocates the bridge window on its
parent bus, assigns the devices below the bridge inside that window,
and programs the bridge's base/limit registers.  The NHI then lands in
the free hole of the parent window:

  03:00.0 window -> [mem 0xca000000-0xca0fffff]
  04:00.0 BAR 0  -> [mem 0xca000000-0xca03ffff]

Calling the helper on the enclosing hotplug bridge is not an option:
commit 77adf9355304 ("ACPI / hotplug / PCI: Allocate resources directly
under the non-hotplug bridge") moved away from that because resizing
all hotplug bridges could reserve extra I/O space over ACPI GPE
registers.  Assign resources only for the non-hotplug bridge that
gained a new child.

Fixes: 77adf9355304 ("ACPI / hotplug / PCI: Allocate resources directly under the non-hotplug bridge")
Cc: stable@vger.kernel.org
Signed-off-by: Christoph Loy <loy.christoph@gmail.com>
---
The fix and this changelog were drafted with an LLM assistant and then
reviewed, built, and tested on the affected hardware.

I do have to admit that my knowledge of PCI is rather limited, so I might struggle with
answering questions.

 drivers/pci/hotplug/acpiphp_glue.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/hotplug/acpiphp_glue.c b/drivers/pci/hotplug/acpiphp_glue.c
index 78e3effbb..1f55690fa 100644
--- a/drivers/pci/hotplug/acpiphp_glue.c
+++ b/drivers/pci/hotplug/acpiphp_glue.c
@@ -465,8 +465,17 @@ static void acpiphp_native_scan_bridge(struct pci_dev *bridge)
 		max = pci_scan_bridge(bus, dev, max, 1);
 		if (dev->subordinate) {
 			pcibios_resource_survey_bus(dev->subordinate);
-			pci_bus_size_bridges(dev->subordinate);
-			pci_bus_assign_resources(dev->subordinate);
+
+			/*
+			 * The non-hotplug bridge may have been empty during an
+			 * earlier scan, in which case its bridge windows are
+			 * not assigned yet (e.g. the Thunderbolt NHI appearing
+			 * after the root port was already hot-added).  Assign
+			 * resources for the bridge itself and everything below
+			 * it so the bridge windows are allocated and programmed
+			 * as well, not just the devices behind them.
+			 */
+			pci_assign_unassigned_bridge_resources(dev);
 		}
 	}
 }

base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
-- 
2.56.1

