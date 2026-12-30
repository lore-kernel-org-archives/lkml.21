Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798588995;
	b=MtSYYXlHDzWlpbQ08hWJDJqkw1cfe3YxKAHXGbQ/8GFnVEX7o/cAjZz4iWKaP1vm1aSE
	 ivPpQv1tERwK361jE7fyGC8Aj1phZiBHGPXxSTjsL12Y5eCSx2SUnuigv8RwO88rulO40
	 3KDqvrUe9278Cc3BqZhLU5VPkx120REPJFngWG22Q2XV+xdqiwbahQue6VFQlZim2Bbpb
	 djrHbMVh11G9SY9I+3zSlWNUrLcFlPlbPZRF1EzXC/Ri3E/ePmqToDukaD2z7iIvCRcyy
	 eCnSktKyUjCvfvdQWsWHcP7OniUEtfEgAN2JzdkegWX+8x3P8m08DlNwOtKenP3yzJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798588995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pA7zIpBHipM9kmCM7IJWU0mWEVfJvVAJN66/VB1puEM=;
	b=jAdKEvidhs/1zLjJDwJdCMUCz0q3A/21DfxTC+5OTzjM2+Hl4ZmRx8Tfza2UKYLtLIAY
	 nYxy4d61c0Vnfp2MLqdpKj47bdJM5ieJdk5Kh/LMyO/GlRYaG5pUMFsVYxk/zlPo50XsW
	 xSuz1f9qU/1MEjnIdHSMVdRP6AaXIpsT9Txt9xaEuw1bwUI8/C/Xr4pVYevapFmYF3fYA
	 6UFwxe9Lkok0ZEqedZof//c1hUEnATX6sonetgP3QJiue155zYFLocsXv3RTAhJS1LD8p
	 FKmuGv8ax/QyGUZgMhv4KXjiYUZz8WuuDJ1y/zWIp6IfBX1jpIeRZvza6hAGEzQ6O2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=od+ZXKUi;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A2FA606A682
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 00:03:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A2FA606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=od+ZXKUi
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c59da68672dso1069413866b.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 16:03:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798588993; x=1799193793; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pA7zIpBHipM9kmCM7IJWU0mWEVfJvVAJN66/VB1puEM=;
        b=od+ZXKUi6l0OtTGcc47IX2PC/7VYv+Dc9PQ3ievKjMkT5YzBrCBado06p+uR9XT1gd
         1OAemkTPpDEOMJHVIKfpe2jgkgZFt1p/1S3mf4jHVT4lZqNJfquThdbSHQljXPbosYeJ
         VtYi0Ykex3orGqGMkPXdG43X9b6kcrQjI0NR8CPWlyDTI8SovEJMQEPp/K9O9KdeVAGL
         +8jJaou1F/7p3RvRDrhsXnolwTSy+Bf7y0XdhfIth/T9EreMckyCYrie9kU0uUnyUxmO
         zKq+BEev4W0z9smLSA8KO6ojEuS5qQ31k7lfj/ACtL6DRo/Ir/S+jBLeaTYf9wPbcuyB
         KRyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798588993; x=1799193793;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pA7zIpBHipM9kmCM7IJWU0mWEVfJvVAJN66/VB1puEM=;
        b=Xg0LaSzKsUBGvbi+vJ2qiwyZwIiyEmxOcBhUiyNopvHrGyDoDQhx9jVpCvO/zUtBdj
         ahGH+EUFf2LdIkcBczY8M5CM18dia854oguSCFQ6D9qIEH9oLG6fpiZerc40TZYpIqu1
         9zShtMdMLBoigbio1ATo3ldmt+SUN5X2qBp72ZJjx+kcn0vm6Fm7vuozHnhlkv7GYlOG
         HBlUO5G7mi8sux/9tqO43LEVq+UZDPpbJlRzCDSPa5SYm+NlgJJ/oOR/NDg+Zta0ocA8
         pfdXmIA+gKsHBALV6CdtLh+L9FIFEPiPXosCQyoDDCKJmaxDfncF+1BxeQ0m5J/X6k1q
         wKVA==
X-Forwarded-Encrypted: i=1; AL+hErGMCgztLm+HM0xUoCVUrgjUAwYnvuQDdsvztzm+aS35XVc2g/PNuxiT6RT+wSU87EGEMp41dgUDC7Weo3M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcTi58CftMpHauT0AU09KUSCHI42L6oQfM5FQlg1TA/FPFK58a
	a5VxJuL+YzUlA6A3JlJc0FwrZE4/aCxnSaERspaCio7XU8Po2lU4Cyra
X-Gm-Gg: AZFdTZdLI2VwCZ6vVjebrTTWnogPoeEeCkiJ6Uy1KzPjI4KYqct968c2WCh2KPbdWC7
	7bi2YRIw251p/WMTrAtgBrAdfJTzTadPtObdSVDJ+lf3s4LvYVxGky6Vrh5FGww3xH1zX/ZFsy7
	kC5i/6H1EktDiSayf5GUqVPivDgUmaw3fuFAjBY70fGr5G9y28vbTXObcI/RI7Jp26PlInRlJAP
	1hJeuwlpzy9lCGfRF3CKw9yrG5qo9hcwfxfLwAgcUPAOZzDLhm57lgrb9qHKb3Xgvr/lxnRlK4E
	xEt43agVkrRHoV31kHM+8Aienrx30f0MfPgJe2a5STKhIUvmYUgWKV9wvhkOWAjdbo5f8bTja3e
	BIki7wgS8J781aO6lPh2Q5Pq7PVzexWfM0JUH+3bHHxrRUE6N7Yaz+ysMMbNYB6ARZYIsI/809k
	fXiKRDZhmLMDY4oym4JVacRbAh2vf4uchutnKIo4iAcT1wV1orZs/fwnJHD/zY67W0ok/nrNZSD
	Qz0O82JWcowVDsOGzfJcCtCJJJMkVq/tjU6PYJFKcGCwN24vHew78jkMI0zfbjhubqbrFw5uedv
	E4aYfqlsKwBvl5xzDAw27zXtVgEgdGGixs0VJuoJeQMyjkbRC9vIT5P/wQza10/P/HT5pDT7/CT
	AdT9bmTy3/oU+9AqMItsnBUcz4zURgzyefPc68XclpoP4bSE7r64Ei0rvKYPh6zuyzoj3r0j5hI
	Am44AUDuPTWXdxxkchmSOpkp+nCWOZkTbY3MaAZ7f6nRBfKdFeUp+eegqirFMQOQ==
X-Received: by 2002:a17:907:3f9f:b0:c55:7123:77e3 with SMTP id a640c23a62f3a-c59ea80eb8amr1580593166b.22.1798588992482;
        Tue, 29 Dec 2026 16:03:12 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c59db6310e9sm753721366b.70.2026.12.29.16.03.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 16:03:12 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: Wang YanQing <udknight@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>
Cc: Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>,
	x86@kernel.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Utku Erol <utkuerol71@gmail.com>
Subject: [PATCH bpf] bpf, x86_32: Do not increment tailcall count when prog is NULL
Date: Wed, 30 Dec 2026 03:03:01 +0300
Message-Id: <20261230000301.1772995-1-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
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

The JIT stores the incremented tail_call_cnt before it checks the prog
array slot for NULL, so a tail call to an empty slot uses up one of the
MAX_TAIL_CALL_CNT tail calls although nothing was called. The interpreter
stopped doing that in commit 3733f4be2870 ("bpf: Do not increment
tailcall count when prog is NULL").

As a result, a program that does 33 tail calls to an empty slot and then
one to a populated slot reaches the target in the interpreter, but falls
through on the JIT. The limit is reached too early, never too late.

Move the increment and the store after the NULL check. The prog lookup
only uses EAX and EDX, so the counter stays live in ECX and EBX. The
emitted instructions are the same, only their order changes. Correct the
register names in the comments of the moved code.

Found using my test setup and fixed with AI assistance (Claude).
Tested by comparing the JIT with the interpreter under qemu-system-i386
with BPF_JIT=y and BPF_JIT_ALWAYS_ON=n, over three boots each. With 33, 34
and 40 tail calls to an empty slot before the valid one, the JIT differed
from the interpreter before and matches it after. The limit of 33
successful tail calls is unchanged.

Fixes: 03f5781be2c7 ("bpf, x86_32: add eBPF JIT compiler for ia32")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
 arch/x86/net/bpf_jit_comp32.c | 23 ++++++++++++-----------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/arch/x86/net/bpf_jit_comp32.c b/arch/x86/net/bpf_jit_comp32.c
index 852baf2..0bccc97 100644
--- a/arch/x86/net/bpf_jit_comp32.c
+++ b/arch/x86/net/bpf_jit_comp32.c
@@ -1323,7 +1323,7 @@ static void emit_bpf_tail_call(u8 **pprog, u8 *ip)
 	EMIT2(IA32_JBE, jmp_label(jmp_label1, 2));
 
 	/*
-	 * if (tail_call_cnt++ >= MAX_TAIL_CALL_CNT)
+	 * if (tail_call_cnt >= MAX_TAIL_CALL_CNT)
 	 *     goto out;
 	 */
 	lo = (u32)MAX_TAIL_CALL_CNT;
@@ -1340,16 +1340,6 @@ static void emit_bpf_tail_call(u8 **pprog, u8 *ip)
 	/* jae out */
 	EMIT2(IA32_JAE, jmp_label(jmp_label1, 2));
 
-	/* add eax,0x1 */
-	EMIT3(0x83, add_1reg(0xC0, IA32_ECX), 0x01);
-	/* adc ebx,0x0 */
-	EMIT3(0x83, add_1reg(0xD0, IA32_EBX), 0x00);
-
-	/* mov dword ptr [ebp+off],eax */
-	EMIT3(0x89, add_2reg(0x40, IA32_EBP, IA32_ECX), STACK_VAR(tcc[0]));
-	/* mov dword ptr [ebp+off],edx */
-	EMIT3(0x89, add_2reg(0x40, IA32_EBP, IA32_EBX), STACK_VAR(tcc[1]));
-
 	/* prog = array->ptrs[index]; */
 	/* mov edx, [eax + edx * 4 + offsetof(...)] */
 	EMIT3_off32(0x8B, 0x94, 0x90, offsetof(struct bpf_array, ptrs));
@@ -1363,6 +1353,17 @@ static void emit_bpf_tail_call(u8 **pprog, u8 *ip)
 	/* je out */
 	EMIT2(IA32_JE, jmp_label(jmp_label1, 2));
 
+	/* tail_call_cnt++, only once the tail call is known to succeed */
+	/* add ecx,0x1 */
+	EMIT3(0x83, add_1reg(0xC0, IA32_ECX), 0x01);
+	/* adc ebx,0x0 */
+	EMIT3(0x83, add_1reg(0xD0, IA32_EBX), 0x00);
+
+	/* mov dword ptr [ebp+off],ecx */
+	EMIT3(0x89, add_2reg(0x40, IA32_EBP, IA32_ECX), STACK_VAR(tcc[0]));
+	/* mov dword ptr [ebp+off],ebx */
+	EMIT3(0x89, add_2reg(0x40, IA32_EBP, IA32_EBX), STACK_VAR(tcc[1]));
+
 	/* goto *(prog->bpf_func + prologue_size); */
 	/* mov edx, dword ptr [edx + 32] */
 	EMIT3(0x8B, add_2reg(0x40, IA32_EDX, IA32_EDX),
-- 
2.34.1
