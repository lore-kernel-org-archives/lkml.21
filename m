Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873090;
	b=qbH8RYWIbg9hRhxmPlWMPFY4fdo38jIkRCrX+2ApOPU0KBtTmLaFKzZjbgU5seo4cyXD
	 9Qog5NKbKHJ8evKEhZM30ESRsS8txUZn0Diu1gfwv7eDPN1VyeobtQ8tqfz79ahZs780d
	 q808ChlvlRBoXbDx85XOWXZBWnbP6M6MRySmvtLNxTbIA5wLq/Y4JgDZ+vwOND7QH4MSY
	 ir8i6l1XVdb0nM7BCf/KjSr6SIMu1Af3BYf2a3UwA+pVwywxHwNm8eyYzcfLbUXhu1ru6
	 3ClU1/aTF2b/oEG+DQUV2rUUDayqQ+VVbE8vts/WK6yY/Z1sVy/BAVdCj9DI0umwvVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873090;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=hRnSmsd9oZRXS9Jusa6EgXx9fj/gnScLGrAIlSCCzjE=;
	b=vWAjCmmtIOG9A0Vrp/6tqVqNeverOmf1OxIUqiOxEB/6BsY/iMArof8F5Sq0UZ+IxNSg
	 PvqMYNs0rsr/z+YGIyHyggBHH2330d3lA6w8VY5erlXE1ZebVbjJoqukUokuEZEOyTdHg
	 jx7wdZNzwYpmXEVzrLnQh31Gzhqz0jhh5bN09Piy+5Os2BiW4wGjfYURFwL/YWVtL+sWi
	 d6M0lT7DnPGVJU8KRcEQNT7O6fXdYrFsKb9d3tTHFPb81CX0h6+27BgJDzS17nsNZ+Gxo
	 jUyQJByDgJiMw8vy15flaelknfGlK9XTPFMEqX1/j5/buMDya9ZxJX2QDETvI1tACXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gDItvogK;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 853E5606A6A0
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:24:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 853E5606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gDItvogK
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b890462b83so1087863a91.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 19:24:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796873090; x=1797477890; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hRnSmsd9oZRXS9Jusa6EgXx9fj/gnScLGrAIlSCCzjE=;
        b=gDItvogKFNFI9mASU9e6BRu4rgVCLfHVYO5x59FaUU4vad9MtXeROASU/lt28fSWLv
         1t5ejQw7A6zdlJ8Fd6N351EGiA4zjtVxrZPpTS5xjIIKXfJlQY6Z2ws9ENv9wyZq4K+f
         9JlQ+SQZiB+Y9nL7dspDR4xR0lcZOvXam+CQ6C2q0/A6ovCAhKqVwEvzVlNvQtIX1dlf
         HPRSeafagm5d+UG7Vu/oobRsIi95+EumHNlbJwvEb7dDS8r4G0+wnH9llg+9j2oIq3Zo
         betqZivxS0OrGQXvcBwmrxxU+ESYwsEO60ry5cuFKt9xnVI8K7p3G3+YwO4dHJ0XmHWm
         oaUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873090; x=1797477890;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hRnSmsd9oZRXS9Jusa6EgXx9fj/gnScLGrAIlSCCzjE=;
        b=kstwrVpH+GKyXpZRNhsnTCslIUg7nx9Xg4r4rtbPslhhnucvOY4kTA2xRdfGs8PjBe
         BcIidsjmqy/uYAKsMEd705uG5i6c8ajslWdGCgq0lnRY+MCXXV5+JSiIxGkqYDTmT9WE
         sVZ7P9wz3JMY3Mny8w5LoasDxbudpm5bKNy7Ba/1ynP7Praam8KaqyMnfWdJZLKW6NAm
         4wmnv84HiJiETB6UqtlmPAPSuY9F7ba3jVjYACS/qbYYjoc3fy5OF6FOOQEtkZuTNvgm
         Lj0FxSqtnfy8eyxzswH3KoJW8gKWVAhN2uX6HaNY43cDLw5YoPg0Pg6fa+2vy89WNH0d
         6nKA==
X-Forwarded-Encrypted: i=1; AL+hErFiYHgUX6MbF3gqMHGRssT9m1IJr/dZ/U/+qIgNMCPe7l/OHpN+cnCPBuDkX5zEaRfS7+L+Q1cm7u+SKS8=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1vvM+e0Ing2irRsB92PIOEA7Sj8vPXAoWsYg7zMDoLN7dNl0r
	mYUCbe8ImDY1u49bdX9zvIto7C2MIAxln/KCnHIh63UqACTEAooCi6fl3pkse8d8h68vShkJGNp
	yZt5k/nHqxXK5ZrmEimO1yA==
X-Received: from pjbnu10.prod.google.com ([2002:a17:90b:1b0a:b0:3b5:ec72:8a6c])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:3a05:b0:3b3:b632:7f1b with SMTP id 98e67ed59e1d1-3b86f35a6f1mr5161512a91.12.1796873089582;
 Wed, 09 Dec 2026 19:24:49 -0800 (PST)
Date: Thu, 10 Dec 2026 03:24:16 +0000
In-Reply-To: <20261210032427.1373164-1-jthoughton@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261210032427.1373164-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210032427.1373164-9-jthoughton@google.com>
Subject: [PATCH v5 08/18] arm64: Add bbm_through_af capability
From: James Houghton <jthoughton@google.com>
To: Will Deacon <will@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Andrew Morton <akpm@linux-foundation.org>
Cc: Kefeng Wang <wangkefeng.wang@huawei.com>, Nikos Nikoleris <nikos.nikoleris@arm.com>, 
	Linu Cherian <linu.cherian@arm.com>, Mark Rutland <mark.rutland@arm.com>, 
	David Hildenbrand <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, 
	Nanyong Sun <sunnanyong@huawei.com>, Yu Zhao <yuzhao@google.com>, 
	Frank van der Linden <fvdl@google.com>, David Rientjes <rientjes@google.com>, 
	James Houghton <jthoughton@google.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"

HVO requires BBM Level 3 for the block -> table transitions when
optimizing the vmemmap, and it requires hardware AF management to avoid
taking page faults on the !AF translation that is installed as part of
the RW table -> RO + new OA table transitions.

Call this requirement "BBM through AF"; i.e., all CPUs support BBM-less,
in-place TTD updates. All CPUs must support it for the kernel to use it,
and BBML3 support may only be known from a CPU's MIDR, so model this as
an early local CPU feature: it is checked on every early CPU, and if it
is enabled, late CPUs that lack it are rejected.

It may seem odd to check for HVO support directly in bbm_through_af().
If this weren't done, any system with mismatched HW AF will no longer be
able to start late CPUs that are missing HW AF if all early CPUs have HW
AF (and BBML3).

This depends on HVO enablement not changing after boot, so select
ARCH_HUGETLB_VMEMMAP_OPTIMIZATION_SYSCTL_RO.

To know whether HVO has been requested, parse hugetlb_free_vmemmap= here
as well. Early parameters are parsed in setup_arch(), before the boot
CPU's features are detected, and all early parameter handlers with a
matching name are called, so this does not interfere with HugeTLB's own
handling of the parameter.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 arch/arm64/Kconfig                  |  1 +
 arch/arm64/include/asm/cpufeature.h |  5 +++
 arch/arm64/kernel/cpufeature.c      | 50 +++++++++++++++++++++++++++++
 arch/arm64/tools/cpucaps            |  1 +
 4 files changed, 57 insertions(+)

diff --git a/arch/arm64/Kconfig b/arch/arm64/Kconfig
index 9b08b2457a55..4cce60c2de66 100644
--- a/arch/arm64/Kconfig
+++ b/arch/arm64/Kconfig
@@ -61,6 +61,7 @@ config ARM64
 	select ARCH_HAVE_ELF_PROT
 	select ARCH_HAVE_NMI_SAFE_CMPXCHG
 	select ARCH_HAVE_TRACE_MMIO_ACCESS
+	select ARCH_HUGETLB_VMEMMAP_OPTIMIZATION_SYSCTL_RO
 	select ARCH_KEEP_MEMBLOCK
 	select ARCH_MHP_MEMMAP_ON_MEMORY_ENABLE
 	select ARCH_USE_CMPXCHG_LOCKREF
diff --git a/arch/arm64/include/asm/cpufeature.h b/arch/arm64/include/asm/cpufeature.h
index 7d7b8eb7f72f..4434bec2cbd5 100644
--- a/arch/arm64/include/asm/cpufeature.h
+++ b/arch/arm64/include/asm/cpufeature.h
@@ -914,6 +914,11 @@ static inline bool system_supports_bbml3(void)
 	return alternative_has_cap_unlikely(ARM64_HAS_BBML3);
 }
 
+static inline bool system_supports_bbm_through_af(void)
+{
+	return alternative_has_cap_unlikely(ARM64_HAS_BBM_THROUGH_AF);
+}
+
 int do_emulate_mrs(struct pt_regs *regs, u32 sys_reg, u32 rt);
 bool try_emulate_mrs(struct pt_regs *regs, u32 isn);
 
diff --git a/arch/arm64/kernel/cpufeature.c b/arch/arm64/kernel/cpufeature.c
index 866385b490eb..5259c620c0ac 100644
--- a/arch/arm64/kernel/cpufeature.c
+++ b/arch/arm64/kernel/cpufeature.c
@@ -2041,6 +2041,49 @@ static bool has_bbml3(const struct arm64_cpu_capabilities *caps, int scope)
 	return cpu_supports_bbml3();
 }
 
+/*
+ * Whether HVO has been requested with hugetlb_free_vmemmap=. This duplicates
+ * the parsing in mm/hugetlb_vmemmap.c, and the two must be kept in sync.
+ * Early parameters are parsed before the boot CPU's features are detected,
+ * and the HVO sysctl is read-only on arm64, so this reflects whether HVO is
+ * enabled for the lifetime of the system.
+ */
+static bool hvo_requested __ro_after_init =
+	IS_ENABLED(CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP_DEFAULT_ON);
+
+#ifdef CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP
+static int __init hvo_requested_param(char *buf)
+{
+	return kstrtobool(buf, &hvo_requested);
+}
+early_param("hugetlb_free_vmemmap", hvo_requested_param);
+#endif
+
+static bool has_bbm_through_af(const struct arm64_cpu_capabilities *caps, int scope)
+{
+	/* The kernel only enables HW AF updates with CONFIG_ARM64_HW_AFDBM. */
+	if (!IS_ENABLED(CONFIG_ARM64_HW_AFDBM))
+		return false;
+
+	/*
+	 * BBM-through-AF is only needed for HVO. If HVO is not in use, don't
+	 * penalize systems with mismatched support.
+	 */
+	if (!hvo_requested) {
+		/* Only valid if HVO cannot be enabled later via the sysctl. */
+		BUILD_BUG_ON(!IS_ENABLED(CONFIG_ARCH_HUGETLB_VMEMMAP_OPTIMIZATION_SYSCTL_RO));
+		return false;
+	}
+
+	/*
+	 * We need BBML3 to support Block -> Table transitions without taking
+	 * faults, and we need HW AF support to support changing the OA without
+	 * taking faults. Both are properties of the local CPU (BBML3 support
+	 * may only be known from its MIDR), so this is checked on every CPU.
+	 */
+	return cpu_supports_bbml3() && has_cpuid_feature(caps, scope);
+}
+
 static void cpu_enable_pan(const struct arm64_cpu_capabilities *__unused)
 {
 	/*
@@ -2962,6 +3005,13 @@ static const struct arm64_cpu_capabilities arm64_features[] = {
 		.type = ARM64_CPUCAP_EARLY_LOCAL_CPU_FEATURE,
 		.matches = has_bbml3,
 	},
+	{
+		.desc = "BBM-less TTD updates via Access Flag",
+		.capability = ARM64_HAS_BBM_THROUGH_AF,
+		.type = ARM64_CPUCAP_EARLY_LOCAL_CPU_FEATURE,
+		.matches = has_bbm_through_af,
+		ARM64_CPUID_FIELDS(ID_AA64MMFR1_EL1, HAFDBS, AF)
+	},
 	{
 		.desc = "52-bit Virtual-Physical Addressing for S1 and S2 (LPA2)",
 		.capability = ARM64_HAS_LPA2,
diff --git a/arch/arm64/tools/cpucaps b/arch/arm64/tools/cpucaps
index a0a0ee33fd09..d7d4ab9d07dd 100644
--- a/arch/arm64/tools/cpucaps
+++ b/arch/arm64/tools/cpucaps
@@ -15,6 +15,7 @@ HAS_ADDRESS_AUTH_IMP_DEF
 HAS_AMU_EXTN
 HAS_ARMv8_4_TTL
 HAS_BBML3
+HAS_BBM_THROUGH_AF
 HAS_CACHE_DIC
 HAS_CACHE_IDC
 HAS_CNP
-- 
2.56.1.987.g2ec0ab4260-goog

