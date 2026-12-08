Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731744;
	b=isi+BsSQR518J5iHf+JVtCBmwn+9aoDNH/XPIkCTcARbE8yZcGJYJEGrPWEf2Jbs+ndP
	 o5hTOmqvRmR58oELTlhkz6xxEO8NeKNA/D8zJKO1xm3RvSXhjKY5aXp3HrXUAZahzEa3o
	 vS0GEMUvzSaNMfdPKQPSWjQ7qy3lEA5OpsdYP8EbuJn+n4FEwje95g0GGT7QA/m0j/yxx
	 Uv3fjDE0avkOOHy9d2+qmbdVqPzFi3933Jm7A2X4ytEI7qaFFFlV2bmIQKLJx2UZVL7hO
	 cVDa1yWQXx2fy9DpnFvqFAshqFJNKL2ZEsx5bJb51hXWeQtJR6EpAF6BQqS6Yq9f0/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731744;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=MtYDhGO0Dz1bAf1YtC7oGgpeaizPuxhWY9DqaPdJL+Q=;
	b=M6xew6a2/A07Vfu7zD1rtpT25HWtr6RtjZSVEWdi8b8i5HimoJJ3brPKdLgpNZjVcTko
	 8f1l4oyPDkETBDq4tjnbC5Lf5Y2iiXo1XS/MX9EgbtcEwtjdm2EfOxY9UD8hAbG9Wpkuu
	 8uXHHxyah15fR4k3CD1WfgFqvUVdXlc/y4fFS8KdC2NWrokiR84cbK2MKOtXiwROmQbo/
	 qYAFk6uD8VyrsK97NIDcXz8NNOptWe9lTADFtNVERyQQK0pqGtTOxfAOJtVe4spCFlyME
	 bEJ8LqdPhQO3EnpaLmArIym+68Y+hEdjEW55bGMUUfHA2AuL1DR64Dux7FCCqZwGBXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=fCI8U9dq;
	arc=none smtp.remote-ip=113.46.200.223
Received: from canpmsgout08.his.huawei.com (canpmsgout08.his.huawei.com [113.46.200.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E067606A31D;
	Tue,  8 Dec 2026 12:09:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E067606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=fCI8U9dq
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=MtYDhGO0Dz1bAf1YtC7oGgpeaizPuxhWY9DqaPdJL+Q=;
	b=fCI8U9dqFToz8GcVpf+RUmErLlfAWMpyCmNBNG+EohIXd+v1guyzreMNZMvMwEi4gxcCwbM2a
	+laqQRbVQKvEQswXnyRgoj54mh7uxyUqHdpkAbXQ7bigfL8PWe0bkScBKYPB1fP150nFG5X40l+
	be568RxSeeE5zYqx1o/+gNQ=
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout08.his.huawei.com (SkyGuard) with ESMTPS id 4jkHlX3CzVzmV7g;
	Tue,  8 Dec 2026 20:07:20 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id C6E01405A0;
	Tue,  8 Dec 2026 20:08:54 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 8 Dec
 2026 20:08:53 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <tony.luck@intel.com>, <reinette.chatre@intel.com>, <ben.horgan@arm.com>,
	<Dave.Martin@arm.com>, <james.morse@arm.com>, <babu.moger@amd.com>,
	<fustini@kernel.org>, <corbet@lwn.net>, <skhan@linuxfoundation.org>,
	<rdunlap@infradead.org>, <bp@alien8.de>, <tan.shaopeng@fujitsu.com>,
	<gshan@redhat.com>, <jic23@kernel.org>, <fenghuay@nvidia.com>,
	<will@kernel.org>, <zengheng4@huawei.com>, <x86@kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH v8 4/8] fs/resctrl: Clear the CDP state after the cleanup
Date: Tue, 8 Dec 2026 20:08:49 +0800
Message-ID: <20261208120853.4042454-5-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208120853.4042454-1-ruanjinjie@huawei.com>
References: <20261208120853.4042454-1-ruanjinjie@huawei.com>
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

To support CDP, resctrl halves the number of CLOSIDs available to
resource groups and gives each remaining CLOSID two hardware
configurations instead of one, distinguished by index: 2 * CLOSID for
data and 2 * CLOSID + 1 for code. Without CDP a CLOSID has a single
configuration, at index CLOSID. Every architecture computes these
indices the same way.

Unmounting clears the CDP state before it undoes what the groups were
given, so the cleanup computes index CLOSID where the group was set up
with 2 * CLOSID and 2 * CLOSID + 1. The group's two configurations are
left in place and index CLOSID is cleared instead, which with CDP
enabled is a configuration of a different CLOSID.

Only MPAM can reach this today. Of everything the cleanup has to undo,
MPAM addresses only the MBM counter assignment by the translated CLOSID,
and it only began doing so when it implemented assignable counters. x86
addresses its counters by RMID alone.

Nothing visible goes wrong. resctrl keeps its own record of the counter
assignments, discards it on unmount and only reads a counter it has
assigned, and each new assignment overwrites the architecture's mapping.
The architecture is still left holding assignments that resctrl no
longer knows about.

Clear the CDP state after the cleanup, so that the cleanup runs with the
CDP state the groups were set up under.

Fixes: 6e0e538a75ce ("arm_mpam: resctrl: Add resctrl_arch_config_cntr() for ABMC use")
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
Reviewed-by: Reinette Chatre <reinette.chatre@intel.com>
---
v7:
- State that the stale assignments have no visible effect (Ben).
- Drop the stable tag, as nothing visible goes wrong.
v6:
- Describe the CDP indices as resctrl filesystem behavior that applies
  to every architecture, and the flow instead of the code (Reinette).
- Drop the stable version range, the Fixes tag already gives it.
---
 fs/resctrl/rdtgroup.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index 0d80f9d97d96..be009576d1c9 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -3150,13 +3150,19 @@ static void resctrl_unmount(void)
 	cpus_read_lock();
 	mutex_lock(&rdtgroup_mutex);
 
-	rdt_disable_ctx();
-
 	/* Put everything back to default values. */
 	for_each_alloc_capable_rdt_resource(r)
 		resctrl_arch_reset_all_ctrls(r);
 
 	resctrl_fs_teardown();
+
+	/*
+	 * Clear the CDP state after the cleanup. The CDP state decides
+	 * which hardware configuration a CLOSID refers to, so the teardown
+	 * must run with the state the configuration was created under.
+	 */
+	rdt_disable_ctx();
+
 	if (resctrl_arch_alloc_capable())
 		resctrl_arch_disable_alloc();
 	if (resctrl_arch_mon_capable())
-- 
2.34.1

