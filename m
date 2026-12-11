Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013372;
	b=GLP1FWLkvVTG+YyqbZkkyBpdyVG+RG1sKwi/9ALQjzXXRLIE/A/DqHZP72oZ2IuPhQms
	 Xu/5CskifAGvD9VpxpjpI2G9qtwD2iQaJzqf87kEze/5y1VebqGKwWRP81hoUPCOGFdXQ
	 10Uo7HrTvZ61Iindd2Ku6aVFdpIJBXZkCS8yXTDXWspLDrpYuDlcks/fwk/s+QSrSwy0a
	 gI2rnonLTbZJm4+G637a2NK7h3r1tXljXB5SZUTH0KU2slhcpjRu/vkJ0jJ7mCkYfqti5
	 yU7nJzAPQZSVMECMOnjrMxAoN6xCe4CdPbNqB/Ibn/J9EqVFNm/FBgDK0RvALoVIyFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013372;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=RBeFtw7uYBc31xd8vpdwgZ4Tr7dl75eIzq2kkl2l3Ck=;
	b=I411e2+n5jJpxDEZb277i8ldBAbVLI0biP4Xm1z07EU0vJP+KjRMlnWMpvE+tBg4SdSM
	 0lcpyJ5Um8zfhGJFAbrePeMzKU5cUbbntXUoNe52eM3K/ssLhWbZFmtSOtgmC0GFesEYq
	 lEVyUjEfuTHFwxhmzNJhHPQbfLJSzvDxdxa/8RtzE9z98Ng2Zpa9Eqh36+g9SqyKI9Y9O
	 r9fO+RGndSV+531E+J8f6EOjexLlMw7c3pQ3cfm8TnQUrQvOOBnUCNKw6nKLdirp3Jlwo
	 EU4OocirkbfsZ3tjFSFd69Mq17m60pWt9ya+XQqGjHs7uCHE4OI7Uq0m3Xyp2jfobTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AzippkJF;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FD2F60A6F54
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:22:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FD2F60A6F54
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AzippkJF
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4e937c5bd4fso955863b6e.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:22:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013370; x=1797618170; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RBeFtw7uYBc31xd8vpdwgZ4Tr7dl75eIzq2kkl2l3Ck=;
        b=AzippkJF8vUwgxsVqMsGqMFLXXZbEFVQ4StbhsKVpVrlaV67XPH/elLSvco6OjNkbK
         tL/gJfW1NR5YRhUoykKTs28d/rAFV/66+Qa1m9or1OYFi8Ubnt70Fps7sMW7ofIwcZYL
         0PRTVH8PpFz4UPIL4dt1rcSW5S5CLHHU0fUPzU3McV071ewfdIUtvZAiXGKNFyMZR1L0
         iM5r/12qRGe/I8XrtOEKf3MPIUkuAJMltvkB7nRXcS7A01ZBwATORv1EJO5G+YU8xZuS
         yI5F5ohJBTMDE+TnHdu2CEKK+ZKNDvi5ODzM8/5XNynoayYUdOJ0aqvN1B3hcGpQPjIK
         dofw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013370; x=1797618170;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RBeFtw7uYBc31xd8vpdwgZ4Tr7dl75eIzq2kkl2l3Ck=;
        b=W4l42vPUn8GWE6s5y/ZoqtPqHQJoyJgFdm3uPWdOvfC/RGrw9hfNnHkoceX1wBdAZN
         PbbeuDllcmxLYypq5ZePXXONHw+f4FEhTtxw3+z0pbc7uXXZhJsuqTcHaltESxeSMfaJ
         oL5rw7vECJTKCeesnsn9Rcb0TLeFr7RJ55sWIJp7RlfMcOfX3AETYrc9awZh6Sr2XjIX
         zpdPSUQIM2Ph40AS4Q/cOgISLsTzrM7u3lXQ65XErqha6nJUFzP7Nv9fnLJ5FV0++wR7
         gWQ0Iov7jQgP5ynfEsdP2O58DlXesU5fTmO66xMqcyJF0ziFM+sew+oW+CkpNBnyGLsK
         E5jw==
X-Forwarded-Encrypted: i=1; AL+hErFUpI7LkyApvN1RKY1k3AcO+4Y6EJ6ACBNnU0QbBUrz+QgY/lrdOolvx78SU/CZzvLyrJK0gIQP30/O6zs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/BOkx/aLBYxBucj1oDtwE878D2IrhOAng9gkWLIudFL+EywlQO
	c/TkSKzwrdW5qtqTWVe2nbM3zxPOFbIic/x5qOkHEgCsMs6tPtmv4QR1xsU2qtshqdtrzR4u3l8
	4BjHBUZjci1E5miZcuO6Y6etkeQ==
X-Received: from ilbej8-n2.prod.google.com ([2002:a05:6e02:4e08:20b0:53e:21cf:3e01])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:c16c:b0:564:48f3:dfa8 with SMTP id 5614622812f47-57fc6272cb3mr3994386b6e.11.1797013370003;
 Fri, 11 Dec 2026 10:22:50 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:17 +0000
In-Reply-To: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211182238.2460233-11-coltonlewis@google.com>
Subject: [PATCH v11 10/31] perf: arm_pmuv3: Expose number of general-purpose
 counters in sysfs
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, Jonathan Corbet <corbet@lwn.net>, 
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, James Clark <james.clark@linaro.org>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Colton Lewis <coltonlewis@google.com>
Content-Type: text/plain; charset="UTF-8"

Expose the number of general-purpose event counters implemented by each
ARMv8 PMUv3 instance at
/sys/bus/event_source/devices/<pmu>/caps/num_counters.

This allows userspace (such as VMMs configuring
KVM_ARM_VCPU_PMU_V3_SET_NR_COUNTERS for a Partitioned PMU on
heterogeneous systems) to query the maximum number of general-purpose
counters for a specific PMU without reading PMCR_EL0.N directly from
EL0.

Suggested-by: James Clark <james.clark@linaro.org>
Tested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 drivers/perf/arm_pmuv3.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/perf/arm_pmuv3.c b/drivers/perf/arm_pmuv3.c
index 667ce27d2347c..1676f13cc7c38 100644
--- a/drivers/perf/arm_pmuv3.c
+++ b/drivers/perf/arm_pmuv3.c
@@ -457,12 +457,26 @@ static ssize_t branches_show(struct device *dev,
 
 static DEVICE_ATTR_RO(branches);
 
+static ssize_t num_counters_show(struct device *dev,
+				 struct device_attribute *attr, char *page)
+{
+	struct pmu *pmu = dev_get_drvdata(dev);
+	struct arm_pmu *cpu_pmu = container_of(pmu, struct arm_pmu, pmu);
+	int nr_cntrs = bitmap_weight(cpu_pmu->cntr_mask,
+				     ARMV8_PMU_MAX_GENERAL_COUNTERS);
+
+	return sysfs_emit(page, "%d\n", nr_cntrs);
+}
+
+static DEVICE_ATTR_RO(num_counters);
+
 static struct attribute *armv8_pmuv3_caps_attrs[] = {
 	&dev_attr_branches.attr,
 	&dev_attr_slots.attr,
 	&dev_attr_bus_slots.attr,
 	&dev_attr_bus_width.attr,
 	&dev_attr_threshold_max.attr,
+	&dev_attr_num_counters.attr,
 	NULL,
 };
 
-- 
2.56.1.987.g2ec0ab4260-goog

