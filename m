Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344524;
	b=bg9FoCvRnoNomV/b12lojtrJED5iZqUw9TdQzMr6aT+XL/iGtlHIv9G7DUylHMKGfdsb
	 rwrLZYgEdPQIFjCRjGvQ653CWaBkdR+4f5Oel0cJ7WuF7Qv8s1cpZ/snQhtdOUO6d/0ux
	 j1n7iFwjxloHEmPJIySVjTG1rTnEesKw1eGvknbFmmSgK8nwHpOT8f59WyTPf5cmseBtH
	 sAOmUu2RQQoAQbm9W3aA6h+/RUbXUWIlpFEPqeJtNdbixOIASZ8YNJNJuUQsAQf71gbgQ
	 5OhNj0DhhWDpc00j5r+DdAQenssXmHJVrHyI7K4Dx3TSp37nTPNgxWThACOxC992P6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344524;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bbslWX4oRmOMvl+iw9csD0n+bWCVfKHvjiUEXwv+WRU=;
	b=NcTtAwozUlRkvCrpFdxPtq0rbMfgPliaZjPAzCAoZqR0XoP9xrNgtMPlSxxpOJDEQ3fD
	 +AVR/uGQDjVtZ+6vFfp8BdXCF5kEteD2FupujMW5rfKdofPpes4kKYNGdUHyQDunUCPNn
	 cJRe7xt7ZvtYR9Kf90nrCb4M/h1BYRWEAA0D2rSOmIWLHlC3AIntTEeDWEF1RY0rVB5TW
	 GEXCG5ngLK/Lrms/7RoYfe9SdSihaEhiLZAgn8lo5/W3y6wLe2Tj3gA+D29aJnmZhenu3
	 DLGftYO6kf0LaETL1Pe8Lsy2Dv5pVd9d0DkobbWbQswCyzOg2EK9I2FunFYR3K7+uLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vurqgdWr;
	arc=none smtp.remote-ip=91.218.175.74
Received: from mta0.migadu.com (out-74.mta0.migadu.com [91.218.175.74])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16145606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:22:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16145606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vurqgdWr
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ezLCLxwwsQd0/4Lrr4JMM70y6ZCJLDu/Z0rPwKZHRMY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797344522; v=1; x=1797949322;
 b=vurqgdWrqriH9GbeZz7QqnY6HoDB5RQvuu9GQj2CPEN8KK5hq33Ij/0Z0mvHJFB7giFnPmBF
 Gu93cRUQz8kla40n5+S2yxQ+s273lidLA1mz02t5d0Ijih7o7SGxLBE9zirKonBnu2DUyaLzkDO
 NboCos5evyAqMonBWVGZelv0=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 6ea68565955afa79;
	Tue, 15 Dec 2026 14:22:01 +0000
X-Mizu-Trace-ID: 6ea68565955afa79
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: chenhuacai@kernel.org,
	jpoimboe@kernel.org,
	peterz@infradead.org,
	jikos@kernel.org,
	mbenes@suse.cz,
	pmladek@suse.com,
	joe.lawrence@redhat.com,
	song@kernel.org
Cc: kernel@xen0n.name,
	puranjay@kernel.org,
	rostedt@goodmis.org,
	ardb@kernel.org,
	nathan@kernel.org,
	nick.desaulniers+lkml@gmail.com,
	yangtiezhu@loongson.cn,
	jiaxun.yang@flygoat.com,
	wangrui@loongson.cn,
	liukexin@kylinos.cn,
	guodongtai@kylinos.cn,
	xry111@xry111.site,
	wangyuli@aosc.io,
	loongarch@lists.linux.dev,
	live-patching@vger.kernel.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	WangYuli <wangyl5933@chinaunicom.cn>
Subject: [PATCH v5 16/19] LoongArch: Add livepatch build (KLP) support
Date: Tue, 15 Dec 2026 06:19:13 -0800
Message-ID: <20261215141916.16384-17-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215141916.16384-1-dongtai.guo@linux.dev>
References: <20261215141916.16384-1-dongtai.guo@linux.dev>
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

From: George Guo <guodongtai@kylinos.cn>

This allows automated livepatch module generation using objtool.

Co-developed-by: WangYuli <wangyl5933@chinaunicom.cn>
Signed-off-by: WangYuli <wangyl5933@chinaunicom.cn>
Co-developed-by: Kexin Liu <liukexin@kylinos.cn>
Signed-off-by: Kexin Liu <liukexin@kylinos.cn>
Signed-off-by: George Guo <guodongtai@kylinos.cn>
---
 arch/loongarch/Kconfig | 1 +
 tools/objtool/Makefile | 3 ++-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/arch/loongarch/Kconfig b/arch/loongarch/Kconfig
index b5ed4881d3c0..3c8a82b50c8a 100644
--- a/arch/loongarch/Kconfig
+++ b/arch/loongarch/Kconfig
@@ -158,6 +158,7 @@ config LOONGARCH
 	select HAVE_IOREMAP_PROT
 	select HAVE_IRQ_EXIT_ON_IRQ_STACK
 	select HAVE_IRQ_TIME_ACCOUNTING
+	select HAVE_KLP_BUILD
 	select HAVE_KPROBES
 	select HAVE_KPROBES_ON_FTRACE
 	select HAVE_KRETPROBES
diff --git a/tools/objtool/Makefile b/tools/objtool/Makefile
index 59bb8a3a0510..d433d230472c 100644
--- a/tools/objtool/Makefile
+++ b/tools/objtool/Makefile
@@ -8,7 +8,8 @@ ifeq ($(SRCARCH),x86)
 endif
 
 ifeq ($(SRCARCH),loongarch)
-	BUILD_ORC	   := y
+	BUILD_ORC    := y
+	ARCH_HAS_KLP := y
 endif
 
 ifeq ($(SRCARCH),arm64)
-- 
2.53.0

