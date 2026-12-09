Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841539;
	b=Aa79S7dYszs3zO+Efmuu/Lt1tkq4nwhDiml7vFmN6Aqk0sXF/SCRaBrsD4IJNjNydPGQ
	 LWNFaAvytLwDbPAQjldLN6LWa9GFmJuTjXnUkOSZCuezi2HatL1N0GJMQM5ogHcI59NMi
	 5qUDvkUzTzUV1ssUQbldZ2gbaXjU/sRmUb1FS7hOnNw0S0aXsCnu4u0Q/cOBDL60Yat39
	 KEX6CXBM/R+SAtmZ2feLkiVcEPAxBVx8jH7Dz4MmUtNXdTYGU7bTTMOkYxfwOtoDIlpfH
	 ebUYnQv79UXrgbdUh+CBTH5Qyy95PKVx6QymhtfyviFULXc2BXOhRHFXsLyqvAQotvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841539;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=2EzEc23UqAH4qLNZhMbi+vDZ7wtUHPIC66uUaJreSL0=;
	b=CXPKv8egG7UmFng3LkeQqtb1gGMzWWWxXBswGAVshg01DShYDn54zSZ+dJ4OgXw+ckbB
	 NH2YPKiwM/Aw7lm45fdkkKqNf4WcHCANdQa9lNRi/ghvkOMzsLZCeyn6Fy025dwwzKoT9
	 4jXM/bPI1incj89Qz5sCCAZa2YN8ttJw08QmcKBLppEENfbpJ+wWr0Hk0v3BRjlA8r/Y4
	 GMjlvE2SanmJacQp+2T2DP00TOTvL7XY7VpXObbkkvoVmqMtxxEH3l2Otp6djw1icaB02
	 t7MFRqVUiphL6f+3e/VZDLx3yYo7pwNtRSCGg0BlTV/S06MD+kcUKTUyyzQgpPJsxTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=RgDcM45a;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2F8C7606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 18:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F8C7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=RgDcM45a
Received: by linux.microsoft.com (Postfix, from userid 1127)
	id 9E85A20B7166; Wed,  9 Dec 2026 10:38:55 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 9E85A20B7166
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796841535;
	bh=2EzEc23UqAH4qLNZhMbi+vDZ7wtUHPIC66uUaJreSL0=;
	h=From:To:Cc:Subject:Date:From;
	b=RgDcM45a0+XU+xoEg+dgX/gaHh9EdcxpyAruAIUeWPrpMWe3Kj2XMwhcGqoD0JwCW
	 6TGBEMGVRuMxExUFnoZFHW/UH5/i2D/I7tiwt5jfKPBB+reQzsAOXjjaJQqTp5Ez7m
	 qo9whOjciWW0wuzDO8dRHmZ1vqU+DhNKODha/gTw=
From: Saurabh Sengar <ssengar@linux.microsoft.com>
To: peterz@infradead.org,
	jpoimboe@kernel.org,
	jbaron@akamai.com,
	aliceryhl@google.com,
	rostedt@goodmis.org,
	ardb@kernel.org,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	hpa@zytor.com,
	linux-kernel@vger.kernel.org
Cc: ssengar@microsoft.com, srivatsa@csail.mit.edu,
	"mailto:jloeser"@linux.microsoft.com,
	Saurabh Sengar <ssengar@linux.microsoft.com>
Subject: [PATCH] static_call, x86: Batch static_call text_poke updates
Date: Wed,  9 Dec 2026 10:38:47 -0800
Message-ID: <20261209183846.1067377-2-ssengar@linux.microsoft.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6816; h=from:subject; bh=oTa3bW8JLExhEGdLcCVc47/48/+F9c/vH9uMkCJ8aNk=; b=owGbwMvMwCEWLbPt5a+0zmWMp9WSGLIlF5hPfF5drX2kZ+Gsqbc/hqs4PG9g4jLN2POOtf9rCp9d 2k3JjlIWBjEOBlkxRZa+lVlnOmr/FwedmuUJM4eVCWQIAxenAExkby4jw53bFZ2elmvlHtaqtKlEqR utNlTcdSVkoUMA86aPBkZX6xkZTtZrVpyXfrnwyROFpsonVpL+WoKrKtX2PVM9ud+eecI6bgA=
X-Developer-Key: i=ssengar@linux.microsoft.com; a=openpgp; fpr=3F2932AC0DF7420672238910E09B0C5566708427
Content-Transfer-Encoding: 8bit

__static_call_update() patches each inline call site for a key one at a
time via arch_static_call_transform(). On x86, once the system is past
SYSTEM_BOOTING, arch_static_call_transform() uses smp_text_poke_single(),
which flushes a single-entry text_poke batch and broadcasts multiple
do_sync_core() IPIs to all online CPUs per call site.

Batch the inline call-site updates in __static_call_update() using
begin/queue/end hooks modeled after jump_label, and sort call sites
within the same key by address so they are queued in the ascending order
expected by smp_text_poke_batch_add().

On a 640-vCPU x86_64 VM, this cuts do_initcalls() time by 115 ms (1653 ms
to 1538 ms), mostly in sha1_mod_init(), sha256_mod_init(), and
sha512_mod_init().

Signed-off-by: Saurabh Sengar <ssengar@linux.microsoft.com>
---
 arch/x86/include/asm/static_call.h |  2 ++
 arch/x86/kernel/static_call.c      | 38 ++++++++++++++++++++++++++----
 include/linux/static_call.h        | 15 ++++++++++++
 kernel/static_call_inline.c        | 16 ++++++++++---
 4 files changed, 63 insertions(+), 8 deletions(-)

diff --git a/arch/x86/include/asm/static_call.h b/arch/x86/include/asm/static_call.h
index 4cd725a8fe91..f59ea315213d 100644
--- a/arch/x86/include/asm/static_call.h
+++ b/arch/x86/include/asm/static_call.h
@@ -31,6 +31,8 @@
  * 3 byte signature identifying static call trampolines. Also see tramp_ud[]
  * and __static_call_fixup().
  */
+#define HAVE_STATIC_CALL_BATCH
+
 #define __ARCH_DEFINE_STATIC_CALL_TRAMP(name, insns)			\
 	asm(".pushsection .static_call.text, \"ax\"		\n"	\
 	    ".align 4						\n"	\
diff --git a/arch/x86/kernel/static_call.c b/arch/x86/kernel/static_call.c
index bab9406e6d6a..3af8931e6f63 100644
--- a/arch/x86/kernel/static_call.c
+++ b/arch/x86/kernel/static_call.c
@@ -73,7 +73,7 @@ asm (".global __static_call_return\n\t"
      ".size __static_call_return, . - __static_call_return \n\t");
 
 static void __ref __static_call_transform(void *insn, enum insn_type type,
-					  void *func, bool modinit)
+					  void *func, bool modinit, bool queue)
 {
 	const void *emulate = NULL;
 	int size = CALL_INSN_SIZE;
@@ -139,7 +139,10 @@ static void __ref __static_call_transform(void *insn, enum insn_type type,
 	if (system_state == SYSTEM_BOOTING || modinit)
 		return text_poke_early(insn, code, size);
 
-	smp_text_poke_single(insn, code, size, emulate);
+	if (queue)
+		smp_text_poke_batch_add(insn, code, size, emulate);
+	else
+		smp_text_poke_single(insn, code, size, emulate);
 }
 
 static void __static_call_validate(u8 *insn, bool tail, bool tramp)
@@ -196,18 +199,43 @@ void arch_static_call_transform(void *site, void *tramp, void *func, bool tail)
 
 	if (tramp && !site) {
 		__static_call_validate(tramp, true, true);
-		__static_call_transform(tramp, __sc_insn(!func, true), func, false);
+		__static_call_transform(tramp, __sc_insn(!func, true), func,
+					false, false);
 	}
 
 	if (IS_ENABLED(CONFIG_HAVE_STATIC_CALL_INLINE) && site) {
 		__static_call_validate(site, tail, false);
-		__static_call_transform(site, __sc_insn(!func, tail), func, false);
+		__static_call_transform(site, __sc_insn(!func, tail), func,
+					false, false);
 	}
 
 	mutex_unlock(&text_mutex);
 }
 EXPORT_SYMBOL_GPL(arch_static_call_transform);
 
+void arch_static_call_transform_begin(void)
+{
+	mutex_lock(&text_mutex);
+}
+
+void arch_static_call_transform_queue(void *site, void *tramp, void *func,
+				      bool tail)
+{
+	lockdep_assert_held(&text_mutex);
+
+	if (IS_ENABLED(CONFIG_HAVE_STATIC_CALL_INLINE) && site) {
+		__static_call_validate(site, tail, false);
+		__static_call_transform(site, __sc_insn(!func, tail), func,
+					false, true);
+	}
+}
+
+void arch_static_call_transform_end(void)
+{
+	smp_text_poke_batch_finish();
+	mutex_unlock(&text_mutex);
+}
+
 noinstr void __static_call_update_early(void *tramp, void *func)
 {
 	BUG_ON(system_state != SYSTEM_BOOTING);
@@ -250,7 +278,7 @@ bool __static_call_fixup(void *tramp, u8 op, void *dest)
 
 	mutex_lock(&text_mutex);
 	if (op == RET_INSN_OPCODE || dest == &__x86_return_thunk)
-		__static_call_transform(tramp, RET, NULL, true);
+		__static_call_transform(tramp, RET, NULL, true, false);
 	mutex_unlock(&text_mutex);
 
 	return true;
diff --git a/include/linux/static_call.h b/include/linux/static_call.h
index 78a77a4ae0ea..b7c0a97749cf 100644
--- a/include/linux/static_call.h
+++ b/include/linux/static_call.h
@@ -143,6 +143,21 @@
  */
 extern void arch_static_call_transform(void *site, void *tramp, void *func, bool tail);
 
+#ifdef HAVE_STATIC_CALL_BATCH
+void arch_static_call_transform_begin(void);
+void arch_static_call_transform_queue(void *site, void *tramp, void *func, bool tail);
+void arch_static_call_transform_end(void);
+#else
+static inline void arch_static_call_transform_begin(void) { }
+
+static inline void arch_static_call_transform_queue(void *site, void *tramp, void *func, bool tail)
+{
+	arch_static_call_transform(site, tramp, func, tail);
+}
+
+static inline void arch_static_call_transform_end(void) { }
+#endif
+
 #define STATIC_CALL_TRAMP_ADDR(name) &STATIC_CALL_TRAMP(name)
 
 #else
diff --git a/kernel/static_call_inline.c b/kernel/static_call_inline.c
index 2b6a0d99cdbe..72ec5f2e63a8 100644
--- a/kernel/static_call_inline.c
+++ b/kernel/static_call_inline.c
@@ -41,7 +41,7 @@ static void static_call_unlock(void)
 	mutex_unlock(&static_call_mutex);
 }
 
-static inline void *static_call_addr(struct static_call_site *site)
+static inline void *static_call_addr(const struct static_call_site *site)
 {
 	return (void *)((long)site->addr + (long)&site->addr);
 }
@@ -86,6 +86,12 @@ static int static_call_site_cmp(const void *_a, const void *_b)
 	if (key_a > key_b)
 		return 1;
 
+	if (static_call_addr(a) < static_call_addr(b))
+		return -1;
+
+	if (static_call_addr(a) > static_call_addr(b))
+		return 1;
+
 	return 0;
 }
 
@@ -159,6 +165,8 @@ void __static_call_update(struct static_call_key *key, void *tramp, void *func)
 		.sites = static_call_key_sites(key),
 	};
 
+	arch_static_call_transform_begin();
+
 	for (site_mod = &first; site_mod; site_mod = site_mod->next) {
 		bool init = system_state < SYSTEM_RUNNING;
 		struct module *mod = site_mod->mod;
@@ -206,11 +214,13 @@ void __static_call_update(struct static_call_key *key, void *tramp, void *func)
 				continue;
 			}
 
-			arch_static_call_transform(site_addr, tramp, func,
-						   static_call_is_tail(site));
+			arch_static_call_transform_queue(site_addr, tramp, func,
+							 static_call_is_tail(site));
 		}
 	}
 
+	arch_static_call_transform_end();
+
 done:
 	static_call_unlock();
 	cpus_read_unlock();
-- 
2.43.0

