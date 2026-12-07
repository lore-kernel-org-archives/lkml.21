Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611158;
	b=L/7mBVmD9KOhLD8Cv5AFKsoMCbTZc7rYagtHnbBk1gcKYYSNyHoKww9dx5AcxLO4cltU
	 JGXtNfdV5TG/OjfWnOLROmxMBaBCiTaI04tSrwZw2Yf9zBYLHYupFUhKIyjGNI/CGtEv7
	 /RvUhKRpJztBKIzp34GrRob2PBNwJP+IicBKrn2Hu6HP1ed+BeojgyUv5D8Vbh8/HNZa9
	 v/zxNi5NUVGOLxLr0HCbqYBdgADETjc8bad77mw0z7k+qV3eMQs05AeeeKjXX8K1x9xyc
	 h+pBCGngY1QEmmAMHZcym08sAIFzrIaShE1xXvMkIMJczt7wQz0YTe5bKUWZ4IE7RNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fBWC0Qj2xatogLPccIvah1GhZNBdWNLHS7523e6+g7A=;
	b=wICF5Xvu6js9Br1fiTmczcYFHRmLHxXIxubzRCopo6aF/tByC8C8jDA1LHKekjEOjAhX
	 nj+uhiDh7f0E6lyYBSSZv8ATV7WJIHCoruyG+vxAp0MqM/MtrRlt4GzgvpX4/daEz917r
	 wYB9HqURVOXYjvpuy8cI+6ptAWXzkLERW9y+P+bLggcOFS0ngLgWJux16B2RM/fz08rUs
	 lT4f4lqZ1St0B4UcfiQYl3YdBrAzL9Cm2pbrYCZuH5z/tVhXMpwcDE5FYlF1vXtozY4Ay
	 ULz1L4AxJoF/3LxbXjC2iEa0H9piNyQovnl1Oi/B7xz+sqZpwjLPlqHHo/TZ9l8fS5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Ah6YsvxZ;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84572606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 02:39:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84572606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Ah6YsvxZ
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso61755c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 18:39:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796611158; x=1797215958; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fBWC0Qj2xatogLPccIvah1GhZNBdWNLHS7523e6+g7A=;
        b=Ah6YsvxZ3gF0GNbV6/52qGz7qSJyFWc4WCJxxxzPOqSkOa0pc0y9hMg8omPrebsSEu
         2i565tOOTbuODGFtoXauyScnUCWECxgGbdeNIMAmoCsOy97GY8/e6vyDSOtY9Mxp6j+d
         pob4V6d4Koq0s9g2xcCmH3XaVoMYmrNJxDEKiEr+Qu5cBC9o5jT1SvRzDx0NPreNNBSA
         cNK2WZ6iGvXYLJ1URemuCIsOTWAS6vyYtjV/9cuPS4EtL96kutFTbVDVq5CSWxAuDA4T
         K642QYgJ/7G93nhrCjXpj1bHS2916Uyzr/AzH+oLQKDKPw3B5Bx3BRrKTF3GUtSQO6Rk
         K3KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611158; x=1797215958;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fBWC0Qj2xatogLPccIvah1GhZNBdWNLHS7523e6+g7A=;
        b=QE7cRX4hUjZHM+flO0bV359m34xnkx3AHrWmWmGnk5FuEFlfU8qbOgJ5+kYpHZ4waR
         60EmYrDK7geZBTsiUHmmMZ3I9i/MQ/swTVehdC60/2wpYZCkOEQrS3926NlSn3cUR9MP
         79Szob6i3/cGKlR7igNbuhc7yDGXF2GF8Ne/TJRC6aDJzk+xwkqjyNCVVCOYxwwntyVK
         bnrxPKDxzuOSum+WN4f/qx7QHyQnwlpv41JRkn55WSq4Tbjfht3EoLrK1Pklt5zWJjVd
         BuE8ySZIUg+AE6sid0bsW/6TW/imLz9LifJertoccH+5UuODpombLdbmY9BK4/ixYr+V
         n1mw==
X-Forwarded-Encrypted: i=1; AL+hErH20XVs144roVO7TzrXjOdGRsSIRDN90J37+/wCjLrquExwCrVPMboI3UM34MRRrrahtA4RaFhmjhxbRSE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Nx05eDB5+hMhDkgnD8IKcJSZVt7PvNARizHlqxNZpNYIpz3dk
	DNiRcIv1c52S+/R/+HIbKC6Carr35Oo64PqvL9sZO7CMF/7Bar5TEIudLhVBolMW6VQ=
X-Gm-Gg: AZFdTZd+b+jFUdzrGGxOC9XKFYZtU/5gVOWVsR+jpu2aBLmQhwjuSUlJqXfQfEANLI+
	jYmhi+/XjlC+Ki0eW8XfFhaPwN386sKpMk54SzfcdKSOcu/UDUkqfeBO3rW+oXK/I9VvLlyKvhX
	MJ0+ZZLi9kiKXEmNUCMTTPfI+dXk+cP1yfbc3WiYE4gnfboTbN4T5yYf5F4uiUCkpy59cyKZLKD
	C18EQdlsI9jAQzUL5GoFPoeHW3LAahbXnlOOp+H2CIbu5fsvYyKV0n0whk264Eoj44+FerdG6Yt
	Mub70I/KoIVPWSctIb90YHlP0RlmB9U/YJ8k63PT94NvFS6ZjpPk9uHq4TtDU50Q/aT+TttOgqT
	wcSM0PdmMorUUnNH+LwY+eaDNaY+yoCVF0dSD0yWXCKffMOAmh2DRgu8eI3AhiuKVehbHG+1kM0
	70wLnLIkx4eJYqeu8H5+3fKjct6b77LpXY2/8FwgG6d3ILK/H5MzTg5RrsNZgZHRnVrofCdK2rC
	VbJfMZnQ4GlA5/XCz9GtQOJsP1kSUuKayEEClN2X3mSn+zZ1IEiPLDzy51pdIhXyWtkTejJAPZT
	hN9IGhvK3Rje7nvrU5jGJsGfydv1AfdKibcPrNurNgkIzGtGw8SBAl3SMylYd8PDG6Uq
X-Received: by 2002:a05:7023:a4d:20b0:1a7:78a3:bda8 with SMTP id a92af1059eb24-1b5d70f8d2cmr8782114c88.27.1796611157603;
        Sun, 06 Dec 2026 18:39:17 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.245])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm36386314eec.27.2026.12.06.18.39.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 18:39:17 -0800 (PST)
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
Subject: [PATCH v13 06/10] riscv: implement preemptible this_cpu add_return operations
Date: Mon,  7 Dec 2026 10:35:49 +0800
Message-Id: <20261207023553.4591-7-cuiyunhui@bytedance.com>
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

Apply the recoverable per-CPU address handling to add-return operations.
Use the common add helpers and value-returning wrapper so void and
add-return operations share the same atomic implementation.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index b31bcedbf55dd..cda5c143a7cdc 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -286,6 +286,17 @@ __PERCPU_8_16_OP_CASE(or, 16, .h, |)
 #define this_cpu_or_8(pcp, val)		_pcp_wrap(__percpu_or_case_64, pcp, val)
 #endif
 
+#define this_cpu_add_return_1(pcp, val)					\
+	_pcp_wrap_return(__percpu_add_case_8, pcp, (__force unsigned long)(val))
+#define this_cpu_add_return_2(pcp, val)					\
+	_pcp_wrap_return(__percpu_add_case_16, pcp, (__force unsigned long)(val))
+#define this_cpu_add_return_4(pcp, val)					\
+	_pcp_wrap_return(__percpu_add_case_32, pcp, (__force unsigned long)(val))
+#ifdef CONFIG_64BIT
+#define this_cpu_add_return_8(pcp, val)					\
+	_pcp_wrap_return(__percpu_add_case_64, pcp, (__force unsigned long)(val))
+#endif
+
 #undef __PERCPU_AMO
 #undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
-- 
2.39.5

