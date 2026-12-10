Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874465;
	b=vP2JQ3makyizoWAe29/WxUZAB9xT56mt6xEjM0n++P8lR+KGc+6UvV20Lo2zDot2wgIO
	 cP9WLAesAfzQwAtZQVS+lR8BMMdekrYOi8q7i+c86BH2L95kEdnoS+tcoim43/ke7881u
	 4+5rWQa58ug2SHWQEgCt4VeT4sIg4tGHxF0N+qdL6rvHE7ScT4Pt2/zHd/xl9H5715LPq
	 tffsScGlq/sUg8Td3pmftrWg1eECVJBQwGl7eABFL+Jwkec4VYc6nUOCzk6Fn8NDgnqup
	 4p3+M8rGBe4cNeqdeltLGh17kFLxvnuoBxKOGhzmGZaAw68rjs6t2QM+1sLbd/uDnSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874465;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=s7Hf4NkOos6L8KZotbzb2qlCh00Tvibipi27YjyKPMY=;
	b=ZMyL/uYpCpbKSmNSHPya6hWfiMc3L7N4vRZHM3PSgpEl/fOB2eNJrggwtmh6aDvxQWC2
	 kGNYtcrQeGKSpu7VWRJ55Iba3azpzx9jbEnDpf3+0RRTgHtpLN3y+56cnve1uhHvb8apS
	 ZxQzAmCI87HxZNPnUx1ls9duw9h963NBdnKw8zhQ3Q+YsZey2GdWeN59J7Afs1gPkQqj1
	 WhGWQ29DW80+ubHLLlBdt+/sDZA4tv8Y60TfJSIYjVYcgE/K48zjqd2Hp6DBq/JcSvJ77
	 q9ubUklDp3jIeGBJzBo/BWJd4uyBg1aJz0JVTKFA+hCV1X9IBxawAXysnSN6H/O+LeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=LeQwdDz5;
	arc=none smtp.remote-ip=113.46.200.225
Received: from canpmsgout10.his.huawei.com (canpmsgout10.his.huawei.com [113.46.200.225])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ADC1606A32F;
	Thu, 10 Dec 2026 03:47:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ADC1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=LeQwdDz5
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=s7Hf4NkOos6L8KZotbzb2qlCh00Tvibipi27YjyKPMY=;
	b=LeQwdDz5FC7reOl3E5A+VCrAvCrm6r6kS7YbtcZvRikfjbgL23DDKhueaEb/7PED16xVJQNls
	+eI/NdgPShHGmhae07DmIPsb6VBndEr476tnU034sRfYbzhEtF3rEIGpkh9IgJ5+K0/8fgFz5GA
	ZVSRCMSHXopwyUyE8NX8ogw=
Received: from mail.maildlp.com (unknown [172.19.163.214])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jlJXC3p6Bz1K96w;
	Thu, 10 Dec 2026 11:46:03 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id F36964057C;
	Thu, 10 Dec 2026 11:47:31 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 10 Dec
 2026 11:47:31 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <tony.luck@intel.com>, <reinette.chatre@intel.com>, <ben.horgan@arm.com>,
	<Dave.Martin@arm.com>, <james.morse@arm.com>, <babu.moger@amd.com>,
	<fustini@kernel.org>, <corbet@lwn.net>, <skhan@linuxfoundation.org>,
	<rdunlap@infradead.org>, <bp@alien8.de>, <tan.shaopeng@fujitsu.com>,
	<jic23@kernel.org>, <zengheng4@huawei.com>, <gshan@redhat.com>,
	<fenghuay@nvidia.com>, <x86@kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-doc@vger.kernel.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH v9 0/8] fs/resctrl: Fix some resctl bugs related to mpam
Date: Thu, 10 Dec 2026 11:47:30 +0800
Message-ID: <20261210034738.4151622-1-ruanjinjie@huawei.com>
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

Changes in v9:
- Add "fs/resctrl: Serialize mount and unmount", so the unmount's drain
  cannot cancel a worker a new mount has queued (Reinette).
- Stop the limbo handler for the whole unmount: drain it at the end of
  the unmount and do not queue it again until the next mount (Reinette).
- Decide RMID rebuild from the CDP state the mount asks for, before it
  is applied, so a mount that fails after enabling CDP is not missed
  (Reinette).
- Skip the rebuild without a monitor domain or the occupancy event, and
  drop the leftover v7 comment (sashiko).
- Drop "fs/resctrl: Set up the RMIDs after the CLOSIDs when mounting";
  the rebuild no longer runs from setup_rmid_lru_list().
- Rebuild the dirty RMIDs from cqm_resume_limbo_handler(), before it
  restarts the handler, so a mount that fails earlier leaves the request
  for the next one.
- Describe the cost of checking every RMID (Reinette).
- Reword the subject and changelog of "Separate from arming the limbo
  handler" (Reinette).
- v8: https://lore.kernel.org/all/20261208120853.4042454-1-ruanjinjie@huawei.com/#t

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
  fs/resctrl: Serialize mount and unmount
  fs/resctrl: Stop the limbo handler while resctrl is unmounted
  fs/resctrl: Separate marking an RMID busy from arming the limbo
    handler
  fs/resctrl: Recreate the dirty RMIDs when the CDP state changes

Peter Newman (1):
  fs/resctrl: Disallow monitor group move when the RMID index changes

 Documentation/filesystems/resctrl.rst |   8 +-
 fs/resctrl/internal.h                 |   8 +-
 fs/resctrl/monitor.c                  | 267 ++++++++++++++++++++++----
 fs/resctrl/rdtgroup.c                 |  47 ++++-
 4 files changed, 282 insertions(+), 48 deletions(-)

-- 
2.34.1

