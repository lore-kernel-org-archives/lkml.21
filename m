Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374869;
	b=nUM/BhIa/+3D6M+W6KNhv+cJ3mJJph5kUhX2wKb4foPLWkwXK0YQda+GgyKYmRDd5LbL
	 DxTJJdKnTzbqontdb6XJG7DVX51L3S3vS/9W6XNtizGbpvptA6yzC+ah18gRuvLabS9Z3
	 mPzVXjZh5smJ/UyJJKKLH3n/RVURHM+JdHmGKxhQAgj2FB51gkDAjwp2VrAt+yy5W0eYv
	 SQduihpmB6H/lKX8svf7TWZLAicvDfwUyYKOh2Fm4rRmZAEUbET18dgJRE5wOEuO+oomM
	 UxefTse+A//yo3SHID8h5vr18RKalwLD9B9SxKlageIBr4bUfx3+HanYfkRClv0MLng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0XMBmNzg0XDAmPdJFcpHeq9cQ5EHgr83ndekxo3dV+Q=;
	b=bIjFveSQI7HY3SPHDwn503J3Y7/mCQwRqUQSSAopwEoi8ecZdMa+qw8U4kuZ4Jr9oU3C
	 MTTGhFQklbOvjKljeJBDaroNQtGhwU28mAoau4zaThAbhikidDqIheZF792nuArEVAuUi
	 eAsbCTm4XbB5qcQEpvNJpi0liy4J6bP9zbjhIgKaei2LrkcHnvF1p8+WtNkkiVxVo4IOs
	 RKe0l631bohUFwrrbb0KvBKaRPU8JVeOiYXQ2f7oqll/7MUuBQeLNBmo56BMFHOKLp/Ov
	 xZCjHZE909hfiGvEI6pejS5d9Z4Y7WfzqqDBBnxM3xZYRqQ5ULcrMqzH7yKNKX4X5MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=flJC48y6;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABF80606A32F
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 09:01:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABF80606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=flJC48y6
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8b58d6f67a5so419540b3a.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 01:01:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796374868; x=1796979668; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0XMBmNzg0XDAmPdJFcpHeq9cQ5EHgr83ndekxo3dV+Q=;
        b=flJC48y67gVKr7FY1SH4D9Ov6YQktkynUro+d31M6Pp22M4V+8GJq86nO28ssI5gOH
         fJebsNPrQO/hk8CXucUbzGfhQrljaUqRNaAXkRFVZdOcb+oXhC1OOPpS8bCy76B25gQg
         /+W4NpZozgndn8epM5pg5y8hKr5clYby2kMvNiLuk5+oiRGboErgEcT5H/vyxlUXw7pV
         kEtasRXiMJ5kjG8BD83fSzgMfA35m49zJp+MXSP99UoJ7EWBL2IZyinvTMPC01RV/hYx
         b1ffmEG0uJgBUZQUCksQJmNEQG/sWPEbnZGrncy+Oh7DoKpQtzYpcdAYjcN2vI5zDO1K
         faEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374868; x=1796979668;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0XMBmNzg0XDAmPdJFcpHeq9cQ5EHgr83ndekxo3dV+Q=;
        b=Jjp0VGDoqy/1D3pz7zY/3JfxZD2VrlLdzFev+Wxs3ydRSlub7RLTYzg9fdXIE2utO3
         PxdifXX8OeCiOkz4xeSOuvteL//51aRd+p4QjD5D3uVN7BwjizRGHcVdEP8ax/0Cz7ob
         QuDpYIoecbU1UcXdbQngRlss7bnm3iX+wecNEWENOdoReOjNSoLRSHXnU3/ViBFN0Njv
         9qNKFF7jzfAASsc3INGc9N2isiE4mddnl1ENIvMvzKCmXbNmVgZR3uAB9aBBGH2c3RcJ
         gbOX2/+L+CZ9lrzoOZyrRWPSyo4mnhLlpN5YcQR0i8ojq8ZujgvmDBZKyKe6/3JuxM/b
         c0hA==
X-Forwarded-Encrypted: i=1; AL+hErHXWm88DfIheDojPUFwwVVLjWilkxkHLqUI0vC9Qgwcsj45f80uVq0i1qZFPIiFlQkr06UfcKiHDgm71Xs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+OrbROzyW5A1NWaITgHJlK1bLe6lZvn0odsNp++NtJgw8dP+ju
	uJP/EAXQAp6G0SpKV7xIq9LKZTqiwLLc10qAYVjduE8eb5te4ncEoLW6bBCfZ+kxeG0=
X-Gm-Gg: AZFdTZe+N5k/M+s/3zp+TD4OTFGkhHibtPUwqMHj2di2KZz1nszkohWtg49SioEc4X8
	L93gJBR9Bp23xe7QtVLmsbYsYUj0EetXicaU8gKVt8IKq1QIpt90XAeAVbS1kjOAM5IylQRTS1W
	saOoPu7Rj2lr+8AlPGoHz42HwRC5GOazBxHz8i02iJIQ/BJQYUwZKA3bQYE7mAC2Y7WzeBB5+QB
	BdyQXFTRFgVuzTVZYQ9w1w7+BXvMqUt0XUG8TEBxHiLwH4S7yJILVRPR2dPPw7xsecJvj+QIGNf
	f3UGd7xsWnRA1dlX7BGAtEUHv1NJ3pBAZ5HudKyTHQZzCwE5GtTTA+W+TYu2wQ+hjX9Yv1KXXZ6
	0MmxFfScutoXbm0PWxaHPFPwl8qk6TtZyknTwppBE3N0SHcTSZLcHraPBtqLTBtf5Q9YPDYO2Cj
	AjxZrLE9UB7MQ0JhtXLYEudb0u14B+y36GyHG/eZmECF9ZLOEXnpHOByZ6KwCCcGAeXGbTKJDxd
	rjmNvn/Vyqwvnt4ZX3+0gs8/ySY2JpxCL0DLEIHr0iMWFfHhT9y5yqph2ahL8bsCERCIKFNJLV5
	Gwall+AyqE0Am08GFLCsO756ZfYj3OmfvTXFxyGlbz6bHLbmBYM4710QO4ZXTBOe780=
X-Received: by 2002:a17:90b:3852:b0:3ac:7e3a:1033 with SMTP id 98e67ed59e1d1-3b5e06ef384mr1179884a91.59.1796374867285;
        Fri, 04 Dec 2026 01:01:07 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843862sm8255173a91.2.2026.12.04.01.00.51
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 01:01:06 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	dennis@kernel.org,
	tj@kernel.org,
	cl@gentwo.org,
	oleg@redhat.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	bjorn@kernel.org,
	pulehui@huawei.com,
	puranjay@kernel.org,
	broonie@kernel.org,
	cuiyunhui@bytedance.com,
	dave@stgolabs.net,
	david.laight.linux@gmail.com,
	jszhang@kernel.org,
	tglx@kernel.org,
	conor.dooley@microchip.com,
	thuth@redhat.com,
	ajones@ventanamicro.com,
	ben.dooks@codethink.co.uk,
	rkrcmar@ventanamicro.com,
	samuel.holland@sifive.com,
	zong.li@sifive.com,
	debug@rivosinc.com,
	seanwascoding@gmail.com,
	andybnac@gmail.com,
	menglong8.dong@gmail.com,
	cyrilbur@tenstorrent.com,
	wangruikang@iscas.ac.cn,
	atishp@rivosinc.com,
	apatel@ventanamicro.com,
	arnd@arndb.de,
	nathan@kernel.org,
	nick.desaulniers+lkml@gmail.com,
	morbo@google.com,
	justinstitt@google.com,
	qingfang.deng@siflower.com.cn,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	bpf@vger.kernel.org,
	linux-arch@vger.kernel.org,
	llvm@lists.linux.dev
Subject: [PATCH v12 05/10] riscv: implement preemptible this_cpu void RMW operations
Date: Fri,  4 Dec 2026 16:58:53 +0800
Message-Id: <20261204085859.42277-6-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261204085859.42277-1-cuiyunhui@bytedance.com>
References: <20261204085859.42277-1-cuiyunhui@bytedance.com>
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

Apply the recoverable per-CPU address handling to addition and bitwise
AND/OR operations. Use the common RMW helpers through the void wrapper
to make the updates atomic against interrupt handlers without masking
local interrupts or disabling preemption.

Link: https://lore.kernel.org/r/20260826010748.zphu3wh2hlm4t4o2@offworld
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 38 +++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index d46a32c78c5dc..6d0a11b49563f 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -223,6 +223,23 @@ PERCPU_RW_OPS("ld", "sd", 64)
 PERCPU_RW_OPS("lw", "sw", 32)
 #endif
 
+__PERCPU_AMO_OP_CASE(add, 32, .w, +)
+__PERCPU_AMO_OP_CASE(and, 32, .w, &)
+__PERCPU_AMO_OP_CASE(or, 32, .w, |)
+
+#ifdef CONFIG_64BIT
+__PERCPU_AMO_OP_CASE(add, 64, .d, +)
+__PERCPU_AMO_OP_CASE(and, 64, .d, &)
+__PERCPU_AMO_OP_CASE(or, 64, .d, |)
+#endif
+
+__PERCPU_8_16_OP_CASE(add, 8, .b, +)
+__PERCPU_8_16_OP_CASE(add, 16, .h, +)
+__PERCPU_8_16_OP_CASE(and, 8, .b, &)
+__PERCPU_8_16_OP_CASE(and, 16, .h, &)
+__PERCPU_8_16_OP_CASE(or, 8, .b, |)
+__PERCPU_8_16_OP_CASE(or, 16, .h, |)
+
 #define this_cpu_read_1(pcp)	_pcp_wrap_return(__percpu_read_8, pcp)
 #define this_cpu_read_2(pcp)	_pcp_wrap_return(__percpu_read_16, pcp)
 #define this_cpu_read_4(pcp)	_pcp_wrap_return(__percpu_read_32, pcp)
@@ -243,6 +260,27 @@ PERCPU_RW_OPS("lw", "sw", 32)
 	_pcp_wrap(__percpu_write_64, pcp, (__force unsigned long)(val))
 #endif
 
+#define this_cpu_add_1(pcp, val)	_pcp_wrap(__percpu_add_amo_case_8, pcp, val)
+#define this_cpu_add_2(pcp, val)	_pcp_wrap(__percpu_add_amo_case_16, pcp, val)
+#define this_cpu_add_4(pcp, val)	_pcp_wrap(__percpu_add_amo_case_32, pcp, val)
+#ifdef CONFIG_64BIT
+#define this_cpu_add_8(pcp, val)	_pcp_wrap(__percpu_add_amo_case_64, pcp, val)
+#endif
+
+#define this_cpu_and_1(pcp, val)	_pcp_wrap(__percpu_and_amo_case_8, pcp, val)
+#define this_cpu_and_2(pcp, val)	_pcp_wrap(__percpu_and_amo_case_16, pcp, val)
+#define this_cpu_and_4(pcp, val)	_pcp_wrap(__percpu_and_amo_case_32, pcp, val)
+#ifdef CONFIG_64BIT
+#define this_cpu_and_8(pcp, val)	_pcp_wrap(__percpu_and_amo_case_64, pcp, val)
+#endif
+
+#define this_cpu_or_1(pcp, val)		_pcp_wrap(__percpu_or_amo_case_8, pcp, val)
+#define this_cpu_or_2(pcp, val)		_pcp_wrap(__percpu_or_amo_case_16, pcp, val)
+#define this_cpu_or_4(pcp, val)		_pcp_wrap(__percpu_or_amo_case_32, pcp, val)
+#ifdef CONFIG_64BIT
+#define this_cpu_or_8(pcp, val)		_pcp_wrap(__percpu_or_amo_case_64, pcp, val)
+#endif
+
 #undef __PERCPU_AMO
 #undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
-- 
2.39.5

