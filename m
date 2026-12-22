Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797910182;
	b=IrA8jOifRfjVjRogHfBw97z1IlOYLxlxgP1Cxk6LVgrI7dVw3iD0AZXX10IM9bmlsEUM
	 /N/Qf8lfZBQktvIVisEA0DbEAYXwEW2aZtRtCgbxScRa9gy6Pi+ooMqKNgklLqRwizFaX
	 ACV7ac3I1mZa5uAHP0Si7nEbNOsOLz5L2ZHJycAutf7NfUpte937XKK+ux3ir3Tf9nftD
	 862q/8h/hmVMjUvKFJcRLnN7Yeu3rptdMlF/P9OTOHWaVKSOtnFvPltWCIcR2GVnHXU0V
	 qBb9GAxXyyDAlPYzBHn+PkSE4xqnH5iZMigZ1D0s68H9GjBul+DTGoKo3dzRpARa3fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797910182;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=w2po6+SwtBJrXxzwWKBqTXbZnvZffmEf4FyBUUJlnAY=;
	b=B0ak1M0fBfbkNbYVMB/fwexeQeLiR/ZIrPyQusgtrh5CfUn7TKBv8i2QOgDztGGIl5Bn
	 tMgHvbR12sVvXyF3pASBIyKqfLO70MlfrdJ1nV74MgPtEfOy14s9YY+RETBrxpXw81MMR
	 bpfKC5s/lZTemzz1/CSZNz8QY2M3aJ876iplChxObiDlMjTiiq6sIsFLI6kgfTUhS2eCB
	 gyTMFvlZAvWEpirmiAE+wkYmJACPMuv19LE73OVEiQv5lMN0bARqwUP5Y6fgo0atW4TUb
	 4QPdskHG/n0yMa/3oNDkQIByMc2XFKuLqPcKnRjuJWgr7SqKe9xs+SMQRoEScU2KoVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=ArEsTcOg;
	arc=none smtp.remote-ip=113.46.200.216
Received: from canpmsgout01.his.huawei.com (canpmsgout01.his.huawei.com [113.46.200.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80D95606A31A;
	Tue, 22 Dec 2026 03:29:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80D95606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=ArEsTcOg
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=w2po6+SwtBJrXxzwWKBqTXbZnvZffmEf4FyBUUJlnAY=;
	b=ArEsTcOgBWkh9mSwR4X18DFXxphaSBvcfH7upaOqqNHJBxLS8lYpUJbeO5VOltAGW86OVpDFK
	PwTajYYhVQv/EmA5BF9KCeJb7eXoRzWUBPzk0+vX1SOEpEoAEN7NLBikbG5fnCSAOu6cxMU0JXf
	nN7tC5lJbkpRkwyv98JeDRY=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jtgZ13DNZz1T4Fx;
	Tue, 22 Dec 2026 11:28:09 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 839854057D;
	Tue, 22 Dec 2026 11:29:37 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 22 Dec
 2026 11:29:36 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <babu.moger@amd.com>, <catalin.marinas@arm.com>, <will@kernel.org>,
	<mark.rutland@arm.com>, <james.morse@arm.com>, <ben.horgan@arm.com>,
	<reinette.chatre@intel.com>, <fenghuay@nvidia.com>, <jic23@kernel.org>,
	<tan.shaopeng@jp.fujitsu.com>, <gshan@redhat.com>,
	<linux-arm-kernel@lists.infradead.org>
CC: <Dave.Martin@arm.com>, <arnd@arndb.de>, <ashish.kalra@amd.com>,
	<binbin.wu@linux.intel.com>, <bp@alien8.de>, <corbet@lwn.net>,
	<dapeng1.mi@linux.intel.com>, <darwi@linutronix.de>,
	<dave.hansen@linux.intel.com>, <elver@google.com>, <enelsonmoore@gmail.com>,
	<eranian@google.com>, <ewanhai-oc@zhaoxin.com>, <fustini@kernel.org>,
	<hpa@zytor.com>, <kim.phillips@amd.com>, <kmehltretter@gmail.com>,
	<linux-doc@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<luiz.capitulino@linux.dev>, <mingo@redhat.com>, <nikunj@amd.com>,
	<peternewman@google.com>, <peterz@infradead.org>,
	<prathyushi.nangia@amd.com>, <prsampat@amd.com>, <rdunlap@infradead.org>,
	<ricardo.neri-calderon@linux.intel.com>, <rppt@kernel.org>,
	<seanjc@google.com>, <skhan@linuxfoundation.org>, <superm1@kernel.org>,
	<tglx@kernel.org>, <thomas.lendacky@amd.com>, <tony.luck@intel.com>,
	<x86@kernel.org>, <ruanjinjie@huawei.com>
Subject: [PATCH 0/2] arm_mpam: Implement the resctrl kernel mode via MPAM1_EL1
Date: Tue, 22 Dec 2026 11:29:39 +0800
Message-ID: <20261222032941.1852316-1-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1797449633.git.babu.moger@amd.com>
References: <cover.1797449633.git.babu.moger@amd.com>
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

While ago, a customer reported [1], in an offline/online co-located setup,
MPAM gives the offline group a smaller MBW share, a softirq serving an
online service runs with the PARTID of the throttled offline task it
interrupted and is throttled with it, which seems a priority inversion.

This patchset first extract the CDP CLOSID to PARTID mapping helper
for reuse, then implement the resctrl kernel mode via MPAM1_EL1 based
on below Babu's AMD PLZA patch set:
	https://lore.kernel.org/all/cover.1797449633.git.babu.moger@amd.com/

Tested on Kunpeng HIP12 and QEMU [2].

[1]: https://lore.kernel.org/all/145b3c09-ff33-4fd7-935a-fa4f4c3c07b2@huawei.com/
[2]: https://lore.kernel.org/all/20261216072917.1129052-1-ruanjinjie@huawei.com/

Jinjie Ruan (2):
  arm_mpam: resctrl: Extract the CDP CLOSID to PARTID mapping
  arm_mpam: Implement the resctrl kernel mode via MPAM1_EL1

 arch/arm64/include/asm/mpam.h  |  42 +++++++++++++-
 arch/arm64/kernel/mpam.c       |   4 +-
 drivers/resctrl/mpam_resctrl.c | 102 ++++++++++++++++++++++++---------
 3 files changed, 119 insertions(+), 29 deletions(-)

-- 
2.34.1

