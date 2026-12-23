Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.222
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798010170;
	b=5g28TWfpeaZj2np6F7sGzDZ+Q40p8bxNxnJnkD3q6xRpntN42ZDLJg70wYd0DpaWta9t
	 YnKHawkCfBI5b+dyAepwICXn6GH9D2BgAo6YNg2W2YiFH4pbpjllikTGQYylBcNxN7Y2D
	 IwehJjcR6x226KzXkpZcRACLlurhiagwG7ugOgghowrVCF/ncd3WaAHLxf057yfAyaf9+
	 pQ6ow5NU2/iGqFmpKCsNWCZd6p+jV4QTwySJCVeAwHfxTM5gdPl8u0ozO2dYpIXpSE7iD
	 44nDo2Q1kCF4RT758pEM21hUsiYPzvqGRxREGlTHUfDo9O0fS2Z8PGKAUZl+Ub3VCZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798010170;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=GIR7fJOwE/KkIfYo3eOSeBUoFfxYkUD/GrJt456O2Hk=;
	b=Yi01FLnG+XBAid72pNl9NKrkhVTSt0QxQVsHEYcdD0HaVTSwfZ2Dk18xD+JV8PUYYypB
	 6OXvUY8yEiK1f/e2svQfmic3eseoGdWlBP2ngrAKRRjJazufWfCiUQq36rOiNP16zrD4J
	 p44Gdx/+QDbMnf6eqsOPQLB0U2mC/pmZ1KpxzIJW+DCDw4ubsJctEL+YZJRtnWxLVgRsW
	 V0YLWpCH+Vl8cfkKMjwce2wyAs/OshJI4wB0DfLrEnp8XvTMvKWtg8MgTEU53IITTj9Xe
	 jo1aDHSlj9HvRfDDZgHOlzsFQj9Vjv6/vQ+MYf3xNOWTa28CTkCIN7BUYWJyJAGkG+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=V14Oi6PV;
	arc=none smtp.remote-ip=113.46.200.222
Received: from canpmsgout07.his.huawei.com (canpmsgout07.his.huawei.com [113.46.200.222])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3D11606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:16:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3D11606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=V14Oi6PV
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=GIR7fJOwE/KkIfYo3eOSeBUoFfxYkUD/GrJt456O2Hk=;
	b=V14Oi6PV1SKb9oxMq1m/jiaHSqwG4J/Us3p8K9nDnJndasVOqQNTYM0NYidE58ZNGMTuJkzOq
	nV1IHw3o0f/bPSAgYrXhgpPSterE5W95G4cEct83zQFKTEhd/AJR+DY0FBKO4s4C0rPOjTYwAx5
	zK2f4XwsTab4cTOg+7WB4qM=
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout07.his.huawei.com (SkyGuard) with ESMTPS id 4jvNXZ26KhzLlVY;
	Wed, 23 Dec 2026 15:14:22 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 673AA40586;
	Wed, 23 Dec 2026 15:16:05 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 23 Dec
 2026 15:16:04 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <david@kernel.org>, <xu.xin@linux.dev>, <chengming.zhou@linux.dev>,
	<akpm@linux-foundation.org>, <shr@devkernel.io>, <linux-mm@kvack.org>,
	<linux-kernel@vger.kernel.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH] mm/ksm: reject a zero or truncated advisor pages_to_scan bound
Date: Wed, 23 Dec 2026 15:16:23 +0800
Message-ID: <20261223071623.1954855-1-ruanjinjie@huawei.com>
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
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 kwepemk200008.china.huawei.com (7.202.194.74)

The scan time advisor only recalculates pages_to_scan at the end of a
full scan. Once pages_to_scan is zero, ksmd scans no page and no full
scan ends, so the advisor never runs again; with pages_to_scan_store()
rejecting writes while an advisor is enabled, only switching advisor_mode
to none recovers ksmd.

set_advisor_defaults() copies advisor_min_pages_to_scan into the unsigned
int pages_to_scan when the advisor is enabled, and scan_time_advisor()
caps the unsigned long pages by advisor_max_pages_to_scan before
assigning pages to pages_to_scan. Both stores accept zero, or a bound
that truncates to zero in that assignment. Reject them in both stores.

Fixes: 66790e9a735b ("mm/ksm: add sysfs knobs for advisor")
Cc: stable@vger.kernel.org
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 mm/ksm.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/mm/ksm.c b/mm/ksm.c
index d24b129932bf..11c274aa79e4 100644
--- a/mm/ksm.c
+++ b/mm/ksm.c
@@ -3965,6 +3965,13 @@ static ssize_t advisor_min_pages_to_scan_store(struct kobject *kobj,
 	err = kstrtoul(buf, 10, &value);
 	if (err)
 		return -EINVAL;
+	/*
+	 * set_advisor_defaults() copies this bound into the unsigned int
+	 * pages_to_scan, so a value that does not fit truncates; zero
+	 * leaves ksmd unable to finish a scan and run the advisor again.
+	 */
+	if (!value || value != (unsigned int)value)
+		return -EINVAL;
 
 	ksm_advisor_min_pages_to_scan = value;
 	return count;
@@ -3987,6 +3994,12 @@ static ssize_t advisor_max_pages_to_scan_store(struct kobject *kobj,
 	err = kstrtoul(buf, 10, &value);
 	if (err)
 		return -EINVAL;
+	/*
+	 * Zero stops ksmd at the end of the next full scan; a larger
+	 * bound than pages_to_scan can hold truncates when it caps pages.
+	 */
+	if (!value || value != (unsigned int)value)
+		return -EINVAL;
 
 	ksm_advisor_max_pages_to_scan = value;
 	return count;
-- 
2.34.1

