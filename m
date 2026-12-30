Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798614239;
	b=zOyIVV3AnUxHaOXEsFhUSRIdx2brLkjlGoKJWcwmF7ve/vlSC1Vjuu1HQGzMNDCtmq0i
	 PdzEt6ZyYn2WFhqg/yG0/jJhqrlbKqTiTJqlX3v95VjJ8XxazMhhzLc6J3l3ulhzAEaXu
	 km9MNWYKXNlAQWvkpjfmi3Uue724nxyHbLp3uhBXc2V7SQo9gCQAJqCRJMRUoT6enA/4c
	 QiP+yWBXm+subyICGyl6aeENu5s26bFSoRRakm8FBo6XzsMf39yq+w3wguZam/nrFYIKR
	 oeSzsbSp3h0elLDA37tXUIt61VDwhdbupzjriDAUFtpfutaNBSbg3x2OcCZUxeCDONQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798614239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zdijX7//eLk21gy8bnqw2DylnCXNBA0KstnW8mAi0fE=;
	b=RCEjqzEJXpPl4o08JnvEEIcjt9FPEnBlZISPWQS99VKM7U87heiR1SJfHV9WxgqVs4/7
	 aURQ3sGkPULdOujO4aOiHHiq4mYDGfwrfFKBrKmlqc2e7steQ3MqrZIJG9V9qtsEtyFC5
	 1hPER8ghWwFNmaLLzeLWs2oZyz344TDZKUIQkA9VYvgJN9C+6cRbvR/rKsmcrztmGVVBh
	 sw1qzdUQUVpmf/1+wDo1nnxq4xXy6p1qnbpSwqLIHkWw84rAQQPYp9tJx634Zch9Nb87o
	 n83Fl664uvp7ft8FmrE7R8d0nkEkPjJ+6TUbRSVLpqA7iS6OBdAYtpFuuWIham0gMXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=GyfeADBo;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1391606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 07:03:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1391606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=GyfeADBo
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdab617ee9so3604925e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 23:03:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798614237; x=1799219037; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zdijX7//eLk21gy8bnqw2DylnCXNBA0KstnW8mAi0fE=;
        b=GyfeADBoiHDUQiVBR6gjAW5AMAs3lXr8g5XAbtvV8aDvKa7dnDs33qYJbh5D0urJSr
         0IFL0UyTmfg8iwBOLYGcDOuhznfnNTb4wD5tcyDpxJCgfRQUrVJXp6gbwUKtSnq5GmJq
         v1wuPRUOch8MXTx7ROGig5XJLSc91CqroyOx14zvmMjYY0ucYhnmawLLchPAegmywAuS
         KhfMiOtZxlOUKHPZg02aa6i5nKthIllw2kv0u/wNLeoLX6WvAsHJO5d9SgRD4mjAUOW+
         UIcJL9JDOzSPDa+rD+2nZjaGhWdtpmktGe6gMeIYd50bQFWe76eSSasgktq2PiGNQzUw
         919Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798614237; x=1799219037;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zdijX7//eLk21gy8bnqw2DylnCXNBA0KstnW8mAi0fE=;
        b=nkeMUS2E8oOz0wuQv6RJdlQ2pUMBg2QnI+MLVopMwl8b9YFPavgWlGf8CZdYNy3pJR
         THs4mMyb7SPeVPby5d1PH0787+mDbhH3sAjXZ2VtT22mcEik1wadxhhpI+HliWR3CKVh
         MP47Q1cAC0h3i1Np7fk5RIkDzb79Evp4tma1DZX+2FlIGYP0HTbzcqHaZw24OPNbLABT
         fIaG7Dp9x862fhxMZCvJVkPVJY5O4eiQqwfJpDuNvDzUjGGxVp0jkbpOf2Kn+5oQVrGS
         GYpTxBR5v3ge/JwgwWmzeCQ9EeQu8e7yLD3SYQvspZ3NOx214TdbhrNwRuxUNvX4a87q
         WhNQ==
X-Forwarded-Encrypted: i=1; AL+hErFD5hYeMylTtkaV4v2LIFwxUnr+DX7FoMNT5GrCiD18vNi35VNadHZFbFcZMlA1ITJw+ANj7nFgC9SSlkg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLH2N3iAkMbs3MqEwQ0k0qII66cLWm/6taEoMsa5c0V4jt6Qot
	liv48rp1B0hmyEL2aNCcSmCF433NHmoUqDd51YYLnTdcRFCR4AwRJk9YIKR+rZr3HIo=
X-Gm-Gg: AZFdTZcH5Fgf+3brzR60pYk5rzTZo+jNv5wLNu5FG6gOEdqWQ138N0GSlZGUH+0xMsl
	UdGMidtrH5r9I5HNsffhtTa+hq4WHVN1PkAZAomKAYBZLReqCLaVmQZe7GYcHI6S1H97otY4CJ0
	NZdbvrQfN+lzAALfVJ+ubnUewmfr0VUIEJWhb3ur/VBvOMPtKQT/oLahhyUigWJwuA+ALU2xdhH
	CAOzNeSROFNoQynEB9eJY7FADd7s1skwoJX2Ddtowz6RcSVkaE2LL/tagGVIsu3qKoNr70uaO+H
	163OQAKJ8BWX65M7vsoiiIT9l2Qf48YhK7UalUK95CDnRgyUfAP6QVJ+2bI0iJne+E7F1H8uB04
	UbNzp4mvJGeZe7xyZE610WhqTGrtrE+H75L5UQnOpsj+8UmmiXTHoMXgIUr7ByNIbFA66JVxwdf
	frQbkIS6+IsJliPimXcKpMHQmznCfibaaJAqt30eTcdcvu/Y44Zv4Gesxz92BmllkUmrYDyH1Sa
	LREbAGxucnJnSpK94hEEFlh9mWpGIQpXbYeAkPYnGShbuNJWvNwgsI9kNW1ndA99Cm3JhZgwT0q
	uafC0aoPkeEBrDPT5ih7RtNq9vdkXB09U3g+9Uu81cno54B/1AcBHJ9ZLaopuDI6
X-Received: by 2002:a05:600c:8b74:b0:4bc:3a46:f6fc with SMTP id 5b1f17b1804b1-4bdcf88d743mr381111565e9.1.1798614237171;
        Tue, 29 Dec 2026 23:03:57 -0800 (PST)
Received: from localhost.localdomain ([202.127.77.110])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcaa9cb2bfsm10585847a91.3.2026.12.29.23.03.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 23:03:56 -0800 (PST)
From: Heming Zhao <heming.zhao@suse.com>
To: joseph.qi@linux.alibaba.com,
	mark@fasheh.com,
	jlbec@evilplan.org
Cc: Heming Zhao <heming.zhao@suse.com>,
	ocfs2-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	syzbot+9920ce8b8f9a33afffaa@syzkaller.appspotmail.com
Subject: [PATCH v2] ocfs2/cluster: free default configfs groups on release
Date: Wed, 30 Dec 2026 15:03:45 +0800
Message-ID: <20261230070347.10241-1-heming.zhao@suse.com>
X-Mailer: git-send-email 2.55.0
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

When a cluster directory is created in configfs,
o2nm_cluster_group_make_group() dynamically allocates both a struct
o2nm_node_group and a struct o2hb_heartbeat_group (via o2hb_alloc_hb_set())
and attaches them as default subgroups of cluster->cl_group. When the
cluster directory is removed, or when configfs_mkdir() unwinds after
link_group(), o2nm_cluster_group_drop_item() calls
configfs_remove_default_groups() to drop the default groups' references.
However, neither o2hb_heartbeat_group_type nor o2nm_node_group_type defines
ct_item_ops with a release callback, so config_item_cleanup() clears
ci_name and returns without freeing either object. As a result, both
allocations are leaked on cluster teardown, triggering kmemleak reports of
unreferenced objects allocated in o2hb_alloc_hb_set() via
o2nm_cluster_group_make_group().

To fix this, Add release callbacks for o2hb_heartbeat_group_type and
o2nm_node_group_type, so both default groups are freed when their
config_item reference count drops to zero. Also initialise the node
group before linking it as a default group, so the item is fully set
up before it becomes reachable.

Fixes: a7f6a5fb4bde ("[PATCH] OCFS2: The Second Oracle Cluster Filesystem")
Assisted-by: Gemini
Reported-by: syzbot+9920ce8b8f9a33afffaa@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=9920ce8b8f9a33afffaa
Signed-off-by: Heming Zhao <heming.zhao@suse.com>
---
This patch was generated by syzbot[1], I reviewed the code.

[1]:
- https://lore.kernel.org/syzbot/d76fc987-f751-46ef-93fb-3ee761b31f25@mail.kernel.org/T/#u
- https://lore.kernel.org/ocfs2-devel/6b33be7c.00b9346b.be1cf.0768.GAE@google.com/T/#u

v1->v2: revise the commit log to remove redundant content.
---
 fs/ocfs2/cluster/heartbeat.c   | 10 ++++++++++
 fs/ocfs2/cluster/nodemanager.c | 18 ++++++++++++++----
 2 files changed, 24 insertions(+), 4 deletions(-)

diff --git a/fs/ocfs2/cluster/heartbeat.c b/fs/ocfs2/cluster/heartbeat.c
index 77e3dec0609b..0fbc2a17dbbc 100644
--- a/fs/ocfs2/cluster/heartbeat.c
+++ b/fs/ocfs2/cluster/heartbeat.c
@@ -2374,7 +2374,17 @@ static const struct configfs_group_operations o2hb_heartbeat_group_group_ops = {
 	.drop_item	= o2hb_heartbeat_group_drop_item,
 };
 
+static void o2hb_heartbeat_group_release(struct config_item *item)
+{
+	o2hb_free_hb_set(to_config_group(item));
+}
+
+static const struct configfs_item_operations o2hb_heartbeat_group_item_ops = {
+	.release	= o2hb_heartbeat_group_release,
+};
+
 static const struct config_item_type o2hb_heartbeat_group_type = {
+	.ct_item_ops	= &o2hb_heartbeat_group_item_ops,
 	.ct_group_ops	= &o2hb_heartbeat_group_group_ops,
 	.ct_attrs	= o2hb_heartbeat_group_attrs,
 	.ct_owner	= THIS_MODULE,
diff --git a/fs/ocfs2/cluster/nodemanager.c b/fs/ocfs2/cluster/nodemanager.c
index 91f8fcc6193f..0389966a634e 100644
--- a/fs/ocfs2/cluster/nodemanager.c
+++ b/fs/ocfs2/cluster/nodemanager.c
@@ -419,14 +419,12 @@ struct o2nm_node_group {
 	/* some stuff? */
 };
 
-#if 0
 static struct o2nm_node_group *to_o2nm_node_group(struct config_group *group)
 {
 	return group ?
 		container_of(group, struct o2nm_node_group, ns_group)
 		: NULL;
 }
-#endif
 
 static ssize_t o2nm_cluster_attr_write(const char *page, ssize_t count,
                                        unsigned int *val)
@@ -652,7 +650,19 @@ static const struct configfs_group_operations o2nm_node_group_group_ops = {
 	.drop_item	= o2nm_node_group_drop_item,
 };
 
+static void o2nm_node_group_release(struct config_item *item)
+{
+	struct o2nm_node_group *ns = to_o2nm_node_group(to_config_group(item));
+
+	kfree(ns);
+}
+
+static const struct configfs_item_operations o2nm_node_group_item_ops = {
+	.release	= o2nm_node_group_release,
+};
+
 static const struct config_item_type o2nm_node_group_type = {
+	.ct_item_ops	= &o2nm_node_group_item_ops,
 	.ct_group_ops	= &o2nm_node_group_group_ops,
 	.ct_owner	= THIS_MODULE,
 };
@@ -712,10 +722,10 @@ static struct config_group *o2nm_cluster_group_make_group(struct config_group *g
 
 	config_group_init_type_name(&cluster->cl_group, name,
 				    &o2nm_cluster_type);
-	configfs_add_default_group(&ns->ns_group, &cluster->cl_group);
-
 	config_group_init_type_name(&ns->ns_group, "node",
 				    &o2nm_node_group_type);
+
+	configfs_add_default_group(&ns->ns_group, &cluster->cl_group);
 	configfs_add_default_group(o2hb_group, &cluster->cl_group);
 
 	rwlock_init(&cluster->cl_nodes_lock);
-- 
2.55.0

