Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796954119;
	b=kOj+l4Lsh8Y6QVb383duju61jcqTRiQAkrBlgQgwY9/busD04HvuXdDvLaUAfm45lEuW
	 6Iti4mJ/GsZT+sspq4o/6Ak746mX6Oh8GD6Bcn6sWxZWJx4t90/xwSpPQqRCkH4+Xa2NN
	 AwLul5uODV6o7sBo+gNL20mBIKmJR8cryF6KxEmakP1fZBHCkQSJkBYld6/ZNpC5b/4vL
	 9Zf6f5r3gSlxYkYmpLe+pxburjz1RLEFT5+C60VwPckdGt4d/eGe3j+fo0w7J9laoSAYX
	 207pm1UBhVMzlfJn1TCFKg3443vCnaWuHStWCloKZgsCs2RRzeSMZ5dwYUBtyRfj2tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796954119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/h3lQ+Cml8FJThiEp7M3+AmIuqvhbWJPBiy3KfLN7Ko=;
	b=fNsJJvyD4jXQuB1ltfGTOnYozZ6pYlp49RpRnibPQazpLWV1oPFbt09u0En2F5M2F+GX
	 n9KjwK2Pz6XEuzPKi85bgBXkFBWwTD2506YTedoR5hxb23osIcTQsRZHh3/nXjnE8+iP/
	 6LAlv35aXAjQwMzgfafF9ypS9Jjxd9AYeWF+pRVu8JHN18QZUcLPN6Rs8Q2pwziiplvvV
	 C1BBdpAVlzMS7ewUbr/bKilVeYkLgJSUQEFCwaPd+/XCVm89JHt7KX+KyzJCVjMC7dMdV
	 h2VtP2/PwzoxE/RZSyNy3hqgCPpBUUFeb0O9FXFGLIKSlQz6dpdBIuNaqmzX5iI4hdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J+zxHVIb;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75607606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:55:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75607606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J+zxHVIb
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-945e6d9ceeaso18082585a.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:55:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796954118; x=1797558918; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/h3lQ+Cml8FJThiEp7M3+AmIuqvhbWJPBiy3KfLN7Ko=;
        b=J+zxHVIbujXZBIeXU8NyDcMeq56upOUDon/Udk8PJ750msg9ueARwgC9LJ2KkFrwOY
         Rw9RfioMCAtYp1vsJn2XBkdAqNCdgOn+0Mv+qBAuapwi5ItBqr50mu5JPzOAeLG0MvCX
         mNLma3AKeHqAl6YhxW6svO81hEfm+aUz4IQZIjeqinH56GW7OzlnIbP93vGJ02/1VoEx
         7y58mapkJQ/YIHyfGDfVmIliSIcVDmDgbx/jvdYkxFjmIY7NGIlWw9cobm3Khz0dRHpF
         Eb34DIP7mq2BZyQYpTb7LeXpxr/6cXfLF52m7e8NCVgwh0zv4OpTWpvyMyRrfT5kc3Tp
         x+wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796954118; x=1797558918;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/h3lQ+Cml8FJThiEp7M3+AmIuqvhbWJPBiy3KfLN7Ko=;
        b=K8II29HjBAzDkNkOHDy6LnpW6XHMEaC5hhMI137YSP8knGjEY8O2SbsOFtOx7EDT9P
         J9fEDYaf8ad/LBNsMXJGjqLwFDWmfPG0Ds8aQNnTaL/W/hgBAL88eVsyj2b8Yog0Ubnv
         ljpHPhlNUeedUgXO01nwcvtcuPyIRc8RM1D1o2kOSxur7JfwATgiNHZ2EVpFCmVssMTs
         ZSbLfFuFn46zv7nA3MjE0wpjIPhFo/8iZwrjlsz7bOTkmd1PdvLyb0AXV0AlLg6RlBei
         6bil8vVN7UQ2GcnAPWbMpP3Oo9ExU61BDw5871DyNwlZaF0hjA0Pnr4b9s9yGrn7Jzst
         plmA==
X-Forwarded-Encrypted: i=1; AL+hErFkk/qXqrBnDpP4o0vakYPCQKp8DGXnSw0oyksNOYjIhVcJFVo/YN37mMTIoM9lI0E5rpa+XkqLI4VM12E=@vger.kernel.org
X-Gm-Message-State: APuU4Z/yN679gV4+ySFq+RUiYfUr2kixV8jdndhpkYfhT3F2nfr2xRvM
	zi5b4Jz96D/A0wLgRbNXzdOM+bzGUcTyqGmPWtvI2g7dsLXs1RPC9CSx
X-Gm-Gg: AZFdTZdqRPUXGQBXOj26B5WzprLMgUR+WOD6dMZ0LDG8ra8sAqpJ5VmIJ+1df53TTnj
	GSpXhTkKcupEKzwzxx/dA9bT4CwNd0UyU5wk4dY2l7zhmDfR5hVLzLUoLGtRRfXDjJxdSGRNBgo
	8OK0XeJDi+D6y9lN/SdG7zmLJu95gn825kWLaZZi66yNuuydeJXes/peULIEeiBdhfcTY/axwrV
	j/dPMZtElBf055WKKglS7Q56Orimujz7Xh1p/babDAv9sCaxXkEVp5oPRBw2r6LVG6CiDhIJNfE
	mRfucFiuoXfHBLrCXqdf6LvQZGH1stDAhNhqcqLg1P0V8VuawV7aOj+lelEk8W3VndTeejip0vH
	44qC7uU/I0tyg+huImyN0rxW+K41YsZMZJLX18nz6Mkjb2ODAcc1v4Ns3KCo0dQzJ/cFjQZmdzH
	CJtoF94Xt3qKZqR6tkMAg0QYpmXHnTuEBK34IOhNlbsl3BnBnkr8Jj+i5fdI0qz0G4musFrJawx
	PVxQvW+DbYspMXJDVZ1x8jOeDcn48xJ82d07PqWM6G0JJeOfJ5ECoYbqrSe+O4ZROECu9ojoNwC
	L+PPoMbjcqzWNTx6pfT3Vx3po3/THRuragIJ3lnHFlLE7sL/aER+P8mY25qpG19RLifD2cKELFj
	ErA3z49xynf4y64r6XLIkHAC9LpfJg06LS3FVpaYotW24xqwfmogmp64=
X-Received: by 2002:a05:620a:1720:b0:944:6d8:9c52 with SMTP id af79cd13be357-94ae6db111emr159348585a.57.1796954118545;
        Thu, 10 Dec 2026 17:55:18 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4c01c65sm106127685a.24.2026.12.10.17.55.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 17:55:18 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Masami Hiramatsu <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	x86@kernel.org,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	linux-trace-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-riscv@lists.infradead.org,
	linux-s390@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH v3 1/2] llist: add __llist_add_local()
Date: Thu, 10 Dec 2026 17:55:01 -0800
Message-Id: <20261211015502.55084-2-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261211015502.55084-1-evanfengff@gmail.com>
References: <20261211015502.55084-1-evanfengff@gmail.com>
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

__llist_add() adds an entry with two plain stores, which the compiler
may reorder.  That is fine as long as nothing else looks at the list
meanwhile, but not when an interrupt or NMI handler on the same CPU
walks it: the handler could reach the new entry before its next pointer
is set.

Add __llist_add_local(), which sets the next pointer of the new entry
and only then makes the head point to it, with WRITE_ONCE() and a
barrier() in between.  This orders the two stores for code that
interrupts the writer on the same CPU.  It is not a memory barrier and
does nothing for readers on other CPUs.

rethook_hook() will use it for current->rethooks, which the stack
unwinders walk from interrupt and NMI context.

Suggested-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
 include/linux/llist.h | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/include/linux/llist.h b/include/linux/llist.h
index 413249764f7b..705c7dc7c14a 100644
--- a/include/linux/llist.h
+++ b/include/linux/llist.h
@@ -270,6 +270,28 @@ static inline bool __llist_add(struct llist_node *new, struct llist_head *head)
 	return __llist_add_batch(new, new, head);
 }
 
+/**
+ * __llist_add_local - add a new entry to a list that same-CPU interrupts walk
+ * @new:	new entry to be added
+ * @head:	the head for your lock-less list
+ *
+ * Like __llist_add(), but @new->next is set before @head points to @new, so
+ * an interrupt or NMI handler on the same CPU can walk the list if it reads
+ * the pointers with READ_ONCE().  Not safe for readers on other CPUs.
+ *
+ * Return: true if the list was empty prior to adding this entry.
+ */
+static inline bool __llist_add_local(struct llist_node *new,
+				     struct llist_head *head)
+{
+	struct llist_node *first = head->first;
+
+	WRITE_ONCE(new->next, first);
+	barrier();
+	WRITE_ONCE(head->first, new);
+	return !first;
+}
+
 /**
  * llist_del_all - delete all entries from lock-less list
  * @head:	the head of lock-less list to delete all entries
-- 
2.39.3 (Apple Git-146)

