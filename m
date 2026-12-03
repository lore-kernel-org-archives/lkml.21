Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306205;
	b=OgQFVRi+JWSEZulAwUnRB/ebbq9TylOVA0HppfyAdErXOjDg5jKnYZb9wV8OLLSmst3V
	 OQGCbldVYyL4NLBbpXzvJ43AcWxwFIWCJuuWaZl/PNe5k0XFL81x5U0VYLy/iY5fa8zmb
	 PYbbP/hmAamBUfteJzAk7PfQPqBIq8kRDkLt5VfC/ilOMaLKrxuvrt9V51L9GPxwdtcuN
	 vkyzm85+INY/chBjKkQgq99LFiTf7uPiFCVT7YjJZ9EyQS1AnJAIiX10kDUM3AaZ2YvDn
	 QN8hafOP3scXGNQm2Dc/Unjy6pxb6qkM39kSfZjg9KGDjGvt5HiAIvSjpj3/4XjG76g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3EC8n9xv81a5pvCkA6n8xjKUjUhx2vN8/fGE7IrAyBo=;
	b=s57ca1WYEVg29+QGORsGkHX93hICekaCcHKEtllx3SBNF3denuHe2NzUM/O8hMuWQj8e
	 lhEQ2qAt4Z5OAiLGN1pSGHW1w2O1RcBTsIfI7DX+H+CieDKHoO0wS4pTwpEdrx3zmq52g
	 cyEU0k3qDDt9MrAdSPBV5cN3KMFG3D4PIyuM6xsQjNEsQcBkGTM9WMl1z/7yiqMGGvijd
	 E7wPGFqvs6yQee83rE6JobkpdJg+1KvTlp4hbO/uY+VZkoO0j1CJZpfe9KzAfX8hZkGqw
	 uphZ2+DWxkNFd4N9rQDOxNLKxgcjiW90Z+In4OngpXDR9vcbMOFSLv1W1dGwvCWFEUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=eDn9iw85;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73901606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:56:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73901606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=eDn9iw85
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so7228890a12.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 05:56:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796306205; x=1796911005; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3EC8n9xv81a5pvCkA6n8xjKUjUhx2vN8/fGE7IrAyBo=;
        b=eDn9iw85yTmJTuzJs7/R6zrYHHfu6YXX1UOifk+k0YJ/ZDXp/i3US4jP3d9GO3Y11y
         0LfMnwaofnZCJOTUUjeQeMJtChcJQaP1wsO9oIKjJX2/8asAXbKIHBZBFWmw2Pq5WE/x
         OBwz/Xrm0a7cO+lS8iQfZHraOuvGT1jj2YjOgzPbrnIS9L1cP1G275ZHLI/ZpmfxfQ/4
         mh/A8iWmRimLOzSrv9BgIFt0Ry3sIHpSjSRaQfpX/D95VUWYUrIP/S97rHeK7i25hQ72
         vdZ7Ae1UvIRw+OZmA/aMUdgzQhDSBlkDO41a8eZsjocQEeJn27VfDiCmbHXER9B2rkh0
         V9gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306205; x=1796911005;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=3EC8n9xv81a5pvCkA6n8xjKUjUhx2vN8/fGE7IrAyBo=;
        b=W90VFWN1iGBsHXaQFH8Ax7R9OlkSFxHcBCwDOaTkEq8k3z58HtGo6UikvrDgabRwbt
         ANo2f11PdvxXxtOWTql+HEa01+mVziCLIugW9/Hw2FaEjFibtT8O7Y1FKggZ8XH7R0gk
         ETdKD+Qk9L7zJJULopx+RVs6oDY35Buj036Jqe5WfSie/dHgbNZ7lI9elRETE+DLUxDq
         coVR1xvsduvOTXF1XmPjvhYFbUEk1jK9+gmyZvXJIPsnG0SOHMLdLRXwgHuTwuBHk4Ru
         VuWKgPFjhaAR9srncySD3nwCO4RWZBB3qvvu++a7WpZMF+UPhMdREYXP7ShwMqX5tbOc
         xeag==
X-Forwarded-Encrypted: i=1; AL+hErGMRu5WzdkgNHSGptwRnwyXUGeoiUO2IxdMcER8huufJFa09UH5189RMzOvtvoJNLpcBw2x76ZIUDjMOR0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/rm3drPHGlTY7g58A5+xqe8tayRf2jctwNuOUBRQLl+F3g4LBc
	vG9JvWXXE7ihMHTqS5kJ+aPHlYdzckFjagNaHU1vJwHthXAou6dzydgmR0mRRCxJGuI=
X-Gm-Gg: AZFdTZcFfr/rPaP7WQ7QoU8mkFXOLZcMEyR9zrkzBvC9fKr+/oNq6yHnvRGbotDkJWh
	s+9S1NT+y6lKXEYkxQnkIt7+wXPOcbNwpSbYuhAK8B0881v73Nye8SNHOJ4nMX0owmW4+CM6vme
	dHeD8cFBDkmz56p8YVxkDys6LejZPe0oMtSRP4g4bNMc3khCo+ugO1TWUq4Vn6oWUmrvpFCfy/M
	YcwFJnMUBHVkkAoiwisqqqWTZFFimXF4GNPSJOMzekcv5mzvinT9VvcsXGF5uE5q/bv9A6vtJjE
	U6rUIzGdfgfsRjuaS4D4zZfVq1hWrGDKroa2nIfyxkxMzK0g6vLZ7/l5Q6zZ78LnF68gbCqg1Po
	oykFBNbJhxw5YDxJfr+YgqlCTfEoab1KMFOgbcZPAZwBpslf7oZkpItTueZ3jT6kQYdL0oZLudl
	I26aYCXugJBibmMDUvekQ95pQMkzr8RijVjnBAZdGblHmKANpscvu6nACUH7Tp4f3i1KcokWH+m
	QXH9QSu1iGqJAQbMoNe6GqevVT5rO414JMTrk53AB3GcCu3pouZhrECpP+0O6ppZ6+wKFWv2Svi
	qKCuQlLuN/LGVtVSiR1D4BknKoEJCJIZGXfvzhSINJaxlkiZ5zmbe3Ws5Pn9ozfWf1Qk1ukiUtr
	RVdOVJPyyDfhi3Q==
X-Received: by 2002:a05:6a20:a10e:b0:3d3:adbf:7781 with SMTP id adf61e73a8af0-4014c94a78bmr45960052637.22.1796306204649;
        Thu, 03 Dec 2026 05:56:44 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4aca2sm23807023b3a.32.2026.12.03.05.56.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 05:56:44 -0800 (PST)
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
Subject: [PATCH v11 05/10] riscv: implement preemptible this_cpu void RMW operations
Date: Thu,  3 Dec 2026 21:53:23 +0800
Message-Id: <20261203135328.32990-6-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261203135328.32990-1-cuiyunhui@bytedance.com>
References: <20261203135328.32990-1-cuiyunhui@bytedance.com>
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
index cd88618889494..e39210ddd5026 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -221,6 +221,23 @@ PERCPU_RW_OPS("ld", "sd", 64)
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
@@ -241,6 +258,27 @@ PERCPU_RW_OPS("lw", "sw", 32)
 	_pcp_wrap(__percpu_write_64, pcp, (unsigned long)(val))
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
