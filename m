Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252945;
	b=bU94oBJIRH+Dy/J2CsNi4dR3RZeHsviNCv/lk1i49rspF/5pYVLJisPBmhtROiUfX0Df
	 HmZM4S0HaisNxMx6uXA1xNz7SOs0i+yJWkmy2pgexkvNH2nWsVvLUwKzMQF0CIyy5to+b
	 tnLACeRLqRZ8YJLrTrtgVQQZ2W8SC+j8EWOIJ+yBZoLdG6hOqIUv8Fz7nzPKPjTTQMFpd
	 eu6yD+3WjU5Ek4ICM8rSAKA/Bq012DgtKoksi2+HEvGQAAyrm/Qd/1L56syyJyklbE7pY
	 3DZ6r0d96GD5YmeKBQ3cwDTtE9yD5uuRb/vj5u1AHRd1PEwGZN54f3vaStgRLDfrtSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252945;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=lh4P8IFw/D3a9Wj8NbD12VDjUoBU7mXbNcuR4WZUztE=;
	b=0dMBmY2hhRUClMHCjDy+LlOQI4YweIFG7DaOEcawTbI0qEwCf6FCkEO/O2Wk2lac2Abb
	 cpv/0Y5OkQlBPd47p0PqQrK/7ellcdPljFsKwi6t3suMoFv0aRtsffXDFWF8yjo+5IXwH
	 2GZOmLgyIM8jbgmO8bSh7ITYbbrjO3hmmmWja4PSJAzKiuOTHKEb2q5juXS/PgUNKLl/C
	 d+gMagObEgvaL3DHSUdF+59LvYwa502uwbvW2nNscBdHelYkLyb5WPBr+ZdyN891+Asvk
	 UpfmpA/yVjEGiCR0cqmi4Ra2K+6OjMaaJWRWVOoSILwpTpMPbBHZxOUT69pawTmDh7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=52twEmXv;
	arc=none smtp.remote-ip=113.46.200.225
Received: from canpmsgout10.his.huawei.com (canpmsgout10.his.huawei.com [113.46.200.225])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE942606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:55:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE942606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=52twEmXv
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=lh4P8IFw/D3a9Wj8NbD12VDjUoBU7mXbNcuR4WZUztE=;
	b=52twEmXvukJ5zAozQg4iDULDYozdjApJwu/9afjhUTcu0ljHecanFvRYXJEubJcT9cYbIKDCn
	wpt3FWSJ61+j00ry3U3pN+D157JkeeOGsMv3tTk/yW9MT4HRsJxRZh0uklsUXZ6E79T0mY7JR90
	N9gwjhMXyokqNc2pux99I0A=
Received: from mail.maildlp.com (unknown [172.19.163.214])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jp0Vl6BQcz1K9C2;
	Mon, 14 Dec 2026 20:54:07 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 0A0444056C;
	Mon, 14 Dec 2026 20:55:39 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 20:55:38 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <james.morse@arm.com>, <ben.horgan@arm.com>, <reinette.chatre@intel.com>,
	<fenghuay@nvidia.com>, <tony.luck@intel.com>, <Dave.Martin@arm.com>,
	<babu.moger@amd.com>, <fustini@kernel.org>, <x86@kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH v11 0/9] arm_mpam: Introduce Narrow-PARTID feature
Date: Mon, 14 Dec 2026 20:55:38 +0800
Message-ID: <20261214125548.532139-1-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemk200008.china.huawei.com (7.202.194.74)

In ARM MPAM, a monitoring group is defined by a (PARTID, PMG) pair.
However, many production platforms implement only a single PMG bit,
limiting the total number of monitoring groups long before the request
PARTID space is exhausted.

Platforms with "PARTID narrowing" mitigate this by mapping multiple
request PARTIDs onto a single internal PARTID. The internal PARTID
dictates the control group configuration, while each individual request
PARTID functions as an independent monitoring group. This decouples
control and monitoring allocation, allowing more monitoring groups
than the PMG constraint normally permits.

Using request PARTIDs beyond the internal range is only safe when no MPAM
class loses a non-aliasing control. While aliasing controls (e.g., cache
portion bitmaps) can be safely replicated across request PARTIDs,
non-aliasing controls (e.g., cache capacity) are additive and cannot.

To ensure safety, this series implements a completely static grouping
policy evaluated once before resctrl_init(). If any class contains
non-aliasing controls without narrowing capabilities, the expansion
is bypassed. This infrastructure remains completely transparent
to user-space.

This series is based on v7.4-rc6.

This patch set is organized as follows:
- Patches 1-2: Preparatory helpers, no functional change
- Patch 3: Track the internal and request PARTID limits per class
- Patches 4-5: Driver-side modulo interleaving and a flat global RMID
- Patch 6: Identify the non-aliasing controls
- Patch 7: Use the request PARTIDs beyond the internal range
- Patch 8: Derive the PARTID mapping from setup-time constants
- Patch 9: KUnit tests for the narrow-PARTID  helpers

This series is also available at:
	https://github.com/ruanjinjie-eng/linux/commits/narrow_partid_v11

Testing
=======

Verified on QEMU with the MPAM narrowing model [1]. The QEMU model exposes
64 request PARTIDs that narrow onto 32 internal PARTIDs with a single
PMG, so the extra request PARTIDs double the number of monitoring groups:

	mpam:mpam_resctrl_configure_partids: PARTIDs: monitor=64 closid=32 extra=1
	MPAM enabled with 64 PARTIDs and 1 PMGs

Re-tested on v7.4-rc6 with [2]:
- Resctrl mounts with num_closids=32 and num_rmids=64 (extra request
  PARTIDs in use).
- CDP reduces these to 16 and 32, L3DATA/L3CODE schemata write and read
  back correctly, and resctrl is remounted after CDP.
- A monitoring group with a background write workload accumulates
  mbm_total_bytes across the read interval (~20 GB/2 s), and the
  host-side check sees the guest's schemata in the emulated MSC registers.
- KUnit: 159/159 pass.

[1]: https://lore.kernel.org/all/20261208035813.3983305-1-ruanjinjie@huawei.com/
[2]: https://github.com/ruanjinjie-eng/mpam_testcase/tree/qemu

Changes in v11
- Drop the bugfix patches, submitted as seperate bug fix series.
- Derive the PARTID mapping from setup-time constants (James)
- Add a terminology section for request and internal PARTIDs (James)
- Treat a zero partid_max as a valid 0-based limit, start the vMSC limits
  at the min() identity (sashiko).
- Step through a control group's request PARTIDs when writing its
  configuration.
- Translate a request PARTID to its internal PARTID before halving it
  for CDP (sashiko).
- Record why priority is aliasing control and proportional stride is
  not (James)
- Check the CLOSID count when enabling CDP (sashiko)
- Inspect the RIS for non-aliasing controls, require the request range to
  exceed the internal one (sashiko)
- Disable expansion without a usable monitor, and clear the PARTID
  map on setup errors (sashiko).
- Initialise request PARTIDs beyond the control groups when the expansion
  is blocked.
- KUnit tests save and restore the live PARTID map, cover CDP with extra
  request PARTIDs, use the setup-time constants, and enable the MPAM
  driver in .kunitconfig.
- v10: https://lore.kernel.org/all/20261020134239.3921377-1-ruanjinjie@huawei.com/

Previous Versions
=================

    v9: https://lore.kernel.org/all/20261012082ei.com/
    v8: https://lore.kernel.org/all/20260413085405.1166412-1-zengheng4@huawei.com/
    v7: https://lore.kernel.org/all/20260317132ei.com/
    v6: https://lore.kernel.org/all/20250222112448.2438586-1-zengheng4@huawei.com/
    v5: https://lore.kernel.org/all/20250217031ei.com/
RFC-v4: https://lore.kernel.org/all/20250104101224.873926-1-zengheng4@huawei.com/
RFC-v3: https://lore.kernel.org/all/20241207092ei.com/
RFC-v2: https://lore.kernel.org/all/20241119135104.595630-1-zengheng4@huawei.com/
RFC-v1: https://lore.kernel.org/all/20241114135i.com/

Jinjie Ruan (9):
  arm_mpam: resctrl: Add resctrl_closid_rmid_to_partid_pmg() helper
  arm_mpam: Add a helper to check a PARTID is in a CLOSID
  arm_mpam: Track the PARTID and internal PARTID limits per class
  arm_mpam: Divide the PARTIDs between the control groups
  arm_mpam: resctrl: Map resctrl RMIDs onto the request PARTIDs
  arm_mpam: Identify the non-aliasing controls
  arm_mpam: Use the request PARTIDs beyond the internal range
  arm_mpam: Derive the PARTID mapping from setup-time constants
  arm_mpam: resctrl: Add kunit tests for narrow PARTID helpers

 drivers/resctrl/.kunitconfig        |   5 +
 drivers/resctrl/mpam_devices.c      | 166 ++++++++-
 drivers/resctrl/mpam_internal.h     |  48 +++
 drivers/resctrl/mpam_resctrl.c      | 359 ++++++++++++++++--
 drivers/resctrl/test_mpam_devices.c |   3 +
 drivers/resctrl/test_mpam_resctrl.c | 560 ++++++++++++++++++++++++++++
 fs/resctrl/monitor.c                |  14 +-
 7 files changed, 1090 insertions(+), 65 deletions(-)
 create mode 100644 drivers/resctrl/.kunitconfig

-- 
2.34.1

