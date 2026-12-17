Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523416;
	b=pq4J5hkrWdGIr+2DS/7O+CUbbsZgCR04bzXB05USmTlTWo0SpgQpVKJyozXr4znfp1gd
	 jkk9LN9H/lG4nrWUF8HZRJNLqBtW0h6+8J26lHJX9wjcYDNFR7y5/w0CgLELZARY9kNH/
	 LuPvOsMDlnQw9IIvXBWX1fNyLuy4oNEGlg/pBnpqdnivqWACwLWrGOuOkpUGQRC0572jj
	 qLtUQeSOcaAWLlJEerrlhLRWME1QykuDs9b0vVWdCRZw+H1R6EXCatlfQy5HSr9pHxXFI
	 xObofOqQ/im0NQbcdPcceNLhFSCXhZoT5WubKY6Jtc4e9aF/ftWHZCRJCtF4KWtYk3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523416;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=ju+NezVXs7z49SwW5KLWVFLIjxcttdfS+ez+U+up5gg=;
	b=kNfvJL+Wq6lIt0+gvbMPvUy234b12TSLrAuPc3agHjRTReL60xBJFV0Trk65I7/fjFHl
	 NFJZPXrhIg1WJjNy4k8J9lRQhpIZFMAQme2oqEm7U2HEWAJZdBFUc2uVq1P4NaE3rHky7
	 qHOEDBHjuVriFSpIB91KZYpCR83MK3Cnre52QEOScTkUmYLa7n6owUvEFYLqtWbAyEj5V
	 m3VhJ4K4gC5PyB3mykk/9tLn7feQrlG3OF4a/ZEMBeDdfN5HKiw0+9Y/gTduFkmDjTxEM
	 4cAi2ffg3MGP0aC+blN+EI92kZp5Yf1Inx3ZUOFUc6ZY2Xc5nUlgTMy1voMo6On4pzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=G0c9oOTx;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ABBD960A6F66
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:03:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABBD960A6F66
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=G0c9oOTx
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 6ECBB143D;
	Thu, 17 Dec 2026 08:03:32 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 489643F628;
	Thu, 17 Dec 2026 08:03:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797523415; bh=b/25j4p/xHVP+bxUnPYKrg0B1MtgwrlFodekLXSy1hQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=G0c9oOTxO1NbjVpG2aYLIs2AT1DqyyMyASLrlyIggyo5G3T+0qmZovsmBg9C3av2H
	 YKRjEgM9s1PG0CPWZg7XmQFyuqkxcNKj93LFfD2QY7IzhuHwjjxgpkLAERlupNmi9g
	 JjpxHnES7XU/rH+ztAcOCVuhYDWrzZAoWEeiMkQI=
From: Leo Yan <leo.yan@arm.com>
Date: Thu, 17 Dec 2026 16:02:58 +0000
Subject: [PATCH v3 19/20] coresight: trbe: Keep the perf handle in per-CPU
 data
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-trbe_enable_disable_irq_handle_refactor-v3-19-5dd125dcbc15@arm.com>
References: <20261217-trbe_enable_disable_irq_handle_refactor-v3-0-5dd125dcbc15@arm.com>
In-Reply-To: <20261217-trbe_enable_disable_irq_handle_refactor-v3-0-5dd125dcbc15@arm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Tamas Petz <tamas.petz@arm.com>, Tamas Zsoldos <tamas.zsoldos@arm.com>, 
 Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 coresight@lists.linaro.org, Leo Yan <leo.yan@arm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797523371; l=6457;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=b/25j4p/xHVP+bxUnPYKrg0B1MtgwrlFodekLXSy1hQ=;
 b=ggryjhk/syidPtwc/uWyWDdBNkSTFeG0qXfAMXiM5b1B2ugtDlKGAb8AK/9xBLuWYhRkUCvzo
 4ZMcImnwQ6yDQGcoupIP9H3hpqEOXpwQWO/rue7V83hc3QJMdhxA8xT
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=

Arm SPE owns a per-CPU perf output handle for the PMU lifetime. TRBE
instead receives a handle from CoreSight when enabling its sink.

Store the session handle in trbe_cpudata and pass the CPU data as the
IRQ context. This removes the separate per-CPU array of handle pointers.
Use the CPU data directly to disable TRBE in the IRQ handler and keep
passing the validated perf handle to the overflow and spurious interrupt
handlers.

Allocate the CPU data before registering the IRQ and free it after
releasing the IRQ, keeping the IRQ context valid throughout registration.

Moving the allocation to arm_trbe_probe_irq() removes the only error
return from arm_trbe_probe_coresight(). Make both the CoreSight probe
and removal helpers return void and simplify the probe error path.

Reviewed-by: James Clark <james.clark@linaro.org>
Signed-off-by: Leo Yan <leo.yan@arm.com>
---
 drivers/hwtracing/coresight/coresight-trbe.c | 53 +++++++++++-----------------
 1 file changed, 20 insertions(+), 33 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-trbe.c b/drivers/hwtracing/coresight/coresight-trbe.c
index dda6b3353df22bfe6bb5b52a34b81332cc3cd62d..615432bc883c6ae8aa39c00c2f5e9164667fda52 100644
--- a/drivers/hwtracing/coresight/coresight-trbe.c
+++ b/drivers/hwtracing/coresight/coresight-trbe.c
@@ -139,6 +139,7 @@ struct trbe_save_state {
  * @cpu			- CPU this TRBE belongs to.
  * @mode		- Mode of current operation. (perf/disabled)
  * @buf			- Buffer configuration retained for the enabled session.
+ * @handle		- Perf output handle from successful enable until disable.
  * @drvdata		- TRBE specific drvdata
  * @errata		- Bit map for the errata on this TRBE.
  */
@@ -149,6 +150,7 @@ struct trbe_cpudata {
 	int cpu;
 	enum cs_mode mode;
 	struct trbe_buf *buf;
+	struct perf_output_handle *handle;
 	struct trbe_drvdata *drvdata;
 	struct trbe_save_state save_state;
 	DECLARE_BITMAP(errata, TRBE_ERRATA_MAX);
@@ -156,7 +158,6 @@ struct trbe_cpudata {
 
 struct trbe_drvdata {
 	struct trbe_cpudata __percpu *cpudata;
-	struct perf_output_handle * __percpu *handle;
 	struct hlist_node hotplug_node;
 	int irq;
 	cpumask_t supported_cpus;
@@ -1108,7 +1109,7 @@ static int arm_trbe_enable(struct coresight_device *csdev, enum cs_mode mode,
 		return ret;
 	}
 
-	*this_cpu_ptr(drvdata->handle) = handle;
+	cpudata->handle = handle;
 	cpudata->buf = buf;
 	cpudata->mode = mode;
 	return 0;
@@ -1129,8 +1130,8 @@ static int arm_trbe_disable(struct coresight_device *csdev)
 	trbe_drain_and_disable_local(cpudata);
 	clr_trbe_status();
 
-	*this_cpu_ptr(drvdata->handle) = NULL;
 	buf->cpudata = NULL;
+	cpudata->handle = NULL;
 	cpudata->buf = NULL;
 	cpudata->mode = CS_MODE_DISABLED;
 	return 0;
@@ -1220,9 +1221,8 @@ static u64 cpu_prohibit_trace(void)
 
 static irqreturn_t arm_trbe_irq_handler(int irq, void *dev)
 {
-	struct perf_output_handle **handle_ptr = dev;
-	struct perf_output_handle *handle = *handle_ptr;
-	struct trbe_buf *buf;
+	struct trbe_cpudata *cpudata = dev;
+	struct perf_output_handle *handle = cpudata->handle;
 	enum trbe_fault_action act;
 	u64 status;
 	bool truncated = false;
@@ -1249,8 +1249,7 @@ static irqreturn_t arm_trbe_irq_handler(int irq, void *dev)
 	 * Ensure the trace is visible to the CPUs and
 	 * any external aborts have been resolved.
 	 */
-	buf = etm_perf_sink_config(handle);
-	trbe_drain_and_disable_local(buf->cpudata);
+	trbe_drain_and_disable_local(cpudata);
 	clr_trbe_irq();
 	isb();
 
@@ -1520,14 +1519,10 @@ static void arm_trbe_remove_coresight_cpu(struct trbe_drvdata *drvdata, int cpu)
 	}
 }
 
-static int arm_trbe_probe_coresight(struct trbe_drvdata *drvdata)
+static void arm_trbe_probe_coresight(struct trbe_drvdata *drvdata)
 {
 	int cpu;
 
-	drvdata->cpudata = alloc_percpu(typeof(*drvdata->cpudata));
-	if (!drvdata->cpudata)
-		return -ENOMEM;
-
 	for_each_cpu(cpu, &drvdata->supported_cpus) {
 		/* If we fail to probe the CPU, let us defer it to hotplug callbacks */
 		if (smp_call_function_single(cpu, arm_trbe_probe_cpu, drvdata, 1))
@@ -1537,10 +1532,9 @@ static int arm_trbe_probe_coresight(struct trbe_drvdata *drvdata)
 		if (cpumask_test_cpu(cpu, &drvdata->supported_cpus))
 			smp_call_function_single(cpu, arm_trbe_enable_cpu, drvdata, 1);
 	}
-	return 0;
 }
 
-static int arm_trbe_remove_coresight(struct trbe_drvdata *drvdata)
+static void arm_trbe_remove_coresight(struct trbe_drvdata *drvdata)
 {
 	int cpu;
 
@@ -1548,8 +1542,6 @@ static int arm_trbe_remove_coresight(struct trbe_drvdata *drvdata)
 		smp_call_function_single(cpu, arm_trbe_disable_cpu, drvdata, 1);
 		arm_trbe_remove_coresight_cpu(drvdata, cpu);
 	}
-	free_percpu(drvdata->cpudata);
-	return 0;
 }
 
 static void arm_trbe_probe_hotplugged_cpu(struct trbe_drvdata *drvdata)
@@ -1635,14 +1627,14 @@ static int arm_trbe_probe_irq(struct platform_device *pdev,
 
 	cpumask_copy(&drvdata->supported_cpus, affinity);
 
-	drvdata->handle = alloc_percpu(struct perf_output_handle *);
-	if (!drvdata->handle)
+	drvdata->cpudata = alloc_percpu(typeof(*drvdata->cpudata));
+	if (!drvdata->cpudata)
 		return -ENOMEM;
 
 	ret = request_percpu_irq_affinity(drvdata->irq, arm_trbe_irq_handler, DRVNAME,
-					  affinity, drvdata->handle);
+					  affinity, drvdata->cpudata);
 	if (ret) {
-		free_percpu(drvdata->handle);
+		free_percpu(drvdata->cpudata);
 		return ret;
 	}
 	return 0;
@@ -1650,8 +1642,8 @@ static int arm_trbe_probe_irq(struct platform_device *pdev,
 
 static void arm_trbe_remove_irq(struct trbe_drvdata *drvdata)
 {
-	free_percpu_irq(drvdata->irq, drvdata->handle);
-	free_percpu(drvdata->handle);
+	free_percpu_irq(drvdata->irq, drvdata->cpudata);
+	free_percpu(drvdata->cpudata);
 }
 
 static int arm_trbe_device_probe(struct platform_device *pdev)
@@ -1676,19 +1668,14 @@ static int arm_trbe_device_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
-	ret = arm_trbe_probe_coresight(drvdata);
-	if (ret)
-		goto probe_failed;
+	arm_trbe_probe_coresight(drvdata);
 
 	ret = arm_trbe_probe_cpuhp(drvdata);
-	if (ret)
-		goto cpuhp_failed;
+	if (ret) {
+		arm_trbe_remove_coresight(drvdata);
+		arm_trbe_remove_irq(drvdata);
+	}
 
-	return 0;
-cpuhp_failed:
-	arm_trbe_remove_coresight(drvdata);
-probe_failed:
-	arm_trbe_remove_irq(drvdata);
 	return ret;
 }
 

-- 
2.34.1

