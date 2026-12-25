Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798190122;
	b=eLr5Mxk5TSpHjgf1oiF29Iwt5Z3Np8df5ZIcWaujrf/Dl0x1fCa587kyXDYXHUbIpE2T
	 8xu9EkH6tQoKNbAr3pJ4aMTsYxy2jaG2kMi1Ym38M8vJoJIXBZgLuwyrTnJtqDE9pLb9s
	 4xM9hdyCLVLkn+U2CFq+Qb/rRL/Ow4BCVtiZ0jrfnjM9HzMf+jdLAmcqENm1VeJHDIQC2
	 6PQbIzigspXDcxqS5sEj1voJxvUo3yhPydglgizU2Id8CQwoSXPiZqr42kDyp/ftQ5AZz
	 axuWGLgzf1FCrbwa7NkPVTEiKr5XqF29C9YQcnvmxebREcS6e28D1pg9g5Il9QopvyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798190122;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=TNALMV6ZfRg8B66zHV8dXvZtFD0NGAt4EajN+7IJORk=;
	b=TdF4hMh75ijJ2HZmkcIUHPMg5QNVMm0lHgjMuxSrXgTr9KI3WzqDw36rC9ewSmfAwxo4
	 +givs7s2fCUKXhqKqkI7ES8RbYSHFlLIdCgSnrYXMdXyQ2S5GP2jLS6XHbL41qnDcZifd
	 lBERV3JIDOw4yRihdhUpYPhFIES28fw37f+tSmLIJvH1qbYMEuQ3dH3VQfK2B9crFQBFe
	 YJgZDMDSA2PmxKn0d2fFdDk4kNqCGm3c9/znJXA+KO+jDL4F0UAGDy/ODaSTuWgUeUg/t
	 GPGDjtSwOH/Gny5XBKvK5ndFQVTcbRq5gxQaStTKch3T6LwG7hTWLZOY5yu85r9Qg0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=t1zwOOuz;
	arc=none smtp.remote-ip=113.46.200.219
Received: from canpmsgout04.his.huawei.com (canpmsgout04.his.huawei.com [113.46.200.219])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8317606A320;
	Fri, 25 Dec 2026 09:15:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8317606A320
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
Received: from mail.maildlp.com (unknown [172.19.162.144])
	by canpmsgout04.his.huawei.com (SkyGuard) with ESMTPS id 4jwg5H4lzYz1prQ0;
	Fri, 25 Dec 2026 17:13:39 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 5429740538;
	Fri, 25 Dec 2026 17:15:17 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 25 Dec
 2026 17:15:16 +0800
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
Subject: [RFC PATCH v2 2/6] arm_mpam: Save and restore the MBWU read/write filter
Date: Fri, 25 Dec 2026 17:15:30 +0800
Message-ID: <20261225091534.2823633-3-ruanjinjie@huawei.com>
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

