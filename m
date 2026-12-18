Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595230;
	b=FXHkIERWfmkGdaSQ5QmqVqFxV7zxU+kfLpB6ohZLE8F6X04lclDJUpNBXnzzI9xz4Qio
	 jzVgXTaGAyZeGUDW9o1u1HNVzWdB2lCSHwBipPOxD5bsYJjVGGLe09p+PqysvwAvIvONl
	 k1CmMk0yAtplZsJx37VFJXCO7DCFTSpfa2+f1TzQ97UxW3AKRtHg3o384+b25k99rqSMF
	 Oc/EVnLjfeLEkVXyXtv9jYKOIqV6uVkLvmqCVlZwYXRfbnyQChoH+9fgc4Jr7q1Y/wt5I
	 nLQwnPS4yaY1dFBml84ohgvB9zr8S8lQlHnWsek+luuUg3NT7FlBLEZWEFnCz5HVs6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595230;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hnvDig0dM1QComfuK2OvYInYk5xj0Tm4ODFeUP2YM9Y=;
	b=wlCWBwwIxF+rfPjuFk+2V7mA/PvrayJAJF6G+PJmpUiEt6N0bSIhBdqchUFZvcIDBtLT
	 FkEpyx9slt+uDkSINoDu3fCE5l77G3/YDHXi/vvWMZ3+Qvc7vQYo/5yKu9Es0Biqc4OxX
	 aAZwbSas0jdZG5Mk6PMnyB/DnZCiVXZT5DbW+cBFD/m4YDAoe+ledI3MkExLSeCgpOGtm
	 kZ47w3lDl8blvJsBqqK/siKRc+xgA7TG8flJR/zMQNPbQfyHVY2dYQt5TfR3Z5jrxm4bp
	 ywcApiIzSfgky/z9GdOmLpThiur/oUf8pwpqZtcAbpi9kh/9T8ehGv5DQ7syHkpvM0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=armoriq.io;
	spf=pass smtp.mailfrom=armoriq.io;
	dkim=pass header.d=armoriq-io.20260707.gappssmtp.com header.i=@armoriq-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="saXSz/0S";
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2E43606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:00:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2E43606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=armoriq.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=armoriq.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=armoriq-io.20260707.gappssmtp.com header.i=@armoriq-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=saXSz/0S
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5d5f9938cso1944193c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:00:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=armoriq-io.20260707.gappssmtp.com; s=20260707; t=1797595229; x=1798200029; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hnvDig0dM1QComfuK2OvYInYk5xj0Tm4ODFeUP2YM9Y=;
        b=saXSz/0S+xDy3A8NuC+o9gQgFIqiMAmvdHpDToDTGXHinmiLts4fq+a20207yw3oHc
         bA+o7ZgY3sZ87k1IPqeP2OqRCiza+ozrxVbEin5NREWaEyATUFLZ2NKTOMP2Q4nIBLdA
         RYzIwrvjIeMXF5Mmx5iDUM3fNpyPdbC/uwUA/1pFM1PqfVW8Mlw/xx+H3o82C8gtVU4h
         UtnFjSY2Kub7bl+EYwtuIx9Fsbu31NRn//cGwC+guxIrU6V5p3rvQKGw/8DNr8/A0WGY
         LNrPAr/EidZrx8phYVIAc6NIrnGtcTwu6vAr4UaYrnNchS9Lyu9/EOj23k20sjMtiibc
         bFzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595229; x=1798200029;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hnvDig0dM1QComfuK2OvYInYk5xj0Tm4ODFeUP2YM9Y=;
        b=U/3tpgMRmKSwvTXAIkwTzvgS/5xQKy5TW/0GRGSCdbsX6VGBo2pAjGQDFnJDTn0wtK
         tJft2CtZMugZD6NXxG8iKMYajALLqLYEZCy5zUaPpz7GaXzx9VXpcTbrfHhT42xZZ1N+
         dUiLPbDaUZ+aNigdfWK7vECLOUlwFnhVph7cOkpEtjfgSQoX2ZmF2NzAcdFK/ycu65k6
         xE4+QtLLZdLRKhTvtY00NIidJijxOfM9UIEn6ns/iTk3b5HQW78iajdRUsvdL0G2GKYz
         vG2XYO8bn8JpHsnrvBgo7DaLTFRZg6GS/6Dd8KX4M/Z6ghUqrgeEmulf8MUO4edubIP8
         JqNw==
X-Forwarded-Encrypted: i=1; AL+hErEaB7IXQ0uwZVerXqzZKauDtJambPzmc4NfDnkpMkPeUZjFo0zfcwEGiBA3UDqACHNzeNLOe7FEt56qfBA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWrBa64mWnG5g+9qh37SXbZZe56QmolznTWoukW2MgLteRvA4d
	2JAru5BYntPaAvw1X5El8WHD7kIMxjl8n9rK1v+gDKjH6bKj8/kx46sSzltAnmjjeev7
X-Gm-Gg: AZFdTZfufd8gzye+RngVRAcXdJWVSy0wVED43Tpl6/vy9gN3A0s635qhWN71FggtKY0
	vOoyPmXQIv7dxNfluSwOmH5EKgYxjF7fno3S4YnwdEly/tELdXe+45nUmcXX993PCHuOK9aQF7a
	h3bxm6e4857qHB64zOjkkS+ddPj6dEmbKOx3UnGTXeN1Mz5ga/ykID0HVuiBPlllCqizKonm+C9
	MVTy2ZPBETNJcVcoMBxUEm4QNcie/KuJctdv8s4J0/rn1bNfbCbiMpjQKVpbp5mQtjBTagjY1XG
	4b+SDOauus1FuqxUeJ9rVSICIlaf1blLWfYPyOTScCzq+LOrfYUdqj72W6ic389D3STv9nmon7P
	6ugU/eS93k7gMBSXuB9nnKY5dRyof1S14G3wH6qQnylcwdD3cQFLN74MVfmtvhyTmgS00eLkYGl
	2pIrdxhmerElLlomUHvqPpSbspkVGmqCy7QI97aqpfEzEkvyL5BLp5kR0oNZtEMCNJB4PgyX6XJ
	VspBrBUUWDmeD23qZi2K4nKNRD7cZAtgu6HjiNgI7+TgRpYFrT0gwPimketPtAuHRQY6ENK2LOw
	9ncL6EXqKEP0hQEgPHBmivcT4eSZFHvKdKFaL1hGj4h2BGURI3WVBbANZv7FyBcy8bQpJsLBX4v
	NZWvDF5Tm9tjLtc0QOOkT4oEIxKxktO/X4I4HwqXoZ9lBPQA1+6M1eOrz/mY3fqaJs6uFwxgwxA
	ABibBoVCJGhV5jmOV6E5HL1WuL8ae4XUc4a47fRkvOb/2GQHescn8fvDyTCA==
X-Received: by 2002:a05:7300:cb82:b0:38a:7bcb:a896 with SMTP id 5a478bee46e88-38a84d788c6mr2279518eec.16.1797595228359;
        Fri, 18 Dec 2026 04:00:28 -0800 (PST)
Received: from localhost.localdomain ([2409:40f4:404a:aad2:c1ea:adf2:e4c7:32ea])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm26496707eec.2.2026.12.18.04.00.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 04:00:28 -0800 (PST)
From: "HARIHARA SUDHAN. R" <harisudhan@armoriq.io>
To: bpf@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-security-module@vger.kernel.org
Cc: "HARIHARA SUDHAN. R" <harisudhan@armoriq.io>,
	"Liam R. Howlett" <liam@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Ben Segall <bsegall@google.com>,
	David Hildenbrand <david@kernel.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Ingo Molnar <mingo@redhat.com>,
	James Morris <jmorris@namei.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Juri Lelli <juri.lelli@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Kees Cook <kees@kernel.org>,
	Ketan Bhardwaj <ketan@armoriq.io>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Mel Gorman <mgorman@suse.de>,
	Michal Hocko <mhocko@suse.com>,
	Mike Rapoport <rppt@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Valentin Schneider <vschneid@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Vlastimil Babka <vbabka@kernel.org>
Subject: [RFC PATCH v5 2/6] security: kap: add the LSM ID and internal headers
Date: Fri, 18 Dec 2026 17:29:43 +0530
Message-ID: <20261218115947.11385-3-harisudhan@armoriq.io>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218115947.11385-1-harisudhan@armoriq.io>
References: <20261218115947.11385-1-harisudhan@armoriq.io>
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

Reserve an LSM ID for KAP and add the declarations its files share.

The ID is the next free value in the target tree. It is provisional
and is for the LSM maintainers to confirm.

Assisted-by: Claude
Co-developed-by: Ketan Bhardwaj <ketan@armoriq.io>
Signed-off-by: Ketan Bhardwaj <ketan@armoriq.io>
Signed-off-by: HARIHARA SUDHAN. R <harisudhan@armoriq.io>
---
 include/linux/kap.h      |  16 ++++
 include/uapi/linux/lsm.h |   1 +
 security/kap/kap.h       | 160 +++++++++++++++++++++++++++++++++++++++
 3 files changed, 177 insertions(+)
 create mode 100644 include/linux/kap.h
 create mode 100644 security/kap/kap.h

diff --git a/include/linux/kap.h b/include/linux/kap.h
new file mode 100644
index 000000000..8d11d20d8
--- /dev/null
+++ b/include/linux/kap.h
@@ -0,0 +1,16 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _LINUX_KAP_H
+#define _LINUX_KAP_H
+
+#include <linux/types.h>
+
+#ifdef CONFIG_SECURITY_KAP
+int kap_check_namespace_flags(unsigned long flags, const char *operation);
+#else
+static inline int kap_check_namespace_flags(unsigned long flags, const char *operation)
+{
+	return 0;
+}
+#endif
+
+#endif /* _LINUX_KAP_H */
diff --git a/include/uapi/linux/lsm.h b/include/uapi/linux/lsm.h
index 938593dfd..7cb3d64e5 100644
--- a/include/uapi/linux/lsm.h
+++ b/include/uapi/linux/lsm.h
@@ -65,6 +65,7 @@ struct lsm_ctx {
 #define LSM_ID_IMA		111
 #define LSM_ID_EVM		112
 #define LSM_ID_IPE		113
+#define LSM_ID_KAP		114
 
 /*
  * LSM_ATTR_XXX definitions identify different LSM attributes
diff --git a/security/kap/kap.h b/security/kap/kap.h
new file mode 100644
index 000000000..bb71b1061
--- /dev/null
+++ b/security/kap/kap.h
@@ -0,0 +1,160 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _SECURITY_KAP_H
+#define _SECURITY_KAP_H
+
+#include <linux/list.h>
+#include <linux/spinlock.h>
+#include <linux/types.h>
+
+#define KAP_TASK_IGROUP_NAME_LEN 64
+
+struct dentry;
+struct task_struct;
+
+enum kap_hook_kind {
+	KAP_HOOK_EXEC,
+	KAP_HOOK_FILE,
+	KAP_HOOK_SOCKET_CONNECT,
+	KAP_HOOK_CRED,
+	KAP_HOOK_IPC,
+	KAP_HOOK_NAMESPACE,
+	KAP_HOOK_DESCRIPTOR,
+	KAP_HOOK_BPF,
+	KAP_HOOK_PTRACE,
+	KAP_HOOK_PROCFS,
+	KAP_HOOK_EXECMEM,
+	KAP_HOOK_IO_URING,
+	KAP_HOOK_LAST = KAP_HOOK_IO_URING,
+};
+
+struct kap_task_state {
+	bool active;
+	u64 epoch;
+	char igroup_name[KAP_TASK_IGROUP_NAME_LEN];
+};
+
+struct kap_task_state *kap_task_state(struct task_struct *task);
+bool kap_fail_closed_kind(enum kap_hook_kind kind);
+int kap_check_current_target_why(enum kap_hook_kind kind, const char *target,
+				 const char **why);
+int kap_check_current_emit(enum kap_hook_kind kind, const void *object,
+			   const char *deny_reason, const char *allow_reason);
+int kap_check_current_target_emit(enum kap_hook_kind kind, const char *target,
+				  const char *deny_reason, const char *allow_reason);
+void kap_emit_current_event_target(enum kap_hook_kind kind, int decision,
+				   const char *reason, const char *target);
+
+/* Shared between the policy engine (igroup.c) and the control plane (kapfs.c). */
+#define KAP_MAX_NAME_LEN 63
+#define KAP_MAX_ROOT_LEN 64
+#define KAP_MAX_PREDICATE_BYTES 65536
+#define KAP_MAX_EVENTS_BYTES 65536
+/* The install document is the authority plus a few short header lines. */
+#define KAP_MAX_INSTALL_BYTES (KAP_MAX_PREDICATE_BYTES + 1024)
+
+enum kap_file_kind {
+	KAP_FILE_PROCS,
+	KAP_FILE_IGFD,
+	KAP_FILE_LINEAGE_ROOT,
+	KAP_FILE_AUTHORITY_EPOCH,
+	KAP_FILE_AUTHORITY,
+	KAP_FILE_TRANSITION,
+	KAP_FILE_MODE,
+	KAP_FILE_EVENTS,
+	KAP_FILE_EXPIRES_AT,
+	KAP_FILE_INSTALL,
+	KAP_FILE_COUNT,
+	/* Filesystem-wide, not created per igroup, so it sits past the count. */
+	KAP_FILE_DEFAULT = KAP_FILE_COUNT,
+};
+
+struct kap_igroup;
+
+struct kap_file_ctx {
+	enum kap_file_kind kind;
+	struct kap_igroup *igroup;
+};
+
+struct kap_bound_pid {
+	pid_t pid;
+	struct list_head node;
+};
+
+/*
+ * Predicates are compiled once at install, so a decision only walks an array.
+ * Patterns are interned into one pool and referenced by offset, so the whole
+ * thing is a flat allocation and a decision allocates nothing.
+ *
+ * The pool is sized to the authority document itself, so any document that is
+ * accepted can be compiled: a pattern costs strlen + 1 here and at least
+ * strlen + 2 in the document because of its surrounding quotes. Each set's
+ * patterns are laid out contiguously and walked by length, so there is no
+ * per-set entry limit either.
+ */
+struct kap_pattern_set {
+	u32 offset;
+	u32 count;
+};
+
+struct kap_compiled_authority {
+	char pool[KAP_MAX_PREDICATE_BYTES];
+	u32 pool_used;
+	struct kap_pattern_set allow[KAP_HOOK_LAST + 1];
+	struct kap_pattern_set deny[KAP_HOOK_LAST + 1];
+};
+
+struct kap_igroup {
+	char name[KAP_MAX_NAME_LEN + 1];
+	u64 epoch;
+	bool revoked;
+	bool has_sequence;
+	u64 last_sequence;
+	char lineage_root[KAP_MAX_ROOT_LEN + 1];
+	char authority[KAP_MAX_PREDICATE_BYTES];
+	size_t authority_len;
+	/* Expiry in Unix seconds, 0 for none. */
+	u64 expires_at;
+	/* Swapped wholesale on a successful install; NULL until the first one. */
+	struct kap_compiled_authority *compiled;
+	char events[KAP_MAX_EVENTS_BYTES];
+	size_t events_len;
+	struct kap_file_ctx files[KAP_FILE_COUNT];
+	struct list_head pids;
+	struct list_head node;
+	struct dentry *dentry;
+};
+
+struct kap_install_request {
+	char lineage_root[KAP_MAX_ROOT_LEN + 1];
+	u64 epoch;
+	u64 expires_at;
+	u64 sequence;
+	/* Points into the caller's buffer, which outlives this request. */
+	const char *authority;
+	bool have_root;
+	bool have_epoch;
+	bool have_expires_at;
+	bool have_transition;
+	bool have_authority;
+};
+
+extern struct list_head kap_igroups;
+extern spinlock_t kap_lock;
+extern bool kap_lsm_active;
+extern bool kap_ready;
+extern bool kap_default_closed;
+
+struct kap_igroup *kap_find_igroup_locked(const char *name);
+int kap_bind_pid_locked(struct kap_igroup *igroup, pid_t pid,
+			struct kap_bound_pid **entry);
+int kap_parse_transition_sequence(const char *payload, u64 *sequence);
+int kap_install_parse(char *payload, struct kap_install_request *req);
+int kap_authority_prepare(const char *doc, struct kap_compiled_authority **out);
+int kap_install_locked(struct kap_igroup *igroup,
+		       const struct kap_install_request *req,
+		       struct kap_compiled_authority **compiled);
+void kap_trim_newline(char *value);
+bool kap_valid_lineage_root(const char *value);
+int kap_securityfs_init(void);
+
+#endif /* _SECURITY_KAP_H */
-- 
2.43.0

