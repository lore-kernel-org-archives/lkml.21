Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974483;
	b=ANNZHbLKHHpgMLeJAcROFdtqrDwEFgSVHmEgEntm5UrzHy37+kTg90/DV5f0XdhyeYqX
	 +TnrqVyF9zsFuTvv6PvqTwGah4aX2miGu5HDOAa5MbsjxvI8XdLe49LJhkIds+Xy15fE8
	 YBYBAYOBRQ1DueHwkFa/T8XjeOipRKxkIR8S+wEDMOFNNgSjjTNCh4UJCY3ZQX3+guyDb
	 bIIepuwj9LzVeIE6B6S5uYeGN7JKtdHyeAmL+eIXbcDN+vvs2I0dxqc+N2sTh7cDY+329
	 J7mTbuumxRJpxXxtIsrptYVKqi7IgjXXuh8/swehhRQHG3I0aBLIaVOjBOcwaHFztEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=IdFSo6JzzG9qQGdtD5ihKLoQ40g+bsnor4ELUYyg40E=;
	b=zBLSJbhke7ejhtl23buobqNFRHA/Zi0roTq3bQD/1rsMuLBkHem4wOnkWy6wduJP2W9H
	 /32LKFImO9jzmJsSb7kHCRA1lyQVPwlR+CK8kXLNYgyoQTdxz7TTrvUXa6M2QKq0SyekU
	 A1OmYPYy7k8i3YYnr2Fo2JhWhWKTMo8TWk6/tCNgKXEzK1svLU5rG/BpYDp6Ku8UFX+Du
	 TXy0oPuE4T03/HBOCrEBUE487LvKCx7x3Eq4kF0847hrvtledhk6PavmbA5XSQ00Kzjm3
	 O+OXPzmxuZan6iS6Ceu3TdTUwGTFntykqXg/Egkm04CbNHDzRuG1m6EZZBm9H2cQ+Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mBY2jjSW;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AF82606A688
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:21:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AF82606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mBY2jjSW
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94caa6bc4d1so129818785a.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:21:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797974482; x=1798579282; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IdFSo6JzzG9qQGdtD5ihKLoQ40g+bsnor4ELUYyg40E=;
        b=mBY2jjSWvMIY3IGnwctRbNivSsOlU4zXQ5kbXO04KSDUsvJSVdFS0QO4mSSyq21Qkc
         lGX8hm2v+eW8dWolfukO5lNlPX0hTZLQDqXxptJLErTdZEhbblQwYesjvl0x+/MgLSmn
         77b+Gbgck/Unnw/tEgTGS9kDxT7A1PRRFvzZmLsFMCp37+N1So3VaaDLtXXfycuFaQEr
         rmbzMTNLEfiqlIu+mkjFGpgpukd5Do5YAjulT6OZCHVcf4ZNZJv1OY6WShWdE6BZOmZ8
         X9reMYyMjPNUCUzHtRi7x2ETJe7L0mE8iYUmkDdxlWUWgchStQi+xF9tQJL3IUm15C97
         ycrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797974482; x=1798579282;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IdFSo6JzzG9qQGdtD5ihKLoQ40g+bsnor4ELUYyg40E=;
        b=v+ZUacgttLkstsy4h6jYDaPcqiLiHrrRxbzfNbhPdp/lU+QlTm1wRkQIVTAXZhdVNi
         U6Ep0hdlBqEpW7WY02jeQ6fL+3ElPFTV2kH7QqjEsypu/sTW2iJogVHBE65PhQtX/l3X
         rldYVD2FKUNg5kAfBdO2sQsNPg0adS9FLi2SbjucmIJb0PehWnF3ni7mp8OR4VS65F3p
         JFtjzOOsg5y9lW/h2CqyefoijIcKdK0TZpWOmgAULSt2yvNttLu53yBSSoev0SXz+7G7
         jPVy2MP/HMUaLAs4uQWWfl39s7UfvWLmGvduU++9YzH4UmFybEiU/yPdHdIjOr3OsyHB
         X6AQ==
X-Forwarded-Encrypted: i=1; AL+hErFGheg9/9Vr78sv2s5KNrsokS58H/dZBbKxf1iXot0KLDggaPji3qdq/e2UO4TE+DtgjYg3JYbm0nk+x7A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZoDi2JyeOmas5ZY974vHVUX3dFyucP/Q4fDSBcoP4u4B4wzXd
	svcj3hZqTzyVCKjwddfZIVUlvX22W5J1pyD5fopIC7dqb+DWK/r+0gQ0
X-Gm-Gg: AZFdTZczRmiKmros5cn3ENAA52GLMgdFuMKVim5T63OcE/RV8yyi63kaZqBLN9VDNqz
	mOEe0Sm/sg3cf2TFSoIevOZ3Ges/TceOb3ZxG9ik2Dv6RRVkrbh111qHnhqU1rZbg/q0sKcyU1r
	BqNyqqEEaV1USrrHNl1gz5KtAc4bkEE+5bFg0q/R0zol38SrIW9Wm8JkMzqokY87AUbG6/AZS/L
	IjrAzuWiYV9dINflm8rgwkHLAZXCXkQjqhq9SGAI7FLrZx7fjq7KM+WRGQIyi+vWh/Ce+Zda4L5
	mYMtOUHsDc6yI30GTikNtFTVKMvyIVVPegQyx4pciCbKeh4tx40W1NFS9nUk2xNO0I8pxlggIqg
	1RaTLYcubS84SSPryZHtAd4gesWz+J2ZXP5pGoqOJbofhihdEZW4MdgRpiYX1VD0hmlFoqHZTEq
	NnScfQ0KaYQqRsWSf0H1LIWlopbp6LYLIui8rPNj5493zgnkBunzosy5Z3FwPhzJSnsiJ3omMWn
	UadHKoG3R49bbc6UlKRj41+CsGy9AMhZAlu1k/C7dmUe6TPkbz67Vjv5CxUJMb67dL+HeoWjIDT
	+Na3TJDgT9B6WOog6jXGpK4BT1IhedkJPZOXsQeSnvPuciwRI2GHJA==
X-Received: by 2002:a05:620a:c41:b0:947:8018:978e with SMTP id af79cd13be357-956292640e6mr566238485a.6.1797974482075;
        Tue, 22 Dec 2026 13:21:22 -0800 (PST)
Received: from [127.0.1.1] ([187.15.141.23])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dfa050d1sm919120785a.27.2026.12.22.13.21.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:21:21 -0800 (PST)
From: Nicholas Dudar <main.kalliope@gmail.com>
Date: Tue, 22 Dec 2026 16:21:03 -0500
Subject: [PATCH RESEND bpf-next 2/2] bpf, parisc: Add support for BPF_MOVSX
 in the parisc32 JIT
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
Message-Id: <20261222-parisc_bpf_jit_movsx_20261112-v1-2-6ac19397562b@gmail.com>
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
sign-extending move, dst = (s8,s16,s32)src. The parisc32 JIT handles it
like an ordinary register move, so r0 = (s8)r0 with 0x80 gives 128
instead of -128.

Add emit_movsx_r(). It sign-extends the low 8 or 16 bits of the source
low word with extrw,s, or copies the low word for a 32-bit extension,
and fills the high word with the sign for ALU64. For ALU32,
bpf_put_reg32() zeroes the high word unless the verifier inserts the
zero extension.

Under QEMU on a 32-bit kernel, with test_progs built as a static 32-bit
binary with jit_insns only:

  # ./test_progs -t jit_insns -w 0
  [...]
  #201/33  jit_insns/movsx:OK
  [...]
  Summary: 0/40 PASSED, 0 SKIPPED, 2/12 FAILED

Without this change jit_insns/movsx fails as well. The 12 failures left
fail without this change too.

Signed-off-by: Nicholas Dudar <main.kalliope@gmail.com>
---
 arch/parisc/net/bpf_jit_comp32.c | 41 +++++++++++++++++++++++++++++++++++++++-
 1 file changed, 40 insertions(+), 1 deletion(-)

diff --git a/arch/parisc/net/bpf_jit_comp32.c b/arch/parisc/net/bpf_jit_comp32.c
index eea0a34a3bfe..9cfbff3e58bb 100644
--- a/arch/parisc/net/bpf_jit_comp32.c
+++ b/arch/parisc/net/bpf_jit_comp32.c
@@ -705,6 +705,35 @@ static void emit_alu_r32(const s8 *dst, const s8 *src,
 	bpf_put_reg32(dst, rd, ctx);
 }
 
+/* dst = sign_extend(src, width) */
+static void emit_movsx_r(const s8 *dst, const s8 *src,
+			 struct hppa_jit_context *ctx, u8 width, bool is64)
+{
+	const s8 *tmp1 = regmap[TMP_REG_1];
+	const s8 *tmp2 = regmap[TMP_REG_2];
+	const s8 *rs = bpf_get_reg32(src, tmp2, ctx);
+	const s8 *rd;
+
+	if (is64)
+		rd = bpf_get_reg64_ref(dst, tmp1, false, ctx);
+	else
+		rd = bpf_get_reg32_ref(dst, tmp1, ctx);
+
+	/* Low word: sign-extend the field, or copy it for a 32-bit extension */
+	if (width == 32)
+		emit_hppa_copy(lo(rs), lo(rd), ctx);
+	else
+		emit(hppa_extrws(lo(rs), 31, 32 - width, lo(rd)), ctx);
+
+	if (is64) {
+		/* High word: copies of the sign bit */
+		emit(hppa_extrws(lo(rd), 0, 31, hi(rd)), ctx);
+		bpf_put_reg64(dst, rd, ctx);
+	} else {
+		bpf_put_reg32(dst, rd, ctx);
+	}
+}
+
 static int emit_branch_r64(const s8 *src1, const s8 *src2, s32 paoff,
 			   struct hppa_jit_context *ctx, const u8 op)
 {
@@ -1145,7 +1174,12 @@ int bpf_jit_emit_insn(const struct bpf_insn *insn, struct hppa_jit_context *ctx,
 	switch (code) {
 	/* dst = src */
 	case BPF_ALU64 | BPF_MOV | BPF_X:
-
+		if (off == 8 || off == 16 || off == 32) {
+			/* Sign-extending mov: dst = (s8,s16,s32)src */
+			emit_movsx_r(dst, src, ctx, off, true);
+			break;
+		}
+		fallthrough;
 	case BPF_ALU64 | BPF_ADD | BPF_X:
 	case BPF_ALU64 | BPF_ADD | BPF_K:
 
@@ -1196,6 +1230,11 @@ int bpf_jit_emit_insn(const struct bpf_insn *insn, struct hppa_jit_context *ctx,
 			emit_zext64(dst, ctx);
 			break;
 		}
+		if (off == 8 || off == 16) {
+			/* Sign-extending mov32: dst = (s8,s16)src */
+			emit_movsx_r(dst, src, ctx, off, false);
+			break;
+		}
 		fallthrough;
 	/* dst = dst OP src */
 	case BPF_ALU | BPF_ADD | BPF_X:

-- 
2.53.0

