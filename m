Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796009109;
	b=QBuBoB8WNFGtnu73Uq7ae2BvAnrVRAptpY8Q5fFL3RIz73cXKAbUFlU37W6Ltkq0ooe1
	 bLVe92eoK2xzb+jMVUNzO16WoGXmPI+UmnF1xZALNDrCMoqSVztyGwsDcXSfVwXmCEVqv
	 AZy70vCFQ2b5AeaZsZQnKDoiZydzJf4hSp6EQ2S2RF9L0lEZebTvKDrAqDYJWlw0INqoR
	 kFF/rWk2MGJKpw/4kuFwTx2pC+BpGBI2yvAREGAL+AbzQqKXX2aqBxFS1W4sfdo9r8ZJb
	 bc/v9ARArJQ1ABjD6eX6xkBTL63IzL+PUoGmV9pkH5SdwGFCu+OmeZPUkocuMkO7vIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796009109;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=iAYEwJFY7g7O4F7he0Y/1VajaFwmIP6UPZ4Q7hfbdrU=;
	b=yPh9/uDu8F9jX7nfZMb3cGz1Q0DRvA7zdSUR38yd1XIyEsTh1Sy2iwG1rBKSIP98ikPZ
	 mfYDqm3MBT3CyRkDZzuApAFlnC1eQeCe7ZgN+/Ao9KWAtUtG0r0JkKPuA/XGVIk6P6zBS
	 T9TsbP7y0E3joRFGry/mUK9GXwL6Ndtv6q1fUqNreB13V90HPssxVjp751RxFGNsy3EEV
	 9F2M4cGPQ3o5pEBBNIkkDKM02clVAU0CiF2NKS/erRs7Rlw/0c1Ua0usNImx5WS8MJsD7
	 d/CGoDdThnYK7KFX5yP8mx8kTcxSzqHL4LW5eAAe+f9ecVM/rG9R9RHCetjYD5SQUVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=oQqogWm2;
	arc=none smtp.remote-ip=113.46.200.218
Received: from canpmsgout03.his.huawei.com (canpmsgout03.his.huawei.com [113.46.200.218])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3BFE606A33B;
	Mon, 30 Nov 2026 03:25:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3BFE606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=oQqogWm2
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=iAYEwJFY7g7O4F7he0Y/1VajaFwmIP6UPZ4Q7hfbdrU=;
	b=oQqogWm2eI58jDB7EBfA7PyJ8Ss+1GWIMcQeGINPJhXQbvmNC5Da2KRPCxRZtEK08qBqbd8p5
	LykmK3Jjw3/D5LTZNOkvr+q0oGr2DzkCsxJxZSXFd/XojEPnY5WxATKLdiTawY02MdMN9NKtgVP
	G14Fmlqomp7YnhVDnKp2dpA=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout03.his.huawei.com (SkyGuard) with ESMTPS id 4jd8WB0W0mzpSvC;
	Mon, 30 Nov 2026 11:23:50 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id D6FFB4056E;
	Mon, 30 Nov 2026 11:25:00 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 11:24:59 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <tony.luck@intel.com>, <reinette.chatre@intel.com>, <ben.horgan@arm.com>,
	<Dave.Martin@arm.com>, <james.morse@arm.com>, <babu.moger@amd.com>,
	<fustini@kernel.org>, <corbet@lwn.net>, <skhan@linuxfoundation.org>,
	<rdunlap@infradead.org>, <tglx@kernel.org>, <mingo@redhat.com>,
	<bp@alien8.de>, <dave.hansen@linux.intel.com>, <hpa@zytor.com>,
	<fenghuay@nvidia.com>, <tan.shaopeng@fujitsu.com>, <quic_jiles@quicinc.com>,
	<x86@kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-doc@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH 01/12] fs/resctrl: Do not update bandwidth from a failed counter read
Date: Mon, 30 Nov 2026 11:24:36 +0800
Message-ID: <20261130032447.3400694-2-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130032447.3400694-1-ruanjinjie@huawei.com>
References: <20261130032447.3400694-1-ruanjinjie@huawei.com>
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
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 kwepemk200008.china.huawei.com (7.202.194.74)

Every second, mbm_update_one_event() reads a monitoring group's
counter and passes the result to mbm_bw_count(). When the read fails,
rmid_read::err is set but the value stays zero, and mbm_bw_count()
runs anyway. Subtracting the previous sample from zero wraps to a
huge bandwidth, and the controller moves the control the wrong way.

The read fails when the architecture reports the counter as
unavailable, and, with assignable counters, when the group has no
counter because the shared pool is exhausted.

Update the bandwidth only after a successful read. A failed read keeps
the previous bandwidth; the counter keeps accumulating, so the next
sample spans the failed interval and is larger. The controller steps
down once and recovers in the next round.

Fixes: 30442571ec81 ("x86/resctrl: Calculate bandwidth from the previous __mon_event_count() chunks")
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: <stable@vger.kernel.org>
---
 fs/resctrl/monitor.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/resctrl/monitor.c b/fs/resctrl/monitor.c
index b9336464cc53..d4dfcab0943c 100644
--- a/fs/resctrl/monitor.c
+++ b/fs/resctrl/monitor.c
@@ -787,7 +787,7 @@ static void mbm_update_one_event(struct rdt_resource *r, struct rdt_l3_mon_domai
 	 * If the software controller is enabled, compute the
 	 * bandwidth for this event id.
 	 */
-	if (is_mba_sc(NULL))
+	if (is_mba_sc(NULL) && !rr.err)
 		mbm_bw_count(rdtgrp, &rr);
 
 	if (rr.arch_mon_ctx)
-- 
2.34.1

