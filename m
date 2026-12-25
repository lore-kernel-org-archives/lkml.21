Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798190128;
	b=OHTolWGytoor3pZ8p/ir9zd4gBpc7wxSkVll9fMoWCMj+mv6ESov3U3R/8MDMqlprFAT
	 qleXPXQsSrFC6MHNuvpQoZhFHRQpEOjgeSRW4mvYp0Zmfp+DnpF3grJn/M4eyPZwuo6MI
	 9X1uCXkot1elB0uiyVGhPiNoezwIn+VlS1RR4lT1yM5EeoO2uEHkAS9XLll20Ey0udV6l
	 C2i9ycVqbC3NLfLSaOswDK32AAhC7WKfz2OpJqkhHZEHcrPwrH0uoifJ3c1CDceDPBX1Y
	 zhug0UzGkDTxizOR94851peuUa9kCkP9p+TluzE7RIEgv7bgj2S7NlMkDfqy3zf/FDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798190128;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=GWfPYEJ9Ol1zrZPVrU4YsZhe/Y6KREzB7hB1xVfqF0U=;
	b=4WSPYXBRTu7V+Xc9Y/UMj1yPqmAfYxgDNWnw99Ne1WhsYpp3qb8o9KjQM5zrrUcYa+iZ
	 2713PFaoPGivKbw58cerOscaDLyCXvMvGBcx5ip/dbWi6k70ve9VLqCMq0weVLFvIJ1Cv
	 hsxJQfClCv1GgbJpmxe0EcqKy8/cpqyDF/0HrPc0Smh/W3hx+tkFeUgksR2bOyGeOy8+G
	 pK2YeJTgBdY16SB2GZuoddtlEw2LVSww1WMI2WzvFZ8bC09+4aV34FMwABxPJYUZK4BmC
	 cfMJFYf4x08IE2yLatvWzjMTPR1iV9uv3BhcqOOeC3X6QhO5kEUzESOWOVBaHSzg3xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=mzLjFtxR;
	arc=none smtp.remote-ip=113.46.200.225
Received: from canpmsgout10.his.huawei.com (canpmsgout10.his.huawei.com [113.46.200.225])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF342606A320;
	Fri, 25 Dec 2026 09:15:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF342606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=mzLjFtxR
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=GWfPYEJ9Ol1zrZPVrU4YsZhe/Y6KREzB7hB1xVfqF0U=;
	b=mzLjFtxRtrtDZxrUo8ZM+ag5IYVVt7tMDRpN6dTieZjlM8/KjNXPNxTXT7Xp/5poES6OV829n
	lblBJO2P1UDSxhKBswOJk6orw0s/+AoxBMOO2noRW8Q19UfQEXPNCsJEy7uDek3RHCd1jEKj0wy
	q29VTHnbkUNrFc00jwTv4kg=
Received: from mail.maildlp.com (unknown [172.19.163.214])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jwg5F6tqwz1K96k;
	Fri, 25 Dec 2026 17:13:37 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id D24B74057C;
	Fri, 25 Dec 2026 17:15:15 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 25 Dec
 2026 17:15:14 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <james.morse@arm.com>, <ben.horgan@arm.com>, <reinette.chatre@intel.com>,
	<fenghuay@nvidia.com>, <catalin.marinas@arm.com>, <will@kernel.org>,
	<mark.rutland@arm.com>, <corbet@lwn.net>, <skhan@linuxfoundation.org>,
	<rdunlap@infradead.org>, <tony.luck@intel.com>, <Dave.Martin@arm.com>,
	<babu.moger@amd.com>, <fustini@kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<hpa@zytor.com>, <gshan@redhat.com>, <tan.shaopeng@jp.fujitsu.com>,
	<jic23@kernel.org>, <x86@kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-doc@vger.kernel.org>, <linux-kernel@vger.kernel.org>
CC: <ruanjinjie@huawei.com>
Subject: [RFC PATCH v2 0/6] arm_mpam: Expose the MBWU read/write bandwidth filter
Date: Fri, 25 Dec 2026 17:15:28 +0800
Message-ID: <20261225091534.2823633-1-ruanjinjie@huawei.com>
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

MPAM MBWU monitors support an optional read/write bandwidth filter
(MSMON_CFG_MBWU_FLT.RWBW) that selects reads only, writes only, or both.
The driver probes MPAMF_MBWUMON_IDR.HAS_RWBW but always programs RWBW as
0b00 and does not expose the filter to resctrl.

The patch organization is as follows:
- Patch 1 rejects an empty event_filter configuration.
- Patch 2 preserves RWBW across power management.
- Patch 3 allows configuring a monitor without reading the counter.
- Patch 4 moves the MBM transaction table behind
  resctrl_arch_mbm_transactions().
- Patch 5 requires RWBW support on every RIS in a vMSC.
- Patch 6 exposes MPAM's reads/writes filter through event_filter and
  applies filter changes immediately.

Tested on QEMU [1] which advertises HAS_RWBW and splits modeled traffic
evenly between reads and writes.
- MBWU delta over 2 seconds: both ~20.1 GB, reads ~10.0 GB, writes
  ~10.0 GB.
- event_filter changes take effect immediately: after writing reads, the
  first read 2 seconds later already reports ~10.1 GB without an
  intermediate read.
- event_filter default is reads,writes; unsupported name and empty write
  return -EINVAL, and an empty write leaves the filter unchanged.
- Without HAS_RWBW: event_filter remains read-only and counters stay at
  full rate.

[1]: https://github.com/ruanjinjie-eng/qemu/commits/mpam_rwbw/

Any feedback and suggestions are highly welcome. Subsequent testing
will be conducted on real hardware.

Changes in v2
- Require RWBW support on every RIS in a vMSC; bitmap_or() could
  advertise RWBW when a RIS lacks it, mixing filtered and unfiltered
  counts (sashiko)
- Keep resctrl_arch_is_evt_configurable() false; mbm_cntr_configurable
  already controls event_filter writability (sashiko)
- Add a configuration-only monitor path and program the selected filter
  in resctrl_arch_config_cntr() right after reset, so event_filter changes
  apply immediately and PM state does not save the old filter (sashiko)
- v1: https://lore.kernel.org/all/20261224124202.2712922-1-ruanjinjie@huawei.com/

Link: https://sashiko.dev/#/patchset/20261224124202.2712922-1-ruanjinjie%40huawei.com

Jinjie Ruan (6):
  fs/resctrl: Reject an empty event_filter configuration
  arm_mpam: Save and restore the MBWU read/write filter
  arm_mpam: Allow configuring monitors without reading the counter
  arm,x86,fs/resctrl: Make MBM event transactions architecture specific
  arm_mpam: Require RWBW support on every RIS in a vMSC
  arm_mpam: resctrl: Expose the MBWU read/write bandwidth filter

 Documentation/arch/arm64/mpam.rst     |  4 ++
 Documentation/filesystems/resctrl.rst | 16 ++++-
 arch/x86/kernel/cpu/resctrl/monitor.c | 18 ++++++
 drivers/resctrl/mpam_devices.c        | 25 +++++++-
 drivers/resctrl/mpam_resctrl.c        | 87 +++++++++++++++++++++++----
 fs/resctrl/monitor.c                  | 37 ++++--------
 include/linux/resctrl.h               | 21 +++++++
 include/linux/resctrl_types.h         |  3 -
 8 files changed, 169 insertions(+), 42 deletions(-)

-- 
2.34.1

