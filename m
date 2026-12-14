Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.147.51.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797217212;
	b=gG62YJaUi2jbhWI8Yw/TATetsGS8zjRORU3TUsnDng9DvyxeFcTdOq4gL6CcPiD7ww7O
	 rYFQ27AxLHw/J+lwFCJsEOlX/g/BH2dbfbZZ6yHl1ueuR3RMp4eMrjwGXuUbEn9SzqIlB
	 nSVyJQWZ0h+b8+n1hxwzB85PFVvWH32WWE1FTxoZmEHjvD6u1XKlJBYBoohcnkhO2Pm36
	 SvNZhzZG2mS+jPs+2UkpLinIMwVma3Snqb4ZSqwEt3WTthTR91g7H0ATQAdFLy4NNKiX7
	 0eyp/2ecj/NqLHm/UXIApH+uwAdOYscQvOl9g/eW3OLc8D4aIQSdKA9+mhUfbzmnFiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217212;
	h=DMARC-Filter:Received:X-Original-SENDERIP:X-Original-MAILFROM:From:
	 To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ML8/Px2mlIbld0bMk21fcrPrvbg4yltWOs4rT0EVfcM=;
	b=qiqaFvTEk0BypLqimZhR7lnIU73yzL+cmegbeVSbRLR3D9QPwmbU/7izjMCiyOjGyp+d
	 PlHj9FjlzoZ1F2Bzy+T6MF4ctx/HltBjaKKocd/MMBOsH5jtOTAcfSRF8xAompy/8aVww
	 OjjjToavHY2nG9u56mdKaILAdfRFKJBhq6mqptsunechUaAG/jIv2YmmlKJenjCKQnp02
	 Wf0/d98R02WusCgAbvHdsnO++ngq+s2S99nacWhTfEglImQfaLj1XuW56b54wm8+kUJ5h
	 +3nHTXEQ3oQ/AXBL4iUS5yXhLjySSH6BsmC026H69ix4vFpPexLxGd9oihbeFXI0kPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lge.com;
	spf=pass smtp.mailfrom=lge.com;
	arc=none smtp.remote-ip=156.147.51.102
Received: from lgeamrelo03.lge.com (lgeamrelo03.lge.com [156.147.51.102])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EC6F606A331
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EC6F606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lge.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lge.com
Received: from unknown (HELO yjaykim-PowerEdge-T330.lge.net) (10.177.112.156)
	by 156.147.51.102 with ESMTP; 14 Dec 2026 12:00:03 +0900
X-Original-SENDERIP: 10.177.112.156
X-Original-MAILFROM: youngjun.park@lge.com
From: Youngjun Park <youngjun.park@lge.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Cc: Youngjun Park <youngjun.park@lge.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Yosry Ahmed <yosry.ahmed@linux.dev>,
	Lian Wang <lianux.mm@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v13 2/2] mm: swap: add debugfs to set memcg max swap priority
Date: Mon, 14 Dec 2026 11:59:56 +0900
Message-Id: <20261214025956.3098618-3-youngjun.park@lge.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214025956.3098618-1-youngjun.park@lge.com>
References: <20261214025956.3098618-1-youngjun.park@lge.com>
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

Add /sys/kernel/debug/swap/memcg_prio_max to give a memory cgroup a
maximum swap priority. The cgroup is named by its memcg ID, as in
/sys/kernel/debug/lru_gen. The effective maximum is the lowest one among
the cgroup and its ancestors, so a child cannot use a device its parent
cannot. A child may set a lower max than its parent, but a higher one
has no effect.

  # swapon -p 100 /dev/nvme0n1p2
  # swapon -p 50 /dev/sdb2
  # id=$(stat -c %i /sys/fs/cgroup/batch)
  # echo "$id 50" > /sys/kernel/debug/swap/memcg_prio_max
  # cat /sys/kernel/debug/swap/memcg_prio_max
  142 /batch 50

/batch then only gets swap from sdb2. Writing "max" (or 32767) removes
the limit:

  # echo "$id max" > /sys/kernel/debug/swap/memcg_prio_max

The ID is never reused, so a cgroup recreated with the same path starts
without a limit. The entry of a removed cgroup is listed as [removed]
until it is removed by ID:

  # rmdir /sys/fs/cgroup/batch
  # cat /sys/kernel/debug/swap/memcg_prio_max
  142 [removed] 50
  # echo "142 max" > /sys/kernel/debug/swap/memcg_prio_max

This is a step before a memcg interface such as memory.swap.prio.max.
memcg itself is not touched.

Suggested-by: Johannes Weiner <hannes@cmpxchg.org>
Suggested-by: Barry Song <baohua@kernel.org>
Signed-off-by: Youngjun Park <youngjun.park@lge.com>
---
 mm/swapfile.c | 171 ++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 171 insertions(+)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 2f5674324b68..de765be60432 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -33,6 +33,8 @@
 #include <linux/capability.h>
 #include <linux/syscalls.h>
 #include <linux/memcontrol.h>
+#include <linux/cgroup.h>
+#include <linux/debugfs.h>
 #include <linux/poll.h>
 #include <linux/oom.h>
 #include <linux/swapfile.h>
@@ -1430,10 +1432,179 @@ static bool get_swap_device_info(struct swap_info_struct *si)
 /* SWAP_PRIO_MAX, the highest swap priority, means no limit. */
 #define SWAP_PRIO_MAX	SHRT_MAX
 
+#if defined(CONFIG_MEMCG) && defined(CONFIG_DEBUG_FS)
+/*
+ * Per-memcg max swap priority, set through debugfs. The effective max of a
+ * memcg is the lowest one among the memcg and all its ancestors.
+ */
+struct memcg_swap_prio {
+	struct list_head node;
+	u64 id;
+	short max;
+	struct rcu_head rcu;
+};
+
+static LIST_HEAD(memcg_prio_list);
+static DEFINE_MUTEX(memcg_prio_lock);
+
+static struct memcg_swap_prio *memcg_prio_find(u64 id)
+{
+	struct memcg_swap_prio *r;
+
+	list_for_each_entry_rcu(r, &memcg_prio_list, node,
+				lockdep_is_held(&memcg_prio_lock)) {
+		if (r->id == id)
+			return r;
+	}
+
+	return NULL;
+}
+
+static short memcg_max_swap_prio(struct mem_cgroup *memcg)
+{
+	struct memcg_swap_prio *r;
+	short max = SWAP_PRIO_MAX;
+
+	for (; memcg; memcg = parent_mem_cgroup(memcg)) {
+		r = memcg_prio_find(mem_cgroup_id(memcg));
+		if (r)
+			max = min_t(short, max, READ_ONCE(r->max));
+	}
+
+	return max;
+}
+
+static short folio_max_swap_prio(struct folio *folio)
+{
+	short max = SWAP_PRIO_MAX;
+
+	rcu_read_lock();
+	if (!list_empty(&memcg_prio_list))
+		max = memcg_max_swap_prio(folio_memcg(folio));
+	rcu_read_unlock();
+
+	return max;
+}
+
+static int memcg_prio_show(struct seq_file *m, void *v)
+{
+	struct memcg_swap_prio *r;
+	char *buf;
+
+	buf = kmalloc(PATH_MAX, GFP_KERNEL);
+	if (!buf)
+		return -ENOMEM;
+
+	mutex_lock(&memcg_prio_lock);
+	list_for_each_entry(r, &memcg_prio_list, node) {
+		/* buf is left untouched if the cgroup is gone */
+		strscpy(buf, "[removed]", PATH_MAX);
+		cgroup_path_from_kernfs_id(r->id, buf, PATH_MAX);
+		seq_printf(m, "%llu %s %d\n", r->id, buf, r->max);
+	}
+	mutex_unlock(&memcg_prio_lock);
+	kfree(buf);
+
+	return 0;
+}
+
+static int memcg_prio_check_id(u64 id)
+{
+	struct mem_cgroup *memcg;
+	int ret = 0;
+
+	memcg = mem_cgroup_get_from_id(id);
+	if (!memcg)
+		return -ENOENT;
+	/* An ancestor is returned if the memory controller is off on @id */
+	if (mem_cgroup_id(memcg) != id)
+		ret = -EINVAL;
+	mem_cgroup_put(memcg);
+
+	return ret;
+}
+
+static int memcg_prio_set(u64 id, short max)
+{
+	struct memcg_swap_prio *r;
+	int ret = 0;
+
+	mutex_lock(&memcg_prio_lock);
+	r = memcg_prio_find(id);
+	if (max == SWAP_PRIO_MAX) {
+		if (r) {
+			list_del_rcu(&r->node);
+			kfree_rcu(r, rcu);
+		}
+	} else if (r) {
+		WRITE_ONCE(r->max, max);
+	} else {
+		r = kzalloc_obj(*r);
+		if (r) {
+			r->id = id;
+			r->max = max;
+			list_add_tail_rcu(&r->node, &memcg_prio_list);
+		} else {
+			ret = -ENOMEM;
+		}
+	}
+	mutex_unlock(&memcg_prio_lock);
+
+	return ret;
+}
+
+/* "<memcg_id> <max_prio>" sets the limit, "<memcg_id> max" removes it. */
+static ssize_t memcg_prio_write(struct file *file, const char __user *ubuf,
+				size_t count, loff_t *ppos)
+{
+	char buf[64], *target, *maxs, *rest;
+	short max;
+	u64 id;
+	int ret;
+
+	if (count >= sizeof(buf))
+		return -EINVAL;
+	if (copy_from_user(buf, ubuf, count))
+		return -EFAULT;
+	buf[count] = '\0';
+
+	rest = strim(buf);
+	target = strsep(&rest, " \t");
+	maxs = rest ? strsep(&rest, " \t") : NULL;
+	if (!maxs || !*maxs || (rest && *rest) || kstrtou64(target, 0, &id))
+		return -EINVAL;
+	if (!strcmp(maxs, "max"))
+		max = SWAP_PRIO_MAX;
+	else if (kstrtos16(maxs, 0, &max))
+		return -EINVAL;
+
+	if (max != SWAP_PRIO_MAX) {
+		ret = memcg_prio_check_id(id);
+		if (ret)
+			return ret;
+	}
+
+	ret = memcg_prio_set(id, max);
+
+	return ret ? ret : count;
+}
+DEFINE_SHOW_STORE_ATTRIBUTE(memcg_prio);
+
+static int __init swap_memcg_debugfs_init(void)
+{
+	struct dentry *root = debugfs_create_dir("swap", NULL);
+
+	debugfs_create_file("memcg_prio_max", 0644, root, NULL,
+			    &memcg_prio_fops);
+	return 0;
+}
+late_initcall(swap_memcg_debugfs_init);
+#else
 static inline short folio_max_swap_prio(struct folio *folio)
 {
 	return SWAP_PRIO_MAX;
 }
+#endif /* CONFIG_MEMCG && CONFIG_DEBUG_FS */
 
 /*
  * Fast path try to get swap entries with specified order from current
-- 
2.48.1

