Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.222
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731756;
	b=vNd2GerC4s5+z9rkD5+kRFFq4NU64JbKGKeM4BOq25tgU+LUcgXLAwpCPUmiIvv3ldxN
	 0/ZkLggErKQBZwqhzD7fIKj1/w/kwSlqCuwD1OB5pRkJ+rbNfuhHS6a1TiGEqF6tkykUD
	 j6BJH3oeRnwM43Ie+9zRRxwD+oQAg3TW+6lkb9LUel2gpTF5sI3Su2npMgxzk3EeB4YYn
	 PEFoB0osZsnuq8qb0q3gq01hJDGPK3IS8V4qq30pAK/JXcv3XIH6vkG4/4IcrpOQqnkpB
	 DixHW7c5p+rWSpf33ryJIQa76eoBPAuEaezKl9sdgG198nbrTARr2zAgQSRhitzU6DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731756;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=YhEhpSqx0GxS1zNkJPpcmketWFTZcf4pTJh/b+ZbYw8=;
	b=tzKvdjx3tALGt1lxdzeB224mvOwW0L3XmKq8UFlVt5z2FEA5baNjYWY3sgrxQeGx13Qy
	 xZlT5Mql2qDdfJQPraeuz4/fZ8UlhKdKkKJh91pejy9j9LivFbhrEM45IS5m2Hy24ORLL
	 IA3U6OIzXxNPhW2Lu5hdhVlKWcfm4veYoeZgByCWJyuJbYagOuFDkQnq5EQSsnUw5mJEt
	 UFB5y2M7Lg2Qriy792+q5M1JY/Ydv5BGBTR01JyJXhrvDym/oNlYckeIZ9BQJkmWZCGlh
	 fMRmy96aPGEQ0fUA0dQaf1r1duLLwSz1plhykOS1QvqWSGGxdWUTNMW4qD0m/5tECQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=d5hg9IgX;
	arc=none smtp.remote-ip=113.46.200.222
Received: from canpmsgout07.his.huawei.com (canpmsgout07.his.huawei.com [113.46.200.222])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A9AD606A333;
	Tue,  8 Dec 2026 12:09:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A9AD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=d5hg9IgX
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=YhEhpSqx0GxS1zNkJPpcmketWFTZcf4pTJh/b+ZbYw8=;
	b=d5hg9IgXhqYasvIdLltndlimWxR1PV4ClYLPF6NTR2tncXPKX2VFSwTwsOFO+5RXE3Ax4shum
	pHDriFYO3aVh/sFgbhVScvBvc9e7rj9wbUIg4tZkW+mOuQ6YgSODZeg9O5jfvR0ESOntSiRlm4y
	ZRYzCCW/PILI+CYwTFpbOJo=
Received: from mail.maildlp.com (unknown [172.19.163.200])
	by canpmsgout07.his.huawei.com (SkyGuard) with ESMTPS id 4jkHlZ2BvhzLlXj;
	Tue,  8 Dec 2026 20:07:22 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 34ED740563;
	Tue,  8 Dec 2026 20:08:56 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 8 Dec
 2026 20:08:55 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <tony.luck@intel.com>, <reinette.chatre@intel.com>, <ben.horgan@arm.com>,
	<Dave.Martin@arm.com>, <james.morse@arm.com>, <babu.moger@amd.com>,
	<fustini@kernel.org>, <corbet@lwn.net>, <skhan@linuxfoundation.org>,
	<rdunlap@infradead.org>, <bp@alien8.de>, <tan.shaopeng@fujitsu.com>,
	<gshan@redhat.com>, <jic23@kernel.org>, <fenghuay@nvidia.com>,
	<will@kernel.org>, <zengheng4@huawei.com>, <x86@kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH v8 6/8] fs/resctrl: Allocate the RMID LRU list after the CLOSIDs are set up
Date: Tue, 8 Dec 2026 20:08:51 +0800
Message-ID: <20261208120853.4042454-7-ruanjinjie@huawei.com>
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

setup_rmid_lru_list() runs before rdt_enable_ctx() and closid_init(), so
the CDP state the mount enables and the number of CLOSIDs in use are not
known when it builds the list. Nothing between its current call site and
closid_init() uses rmid_ptrs[] or the free list.

Move the call after closid_init(), so that both are known when the list
is built.

Suggested-by: Reinette Chatre <reinette.chatre@intel.com>
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 fs/resctrl/rdtgroup.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index e16ae5799e0b..2fea581ef25c 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -3199,10 +3199,6 @@ static int rdt_get_tree(struct fs_context *fc)
 		goto out;
 	}
 
-	ret = setup_rmid_lru_list();
-	if (ret)
-		goto out;
-
 	ret = rdtgroup_setup_root(ctx);
 	if (ret)
 		goto out;
@@ -3219,6 +3215,10 @@ static int rdt_get_tree(struct fs_context *fc)
 	if (ret)
 		goto out_schemata_free;
 
+	ret = setup_rmid_lru_list();
+	if (ret)
+		goto out_closid_exit;
+
 	if (resctrl_arch_mon_capable())
 		flags |= RFTYPE_MON;
 
-- 
2.34.1

