Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798190127;
	b=5Xh4WfMnJ/99recYzoQR24M1GwGWkFq5yVsIrjlN3T4TSyr8eXuDRilVbwHzAEAf/led
	 ouWIbfKg+uT2r0k5oY68TWeJr5dcsvungvhCCRWwu1pAH/Fss4GNJM/IFGBL3cAUoC3Ss
	 7Q8ecxSZ6gfK+jRX6TT0Ckw1SHDWid8za0gfRji3VWVD/gI3fN8aq/l9Mln6wAarlXxhK
	 uPPmbiXg9q5S7LXS0KpFZh9vSqBqcQhJEh/5u8FIeRWmMRlZaA7+uwMBjRX0OX3WINDrN
	 DVc1E4+hYPs31MCnNCwWmisBLCh1UX0IPisOBgFIqKRNPT4Fg7VfeDrJyO+B5LttsFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798190127;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=ethBuwlDH1l1KZPPUniwLv+Mqn1fqN87xF4Blkfd5g8=;
	b=ITRVxZN5rXmGQogsVjV6ZrPoZvIDAqQhGahNy3pRpks2um8BVHeCAxRsVb9M/OdUvpV3
	 TAJjUnhKQ3SqepnSmmUUeb1iSTmKESc87L74jOD5EJ3zqVI6YVXWK6afNp0VFNxhB0bMo
	 005/QGXFU9Ahli6OwbTtK3IudGIC6f8CD6UDvUNuiuGWKRqZ6ebJpi+PVcKy9pcxVRbeb
	 pSzfqRaCo9Imz6QOjUHfVU2gn/4X7bs9+0jBxxUT74sYZ3aUME8GH8b4RU0DYyjIbMaDE
	 v/p0KbKALOx2hisPDB7Oc06sPGQyqjms+WQlEaAIMRuYSU3bRDFZUEiRsuf23pMu1Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=ouwrTUXr;
	arc=none smtp.remote-ip=113.46.200.225
Received: from canpmsgout10.his.huawei.com (canpmsgout10.his.huawei.com [113.46.200.225])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 561E8606A322;
	Fri, 25 Dec 2026 09:15:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 561E8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=ouwrTUXr
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=ethBuwlDH1l1KZPPUniwLv+Mqn1fqN87xF4Blkfd5g8=;
	b=ouwrTUXrsS7lPUo97gh5fR+6TAuoEigBOmL19jy0U9o/TLVrruRHwuhqKeYGuvPD5QyTZ6YhC
	/zwBadWXZjoy0UK5ObXuBRzTlL4ng57R9if+m6Z9q4U+gdbFqnVup6ty/XDZ6IYWvEop6hH38MP
	/L+N+OqsZt6i1O2mIdOSM20=
Received: from mail.maildlp.com (unknown [172.19.163.200])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jwg5K4mVSz1K96k;
	Fri, 25 Dec 2026 17:13:41 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 87E6B4055B;
	Fri, 25 Dec 2026 17:15:19 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 25 Dec
 2026 17:15:18 +0800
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
Subject: [RFC PATCH v2 5/6] arm_mpam: Require RWBW support on every RIS in a vMSC
Date: Fri, 25 Dec 2026 17:15:33 +0800
Message-ID: <20261225091534.2823633-6-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261225091534.2823633-1-ruanjinjie@huawei.com>
References: <20261225091534.2823633-1-ruanjinjie@huawei.com>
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

mpam_enable_merge_vmsc_features() merges features from aliased RIS with
bitmap_or(), so a vMSC advertises RWBW when only some of its RIS support
it. Readings sum the monitors from all RIS in the vMSC; a RIS without
RWBW counts both directions while the others apply the filter, producing
mixed counts.

Clear mpam_feat_msmon_mbwu_rwbw on the vMSC unless every RIS supports
it.

Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 drivers/resctrl/mpam_devices.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index b5199190e77e..215109334c86 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -2831,11 +2831,20 @@ static void mpam_enable_merge_vmsc_features(struct mpam_component *comp)
 	struct mpam_class *class = comp->class;
 
 	list_for_each_entry(vmsc, &comp->vmsc, comp_list) {
+		bool all_rwbw = true;
+
 		list_for_each_entry(ris, &vmsc->ris, vmsc_list) {
 			__vmsc_props_mismatch(vmsc, ris);
+			if (!mpam_has_feature(mpam_feat_msmon_mbwu_rwbw,
+					      &ris->props))
+				all_rwbw = false;
 			class->nrdy_usec = max(class->nrdy_usec,
 					       vmsc->msc->nrdy_usec);
 		}
+
+		if (!all_rwbw)
+			mpam_clear_feature(mpam_feat_msmon_mbwu_rwbw,
+					   &vmsc->props);
 	}
 }
 
-- 
2.34.1

