Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.222
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798116111;
	b=xxEoKoc6/27cjLpPUSRP6BPTIMtxOD04AM3ivqyFvla1daCJMCVGxzkEu47sss+TUvXe
	 oj02qxS+VgBdPJMUF3lteAlkSnLshnXqHEFaV7IIps1ob0qvsP5dCtoEt3gkqyRtTju97
	 8+B6rB/hlEilEGoSRXYHxXjvwcD5X1Rxrn2rt/ZfgCWP1ts9Tc62nIvOZ6zV9+navLpDc
	 96siJXLZY6kK9fLynwcRnjwp8O4qYi9WTVRW+S+Zg+s93xe553da6rL4YIgq8lkjdWVmi
	 7DPLGTJX6I1xP4QGEG17fQVcK+2xgawzmVLIGGz/cjF475fSDJL4O8Wa7vomdS+8BPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798116111;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=TNALMV6ZfRg8B66zHV8dXvZtFD0NGAt4EajN+7IJORk=;
	b=Vmt6ZQNUSJ+Y/u7/hyW6sMuqAeNQZInyHaVFQ7CIt0TrtLMJLqdxcBob7l3oubWALlgt
	 RehI1WishuwKNoD+bst0Vb4aBWq644M/qc5P6GEr770rFOUdcs/kLr6bPWgP7VTzOz74O
	 GomJPYpVhd2oZfOIqJpR7mVh/jBVOsl/gIwGK+kvSHWGKY1DYGfjtO6ZtZRU5RJuk4Ep8
	 5PjftB1HO1k1UiybwtEEd4bcGVVomMA38Niw5j7eDVjmyHrhL0KM3TGml9AYapnyDCzaZ
	 C3PWEohQiqtQyDdV2XMeqwvcTsoZyGQ01SsUvrSdLd3lFu0PzhQh4NwyLtL/TaMp8gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=t1zwOOuz;
	arc=none smtp.remote-ip=113.46.200.222
Received: from canpmsgout07.his.huawei.com (canpmsgout07.his.huawei.com [113.46.200.222])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3441B606A326;
	Thu, 24 Dec 2026 12:41:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3441B606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=t1zwOOuz
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=TNALMV6ZfRg8B66zHV8dXvZtFD0NGAt4EajN+7IJORk=;
	b=t1zwOOuz5jsgd/hR+XaMA77EQwf9X/wT/0vsqGKTroKUNP0eeFnEJWgXl3lYCmtME1uDoDUot
	eKPlOt2t3sHw9cqTSJ/+sVqG9tqV92Q/3hdHPZhuyZgRVBxmRAkO+Y0w7rmnBPhdFJlVG2PQlls
	t2NeEE2Yys3C8EPYdhbzfgQ=
Received: from mail.maildlp.com (unknown [172.19.163.163])
	by canpmsgout07.his.huawei.com (SkyGuard) with ESMTPS id 4jw7jt2ZSwzLlTS;
	Thu, 24 Dec 2026 20:40:02 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 3E42C40563;
	Thu, 24 Dec 2026 20:41:46 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 24 Dec
 2026 20:41:45 +0800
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
Subject: [RFC PATCH 2/4] arm_mpam: Save and restore the MBWU read/write filter
Date: Thu, 24 Dec 2026 20:42:00 +0800
Message-ID: <20261224124202.2712922-3-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261224124202.2712922-1-ruanjinjie@huawei.com>
References: <20261224124202.2712922-1-ruanjinjie@huawei.com>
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

MSMON_CFG_MBWU_FLT.RWBW selects whether a monitor counts all traffic, only
reads, or only writes. mpam_save_mbwu_state() records the filter fields of
each enabled monitor, but omits RWBW, so mpam_restore_mbwu_state()
reprograms every monitor with RWBW set to 0 (count both) after a power
management reset.

Save RWBW in mon_cfg.opts when the MSC supports the filter.

Fixes: 41e8a14950e1 ("arm_mpam: Track bandwidth counter state for power management")
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 drivers/resctrl/mpam_devices.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index 02ae535be692..6b63424152fb 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -2069,6 +2069,8 @@ static int mpam_save_mbwu_state(void *arg)
 		cfg->pmg = FIELD_GET(MSMON_CFG_x_FLT_PMG, cur_flt);
 		cfg->match_pmg = FIELD_GET(MSMON_CFG_x_CTL_MATCH_PMG, cur_ctl);
 		cfg->partid = FIELD_GET(MSMON_CFG_x_FLT_PARTID, cur_flt);
+		if (mpam_has_feature(mpam_feat_msmon_mbwu_rwbw, &ris->props))
+			cfg->opts = FIELD_GET(MSMON_CFG_MBWU_FLT_RWBW, cur_flt);
 		mbwu_state->enabled = FIELD_GET(MSMON_CFG_x_CTL_EN, cur_ctl);
 
 		if (!mbwu_state->enabled)
-- 
2.34.1

