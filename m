Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834478;
	b=oOvj/i1YbJEztdmAHCY6nRDYBOYGqYm66NVp9X86u0kyyrxMtfElzX80DVnJoB3BGtz+
	 DAR+icYmQ0U0Yr9CqIjAjPMXq4Ez/FUvjx+uZTGgrsCplb1eO+qKj/0T3gU+5F+DmhZHH
	 eL7e5lev1uE2m9q1yZhWccnhrmy5hdr1cTGnW9JDX7aWOyej4NtjvbdjdEeljH3Xf3EB+
	 SNkR7uuefBVG8NH+Nzoqv3xEzFcY7eK81MJxCesZ8iYZfm1MnfyqRhmRqSFxt1ri5HXLS
	 b7aqsiyt0l2nWJKR8OSzAJ1yb0ibit0qEVV2TxRnMwndaIzz43dI3I88aU6rQbDtoQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834478;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=oGX6TBnVRlB+SwHR1/XHPSWGtkj7XhYhmYbNC1DRlqA=;
	b=Tl8P2EFsCWurPvEreMcq5cMRNd4FYR+jnYK6Sutldd9c9ZTJsOHkl4g6sMsiww7Qv7JL
	 xomnWnbjz/73S1l4eAU9VEyT9vN4XxbFtFn/RbmfgLIHzz8ZEWOsgX7uN/AYjQJ7pfrFW
	 1TsnfQp0R85w/SkkCOvkynBPJO0c29qWt6XM7PXmJU6GKvRzDAHaXEUEdBthzUV5FAwjg
	 berqvWdsWlMi3whadeej+YTw9YcHv9G6JZZ7poffDnW61v/Lix9XzGZEYHupbCYEAt5zK
	 3HEOKmkbDLb+w7+eFFt48ft5+UqT355S4AZZIbvLQ374AtSUTp7CY/slS9fom9+yUZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="b/Vf2//r";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 37FB9606A682
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:41:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37FB9606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=b/Vf2//r
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 7722A1476;
	Wed,  9 Dec 2026 08:41:14 -0800 (PST)
Received: from e133894.arm.com (e133894.arm.com [10.2.80.62])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 5F4843F7B4;
	Wed,  9 Dec 2026 08:41:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796834477; bh=oAi78svLZKSM+lZpq5+RfTpHDQtdROsBZXdQroeBfLM=;
	h=From:Subject:Date:To:Cc:From;
	b=b/Vf2//rZdCWfU5pyUAenbsKYVqMARGcVauwHqfvm8jl//8Cm01y/vUu8H6PDMc2m
	 wGd9ntxAHJhiRnKvt3Aefs6ujs9BVr98GUXqOmvHRQxO0sja9Kg9CzDbd2uL876eR/
	 vkcclSOb9uKOKe+n+yqStsPmELnRSf4jeX7W0xnc=
From: Sascha Bischoff <sascha.bischoff@arm.com>
Subject: [PATCH v5 00/13] irqchip/gic-v5: Fix misc IRS and ITS host driver
 issues
Date: Wed, 09 Dec 2026 16:40:53 +0000
Message-Id: <20261209-host_gicv5_fixes-v5-0-1adf97b363aa@arm.com>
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
X-B4-Tracking: v=1; b=H4sIAJWEGWsC/33PTQrCMBAF4KtI1kYyk5+2rryHiKTpaCNoJalBK
 b27qW4qFJePme8NM7BIwVNk29XAAiUffXfLQa9XzLX2dibum5wZCjQAAnnbxf549i7p48k/KXI
 gIotVg2QVy+we6DPIan/45vioL+T6qWfaaH3su/D63Eww7f2pT8AFL5SsDRg0J6d3Nlw3rruyq
 TzhnKsFjpmTKmyDgqx05S+XMw7lApeZg3RQ6opKa+UvVzOOeoGrzIUyVX7AqaKZXR/H8Q3PQBM
 qfQEAAA==
X-Change-ID: 20261102-host_gicv5_fixes-1eeea29d2ea4
To: Marc Zyngier <maz@kernel.org>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
 Timothy Hayes <timothy.hayes@arm.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, 
 Jonathan Cameron <jic23@kernel.org>, 
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Fuad Tabba <fuad.tabba@linux.dev>, 
 Sascha Bischoff <sascha.bischoff@arm.com>, 
 Sashiko AI <sashiko-bot@kernel.org>
X-Mailer: b4 0.15.2

This series fixes issues in the GICv5 host IRS and ITS drivers.

The ITS invalidation serialisation fix addresses Sashiko's report of a
race between event and device invalidation commands [1]. The other
patches fix IRS allocation and routing, ITS table selection and cache
maintenance, ACPI coherency handling, and resource cleanup. The IRS
synchronisation change prepares for upcoming KVM callers.

Fuad reported missing cache maintenance and L1 invalidation when
allocating an L2 device table, as well as unsafe ITT cleanup after a
device invalidation timeout [2]. The series includes his cache-clean
patch, invalidates the L1 DTE after publishing the L2 table, and
retains the ITT if device invalidation times out. The L2 IST timeout
fix is deferred at Lorenzo's request while he reworks the approach.

The IRS changes:
* Reject allocation of an SPI without a backing IRS and warn about
  broken firmware.
* Only program IRS_PE_CR0.DPS when 1-of-N routing is supported.
* Serialise synchronisation requests and their completion polls in
  preparation for upcoming KVM callers.

The ITS changes:
* Serialise event and device cache invalidations, which share the
  DIDR register.
* Select linear device and interrupt translation tables when one L2
  table covers the full ID space.
* Honour the ACPI noncoherent flag.
* Use firmware-node names in initialisation warnings.
* Invalidate the device cache before freeing an ITT.
* Correct cache-maintenance sizing after limiting the DeviceID width.
* Release the reserved MMIO region if DT-based ITS initialisation
  fails.
* Retain the ITT if device invalidation times out during registration
  or teardown.
* Clean a new L2 device table before publishing its valid L1 DTE.
* Invalidate the L1 DTE immediately after publishing the L2 device
  table, including when device registration subsequently fails.

Patches 1-12 fix existing host driver issues and carry both Fixes: and
Cc: stable trailers. The last patch serialises IRS synchronisation for
upcoming KVM callers. The existing host caller is already serialised
by the LPI irqdomain mutex, so the race only becomes possible once the
KVM ITS series [3] is merged. Patch 13 therefore has neither a Fixes:
nor a Cc: stable trailer.

The series is based on v7.4-rc6. Thanks to Lorenzo for the review and
to Fuad for the additional reports and cache-clean patch.

Sascha

[1] https://sashiko.dev/#/patchset/20261016155741.979985-1-sascha.bischoff@arm.com?part=11
[2] https://lore.kernel.org/r/20261112145814.853424-1-fuad.tabba@linux.dev
[3] https://lore.kernel.org/r/20261102194454.4086911-1-sascha.bischoff@arm.com

Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
---
Changes in v5:
- Rebased onto v7.4-rc6.
- Moved the IRS synchronisation patch to the end of the series.
- Added Cc: stable to all patches with a Fixes: tag.
- Dropped the whitespace-only change in the linear device table size fix.
- Collected Fuad's Reviewed-by tags.
- Link to v4: https://patch.msgid.link/20261125-host_gicv5_fixes-v4-0-0469743c47d8@arm.com

Changes in v4:
- Rebased onto v7.4-rc4.
- Dropped the L2 IST timeout patch at Lorenzo's request while he
  reworks the approach.
- Clarified that IRS synchronisation serialisation prepares for
  upcoming KVM callers; removed its Fixes and Cc: stable tags.
- Collected Reviewed-by and Acked-by tags.
- Use FW_BUG for unimplemented SPI warnings.
- Mark retained ITTs, including L2 pointer arrays, with kmemleak_not_leak().
- Return early on device teardown invalidation failure.
- Inline L1 DTE invalidation and explain the effective EVENTID_BITS.
- Link to v3: https://patch.msgid.link/20261118-host_gicv5_fixes-v3-0-13c1859e8aa3@arm.com

Changes in v3:
- Rebased onto v7.4-rc3.
- Added Fuad's patch to clean an L2 device table before publishing it.
- Retain the L2 IST and its L1 entry on a mapping timeout, and reject
  subsequent allocation attempts that would overwrite a pending mapping.
- Retain ITTs when device invalidation times out during registration
  or teardown.
- Added L1 DTE invalidation immediately after publishing an L2 device
  table, keeping single-device invalidations for registration and teardown.
- Reworded the IRS synchronisation and ITS invalidation commit messages
  to describe the host issues without relying on future KVM support.
- Collected Acked-by tags and reordered commit trailers as requested.
- Link to v2: https://patch.msgid.link/20261104-host_gicv5_fixes-v2-0-e47ad20ea3c8@arm.com

Changes in v2:
- Explained why IRS synchronisation uses a raw spinlock in the KVM
  affinity path.
- Clarified the ITS invalidation race and described the KVM forwarding
  path.
- Reworked to calculate the device-table size after capping the
  DeviceID width.
- Reordered local declarations in the ITS probe function to be in
  reverse fir tree order.
- Added Acked-by tags.
- Link to v1: https://patch.msgid.link/20261102-host_gicv5_fixes-v1-0-743b61626fc5@arm.com

---
Fuad Tabba (1):
      irqchip/gic-v5: Clean a level 2 device table before making it valid

Sascha Bischoff (12):
      irqchip/gic-v5: Reject SPIs not backed by an IRS
      irqchip/gic-v5: Only set IRS DPS when 1ofN routing is supported
      irqchip/gic-v5: Serialise ITS invalidation commands
      irqchip/gic-v5: Use linear DT and ITT when L2 covers all IDs
      irqchip/gic-v5: Honour ACPI ITS noncoherent flag
      irqchip/gic-v5: Use firmware node name in ITS warning
      irqchip/gic-v5: Invalidate ITS device cache before freeing ITT
      irqchip/gic-v5: Clean the allocated linear device table size
      irqchip/gic-v5: Release ITS MMIO region on DT probe failure
      irqchip/gic-v5: Retain the ITT when device invalidation times out
      irqchip/gic-v5: Invalidate the L1 DTE when allocating an L2 device table
      irqchip/gic-v5: Serialise IRS synchronisation requests

 drivers/irqchip/irq-gic-v5-irs.c   | 22 ++++++----
 drivers/irqchip/irq-gic-v5-its.c   | 85 +++++++++++++++++++++++++++++++-------
 drivers/irqchip/irq-gic-v5.c       |  9 ++++
 include/linux/irqchip/arm-gic-v5.h |  1 +
 4 files changed, 96 insertions(+), 21 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261102-host_gicv5_fixes-1eeea29d2ea4

Best regards,
--  
Sascha Bischoff <sascha.bischoff@arm.com>

