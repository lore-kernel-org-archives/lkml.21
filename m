Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.222
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797494905;
	b=ASJ11GxraG/yvZhcyJ5Mnnp/ofuzAzuJJf6kfGYvgwtsckZhSPh9hG0WWjj/IPFth7Bt
	 AnZaACxiH64YILZaKGIRAGJ2TgEsLitksoL0EGBtZcpa4BmaxbZPnXFeBskb5tR/X9rD7
	 jCaVA42go+4zPy7DLeCWVPRCKnaFSuSBlxypMqJIe1tybOEiggDLKKwSkggns9H2KRc0L
	 shdtxvh3MFNUjwNC81ZSv8pTNOavxVQuHcv7tQM6ZaZsj1ABnfMfjkz10u8OPTIFlUmCR
	 rcRVqNbn8CwcEEw17g2WRIgkTAvVVe+q9p30vbdOsa8CCkSgS8W8m3DhZHs8guDFfWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797494905;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=3DfmxjDSUPTPRpslbI7S7UaEWOqHHYRYlOVsZnu4e5w=;
	b=JdAn93FxqVhbQcnF/GF+WmQQbsUGb3LevaPXGgCAUEJfMwmMyBN1VmDAwgQ1lBkc4hWg
	 hblcP11TOUwmSACxgbQIVKIQfEyXrwuVBNzbyO/Uy3z/dGjpnHRFHy5h6g0Kih8m4ecWh
	 oPha+FsZSj0qM3dZx1SUmIElrKHWp1JM3gwik2SB5KEZN936FvwS2XPePtu7TI6NDfXO2
	 1hJchej5SZZVla/89Uwnsumg03uu3pOiy++N9gZrmtRtWCuZt3jYzMMVsoGT6oOMYrHsp
	 ml2LymtBXcsuhOEPnOHIhurkLmU6GLX/A3oXFwJ/WGcY87y1qIVDqqBMMUPA7EmhnQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=I4nTpgTT;
	arc=none smtp.remote-ip=113.46.200.222
Received: from canpmsgout07.his.huawei.com (canpmsgout07.his.huawei.com [113.46.200.222])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEB47606A329;
	Thu, 17 Dec 2026 08:08:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEB47606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=I4nTpgTT
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=3DfmxjDSUPTPRpslbI7S7UaEWOqHHYRYlOVsZnu4e5w=;
	b=I4nTpgTTNmMa1iI5PIBWhmEiHv7lu6+5UNw85O9LslpoDVVYnuKKaQSGSqOXfVRY4KoKhLdKu
	S0P3ckAE+5PfdZ04ocXXIRciycCtCQ8+fAVHF7YUVO45J4m8F7U8a7Z7dDKsOxROBUDFEPhj/3c
	JtvQJbTc5CNOBsybY3l9fiI=
Received: from mail.maildlp.com (unknown [172.19.163.163])
	by canpmsgout07.his.huawei.com (SkyGuard) with ESMTPS id 4jqjzf4V7xzLlWv;
	Thu, 17 Dec 2026 16:06:38 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 14AA140588;
	Thu, 17 Dec 2026 16:08:18 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 16:08:16 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <tony.luck@intel.com>, <reinette.chatre@intel.com>, <ben.horgan@arm.com>,
	<Dave.Martin@arm.com>, <james.morse@arm.com>, <babu.moger@amd.com>,
	<fustini@kernel.org>, <corbet@lwn.net>, <skhan@linuxfoundation.org>,
	<rdunlap@infradead.org>, <bp@alien8.de>, <tan.shaopeng@fujitsu.com>,
	<zengheng4@huawei.com>, <jic23@kernel.org>, <tglx@kernel.org>,
	<vikas.shivappa@linux.intel.com>, <will@kernel.org>, <gshan@redhat.com>,
	<x86@kernel.org>, <linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH v10 00/10] fs/resctrl: Fix some resctl bugs related to mpam
Date: Thu, 17 Dec 2026 16:08:06 +0800
Message-ID: <20261217080816.1253135-1-ruanjinjie@huawei.com>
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

Changes in v10:
- Add Fenghua Yu's Reviewed-by and Tested-by to the first two patches.
- Do not leave an RMID in limbo without a monitor domain, because
  an RMID in limbo is never released without a monitor domain (Reinette).
- Re-add "fs/resctrl: Set up the RMIDs after the CLOSIDs when mounting",
  as setup_rmid_lru_list() records the CDP state the mount applies.
- Recreate the dirty RMIDs:
  - Record the request after each successful CDP enable, and check the
    RMIDs from setup_rmid_lru_list(); do not rebuild on the first mount
    unless a failed mount left a request, so -o cdp does not walk every
    free RMID through limbo (Reinette, sashiko).
  - Make cqm_request_cdp_rebuild() and cqm_rebuild_rmids() self-contained,
    check r->mon_capable, drop the PARTID wording, and rename
    limbo_cdp_rebuild to limbo_cdp_stale (Reinette).
- Serialize mount and unmount: follow Tony's lock order, with the one-mount
  checks under resctrl_mount_lock only, and add Co-developed-by (Reinette).
- Clarify the changelog and comments (Reinette).
- v9: https://lore.kernel.org/all/20261210034738.4151622-1-ruanjinjie@huawei.com/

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

Jinjie Ruan (9):
  fs/resctrl: Report a temporary RMID shortage per CLOSID
  fs/resctrl: Do not leave an RMID in limbo without a monitor domain
  fs/resctrl: Clear the CDP state after the cleanup
  fs/resctrl: Serialize mount and unmount
  fs/resctrl: Do not allocate a monitor context when releasing limbo
    RMIDs
  fs/resctrl: Stop the limbo handler while resctrl is unmounted
  fs/resctrl: Separate marking an RMID busy from arming the limbo
    handler
  fs/resctrl: Set up the RMIDs after the CLOSIDs when mounting
  fs/resctrl: Recreate the dirty RMIDs when the CDP state changes

Peter Newman (1):
  fs/resctrl: Disallow monitor group move when the RMID index changes

 Documentation/filesystems/resctrl.rst |   8 +-
 fs/resctrl/internal.h                 |   8 +-
 fs/resctrl/monitor.c                  | 311 ++++++++++++++++++++++----
 fs/resctrl/rdtgroup.c                 |  67 +++++-
 4 files changed, 338 insertions(+), 56 deletions(-)

-- 
2.34.1

