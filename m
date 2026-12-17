Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797494911;
	b=jjuolfmBgAjfGIfszgUI+jj3RdejTLaIKok+6350slucCtYgjM9tQkQDMY2V/Xr1eSaz
	 GS362MLLMTFp7W5jr+qse1jYwTA1YNN1O1EYWB51VY5VtwHfcjyVMYlCzHIbNt85dTxQF
	 JrnEjvRYaZotK/AQg5nmsJd8FtCG4JP9pf/KrKNYhqLKTsucNOa/7wYYfYGulBRYR8NJc
	 ydyRno9C+udU57+oqdNUnqFjkNqtorZODcOLQyP5FPKfTAX57WQ6MXSFnhXls2ZolnJ2C
	 RuYZWuieDVZW0YoeUFxXDFORey3SDc4NRutjnWPJecXYyma2uqxzQyL3nU26E2tDK1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797494911;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=Wyvg3Cs3n6MBh69BOXFYPGY8lE9vjfro527QsOgfbyI=;
	b=MnBVJpMdl/e3rOUOdMhWQcy7nsa1bQAXeWQ4zoP2yESlImr6SYfnJxM6KDAY7lVCjlPd
	 1Z8+azdUm9rAlxllNEDaWYWTExH/FhH92zoEzV5ZUzJgbcQohkC3+qK1v2hyySWSqCjCX
	 f8OEOcDNEHsYlysvGpDhPKbj+FWTCZYVJoKyL3rfDUg/NVFVbQ/yP/Zj2eS9VPOza+nfB
	 tdltK8+imxY5V2SNTWj3gQEC4ABYf3nlnUbhtrHxnCwupRW65oMwIOGWVSS0YcdoYKS4D
	 TFS5jP/G1t/M8MtIWWuuabw3tuVk3Bw9052Z5HpDQmnLBda/Anf42hTwcnkEV9ZnYaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=4XfD7smX;
	arc=none smtp.remote-ip=113.46.200.219
Received: from canpmsgout04.his.huawei.com (canpmsgout04.his.huawei.com [113.46.200.219])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54DE2606A6B4;
	Thu, 17 Dec 2026 08:08:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54DE2606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=4XfD7smX
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=Wyvg3Cs3n6MBh69BOXFYPGY8lE9vjfro527QsOgfbyI=;
	b=4XfD7smXwVJXKq36kwTk6KGvzgbHR6ULVlJrUtsxd4jwH0GytI4ZiQUM2C9bpN78RgPf8VkT9
	C/3C8qPY+aTxQMI0oEqKE574HlfgWiud3jSFUkbDLfvfrOqQivrPakIYFiZFfoInWT6A+6kro3C
	i7MXtHFwNupJWVV/IziHYJQ=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout04.his.huawei.com (SkyGuard) with ESMTPS id 4jqjzr5wMhz1prmt;
	Thu, 17 Dec 2026 16:06:48 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id B5A814057F;
	Thu, 17 Dec 2026 16:08:21 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 16:08:20 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <tony.luck@intel.com>, <reinette.chatre@intel.com>, <ben.horgan@arm.com>,
	<Dave.Martin@arm.com>, <james.morse@arm.com>, <babu.moger@amd.com>,
	<fustini@kernel.org>, <corbet@lwn.net>, <skhan@linuxfoundation.org>,
	<rdunlap@infradead.org>, <bp@alien8.de>, <tan.shaopeng@fujitsu.com>,
	<zengheng4@huawei.com>, <jic23@kernel.org>, <tglx@kernel.org>,
	<vikas.shivappa@linux.intel.com>, <will@kernel.org>, <gshan@redhat.com>,
	<x86@kernel.org>, <linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH v10 05/10] fs/resctrl: Serialize mount and unmount
Date: Thu, 17 Dec 2026 16:08:11 +0800
Message-ID: <20261217080816.1253135-6-ruanjinjie@huawei.com>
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

resctrl serializes mount and unmount only using rdtgroup_mutex, which
the unmount drops before it returns. Anything an unmount has to do
after that, such as waiting for a worker that takes rdtgroup_mutex,
can then race with a new mount.

Add resctrl_mount_lock, held across the whole of resctrl_unmount() and
across rdt_get_tree() up to kernfs_get_tree(). Drop the lock
before kernfs_get_tree() because its failure path calls
resctrl_unmount(). The lock nests outside cpus_read_lock and
rdtgroup_mutex. resctrl_mounted can be read while holding either
resctrl_mount_lock or rdtgroup_mutex, and is only updated while holding
both.

Link: https://lore.kernel.org/all/20261019205031.16977-19-tony.luck@intel.com/
Co-developed-by: Tony Luck <tony.luck@intel.com>
Suggested-by: Reinette Chatre <reinette.chatre@intel.com>
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
v10:
- Take resctrl_mount_lock before cpus_read_lock() and rdtgroup_mutex, so
  the "resctrl file system can only be mounted once" checks run with
  only resctrl_mount_lock held (Reinette).
- Change the mutex comment to the original one from the copied patch.
- Add Co-developed-by for the copied code, with Tony's SoB to be added
  when he returns.
---
 fs/resctrl/rdtgroup.c | 23 ++++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index 8aafabf02138..2bfd470ad84d 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -33,6 +33,9 @@
 /* Mutex to protect rdtgroup access. */
 DEFINE_MUTEX(rdtgroup_mutex);
 
+/* Mutex protecting resctrl_mounted and mount/unmount operations */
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
@@ -3183,22 +3191,24 @@ static int rdt_get_tree(struct fs_context *fc)
 
 	DO_ONCE_SLEEPABLE(resctrl_arch_pre_mount);
 
-	cpus_read_lock();
-	mutex_lock(&rdtgroup_mutex);
+	mutex_lock(&resctrl_mount_lock);
 	/*
 	 * resctrl file system can only be mounted once.
 	 */
 	if (resctrl_mounted) {
 		ret = -EBUSY;
-		goto out;
+		goto out_mount_unlock;
 	}
 
 	/* Avoid races from pending operations from a previous mount */
 	if (atomic_read(&rdtgroup_default.waitcount) != 0) {
 		ret = -EBUSY;
-		goto out;
+		goto out_mount_unlock;
 	}
 
+	cpus_read_lock();
+	mutex_lock(&rdtgroup_mutex);
+
 	ret = setup_rmid_lru_list();
 	if (ret)
 		goto out;
@@ -3288,6 +3298,7 @@ static int rdt_get_tree(struct fs_context *fc)
 	rdt_last_cmd_clear();
 	mutex_unlock(&rdtgroup_mutex);
 	cpus_read_unlock();
+	mutex_unlock(&resctrl_mount_lock);
 
 	ret = kernfs_get_tree(fc);
 	/*
@@ -3320,6 +3331,8 @@ static int rdt_get_tree(struct fs_context *fc)
 out:
 	mutex_unlock(&rdtgroup_mutex);
 	cpus_read_unlock();
+out_mount_unlock:
+	mutex_unlock(&resctrl_mount_lock);
 	return ret;
 }
 
-- 
2.34.1

