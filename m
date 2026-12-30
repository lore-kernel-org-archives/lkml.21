Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655844;
	b=WDk+IjeGrHi8dezY2jGUpCAhBRvS6ofm/8KfbQc06kXsAyIz1u//tHNHoq+OU3PzlxLQ
	 0n7v3TfWOBoWd5YydszvZHihwntVl3XPpYGJL3sh6Dej288Y1cvzgjKJ7DFeLPi6NDePk
	 I+x9lhIoWDoKG5SRmPl4IGK1zWjKJysA7dpbtKGVOpdczqxdmV2aD0u9if6+xHwpq81ih
	 hwEreG0uMeJ6XgfJTFKe+p+A0tQl0Ml0Avhkg2EYvAVlYU1Dl7pOFfKfLr2BnELsyw6uZ
	 QfqBQnf9SBncy1cbNxCQ0DXQGx0BfDMyrKmodTkeFCRDRunSHTIaJxRm6IJI5iZuXmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T0Xg7CCxuqBJ41d4Zu05cJxoIOFq3R98TxIB2wpHwWw=;
	b=g8iUE/TG9sqKpTD2BQBQtxvhecoBf7CbqgxAqtU4Y5G83KF7GMkSVOG9XOBdN0MppnnA
	 /lht9X0ydeeYnZDjuFw4Uo5dxENZuhHEmgbi7Oyl09gvvtoNMARx1qwoL+7DGpMJ0g/Hp
	 X3bKn5Xargif6azZPlxI+67NejyKkqTBV9nGg9LLoysjel+feT5rrvhzG7i4+VU6/gwQq
	 Kr9E23mbxn/MByO+fT/C9GofUV0ihqQsKcZeeWCexrpUvNKXzCd5G869PdjgDvZc5F+K3
	 GepRjw5GOTMkwxN+TBqgU3JAZG315iyzR2lq5YfidZ0l5UrAR8XICNLywuwUSfI8QYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Hn4mIl+/";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3A0F606A692
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 18:37:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3A0F606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hn4mIl+/
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f152bd44b5so3684224f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 10:37:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798655842; x=1799260642; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T0Xg7CCxuqBJ41d4Zu05cJxoIOFq3R98TxIB2wpHwWw=;
        b=Hn4mIl+/pjjl4aVbLchSAuWzOV3i9CR3/9cAjxZcAfO0XyCL1cgt+ZEvfq2mM/wqHf
         DID7J7jX98/g+U9fdzIJhpbLZJAzyqCq1ZqbR0tctHobtcDtMRDBjWw4hk17aZIX+vos
         rrv1RKRrFs14wKrUMcbBdiSOKwPaGiGHYKdZqi01O+C7OypihDN48vute5THvlH8NAoI
         TAkyE4TKlZndNj+2zGsYKE45A+v8LwGJtWPKDHlugF1dLNY6WiP6lPAQZ+5o0xYsrr8E
         ftz4uh/3hOJwK9lJCqqlntc6vCDuerCC2Lu6Oun2Ql7x1LvtIUKEyootEjYtn8m/jNhP
         5Mbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798655842; x=1799260642;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T0Xg7CCxuqBJ41d4Zu05cJxoIOFq3R98TxIB2wpHwWw=;
        b=U9FSiECC1wn2q9WVHXYpGVCW95LwbVjY8wzrYKOjRLBURT4JVb04aFe4E/ttc427pG
         VAO6Qy5UqNde0CTskEFe/3MzO2m+gRJG2u2xtiIJ/ME79yld15QiA/TuNdniG6o8RZme
         wUWytJACzeDiCZHPuLCG8IH/8aA/+G/pNnXah38owj1YgYjZAXNc6vSdAu+N+vGXGhaQ
         V1uskxQEgNwOo1J2aLO8JkYvSkX1pExLcvBOnOnZRXpVe1sH4HdG2CvHhrCh9jQBZhRz
         PErnHyENqyrBn2UtMIl3AsTPyuZsS1+c14xrXHQQNbGNHPw9pRkSnIf4hmArpBhaM+w0
         20Kw==
X-Forwarded-Encrypted: i=1; AL+hErFiLQd3Vw5Gzpu5E7AbuWoLVshxvdhGU6FTfsH+ZbwgsNkihkQUHH4WJsxtorA7rA0Q3s5JG6N+0NzcY2M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfnJJYpen9rR9T5EjHI6BP6a7VoI7NznWyR9+s9oqBGwyuDWBe
	ONADmBG+e3w7qSk6m0aiHej9sq/o0+H3sKGflBeQeFPA9DfX3l27JoRQ
X-Gm-Gg: AZFdTZcBkQvtAmMUuEbn4O1iAB+b12zbrgXs1d5NrJMae10DwnW4Qx6i2qSlW+OnDal
	VhvKkaWY8j32QvbeNUx2JHMvdabAMzn5J7+O+w5c2RDfZzxYnMzSpV1jZmEOjp8KVQ4a0HmqKhE
	IxfEu02IsVcgjHgNQs9N+LhI2RzlsMLufuZ0KPi/yBOXnwKo+GaiIV+7L6okS9GGKdGQ8Pw/5w7
	n/ziztvap5KpF0/QSvug3JKmUIrnHG7sCAzfqfOf7JljB7/4qgi1WR2CZ9whrfFG0Kz7Vrs05bp
	K9yqF4ZUzdkV6rkA78eOoXhEEAG8yF+7mqtaGAWIR985fWNc92v2xYHBS/Vitc9cVhLE3exHwTw
	di7QQpesKrd4dGXrg8fBQe+355bNmqvaKQi6J8WyASFFdpdEQBHiuTbDX0hBz5m12F8K4riOJo9
	xcmjBywwMyFNbV7/bP43s9DWqhNYskn3D85253mip24KYijBL8gcNdCfyxkMxJVQFQkN3rEsDcY
	mkAhEBMOZ24f1weoTmEwyXAz/Wz64P/p5+moucI1AhlcS4NvH85IBSJyAdKQj3tSPseazLy5kBS
	GJqpJCGfLelzEuNs4rXqmP5fIQfR6xzg/30ce4lECDF7hRUNAp7hVT15XEVoIsWN4nAV+C2Jkn2
	OeBY9hryMlt0kpbydO5RDRnYjkHmNefMiEmk4ey5r2zcQwXtr71EsnvWze/e/Lsy3CYXGJ1h+e/
	XqzjeY3pjopaAuoIc1bCxKUrme3mERc0rBiHc=
X-Received: by 2002:a05:600c:a00e:b0:4bd:8449:7903 with SMTP id 5b1f17b1804b1-4bdcf8be546mr433998105e9.28.1798655841969;
        Wed, 30 Dec 2026 10:37:21 -0800 (PST)
Received: from fedora.tail98ccd.ts.net (p200300e12739940006e5a3585e9de5de.dip0.t-ipconnect.de. [2003:e1:2739:9400:6e5:a358:5e9d:e5de])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcebd9c2csm550995455e9.2.2026.12.30.10.37.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:37:21 -0800 (PST)
From: Christoph Loy <loy.christoph@gmail.com>
To: bhelgaas@google.com
Cc: linux-pci@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rathodpriyank@google.com,
	Christoph Loy <loy.christoph@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/4] PCI: hotplug: Assign bridge windows when rescanning non-hotplug bridges
Date: Wed, 30 Dec 2026 19:37:02 +0100
Message-ID: <20261230183704.20702-3-loy.christoph@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230183704.20702-1-loy.christoph@gmail.com>
References: <20261222111803.35010-1-loy.christoph@gmail.com>
 <20261230183704.20702-1-loy.christoph@gmail.com>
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

acpiphp_sanitize_bus() only walked &bus->devices.  Since enable_slot()
now also assigns resources below bridges on that bus via
acpiphp_native_scan_bridge(), a child below such a bridge whose
assignment failed would never be checked, and the recursive
pci_bus_add_devices(bus) would add it anyway despite its required
resources not having been assigned.  Recurse into dev->subordinate in
acpiphp_sanitize_bus() so such devices are removed before they are
added, matching the existing cleanup for devices directly on the bus.

Fixes: 77adf9355304 ("ACPI / hotplug / PCI: Allocate resources directly under the non-hotplug bridge")
Cc: stable@vger.kernel.org
Signed-off-by: Christoph Loy <loy.christoph@gmail.com>
---
 drivers/pci/hotplug/acpiphp_glue.c | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/hotplug/acpiphp_glue.c b/drivers/pci/hotplug/acpiphp_glue.c
index fc95d5814ec..3d9af2dc6a8 100644
--- a/drivers/pci/hotplug/acpiphp_glue.c
+++ b/drivers/pci/hotplug/acpiphp_glue.c
@@ -465,7 +465,14 @@ static void acpiphp_native_scan_bridge(struct pci_dev *bridge)
 		max = pci_scan_bridge(bus, dev, max, 1);
 		if (dev->subordinate) {
 			pcibios_resource_survey_bus(dev->subordinate);
-			pci_bus_size_and_assign_resources(dev->subordinate);
+			/*
+			 * The bridge may have been empty during an earlier
+			 * scan, leaving its windows unassigned (e.g. the
+			 * Thunderbolt NHI appearing after the root port was
+			 * hot-added).  Assign the bridge itself as well,
+			 * not just the devices below it.
+			 */
+			pci_assign_unassigned_bridge_resources(dev);
 		}
 	}
 }
@@ -736,6 +743,15 @@ static void acpiphp_sanitize_bus(struct pci_bus *bus)
 	unsigned long type_mask = IORESOURCE_IO | IORESOURCE_MEM;
 
 	list_for_each_entry_safe_reverse(dev, tmp, &bus->devices, bus_list) {
+		/*
+		 * Assignment in enable_slot() also covers devices below
+		 * bridges on this bus, so sanitize those hierarchies too;
+		 * otherwise pci_bus_add_devices() would add a device
+		 * whose required resources were never assigned.
+		 */
+		if (dev->subordinate)
+			acpiphp_sanitize_bus(dev->subordinate);
+
 		for (i = 0; i < PCI_BRIDGE_RESOURCES; i++) {
 			struct resource *res = &dev->resource[i];
 			if ((res->flags & type_mask) && !res->start &&
-- 
2.56.1

