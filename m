Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407107;
	b=aWa+B8qcScp6jRdlvJISmuY/c4C0Gz6rtmuwf3uiBkpJfGrcjXS8efWtqeXGQGTjTYiK
	 3izRU3Qno80H+K/tgZ/0wEOG/lhCFcsS1sGK2aCH+phi9wWlr23MStuR1/wRVs6WQKyNz
	 xZDEd9aA0hOAnMXR032sxv+9GHqfQf76Dbd/QYgaUhKQJyCeI/68cqmgOgJNAiIyHABVT
	 sJrX1y75/Noc2PftpjQwfOeGuoOkNz3QNDpsKxZs4P/XPn3p20gj0tTDmEXig6GpHe56V
	 82yirv3gYUmhluzJgPi/oC4Blgj/qSYS1SzmZeCoSiewUqiNN16/2KygrukuBUt6VNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=o54O9zqdhq5U9PVpiDyMdxmJqUiTIW6HAkNqaG8439I=;
	b=xnCDqt1SaUnC5tLidSUFtHPZuSSW9XGqZ9x8pjdiak9HzTUf12/if+uRUtEu28lBbq+N
	 ws1OOe6Dwb1VT3i/zD4Iwtt5H/NBh9+N2QEzswcVqlMd7PbH7mj5U69p/2+6TZI8o+BFB
	 Ypo/GVj0wMshB/BFFRMOYLWjLifECWFUZub0mlr74Zqno+ypxLT6qKikt0Uuuwue9BYRp
	 nxQh1XB+RKUIviIPF47bEdqUwmjB241wcwk84i2G5L4lSNTiyFnkiIvujgmWTiyAZey4P
	 nEHCdxS5uhnMCrytLjGboAwxGS9wWY2WgUoPW+pFsdt+megrY8vmwY494QJuM26yU2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Yqebu/bl";
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A790606A333
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:45:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A790606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Yqebu/bl
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5fdc87860so1896670c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:45:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797407106; x=1798011906; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o54O9zqdhq5U9PVpiDyMdxmJqUiTIW6HAkNqaG8439I=;
        b=Yqebu/blsmqgExMpIZWBNmOmldb2P/OdJcnd2OA+KuY2/kvHB72BHs8EXev5zENll3
         sv4D0i3Jj9c8DuWbEDOHhrp60ayJiJHkfYZc6Z9CZJPy/27iJsHeC2Su5yqj/Gv1CpUM
         sQOdDHa96bqNOb3aTt7QNBH+vVWERJ/QiPlNpxg5x1x0E4lWJi2jajVVe0qG2eOmTICo
         xUCFTvDdGqR+mlaYDaJ/2VOkDg1K9g3pK1sOoIQOz6C1pR0XfQuGpq/BBhFyBBiX2YxP
         PrwX/gc309UKtWqymbgaoSGYzkkf3tTsadf59FwJ20zT8zTX7E2taW46Pd2MhoqJQzIp
         G7pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407106; x=1798011906;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o54O9zqdhq5U9PVpiDyMdxmJqUiTIW6HAkNqaG8439I=;
        b=XOJS8GH8cujuTPR7+0RSQL+FN1YxdIi8xZ2/Cghchi4ZVirpKU3NfaThWOcb9Eh/ht
         zovQh1CRuTvrB12eQEck+9OZnKJOlTbrVo5wmpxDEYAga4dXs6LcPQdydl+U+EVEusE1
         8JfAOr68Z4T5ag9ljD8kv4WXrrKwhzxRmM7ccm+1qm7j0mBzAa9kfott3O6MM6u/G4aD
         4JM96bpHwvft1s7V8iA94s150UON7uoXTl0tXY+Fl+vDBt/TNiR24WqTbRcGtJW6jC/S
         i3CsORga/gMol/8kmSD7cwpgpHgcS5fB2cxEqiB7P3+Vsy4J3tR4/l9IiU38IMdqGTSx
         38xw==
X-Forwarded-Encrypted: i=1; AL+hErGukNMl/7xaxLZCU93NrV/FaiphQ4m/zHly1s+ibqNsNJUQerjsjMfyjCygHKTJrvTcs91JItL59zbRcEA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGG5eMqDEK3ND0HswFT6j3GUm+00LJa/XNOiEZUj1h8h8gJgYSA
	PYsvFecJ2iUnH5YiLJC6EBIbvyPBAvsCLi5k6Hu37oCkzR/9RRAkrP6fiubpr63ovFH2N+udIFp
	juAPGMYRwVg==
X-Received: from dlgv4-n2.prod.google.com ([2002:a05:701a:cb84:20b0:1b9:6547:32d4])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:4651:10b0:1b5:f642:c999
 with SMTP id a92af1059eb24-1b85b3fc599mr1970609c88.26.1797407105898; Tue, 15
 Dec 2026 23:45:05 -0800 (PST)
Date: Tue, 15 Dec 2026 23:44:43 -0800
In-Reply-To: <20261216074458.971558-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216074458.971558-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216074458.971558-3-irogers@google.com>
Subject: [PATCH 02/16] perf cpumap: Make cpu__setup_cpunode_map() idempotent
 and call lazily
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Thomas Falcon <thomas.falcon@intel.com>, 
	Chun-Tse Shao <ctshao@google.com>, Perry Taylor <perry.taylor@intel.com>, 
	Dapeng Mi <dapeng1.mi@intel.com>, Sandipan Das <sandipan.das@amd.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Validate and format the sysfs node path before allocating cpunode_map so
a path-formatting failure cannot leave an unpopulated map behind, and
return early when cpunode_map is already initialized.

Invoke cpu__setup_cpunode_map() lazily from cpu__get_node() if
cpunode_map is NULL so callers such as event parsing can query NUMA node
IDs without requiring an earlier explicit initialization call.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/cpumap.c | 35 ++++++++++++++++++++++++++---------
 1 file changed, 26 insertions(+), 9 deletions(-)

diff --git a/tools/perf/util/cpumap.c b/tools/perf/util/cpumap.c
index d9d7209fe888..c54a0ef778ea 100644
--- a/tools/perf/util/cpumap.c
+++ b/tools/perf/util/cpumap.c
@@ -639,8 +639,10 @@ struct perf_cpu cpu__max_present_cpu(void)
 int cpu__get_node(struct perf_cpu cpu)
 {
 	if (unlikely(cpunode_map == NULL)) {
-		pr_debug("cpu_map not initialized\n");
-		return -1;
+		if (cpu__setup_cpunode_map()) {
+			pr_debug("cpu_map not initialized\n");
+			return -1;
+		}
 	}
 
 	/* cpunode_map allocated for max_cpu_num entries; input may be untrusted */
@@ -669,6 +671,16 @@ static int init_cpunode_map(void)
 	return 0;
 }
 
+/**
+ * cpu__setup_cpunode_map() - Populate the global CPU-to-NUMA-node lookup table.
+ *
+ * Reads /sys/devices/system/node/node* entries to map each CPU ID to its NUMA
+ * node. Safe to call multiple times; subsequent calls return immediately once
+ * the table has been initialized.
+ *
+ * Return: %0 on success (including when sysfs or NUMA node info is absent),
+ *         or %-1 on allocation or path-formatting failure.
+ */
 int cpu__setup_cpunode_map(void)
 {
 	struct dirent *dent1, *dent2;
@@ -679,20 +691,25 @@ int cpu__setup_cpunode_map(void)
 	const char *mnt;
 	int n;
 
+	if (cpunode_map)
+		return 0;
+
+	mnt = sysfs__mountpoint();
+	if (mnt) {
+		n = snprintf(path, PATH_MAX, "%s/devices/system/node", mnt);
+		if (n >= PATH_MAX) {
+			pr_err("sysfs path crossed PATH_MAX(%d) size\n", PATH_MAX);
+			return -1;
+		}
+	}
+
 	/* initialize globals */
 	if (init_cpunode_map())
 		return -1;
 
-	mnt = sysfs__mountpoint();
 	if (!mnt)
 		return 0;
 
-	n = snprintf(path, PATH_MAX, "%s/devices/system/node", mnt);
-	if (n >= PATH_MAX) {
-		pr_err("sysfs path crossed PATH_MAX(%d) size\n", PATH_MAX);
-		return -1;
-	}
-
 	dir1 = opendir(path);
 	if (!dir1)
 		return 0;
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

