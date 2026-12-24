Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798116111;
	b=imHvJSGLTE6g2W+fir2N7Xg0mrlf5Q71jaLKuYWm4l5MEYLDCIOaZ7KnnpM27GUHOhXx
	 /kxTfalSwNFNXuHEniKdUVYxLU65eeLudjZpboWSAI+IJP//Zl4agXXizC+6LGXMReieh
	 97pulf2dp/QvJTKtiPQ82oPHxtYTj6hMEccGj16a+4EasnFmvitKDvM33lpxWHBpp85ct
	 C8kVfUPK8Afi6MMdRE0aMBh4KMsqmEZMYHpMSZWsN8alrq+nr2sNq/AqPsL5QJoDcpy0z
	 k8FMxXNgkxwfIclgm67bewHl7D7oJdpWxuklUDJBGt+5V6R6e5htxexJXFo9K/Ta23w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798116111;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=ih97kxpo3FOVKhIlTlHbCjTSPSfYIVug4lu5Oqt1Z6A=;
	b=AtS7UA1noGVhdq779GPWNFq4RIheqMB29Vrx5GE5ep5O9DRaDSf5DCVJ+EwLzNZo6ZBG
	 AAtwHi263AcR5AaoISFlADht9riC0/8zgyuOa4+Foz1OOdit5IePKeJY3UN1+ZmQhmr3h
	 0qdWYrgM17jaFlhQDFR5zlYrxVKJIiT5BWjZ9ByDYhhuxwwsgeGn0aGhrmdlhJp3GOfm0
	 02wdNpGQFnN9ughc/5+pZIyEv6guNwxLh8cFveaLqctMOsqkiEP5nvkdvHoesAK2vfL0v
	 zfvHwg71fK0c4NW5IyzdqWu/yv5UGurQrAqGKrxHMI7Jz3lvIeXbCWxkuwgEogEvoHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=SSMy0G8c;
	arc=none smtp.remote-ip=113.46.200.223
Received: from canpmsgout08.his.huawei.com (canpmsgout08.his.huawei.com [113.46.200.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB974606A334;
	Thu, 24 Dec 2026 12:41:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB974606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=SSMy0G8c
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=ih97kxpo3FOVKhIlTlHbCjTSPSfYIVug4lu5Oqt1Z6A=;
	b=SSMy0G8coq2sQVC5KZKg5EbyvsZXrt+Qmh/Yb1ybD5IJoeSgvmT6cahKYltsTsykgXDMfWsjZ
	Tv8xoZOUPYEE1WWEGTrTvq084fs1bEPjFeXVqmmh5s+DixC230sPqrp44rR+Z8kcKHZ2iqnHPr0
	+VHLEui0VEtka6/aBM6aNzc=
Received: from mail.maildlp.com (unknown [172.19.163.127])
	by canpmsgout08.his.huawei.com (SkyGuard) with ESMTPS id 4jw7js1WnJzmV7q;
	Thu, 24 Dec 2026 20:40:01 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 7FF0D40561;
	Thu, 24 Dec 2026 20:41:45 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 24 Dec
 2026 20:41:44 +0800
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
Subject: [RFC PATCH 1/4] fs/resctrl: Reject an empty event_filter configuration
Date: Thu, 24 Dec 2026 20:41:59 +0800
Message-ID: <20261224124202.2712922-2-ruanjinjie@huawei.com>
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

