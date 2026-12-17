Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550366;
	b=ynX1SdAIo7IX+38+V12ojGvQ3uChCbmpSkAdqV7ca+yeFb1+J2WgzbxTboqOv85WxyWx
	 G08adT2f7dHVTwaVf0zrMokpjYA+IT0D3IZJuefZAVG7hkKZ/qzCUzu8ZZkvSOsFLvrZM
	 465sqzg06SA3MxG5o7VEYnVt38xK7UVig4Ei3M2eudSafn4kKx2M+Oj/Efb0poNrDaz/9
	 q1QRSqT8unEYH1QuAGpa7bRZgHK43zCXZD+6c7eySq7d0Zw+zghnCdbgCx615ozGtIBjo
	 fRuDrgUfc4sPznA35muixGyVl3QlbnVK2IQwY/nwTqPhgAuXI6/hEZzIIydKJU+3OVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=GZAgrKfBypvLCDpg82l4rodAJn+icUSZJxLcQETwA3A=;
	b=4XrvvrAqTVT/j0ImF59Wkk/PnJtnwqsDTEKN0EAG3j8zQDvtNg0YEAioQuOOWfLNnWNV
	 UhNRSSjLmkc8ZXRMP+LN7BGk9b/6BSZIOm9EXBc7W+iDFSN1H/BfXoWSYuHAdpZrxhXLj
	 QOTUENmDQ/bqBBt1b6u5owSCam17dNzgnUoQoqsbhyZPj7rpl8PopppYv+bTO5nO9B85t
	 AgR9JIQAuuu4od+jHKmogpbXv8FBa6CRqIrbHQiGuGu5H67ycH/Ajc2xGFVNRXWSRO3Jk
	 Yj2LUdAa8+Q6wKD8fKQJEMqH+LYir8DpHwU6oItaIDBkQCG11fCPjiM5UTtD+mjAMVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DiuQJ9lm;
	arc=none smtp.remote-ip=209.85.161.71
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 302F060A5BD3
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:32:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 302F060A5BD3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DiuQJ9lm
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-71f0c240aeeso1020268eaf.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:32:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797550365; x=1798155165; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GZAgrKfBypvLCDpg82l4rodAJn+icUSZJxLcQETwA3A=;
        b=DiuQJ9lmNd8csb1qBkqGGnW0rnOEvA+zcSdu7/59nOCXQ5jvBZrfLFupPzBI5klRhA
         9mv+Os0wX8awl3F3dBR6hzDeUxtQ7+5FM1ZCLmtqVXyUTiUGE2ZTxKH2SYrosnjUC1C9
         q+LSVvy7hBXSu54Z27dTs4QirJX1vQTobnc0Ua9E2lU0+bq5yYqR7/kneyhKkDgIT59n
         Qk1GoKNiOvmR+Sqgs1wERBG8eDplWOVSb87KznMiDUPU9BOauGD4i+6Z9vbB0WZZgokJ
         qJSak4DOeiJ+AcqHKO/e/prktTrih8B3tSsUUMtfNrgL9lYvIErQQT32UTQ7Enrl5VaP
         UYhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550365; x=1798155165;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GZAgrKfBypvLCDpg82l4rodAJn+icUSZJxLcQETwA3A=;
        b=lCpKXsqKT1F2S2XFj8ASFHqIdixRGqii6Bc+M0k52lY2QX347KzjHJNsUdx2ZZ0b+d
         gbl4wSRY5Ots7otYJ97mbeq4XYG/enYNBvoz7cbSQV8PinIJXQdixZJRdo/JdGNRpEDO
         H5zZEwzY3EjJHcseFnuhwt6LXH270WzhEoTJSZS+4wZoc35WLI59zl5NAiWaDXvC4xhB
         UOtRXBsG/8c1R9jK73r6rKw3A1Bp4qIk5ZlA2AAyFKhB1r5JAmgHeQvZzigMMuvZFcHe
         kAvcL7kE3UyBMKQ54vDRBqUq1ewB9hXHEzgQGlxlJQuVEC+yTZHl6E1t6hInhSOVHnEJ
         0t2A==
X-Forwarded-Encrypted: i=1; AL+hErEOG/4XxKiGMj9AuupTI1ritoEjaLx28cTVBuBV29anonm8xBVXSVucl1NVYsgcctVdxxbtaCFLdzHkRSw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFywkCv2veZjBYimqYFUD/mb1hyHjAD42o23GLT/XkVIBoyzPPp
	wvm54nEjT00Lf5ZYlE/Sjrf5z/2QZw67Tb6ykRlOxNly4kiDwPQStW5XVzdt8WQ9fLvHEUbx/YL
	MLzit/z1Xag==
X-Received: from iocou11-n2.prod.google.com ([2002:a05:6602:c30b:20b0:9ea:5700:bc42])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:612:b0:71c:2189:a83
 with SMTP id 006d021491bc7-725d7e5800cmr2558452eaf.31.1797550364882; Thu, 17
 Dec 2026 15:32:44 -0800 (PST)
Date: Thu, 17 Dec 2026 15:31:48 -0800
In-Reply-To: <cover.1797549893.git.bgardon@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1797549893.git.bgardon@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <4787219a9d77118d9d1d612efd9a1bd59e36bd22.1797549893.git.bgardon@google.com>
Subject: [PATCH bpf-next v6 19/36] bpf, preload: add generic bpffs map-preload
 registration API
From: Ben Gardon <bgardon@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Tejun Heo <tj@kernel.org>, Lian Wang <lianux.mm@gmail.com>
Cc: JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, David Rientjes <rientjes@google.com>, 
	Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, Chris Down <chris@chrisdown.name>, 
	Peter Zijlstra <peterz@infradead.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	Ingo Molnar <mingo@redhat.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, 
	linux-mm@kvack.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ben Gardon <bgardon@google.com>
Content-Type: text/plain; charset="UTF-8"

Add a generic list-based registration API so preloaded BPF policies can
pin configuration and observability maps into init_user_ns bpffs when
mounted.

Signed-off-by: Ben Gardon <bgardon@google.com>
---
v5 -> v6:
- New patch adding a generic list-based registration API so preloaded
  BPF policies can pin maps into init_user_ns bpffs.
---
 kernel/bpf/inode.c               | 91 +++++++++++++++++++++++++++++++-
 kernel/bpf/preload/bpf_preload.h | 34 ++++++++++++
 2 files changed, 123 insertions(+), 2 deletions(-)

diff --git a/kernel/bpf/inode.c b/kernel/bpf/inode.c
index 42292b699070..90e282951a00 100644
--- a/kernel/bpf/inode.c
+++ b/kernel/bpf/inode.c
@@ -493,6 +493,21 @@ static int bpf_iter_link_pin_kernel(struct dentry *parent,
 	return ret;
 }
 
+static int bpf_pin_map_in_bpffs(struct dentry *parent,
+			      const char *name, struct bpf_map *map)
+{
+	umode_t mode = S_IFREG | S_IRUSR | S_IWUSR;
+	struct dentry *dentry;
+	int ret;
+
+	dentry = simple_start_creating(parent, name);
+	if (IS_ERR(dentry))
+		return PTR_ERR(dentry);
+	ret = bpf_mkmap(dentry, mode, map);
+	simple_done_creating(dentry);
+	return ret;
+}
+
 static int bpf_obj_do_pin(int path_fd, const char __user *pathname, void *raw,
 			  enum bpf_type type)
 {
@@ -1126,6 +1141,42 @@ static int bpf_parse_param(struct fs_context *fc, struct fs_parameter *param)
 struct bpf_preload_ops *bpf_preload_ops;
 EXPORT_SYMBOL_GPL(bpf_preload_ops);
 
+static LIST_HEAD(bpf_preload_map_providers);
+static DEFINE_MUTEX(bpf_preload_lock);
+static DEFINE_MUTEX(bpf_preload_maps_lock);
+
+/**
+ * bpf_preload_maps_register - Register a provider of preloaded bpffs maps
+ * @ops: provider descriptor; must stay alive until unregistered
+ *
+ * Registers @ops so subsequent init_user_ns bpffs mounts pin the maps returned
+ * by @ops->preload(). May sleep; must not be called from @ops->preload().
+ */
+void bpf_preload_maps_register(struct bpf_preload_map_ops *ops)
+{
+	mutex_lock(&bpf_preload_maps_lock);
+	list_add_tail(&ops->list, &bpf_preload_map_providers);
+	mutex_unlock(&bpf_preload_maps_lock);
+}
+EXPORT_SYMBOL_GPL(bpf_preload_maps_register);
+
+/**
+ * bpf_preload_maps_unregister - Unregister a preloaded bpffs map provider
+ * @ops: previously registered provider descriptor
+ *
+ * Prevents future init_user_ns bpffs mounts from invoking @ops->preload() and
+ * waits for any in-flight mount using @ops to finish. Existing pinned dentries
+ * are left intact. May sleep; must not be called from @ops->preload() or under
+ * a lock acquired by @ops->preload().
+ */
+void bpf_preload_maps_unregister(struct bpf_preload_map_ops *ops)
+{
+	mutex_lock(&bpf_preload_maps_lock);
+	list_del_init(&ops->list);
+	mutex_unlock(&bpf_preload_maps_lock);
+}
+EXPORT_SYMBOL_GPL(bpf_preload_maps_unregister);
+
 static bool bpf_preload_mod_get(void)
 {
 	/* If bpf_preload.ko wasn't loaded earlier then load it now.
@@ -1154,8 +1205,6 @@ static void bpf_preload_mod_put(void)
 		module_put(bpf_preload_ops->owner);
 }
 
-static DEFINE_MUTEX(bpf_preload_lock);
-
 static int populate_bpffs(struct dentry *parent)
 {
 	struct bpf_preload_info objs[BPF_PRELOAD_LINKS] = {};
@@ -1186,6 +1235,44 @@ static int populate_bpffs(struct dentry *parent)
 	bpf_preload_mod_put();
 out:
 	mutex_unlock(&bpf_preload_lock);
+
+	if (parent->d_sb->s_user_ns == &init_user_ns) {
+		struct bpf_preload_map_ops *mops;
+
+		mutex_lock(&bpf_preload_maps_lock);
+		list_for_each_entry(mops, &bpf_preload_map_providers, list) {
+			struct bpf_preload_map_info *maps;
+			int map_err;
+
+			if (!mops->num_maps || !try_module_get(mops->owner))
+				continue;
+
+			maps = kcalloc(mops->num_maps, sizeof(*maps), GFP_KERNEL);
+			if (!maps) {
+				if (!err)
+					err = -ENOMEM;
+				module_put(mops->owner);
+				break;
+			}
+
+			map_err = mops->preload(maps);
+			for (i = 0; !map_err && i < mops->num_maps; i++) {
+				if (!maps[i].map)
+					continue;
+				bpf_map_inc_with_uref(maps[i].map);
+				map_err = bpf_pin_map_in_bpffs(parent,
+							     maps[i].map_name,
+							     maps[i].map);
+				if (map_err)
+					bpf_map_put_with_uref(maps[i].map);
+			}
+			kfree(maps);
+			module_put(mops->owner);
+			if (map_err && !err)
+				err = map_err;
+		}
+		mutex_unlock(&bpf_preload_maps_lock);
+	}
 	return err;
 }
 
diff --git a/kernel/bpf/preload/bpf_preload.h b/kernel/bpf/preload/bpf_preload.h
index f065c91213a0..aedd9eedef82 100644
--- a/kernel/bpf/preload/bpf_preload.h
+++ b/kernel/bpf/preload/bpf_preload.h
@@ -2,6 +2,12 @@
 #ifndef _BPF_PRELOAD_H
 #define _BPF_PRELOAD_H
 
+#include <linux/list.h>
+
+struct bpf_link;
+struct bpf_map;
+struct module;
+
 struct bpf_preload_info {
 	char link_name[16];
 	struct bpf_link *link;
@@ -13,4 +19,32 @@ struct bpf_preload_ops {
 };
 extern struct bpf_preload_ops *bpf_preload_ops;
 #define BPF_PRELOAD_LINKS 2
+
+/*
+ * Map entry filled by bpf_preload_map_ops->preload() for bpffs pinning.
+ * @map_name must be a NUL-terminated single-component name; NULL @map entries
+ * are skipped. @map is a borrowed pointer: bpffs takes its own uref via
+ * bpf_map_inc_with_uref() and never puts the provider's reference.
+ */
+struct bpf_preload_map_info {
+	char map_name[32];
+	struct bpf_map *map;
+};
+
+/*
+ * Provider of maps pinned into newly mounted init_user_ns bpffs instances.
+ * @preload receives a zeroed array of @num_maps entries while holding an
+ * internal mutex and sb->s_umount, so it must not register/unregister
+ * providers, mount bpffs, or take locks held across unregistration. Both the
+ * ops struct and any returned maps must remain valid until
+ * bpf_preload_maps_unregister() returns.
+ */
+struct bpf_preload_map_ops {
+	struct list_head list;
+	int (*preload)(struct bpf_preload_map_info *);
+	struct module *owner;
+	unsigned int num_maps;
+};
+void bpf_preload_maps_register(struct bpf_preload_map_ops *ops);
+void bpf_preload_maps_unregister(struct bpf_preload_map_ops *ops);
 #endif
-- 
2.98.0.rc1.299.g237ac43ce3-goog

