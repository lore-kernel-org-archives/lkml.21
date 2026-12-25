Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798190121;
	b=uISFBY9VqXGN9jfUh6blSDnNgtjoS5+iwVpxBPRg8QyZp3UhOuIwDRTCXXhJSczODNrE
	 iFd7vG4bjfq3ycmRGSLa3OcLYepxxRPqcfwMAjVCWwyjimaQ9Ex9e1w6Eb/b1vF6gE40h
	 Pqah26OeH6pSOB0shoNxjBk4juD5tWJMAZ4ifz2c5qxzyq5srbZ3yBxOAg18QSt5bEl7+
	 XVqapTMlKXiULMYuupGNsVQuDN18PuTbs94JJEwC3zE2O0l6igaUkX+OEVmPGiN1Givwv
	 q/qG8W0JNVPxpdEksrA41MzSTHw7ca9O4UI4DZuoV6nlAkvA2Gn8zOtAohSqgiLMvpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798190121;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=ih97kxpo3FOVKhIlTlHbCjTSPSfYIVug4lu5Oqt1Z6A=;
	b=GzCzPo8YAIRltM9EiZeRNGmY9hxJ60Af7Apae40rwYpHuANLelIRghAy8DG8dJlGa0S/
	 Gk1QUkwjPkGZXqdL5ONNnwLmn7nsOK+lnTZb3BBG3824Y8OOESMbUXGCLTbefJ1vcdktq
	 O6r5SPYwRbAFQK6YyqfSf08X/z9XSYyg/F8+h0daFl1M/ru3GhCpx0N4S3m2CXbtrtesC
	 BaL9/61Yt85/Vzup6Gfr0alkj1FEAHEopVNXKhMYOXTCVVwINgk3NkMpURz5ZDf1B7ItR
	 ixc7ZtK/xmqLqXTHCMDHUGXwnMts9gqOEk0Gmv6vJ6guynYn26h4cc1BX5YRpHCRmpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=SSMy0G8c;
	arc=none smtp.remote-ip=113.46.200.219
Received: from canpmsgout04.his.huawei.com (canpmsgout04.his.huawei.com [113.46.200.219])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E263F606A31F;
	Fri, 25 Dec 2026 09:15:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E263F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=SSMy0G8c
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=ih97kxpo3FOVKhIlTlHbCjTSPSfYIVug4lu5Oqt1Z6A=;
	b=SSMy0G8coq2sQVC5KZKg5EbyvsZXrt+Qmh/Yb1ybD5IJoeSgvmT6cahKYltsTsykgXDMfWsjZ
	Tv8xoZOUPYEE1WWEGTrTvq084fs1bEPjFeXVqmmh5s+DixC230sPqrp44rR+Z8kcKHZ2iqnHPr0
	+VHLEui0VEtka6/aBM6aNzc=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout04.his.huawei.com (SkyGuard) with ESMTPS id 4jwg5G6n2xz1prQ0;
	Fri, 25 Dec 2026 17:13:38 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 9B4524058C;
	Fri, 25 Dec 2026 17:15:16 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 25 Dec
 2026 17:15:15 +0800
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
Subject: [RFC PATCH v2 1/6] fs/resctrl: Reject an empty event_filter configuration
Date: Fri, 25 Dec 2026 17:15:29 +0800
Message-ID: <20261225091534.2823633-2-ruanjinjie@huawei.com>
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

The event_filter file in mbm_event mode accepts a comma-separated list of
memory transactions. An empty input contains no transaction.

resctrl_parse_mem_transactions() returns success with evt_cfg 0 when no
transaction is parsed. On x86 this programs bw_type 0, which selects no
transaction type. On MPAM the selected filter maps to RWBW 0b00, which
counts both directions while event_filter reads back empty.

Return -EINVAL when no memory transaction is parsed. A counter that
should stop counting is unassigned through mbm_L3_assignments.

Fixes: f9ae5913d47c ("fs/resctrl: Provide interface to update the event configurations")
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 fs/resctrl/monitor.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/resctrl/monitor.c b/fs/resctrl/monitor.c
index b9336464cc53..2b5615bf488a 100644
--- a/fs/resctrl/monitor.c
+++ b/fs/resctrl/monitor.c
@@ -1395,6 +1395,10 @@ static int resctrl_parse_mem_transactions(char *tok, u32 *val)
 
 next_config:
 	if (!tok || tok[0] == '\0') {
+		if (!temp_val) {
+			rdt_last_cmd_puts("No memory transaction configured\n");
+			return -EINVAL;
+		}
 		*val = temp_val;
 		return 0;
 	}
-- 
2.34.1

