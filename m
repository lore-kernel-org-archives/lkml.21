Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997196;
	b=LWYpW+rZpp8d44BnmlhfiCsm8ROLglsy59nsck+1R4trshMWbvQLbNRu4eFfdsXHh1X4
	 /Eb/OTIUrC5JGE6EtjbKHjf5hqe6lRuuCjCnzLnRI1UscyS8oZIJEQ90Dky9ZzOuaMpE1
	 43MptRJmC40VFDr9A58IQU/hdjb84uovBOrBGcKe+4fOXSCN9kngWN2ZCzshUpLYIa0ks
	 86WeO9PiN5sUKhn/ELkgPuUsR4EvGFeZtaZVwS3l35Q8PaIVYaZ0UJ04+oHHJTevkjCRG
	 V6xfeKzp9Y4zhaxuRjsF6EPiw2+//EXvrYyFtgfARgr2/WVRUSqzGBYtRIlx7UQ9Uig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997196;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WnmuoJdTMkm425IvhaB45hcVdAj96rHe+aTn92t10Rc=;
	b=v7DnTbTWfeDjbxjkoaVQBs4r5a4/ExNperS9bO+no10EXLRuWJKeYzgotSVuqms9Ad5t
	 DJFota2eAN5Ws3I92V2eiYBeMs+gW/PoP3IFOv5SQLoSEAHRu1UWyIJI/8o/tezn9nJBU
	 VeFJMwQNJuVsIGl+yRw68VghE17gzaUXyP9qlFJPL8J2gOjjP7Mvu/bACcgM8XOeeSPY+
	 dHg3zI29xAiIz92txZ/17ymTbn41rzqblSJcLxWCtetPHBsIeuJT+G4n22XVpew1O0Gtb
	 zfdO9qlkiOXig2f1Hn1zQQHqmdtwEPcFXjDkXm1hH+fh9PO6JddiXfszEJNW2r4Mu1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Q9v1Wyyd;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5620F606A336
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:39:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5620F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Q9v1Wyyd
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3bbb040e424so737514a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:39:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997196; x=1798601996; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WnmuoJdTMkm425IvhaB45hcVdAj96rHe+aTn92t10Rc=;
        b=Q9v1WyydTGjz7W2p87Bx1vxG+KaH69jiqu3vG5yxy3QgjhE9p46lLNsJdqzLPQiWoq
         l4Mm5lmZg/ge0bTIMoy8TRX20k5WAbUIhYuTCMAHUBEbUuTVXIe2Pki8tk/tO4ew5eiz
         E8gTPzCjmH3V46k3UVuydBjicLLf4ZLBp6J0COimF7I7aEWD6jBOct2z80qAu5VoAkqN
         v39FKlhW4lZ/qof9ojHcZLsk4J0lbWp6QqlHtTD9py3yW1EV7VTqKqRh4tS59RfH/eVI
         C9PEf9vaAWUowlTBCTzijuzPwJQMZrhT3i7TZVwZg/dYW1LwOCxtDBAVif2YAbhJ8Gtn
         sSIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997196; x=1798601996;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WnmuoJdTMkm425IvhaB45hcVdAj96rHe+aTn92t10Rc=;
        b=v+p7irRc7NSZKtUgqPRcP3g87i8Ucdzv1uSX4SWcWDQ3nWkOrV2gQMENpWI9IheaX0
         00t8mMHNy+NxsIs4tmvFm+K9rdGjL6Oy9O4508PICa2Jqd1UN7sa5ue1FFc+5GWjGsbP
         9QKDYVgZBnY0ZfwbYX73b6WXiNqMzJum4h2jE8cEjep3+5Uxb+WjhItY5O/p1CvQTsVW
         2yKBovnwl7hv/9CvTw0ZuALWaltrVEcOnhYiGsUAxu4783J8+XB00A1e8rP8xhSjVAGC
         maqUipBumgo4wvkFR9A2aSDqxs4c47NVgXOMfBWx5+Rrs1zvvrSQywXA1t8GPIjF/gTT
         IEyQ==
X-Forwarded-Encrypted: i=1; AL+hErGMNuyWNtPZ9mG9Sbr0cRBB3fzVTdTyOs+5h9Glg+btjoKuUL4YfIUbIYBgQs1VhakkpljerRR4CIHG+jM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHv60qskyIktXw/y7xz0QUT9n3hlkM+ClbAEsVXhjP7NZkiDpnl
	YtqIgZbeBpJKGeigaV3hmXfZTfdz0w092tLJFVd4865SOYKwS39RoSV63j6FGaJijHk=
X-Gm-Gg: AZFdTZdAz+sIWXyXR86ayJeIDqm2udTiYwrhQufZvA4U6QUIi17vPnhvaEnlNb4MpIx
	kXTMKYQlQn7YZKhNeiZ4Jbkmhdc//GvJvFDE/gqIDvVQfuR6n6PBUxXxB3wbj+eFpi7LMk7JYjR
	jQzDfAkEps895DzY9I/hlVatdVzpE343B8RdsanBJne31s5gX1799LMNkqsH7snSZU1xMRW9GQl
	XTOVS5pby8f+TZFfqHhOTbtiSdq4b89iEiKQnMGk0OSQXYJHebGKlAZtdbnsiYdR37524V1dKta
	BMU1pUYH0qe//zHLGGvM2kQ6TEb+lSS4RR2kQERI0uvLdhvl1mt2xmbhTsCNE6LkIaywuUQDSnm
	vgBhc8MGt7MCzadTvitgVHDEtnwv92inCt8GshoY6Fx/ZqKmcozaPohwUCYatYlaf3a5fujyQL+
	JnELiS84W1GuViH8ww6Be0cRdryM1oh205UyuG83utyr3XZtaQfcBEyRmbf86drg57Lg6lVyQxe
	gHmDw6tOukmg/q6jbbANf025udRpzqo2hMK2xi5rYehvirnnW8OA+qAfwHXgzxxN9EVaomrPdhw
	Jvg/RbmsSIZWwBZ/In623wFgvKI4OLA/QR3vwnGtUwhWHfdbRv6akIV+S7Aa7TzUCQodadaDvH4
	l8XvIj4WYRNPz
X-Received: by 2002:a17:90a:d60c:b0:3bb:a34c:ee8c with SMTP id 98e67ed59e1d1-3bbbb4a15b7mr3864830a91.12.1797997195386;
        Tue, 22 Dec 2026 19:39:55 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.39.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:39:54 -0800 (PST)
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
Subject: [RFC PATCH v2 02/25] resctrl: Introduce named allocation policies
Date: Wed, 23 Dec 2026 11:38:57 +0800
Message-Id: <20261223033920.69380-3-cuiyunhui@bytedance.com>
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

Several groups can use the same allocation settings. Give settings their
own names and lifetime so users can manage them independently of group
membership.

Suggested-by: Ben Horgan <ben.horgan@arm.com>
Link: https://lore.kernel.org/all/e07e9a89-318a-4d16-9d73-6f2e29c37e54@arm.com/
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 fs/resctrl/Makefile      |   2 +-
 fs/resctrl/ctrlmondata.c |  12 ++
 fs/resctrl/internal.h    |  10 +
 fs/resctrl/policy.c      | 386 +++++++++++++++++++++++++++++++++++++++
 fs/resctrl/rdtgroup.c    |   2 +-
 include/linux/resctrl.h  |  14 ++
 6 files changed, 424 insertions(+), 2 deletions(-)
 create mode 100644 fs/resctrl/policy.c

diff --git a/fs/resctrl/Makefile b/fs/resctrl/Makefile
index e67f34d22..d5f36038b 100644
--- a/fs/resctrl/Makefile
+++ b/fs/resctrl/Makefile
@@ -1,5 +1,5 @@
 # SPDX-License-Identifier: GPL-2.0
-obj-$(CONFIG_RESCTRL_FS)		+= rdtgroup.o ctrlmondata.o monitor.o
+obj-$(CONFIG_RESCTRL_FS)		+= rdtgroup.o ctrlmondata.o monitor.o policy.o
 obj-$(CONFIG_RESCTRL_FS_PSEUDO_LOCK)	+= pseudo_lock.o
 
 # To allow define_trace.h's recursive include:
diff --git a/fs/resctrl/ctrlmondata.c b/fs/resctrl/ctrlmondata.c
index a37b245fd..22b438181 100644
--- a/fs/resctrl/ctrlmondata.c
+++ b/fs/resctrl/ctrlmondata.c
@@ -143,6 +143,18 @@ static bool cbm_validate(char *buf, u32 *data, struct rdt_resource *r)
 	return true;
 }
 
+int resctrl_policy_parse_value(struct rdt_resource *r, char *input, u32 *value)
+{
+	switch (r->schema_fmt) {
+	case RESCTRL_SCHEMA_BITMAP:
+		return cbm_validate(input, value, r) ? 0 : -EINVAL;
+	case RESCTRL_SCHEMA_RANGE:
+		return bw_validate(input, value, r) ? 0 : -EINVAL;
+	default:
+		return -EINVAL;
+	}
+}
+
 /*
  * Read one cache bit mask (hex). Check that it is valid for the current
  * resource type.
diff --git a/fs/resctrl/internal.h b/fs/resctrl/internal.h
index 3228fabd9..a0954429e 100644
--- a/fs/resctrl/internal.h
+++ b/fs/resctrl/internal.h
@@ -316,6 +316,16 @@ struct mbm_state {
 
 extern struct mutex rdtgroup_mutex;
 
+int resctrl_policy_setup(struct kernfs_node *root);
+void resctrl_policy_teardown(void);
+bool resctrl_policy_active(void);
+bool resctrl_policy_is_parent(struct kernfs_node *kn);
+int resctrl_policy_mkdir(struct kernfs_node *parent, const char *name, umode_t mode);
+int resctrl_policy_rmdir(struct kernfs_node *kn);
+int resctrl_policy_parse_value(struct rdt_resource *r, char *input, u32 *value);
+bool resctrl_policy_supports_domain(struct rdt_resource *r, struct rdt_ctrl_domain *d);
+int rdtgroup_kn_set_ugid(struct kernfs_node *kn);
+
 static inline const char *rdt_kn_name(const struct kernfs_node *kn)
 {
 	return rcu_dereference_check(kn->name, lockdep_is_held(&rdtgroup_mutex));
diff --git a/fs/resctrl/policy.c b/fs/resctrl/policy.c
new file mode 100644
index 000000000..b0434098d
--- /dev/null
+++ b/fs/resctrl/policy.c
@@ -0,0 +1,386 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+#include <linux/cred.h>
+#include <linux/err.h>
+#include <linux/seq_file.h>
+#include <linux/slab.h>
+#include <linux/string.h>
+
+#include "internal.h"
+
+struct resctrl_policy {
+	struct list_head		list;
+	struct kernfs_node		*kn;
+	struct kernfs_node		*schemata;
+	struct resctrl_policy_control	*controls;
+	unsigned int			num_controls;
+};
+
+/* Protected by rdtgroup_mutex, with CPU hotplug excluded. */
+static LIST_HEAD(resctrl_policies);
+static const struct resctrl_policy_ops *policy_ops;
+static struct kernfs_node *policies_dir;
+
+bool resctrl_policy_active(void)
+{
+	return !!READ_ONCE(policy_ops);
+}
+
+bool resctrl_policy_supports_domain(struct rdt_resource *r, struct rdt_ctrl_domain *d)
+{
+	return policy_ops && r->policy_ops == policy_ops && policy_ops->supports_domain(r, d);
+}
+
+bool resctrl_policy_is_parent(struct kernfs_node *kn)
+{
+	return kn && kn == READ_ONCE(policies_dir);
+}
+
+static const struct resctrl_policy_ops *resctrl_find_policy_ops(void)
+{
+	struct resctrl_schema *s;
+	struct rdt_ctrl_domain *d;
+
+	list_for_each_entry(s, &resctrl_schema_all, list) {
+		const struct resctrl_policy_ops *ops = s->res->policy_ops;
+
+		if (!ops)
+			continue;
+		list_for_each_entry_rcu(d, &s->res->ctrl_domains, hdr.list,
+					lockdep_is_cpus_held())
+			if (ops->supports_domain(s->res, d))
+				return ops;
+	}
+
+	return NULL;
+}
+
+int resctrl_policy_setup(struct kernfs_node *root)
+{
+	const struct resctrl_policy_ops *ops = resctrl_find_policy_ops();
+	struct kernfs_node *policies;
+
+	lockdep_assert_held(&rdtgroup_mutex);
+	if (!ops)
+		return -EOPNOTSUPP;
+
+	policies = kernfs_create_dir(root, "policies", 0755, NULL);
+	if (IS_ERR(policies))
+		return PTR_ERR(policies);
+	WRITE_ONCE(policy_ops, ops);
+	WRITE_ONCE(policies_dir, policies);
+	kernfs_activate(policies);
+	return 0;
+}
+
+static int resctrl_policy_control_cmp(const void *a, const void *b)
+{
+	const struct resctrl_policy_control *x = a;
+	const struct resctrl_policy_control *y = b;
+
+	if (x->res->rid != y->res->rid)
+		return x->res->rid < y->res->rid ? -1 : 1;
+	if (x->domain_id != y->domain_id)
+		return x->domain_id < y->domain_id ? -1 : 1;
+	return 0;
+}
+
+static int resctrl_policy_add_control(struct resctrl_schema *schema, char *entry,
+				      struct resctrl_policy_control **controls,
+				      unsigned int *count)
+{
+	struct resctrl_policy_control *next;
+	struct resctrl_policy_control control = { .res = schema->res };
+	struct rdt_domain_hdr *hdr;
+	struct rdt_ctrl_domain *d;
+	char *domain = strsep(&entry, "=");
+	unsigned int i;
+	int ret;
+
+	if (!entry || kstrtou32(domain, 10, &control.domain_id)) {
+		rdt_last_cmd_puts("Invalid domain entry\n");
+		return -EINVAL;
+	}
+
+	hdr = resctrl_find_domain(&schema->res->ctrl_domains, control.domain_id, NULL);
+	if (!hdr) {
+		rdt_last_cmd_printf("Unknown domain %u\n", control.domain_id);
+		return -ENOENT;
+	}
+	d = container_of(hdr, struct rdt_ctrl_domain, hdr);
+	if (!resctrl_policy_supports_domain(schema->res, d)) {
+		rdt_last_cmd_printf("Domain %u is not supported by policies\n",
+				    control.domain_id);
+		return -EOPNOTSUPP;
+	}
+
+	ret = resctrl_policy_parse_value(schema->res, strim(entry), &control.value);
+	if (ret)
+		return ret;
+
+	for (i = 0; i < *count; i++) {
+		if (resctrl_policy_control_cmp(&(*controls)[i], &control))
+			continue;
+		rdt_last_cmd_printf("Duplicate domain %u\n", control.domain_id);
+		return -EINVAL;
+	}
+
+	next = krealloc_array(*controls, *count + 1, sizeof(*next), GFP_KERNEL);
+	if (!next)
+		return -ENOMEM;
+	next[(*count)++] = control;
+	*controls = next;
+	return 0;
+}
+
+static int resctrl_policy_parse_line(char *line, struct resctrl_policy_control **controls,
+				     unsigned int *count)
+{
+	char *name = strim(strsep(&line, ":"));
+	struct resctrl_schema *s;
+	char *entry;
+	int ret;
+
+	if (!line || !*line) {
+		rdt_last_cmd_puts("Missing ':'\n");
+		return -EINVAL;
+	}
+
+	list_for_each_entry(s, &resctrl_schema_all, list) {
+		if (strcmp(s->name, name))
+			continue;
+		while (line && *line) {
+			entry = strsep(&line, ";");
+			ret = resctrl_policy_add_control(s, entry, controls, count);
+			if (ret)
+				return ret;
+		}
+		return 0;
+	}
+
+	rdt_last_cmd_printf("Unknown or unsupported resource name '%s'\n", name);
+	return -EINVAL;
+}
+
+static struct resctrl_policy *resctrl_policy_find_node(struct kernfs_node *kn)
+{
+	struct resctrl_policy *policy;
+
+	list_for_each_entry(policy, &resctrl_policies, list)
+		if (policy->kn == kn || policy->schemata == kn)
+			return policy;
+	return NULL;
+}
+
+static int resctrl_policy_merge_controls(const struct resctrl_policy *policy,
+					 struct resctrl_policy_control **controls,
+					 unsigned int *count)
+{
+	struct resctrl_policy_control *next;
+	unsigned int i, j, size;
+	unsigned int written = *count;
+
+	if (check_add_overflow(written, policy->num_controls, &size))
+		return -EOVERFLOW;
+	if (!policy->num_controls)
+		return 0;
+
+	next = krealloc_array(*controls, size, sizeof(*next), GFP_KERNEL);
+	if (!next)
+		return -ENOMEM;
+
+	for (i = 0; i < policy->num_controls; i++) {
+		const struct resctrl_policy_control *control = &policy->controls[i];
+
+		for (j = 0; j < written; j++)
+			if (!resctrl_policy_control_cmp(&next[j], control))
+				break;
+		if (j == written)
+			next[(*count)++] = *control;
+	}
+	*controls = next;
+	return 0;
+}
+
+static ssize_t resctrl_policy_schemata_write(struct kernfs_open_file *of,
+					     char *buf, size_t nbytes, loff_t off)
+{
+	struct resctrl_policy_control *controls = NULL;
+	struct resctrl_policy *policy;
+	unsigned int count = 0;
+	char *line;
+	int ret = -EINVAL;
+
+	if (!info_kn_lock(of->kn))
+		return -ENOENT;
+
+	policy = resctrl_policy_find_node(of->kn);
+	if (!policy) {
+		ret = -ENOENT;
+		goto out;
+	}
+	rdt_last_cmd_clear();
+	if (!nbytes || buf[nbytes - 1] != '\n' || memchr(buf, '\0', nbytes - 1)) {
+		rdt_last_cmd_puts("schemata: Invalid input\n");
+		goto out;
+	}
+	buf[nbytes - 1] = '\0';
+
+	while ((line = strsep(&buf, "\n"))) {
+		ret = resctrl_policy_parse_line(line, &controls, &count);
+		if (ret)
+			goto out;
+	}
+
+	ret = resctrl_policy_merge_controls(policy, &controls, &count);
+	if (ret)
+		goto out;
+
+	kfree(policy->controls);
+	policy->controls = controls;
+	policy->num_controls = count;
+	controls = NULL;
+
+out:
+	kfree(controls);
+	info_kn_unlock(of->kn);
+	return ret ?: nbytes;
+}
+
+static int resctrl_policy_schemata_show(struct seq_file *seq, void *v)
+{
+	struct kernfs_open_file *of = seq->private;
+	struct resctrl_policy *policy;
+	struct resctrl_schema *s;
+	unsigned int i;
+	int ret = 0;
+
+	if (!info_kn_lock(of->kn))
+		return -ENOENT;
+	policy = resctrl_policy_find_node(of->kn);
+	if (!policy) {
+		ret = -ENOENT;
+		goto out;
+	}
+
+	list_for_each_entry(s, &resctrl_schema_all, list) {
+		bool first = true;
+
+		for (i = 0; i < policy->num_controls; i++) {
+			const struct resctrl_policy_control *control = &policy->controls[i];
+
+			if (control->res != s->res)
+				continue;
+			if (first)
+				seq_printf(seq, "%s:", s->name);
+			else
+				seq_putc(seq, ';');
+			seq_printf(seq, s->fmt_str, control->domain_id, control->value);
+			first = false;
+		}
+		if (!first)
+			seq_putc(seq, '\n');
+	}
+out:
+	info_kn_unlock(of->kn);
+	return ret;
+}
+
+static const struct kernfs_ops policy_schemata_ops = {
+	.atomic_write_len	= PAGE_SIZE,
+	.seq_show		= resctrl_policy_schemata_show,
+	.write			= resctrl_policy_schemata_write,
+};
+
+int resctrl_policy_mkdir(struct kernfs_node *parent, const char *name, umode_t mode)
+{
+	struct resctrl_policy *policy = NULL;
+	int ret = -EINVAL;
+
+	if (!info_kn_lock(parent))
+		return -ENOENT;
+	rdt_last_cmd_clear();
+	if (parent != policies_dir || !strcmp(name, "default") ||
+	    strpbrk(name, " \t\r\n"))
+		goto out;
+
+	policy = kzalloc_obj(*policy);
+	if (!policy) {
+		ret = -ENOMEM;
+		goto out;
+	}
+
+	policy->kn = kernfs_create_dir(parent, name, mode, NULL);
+	if (IS_ERR(policy->kn)) {
+		ret = PTR_ERR(policy->kn);
+		goto out;
+	}
+
+	policy->schemata = __kernfs_create_file(policy->kn, "schemata", 0644,
+						current_fsuid(), current_fsgid(), 0,
+						&policy_schemata_ops, NULL, NULL, NULL);
+	if (IS_ERR(policy->schemata)) {
+		ret = PTR_ERR(policy->schemata);
+		goto remove;
+	}
+	ret = rdtgroup_kn_set_ugid(policy->kn);
+	if (ret)
+		goto remove;
+
+	list_add_tail(&policy->list, &resctrl_policies);
+	kernfs_activate(policy->kn);
+	policy = NULL;
+	goto out;
+
+remove:
+	kernfs_remove(policy->kn);
+out:
+	kfree(policy);
+	info_kn_unlock(parent);
+	return ret;
+}
+
+static void resctrl_policy_remove(struct resctrl_policy *policy)
+{
+	list_del(&policy->list);
+	kernfs_remove(policy->kn);
+	kfree(policy->controls);
+	kfree(policy);
+}
+
+int resctrl_policy_rmdir(struct kernfs_node *kn)
+{
+	struct resctrl_policy *policy;
+	int ret = -ENOENT;
+
+	kernfs_get(kn);
+	if (!info_kn_lock(kn))
+		goto put;
+	rdt_last_cmd_clear();
+	policy = resctrl_policy_find_node(kn);
+	if (!policy)
+		goto out;
+
+	resctrl_policy_remove(policy);
+	ret = 0;
+out:
+	info_kn_unlock(kn);
+put:
+	kernfs_put(kn);
+	return ret;
+}
+
+void resctrl_policy_teardown(void)
+{
+	struct resctrl_policy *policy, *tmp;
+
+	lockdep_assert_held(&rdtgroup_mutex);
+	if (!policy_ops)
+		return;
+
+	list_for_each_entry_safe(policy, tmp, &resctrl_policies, list)
+		resctrl_policy_remove(policy);
+	kernfs_remove(policies_dir);
+	WRITE_ONCE(policies_dir, NULL);
+	WRITE_ONCE(policy_ops, NULL);
+}
diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index ca8828fe5..d7653e70e 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -275,7 +275,7 @@ static const char *rdtgroup_mode_str(enum rdtgrp_mode mode)
 }
 
 /* set uid and gid of rdtgroup dirs and files to that of the creator */
-static int rdtgroup_kn_set_ugid(struct kernfs_node *kn)
+int rdtgroup_kn_set_ugid(struct kernfs_node *kn)
 {
 	struct iattr iattr = { .ia_valid = ATTR_UID | ATTR_GID,
 				.ia_uid = current_fsuid(),
diff --git a/include/linux/resctrl.h b/include/linux/resctrl.h
index b6b4519a5..838b5f3eb 100644
--- a/include/linux/resctrl.h
+++ b/include/linux/resctrl.h
@@ -315,6 +315,7 @@ struct resctrl_mon {
  * @name:		Name to use in "schemata" file.
  * @schema_fmt:		Which format string and parser is used for this schema.
  * @cdp_capable:	Is the CDP feature available on this resource
+ * @policy_ops:	Optional architecture operations for mapped controls
  */
 struct rdt_resource {
 	enum resctrl_res_level	rid;
@@ -330,6 +331,19 @@ struct rdt_resource {
 	char			*name;
 	enum resctrl_schema_fmt	schema_fmt;
 	bool			cdp_capable;
+	const struct resctrl_policy_ops *policy_ops;
+};
+
+/* A configured value in a resctrl resource's control domain. */
+struct resctrl_policy_control {
+	struct rdt_resource	*res;
+	u32			domain_id;
+	u32			value;
+};
+
+/* Control-domain capabilities are evaluated with CPU hotplug excluded. */
+struct resctrl_policy_ops {
+	bool (*supports_domain)(struct rdt_resource *r, struct rdt_ctrl_domain *d);
 };
 
 /*
-- 
2.39.2 (Apple Git-143)

