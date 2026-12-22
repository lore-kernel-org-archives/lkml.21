Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960674;
	b=nfrtAtPaTBEj39OS7WN2TbRX9I4lYIxeTl0NYl1YdlpMhg8rR/E7W69c9EMeM3ulHYmx
	 lXRs81gmw+W/79gPtFR509Y0GbibNEaZI4vdjjT6veGhRJe0o45PQPcUjs4gh9Xyq5Ej5
	 kIHOV2RV2NdpNLFRYmCO12z7fTIam5y6GJC71x8jhrGsT1LjsBPA39u7CFsZzH0iZE+kP
	 J5okbtn1pttT3G1Moh8zsc6An7+e5A7sPy1bXK0W/TnNiz12mkDHs4sRHCTHkiYK0Ebvs
	 k6QVJW027KozgwINpqVxpc905c0uuV6bkT2Fyi/HbJnF9fVjp2ffaM+vON87G5Vzudg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eS0IF53rcjFYgITrFX0jN9nNV4x6BHkLElF6cdG61G0=;
	b=HERS7ngW9l5Ka9j5WLpnJ8e2sAeWqfEr9PG4MKNfNy7PjSecA9d/htjO8D2riJNhWxYV
	 FhVncAEdruDfufsdRmkaFLAxsTZQBc3CVZYa6OcjtrdExpxL7FL6kFBkKHmP+xp9SYu21
	 trQKh/DOQkxVZt03tkBuQeFnmflPz7dxKrL5P4Za1t40hTXVKmNWRr7QYydGXpg9IMSs2
	 Mdstn+garO86+OsnRskeS1hANr5h+izrgM5+5EVKCMFI9RSVqoZbal+JqMjGKeFAkmkwR
	 jtL+nje3H77yDkzv/eUA7Dj1gi/byoFN1BUHUvS0JnuXdXdw7LOaJLXq/rz7Hwyu1iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hFzAZqkO;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BED62606A339
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:31:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BED62606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hFzAZqkO
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ed8035ab61so741590f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:31:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797960672; x=1798565472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eS0IF53rcjFYgITrFX0jN9nNV4x6BHkLElF6cdG61G0=;
        b=hFzAZqkOj5bilj82KDixNtAMtfb4T86noDCtnZTJ4JK5OvjvBM3zDnQY9dOUPZps4C
         WJvIFkBOyn6x9P0rooebusi8pe6EGLstP19YpNN3hnunhkOK1u79jZUs7G4f8vDdho68
         x8h37yeGEuMY1Tbkob3pn1KhJz9yUiqKhakIGb18kNjx0/1RGRkpM0HwEI8vYwpgOWbu
         oej5+1LokbZGmuVsSpx1/VxFAbJpgXh8vu/BcBkg35vv9kvA+kJuADJCJbEBcaP+9H8T
         NAurQUXvxn1HlW5JSrdr+mp66GXqTAd4dm6bjNCnGFE3wxp7DCppoysMi5JvMBvuIorc
         jLsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960672; x=1798565472;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eS0IF53rcjFYgITrFX0jN9nNV4x6BHkLElF6cdG61G0=;
        b=bQNy2AzcMS33Bg1w2sAaOt1l6kjmpWg4N72SfeiZYcw+NYffSgnhLqiJeu9DOcyU8u
         +P7X7hUxljSDv7VSvDSYQLVQEgsHVgaMUvEcJGt09VeiMth03vX1rn+5z2wn8PaDPoSF
         vC9PsSw0YanPRBBFFNlQO2pZdKjCze8JaPxjC+enLJGgBwApCAT9TMQZB6dowAx/MxHS
         3Nq+5FkU/AW9uwPnxCRvVug6GvrSOMiO3ZZGK0YaVIS1bSDrTlUjjfbDYZulRQOulxUg
         fFQidAgfKitl/Kv8uZY0OSBpvz/6XU+cJoLoQGCx6fMkXIk6a05wm5zr9z8twgRWoc6n
         jqSA==
X-Forwarded-Encrypted: i=1; AL+hErGG4W8/BDoKJQICi6HvdN9pG4qya071bm3N2CQyYB7VELCjW65RrOmlhKjaKD/9QyxfXT94Ad7jtLaiWpY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtk/ytMJ/H+wife2QQN6MfJRedYPrY1PxmaT0fZerSvezYOOnr
	vU3qZACQedCpKiLGrTztQJig5yG7ogYGOSLSZIkOq5iw6apdN+kfU+l0
X-Gm-Gg: AZFdTZeLHvYfPWSgD+CzYq1S9HyKmOmJpCUzGVOzRM1y2cha8KVdbkX+PHQzxtFX275
	JGKUn9O9i9bxpYVq7yFypYGbH68FmADsKt86CvuUKkFbg40gHCb+lEmInTb5XCfD84RdX8pwuz2
	Wx528SLdUXlmOdh+PU95hnaVpMGyOEsqQt1fdSSuxMmNCk02Zc8EDFqxYcdfX0xB6Pt/vvKw/sm
	YLS+/j3v3fWdIJ5IYtQjW1TwjmkFzL/wZKkaHIFgV8RKbiZlf0HEwzsIu1aP5ljHK3ICFopcwbQ
	GBJWOGokN4/m9FB6yqa6C814KENIyMteuStv5lspz/y48bekoqGYj4YudaU+WLIONWI8riacDjF
	6GiqN2IUmzG4WVIYowM+Z2HhSHZwifH1bTUY2dUmMvqIyS4cNJAMZRKNpqMpSYiKVExFrIKaED6
	+u/0A6ZBqZrIatHSCCv8NZk6gS2nA8RUzyteIXAqk6tHZuHKKALUaC94n2u39g6SaL41XBIkarS
	RU5YBNoqwgxj2UHk2p1bgd/a45KPlOIBeL97z2zHgzW5Z/m2iSi3yPJSozUE9avmVaBX48ApYuF
	SufImcWXgTLPEpQ5lOJln1OMYcJQBn1uQIUDAisKiq8cf5EXSgYuNokRGYWE3p61IU89zT7Niwv
	xB26BMXZv1lheMAa3a3RmnGGveOKzhO/Lgn+X1uyKf0/gndSlqKoh5q5c
X-Received: by 2002:adf:e197:0:b0:4ce:6b61:1405 with SMTP id ffacd0b85a97d-4eff79baaa5mr7813846f8f.1.1797960672007;
        Tue, 22 Dec 2026 09:31:12 -0800 (PST)
Received: from ypw-gentoo.ts.ypw.org.il ([46.121.7.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efbba2373fsm18050585f8f.27.2026.12.22.09.30.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:31:11 -0800 (PST)
From: Yehoshua P Wallach <yehoshuapw@gmail.com>
To: bpf@vger.kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org
Cc: martin.lau@linux.dev,
	eddyz87@gmail.com,
	memxor@gmail.com,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	peterz@infradead.org,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	x86@kernel.org,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	jpoimboe@kernel.org,
	xukuohai@huaweicloud.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	naveen@kernel.org,
	mbenes@suse.cz,
	pmladek@suse.com,
	joe.lawrence@redhat.com,
	linux-trace-kernel@vger.kernel.org,
	live-patching@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH bpf 1/2] bpf, x86: Do not reach the traced function via call *%rbx
Date: Tue, 22 Dec 2026 19:30:17 +0200
Message-ID: <20261222173018.679096-2-yehoshuapw@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222173018.679096-1-yehoshuapw@gmail.com>
References: <20261222173018.679096-1-yehoshuapw@gmail.com>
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

When a fexit or fmod_ret trampoline shares a function with an IPMODIFY
ftrace_ops (livepatch, a kprobe with a post_handler, fail_function), it
is built with BPF_TRAMP_F_ORIG_STACK and calls the original function
through its own return address, i.e. wherever ftrace_regs_caller left
regs->ip:

	mov 8(%rbp), %rbx
	call *%rbx

With IBT enforced that is an indirect call to an address that is often
not a valid target:

 - func+9 (after the ENDBR and the __fentry__ call), which is where a
   kprobe post_handler leaves regs->ip, and where livepatch leaves it
   for tasks in the unpatched state during a transition and for the
   nop functions of an atomic-replace patch;
 - just_return_func, which fail_function redirects to when it injects
   an error, and which has no ENDBR;
 - with FineIBT, any redirect target, since function ENDBRs are
   poisoned.

Each such call raises #CP, which is fatal unless booted with ibt=warn.
With the first subtest added in the next patch (Bochs, emulated CET):

  Missing ENDBR: __x64_sys_nanosleep+0x9/0xf0
  kernel BUG at arch/x86/kernel/cet.c:133!
  Oops: invalid opcode: 0000 [#1] SMP NOPTI
  RIP: 0010:exc_control_protection+0x122/0x130
  Call Trace:
   <TASK>
   asm_exc_control_protection+0x26/0x40
  RIP: 0010:__x64_sys_nanosleep+0x9/0xf0
   bpf_trampoline_6442538053+0x77/0x121
   __x64_sys_nanosleep+0x9/0xf0
   do_syscall_64+0x10b/0x5f0
   ...

ftrace avoids this by never branching indirectly to such an address:
it returns to it, and where nothing called it first it adds a dummy
CALL to keep the RSB balanced (ftrace_regs_caller, when it turns its
return into a call to a direct trampoline).
Do the same here. This also removes a raw indirect call that bypassed
the retpoline/ITS thunks, and accounts the call to the traced function
for call depth tracking, which the old code did not. The final RET is
always mispredicted (to the INT3); that is acceptable because
ORIG_STACK is only used while an IPMODIFY ftrace_ops shares the
function, so no direct-call fast path is kept.

Found while developing an out-of-tree module with an IPMODIFY ftrace
hook. Reproduced, without that module, in the Bochs x86 emulator with
CET (not tested on IBT hardware): with fail_function, with and without
an injected error (the selftest in the next patch), and with a kprobe
post_handler and a livepatch transition set up by small test modules.
The fix was tested against the same cases on gcc IBT, call depth
tracking and clang FineIBT kernels, with the new selftest and existing
trampoline-related BPF selftests. Without the fix, on a clang FineIBT
kernel with IBT fatal, the existing livepatch_trampoline selftest panics
the kernel when run without the new selftest.

The analysis and the patches were done with an AI coding assistant; see
the cover letter.

arm64 fixed the same problem with BTI in commit 738a96c4a8c3 ("bpf,
arm64: Fixed a BTI error on returning to patched function").

Fixes: 316cba62dfb7 ("bpf, x64: Allow to use caller address from stack")
Signed-off-by: Yehoshua P Wallach <yehoshuapw@gmail.com>
---
Please queue for stable. It applies to 6.12 and later as is. 6.1 and 6.6
need a small backport (6.6 has the older x86_call_depth_emit_accounting()
signature, 6.1 has no call depth tracking); I can send them.

 arch/x86/net/bpf_jit_comp.c | 26 ++++++++++++++++++++++++--
 1 file changed, 24 insertions(+), 2 deletions(-)

diff --git a/arch/x86/net/bpf_jit_comp.c b/arch/x86/net/bpf_jit_comp.c
index a45668e971a4..abcd2df30f42 100644
--- a/arch/x86/net/bpf_jit_comp.c
+++ b/arch/x86/net/bpf_jit_comp.c
@@ -4552,8 +4552,30 @@ static int __arch_prepare_bpf_trampoline(struct bpf_tramp_image *im, void *rw_im
 		}
 
 		if (flags & BPF_TRAMP_F_ORIG_STACK) {
-			emit_ldx(&prog, BPF_DW, BPF_REG_6, BPF_REG_FP, 8);
-			EMIT2(0xff, 0xd3); /* call *rbx */
+			u8 *jmp_end;
+
+			/*
+			 * 8(%rbp) may not be a valid IBT target, so return to
+			 * it. This PUSH;RET unbalances the RSB, inject a CALL
+			 * to rebalance, like ftrace_regs_caller.
+			 */
+			x86_call_depth_emit_accounting(&prog, NULL,
+						       image + (prog - (u8 *)rw_image));
+			EMIT1_off32(0xE8, 2);		/* call 1f */
+			EMIT2(0xEB, 0);			/* jmp 2f */
+			jmp_end = prog;
+			EMIT3(0xFF, 0x75, 8);		/* 1: push 8(%rbp) */
+			EMIT1_off32(0xE8, 1);		/* call 3f */
+			EMIT1(0xCC);			/* int3 */
+			EMIT4(0x48, 0x83, 0xC4, 8);	/* 3: add $8, %rsp */
+			if (cpu_feature_enabled(X86_FEATURE_CALL_DEPTH)) {
+				/* call 3f is not accounted: no return thunk */
+				EMIT1(0xC3);		/* ret */
+				EMIT1(0xCC);		/* int3 */
+			} else {
+				emit_return(&prog, image + (prog - (u8 *)rw_image));
+			}
+			jmp_end[-1] = prog - jmp_end;	/* 2: */
 		} else {
 			/* call original function */
 			if (emit_rsb_call(&prog, orig_call, image + (prog - (u8 *)rw_image))) {
-- 
2.53.0

