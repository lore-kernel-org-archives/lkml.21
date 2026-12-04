Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374935;
	b=vQpXXAD+UwMUZ5XrtMch18wdhyjnR03HydzQWVLgItJGHIrI7Rgefhk4dJ3p8vonw8bJ
	 6xkC3XjQlcR8g98HN703Vl5vRYBYMatmuNRfFauiAFRB2Ngm20qEf4RB1+yrmGWBEffFU
	 7SLQgwSD0vdy3ZVXIdwonC0MsBfRw7lcrNhv3cAsDs9Ckd8njfMuyLprr++xmgZyG4fbj
	 xxkYAMscRMd/xVd23HEMc6obBaMpHMIt55Q5+Zrh43CJcdWIz6cDNgvvvgfy/jwJWSgjs
	 H7uBkfJlKnGJHpyWRBDkNuBgd2Ja5EOkglh3VAT+QW6AgtFvX4OdSxxFO5MeumienDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AGnFcAlh9NsUIdOblwNB9OUSuflwueILo+1xHfkU8Kc=;
	b=dbq8ovdmEtUARXsir8lC/HZDaCxrxvUSskXWpcQUqV2WJRSolQ0s/IgdqP5/z1DR84QT
	 euizzfj117abJiV0gyinqzJ+fiur5YfWXn8HII8fhOPhR+l3sFlXKM4q2vl0WwYHd9xg/
	 OocwAjyw0leKav2xuqWbsUKVGXYnBwqMN5d28c0t0z38979t1zx82VyOUuL4095yGkqC0
	 sSB52j5/r+bhB8zL6tQ544KdRy/+iR04BSrfVNynX1KvQ2Bs/pYPCOT8NDoFckrfc+z8Q
	 gS+TM0IdXhLd7P4Pymd2sIpr9TIpoL1z1cLUgSzKhZWNPJmJRmGBuQ1FYD3A9Qqfhuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b="icwRM/Mp";
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15E13606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 09:02:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15E13606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=icwRM/Mp
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so424467a12.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 01:02:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796374934; x=1796979734; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AGnFcAlh9NsUIdOblwNB9OUSuflwueILo+1xHfkU8Kc=;
        b=icwRM/MpJHaoQMQxsB/Y/P66lZjgMC2WdtLaZ41zOSN2MXYTAG8pjQKEO2hevRhB19
         aVytLSyfBibxGh/AO9WCVUwkrYpGScHdl2Jk86Zq6RELMo4Vs4QwZnuyI+HP5d8XghBE
         sHJIjT16UzXPGr8e8NAQ32xgrzA1ZlJH+RRLv2kS/z4+mVuVV7c47YYIOvZLZbqjAq7v
         FHA3G8MqVMSieSWpZ1W6kgrFPsk4b8XhcaZ6q3t2NCFruPDCUZYx9FoM5gfjGvyk5dcB
         lBbxyuH20n/ECxUqh3TcSjw58aKTBK1bEhnBPr8B/6Qvf6CfIEKKfKgUXvZhPWyeldZU
         j2dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374934; x=1796979734;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=AGnFcAlh9NsUIdOblwNB9OUSuflwueILo+1xHfkU8Kc=;
        b=lkXm/xOTyBhQMLS0j1BFqZW7QDKR0FfLACF9vQtDQFLwu0mrzAhyy04DJlwmAp0TFZ
         InkVQfc8nsqLz1jQ1qDNp8z78n3xGhnznljHL6NAPFOE8Bj8mBN4wTEjUp8tUkDdMOdq
         zCm3gAe5erQDSRzYZVQnmitRoYg+f+n1ZBGslLs/YN9cT5/yj4+KltjjflCTrAD3avn3
         gbic9NWCI6Z5ELHxY67lZny4ruqdsEgbv2HJVQxOmS++9+7wbdkVi5JtygKuR7FqTBOt
         YpxrfmhZkyeux4yAhAUVGqYoLSNjHV3OUGswFDx6pMBFMv4/eJUG2AsutWxHxbkNAGQe
         dWPA==
X-Forwarded-Encrypted: i=1; AL+hErEhld1w9whJ1813W5rqLRzGyAWOmvLm+kvpN/k4a7cenIAm8K4EtdWDLc60RTdIbuh2FyDRiZMvrJ63vlM=@vger.kernel.org
X-Gm-Message-State: APuU4Z95TmqAenc1/p6YtPZ8hb0lpimA7SZnXo7sSSkVd4f4OO8HPlgm
	60T3VlpId58MbJ03dzpJxIy4njd8BqcLdo7nB0+BVXcTIUbKlaMUOoXSvM6eWSdcgws=
X-Gm-Gg: AZFdTZcWkQ+UWxyQtIxN9OBZ7/va33981YPnA0EpI0XVexxJ4ReJNAPAZFgTl3Iap4q
	aDFRVcdww9yzYy68rvel4zE51wQ8agLNVp6EuCyvNYuIoCVUbDdvANGBEAoR1qACLWmui/9BG/R
	r7owMG9jDgCAcnxkWqDuFqgm9dcuHGn5yaZDyH807hDGFg1sCb33g5XQCpYiaPXWDAUDYKC+Qn6
	PfB3WU/CPc4+yseBxbBt3Pc5gX1jsZnHqoS62K3SNm1vPHP+t/AJ8DS3vE/3ES1T10OY4wHBjrr
	nSwddTS9/ZpJ4w1X9DxDfquHeGZwkidF8Q/Q89mSNZKwZ8R+qJ+lEdWd1tTNjWI2GjK+m+pSOFt
	QbQrSHX/m+Ec2OGWBeZ68jEsEkxCNE3h+UMSXJcpkEZVbVBjp4KW5yzBKcph4it/uZRGq586W4A
	Lm/TECQhHGzopP8PNURjD5Mj1MOhXhmVHqxW/iyJH3FqlZl+sY6A6b/zmN8Qf0h4VP2qXXaLILH
	UQZqJOXEWCli/k9g/WdCl1yiXRVabGswE/lW0gX0tP9f+uqMPD0yqTV+0byASk+suoZF6isSQEg
	XjJX6UGUXXjb7W0uwf4v3PxILrfi58BRpDTtvUI2cy2uWW0kkJayqibSpR+Z4rHkvM7y
X-Received: by 2002:a17:90b:3c06:b0:3a4:ba6e:65c9 with SMTP id 98e67ed59e1d1-3b5e066b1femr964006a91.59.1796374934174;
        Fri, 04 Dec 2026 01:02:14 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843862sm8255173a91.2.2026.12.04.01.01.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 01:02:13 -0800 (PST)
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
Subject: [PATCH v12 09/10] riscv: implement preemptible this_cpu cmpxchg128
Date: Fri,  4 Dec 2026 16:58:57 +0800
Message-Id: <20261204085859.42277-10-cuiyunhui@bytedance.com>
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

Apply the recoverable per-CPU address handling to native 128-bit
compare-and-exchange. Use AMOCAS.Q to provide an atomic 128-bit update,
with a local-IRQ-protected fallback where native support is unavailable.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 49 +++++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index d669adf3530d2..f8d174a5cafe1 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -415,6 +415,38 @@ __percpu_cmpxchg_case_##sz(void __percpu *pcp, unsigned long old,	\
 __PERCPU_8_16_CMPXCHG_CASE(8, .b)
 __PERCPU_8_16_CMPXCHG_CASE(16, .h)
 
+#ifdef system_has_cmpxchg128
+static __always_inline u128
+__percpu_cmpxchg128_case(void __percpu *pcp, u128 old, u128 new)
+{
+	__PCPU_OP_CONTEXT();
+	union __u128_halves old_halves = { .full = old };
+	union __u128_halves new_halves = { .full = new };
+
+	register unsigned long new_lo asm("t1") = new_halves.low;
+	register unsigned long new_hi asm("t2") = new_halves.high;
+	register unsigned long old_lo asm("t3") = old_halves.low;
+	register unsigned long old_hi asm("t4") = old_halves.high;
+
+	asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)
+		".option push\n"
+		".option arch, +zacas\n"
+		"amocas.q %[old_lo], %[new_lo], 0(%[addr])\n"
+		".option pop\n"
+		__PCPU_GPRS_END(gprs)
+		: [gprs] "=m" (__ti->pcpu_gprs),
+		  [off] "=&r" (__off), [addr] "=&r" (__addr),
+		  [old_lo] "+&r" (old_lo), [old_hi] "+&r" (old_hi)
+		: [pcpu_offset] "m" (__ti->pcpu_offset),
+		  [pcp] "r" (pcp), [new_lo] "r" (new_lo),
+		  [new_hi] "r" (new_hi)
+		: "memory");
+
+	return ((u128)old_hi << 64) | old_lo;
+}
+
+#endif
+
 #define this_cpu_read_1(pcp)	_pcp_wrap_return(__percpu_read_8, pcp)
 #define this_cpu_read_2(pcp)	_pcp_wrap_return(__percpu_read_16, pcp)
 #define this_cpu_read_4(pcp)	_pcp_wrap_return(__percpu_read_32, pcp)
@@ -494,6 +526,23 @@ __PERCPU_8_16_CMPXCHG_CASE(16, .h)
 #define this_cpu_cmpxchg64(pcp, o, n)	this_cpu_cmpxchg_8(pcp, o, n)
 #endif
 
+#ifdef system_has_cmpxchg128
+#define this_cpu_cmpxchg128(pcp, o, n)					\
+({									\
+	__auto_type __pcpu_cmpxchg128_ptr = &(pcp);			\
+	u128 __pcpu_cmpxchg128_old = (u128)(o);				\
+	u128 __pcpu_cmpxchg128_new = (u128)(n);				\
+									\
+	system_has_cmpxchg128() ?					\
+		__percpu_cmpxchg128_case(__pcpu_cmpxchg128_ptr,		\
+					 __pcpu_cmpxchg128_old,		\
+					 __pcpu_cmpxchg128_new) :		\
+		this_cpu_generic_cmpxchg(*__pcpu_cmpxchg128_ptr,		\
+					 __pcpu_cmpxchg128_old,		\
+					 __pcpu_cmpxchg128_new);		\
+})
+#endif
+
 #undef __PERCPU_AMO
 #undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
-- 
2.39.5

