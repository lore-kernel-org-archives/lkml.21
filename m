Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874465;
	b=OPWbKSTQYUDSvqmfmQz/DnKczfYHHaruYxS2pja/OoimjeUF4Hgw+Ys5ceznIiiqHMiV
	 9Eea/ySlTE9bdQ8agvWJL8oTV3qdYlPTs7L0wRg7fh0fb2uWti8I6NRXY8Nc0GVg+o9DK
	 ZB/iYwcqic1PRGpedd8xoyJW74ZMPs9gkQtTmV+nikJkLNgiCR7k04sJC5UTA0oMjfl23
	 51lGexLXfb4pFe6TTEhhqTOiOGAmvh2LPNiI1v1ui6klT9xyZjHD7PehCtbOtrFuc1MBX
	 hJzAMF+hlxAHrvALY/aVuDtMa5XF3HaH28RMp0CCBtdfer4P8948LgfFSN41gKVXKzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874465;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=+zFhUeTSxjCFc3i5yFp1tHtTiV0kR9VDWHKHuH1zxiU=;
	b=o1x2MZ3gwVBFDGtel+cwSk+9NZw8cx/b1Hz/Sp1syBIaJP+5AB1Nj4EK+LG++STBLuoU
	 HY9yc5wOsZrBuxwOmzwALmN2sLmfzLVjJ2KqOQP9ei6MkX0Va99yCe5Oj6+47EmXVaENr
	 Ax8KUjBMt9whYU8IvHyL05ukyFA1Tw/rM0lZWIpipM5u9MDgUyBeSJFEM+z7ePNexmwvj
	 AOXykQyDxIZEjfkrjHYG5M9DMfL7Jyaf8j5e7j8EF4O4k04iz/XsfcU1EZX4Cwe7+GHsa
	 UN8dk1ioG3AA3cZx8QwnQLY7ffnWarN4fhkIzBVD+8bY+NoU818y9GpgxjTNoPaKp8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=r8N9UX4T;
	arc=none smtp.remote-ip=113.46.200.219
Received: from canpmsgout04.his.huawei.com (canpmsgout04.his.huawei.com [113.46.200.219])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84155606A329;
	Thu, 10 Dec 2026 03:47:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84155606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=r8N9UX4T
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=+zFhUeTSxjCFc3i5yFp1tHtTiV0kR9VDWHKHuH1zxiU=;
	b=r8N9UX4TkxUvxxUUGhN2PLIdbs9O3rqCDqSxhg7NKM70DU8q146R28GCnnA6a4Sx7JY3XxlHC
	VusgaBXCteDMSXZXJa36k9LKcM4jkwa5nvyL81aH3Z/Y2LpWtRz1/LB4pSxEb2NGXlNGyFOSarr
	qiBCrb9dmMK2LBuJYW4xXsg=
Received: from mail.maildlp.com (unknown [172.19.162.140])
	by canpmsgout04.his.huawei.com (SkyGuard) with ESMTPS id 4jlJXF6v8wz1prKb;
	Thu, 10 Dec 2026 11:46:05 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 9C7D920333;
	Thu, 10 Dec 2026 11:47:34 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 10 Dec
 2026 11:47:33 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <tony.luck@intel.com>, <reinette.chatre@intel.com>, <ben.horgan@arm.com>,
	<Dave.Martin@arm.com>, <james.morse@arm.com>, <babu.moger@amd.com>,
	<fustini@kernel.org>, <corbet@lwn.net>, <skhan@linuxfoundation.org>,
	<rdunlap@infradead.org>, <bp@alien8.de>, <tan.shaopeng@fujitsu.com>,
	<jic23@kernel.org>, <zengheng4@huawei.com>, <gshan@redhat.com>,
	<fenghuay@nvidia.com>, <x86@kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-doc@vger.kernel.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH v9 5/8] fs/resctrl: Serialize mount and unmount
Date: Thu, 10 Dec 2026 11:47:35 +0800
Message-ID: <20261210034738.4151622-6-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210034738.4151622-1-ruanjinjie@huawei.com>
References: <20261210034738.4151622-1-ruanjinjie@huawei.com>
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

resctrl serializes mount and unmount only using rdtgroup_mutex, which
the unmount drops before it returns. Anything an unmount has to do
after that, such as waiting for a worker that takes rdtgroup_mutex,
can then race with a new mount.

Add resctrl_mount_lock, held across the whole of resctrl_unmount() and
across rdt_get_tree() up to kernfs_get_tree(). The lock is dropped
before kernfs_get_tree() because its failure path calls
resctrl_unmount(). The lock nests outside cpus_read_lock and
rdtgroup_mutex. resctrl_mounted is now updated while holding both this
lock and rdtgroup_mutex.

Link: https://lore.kernel.org/all/20261019205031.16977-19-tony.luck@intel.com/
Suggested-by: Tony Luck <tony.luck@intel.com>
Suggested-by: Reinette Chatre <reinette.chatre@intel.com>
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
- This is the lock part of Tony Luck's "arm,x86,fs/resctrl: Enumerate
  AET on every resctrl mount", without the AET hooks.
---
 fs/resctrl/rdtgroup.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index be009576d1c9..da66b9415679 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -33,6 +33,9 @@
 /* Mutex to protect rdtgroup access. */
 DEFINE_MUTEX(rdtgroup_mutex);
 
+/* Mutex to serialize mount and unmount. */
+static DEFINE_MUTEX(resctrl_mount_lock);
+
 static struct kernfs_root *rdt_root;
 
 struct rdtgroup rdtgroup_default;
@@ -48,7 +51,10 @@ LIST_HEAD(resctrl_schema_all);
  */
 static LIST_HEAD(mon_data_kn_priv_list);
 
-/* The filesystem can only be mounted once. */
+/*
+ * The filesystem can only be mounted once. Can only be updated
+ * while holding both resctrl_mount_lock and rdtgroup_mutex.
+ */
 bool resctrl_mounted;
 
 /* Kernel fs node for "info" directory under root */
@@ -3147,6 +3153,7 @@ static void resctrl_unmount(void)
 {
 	struct rdt_resource *r;
 
+	mutex_lock(&resctrl_mount_lock);
 	cpus_read_lock();
 	mutex_lock(&rdtgroup_mutex);
 
@@ -3170,6 +3177,7 @@ static void resctrl_unmount(void)
 	resctrl_mounted = false;
 	mutex_unlock(&rdtgroup_mutex);
 	cpus_read_unlock();
+	mutex_unlock(&resctrl_mount_lock);
 }
 
 static int rdt_get_tree(struct fs_context *fc)
@@ -3183,6 +3191,7 @@ static int rdt_get_tree(struct fs_context *fc)
 
 	DO_ONCE_SLEEPABLE(resctrl_arch_pre_mount);
 
+	mutex_lock(&resctrl_mount_lock);
 	cpus_read_lock();
 	mutex_lock(&rdtgroup_mutex);
 	/*
@@ -3288,6 +3297,7 @@ static int rdt_get_tree(struct fs_context *fc)
 	rdt_last_cmd_clear();
 	mutex_unlock(&rdtgroup_mutex);
 	cpus_read_unlock();
+	mutex_unlock(&resctrl_mount_lock);
 
 	ret = kernfs_get_tree(fc);
 	/*
@@ -3320,6 +3330,7 @@ static int rdt_get_tree(struct fs_context *fc)
 out:
 	mutex_unlock(&rdtgroup_mutex);
 	cpus_read_unlock();
+	mutex_unlock(&resctrl_mount_lock);
 	return ret;
 }
 
-- 
2.34.1

