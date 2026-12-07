Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670801;
	b=AcVaI2BE75JYD8xAYog+tq6tCoOm8tMa4l3xz7HcnxZF/xgSJTY/WG1+EU6CVFSYPJME
	 rJyQJLPPn2u20Wg5Zp2DJIZcY+XUMGrloSXXgcg0HRWEBGPgfg/buQ66+ztfkva4uWqdD
	 AhcJq19g2DsF1nC/1IliPPjrHeGppvjABjqiB0DPuW5kodAHGXlbtf8gQWmqMZ5Wmc+Of
	 ijgi2wzQWMdv+YJxVvAps+ir1MQyguFdWLtn5OO+bOjawVE7hcueE4McRH1D6VheXaLtO
	 emELwPxuxi/S7KZfZcTNGv45bBjX62/pDO3Oga6mr9fDBYRYU15sjqaEY4YFVt2mRzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670801;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ftbKZjjScAs0vPIwXV2r51ALF33MdOrh1EbfOH53mUU=;
	b=PANChDmqqdQ6cVAtZWU5lVUu/u0G6a7MRoNf8boJMUkAGSEfQZ90IWqbX3HmZvKap2iz
	 f7aVrE2zx4NG3hVM5ytpzFgLepDGWrI3zgwB5FoPJ1GQZ/5lmeK5uYuEDso98g+k9+iD5
	 ey2e3l0UKsxJlWnRshAvtHznuvNL7o4htD/3Z2Ov1GWoB+3/mHg39x0mbtlnOzgQkOPxF
	 ib70oqQfMzn/yWJUgSZWx0Y/M+kDPDc1y0e2er14xZlrux9kc/9EOoYty74K3yxJgtE0U
	 W92mazbcasHDTafWO+8Cj1/wHv8V1KfnO1535TfbWQ2bGUH8Oi/YlTYLYPyAMgfkDmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b="jwp4/37c";
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CB317606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 19:13:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB317606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=jwp4/37c
Received: by linux.microsoft.com (Postfix, from userid 1127)
	id ED4F120B7179; Mon,  7 Dec 2026 11:13:11 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com ED4F120B7179
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796670791;
	bh=ftbKZjjScAs0vPIwXV2r51ALF33MdOrh1EbfOH53mUU=;
	h=From:To:Cc:Subject:Date:From;
	b=jwp4/37cm+Bi9fpuiCS8kYyrCK1ogquTvSY5l31BV8kEM5csbZDXPgwb7lKxbeeTr
	 QEWu+2R3s9aqXTGy+jhn0YuiVLYwHkO9goRYo0KOpymYtMM8svmFfZXa6utnUft9os
	 UlUb4rygY/pAusYOuANs9744vqcK1mPI8zdakyNU=
From: Saurabh Sengar <ssengar@linux.microsoft.com>
To: dennis@kernel.org,
	tj@kernel.org,
	cl@gentwo.org,
	akpm@linux-foundation.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Cc: ssengar@microsoft.com,
	srivatsabhat@microsoft.com,
	jork.loeser@microsoft.com,
	Saurabh Sengar <ssengar@linux.microsoft.com>
Subject: [PATCH] percpu_counter: Compute the batch value only once at boot
Date: Mon,  7 Dec 2026 11:13:09 -0800
Message-ID: <20261207191309.625624-1-ssengar@linux.microsoft.com>
X-Mailer: git-send-email 2.43.7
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

percpu_counter_startup() sets up a hotplug state whose startup callback
recomputes percpu_counter_batch from the number of online CPUs. Setting
up the state runs the callback in the hotplug thread of each online CPU
in turn. Every run stores the same value, but going through all the
CPUs one after the other takes about 40 ms in a VM with 640 vCPUs.

The callback doesn't depend on the CPU it's invoked for, so compute the
batch value once and set up the state without invoking the callback.
Hold the CPU hotplug lock across both, so that no CPU can come online
in between without the batch value being updated.

In the same VM, percpu_counter_startup() then takes less than 1 ms.

Signed-off-by: Saurabh Sengar <ssengar@linux.microsoft.com>
---
 lib/percpu_counter.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/lib/percpu_counter.c b/lib/percpu_counter.c
index 87b261b87b0b..1b02ecf336c9 100644
--- a/lib/percpu_counter.c
+++ b/lib/percpu_counter.c
@@ -401,8 +401,16 @@ static int __init percpu_counter_startup(void)
 {
 	int ret;
 
-	ret = cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "lib/percpu_cnt:online",
-				compute_batch_value, NULL);
+	/*
+	 * compute_batch_value() doesn't depend on the CPU it's invoked for,
+	 * so call it once instead of on each online CPU.
+	 */
+	cpus_read_lock();
+	compute_batch_value(0);
+	ret = cpuhp_setup_state_nocalls_cpuslocked(CPUHP_AP_ONLINE_DYN,
+						   "lib/percpu_cnt:online",
+						   compute_batch_value, NULL);
+	cpus_read_unlock();
 	WARN_ON(ret < 0);
 	ret = cpuhp_setup_state_nocalls(CPUHP_PERCPU_CNT_DEAD,
 					"lib/percpu_cnt:dead", NULL,

base-commit: fd971297c11afb472a377ace9708fb8d84dc11b9
-- 
2.43.0

