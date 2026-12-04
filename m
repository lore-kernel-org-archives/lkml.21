Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374852;
	b=V/8bxnuFkw9z5br58MDBtqm5+jIb0CcJR++6fT/f/c1N8zLiu22dC+NUmVcWcZLLrn/v
	 d8QMkWqIrUEIwxvCv3VphXBEbBl4Y52H6P3S6/nGsjPtkNst5SP4ZPN9EVkJHBuIJ1xBT
	 rgAampJ3BBqjD6gYoacs9ldpHauQOZZJhfezT+XiNfnmhEW4zIv+uDTE0aTRGdO17gpPT
	 Y/6Liy0yxH7WQAKX8+z2I2lG83SqF/OYO7Pmyy+a3f5Tj2Rer2Mpz76+2ernsnrWGDsrO
	 f3tUZyOOlavi9xDD+bcki4c1TSG8qfqTaFopLJH0rXoEmlwgqawIcgd8GtdqGULGmTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uyAFsb22BCYfX94Lok1gcglLif2WBaQPr7S9If+ov/Y=;
	b=biv6nztH864mwHG0g6Y0fEzF5JaciEEg3bkkPJQTCsSKs+PZfMpN8ksBi5SrlhS7Yil3
	 2mRyoRDwbfY1B96aoNFif87XPCzW/xDYEluGz674tlGOTt/LrSxkdBRb+luTSDkXQq2rp
	 h27pRxOQR1k9vO3Czg8wK/c/uEVHbDMmerN1n5lohKSkwVbbGRvQ/yVbRcJ2JA7eR6Zf0
	 Qiz9Htp2SKGOX0GZkbCb3Fj2Tk1Uy3jarM7HuCkgSMimqTqvX0Lw6j4kyplWg31eVDICC
	 v2qg1m03OW2XRLt4tjAHqRrMWQPUqa02pBfuBC3QU9lOy/2K8x+2VVWbRtJyRCtELdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=hnveNEnt;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0231606A32F
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 09:00:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0231606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=hnveNEnt
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8b58d6f67a5so419399b3a.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 01:00:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796374851; x=1796979651; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uyAFsb22BCYfX94Lok1gcglLif2WBaQPr7S9If+ov/Y=;
        b=hnveNEnt9a5M9221zSURLvTZoVTV+fCjd74SB0Q6tbNy1Fnwo7TIcrnPKQ0Xc+mGL8
         U1xNYVFjA+EbUz/y0W/swHHkB8c4qTP9Xsr3VRXJlN1KdASHNwZr+m4yzXtkKJm6O+/w
         KyMgl//H5m2Ovm4sCWalE1ZsOBszpQJIJEA4jlrb9AGyM4ZeeZ7FtpN+7HF7H+n1YFzf
         tVYGaioO5BjziqTUdhBoAQVKqV2q3kw1inrnS3bmuUybJWOPk2oH2wyJdx9x0Rqm6Oi7
         lwzMvfV6CaU5QyXHcq+cAWCSfk+x7JFHFsa0QqCEKuAqFgsoi+Vl2XKG/mJ6zsP6F41q
         Wt1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374851; x=1796979651;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=uyAFsb22BCYfX94Lok1gcglLif2WBaQPr7S9If+ov/Y=;
        b=pcJP1HMIAWHN5JzaKkHEZgzFGM77m6rFBrEvW0n25C6V1AnbvDhyWY+hEDBJnu4tuO
         hpInHmErl0F5ZvC4n5JO3+VQde1gEgIbxTWbcqHDjKitNdltd1JWbWNx2PBWp3hitdup
         HTIrnQTqOu2BOa9KPYk8P3XyVB8Ipf3XckQiDHxNWtglWTxhTn4+jMxpjSc4iPN3qjKA
         rhSyXxmW/fDWAq6JCmX6QNW5ISHC4pY2iAsIYbpZCUTOw1n6VR2p+6A77n3dkc/PPa3O
         bBTjurMQZ6YmqVCYIZiyfzzv0jCQ6afjrr9FxOXpu8HX7zFJBzw17ylvuyf3uv82bVqJ
         BPqA==
X-Forwarded-Encrypted: i=1; AL+hErHuKgoorVg4sdhUx58nK09s2wbDQMmzsHDefDkBnX4CMzYPSoqP6TmHnwpgrTRTYFSUz5UGS2VZSXl1BbI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/TX+vrg2kFaC0+hXY+D6kmV8jXY+FmYNOPBzwivSxgRWqF3UQC
	LP9wGgMT8dDq6ggqi6W3RF0LIKsKnZR1WN71BNLRxywzjE1uf68QW5wWHVfPyvCZgUU=
X-Gm-Gg: AZFdTZcaq0/Uij8J6wzvWTZ54W5z4sTHyk2C7etZdHfWX8i2YGN7ofY946x82L8WPy0
	YPL6nvblEu+wBvXxP+nVjVXlplRlOteCq4nbJfO62d7dHxnlxSULsC+uJBCRKFYcEGCtH/HFjW7
	csOCgCkxrUyoUXWoirbDmfJUo8Feof3od3Xp/eOmQkgWygL+gx8DXYF+/Hgvb3xBuuun47ukwjB
	I2V5V2UzI9qzwkmqqKqaBgMt0sRldcwUTeG9JD3RWk+pRgp1asuAgNBfUDXraq3fDnRkJou67sI
	fRa6ct0DzkvHPbCF7u1lPETun/kAJk1oP47U8jypicftlTrUZNuZUgZH7PhO4KUuauKmCyLx/VM
	1szhuA35iY0wst7Qom69q3/0GT2Wpk84COmefl+6et+2ucVhD5tvC9+R9e8OQsvd09qjxN/PHKp
	mvhpwo0MfLi29uazn4zSqN9VuWM9t1FYD3ZIzyHxnLmQ3yjVIn0VwRd5GXfplsax/LSiTsRBb1Y
	ExxIJtDqsO9AD+hQnLXzgepJspt1ETMrhrG3JsycfPuUgqbtGQ8m8FruOVnKkr2FzXv7kdR92uU
	+0TSpLNjnmd+Y8G+oDUwJAgf/hR8F6K7XX3vlbPCQOwmYlS8JD0XFl2VtdSolxgi0VGLzj411Md
	JGzmsqBS5XZbu
X-Received: by 2002:a17:90b:4c02:b0:3b0:aaa3:ce8c with SMTP id 98e67ed59e1d1-3b5e0692b3fmr1076050a91.14.1796374850731;
        Fri, 04 Dec 2026 01:00:50 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843862sm8255173a91.2.2026.12.04.01.00.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 01:00:50 -0800 (PST)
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
Subject: [PATCH v12 04/10] riscv: implement preemptible this_cpu read and write operations
Date: Fri,  4 Dec 2026 16:58:52 +0800
Message-Id: <20261204085859.42277-5-cuiyunhui@bytedance.com>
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

Apply the recoverable per-CPU address handling to read and write
operations so they can remain preemptible across CPU migration.
This avoids the preemption or interrupt masking required by the
generic fallbacks.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 66 +++++++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index 6fc4cfd6b679e..d46a32c78c5dc 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -178,7 +178,73 @@ __percpu_##name##_amo_case_##sz(void __percpu *pcp, unsigned long val)	\
 	(__force TYPEOF_UNQUAL(*__pcp_ptr))op(__pcp_ptr, ##args);	\
 })
 
+#define PERCPU_RW_OPS(load, store, sz)					\
+static __always_inline unsigned long					\
+__percpu_read_##sz(const void __percpu *pcp)				\
+{									\
+	__PCPU_OP_CONTEXT();						\
+	unsigned long val;						\
+									\
+	asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)	\
+		load " %[val], 0(%[addr])\n"				\
+		__PCPU_GPRS_END(gprs)					\
+		: [gprs] "=m" (__ti->pcpu_gprs),			\
+		  [off] "=&r" (__off), [addr] "=&r" (__addr),		\
+		  [val] "=&r" (val)					\
+		: [pcpu_offset] "m" (__ti->pcpu_offset),		\
+		  [pcp] "r" (pcp)					\
+		: "memory");						\
+									\
+	return (u##sz)val;						\
+}									\
+									\
+static __always_inline void __percpu_write_##sz(void __percpu *pcp,	\
+				       unsigned long val)		\
+{									\
+	__PCPU_OP_CONTEXT();						\
+									\
+	asm volatile (__PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)	\
+		store " %[val], 0(%[addr])\n"				\
+		__PCPU_GPRS_END(gprs)					\
+		: [gprs] "=m" (__ti->pcpu_gprs),			\
+		  [off] "=&r" (__off), [addr] "=&r" (__addr)		\
+		: [pcpu_offset] "m" (__ti->pcpu_offset),		\
+		  [pcp] "r" (pcp), [val] "r" ((u##sz)val)		\
+		: "memory");						\
+}
+
+PERCPU_RW_OPS("lbu", "sb", 8)
+PERCPU_RW_OPS("lhu", "sh", 16)
+
+#ifdef CONFIG_64BIT
+PERCPU_RW_OPS("lwu", "sw", 32)
+PERCPU_RW_OPS("ld", "sd", 64)
+#else
+PERCPU_RW_OPS("lw", "sw", 32)
+#endif
+
+#define this_cpu_read_1(pcp)	_pcp_wrap_return(__percpu_read_8, pcp)
+#define this_cpu_read_2(pcp)	_pcp_wrap_return(__percpu_read_16, pcp)
+#define this_cpu_read_4(pcp)	_pcp_wrap_return(__percpu_read_32, pcp)
+
+#ifdef CONFIG_64BIT
+#define this_cpu_read_8(pcp)	_pcp_wrap_return(__percpu_read_64, pcp)
+#endif
+
+#define this_cpu_write_1(pcp, val)					\
+	_pcp_wrap(__percpu_write_8, pcp, (__force unsigned long)(val))
+#define this_cpu_write_2(pcp, val)					\
+	_pcp_wrap(__percpu_write_16, pcp, (__force unsigned long)(val))
+#define this_cpu_write_4(pcp, val)					\
+	_pcp_wrap(__percpu_write_32, pcp, (__force unsigned long)(val))
+
+#ifdef CONFIG_64BIT
+#define this_cpu_write_8(pcp, val)					\
+	_pcp_wrap(__percpu_write_64, pcp, (__force unsigned long)(val))
+#endif
+
 #undef __PERCPU_AMO
+#undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
 #undef __PCPU_AMO_OPTION
 #undef __PCPU_AMO_OPTION_END
-- 
2.39.5

