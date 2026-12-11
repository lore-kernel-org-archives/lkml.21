Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796952833;
	b=2cSDQx2JqSFCKicM/CZ9RqxxKJwjpt6qTKAWTLbwEjl24jJNY7pUsHmpIJLlbAzf23WE
	 2AfhaznGR83L7Hv4+JSjLRvsortcPovEXBraWAeBADP3u8vpCvMJMNk8Yn27BSkIEK3GB
	 BgXqyn9Zucj4PK2xq3SygwK1x0/KwrYWyt9bRnA+81Z6HrPQ2SIR3qEs+Y63Q7eg3yf1x
	 wpLDeBkhsrBIqX0OSkoCEsos2mA+ReQrb4kqOBx6M9UWh12wwL0KnwN6YPxqtE5yxss5Q
	 IxT65xJT0T6LWCXEQtzBFJBxZZijLaWLjbqgGKfvratO+Cvd7UfP2572G0N7lUHawsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796952833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=UMLGeSUOIeobTd7ht62Y5dU0851AAbdGpMkGLtZ8E/A=;
	b=1DmQzJLpddR4jjyCLD9i+80uNmLDxlhypVYgHxJJwf5eCT/ZBeWfVFVDmt0KRzXhjTNr
	 QYDeW5SSzCEle+LCX5rfXlQa9PcNNcytAtvr7Jvf/hWg8nwMqp7iXgBgWrmNzt7eRsrEi
	 LeK+Slm2Ojg27zoawsxF6cPdK03inhNqx7TaZIo367j/WT5eiUNLAIkQFeZeZy1l3ASqx
	 99EKk+yQ5Tx/sHvYZ+bRplZpqyVP75D9+W9v91yQ8lhpBrViBKeNlbNtX35moMqfFL1SF
	 4hf3S4/x6AJiuh+uyWzHQYVQns6aCNGoeJFf/JBT7CPWQy/ilDJp6Ib7W7Ga3g9E3RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=R8H+pqgj;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 620A7606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:33:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 620A7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=R8H+pqgj
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4ea2c058e67so611431b6e.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:33:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796952832; x=1797557632; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UMLGeSUOIeobTd7ht62Y5dU0851AAbdGpMkGLtZ8E/A=;
        b=R8H+pqgjBb+rgGjfL5DUcY93Q0CAxVVlVtINc+WPGPgmOuutZnBDo+VBcmqlx3Tzqc
         ZtG9Tnth/18gQYNYXSx1MJB1+7OQTGOiSYQO971v+CYrY9gTnF7qdnEtEubh0mlgDM08
         KJ5JqJAjBbZa3wELCoTeFGEACuW+4hXY8cth230QwuCNRc2kUZXFlaRunJsJFO6B0LnB
         v2iw4juH1K2wWGSEjhZGpL7G403dEfiXCVtA1OtFIH4s2wWjuUEA8LmT2CCqW22cKgD/
         Fejx6CZCozRYOSaKdhvLgYVmDH2KiH6ncacJoGUKv/3CTnYgagMWZyhLjAtkz8hfm7u5
         ZsRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796952832; x=1797557632;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UMLGeSUOIeobTd7ht62Y5dU0851AAbdGpMkGLtZ8E/A=;
        b=oJB9xuDSJHG27vvO1WcjEFNcVqUqQ0v06/E4L9Q3Hl9hijH4Q5+J2z7ebZ3qvO5SGp
         S7VjAck2HH0aL5O+/8HZqAm0j107FY+AVW6IVtDHZ7g5MSoAHD7LBS5MWlPbIDq42Dcx
         JmrmLUXAowCs18bwOo8LUSnaJlaURu5Gx/bVSGCg4KQsTyRxszprV27aD+IsjxbXYuMA
         DMby1OTbP4hsUge4IhTXjLdXW3oz7hUku9GVvEaIt4XCx7HLXviCrovZRbkAObbgQvUe
         i+Nm4N2mFXlBzVCOP+V2q9bekZvY5dvmM+wNAONmSN8U9I/x5Y0MiR6tnNQrPF9aR6KH
         G3zQ==
X-Forwarded-Encrypted: i=1; AL+hErG6cJAAvj0lbvr4lBzP+THrdvj6r+nQAE1C9XFgal4cqpFK5i9s7rcke3IWyCL5LopZjQwAKTo6/X7q79Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z9DmY4UhzmM46FJf80aL7KcKiz/WyrmnOpNsqmG/Ct1MZWdV6kK
	m4KB0/Kr6iMiTdgQwImfn7o1UAf4FLktJYOc+HdvCF/DiAGPvWtKIrQxFUsez5802elxVGxGvuq
	9Ok96YWi3A+6Cog==
X-Received: from iocou8-n2.prod.google.com ([2002:a05:6602:c308:20b0:9c7:67b2:21c8])
 (user=wusamuel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:6710:b0:567:fd8f:403b with SMTP id 5614622812f47-57fc632b575mr1396383b6e.42.1796952832196;
 Thu, 10 Dec 2026 17:33:52 -0800 (PST)
Date: Thu, 10 Dec 2026 17:32:15 -0800
In-Reply-To: <20261211013215.2443888-10-wusamuel@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211013215.2443888-10-wusamuel@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211013215.2443888-13-wusamuel@google.com>
Subject: [PATCH v5 3/8] bpf: Add bpf_kallsyms_query_name()
From: Samuel Wu <wusamuel@google.com>
To: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	John Fastabend <john.fastabend@gmail.com>, Luis Chamberlain <mcgrof@kernel.org>, 
	Petr Pavlu <petr.pavlu@suse.com>, Daniel Gomez <da.gomez@kernel.org>, 
	Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
Cc: Samuel Wu <wusamuel@google.com>, kernel-team@android.com, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-doc@vger.kernel.org, bpf@vger.kernel.org, linux-modules@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

KALLSYMS_QUERY_BY_NAME, added later in this series, needs to find a
symbol name or prefix across BPF JIT symbols in one pass.
bpf_get_kallsym() walks bpf_kallsyms from the head on each call, which
is O(N^2) and can trigger rcu_tasks stalls and timeouts.

Add bpf_kallsyms_query_name() to scan bpf_kallsyms in a single O(N) RCU
pass, matching existing kallsyms linear scans.

Acked-by: Andrii Nakryiko <andrii@kernel.org>
Signed-off-by: Samuel Wu <wusamuel@google.com>
---
 include/linux/filter.h | 11 +++++++++++
 kernel/bpf/core.c      | 25 +++++++++++++++++++++++++
 2 files changed, 36 insertions(+)

diff --git a/include/linux/filter.h b/include/linux/filter.h
index 4f0cd67caccb..e82de30f883b 100644
--- a/include/linux/filter.h
+++ b/include/linux/filter.h
@@ -38,6 +38,7 @@ struct xdp_buff;
 struct sock_reuseport;
 struct ctl_table;
 struct ctl_table_header;
+struct kallsyms_name_query;
 
 /* ArgX, context and stack frame pointer register positions. Note,
  * Arg1, Arg2, Arg3, etc are used as argument mappings of function
@@ -1572,6 +1573,9 @@ int bpf_address_lookup(unsigned long addr, unsigned long *size,
 bool is_bpf_text_address(unsigned long addr);
 int bpf_get_kallsym(unsigned int symnum, unsigned long *value, char *type,
 		    char *sym);
+int bpf_kallsyms_query_name(unsigned int *symnum,
+			    const struct kallsyms_name_query *q,
+			    unsigned long *value, char *sym);
 struct bpf_prog *bpf_prog_ksym_find(unsigned long addr);
 
 void bpf_prog_kallsyms_add(struct bpf_prog *fp);
@@ -1629,6 +1633,13 @@ static inline int bpf_get_kallsym(unsigned int symnum, unsigned long *value,
 	return -ERANGE;
 }
 
+static inline int bpf_kallsyms_query_name(unsigned int *symnum,
+					  const struct kallsyms_name_query *q,
+					  unsigned long *value, char *sym)
+{
+	return -ENOENT;
+}
+
 static inline struct bpf_prog *bpf_prog_ksym_find(unsigned long addr)
 {
 	return NULL;
diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index 0b8456f2dce9..bd46465ee639 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -834,6 +834,31 @@ int bpf_get_kallsym(unsigned int symnum, unsigned long *value, char *type,
 	return ret;
 }
 
+int bpf_kallsyms_query_name(unsigned int *symnum,
+			    const struct kallsyms_name_query *q,
+			    unsigned long *value, char *sym)
+{
+	struct bpf_ksym *ksym;
+	unsigned int it = 0;
+
+	if (!bpf_jit_kallsyms_enabled())
+		return -ENOENT;
+
+	guard(rcu)();
+	list_for_each_entry_rcu(ksym, &bpf_kallsyms, lnode) {
+		if (it < *symnum || strncmp(ksym->name, q->name, q->cmp_len)) {
+			it++;
+			continue;
+		}
+
+		strscpy(sym, ksym->name, KSYM_NAME_LEN);
+		*value = ksym->start;
+		*symnum = it;
+		return 0;
+	}
+	return -ENOENT;
+}
+
 int bpf_jit_add_poke_descriptor(struct bpf_prog *prog,
 				struct bpf_jit_poke_descriptor *poke)
 {
-- 
2.56.1.987.g2ec0ab4260-goog

