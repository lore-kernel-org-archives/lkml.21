Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655840;
	b=nkhWr+8DZ9QeLdr5KTOWdOF3XLyEJTcmU4hf5zz0grzvRJzyob89tfuSU/hYbY9/cy6y
	 TezVh6Re+WuIqOT23hLK5QcodHu1yQ68TPF6ytILWHFc27/ToIw1aC1nmwZWeM9erZ2fJ
	 WpRu2L9JwN4WS2p3u+Z8/6/d/j1NUj7jgaKGm3j/nZYD+vS5y87gZv7RwcvEr2OyNPP4b
	 Uz76p9lwtw4piB1T9jGXo4kiTGyhZuekxLx0k9b0ip3/Lso4Ih/FevOqUceA8DnoBVPcf
	 pFU/XiHavG9kkpppmz2TZAodsUCna0TaG0y5boumq3nZYi3W/Ruj42DJ3eL7eoISU8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=x5D76UBrWqtJVmGXozcmJPl4f4yDHVYUfOBlzm1n1LU=;
	b=wO9pOYR6iF9f7aL3BosCO2cctbB03qIqwqAPeTTTyV49uEQtchxInTF4CJ8dU4GedEPi
	 8ccTBerTmta8JggtxYM6X+CxFLrziR5I6MWu8iyCS+FgvgpJCF12Yg6o19kklaBZ+SbPG
	 nwm0ABfYCp+aSlc7vRsNfzKt1DntnJjAd2pdj2sQLUrbn3wbP338oAfDQzKTUTdS0HlbD
	 phxFse3A/x6NY3bMZxmIYcjrbRvVsn7VZCb8SUR8CEgtg428WZQ5bjZfEdphTSvKdR15Q
	 2sRR46vsa9T4lHLuJQE0jDhgBncen5J4EfZZyVIyDFGrsIgn4hT7zf7Cr+nBPlGRTwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b5k5MaVf;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5735B606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 18:37:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5735B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b5k5MaVf
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso71609515e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 10:37:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798655838; x=1799260638; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x5D76UBrWqtJVmGXozcmJPl4f4yDHVYUfOBlzm1n1LU=;
        b=b5k5MaVfnf93xaDwcWh58yyq1wKkbwY9iDzlKOU4Yl0uxg7VVFjzc3vBnjlW1FgW+J
         4NIuaRFNW/HynKKFKW9O1JxGy9+MwI0yMJefficCRsf8JefEoJ16rjV/uWIw8ZxbENTW
         bHPtTTcf4MmdZLv50bMvIo4oHzTYZ3LTt6/5REzzCUyhYOy2O4raT37hAa2OS91ppY7E
         yf23z6ER9mRNOnT8vL3+u5/BDWAbKoYlXQu8AOzrBK3WNUTsowGNHq5kHNUx1jgcQ658
         cH0XMbg3mFXeY4BKw6C1qoOUtC0vU09xy2vr0kNj4OjQeseuqImxGsI6I/4/+rIXRO2Z
         r1bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798655838; x=1799260638;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=x5D76UBrWqtJVmGXozcmJPl4f4yDHVYUfOBlzm1n1LU=;
        b=vErNverjN77QYOHuiAMK+/oRYkmKGEwGJB+J9hXONyl8IO5kCG0SLcdeCYEHDDAJ/r
         pmsoAq8/MUNJJjpZSQ+UIUiJYTpsaNK8OGJiI2mpesl1XhTYUDER4WGbflU1GW8s3RQI
         jeOfi2WQ4Dc85WM5JDzap1AJVcCvWtv8xCzy1ua8rpeIX3ts2paXOG65E78lTDN9ThdQ
         Bwja4JsbBFGpyYV55eu/l263Nd6gOK2bXC6SANPU2Mn2foJ0WePcUjH6EUDukPMYPiLu
         SmybYxvc3kOxESxZ69oDjsriZiQMkt3o7reeMBHtMAw4pMAJcz4VIE/+ucJlXx/iiEpc
         kSYg==
X-Forwarded-Encrypted: i=1; AL+hErFomGJ5DjbaX4RjcmhD08tFCZwDM0wxmKqvImM1VdXnr8OG3h+iNSH5TKgHTmmWSjleBJRxpFg+wuzdZGA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLLi4NnpoCQWjEZdJIw9ETJ5mwNPjLDuiDeTRt7yks5XMUX4AP
	NniAfYT1bMGX4NZeAqOq15JBZtQNQzvlymwo5HWfw2arALueJsvy5JXM
X-Gm-Gg: AZFdTZe8RMFDCR2yZmBFl0tYgxvz0Itd7xRp6YU5GTp7Tn2LyJS0s8D4vYVjRIHs9kn
	xYko+07ZmSrPOHqH6esRh5C0R2m0F5E11V9dvhwj4mV1hpFoUePpj0r1denEzmAi1RESnfVihgn
	zF/z4edJZNu8NgtMHcfCxZg6cGcNtECAjFslGiKLsPHRr0NLC39ORLN7h5oiD+oA3GGikasxY/0
	9otiTaP8fQ7KymO0uh2Wq9uY8djQ6giLUR9EYLrD7OIg0sW2wGsVGjw6MdgZN9+eVPCEX+tk4AF
	9uTR9A3wuICad8puYIkAE28Eg8Aoo9t+QqVluGIHRK8wyEKy5FL8pTBYmzZ7S0Dw+FQFqqPRIuR
	ZCQNkkGheVEwoT3XaGNbcU3m5n0U5Nbf08pSj9rGI/Lwb/Jt+uMD2UdegY3EQ11CxB7vi7M2dao
	BjguCMOB6L0DpEvdmtbzjcao1fEHq7ut37VWHUWy7fFZdC1zJF0EeXRebbujvbyCL5Aj0u1H3DB
	WWt1J5cD8meaCQcP8dtNpOaWDeCWGcXP021+fUAXowwkEIehVA66YQThes5teG/rKUlXDrT6+YW
	pJAGhAtADaj6Pnfs8CsCBONX93o/h65Cx+Nae1OCna2qufyetirvdKytnIVnTpdpOJOZHsWZpEE
	qxrvxWsULb23OfWX1JYR1/rfFr3lij4ObFJb2RXVg+SYPVTRpbPLbEA6rglCix2FL8E5EjNjnyA
	MIBewSRZa+oG47ZJ4=
X-Received: by 2002:a05:600c:4f88:b0:4bf:3c2f:a18c with SMTP id 5b1f17b1804b1-4bf3c2fab1fmr140527535e9.14.1798655837551;
        Wed, 30 Dec 2026 10:37:17 -0800 (PST)
Received: from fedora.tail98ccd.ts.net (p200300e12739940006e5a3585e9de5de.dip0.t-ipconnect.de. [2003:e1:2739:9400:6e5:a358:5e9d:e5de])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcebd9c2csm550995455e9.2.2026.12.30.10.37.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:37:17 -0800 (PST)
From: Christoph Loy <loy.christoph@gmail.com>
To: bhelgaas@google.com
Cc: linux-pci@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rathodpriyank@google.com,
	Christoph Loy <loy.christoph@gmail.com>
Subject: [PATCH v2 0/4] PCI: acpiphp: Fix bridge window assignment on rescan
Date: Wed, 30 Dec 2026 19:37:00 +0100
Message-ID: <20261230183704.20702-1-loy.christoph@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222111803.35010-1-loy.christoph@gmail.com>
References: <20261222111803.35010-1-loy.christoph@gmail.com>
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

This series fixes Thunderbolt 3 dock hotplug on a Dell XPS 15 9570
with an Alpine Ridge controller: the NHI behind the non-hotplug
bridge 03:00.0 was assigned a BAR inside system RAM
([mem 0x00100000-0x0013ffff]) and the thunderbolt driver failed to
probe, because acpiphp_native_scan_bridge() only assigned resources
below the bridge and never allocated or programmed the bridge's own
windows after they had been disabled as unused while the bridge was
empty.

Patch 1 is a prerequisite in PCI core resource assignment: do not
release bridge windows outside the hierarchy that the next
assignment round will reassign, so a failure to fit a bridge's own
window cannot tear down sibling subtrees.

Patch 2 switches acpiphp_native_scan_bridge() to
pci_assign_unassigned_bridge_resources(dev) and recurses
acpiphp_sanitize_bus() into dev->subordinate so children below the
bridge with failed assignment are removed before being added.

Patch 3 gates the assignment to bridges that actually need it
(window unassigned, new child discovered, or unassigned required
child resource), leaving already-active unchanged bridges alone.

Patch 4 holds the bridge resumed across the survey and assignment
to close a runtime-suspend race with bridge_d3.

Tested on Dell XPS 15 9570 with a ThinkPad Thunderbolt 3 Dock
(hotplug works, NHI probes, boltctl lists the dock).

Known limitation, pre-existing and not addressed here: bridges are
still assigned immediately in bus-list order inside the rescan loop
rather than two-phase by descending alignment; with two previously
empty bridges gaining children in a tight parent window this could
fragment alignment for a later sibling. I kept this out of this 
patch series to keep the change focused.

v2:
- Rebased on pci/next (resolves conflict with
  pci_bus_size_and_assign_resources()).
- Add prerequisite setup-bus guard (finding: parent-window release).
- Squash acpiphp_sanitize_bus() recursion into patch 2 (finding:
  reset child BARs below bridges).
- Gate assignment to bridges that need it (findings: disruption of
  active bridges, failed child BAR teardown).
- Hold bridge resumed across survey+assignment (finding: runtime
  suspend race).

Christoph Loy (4):
  PCI: Don't release windows outside the reassigned hierarchy
  PCI: hotplug: Assign bridge windows when rescanning non-hotplug
    bridges
  PCI: acpiphp: Only assign bridge resources when needed
  PCI: acpiphp: Hold bridge resumed during resource assignment

 drivers/pci/hotplug/acpiphp_glue.c | 118 ++++++++++++++++++++++++++++-
 drivers/pci/setup-bus.c            |  27 ++++++-
 2 files changed, 141 insertions(+), 4 deletions(-)

-- 
2.56.1
