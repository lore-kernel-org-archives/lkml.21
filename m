Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374885;
	b=1wpkFNWv/1OBd2pJUNooJNKyZJdKPMNdBwlHJQj6qkETkhxGcjSCp2P09ao5v/ElnfjC
	 qykuDw7xSpyhZtOLoOO1+DBmniUNsxlKT0tULBSgq6fEgVAAjbOnN9cP2c2ruMIsnEHXH
	 HjwkG3aLigPMKCUa7w+q2WGaR+5jc4QutubLsnBFISdLZgG+g7JQDzFn7gjZbO5+oY3K+
	 /gP4q1WN6XDsLGHy/SAvOi7gWwoRkdTp8tDVtkAebkBwY/E26yYaVqHE7VLjpCtDidI08
	 6Yye0Q321RKKlnh39EQAnmmO8RoFDAJ72Sa4aXz6BoBaQJtGPOTBjckSMFUYYsz6E9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fEb+xMVhVq+FIRKfm9SWNHgiBLvi+Y7RakpYtaqIDLg=;
	b=RMzRmeLz8rxDZk/kimrgJRnRYADRBrL4dYUZlDE5o/UCFQHSQkjeAUgLZURCtBoqKU0q
	 +xDw1nT1nDhnoevh+Jhy0S0nT8XEk/7vz+OJnGi4Fj9l20xNJizLhmraJjpkC91+xfnQl
	 PpS/fMMeUy6oA0O9/qTRqu8xvPiSyi9s9uNK3BuWrpiUtsP6lOO1GkPMUfweffdO6JFGZ
	 l3gbHwBU6n2Kb84GELxxtA+lxOgwF5ygVt+lCkKNFJ7TB25ckrRPlvb6C2JxkClEn9hWw
	 rsAwzAe3sIWLHJkIAunEHv2DhDe4bbW+Uvv5s9KVSB2kdAKrPFVusmbI5m7iIvrD76g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=hdQkZfyN;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58303606A681
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 09:01:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58303606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=hdQkZfyN
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8d9a1df134eso291308b3a.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 01:01:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796374885; x=1796979685; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fEb+xMVhVq+FIRKfm9SWNHgiBLvi+Y7RakpYtaqIDLg=;
        b=hdQkZfyND+PDJaHqJ3d3HXM73RD+igN5822uf3ZLxeZHa8ywMQXxR7do2bDCxqh3Lg
         eV7O3my8ABPT4Ylm0ksHayEzFRgysVtEcup6yt8TtvxeCOHOX/waNJ1e6ci0xNe/ILsz
         sCUjGB9IZobV/ZisyKirXX8LYYHtlrN1+y4dZTxSwkmP00bNHxGm0uogXZtgEccNfro/
         BDSjFqgFkyzBcR3oIj7GHat0272fLly5wH7NM5g33jfZTtWsh0Lwg0AnWjHiQ3T5HQ/+
         njUejTsZiNkYy+EJS+nM7eS5aRi7P40wc3pHdS+f0On4DaQUNprCiWWJqX03KZfHlnGB
         rBPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374885; x=1796979685;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fEb+xMVhVq+FIRKfm9SWNHgiBLvi+Y7RakpYtaqIDLg=;
        b=va3E8LZO6294fcClbneTOvaBZ2RkFARmHQsD3VyEUzStvD+5xlGKgRu5n01x2LbEeg
         RN+uGwB2bkH2rtwrR6XXqiLAhUTMYpYOSHN+mjjptNjMnufbNQDNzs6vbisdKueOU15B
         DvcYsKwz7ALAie9bD7b/2CbuRSfqp7WnHafGwPGojyGI7939RSTBihhQZsOQr3EvgjKj
         p1DRChgjjki9X/0cj1zFKhCJFCTDQrBIstMyPQTItr16B4kTzyMSs2AZ5e5SvqLv0502
         dSUXUPEkFizYY5vW2ScCwwkJzad0Mn36z9IhUpQTz84d0AWBlxQkYoNkZtG50WwthpGn
         l/3Q==
X-Forwarded-Encrypted: i=1; AL+hErFCgYrgNsu1KZ3UiTeZGa0WTurCc/LhziyLgT1zusBvzz6cpIDqBOdskX52MBAwyBIV7B+vU6yQZTCqKOo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+54TwLsbBpE9aFwxes5HBNXAG/2uYfDMJ4C2c41gIJ4XyMHkpO
	gfhM93UzFlT9uxgTlCG1jWkAgZVSwKw7aptqMNmNfTU61vZLigwOE0h3WNi6okynZh0=
X-Gm-Gg: AZFdTZcwMGTtpCv+4CEZKTEdMvtQy1KC6+qkbHZJqn5haTdkx6I1GGMbFMg5f20ncfF
	ySRQ+we3CKRSz0Q5MIqEAwbPS/TxnHpsqtvmUTez0teWhLLXZOKr2U3AVRD7KyO+SWRvV3yl1VM
	CRCKjYxBhfTDHTvMPChdS5dG/ZlTINbipiBcWsqNcDVWW2cP9diMSIP3ZUOQ7NneVndoEAl5ypy
	axvSrBjrTxjSLHuedIgXs/3ybwrygDQ3jkuzBp0Wsa2QMJE9H+JjZ4VUtvKaQj/kLTdMlvjwxs2
	RZTJ1Xr6+PqzKBWjBjfY43BVMSSOnpYy1ik7cQINO9Bsbve808Kv9DdQhLu2qGS33mW69p8bOss
	F+OGuxf249qJS7YSOOpIhhXX+xq5uC+FjzO5kGLaa2WC4yX1X/5EPtzpOzyAsuxkenQ4e/m44dF
	UwniIRdXdfrT+8Jtp0GtPP0Dd5T2BNcloH2sLclq5utiFEGP6I4jzXxyoLKa19Mph9RHUBCrGOp
	77On3HpQtPNP4CPR6eEZISuL628RD6qMXIsOAGjo6xc3sP6DNWYZcMaWkoS56wZ8Irk+ktumvBw
	C1MvT+xq2IxZxreonDwvB0NZBEa9ikgQxTrvB8SeVU2B/K+PreFffuBVncPsM6bb8kA=
X-Received: by 2002:a17:90a:d885:b0:3b4:d6a6:e5b with SMTP id 98e67ed59e1d1-3b5e0622a5cmr985866a91.33.1796374884308;
        Fri, 04 Dec 2026 01:01:24 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843862sm8255173a91.2.2026.12.04.01.01.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 01:01:23 -0800 (PST)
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
Subject: [PATCH v12 06/10] riscv: implement preemptible this_cpu add_return operations
Date: Fri,  4 Dec 2026 16:58:54 +0800
Message-Id: <20261204085859.42277-7-cuiyunhui@bytedance.com>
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

Apply the recoverable per-CPU address handling to add-return operations.
Use the common add helpers and value-returning wrapper so void and
add-return operations share the same atomic implementation.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index 6d0a11b49563f..f67dc601287eb 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -281,6 +281,17 @@ __PERCPU_8_16_OP_CASE(or, 16, .h, |)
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
-- 
2.39.5

