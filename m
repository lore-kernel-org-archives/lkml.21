Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997187;
	b=gQxGPOfCyRfKw5kRDStkKBoUyq2+5y0Vroc3sz4mrj1gxQxvJAGXeq+mKd5J9YqDT+J3
	 AMg0Syfjx7sO1N8NClSnC54d7YnvTvLOQN3/8TLREYIwNp9KTREvFWUbjJku8F1a+LWto
	 EUGgNEWREgAaTTLwmfRMrCJ9K82HNTbwpGeeAXyZvPJj79WJxSM01xYYkQ6G3nGMnBah8
	 2O27tjED6Fcf0kWoO0bZWzyPrKXjJemACbHJ049MBEmbAvK4ZY2dukpkOj6v290RZWsY+
	 EH/z4WM7bQq0JXEmBZIoeOqrRpMArLEjMhQreUFUxXjumMUrHg9gCSXLZopRPLf0G8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PBn6EXJrgwolUYxQwzTJIZoR6sacDreesbW7m5Mz4Po=;
	b=nRr2YE5m9HiXFKWJIfqMBy8gG7ytc7AUsCYd2YX1Ux5mKxj/35wqH2cmqoh1sm+CSGDA
	 /YmiR7FSoL63QN843wcm+9QXr5m1dsdd6547H1OIpFNZlhC4T43zxplMCSP2EF0QfT58p
	 5pQfjgaHjOCg6uQ2B91j55FSUISWpivc55dqCVYdrDpNdty7gaimtx5h7wa2Yvtg4H9eB
	 L8wm3jDakqXLkMEi70IRqgp5AKOG3nAT8dpz/VkmBP22EqMVw1g15pn6qAJA6bWJcPAUq
	 Z4SozQZTmcYlteBNmygqhNcX0EWKzwGpHYpfyBWj0hhSUgTJRiJztctEMl7ZNog1f1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=HRduDa+L;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E7B2606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:39:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E7B2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=HRduDa+L
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8f27d31fc4cso636924b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:39:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997187; x=1798601987; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PBn6EXJrgwolUYxQwzTJIZoR6sacDreesbW7m5Mz4Po=;
        b=HRduDa+LINQgR5o/Ij1UyTXaLiHOQEmJa0cQkg/Sm27WdNhKHsOsu73KBkj7efSzWB
         zW2zPre4S6TM8jXdMTcmvp6Ft2jKMuiVM9GhTi/T/BaaOwEaZepBsOk7KzCkZLnKyFjy
         VFqJrX8Qkpou5iXWBWvsLuBhyddeA4GbUzQ4kn+vMjhM6gLDuuMX9DZDt6HcTmq9dPUB
         aiZthy6LlbkYe8v6v7zXPuUIyFJxtJo6bA9nKRrVg0fwj7Kt99A4swawtYgFYqxoTD/J
         V4kmiUwbrjC747n+5CGx94JrjXfrf3dvOt31TBOCLXMHV79B17j8QqSJIXmSqN4cgqqv
         PJ8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997187; x=1798601987;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PBn6EXJrgwolUYxQwzTJIZoR6sacDreesbW7m5Mz4Po=;
        b=yUDD2DrPG2Ma5VOQfI0l/h4lnutmRN9Evf9ZsI3LlD8+Yr26cO9bJiG3KSdLfAdnNK
         AV++c+iNqRncU9B2KFyHAWqt5ARF6ieEOpa2ckW8l5KSMHOrIx2M+XvpfunVxvCTAQUj
         UxuW3OBcG9ZbdSjwZf+v7C52TvreivgR3d0R8xQcs8jJNsO3IGaY4ghejhXKscXjsvMl
         tJZVpm5JfVKvri9Uh+DeZiGfL2SlrvWlLe6LFPcxmBeJtLu3hJIYtoCRsU0FPJzvWc52
         c3fWektLt/k9Dx3dht59VrHQO03AfnwTs/NsZhlpv/eRu4+MK4OYb12IeYZAkmLBS1Hv
         vmXw==
X-Forwarded-Encrypted: i=1; AL+hErEmEKZk59slyxqIKmMaRy2E5RpaeNLlIfDF8QBACaYjl8DMWoO6C//aa/P3ZnvodSPCx09jZ6TL0HIab7Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHL0Zd7hw5GMYpt/UlStpr0RyUhJS9/4UyJt+KxrIo6qFL9jjOJ
	z2yltxXMatnIApg4zwtjCjYpTJnaVa3t4FNR0HF70U4ZsKb/9p7OZBac1vCHbTEqbEc=
X-Gm-Gg: AZFdTZf0Y/cFkuxdW2sHZx6pP4qZOEZuv9h/05BPVri1L32bwCQNO43Fl7YyyHxlovg
	5ZVeGukJCMwVXaXBn3jHVvMe/YwaZCOZX6iQBTbzk6Wu91SkVsgL7ptZzby6X3lRDG4kR+cvnA9
	0JhRvClBz2sc6bbN+NmuEjQqRaojoBTzY0kYlspt8okI2L5wkw4M0QwOLMAW5V/Lv6m9YYsnnt8
	BJqZHZwcMQthe6hZlJtYOgfoIyCra0hnnJk+krlwkPa4egm7ioO+sPBziFY+EBc0jzOJxZPJlIU
	eciWwT3h4Gt+4eXW3fCqN6TLTxBq+QnOq++lf1npdqWYGr9CaKOcv69slJNnIrsgsFhwnJW0rdU
	/ErL4kdaJgbbO4mHJfN/v+UqhXzu7hux59PPtACyrGKCRfp0dH1wjdmohTGzGnNJzrqhkwL6U50
	3V69aw95n6umGM7PMc5bU7AHZI7ohzueemSOD+iNEF6EIps9As00ohri6V/fx8eqfxYNMzA6bab
	ShQXtE83b6N7RCNNNZ0yfJtQvP+U9x3y8xHOVQsYLGkmS+gGgnBTHmh8sc5Q+ORGobezUk/DjcB
	s9VAWUspgNmaGss9xM36DapHMSafTtj169ohHtMb0iB8oBjmmex17m98U0p2HieMHtIfwX42MIu
	J60Mp9ACg0EqW
X-Received: by 2002:a05:6a00:178b:b0:8e1:af82:d3b3 with SMTP id d2e1a72fcca58-8f274dca1b5mr3987804b3a.23.1797997186545;
        Tue, 22 Dec 2026 19:39:46 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.39.38
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:39:46 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: tony.luck@intel.com,
	reinette.chatre@intel.com,
	ben.horgan@arm.com,
	james.morse@arm.com
Cc: Dave.Martin@arm.com,
	babu.moger@amd.com,
	fustini@kernel.org,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	fenghuay@nvidia.com,
	shuah@kernel.org,
	skhan@linuxfoundation.org,
	corbet@lwn.net,
	rdunlap@infradead.org,
	brendan.higgins@linux.dev,
	david@davidgow.net,
	raemoar63@gmail.com,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	kunit-dev@googlegroups.com,
	linux-doc@vger.kernel.org
Subject: [RFC PATCH v2 01/25] resctrl: Prepare CLOSID selection for policy groups
Date: Wed, 23 Dec 2026 11:38:56 +0800
Message-Id: <20261223033920.69380-2-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261223033920.69380-1-cuiyunhui@bytedance.com>
References: <20261223033920.69380-1-cuiyunhui@bytedance.com>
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

Policy groups can use request IDs beyond the ordinary CLOSID range. On
systems where RMIDs depend on CLOSID, selection must account for dirty
RMIDs across the wider range before those IDs can be used.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 fs/resctrl/internal.h |  2 +-
 fs/resctrl/monitor.c  | 28 ++++++++++++++++++++--------
 fs/resctrl/rdtgroup.c |  2 +-
 3 files changed, 22 insertions(+), 10 deletions(-)

diff --git a/fs/resctrl/internal.h b/fs/resctrl/internal.h
index e62a277de..3228fabd9 100644
--- a/fs/resctrl/internal.h
+++ b/fs/resctrl/internal.h
@@ -417,7 +417,7 @@ bool closid_allocated(unsigned int closid);
 
 bool closid_alloc_fixed(u32 closid);
 
-int resctrl_find_cleanest_closid(void);
+int resctrl_find_cleanest_closid(u32 first, u32 limit);
 
 void *rdt_kn_parent_priv(struct kernfs_node *kn);
 
diff --git a/fs/resctrl/monitor.c b/fs/resctrl/monitor.c
index b9336464c..6cd5303ac 100644
--- a/fs/resctrl/monitor.c
+++ b/fs/resctrl/monitor.c
@@ -232,6 +232,8 @@ static struct rmid_entry *resctrl_find_free_rmid(u32 closid)
  * resctrl_find_cleanest_closid() - Find a CLOSID where all the associated
  *                                  RMID are clean, or the CLOSID that has
  *                                  the most clean RMID.
+ * @first: First CLOSID to consider, wrapping around to zero.
+ * @limit: Exclusive CLOSID limit for this allocation.
  *
  * MPAM's equivalent of RMID are per-CLOSID, meaning a freshly allocated CLOSID
  * may not be able to allocate clean RMID. To avoid this the allocator will
@@ -242,31 +244,32 @@ static struct rmid_entry *resctrl_find_free_rmid(u32 closid)
  *
  * Return: Free CLOSID on success, < 0 on failure.
  */
-int resctrl_find_cleanest_closid(void)
+int resctrl_find_cleanest_closid(u32 first, u32 limit)
 {
 	u32 cleanest_closid = ~0;
-	int i = 0;
+	u32 i;
 
 	lockdep_assert_held(&rdtgroup_mutex);
 
 	if (!IS_ENABLED(CONFIG_RESCTRL_RMID_DEPENDS_ON_CLOSID))
 		return -EIO;
 
-	for (i = 0; i < closids_supported(); i++) {
+	for (i = 0; i < limit; i++) {
+		u32 closid = (first + i) % limit;
 		int num_dirty;
 
-		if (closid_allocated(i))
+		if (closid_allocated(closid))
 			continue;
 
-		num_dirty = closid_num_dirty_rmid[i];
+		num_dirty = closid_num_dirty_rmid[closid];
 		if (num_dirty == 0)
-			return i;
+			return closid;
 
 		if (cleanest_closid == ~0)
-			cleanest_closid = i;
+			cleanest_closid = closid;
 
 		if (num_dirty < closid_num_dirty_rmid[cleanest_closid])
-			cleanest_closid = i;
+			cleanest_closid = closid;
 	}
 
 	if (cleanest_closid == ~0)
@@ -1876,8 +1879,17 @@ static int closid_num_dirty_rmid_alloc(struct rdt_resource *r)
 {
 	if (IS_ENABLED(CONFIG_RESCTRL_RMID_DEPENDS_ON_CLOSID)) {
 		u32 num_closid = resctrl_arch_get_num_closid(r);
+		u32 idx_limit, last_closid, last_rmid;
 		u32 *tmp;
 
+		/* Include request IDs that can have RMIDs in a policy mount. */
+		idx_limit = resctrl_arch_system_num_rmid_idx();
+		if (idx_limit) {
+			resctrl_arch_rmid_idx_decode(idx_limit - 1, &last_closid,
+						     &last_rmid);
+			num_closid = max(num_closid, last_closid + 1);
+		}
+
 		/* For ARM memory ordering access to closid_num_dirty_rmid */
 		mutex_lock(&rdtgroup_mutex);
 
diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index c56cc1507..ca8828fe5 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -192,7 +192,7 @@ static int closid_alloc(void)
 
 	if (IS_ENABLED(CONFIG_RESCTRL_RMID_DEPENDS_ON_CLOSID) &&
 	    resctrl_is_mon_event_enabled(QOS_L3_OCCUP_EVENT_ID)) {
-		cleanest_closid = resctrl_find_cleanest_closid();
+		cleanest_closid = resctrl_find_cleanest_closid(0, closid_free_map_len);
 		if (cleanest_closid < 0)
 			return cleanest_closid;
 		closid = cleanest_closid;
-- 
2.39.2 (Apple Git-143)

