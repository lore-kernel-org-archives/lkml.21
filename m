Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798262664;
	b=ygnvGJ7TIElZm4kAKmwa0CVzv7w6/aCZeToytD2BTN8kXehcWp1hb8evoZg4TX/KtqVt
	 rL31iyzN130k9oM3YV0lh2kiiH+KrMHXRv+CeO1yRO89haAno90EH7GWf3UjRUO8N4JDG
	 7UADqNobgZrkbFLEW55MnukIJQYNTv3lpu8H4S8KUNaXvzXVEMgWVMqwU48dWF5oNPDlz
	 Cf/SpajIQWKrM/TYuB0XsecANeBKduiAMNd7GzC9sY4wqk1XhldZbTotxY7cvmXlsVAyC
	 QDK37lhbOvLXt6hzdJZt09QVNeakDsjvhGFoXCmJCfTzKutoOLteo+Bubeivl2xVJPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798262664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T4hvroXDSdBlDkZOEtRIaog+EhrA6TLrrpako2YKym8=;
	b=441JwIsY2caCWa4PDcB+LlT1Hbfdgzcs7pAjXJOJNGzTTXWvai1+zv7nLwd+KJxTPPj/
	 yNadXp9Yu29w93KJSASjH3ouI6uyQeuk8sFjTHsgD+KPUt68TDiNb6lL2rLlft0OiL6t5
	 OhviLQaJKDSxUgyg0SJvuoFe0d/T+M2U99bDPUOBmsdSG0iwlMVvyxRJhFVEv/pxRZtjp
	 lrDb/+LjQiaIMeftEHgKIeWF6UlxMNqRuJ92r5rUfiBM2blM+cgqUEpj2eXd2EomCgeM+
	 R10nZ/Db1wYz4Oo9l9QPRZixfg4OdTL3JgR7mNgvizi6ZseaaSv0fFgsjOUeDf/Lddw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J4+6actQ;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76CEB606A681
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 05:24:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76CEB606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J4+6actQ
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce1d6df6071so1873371a12.3
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 21:24:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798262664; x=1798867464; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T4hvroXDSdBlDkZOEtRIaog+EhrA6TLrrpako2YKym8=;
        b=J4+6actQOir27dQxJfIsTJsaECaAzGSUAQXC//5GbZWk2ccFdXi9QlIP0HAI99ihn6
         r1nhV3jHSwNVvvWjD4AdUbAN5a5ZEiR0pkZWGB81CWj/yuFB94vnxRoQkcVzMkC2j7RA
         rQyuY/l9ZKd80GLOfzyzYAfBK2buj5CvSod/3Tz4sLVOt9qy4aWsR+c95OghGva2gh5+
         HupDNZx924vEmrAoGZKVyxn7+nTWMEbBAweAajJYOekhwqZqe0lwkM0VaXYleUBXJqao
         U88xWymGXPziYxqwVzMXxJ4/RQaWUmNFyEVDVVyQyy9FpSEFfCSaqHzC5lwqAgedFqru
         pPPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798262664; x=1798867464;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T4hvroXDSdBlDkZOEtRIaog+EhrA6TLrrpako2YKym8=;
        b=YeXjCSfBcNRntkUvTapTVtsjr7W683EqnNPURkKPUZS5BQRX0GTUjJsd7BvsM6i3/X
         fu3D6OgAElDSozqTAaAA2ks7dWrlyRtI1k3dbhQxsmylJnyc1pDeBhUpyGQBysVGs+Oj
         /eldPZm1XQ65l8trATnPR5wf2J31ToXHuFhOk/E6mQQJcc4zCA/JIwrxiJlcnOwSspPN
         rsIeUVaOp4NOgVBVD3WtnZG3IL1W0PO7r9umWiEjZRJFhe9BiSWiGJKEoFaPwEr12OlS
         4M43UG1zFyW6RRnvuBI+A7qJD1DtNNe0+K3wd6MeZSG/vuIwe7xCUOJpsJnUrfDldbuc
         St2g==
X-Forwarded-Encrypted: i=1; AL+hErGKOvHHtJHiORUe5l3nP/3AaG951OWWUoUNDmypfwpEh16MAK1be4QNeykC8F39c8RaH4vGQdwY/P8JbGc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjUQJc4p0eZxYC66FAkQlSGbPkLP+JzABciV1n9xv4g5N3fey6
	gd8B6u4SgmMIg63IZ11pjjIJBlFGj7HfjeOZYRIy/zKoCCYl87BCZtjk
X-Gm-Gg: AZFdTZfpuy1xU/jXlW0g6Y0sDWlJfAVdNAReFoh/+1ALnoLJCRKzQcs2zzTG7egeO2S
	dJLFnc0+81+PD34mGT1au1TTDgDFF+lhsw4c6VQMCbKukDirpzbcsoYz24DEqoYG+QEtoeOYESz
	5NITtLSYv+SH6sIAqK4F75TD/9ePSyPSF64rRLcotXH3nzsGnfev0sS1s7k4pFhPSbSm6bQp5SW
	MIlnhO3otxNTLfqmYzNPRqOi4qIzmtQoxUN8Z3k1n5XBCxnIXQuj1kHyyAtvWjdHmHOGarkZp8v
	XBySF+/KubO3KkNbLGNWcit3IXUk4x8qGp1C3RdYWh8FmjefFggwnTVuAz6C4rd5zF0hLu8AUTi
	8uUxSJuUddmsNjgQ/xLfAYkoryAMKLA+pqtPrplTxWx6NO+HdmtJ1VZNkiLuhLWj7Uwdh3akeME
	pcy//iXt98Qn20ZhO5G/yqiXNPEFbY7EWQ62ZU52Yc26KCuXD/RaHfQh+FDNSx4IebLL5YwGL58
	8s7QsPzsLa+LtufT+ZKSAIexttQNlz5kVywkX83C6Ov4Ux70EGoSLvHhMRoy+Gwx3N2IF3fHG7D
	wE+CBL9ZDE4vYfh4nRMF/VmyltlUVh2EhQXtJnA1bXH6vxDm15n83y20e6eK6+PrasdqStf7P7e
	egvwXO7n4V+X6JRdIaIpgc39HrQzscrxFnQ==
X-Received: by 2002:a17:90b:3c02:b0:3b9:736f:d6ed with SMTP id 98e67ed59e1d1-3bbbaed25acmr9287091a91.2.1798262663707;
        Fri, 25 Dec 2026 21:24:23 -0800 (PST)
Received: from localhost (144.34.225.111.16clouds.com. [144.34.225.111])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6afb7besm36519064a91.4.2026.12.25.21.24.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 21:24:23 -0800 (PST)
From: Lai Jiangshan <jiangshanlai@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Will Deacon <will@kernel.org>,
	Boqun Feng <boqun@kernel.org>
Cc: Waiman Long <longman@redhat.com>,
	Matthew Wilcox <willy@infradead.org>,
	David Gow <david@davidgow.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	kunit-dev@googlegroups.com,
	linux-doc@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	Lai Jiangshan <jiangshan.ljs@antgroup.com>
Subject: [PATCH 1/6] list: Add list_entry_safe()
Date: Sat, 26 Dec 2026 13:24:11 +0800
Message-Id: <20261226052416.87131-2-jiangshanlai@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261226052416.87131-1-jiangshanlai@gmail.com>
References: <20261226052416.87131-1-jiangshanlai@gmail.com>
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

From: Lai Jiangshan <jiangshan.ljs@antgroup.com>

list_entry() expects a pointer to an embedded list_head. Passing NULL
to it does not in general yield NULL, since container_of() subtracts
the offset of the member.

The compact list helpers in the next patch use NULL to indicate an
empty list or the end of a walk. Add list_entry_safe() to handle a
possibly NULL node pointer, following the convention of
hlist_entry_safe() and rb_entry_safe().

Test both cases with a list_head at a nonzero offset and check that
the pointer expression is evaluated only once.

Signed-off-by: Lai Jiangshan <jiangshan.ljs@antgroup.com>
---
 include/linux/list.h  | 13 +++++++++++++
 lib/tests/list-test.c | 16 ++++++++++++++++
 2 files changed, 29 insertions(+)

diff --git a/include/linux/list.h b/include/linux/list.h
index 90954c94f18ed..965d7979521ab 100644
--- a/include/linux/list.h
+++ b/include/linux/list.h
@@ -652,6 +652,19 @@ static inline void list_splice_tail_init(struct list_head *list,
 #define list_entry(ptr, type, member) \
 	container_of(ptr, type, member)
 
+/**
+ * list_entry_safe - get the struct for a possibly NULL entry
+ * @ptr:	the &struct list_head pointer or NULL.
+ * @type:	the type of the struct this is embedded in.
+ * @member:	the name of the list_head within the struct.
+ *
+ * Return: NULL if @ptr is NULL, otherwise the result of list_entry().
+ */
+#define list_entry_safe(ptr, type, member) ({ \
+	auto __list_ptr = (ptr); \
+	__list_ptr ? list_entry(__list_ptr, type, member) : NULL; \
+})
+
 /**
  * list_first_entry - get the first element from a list
  * @ptr:	the list head to take the element from.
diff --git a/lib/tests/list-test.c b/lib/tests/list-test.c
index f54facdb77ce7..fa70341aaaaef 100644
--- a/lib/tests/list-test.c
+++ b/lib/tests/list-test.c
@@ -575,6 +575,21 @@ static void list_test_list_entry(struct kunit *test)
 				struct list_test_struct, list));
 }
 
+static void list_test_list_entry_safe(struct kunit *test)
+{
+	struct list_test_struct item, *entry;
+	struct list_head *nodes[] = { &item.list, NULL };
+	int i = 0;
+
+	entry = list_entry_safe(nodes[i++], struct list_test_struct, list);
+	KUNIT_EXPECT_PTR_EQ(test, entry, &item);
+	KUNIT_ASSERT_EQ(test, i, 1);
+
+	entry = list_entry_safe(nodes[i++], struct list_test_struct, list);
+	KUNIT_EXPECT_NULL(test, entry);
+	KUNIT_EXPECT_EQ(test, i, 2);
+}
+
 static void list_test_list_entry_is_head(struct kunit *test)
 {
 	struct list_test_struct test_struct1, test_struct2, test_struct3;
@@ -811,6 +826,7 @@ static struct kunit_case list_test_cases[] = {
 	KUNIT_CASE(list_test_list_splice_init),
 	KUNIT_CASE(list_test_list_splice_tail_init),
 	KUNIT_CASE(list_test_list_entry),
+	KUNIT_CASE(list_test_list_entry_safe),
 	KUNIT_CASE(list_test_list_entry_is_head),
 	KUNIT_CASE(list_test_list_first_entry),
 	KUNIT_CASE(list_test_list_last_entry),
-- 
2.39.5 (Apple Git-154)

