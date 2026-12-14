Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.222
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252945;
	b=jk038qYLRucu5tNZ9E4ivqf3xm3tkB2z9DTpoLMyanpd6dLqMekK5n6dzuTqxoA7/B+A
	 ITT737tZ41COum0chu4r9lvxS4H2MRelHz/lajspO5Fd5B3cq+zeIpSRiyeqRUpjLwaxS
	 +l1RYDD8kLX/xdD1SbGzv2buAQNkSwxmVXjh5El9tSSEUq1DPtrqkSX7tFaH3U2NBHQMz
	 68p1IPKo2sP6MqlqkvaMLG0bT1W4ZZMtXTOdrzC6L2/qDpCv7lRZwdj7LzVziskE9PmCS
	 YYPSxa0dp1bsokRvR50iPaOgC3XzPBepoAPibTuPu29clzlG6loQai4AJ6AZs9a2rrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252945;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=hrUoRAYeRm8Ns3yzDRv92bj1D92v4r/6XiTOpw1nBf0=;
	b=Kbs1ZPQGgn3qWUIUfr/nexfmV0XAMd9F34a7XA4y6IEBeXlNxhA/VYxnghzPDt487+dv
	 7jaWSWdsteq0L6XuDnAiioAdtddwk9jEoDxCzzskFPfvOPFFOong0NgageGfTrC47Sf5S
	 3gIGqwaCQNgwUIZGKyng+JB/Xr5dhY0NTm7YdCuB0Ap86me86mO6nMQcbcHqOfEt1LoRb
	 BjMes6Owwh2UOrAJvzm7/d+Yxl0TuoJ1QWkFxWmTvHmwxdyx8d0fXyWNxPZ3XJf2F8Ye8
	 FEL6+B6i1nQiIKM8bVMgNIZrVyx0DNjdttcBlVqzmXu3sHnmh9yXofpTlHdaAP93qPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=CAnhydaR;
	arc=none smtp.remote-ip=113.46.200.222
Received: from canpmsgout07.his.huawei.com (canpmsgout07.his.huawei.com [113.46.200.222])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FDBB606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:55:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FDBB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=CAnhydaR
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=hrUoRAYeRm8Ns3yzDRv92bj1D92v4r/6XiTOpw1nBf0=;
	b=CAnhydaRG4VUYrjgkfqSmKa8ynf5maStw7CFJpfNXRrdxofM/Nlk8mG8uJaF/KwNkWZLnyh1n
	Z9veVf6jLXal/vTMsaonWUEyCAAjJIjnYHX+8iMLmOaSOWCA4ZUBNSax2ErEGhMNNnsmgmEcEcw
	ONuqY+q0O5TyDB+WuBjUwrA=
Received: from mail.maildlp.com (unknown [172.19.163.163])
	by canpmsgout07.his.huawei.com (SkyGuard) with ESMTPS id 4jp0Vf3QfnzLlv6;
	Mon, 14 Dec 2026 20:54:02 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 3244E40563;
	Mon, 14 Dec 2026 20:55:40 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 20:55:39 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <james.morse@arm.com>, <ben.horgan@arm.com>, <reinette.chatre@intel.com>,
	<fenghuay@nvidia.com>, <tony.luck@intel.com>, <Dave.Martin@arm.com>,
	<babu.moger@amd.com>, <fustini@kernel.org>, <x86@kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH v11 2/9] arm_mpam: Add a helper to check a PARTID is in a CLOSID
Date: Mon, 14 Dec 2026 20:55:40 +0800
Message-ID: <20261214125548.532139-3-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214125548.532139-1-ruanjinjie@huawei.com>
References: <20261214125548.532139-1-ruanjinjie@huawei.com>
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

match_closid() turns the request PARTID of a task into the CLOSID it
belongs to, with an open-coded CDP special case.

Move it into resctrl_partid_in_closid(), so PARTID narrowing can be
put in one place.

No functional change.

Cc: James Morse <james.morse@arm.com>
Cc: Ben Horgan <ben.horgan@arm.com>
Cc: Reinette Chatre <reinette.chatre@intel.com>
Cc: Fenghua Yu <fenghuay@nvidia.com>
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 drivers/resctrl/mpam_resctrl.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
index 8271219d4787..d12c105d3c34 100644
--- a/drivers/resctrl/mpam_resctrl.c
+++ b/drivers/resctrl/mpam_resctrl.c
@@ -352,15 +352,20 @@ void resctrl_arch_set_closid_rmid(struct task_struct *tsk, u32 closid, u32 rmid)
 	mpam_set_task_partid_pmg(tsk, partid_d, partid_i, pmg_d, pmg_i);
 }
 
+static bool resctrl_partid_in_closid(u16 partid, u32 closid)
+{
+	if (cdp_enabled)
+		partid >>= 1;
+
+	return partid == closid;
+}
+
 bool resctrl_arch_match_closid(struct task_struct *tsk, u32 closid)
 {
 	u64 regval = mpam_get_regval(tsk);
-	u32 tsk_closid = FIELD_GET(MPAM0_EL1_PARTID_D, regval);
-
-	if (cdp_enabled)
-		tsk_closid >>= 1;
+	u32 tsk_partid = FIELD_GET(MPAM0_EL1_PARTID_D, regval);
 
-	return tsk_closid == closid;
+	return resctrl_partid_in_closid(tsk_partid, closid);
 }
 
 /* The task's pmg is not unique, the partid must be considered too */
-- 
2.34.1

