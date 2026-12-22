Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974481;
	b=dnBZiADTibaalRsOefNAV54oZIbwpbqus/SAwb/gNqFW+XR56ghevU5YipUR4y7JevwT
	 RqPTFbXMNt81YOZTRuVds6BdqjSUyJKr3ErKyb/810bTvPFJoIEwRGPhtLTM8NM6WkM2V
	 Y8sxi7qXOPyV2BUl9ZfvyRyM8wMm/26FMSz3J8p+uVHREFls4rlrwaA601hgtkz1m/7wY
	 6BpXroKiUjog0gEqjOzX0ED12tqMtMMejqMZ8TDwWtzYIacSqGZpeDclj+GNW6jA0EyrY
	 A7Cjyw7tijE1OZv02b4poBpctWnyY802SGmSeX4/64GlJOmIhyca65vFW3Sw05F0qsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=jAiN1wsoSl5iEsunvD1hICWAFwkCWgqT3J/Jr+Riq9M=;
	b=JJWGZfxGG2QrV726n/qDQ3wUNq+8Y423fmvuuTujKVRncEf+uvAXwban+aJA8XvgRbvP
	 xlJzBg3f0e8gjgCDoRsC9QLCCJpugdFFQVFBrgWB1uwo6Awd3l2DluyQM7cUVLjlU/rnf
	 7+CT4iJHz8oUnzMraRJrqGrqnU1KQ/KaUdfSli0SL94IXPWnG6sy5SIufmnbju5p5PAdQ
	 iSvWjmJcI9PXC7XkoZhl5muIgivvaYlse71MFv8PuwmR6tRbX9kurdk0VclRXjVmmjFoU
	 eyIyEm0uuzZA3jyjH8C4gX2TVRJNqo63gCku1Gm/VaZb0wTNKq7dbKYMDFdRN/aSemg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TYNngI+h;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90209606A68D
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:21:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90209606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TYNngI+h
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-9543c361cb3so128865285a.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:21:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797974480; x=1798579280; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jAiN1wsoSl5iEsunvD1hICWAFwkCWgqT3J/Jr+Riq9M=;
        b=TYNngI+hixlNFGpck18IQmXsOIh6W8Ci8Ds5FxV9rzzRfbbKnjjJseWUvKgJKG9C6n
         nvb/SIu3bMiIGQKnyDVuwUlR03MXFO7wNk9qTdmmAeacd7Uk9rNV8OlKCz1QKd7KMYxF
         +OZVttLqK+4lcmAcasJlkvLsN6gGwz/pP+O6yWR26qT0LaP2FuInEn7zL30fDtuEqGSH
         gqPWZsdTOxYISJ1QuY/QEsXPMCAZ16GINe3OkSrqhL1DbnzRVzbMbo3KhEpF44mYmb3G
         6UjA7HZ4Jme1NNc1SfxBzN1zgTGnafUcLVff9mEpkPBQ9oxcWBDOUX64LGRZsF71pICx
         RGFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797974480; x=1798579280;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jAiN1wsoSl5iEsunvD1hICWAFwkCWgqT3J/Jr+Riq9M=;
        b=M7ofPpeF4OeIkjePWOPBM0uFRhgBnmMxP2aTWL8biwSoamZLgFoMWN8MzFm/R4yrQi
         gRoeaXmJBRHgKib/kQbc1VA7HHF7w/p1YGwa9esyojv5bE1B/L3dmAL8WZoazp7+3b8A
         9ApCFuGQjG68t7B1vLtOaxMd8AYGCUisyUyT6UDRXpdabfWs/VWueo6V8b4Rn3FBBGlg
         C0jY//gPssaPxjDNC1XgRZ+Sn6JAfoLkuCoMEOkaNyaW1sNieQKrhZBZ/BNM1DZZ7AsY
         7YOA6Qr2SFIxrewxA2Nw6AwATJC5JEHzDX+cC9dszRdA9fRZO3FAgPo+npedQtcgQuLh
         ixng==
X-Forwarded-Encrypted: i=1; AL+hErHKLjEiziFN8e7Q2RWrajrIWntZ+gYltXo+lJH8mik3MCRpXdAUnR23ka2zQH4oPRInymoXUqqAU4tuc28=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBTJ4BtmfIoRqSP+FkKURlMTkre19gEZvtU02EpRQrqyJthlwq
	CPiJfzHBMWIEyDfDZR6jUEssyEriAp8pXcVr6aUEtPR8eI0WyOMxbYbx
X-Gm-Gg: AZFdTZeAbg3/9K4ITaLEejEH6JMCWBRiVAuu++HbTWge0hoGgNjnbN/ZxLkW3L+GXG+
	znn2K7y0hP1kqDZKRO6EYY9shVrbEaW6O2h+RVzde8BlXHPrhEvjFq2OMNUwEWBPi5SR3CJWvqQ
	uaieCCt0h7bZrsDqBFgnDUfgHhqxHT6FF3cskN6qRVcwNYj3Q8JXR4KnGYwpVNhkEridoIRNTjL
	Tljj8pnmzAATW6xf/OAMt+nmwoHMWhTAoMN+NTYT74e2u/4yPm8GfZ39sjs0UNdjR6R4nn5ym3a
	3dOyn0dnccMJygHN6sbfrd3eQFVPVaPUWvEvBbGP/l8xGHLa74t6oNqk0CkxP2fvZj/Q1j/TivY
	ZKP06E12ZhuC1L+0T/0Z/bLtvd5l1rGXC0+R5Hj/TBiBHipTylWuSI4h75vVD2dC05XUpt/XKzF
	c2iJ5Dx3tES1vrzEcIeClv47BQ4UjSPqe2Q8xKF8PXjhVeQsJ/ezDVfbNe/mkDNzcYmZ8tssqb1
	7UmYy7JHOZR/PxM5kko82ERk77Tv/IaixkqKQAvXX33fnvyONAeiBgbdW4Z+l7wj8Cj6T4+YwyZ
	e31Hvc9XLKlmnlti72ZPg6JDRPIYCUFw4/4irighzCw7LL4OVhFkTA==
X-Received: by 2002:a05:620a:3f97:b0:945:fe1c:82b9 with SMTP id af79cd13be357-9562c9bae92mr664076885a.46.1797974480317;
        Tue, 22 Dec 2026 13:21:20 -0800 (PST)
Received: from [127.0.1.1] ([187.15.141.23])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dfa050d1sm919120785a.27.2026.12.22.13.21.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:21:19 -0800 (PST)
From: Nicholas Dudar <main.kalliope@gmail.com>
Date: Tue, 22 Dec 2026 16:21:02 -0500
Subject: [PATCH RESEND bpf-next 1/2] bpf, parisc: Add support for BPF_MOVSX
 in the parisc64 JIT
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
Message-Id: <20261222-parisc_bpf_jit_movsx_20261112-v1-1-6ac19397562b@gmail.com>
References: <20261222-parisc_bpf_jit_movsx_20261112-v1-0-6ac19397562b@gmail.com>
In-Reply-To: <20261222-parisc_bpf_jit_movsx_20261112-v1-0-6ac19397562b@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>
Cc: Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, bpf@vger.kernel.org, 
 linux-parisc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Nicholas Dudar <main.kalliope@gmail.com>
X-Mailer: b4 0.16.0

RFC9669 defines BPF_MOV | BPF_X with an offset of 8, 16 or 32 as a
sign-extending move, dst = (s8,s16,s32)src. The parisc64 JIT does not
look at the offset and emits a plain move, so r0 = (s8)r0 with 0x80
gives 128 instead of -128.

Sign-extend the low 8, 16 or 32 bits of the source with extrd,s for
ALU64, and the low 8 or 16 bits with extrw,s for ALU32. Zero-extend the
ALU32 result unless the verifier inserts the zero extension.

Under QEMU on a 64-bit kernel, with test_progs built as a static 32-bit
binary with jit_insns only:

  # ./test_progs -t jit_insns -d jit_insns/helper_calls -w 0
  [...]
  #201/33  jit_insns/movsx:OK
  [...]
  #202     jit_insns_blinded:OK
  Summary: 1/46 PASSED, 0 SKIPPED, 1/5 FAILED

Without this change jit_insns/movsx fails as well. The five failures
left fail without it too. jit_insns/helper_calls is left out because it
does not complete on the 64-bit kernel with or without this change.

Signed-off-by: Nicholas Dudar <main.kalliope@gmail.com>
---
 arch/parisc/net/bpf_jit_comp64.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/parisc/net/bpf_jit_comp64.c b/arch/parisc/net/bpf_jit_comp64.c
index c326fa737ec8..315ae2a3ead8 100644
--- a/arch/parisc/net/bpf_jit_comp64.c
+++ b/arch/parisc/net/bpf_jit_comp64.c
@@ -619,6 +619,17 @@ int bpf_jit_emit_insn(const struct bpf_insn *insn, struct hppa_jit_context *ctx,
 			emit_zext_32(rd, ctx);
 			break;
 		}
+		if (off == 8 || off == 16 || (is64 && off == 32)) {
+			/* Sign-extending mov: dst = (s8,s16,s32)src */
+			if (is64)
+				emit_hppa64_extrd(rs, 63, off, rd, true, ctx);
+			else
+				emit_hppa64_extrw(rs, 31, off, rd, true, ctx);
+
+			if (!is64 && !aux->verifier_zext)
+				emit_hppa64_zext32(rd, rd, ctx);
+			break;
+		}
 		if (!is64 && !aux->verifier_zext)
 			emit_hppa64_zext32(rs, rd, ctx);
 		else

-- 
2.53.0

