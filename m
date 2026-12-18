Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559448;
	b=sbi3KuhT12QEQfFPFe1rLJQdZYpp6Cg6tSYUKVHK54Ip038ZXIjiY/yrRc4t5qmijj9Y
	 JBNiclBBFsfgy0wG+iU2UkE0c8MDmVZM9pziQ3cziSq+wBiUG4PdxwfQOnH7DCWBmkjVg
	 GtSUE2elaekxG56m3S37hKK+Bp6WBArOXzaS1l4HS+bc/jbD3s8RbJqmNVN0baicoM/HK
	 coqVl1MKpyIf6zjEJ9lhNAgKtB58q6M56JK61s9cwTTo0FtKErsF3AMXH8DqBEwHtw6jW
	 Ffy2pdVJ/Ybu+KBLIUZqRqasKgseQzsyO4xMugVg5y9eI6r+pCJZbw85HofcFq+rnAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559448;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1hXF3ze2EUX/JTYVVbcNUZYrlTPaEzPCJeqZ0re9Gss=;
	b=evU4xJEeZdeQIzUalCOisuKEk9+znZqM8IZ8LcCfoAKjrHskth0Culwxust6JIZL+Q1F
	 AxcJv5WvGSpLmLkiMZ3koWww3jnzbAcBhiHG1zGtBQdgU6GkvOSiMjDzSLAJfY/Bg1YSe
	 0W5V/JexElngxa/DyZ49blQLq9yZwupT5BhMhSt5SFsf9XcwP6AiLXfVBCo8LhD5UBuyn
	 /2LC8zfMW/bgbSSQdcm7Ig3WxR/U4aJhnFHFatTbIN4kVODWU2jZ3x1ttNkYRW3J/w77t
	 4EKCsY3qjjAWJITCzdB7oZMqtUsU8B1bis22Xr91a5j5BbnPuwMLopVMHMsATH6U8DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=dm9YHW2L;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=BFUZDY6X;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD05B606A68E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:03:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD05B606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=dm9YHW2L;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=BFUZDY6X
From: "Ahmed S. Darwish" <darwi@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797559437;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1hXF3ze2EUX/JTYVVbcNUZYrlTPaEzPCJeqZ0re9Gss=;
	b=dm9YHW2LhrLudklYRm/HgD+E70Slw9VeRFytKsMuG9MQMKZrxX2PG+mrwDnVmw1n2Q63z+
	fTyjy+Skni3woE/D26RIa2WkrWZPKxemVY7iymUgP+1y5COo92RGb+VmvjFxNRinpQ5bKE
	nTheXwrSAKjm0UlIq0n4RBxUuuAQqsJY2nkgfG+YDNlJFYV74UbuifmyUujlYB4Fu0W9jY
	sAf57RrCJWyr+cJ1w+x4Zg8rswIMFgPhiblXR2WkIu/5QWArum8WSo9MMdHWtxkMe2UStq
	mbt6puhR3dnoguOtEdFtf5/IeW9+78sfCxPwm9cQX3d8ILDMC+ZBSNYIX/GM3A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797559437;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1hXF3ze2EUX/JTYVVbcNUZYrlTPaEzPCJeqZ0re9Gss=;
	b=BFUZDY6XNIwCV5QkERYJInyUU/360vrwwD4iExQAUFH9fAfP3wMkj+qTqMlMaVlxXv5JTF
	//jkEX/h7+1VXwAQ==
To: Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Ingo Molnar <mingo@redhat.com>
Cc: Thomas Gleixner <tglx@linutronix.de>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	"H. Peter Anvin" <hpa@zytor.com>,
	Christian Ludloff <ludloff@gmail.com>,
	John Ogness <john.ogness@linutronix.de>,
	x86@kernel.org,
	x86-cpuid@lists.linux.dev,
	LKML <linux-kernel@vger.kernel.org>,
	"Ahmed S. Darwish" <darwi@linutronix.de>
Subject: [PATCH v1 07/11] x86/cpuid: Introduce parsed CPUID(0x2) API
Date: Fri, 18 Dec 2026 03:03:24 +0100
Message-ID: <20261218020328.438216-8-darwi@linutronix.de>
In-Reply-To: <20261218020328.438216-1-darwi@linutronix.de>
References: <20261218020328.438216-1-darwi@linutronix.de>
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

Introduce for_each_parsed_cpuid_0x2_desc(), for retrieving parsed
CPUID(0x2) entries as 1-byte descriptors.

This is aimed to replace for_each_cpuid_0x2_desc(), which does direct
CPUID(0x2) queries instead.

Assert that the passed "regs" are the same size as "union leaf_0x2_regs".
Use a size equivalence check, instead of a typeof() check, to give callers
the freedom to either pass a "struct cpuid_regs" pointer or a "struct
leaf_0x2_0" pointer; where both can returned by the parsed CPUID API at
<asm/cpuid/api.h>.  This size comparison matches what other kernel CPUID
APIs do; e.g. cpuid_read() and cpuid_read_subleaf() at <asm/cpuid/api.h>.

Put the size equivalence check inside a GNU statement expression, ({..})
so that it can be placed inside the macro's loop initialization.

Signed-off-by: Ahmed S. Darwish <darwi@linutronix.de>
---
 arch/x86/include/asm/cpuid/api.h | 43 ++++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)

diff --git a/arch/x86/include/asm/cpuid/api.h b/arch/x86/include/asm/cpuid/api.h
index 759b12d94bbf..23a927d39d33 100644
--- a/arch/x86/include/asm/cpuid/api.h
+++ b/arch/x86/include/asm/cpuid/api.h
@@ -529,6 +529,49 @@ static inline bool cpuid_amd_hygon_has_l3_cache(void)
 	__cpuid_table_nr_filled_subleaves(&(_cpuinfo)->cpuid, _leaf, n);	\
 })
 
+/*
+ * Convenience leaf-specific functions (using parsed CPUID data):
+ */
+
+/*
+ * CPUID(0x2)
+ */
+
+/**
+ * for_each_parsed_cpuid_0x2_desc() - Iterator for parsed CPUID(0x2) descriptors
+ * @_regs:   Leaf 0x2 register output, as returned by cpuid_leaf_raw()
+ * @_ptr:  u8 pointer, for macro internal use only
+ * @_desc:  Pointer to parsed descriptor information at each iteration
+ *
+ * Loop over the 1-byte descriptors in the passed CPUID(0x2) output registers
+ * @_regs.  Provide the parsed information for each descriptor through @_desc.
+ *
+ * To handle cache-specific descriptors, switch on @_desc->c_type.  For TLB
+ * descriptors, switch on @_desc->t_type.
+ *
+ * Example usage for cache descriptors::
+ *
+ *	const struct leaf_0x2_table *desc;
+ *	const struct cpuid_regs *regs;
+ *	const u8 *ptr;
+ *
+ *	regs = cpuid_leaf_raw(c, 0x2);
+ *	if (!regs) {
+ *		// Handle error
+ *	}
+ *
+ *	for_each_parsed_cpuid_0x2_desc(regs, ptr, desc) {
+ *		switch (desc->c_type) {
+ *			...
+ *		}
+ *	}
+ */
+#define for_each_parsed_cpuid_0x2_desc(_regs, _ptr, _desc)				\
+	for (({ static_assert(sizeof(*_regs) == sizeof(union leaf_0x2_regs)); }),	\
+	     _ptr = &((const union leaf_0x2_regs *)(_regs))->desc[1];			\
+	     _ptr < &((const union leaf_0x2_regs *)(_regs))->desc[16] && (_desc = &cpuid_0x2_table[*_ptr]);\
+	     _ptr++)
+
 /*
  * CPUID parser exported APIs:
  */
-- 
2.56.1

