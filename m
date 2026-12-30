Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798602785;
	b=EOHoHpah++JU7CieEIG4jBNfu9aUn8O2zZv0q0tKBDnZMhlREg63k/dpUAX/VhGy/Mql
	 8Bqy9rfHw1ndjnSHWuRYOTEJm0oYcZkaVAjrmk6iNM4NraXHdLuGoPIVAc9yFfh1Z6XCr
	 OljYlMm9lthqJ4RltGXiD/7zdX8bv3vuM1Mcl5ZT2ikJKoTRyO2bJqxrdTP7sb94XbAkr
	 tNOPSWUbvrOv+avaOXhCZY8dfrz/tMdpQK5W8QvMUj2a4oxGWeWMZe2HU4tfg700T7gq1
	 lbKZOHsbflVMAZbT5bGMZ3pVJqBl4fZiM0t07JgC02XtV1s30ZPHAgsaFi6c7O8SsIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798602785;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+XDeQsYHVdro+8paapFSoECuut3GPUiqXVA3qTRytfc=;
	b=0bM8V32ofE3t3S/Vr0Om9BWYEqUk4ZKviQxK5Ead1pOSyw1v29fvpLceAJbqkRnaqG2w
	 KyBNdw2hRv1TpWGOImGuUeMp9wbrIuf3pX2KzMFMg1GpZUAqRhN04JiyoSfhJW78dmoSf
	 rbbIdcc+2rDLRdwLaEp3W55Gx5DK3AykZkjn6m/B2ee/1wtWXAQMiP82uikd3cTJq9Naj
	 zTwiprFqpkuyOVlB1g2Bo9xCicfdeA/+AMscg/U6XS1ZhRreS4F3/u0OhEG0+6CfRt+Dt
	 7oUa1f4r1aLw81h/vwb2bqzKlsHoO/RHkSmx0K03zwgwnbh/6jTx1HepCHxWk39xh3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=a1wEc5CL;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84E99606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 03:53:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84E99606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=a1wEc5CL
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bf39370c4cso1679155e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 19:53:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798602783; x=1799207583; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+XDeQsYHVdro+8paapFSoECuut3GPUiqXVA3qTRytfc=;
        b=a1wEc5CLz/y9x5M1wr+tV6AEFy8aOk7m8ta+34afKI0Pc1j2TS2+9t7HoC/SJ75K7I
         YPslpQmh7spYBj4XevrKlDJ70n2ZHWF6sVsbCyRvmCrwGXNVYU31pv4JvBNAVr33UKzW
         fPH/UPM178uXSvvazwBjLDBbd7vwsXMf5miHyAn1OK3kKalx+6hKaYfD12qMmMAB3Cnx
         LF+QBGaOXqSwbWoZe/I+18eQufxhOIVh7QLTpaCzlWiD3bKbW+qLVSH7xOBAiCBd7FEn
         IJz9Jq2rrOY3rUECfxJ2N+qE0QrM6e+iPUg7C1ikvclH7YWrE7c0iPEXkRVcW2X0wab/
         H0UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798602783; x=1799207583;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+XDeQsYHVdro+8paapFSoECuut3GPUiqXVA3qTRytfc=;
        b=Jxbam7apC3TM/Rv1WIDKLgIDYHOvGF+X/ugVcP/xuj0s2TeXES/EaotfSigxMZuByB
         g7AaR6El2s4V6Fr8U3zA/MVhHnLHnv8JtB7Wl5hfHlX08KVvwKNfttlT8ArTAuI9G7ov
         qonZGzO/ecQIn4eyOXdm+c8KHhyunedl9jN8H41eYBi8J2MUXABYk1XJUhCCTwLaHmtx
         uW4YiOdXOdvOL3mNVJjHz528ABBhNACuvLMen7PYt+HKfvv4GKMM4PBParq9+OlB8fS4
         uXCsMBqOjPW1WuRGxKJ3t45zgglMpAX5gOF7iHBpPtAubWrZQSfX943Jt8NUHIfxUX33
         ej7w==
X-Forwarded-Encrypted: i=1; AL+hErFZmSU1FH8KuFDN5VKDzqmq5yzSg+uxxjfOs30HNQGW6Saqs5kVs/ZjXlbYrhnZS+qN3nmHYLc7FD2cYOI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGodljZrMbAt8FdZfAEk26rx58NTtZP7hHWIf7PE1jw4UDZSUfS
	FOuiKce8MPjeBZxaJ4vBP1zHM9ncg9SuFNvoovUGbEzKsIdCxSV7ctWcEgD0Ul7YMRc=
X-Gm-Gg: AZFdTZe+gJzMg3Pf93tStZCNoM8FoGbDxrhLZtQtS/Ei+l6WNZmsdyOj+QFiIbb+C67
	Ze7BkyC3RDU9R7BUYLAZ6bQIW9Vs8CcjqYvsBg9r6qPSY29MWSO5FtCBDcjw7Vrlpr36r3ATE/1
	/4oGf/G7ajCMVEsi2Vrt+VBTPfFdTGvudSWMOFc80knMdMTQ61MpW+dndvjurluppykNwB/cb1J
	LhdvSuyeg2phEofLv+THu8lTeostbz0vnoahskcA9FTFQtQc/k+KZ0b+wIYdC20Z9zaWHqJCCYO
	sUeN2YqBQpVkeI2oYleUc3cP8ZWNndHLVsrGpDQ5E1vy7SVk+HGN+pY8urYk8vlTfGGUzrL4r08
	bvqMrPyzQbwZqOof1t5Aju4Ka7HdnqVKhqdzAwwYmvskXEIjE8A9+W01HSpR77vcL6JjoQ02byR
	mgOB+dH2wWxrBYFnwl2FBLVY4cNlfNiizxOXfS1BwTofGeSb85VNU/VlLrez1EiasT8tdMM0Sk/
	oEaIb5L7rMzFjXzJw5eyfyzHhbadfcTVDsDaYR2IuCYhlGQ0EEIYLUqdqAOAebwyy/O1wO+vQx8
	g3L0kK/7fnyaL5t03deIqVNPDIbYqGzSw06Yu6tr7vb9D9fUO1hHVVF99kEm/HPC
X-Received: by 2002:a05:600c:2188:b0:4bb:b884:7ec6 with SMTP id 5b1f17b1804b1-4bdcf80d573mr291787995e9.0.1798602782887;
        Tue, 29 Dec 2026 19:53:02 -0800 (PST)
Received: from localhost.localdomain ([202.127.77.110])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7b6f4b66esm114113005ad.7.2026.12.29.19.52.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 19:53:01 -0800 (PST)
From: Heming Zhao <heming.zhao@suse.com>
To: joseph.qi@linux.alibaba.com,
	mark@fasheh.com,
	jlbec@evilplan.org
Cc: Heming Zhao <heming.zhao@suse.com>,
	ocfs2-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	syzbot+9920ce8b8f9a33afffaa@syzkaller.appspotmail.com
Subject: [PATCH] ocfs2/cluster: free default configfs groups on release
Date: Wed, 30 Dec 2026 11:52:43 +0800
Message-ID: <20261230035246.8183-1-heming.zhao@suse.com>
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

Add static const struct configfs_item_operations tables with release
callbacks to both default group types. In fs/ocfs2/cluster/heartbeat.c,
define o2hb_heartbeat_group_release() calling the existing
o2hb_free_hb_set() helper and assign it via
o2hb_heartbeat_group_type.ct_item_ops. In fs/ocfs2/cluster/nodemanager.c,
re-enable to_o2nm_node_group() by removing its #if 0 guard, define
o2nm_node_group_release() to kfree() the struct o2nm_node_group, and assign
it via o2nm_node_group_type.ct_item_ops. Also initialize ns->ns_group with
config_group_init_type_name() before calling configfs_add_default_group()
in o2nm_cluster_group_make_group().

Freeing each default group from its own release callback rather than from
o2nm_cluster_release() ensures each allocation is freed only once its own
config_item reference count drops to zero, avoiding premature frees if
another reference outlives the parent cluster. o2hb_free_hb_set() remains
unchanged because o2nm_cluster_group_make_group() still calls it on its
pre-registration allocation failure path.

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

