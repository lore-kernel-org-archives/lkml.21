Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306222;
	b=zAFgq8Yp8gElrYfPpKAqMyZ9aA/EMx//aPSW3EaS9dmgYl3YIGDFl+4L10LyqTyQ0N2N
	 a3CQPjZdoF9xnZKcKAmmfSFmsSq2iajBQFhRuap0DXSL423ircpNaYMSXg4mktn7nB1qv
	 JClAebgAmpXy6JTH/fHpwaa7mPU6V1JR0w+aCnCI53YYO3AiP2Vwl4oOx8CsVc34mqW+3
	 2h7Z/wNWlacGa6AP8QzydW42cQbWkCHLN9nOhDtxXfIi41ipugjRbLU/IXA3n7fcugds2
	 2ZHkOxnzccgHDVUgmBtmA0Cra2PZX8iE1qIng7xGLXB7p6OfRWryEWiIqgj6M/RdBxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7TrwTzAeN/u9RLNNK9oYQ9zEPccuROwXjOwG8xqxFT0=;
	b=dkbtjX/Pg3gjFuTE6hHlxrXduMGu8+UBVGcF9mIMHFPYPAQcz3Mtf4PE2jebVrn07YME
	 2GF8bx7dYhhmmukKQC/Cm0thEOtuEvR0EeXCNID/5vACYPLGZNqRDpOld+MBmxy8Htya3
	 6WaFikafzISBrQfAbdLbJHELF6FWSkR48udeVXK2is5vemWfRedcp4aa1w9eNjCwSrgk1
	 zCaBRk4uRaWAzhyXD6iAeaBlxkC7Fh2dfZFEIvSqqNllr9q5GsSf7s1zdbeaCGSySlHDA
	 QYGw0uX8d9AWZREc6SLMKUPdW9/ray/IqmasZQil9ab/1pBCSJAeOXHSEZQ//ol+TtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=cFCgYJyw;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C0B9606A32F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:57:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C0B9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=cFCgYJyw
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8b2382bf051so7524376b3a.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 05:57:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796306222; x=1796911022; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7TrwTzAeN/u9RLNNK9oYQ9zEPccuROwXjOwG8xqxFT0=;
        b=cFCgYJywIBsuIKB8GEcC3Z4wNk9NiRtAz4vwF2Vy7i//G8+IvozkUAIvbyOsRSgWFV
         qd9DfZQCAc36xpTosLSO6zfCHid9oU9EsFugPM/LsoUULdYZ36/FMhehbFpnUKaQjE0P
         UtbKMQ4jyN5SwiKf5pfuc9A6lc9beU8SOuSSv4z9ezv2BFWiB7qc4OzVztBoG1DSN59C
         W2cvYAUXJp2f+ovZVaoNR6Zzwmqdb6+eBMU+UbfegiSDgXMAGE/yBFEgqQM+VCQhNU13
         3+RiSkBUnwRLHwj6hoM/MDi+ToPq9mLWY6NtRJ2m+9ndbg/FPeEt0nw+OZ+A/6S3L77r
         JiZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306222; x=1796911022;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7TrwTzAeN/u9RLNNK9oYQ9zEPccuROwXjOwG8xqxFT0=;
        b=LJk56lfq6I565nqR2OUQaDeLRjZlVVsKhj1/ZuvmH4by5Egz1eHNMqQU82uQVLJTe3
         wwjmQXoqjt3cznrWcV7kW0ndB7FvX2HwARv5hhjtwI59SRnRcuaPNQ32xMWbHCVaX6Iw
         LqjuktkNwWYBxSGU0RSoYAGiXc7ed2QULcqgchn6Fyqxb37HsNdIve+VTv0YvKTnsF6e
         M/TeTBR1ntYBUkxy+U7g1qqUetNnlTzJmGukTXMxmVeBmPC7HiiuEBFyTdtjFqS837XA
         2ElxWIurF4mCAMgkfaTg/Ww2Dnf2+kNpmlWqet3F8J4/9/fqSMj+z0v+NgbjIEbzOUWM
         zvsg==
X-Forwarded-Encrypted: i=1; AL+hErF2b8T45q8mP2t6AftkAQAyk00Q7XxtRzBs12dpns2/XwoXXVOlneKKzpF6EkPX65L3KZ7+upSoFxwxmHI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8V3k5ALd1kxRj9VQhPadL8UVpJg/TKIqhFT8xXS8Nh8u3LilaM
	HSqg7CF7HnCYu8DJlSjz5ER8kZ7vIFTTckCpg+bz+264Jk2UQo8LJKo4YpGKgx+hP20=
X-Gm-Gg: AZFdTZdGLQF7BAb7v6jm43hI38CachSAbSaXhOP8OBjlcAfWy95E03tY6crHWiSARIt
	9OxRdGyDVRuaJP08CC5AugAZd8/m/YtEBSmYGpMDClzF+LycAr9jaxa7jd4bFZMEtURN69zet+P
	Bpt8QNPEFvOieumLoAJWuhDOU9x9OIG6HY9L17fZtfy9XmoGMyXRiEkkHwJcwiG0xDftyP1Vz5T
	vGTrC6hsf6LYTbUJC29q+2AGeQ8AQ03bLx+6/cTNTotWtAsnL/4RViZOTtm/cXdImsOi1H5tM6v
	LQuWNNM8B1+G4/0rBvNqYkvcS0N72+8+IKtqDZbs2hot+5cenYgQVnMO/M5nFb/ezctzVvfb+55
	C5Jv78tghWM9YmJpj4x+YpC3ZrxzPvJF9BmGGjTM6pq9ro2nzIIJa5rK9R/5J6LgtBpfcX4qKpk
	Hie3nOgLbGuEOnQhtfrP1ZexfsfwXQjWifbXUrKbhDFegT8kSkC75jSZkfMkIajcrP5qYG5gaO+
	+rlotAXlaZeOgbxP1/PjNjST7z8QViWJ7qJysfKRGtoEkmCZOIOVk49O5c4g/LVogGN+enHM0c5
	iDr3ZZDUs9eNKl/xj8v/RyJMa6MsfFXnzmPs9/r/f0DERA5JrH583LP6GjMn5lbZXxxi
X-Received: by 2002:a05:6a00:1820:b0:8b1:1b86:71d2 with SMTP id d2e1a72fcca58-8c87bfa766cmr43327675b3a.22.1796306221622;
        Thu, 03 Dec 2026 05:57:01 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4aca2sm23807023b3a.32.2026.12.03.05.56.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 05:57:01 -0800 (PST)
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
Subject: [PATCH v11 06/10] riscv: implement preemptible this_cpu add_return operations
Date: Thu,  3 Dec 2026 21:53:24 +0800
Message-Id: <20261203135328.32990-7-cuiyunhui@bytedance.com>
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

Apply the recoverable per-CPU address handling to add-return operations.
Use the common add helpers and value-returning wrapper so void and
add-return operations share the same atomic implementation.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index e39210ddd5026..939a0fef7246c 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -279,6 +279,17 @@ __PERCPU_8_16_OP_CASE(or, 16, .h, |)
 #define this_cpu_or_8(pcp, val)		_pcp_wrap(__percpu_or_amo_case_64, pcp, val)
 #endif
 
+#define this_cpu_add_return_1(pcp, val)					\
+	_pcp_wrap_return(__percpu_add_amo_case_8, pcp, val)
+#define this_cpu_add_return_2(pcp, val)					\
+	_pcp_wrap_return(__percpu_add_amo_case_16, pcp, val)
+#define this_cpu_add_return_4(pcp, val)					\
+	_pcp_wrap_return(__percpu_add_amo_case_32, pcp, val)
+#ifdef CONFIG_64BIT
+#define this_cpu_add_return_8(pcp, val)					\
+	_pcp_wrap_return(__percpu_add_amo_case_64, pcp, val)
+#endif
+
 #undef __PERCPU_AMO
 #undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
