Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797494908;
	b=MSUnlczRY+p+6EPjZgAfkDfkX1xvr0ng/H0k8b/UYuB8ADFcGq2waDaRuaCqghA7CrmW
	 aLEaWPrAV0HC+QjVc2Xc94ssb/VKe0/g33CwgcF2y9iujci6Ka1QObzbP+aWXf0VlmuYb
	 qfCjGObjHhQ3BIChVPb3bqXW43AzB0dXPU08tePJPJ+blOlriPlRnww18/oxI9xBKCaEz
	 4ksDfAfaTt2+p5QhiCB8E9nzjalmq/qGk5C//Zj0LfCcuArmzhPPq7i0mjlCCFuDGJlpE
	 66nQCzVlh2EecSIut/fxeoitpTFEwVA3ym4+Kb7WGrXvNUiY2yRosPqVg9PY7Ss5Xaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797494908;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=QWIZkifBkucyzkYq7DALhJUgQggWzNVXaE0y6+5PEEM=;
	b=1V6GsiiCbRxiXg+VzjhDVm8sG6+ZJjjA/T7YU+kXa7ThTlXXjKSIGD6GYQR/wr1GC5RH
	 PQekImKss8LEkoIJL4i3dZEnJvlDnlncuDLIxrEIM0C8B5f8ZTC42TRHC0i2Z2uZi1JZj
	 6i1/3lVSHj8YMkDPNr5mUege9LDDHA6rloi8JemdkYUB0TWNzEEqUanTE+FrhBXVT0LTg
	 J5bEINc6g2fgwCxj0GbaW9wUiUo8JAlNcTlqsZSDlUg6j/Ml+3UJXCIXPDB7whsAUlMSS
	 KBL7owavZWSMIZPEnT7wFvf1Xeg3grsY871BrpL+iddrTo/A1poWkVlmkieZh3v9QyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=SKOwZ7KL;
	arc=none smtp.remote-ip=113.46.200.220
Received: from canpmsgout05.his.huawei.com (canpmsgout05.his.huawei.com [113.46.200.220])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D3F0606A681;
	Thu, 17 Dec 2026 08:08:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D3F0606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=SKOwZ7KL
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=QWIZkifBkucyzkYq7DALhJUgQggWzNVXaE0y6+5PEEM=;
	b=SKOwZ7KLX9/cg+VR4AYFbBdkeoqBdPlklwaOmQleYkYZ+ivqGq9SB8AuiY0JHZdhNFs51+/lh
	7zZkO37Cwkbs1LJNTUWd5asABQVzQpoKBdvagtqEomUuHkK79TSPbgZv9GfGQurlyOCE9N7KQtV
	xNO8AyviAQJIn44xuamZwEU=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout05.his.huawei.com (SkyGuard) with ESMTPS id 4jqjzl1n6yz12LFn;
	Thu, 17 Dec 2026 16:06:43 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 3A85E4057F;
	Thu, 17 Dec 2026 16:08:20 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 16:08:19 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <tony.luck@intel.com>, <reinette.chatre@intel.com>, <ben.horgan@arm.com>,
	<Dave.Martin@arm.com>, <james.morse@arm.com>, <babu.moger@amd.com>,
	<fustini@kernel.org>, <corbet@lwn.net>, <skhan@linuxfoundation.org>,
	<rdunlap@infradead.org>, <bp@alien8.de>, <tan.shaopeng@fujitsu.com>,
	<zengheng4@huawei.com>, <jic23@kernel.org>, <tglx@kernel.org>,
	<vikas.shivappa@linux.intel.com>, <will@kernel.org>, <gshan@redhat.com>,
	<x86@kernel.org>, <linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH v10 03/10] fs/resctrl: Do not leave an RMID in limbo without a monitor domain
Date: Thu, 17 Dec 2026 16:08:09 +0800
Message-ID: <20261217080816.1253135-4-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217080816.1253135-1-ruanjinjie@huawei.com>
References: <20261217080816.1253135-1-ruanjinjie@huawei.com>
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

add_rmid_to_limbo() marks the RMID busy in every monitor domain and
increments rmid_limbo_count. Without a monitor domain the mark finds
nothing, but the count still grows. No domain reports an RMID in limbo,
so the limbo handler never releases it: the RMID index is never returned
to the free list, and the CLOSID keeps a dirty RMID so later allocations
fail with -EBUSY.

A monitor domain normally exists for every online CPU, but MPAM enables
resctrl before it registers its CPU hotplug callbacks. If that
registration fails, resctrl stays enabled without any monitor domain,
and creating and removing a monitor group then leaks an RMID.

Return the RMID to the free list when there is no monitor domain to
check it in.

Fixes: edf6fa1c4a95 ("x86/intel_rdt/cqm: Add RMID (Resource monitoring ID) management")
Cc: <stable@vger.kernel.org> # 7.1.x
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
v10:
- Add a Cc stable tag, as only kernels with MPAM support need this
  backported (Reinette).
---
 fs/resctrl/monitor.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/fs/resctrl/monitor.c b/fs/resctrl/monitor.c
index 7fe0e32a916f..da4e4d2f2cc6 100644
--- a/fs/resctrl/monitor.c
+++ b/fs/resctrl/monitor.c
@@ -313,6 +313,16 @@ static void add_rmid_to_limbo(struct rmid_entry *entry)
 	/* Walking r->domains, ensure it can't race with cpuhp */
 	lockdep_assert_cpus_held();
 
+	/*
+	 * Without a monitor domain there is no counter to read the occupancy
+	 * from, so the RMID can't be checked: return it to the free list
+	 * instead of leaving it in limbo forever.
+	 */
+	if (list_empty(&r->mon_domains)) {
+		list_add_tail(&entry->list, &rmid_free_lru);
+		return;
+	}
+
 	idx = resctrl_arch_rmid_idx_encode(entry->closid, entry->rmid);
 
 	entry->busy = 0;
-- 
2.34.1

