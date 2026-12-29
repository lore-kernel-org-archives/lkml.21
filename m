Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798559342;
	b=zPa9vg3jF4coa1wjhlnpY1JvgJI/PZ7MY2yf3OzN2zLbY+OK7aEvvE5RElw2P/YFwbXW
	 6DFl9VgWI31s+KZA/h9QSrJEQrmhljMOfkwgMyPBvZywZV/8/QPReYe8Gpk+OrteL2hbr
	 9WUGV5ee/LsS0R8OPDLNeUsiX1Q3M8Y9eOViL2qItMmDPMa7ehBForlBaZr7M1NKViRMp
	 DfT0v93FeAWNvAfjXiZ6Ol3ppltyj4EuOXHnRe4T4iDygbLVGakwsCOraXivN5eH+YD0N
	 DIeXFscTgHOTpdXFwR6ysYKlPhAAQP2juv4MxJ0S8G7sIlZdJ3odIlT2xa0Ndf/J3Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798559342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KqSS6XqalpB6JhIwfhpfkXRuRbZL4gh/gV9Wiirhz+M=;
	b=MY8rNUgzgANdm7XgPSg+AtlVdZ7i4W0G9Xqrm14NBqanIC42kSti/HiNI9zPRYu+WJ2d
	 7okcfSZN28cjcotFURHqtyHaTVNuvaLUsvGnm63oyfOvz+Ialg49fAY2ISed78U4xM9rV
	 zPgIYoPcqL+87yMhgnF2HHURrU5TQ6AQjlV+RUkOtPM2WktNuHsHlcYQQYcVRS5VyUMUQ
	 NBCiJnyxakv1TzlXnmpBvSzTrSQhm1dpuk03pjcahYlO3kA/YS6YkzqyGWhEuaZ3j2Z9Y
	 uRJNWs0R9pg/Wfi3ZsGwQ3KMe3newFrCDZOy4lkcg8Ulp1EJoMGVVvdZpzravqx7foQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A3RKQ7aJ;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2E7B606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:49:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2E7B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A3RKQ7aJ
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c559930c761so806142966b.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:49:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798559340; x=1799164140; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KqSS6XqalpB6JhIwfhpfkXRuRbZL4gh/gV9Wiirhz+M=;
        b=A3RKQ7aJct46xIJ/vuzdd0qxtK3UfpZdatN2F+iqLGqVyOtIeGL2NgjExweLIZZvsE
         RHLbPfGzWKs1dV/RO4ayfzgtZ1rf39BQJLmG57/hMI9Pbqg37cNoOKbXTF5hxkZUcfHK
         7P6NQL2TgG7BzbF+U3/6iLIgb+EWzcqY1Eq5l5SDfy2WOImk/WuX0bU859r7sVZoOo/r
         7MtLJAYwjkMc98VWPuwZ2PP8Q1uJM1jhsyhrutMgGHz6YXfLWU7MJ6jnfTjR4VCJ9jlM
         z2F/fbw/1jbhWwkh1pPfQ9niMXwmNXMcZ9T6mhoZy6BWBOsWxdA3UFjeSoUEKrHGtlBt
         vBXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798559340; x=1799164140;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KqSS6XqalpB6JhIwfhpfkXRuRbZL4gh/gV9Wiirhz+M=;
        b=WhaOuVjjlUMmplDcFiPZFWZY3FdFcUrXcnqQcDN/5cofA/yD8PLz4630YXlN5FZigA
         /Up95OXtlKj3/A+ca36xQPBaT+db9TlJG5XsMJ0uj3tTWtIBicoJGg3Jp/mGZyr0fm9b
         zIZPCk08mIg1enUn8Gc/cfJUqY4vEt4lOA3A8tLyCcfFqQV3AuljxzJ2F9mGJHCbtA0d
         GuyxYigNZuzkY+frxss/VpN3I3Zncrfe44BEv2WCTeDvtuN9QnbTFl2FTDJpa9X/K5Th
         H8+1aCjzjhpZ5DWJ0eXUZZPKRFYylt/743BivenLbHJfjBHXjXpffLHNFTvBMX/fwB3U
         6dKw==
X-Forwarded-Encrypted: i=1; AL+hErGSVCSrdI8aGBcSUPZSgPv7/T0mWh2gAFPGQ54YgU41klBMPysyyeofNXXifDenQ6bypkBcnDHVenunAVE=@vger.kernel.org
X-Gm-Message-State: AB4q+uErUlckvcbh1eT3kudquYuXnlTajv/rTYqo2x+2lZfrg+PD5Hda
	KFkdAUmE8L5wRgPOyNXVVey/1BE1hvBVABhZ+b7IcI7PkggrsmvtZADK
X-Gm-Gg: AZFdTZcaIXEMfdTvIwpBEJXaQm0EsxXnCmLwQugd4glHWA7d/p8UcBeW0unMMcWuCdk
	fDXoVqTZxV7/LAWDFAFHJlxaWw0KsaJsu7hVBQQMZaQZGonuWssy7G9PlJw2Ng8gob/y/SNl0So
	8nhDPVsShYiAGAXdU+I4IBwFes1U/DEHdBLJS/8Qr9o8LSGVjPrTM6dceYtF4o+YlyYnY9SjXwt
	cp0gq64BOpoVT7TWoqAoAGacNE98SAlxrG7O+HJAXASiHmALA7KT+hG4ICSaq1gFA+QKPMIFi35
	9elq4wsH0q+hSniYkjEgJNSmMlXiA0L+3vJT3rfpnVZKJfHNHaDuzT9U+glVctPEQ9tiQ3MAWb/
	oJLn/p1827tFWnMymT3KOPvsBZBlTlIRjX2hK5glz7WZh/YrEWzFgPbJL0kP5onx64Qh8aein5P
	GgokafxMq2GBF2YzvzUVS5XlSz3xDKHYJP4amu0DDzGYem94x/R/hkHPndWWzOUg4tYH5gK/BBf
	37/agAV6FWBArfIhRs1WAcgL525F0xmULIdMG/QH0HE9g4kNG4fHJlcAmddbjr3SBklL5fgOMDF
	iPGYBcmKlwRplg9wH+57Ihg84sdMxoRY5AOdwPI2xX/fMRMJtidvggfFl9grbur1hgY88ZULwpB
	Kj7e9LExIFKaECYj72LmUHehF3nBxWJFods40y1wgXc0YeZ2w4Wg98xTjCunjzqLucDQ+v3ECUU
	dI4l1bLy+GWsvfDs3PBUOwciQTGOSl5brJkEzIdXgt
X-Received: by 2002:a17:907:60d2:b0:c59:a638:7767 with SMTP id a640c23a62f3a-c59ea8114femr1232414866b.21.1798559340217;
        Tue, 29 Dec 2026 07:49:00 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a44039dsm904382766b.10.2026.12.29.07.48.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:48:59 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: Wang YanQing <udknight@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>
Cc: bpf@vger.kernel.org,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Utku Erol <utkuerol71@gmail.com>
Subject: [PATCH bpf] bpf, x86_32: Mask the shift count for ALU64 shifts by register
Date: Tue, 29 Dec 2026 18:48:53 +0300
Message-Id: <20261229154853.1022592-1-utkuerol71@gmail.com>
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

The 32-bit x86 JIT implements a 64-bit shift by register (BPF_ALU64 |
BPF_{LSH,RSH,ARSH} | BPF_X) with an shld/shrd plus a correction that is
taken when the amount in %ecx is >= 32.  The amount is loaded straight
from the source register and is never masked, while the interpreter
masks a 64-bit shift amount with 63.

A shift amount of 64 or more therefore diverges.  The shld/shrd and the
following shift only use the low bits of %cl, but the "cmp $32, %ecx"
that selects the correction uses the full value, so e.g. a left shift by
64 wrongly takes the ">= 32" path and produces a shift by 32 where the
interpreter leaves the value unchanged (64 & 63 == 0).

Mask the amount with 63 before it is used, matching the interpreter.
The 32-bit shift path is unaffected: it uses a single shift whose count
is already masked to 31 by the hardware, which equals the interpreter's
mask for 32-bit shifts.

Fixes: 03f5781be2c7 ("bpf, x86_32: add eBPF JIT compiler for ia32")
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
 arch/x86/net/bpf_jit_comp32.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/arch/x86/net/bpf_jit_comp32.c b/arch/x86/net/bpf_jit_comp32.c
index 852baf2e4db4..126d9eb6ff2d 100644
--- a/arch/x86/net/bpf_jit_comp32.c
+++ b/arch/x86/net/bpf_jit_comp32.c
@@ -751,6 +751,11 @@ static inline void emit_ia32_lsh_r64(const u8 dst[], const u8 src[],
 		/* mov ecx,src_lo */
 		EMIT2(0x8B, add_2reg(0xC0, src_lo, IA32_ECX));
 
+	/* The interpreter masks the shift amount; match it so a count */
+	/* of 64 or more does not take the >= 32 path by mistake.      */
+	/* and ecx,63 */
+	EMIT3(0x83, add_1reg(0xE0, IA32_ECX), 63);
+
 	/* shld dreg_hi,dreg_lo,cl */
 	EMIT3(0x0F, 0xA5, add_2reg(0xC0, dreg_hi, dreg_lo));
 	/* shl dreg_lo,cl */
@@ -804,6 +809,11 @@ static inline void emit_ia32_arsh_r64(const u8 dst[], const u8 src[],
 		/* mov ecx,src_lo */
 		EMIT2(0x8B, add_2reg(0xC0, src_lo, IA32_ECX));
 
+	/* The interpreter masks the shift amount; match it so a count */
+	/* of 64 or more does not take the >= 32 path by mistake.      */
+	/* and ecx,63 */
+	EMIT3(0x83, add_1reg(0xE0, IA32_ECX), 63);
+
 	/* shrd dreg_lo,dreg_hi,cl */
 	EMIT3(0x0F, 0xAD, add_2reg(0xC0, dreg_lo, dreg_hi));
 	/* sar dreg_hi,cl */
@@ -857,6 +867,11 @@ static inline void emit_ia32_rsh_r64(const u8 dst[], const u8 src[], bool dstk,
 		/* mov ecx,src_lo */
 		EMIT2(0x8B, add_2reg(0xC0, src_lo, IA32_ECX));
 
+	/* The interpreter masks the shift amount; match it so a count */
+	/* of 64 or more does not take the >= 32 path by mistake.      */
+	/* and ecx,63 */
+	EMIT3(0x83, add_1reg(0xE0, IA32_ECX), 63);
+
 	/* shrd dreg_lo,dreg_hi,cl */
 	EMIT3(0x0F, 0xAD, add_2reg(0xC0, dreg_lo, dreg_hi));
 	/* shr dreg_hi,cl */
-- 
2.34.1

