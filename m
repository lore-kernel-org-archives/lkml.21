Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731743;
	b=vkmTgqxjuCjW+JW5882KT1iPKdCHsIR9qFF3CaFfwc1OzMaaxhA+RjkMfCjBK+aSuJwp
	 jzmJhgwzQ1TXKzpW/WjD+g5EoIug4IHswxuM3O4kueXDc4UzumAv0/tcfBnwepU2laCNm
	 iUy2SZydc2IZErjT12Jq+NtfMN9RZEH48v6aGcEUk0T9fMs4Vto751q67zSbW/mUOA6hH
	 stnpdhhRHOxrIqSZatnDDcJlzRoEYTDf0gQykSDuZnlPpqlrtj6tlrqbuL7hDNRqLrSrn
	 R89yc6CpWQ8ZKNB9YsOwYsKTm9S61SJkN8LBL2hVMlB0HQ+/QgyyArhxFciHhEC9m5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731743;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=CaqCrQAMVXVOYI4xe0Hr/OUoz01qvEFv6rYbwMvaS44=;
	b=F+8aYgFmOySBPqM+8C1cctOXwiUGGmvpuyj9v+V/81miPeafgqB7/HbfonB7WCjgeJUY
	 v1h4StHCCdFtWuYk0B4vhuplczZugwtuGxtLeU1576YZznRdTmkmuVGn4ZFuWEwe1O40e
	 wW7CCACBK9hbJX5yY3Rd6a0fA2WlnxyCvgwGLGS/Ya6eIUnB6q0WSkO6HX2DDGa+cel1j
	 cwyTv7XTZ10jSTLMe1X9FlD4qXofXSZ+2mflr/BoELWzCFqBCF67787stvI2+Cj/by/qg
	 /O+3ls7JwPmWCLtTKg3GLvmfQMKUkWdO/GlfmaWChgKi4EaKNfNzr2gu+LT7rPraTcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Fgx4fJ+R;
	arc=none smtp.remote-ip=113.46.200.220
Received: from canpmsgout05.his.huawei.com (canpmsgout05.his.huawei.com [113.46.200.220])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FAC5606A32D;
	Tue,  8 Dec 2026 12:09:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FAC5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Fgx4fJ+R
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=CaqCrQAMVXVOYI4xe0Hr/OUoz01qvEFv6rYbwMvaS44=;
	b=Fgx4fJ+RwzWaon5BhPGTte8gn4JqGy406bxByxVJHn7njPWu7ZHyPGGCCfT/1zP7JSev6pbEC
	rwN5fIq5dYpvF3aM9ipC0rs0mxfh4nHUK8v4HTdC/J7+Xw0Zh5/kE1Z+AxLG9TDNI7rBqlbbkyO
	ePRlAZmQRBQ9C1VaRxCZCgM=
Received: from mail.maildlp.com (unknown [172.19.162.144])
	by canpmsgout05.his.huawei.com (SkyGuard) with ESMTPS id 4jkHmW4q4Lz12LD2;
	Tue,  8 Dec 2026 20:08:11 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 359BA4056E;
	Tue,  8 Dec 2026 20:08:52 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 8 Dec
 2026 20:08:51 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <tony.luck@intel.com>, <reinette.chatre@intel.com>, <ben.horgan@arm.com>,
	<Dave.Martin@arm.com>, <james.morse@arm.com>, <babu.moger@amd.com>,
	<fustini@kernel.org>, <corbet@lwn.net>, <skhan@linuxfoundation.org>,
	<rdunlap@infradead.org>, <bp@alien8.de>, <tan.shaopeng@fujitsu.com>,
	<gshan@redhat.com>, <jic23@kernel.org>, <fenghuay@nvidia.com>,
	<will@kernel.org>, <zengheng4@huawei.com>, <x86@kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH v8 0/8] fs/resctrl: Fix some resctl bugs related to mpam
Date: Tue, 8 Dec 2026 20:08:45 +0800
Message-ID: <20261208120853.4042454-1-ruanjinjie@huawei.com>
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
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 kwepemk200008.china.huawei.com (7.202.194.74)

Fix resctrl RMID allocation to report a retryable -EBUSY only when
the target CLOSID actually has RMIDs in limbo.

Split the domain-offline path out so it releases busy RMIDs without
allocating a monitor context it never uses.

Also unmount resctrl with the CDP state it was mounted with to fix
another bug with mpam cdp.

And do not allow monitor group move when the RMID index changes.

These fixes are split out of the v10 Narrow-PARTID series below.
	https://lore.kernel.org/all/20261020134239.3921377-1-ruanjinjie@huawei.com/

Changes in v8:
- Allocate the RMID LRU list after the CLOSIDs are set up (Reinette).
- Record the CDP state when the RMID LRU list is first built, and keep
  it as a bool (Reinette).
- Mark the RMIDs dirty without arming the limbo handler (Reinette).
- Walk the free list instead of all RMID index (Reinette).
- Cancel any limbo worker the unmount left queued on every domain (Reinette).
- Drop unnecessary cc stable for mpam CDP related bugfix (Reinette).
- Adjust the patch order to make cc stable patch first (Reinette).
- Update the commit message and comment (Reinette).
- v7: https://lore.kernel.org/all/20261126095038.2276975-1-ruanjinjie@huawei.com/

Changes in v7:
- State that the stale assignments have no visible effect for clear
  the CDP state after the cleanup (Ben).
- Remove unnecessary line break (Ben).
- Recreate the dirty RMIDs when the CDP state changes (Ben, Reinette).
- Add reviewed-bys.
- v6: https://lore.kernel.org/all/20261119094858.813874-1-ruanjinjie@huawei.com/

Changes in v6:
- Drop the moveable_mon_group interface to be discussed widely.
- Updated variable and function name, commit message, comments (Reinette).
- Remove cdp hook and instead check whether all resource CDPs are
  enabled and add a comment (Reinette, Ben).
- Add reviewed-by.
- v5 RESEND: https://lore.kernel.org/all/20261110133938.3768632-1-ruanjinjie@huawei.com/

Changes in v5:
- Update and split the patch as Reinette and Ben suggested.
- Adjust the commit message.
- Add Reviewed-by.
- Link to v4:
  - https://lore.kernel.org/all/20261105070934.2258613-1-ruanjinjie@huawei.com/
  - https://lore.kernel.org/all/20261105123524.2282090-1-ruanjinjie@huawei.com/

Changes in v4:
- Fix the unmount resctrl bug as Reinette suggested.
- Adjust the commit message.
- Add Reviewed-bys.
- Link to v3:
  - https://lore.kernel.org/all/20261031063634.1678345-1-ruanjinjie@huawei.com/
  - https://lore.kernel.org/all/20261031094616.1691026-1-ruanjinjie@huawei.com/

Jinjie Ruan (7):
  fs/resctrl: Report a temporary RMID shortage per CLOSID
  fs/resctrl: Do not allocate a monitor context when releasing limbo
    RMIDs
  fs/resctrl: Clear the CDP state after the cleanup
  fs/resctrl: Stop the limbo handler while resctrl is unmounted
  fs/resctrl: Allocate the RMID LRU list after the CLOSIDs are set up
  fs/resctrl: Mark an RMID dirty without arming the limbo handler
  fs/resctrl: Recreate the dirty RMIDs when the CDP state changes

Peter Newman (1):
  fs/resctrl: Disallow monitor group move when the RMID index changes

 Documentation/filesystems/resctrl.rst |   8 +-
 fs/resctrl/internal.h                 |   4 +-
 fs/resctrl/monitor.c                  | 234 +++++++++++++++++++++-----
 fs/resctrl/rdtgroup.c                 |  35 +++-
 4 files changed, 225 insertions(+), 56 deletions(-)

-- 
2.34.1

