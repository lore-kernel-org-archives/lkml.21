Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798447837;
	b=MLP+s05KliHlBbP9vsOwXY/b/whRcure75mEyk6L/tqwQFGATl2E2Va9qDghtZW6wpOn
	 IEn97Hpd0V1Sh+SvXkz/WXkMTe5GZEKMjYgeEN/FMvfxp6yuACr0XydzvcMjCUnQwhurL
	 rjHVSw45jSjuO4dWX5Vjn/6hyLIdXZXhfnKXRjj2gccCLCwUlT9t80vTdoSmrsYfylOGb
	 brMrVJcev7n15/NIj1WEjc87km+k/VJ9LRjulPhVHPTNEmtGvpsNQuaFWp+miuqPNYlKq
	 0VQQgz5jRJCqiFLnE7JBkmiosZze+f6YeS/AZzM3NA1j6oZUq+DE6jeNL8iRVqPCR4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798447837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Cr/xJdn456hF4LshlQnSlw8nm8UucpqdzLbKR8h1b1I=;
	b=SXaQhpOHsxYEFMvC4epKTt3vVXQ2IhqXzbgD01NaURH0bybyezLbr2ULiCgq1Zt28yIA
	 2sXOSEsEWKyxL94BvJtrqCqpSnQk/0Ouo1UjqGQUemaY5cHOGU4QG9KVQaxc2iSn+vhF1
	 mi6E2S4x+rt6BKjXJeX/sMFKPhCL+1x5WZtD1+Hz4kr4YNsRjIGxKtxv3RlvESSqnzC8k
	 gKzZnKgsfAt6JdiGGSHNcWeH1vIoeJSaFMYgMytGlA0utjsLmFXJ3DdVrVuW7LzszNaOG
	 y+zC7KZZo4O8SO9dgfMkt+fYxpmXJz71Qev9WRwh1wCuEiebJ8XYLvCnENyJuFeivBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=UXGqtosh;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3FA1606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 08:50:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3FA1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=UXGqtosh
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce1bc747a59so4333885a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 00:50:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798447836; x=1799052636; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cr/xJdn456hF4LshlQnSlw8nm8UucpqdzLbKR8h1b1I=;
        b=UXGqtoshYJillUa2IvVPoy+BEaSsplijimjCLHA7NwRmfQ2oScM42pLgpZth6ZL21t
         cYiZOTv9+sjkFsUVKk/A2I7l7kQFCSI/iqQsHQKd6kkWo6d310OL/uHEl+lHHVAN0Jos
         12tTJt1YQTVGEMmEMfDj0SgtD5rqEmHI4sX2iI/XNOyQBRSz0zGMmZWUzcnZfgxbszgQ
         c4HQvUIzEeBA+FtclaEJ17hlYD7hWK6TnEyr74DPOEZE8Z3Iqg2MmvjVVKodfz+ZDegK
         S+Mi3u0sYiJRaegQtJtE/6dg4jxo3a9K/jjJUUZumBkhmOl1oaae0cuZFu+SKIj0TE0V
         sirA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798447836; x=1799052636;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cr/xJdn456hF4LshlQnSlw8nm8UucpqdzLbKR8h1b1I=;
        b=ggYSeuCLTjBfuJPKF4q9hVV9k5GIvuobeZV+MgEyAQFSQz+/EefmZ1tvBS9+Wv0nxF
         4pmz1ALhC0HP03FCYhlWVjUla/H8yHodmkaBbKJ9nJbCxZywDO/ImrXEIJA4gSMfT6qG
         NOwSnuco4DsgR7nia3dLSGvcOzEEM68mG06jmxw0Eqk9dPBGPhOqHf6D9LHt9SBG13wa
         j4fc5Egq74YExcKA8ArEeb6AimMtwWyOL9Qb3cAK/knu5uvm0/O671NzLMnisdWc9gOh
         QP0kh7AYMSob3IGvrAk2ukoO/czjdA//00UxCzULcnn4/fVZiRNT23OFad6uuhi2vuKI
         Fx4g==
X-Forwarded-Encrypted: i=1; AL+hErE4jjpGk8KhvQ2QjuSmCy6MsUurXn90PWB3XuesrYBaqpnbPsC3OTGAtBbpw3lMlMxwL5Cl7zqfgYVXux0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEiWDZPoKPF607OPGY2DDz/emOvNotT3i33P0aYXXEw1aXm787h
	1f2Hxc+3P5G7x2BmXnsTr0ytZ9G5eFOX3B9bcwG5ja2ZZ+PpxX7adchHkmE9RCS3DdQ=
X-Gm-Gg: AZFdTZcqh8yvLBhFKptkYnOPW0BdWc3A53dHdQTD4t8i72dSvsw2N1hx4LbLghJt803
	ONJDZaY68/YMsFAYplYLxJMcYyzf/8Gvftf5e+CwBejlArFD8+2uW4Xr9lPq7XvJGAcjKNbQstC
	C6rjl0FfPam1NGrriDPIDInog46Vprlm38plPqz2cl964YYglyYB1j+g4MVGcMguNl0shkMLEn9
	dtWxU/w6VjNtbJlKYyMGRW2t6r8cMHv8YD2OWnuPCe0GZaqy+3WG0eylCN/ARMdKNhZTrkCt7mJ
	F03QPNdiMb1CTI3bYBGgmk0jyt9NH/aMA2wbml5ntNttW5K4qwxMOZJTTzJ6bUoUBEZWoUUe5e6
	sMJM5w2YkMwkKJ7mcWz2/IHxtdoM4gJQxso/PAFAaYa+o+XZPeTmYOcRBzNVPA69JvVfv8WzRgA
	T+gW4PX0VycoBjuXnBvVta1WwE7PAPsFFqi4lSG784A3n+cuUt0pPqQhkFY3x7afcjAXngeCtyo
	UnG8leLXa10JTW25/ieHUgRnWil3MF4ioAel8idUEXQ0vc1+lOyahlN1gFArI6BjmxdoTaejmnr
	INZvGGs1CMLphscK0ZTdI+B2EZ7ju27Fvx5sCzrzPI10zjy/+RPNM7mvgb0c3iJaUayzFoiuCeo
	7aeEVdK4h+Hpt9P1g3wz/VXgc
X-Received: by 2002:a05:6a20:7f8f:b0:3e2:8114:12e3 with SMTP id adf61e73a8af0-430dd91cf10mr18010286637.41.1798447836089;
        Mon, 28 Dec 2026 00:50:36 -0800 (PST)
Received: from FJ7FR2JRQ3.ramaxel.com ([63.216.146.178])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4533f8d57sm10190731a12.25.2026.12.28.00.50.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 00:50:35 -0800 (PST)
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
To: linux-crypto@vger.kernel.org,
	ebiggers@kernel.org,
	Jason@zx2c4.com,
	ardb@kernel.org
Cc: linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	tytso@mit.edu,
	herbert@gondor.apana.org.au,
	yuanzhu@bytedance.com,
	cuiyunhui@bytedance.com,
	davem@davemloft.net
Subject: [RFC PATCH 1/5] riscv: vdso: Use Zbb rotates in the getrandom() ChaCha20 loop
Date: Mon, 28 Dec 2026 16:50:18 +0800
Message-ID: <20261228085016.2822-8-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261228085016.2822-7-zhangzhanpeng.jasper@bytedance.com>
References: <20261228085016.2822-7-zhangzhanpeng.jasper@bytedance.com>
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

The vDSO has its own ChaCha20 implementation.  Each double round
performs 32 word rotates, each using two shifts and an OR.  Zbb
can do each rotate with a single roriw.

Generate both loops from the same macro and use two alternatives
before the first round.  Enter the roriw loop only when the CPU
provides both Zbb and Zkt, which guarantees data-independent latency
for roriw.  Keep the counter update and register cleanup common to
both loops.

The extra loop grew the RV64 vDSO file from 5632 to 6144 bytes in a
test build.  It still fits in two 4 KiB pages.

Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 arch/riscv/kernel/vdso/vgetrandom-chacha.S | 47 +++++++++++++++++-----
 1 file changed, 36 insertions(+), 11 deletions(-)

diff --git a/arch/riscv/kernel/vdso/vgetrandom-chacha.S b/arch/riscv/kernel/vdso/vgetrandom-chacha.S
index 916ab30a88f7..78f603fa621c 100644
--- a/arch/riscv/kernel/vdso/vgetrandom-chacha.S
+++ b/arch/riscv/kernel/vdso/vgetrandom-chacha.S
@@ -9,6 +9,12 @@
 #include <linux/linkage.h>
 #include <asm/assembler.h>
 
+#if defined(CONFIG_RISCV_ISA_ZBB) && defined(CONFIG_TOOLCHAIN_HAS_ZBB)
+#include <asm/alternative-macros.h>
+#include <asm/hwcap.h>
+#define VGETRANDOM_ZBB
+#endif
+
 .text
 
 .macro	ROTRI	rd rs imm
@@ -75,6 +81,7 @@ SYM_FUNC_START(__arch_chacha20_blocks_nostack)
 #define _20		20, 20, 20, 20
 #define _24		24, 24, 24, 24
 #define _25		25, 25, 25, 25
+
 	vdso_lpad
 	/*
 	 * The ABI requires s0-s9 saved.
@@ -127,44 +134,62 @@ SYM_FUNC_START(__arch_chacha20_blocks_nostack)
 	mv		state14, zero
 	mv		state15, zero
 
-	li		i, 10
-.Lpermute:
+.macro	PERMUTE	rotate
+.Lpermute\@:
 	/* odd round */
 	OP_4REG	addw	line0, line1
 	OP_4REG	xor	line3, line0
-	OP_4REG	ROTRI	line3, _16
+	OP_4REG	\rotate	line3, _16
 
 	OP_4REG	addw	line2, line3
 	OP_4REG	xor	line1, line2
-	OP_4REG	ROTRI	line1, _20
+	OP_4REG	\rotate	line1, _20
 
 	OP_4REG	addw	line0, line1
 	OP_4REG	xor	line3, line0
-	OP_4REG	ROTRI	line3, _24
+	OP_4REG	\rotate	line3, _24
 
 	OP_4REG	addw	line2, line3
 	OP_4REG	xor	line1, line2
-	OP_4REG	ROTRI	line1, _25
+	OP_4REG	\rotate	line1, _25
 
 	/* even round */
 	OP_4REG	addw	line0, line1_perm
 	OP_4REG	xor	line3_perm, line0
-	OP_4REG	ROTRI	line3_perm, _16
+	OP_4REG	\rotate	line3_perm, _16
 
 	OP_4REG	addw	line2_perm, line3_perm
 	OP_4REG	xor	line1_perm, line2_perm
-	OP_4REG	ROTRI	line1_perm, _20
+	OP_4REG	\rotate	line1_perm, _20
 
 	OP_4REG	addw	line0, line1_perm
 	OP_4REG	xor	line3_perm, line0
-	OP_4REG	ROTRI	line3_perm, _24
+	OP_4REG	\rotate	line3_perm, _24
 
 	OP_4REG	addw	line2_perm, line3_perm
 	OP_4REG	xor	line1_perm, line2_perm
-	OP_4REG	ROTRI	line1_perm, _25
+	OP_4REG	\rotate	line1_perm, _25
 
 	addi		i, i, -1
-	bnez		i, .Lpermute
+	bnez		i, .Lpermute\@
+.endm
+
+	li		i, 10
+#ifdef VGETRANDOM_ZBB
+	/* Both alternatives must be applied to reach the Zbb loop. */
+	ALTERNATIVE("j .Lgeneric", "nop", 0, RISCV_ISA_EXT_ZBB, CONFIG_RISCV_ISA_ZBB)
+	ALTERNATIVE("j .Lgeneric", "nop", 0, RISCV_ISA_EXT_ZKT, CONFIG_RISCV_ISA_ZBB)
+	.option	push
+	.option	arch, +zbb
+	PERMUTE	roriw
+	.option	pop
+	j	.Ladd
+.Lgeneric:
+#endif
+	PERMUTE	ROTRI
+#ifdef VGETRANDOM_ZBB
+.Ladd:
+#endif
 
 	/* output[0,1,2,3] = copy[0,1,2,3] + state[0,1,2,3] */
 	OP_4REG	addw	line0, copy
