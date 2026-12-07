Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611175;
	b=GxDAo4WKG7+6AejG063iVzW2zsNDXhTnEeS2iOcXtXv+diIlwl8OxH+ilbADsyfS9C6A
	 LzumdQi79aEdWBC/1IKzhhr87bcXB4gD+lGiWw6XTbAFpNGWTO//5iErDBbQzXRrLKuzt
	 XPVKW6WuiYjzIGtigK0g0X4GJWz8VBVuQ3uhCbMPwN7dWsvekLVPbXmI3/mzBl5Xpigzu
	 z8RrqF34tCvT1w20n9ERmakmblo1siYUA0+H/88TQmFBX1tbOJikTdXqS21ayhkDRe8RT
	 HHWljobY/jR9S67JKuU4Q33FUNPH02p0Tms6QLiYgNSWIGe+rJ/rBXeGDdt2jBYyhtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=z0OfcDfBSSfWWKer+LObHrACyi2WmpPdHY7SrJFS8/M=;
	b=Z+FUZ0RuwydTk2k7BvKHxYX2e6bBBVydscC+pJZaiLntOMF8DqUGMN/wwV6Ig0fMkh8A
	 cIM5WX04Xw/KABXcjEKENS00P6fswyyTtMm6vW6uk7e4wRzCxI06HQNY6PhtF0eVOoG60
	 CpAt+zyYRlOXLqzgAAjfzIKJpoJlog90RN7IBZJJ8oLpyS7ru4j8JYlAgNrSOSXdWpywg
	 DYAICZGiNEsVpVKyggqqUWCcK7eUxBmEwpvtpFj61WxeMIvE86P0IZSKKQa6xFAaW20FD
	 3H2aet1bDcZFwWzJFslrdQm5/RlQ9cREoBX9M6TP87hi0VGuSSNi8MdFqfdPLaKrMqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=IqA+i3Gp;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4069F606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 02:39:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4069F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=IqA+i3Gp
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38747f42472so4630014eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 18:39:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796611174; x=1797215974; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=z0OfcDfBSSfWWKer+LObHrACyi2WmpPdHY7SrJFS8/M=;
        b=IqA+i3GpuXXO6x2j9qeMSsXAYLP2lcaOx8Dh1+6gllVfJ4OyO9zRU0ITAMe3ZjmBHy
         AHYaAdWi07uOgmBE7uV4QYFoyx88gQpRzCveRt+tw+4VCfRB61kPSmB3Hz2HgS3DXROv
         wmNM/HhXHY/D5uaALS21htg3eOyc0jzZr7Ol2pUlTKKRTRBPVcMj3Nsff9abaA5jqtBt
         iFIFETtvb3uKfN5znvQ1yCdByjzuqOrtmF/qUD8Be4xgMtnT8eJ2oV9G2D8NB2D2IH9a
         6NVCup4rPckfOTMamaN/Vn3DjqGlEIAIKhNeAT9kGCBNI6hewUxoZ9fBUQUqeYfMn/eO
         85Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611174; x=1797215974;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=z0OfcDfBSSfWWKer+LObHrACyi2WmpPdHY7SrJFS8/M=;
        b=XTVXqtKz4Z458RxBk1178MpfOkaLJtaT6D4GcpfguTSvvUSkqtuBjNFs2UOfHDE/7F
         DEYUFrU6klW2+cGni/7EJ+cAqMqlyVUZcH0M4zSO4KMRcEU/dRLzys5saTXsKOfdwFyC
         e/DZDvxcWheAcl86TUuXMyrrNyBdvnuvf6cUuZqjdvubTXK8aR7vhZ6U1pv3c64SV6tY
         V0VRPGuVhNIGRM3YP+cwmvrngH3tUN+E8opiCqz0bOj2lOYfsYZlZwLUsCyBECkXvedj
         zZKbKTai5ahuzXy193De/KNnbDNk/xvMjNZpVwBTI4Z+E1iHKEsug9PskJfJIdqVw1W6
         7AQw==
X-Forwarded-Encrypted: i=1; AL+hErHMGwY/u8rn4wsBcboB9sVyvbQJc7UlVwoStU9nKko95R6wHnXB1dSa7iBabdedzn0hxcK5+xN3cIBslkA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFURP7tEXxSF0h+0vVRXRN3HT7S9X1mbcMYHAe/plzHOMNSMy7H
	NREXJSX7sbXk6jF9XyDGBdQHL1iFZtYMTv1DfHOTQpUzqhipFADaPbw8uDJrCyEgc30=
X-Gm-Gg: AZFdTZeZWYGUuy4QcXgDDHqa/l7kJzXahg0nY1+h+Oq3w6gi0EpuUNnhdU4X87moSmO
	7SV/ek+e5EkQIXsnGv1BkwmnWjtELEUM02wGBYjWZKEtxp9eoo5vNmW87FbufT9B6L4nK1WteGC
	p6e3nBDNKqmmo2nqBTT9VdnJjjRYGLu1QdZoY4BkRspSWr2mIKyXDs1OcbTZiUS8tDW34G4KwNL
	129jRRRXpC/0sFlXvgNEdkeFL9qReVrDAwZnynAn6nJQWWvVWXLTP3zNqAfBWc7QCfbuSxNQ/VT
	2na758OsSUOSSpxl4xUXy5NZvblApu6oBMWEv2JCm3toNYm/Y5cP/vlSzO94xjWs6aXzx/39AOp
	nNJ2AEZsC1O6H6CWpJ6CC/386SP7wigaHqxmMxP+W5HKm8XOCEoR1WH2HAIo541SmxMfAT8gtWO
	s1sztZzXCKFctCayiH1UPhJc6m/PJ7j8Q7mvzqX9S1bfG4qhG/vuh/FmfEe3CEBiZ4tmtVOAVGC
	geUgmMVsumKtMdy+o1up8YeRo9tJOBY+duxeMzIyycct1xqUM4nr4zDWn0aghf43KUWfJsGpE1i
	BX2j7DJJKwNDFhQrjhUVUgEJ0CMikSjAdi4+Be7WBsUb7cHMqgz8FoaHAlo1Fz56feM=
X-Received: by 2002:a05:7301:4892:b0:386:a8de:2bfc with SMTP id 5a478bee46e88-38752139e71mr8082101eec.6.1796611173751;
        Sun, 06 Dec 2026 18:39:33 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.245])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm36386314eec.27.2026.12.06.18.39.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 18:39:33 -0800 (PST)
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
Subject: [PATCH v13 07/10] riscv: implement preemptible this_cpu xchg operations
Date: Mon,  7 Dec 2026 10:35:50 +0800
Message-Id: <20261207023553.4591-8-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261207023553.4591-1-cuiyunhui@bytedance.com>
References: <20261207023553.4591-1-cuiyunhui@bytedance.com>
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

Apply the recoverable per-CPU address handling to exchange operations.
Use the shared AMO implementation for native-width and Zabha exchanges
to avoid generic interrupt masking. Provide an LR/SC fallback for subword
exchanges when Zabha is unavailable.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 57 +++++++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index cda5c143a7cdc..18dcf921814cf 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -245,6 +245,50 @@ __PERCPU_8_16_OP_CASE(and, 16, .h, &)
 __PERCPU_8_16_OP_CASE(or, 8, .b, |)
 __PERCPU_8_16_OP_CASE(or, 16, .h, |)
 
+#define __PERCPU_XCHG_AMO_CASE(sz, sfx)					\
+static __always_inline unsigned long					\
+__percpu_xchg_case_##sz(void __percpu *pcp, unsigned long val)		\
+{									\
+	u##sz ret;							\
+									\
+	__PERCPU_AMO("amoswap" #sfx, "a", ret, pcp, (u##sz)val);	\
+	return ret;							\
+}
+
+__PERCPU_XCHG_AMO_CASE(32, .w)
+#ifdef CONFIG_64BIT
+__PERCPU_XCHG_AMO_CASE(64, .d)
+#endif
+
+#define __PERCPU_8_16_XCHG_CASE(sz, sfx)				\
+static __always_inline unsigned long					\
+__percpu_xchg_case_##sz(void __percpu *pcp, unsigned long val)		\
+{									\
+	u##sz ret;							\
+									\
+	if (IS_ENABLED(CONFIG_RISCV_ISA_ZABHA) &&			\
+	    riscv_has_extension_unlikely(RISCV_ISA_EXT_ZABHA)) {	\
+		__PERCPU_AMO("amoswap" #sfx, "zabha", ret, pcp,		\
+			     (u##sz)val);				\
+		return ret;						\
+	}								\
+									\
+	__PCPU_8_16_LRSC_CONTEXT(sz, pcp, u32);				\
+	const u32 new_field = (val & field_mask) << shift;		\
+	u32 old, tmp;							\
+									\
+	__PERCPU_8_16_LRSC("lr.w %[ret], 0(%[addr])\n"			\
+		"and %[tmp], %[ret], %[inv_mask]\n"			\
+		"or %[tmp], %[tmp], %[new_field]\n",			\
+		old, tmp, pcp32,					\
+		[inv_mask] "r" (~mask), [new_field] "r" (new_field));	\
+									\
+	return (old & mask) >> shift;					\
+}
+
+__PERCPU_8_16_XCHG_CASE(8, .b)
+__PERCPU_8_16_XCHG_CASE(16, .h)
+
 #define this_cpu_read_1(pcp)	_pcp_wrap_return(__percpu_read_8, pcp)
 #define this_cpu_read_2(pcp)	_pcp_wrap_return(__percpu_read_16, pcp)
 #define this_cpu_read_4(pcp)	_pcp_wrap_return(__percpu_read_32, pcp)
@@ -297,11 +341,24 @@ __PERCPU_8_16_OP_CASE(or, 16, .h, |)
 	_pcp_wrap_return(__percpu_add_case_64, pcp, (__force unsigned long)(val))
 #endif
 
+#define this_cpu_xchg_1(pcp, val)					\
+	_pcp_wrap_return(__percpu_xchg_case_8, pcp, (__force unsigned long)(val))
+#define this_cpu_xchg_2(pcp, val)					\
+	_pcp_wrap_return(__percpu_xchg_case_16, pcp, (__force unsigned long)(val))
+#define this_cpu_xchg_4(pcp, val)					\
+	_pcp_wrap_return(__percpu_xchg_case_32, pcp, (__force unsigned long)(val))
+#ifdef CONFIG_64BIT
+#define this_cpu_xchg_8(pcp, val)					\
+	_pcp_wrap_return(__percpu_xchg_case_64, pcp, (__force unsigned long)(val))
+#endif
+
 #undef __PERCPU_AMO
 #undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
 #undef __PCPU_AMO_OPTION
 #undef __PERCPU_8_16_OP_CASE
+#undef __PERCPU_XCHG_AMO_CASE
+#undef __PERCPU_8_16_XCHG_CASE
 #undef __PCPU_8_16_LRSC_CONTEXT
 #undef __PCPU_OP_CONTEXT
 #undef __PERCPU_8_16_LRSC
-- 
2.39.5

