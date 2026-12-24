Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798116115;
	b=OR2f/M7RRytUAQBYE3PE3ASrVwECs/z9XBjeZC4RzRzBem9P1z17AYq6v9bXFK64AIGn
	 fiHVo4a82+MeI2rAISTt+ofuXh7x2utncFpyQcN83h/2xBK4bIjWc5iNLbq0Mn3W8g4qd
	 wfhY1B1LWqYHwlEW01sasfRE5e7F9kxIvrZsuoirJKVPNMKhbMHgGt+gsoCtKrjQ1+hg7
	 rLuzG32m0w6vrCkIdxMLV1QITWNTu6nHN3HA8f0/WvJXderY+qepMoSzbhV8R1htMpYco
	 V1hNBPJb/XgLuUwoXnOAQycgWfvrv/UT2dHQf3pgj4OdqRPvySk2OlIJnIl+jsCPYMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798116115;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=FAWaYqUnRzoTtGWl9+JKqb5r5qqxmgb4E88dkHyUb0E=;
	b=lhg/OvZZxPcQR6zZL07F4glUc1osP+71FW60UoG/Ei4fOnDhu7E7dqpnHS4YH0OcFrbS
	 kzyYsImp+uo55TMv8itOR6lhP7U1vjtAkFZWzQcUkLkcNCw2C6MBKmhAh/vDeBwW5bt8h
	 KLZ9TWaVNlGOkVmGYOIFrRJxUSTeAcAf3WJ8hinyEPY4NfNhGezHxuPhzXG+19mQ9nhyG
	 9lb89zhbFc90yGhfTgeSFzucVoe133jZAlDK7/O4oqnEB2nIH7Iz5eGqkAKlc40+Yip7r
	 23WNFErqfXUwa3gRkuBUQ5IsIhzDVfnn6nlkBd0VhyvbdHWNqU13lzeB9i9idL5k/Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b="gNt/5U7q";
	arc=none smtp.remote-ip=113.46.200.221
Received: from canpmsgout06.his.huawei.com (canpmsgout06.his.huawei.com [113.46.200.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16EC0606A33A;
	Thu, 24 Dec 2026 12:41:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16EC0606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=gNt/5U7q
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=FAWaYqUnRzoTtGWl9+JKqb5r5qqxmgb4E88dkHyUb0E=;
	b=gNt/5U7qzGxUmHNr961SzgMSD60OFm9lYRX2/wMre0+9Gef4DOIB6jrJwuZTKWEA73E1hQDGc
	ycglcj0Y/h246Taa93daZoH5PUzVGOiXZCmfaDOWBsxjj7cIxx6WHhj95PUZd9nQminLO7EyTZY
	H3rVC7uObFbS+UtJTxE+Atk=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jw7jy6V04zRhQV;
	Thu, 24 Dec 2026 20:40:06 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id C88B04057D;
	Thu, 24 Dec 2026 20:41:44 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 24 Dec
 2026 20:41:43 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <james.morse@arm.com>, <ben.horgan@arm.com>, <reinette.chatre@intel.com>,
	<fenghuay@nvidia.com>, <catalin.marinas@arm.com>, <will@kernel.org>,
	<mark.rutland@arm.com>, <corbet@lwn.net>, <skhan@linuxfoundation.org>,
	<rdunlap@infradead.org>, <tony.luck@intel.com>, <Dave.Martin@arm.com>,
	<babu.moger@amd.com>, <fustini@kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<hpa@zytor.com>, <gshan@redhat.com>, <x86@kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-doc@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
CC: <ruanjinjie@huawei.com>
Subject: [RFC PATCH 0/4] arm_mpam: Expose the MBWU read/write bandwidth filter
Date: Thu, 24 Dec 2026 20:41:58 +0800
Message-ID: <20261224124202.2712922-1-ruanjinjie@huawei.com>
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
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemk200008.china.huawei.com (7.202.194.74)

MPAM MBWU monitors support an optional read/write bandwidth filter
(MSMON_CFG_MBWU_FLT.RWBW) that selects reads only, writes only, or both.
The driver probes MPAMF_MBWUMON_IDR.HAS_RWBW but always programs RWBW as
0b00 and does not expose the filter to resctrl.

The patch organization is as follows:

- Patch 1 rejects an empty event_filter configuration, which has no
  defined meaning and conflicts with MPAM RWBW 0b00 (count both).

- Patch 2 saves RWBW with the MBWU monitor state, so a power management
  reset preserves the selected filter.

- Patch 3 moves the MBM transaction table behind
  resctrl_arch_mbm_transactions(). x86 keeps its existing names and
  behaviour; arm64 provides an empty stub.

- Patch 4 adds MPAM's reads/writes options, makes mbm_total_bytes
  configurable when HAS_RWBW is set, and programs the selected filter when
  reading counters.

Tested on QEMU [1] which advertise HAS_RWBW and split modeled traffic
evenly between reads and writes.
- MBWU delta over 2 seconds: both ~20.1 GB, reads ~10.0 GB, writes
  ~10.0 GB.
- event_filter: default reads,writes; unsupported name and empty write
  return -EINVAL; filter changes apply to subsequent reads.
- Without HAS_RWBW: event_filter remains read-only and counters stay
  at full rate.

[1]: https://github.com/ruanjinjie-eng/qemu/commits/mpam_rwbw/

Any feedback and suggestions are highly welcome. Subsequent testing
will be conducted on real hardware.

Jinjie Ruan (4):
  fs/resctrl: Reject an empty event_filter configuration
  arm_mpam: Save and restore the MBWU read/write filter
  arm,x86,fs/resctrl: Make MBM event transactions architecture specific
  arm_mpam: resctrl: Expose the MBWU read/write bandwidth filter

 Documentation/arch/arm64/mpam.rst     |  4 ++
 Documentation/filesystems/resctrl.rst | 16 +++++-
 arch/x86/kernel/cpu/resctrl/monitor.c | 18 +++++++
 drivers/resctrl/mpam_devices.c        |  2 +
 drivers/resctrl/mpam_resctrl.c        | 71 ++++++++++++++++++++++-----
 fs/resctrl/monitor.c                  | 37 +++++---------
 include/linux/resctrl.h               | 21 ++++++++
 include/linux/resctrl_types.h         |  3 --
 8 files changed, 132 insertions(+), 40 deletions(-)

-- 
2.34.1

