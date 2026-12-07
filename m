Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611225;
	b=tc1M0WqZZ6By4ivkqyoAZEvF7t58KouRfw/mQurV87F/qcTUTCad2nl/mLKdokuTUC5p
	 nCuq++FgR/ZbJkWsV5R9Xd1qszuS/JhqAbK58Ef4q/WZcFg+qAK5kz7v54NjkM2zE4E4G
	 U4Z36MyhFRqkta/p8XdXJ6EpqW9CB7UHilI9cQVx4KCFpk9dBLBO5Xlrf+BH3I54nNTrr
	 vQl9nlqmO3qLpgherpOlCtjX/pL1DH7rFtFwkIkp2mpPc8HPUxe276GZJKkggEGZcle/9
	 57ug16s0kdV/Jj5Dzj9lcx8tL7/8qIf3IJhNID0lOrMdI9bi4FU7GflZ/jfMXj+XLIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7pDwzjr17WQ9aUnkTHfItLY1s/LURmngYIa7Mvqu3cw=;
	b=JQXMiDSv5mDy7CWwwhyE6yZkI+x/0Iir87+j0WhCHzNo3VIrfR9kZFyX0tISfzAin1j8
	 aSC+OOapJXRMmTkLd+xfNTrrO8jLQ1a6HVflcsFr1VdUxkfDQJwSlv/k9QvTTrUUnya57
	 5nt0ozeBN0h12GFRgl3Fh+UaZhdCXk7U4oCQaUzZb93Vj2RxdyAA+62Cc+SNfLhrYjwSr
	 j0vD+DykA5u6impVOUI4QPJyC0FID9IkVpapgSbie229TUvC3zbfGLBSHyJp+MwsDtIa/
	 HQuKNWswuAH32TR8HauKVnj81M7OvyM6yIKC75rAJKieaRaislnD3wqB2AMGR0Q/NPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=aTrwdyrT;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7944606A68A
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 02:40:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7944606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=aTrwdyrT
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-387504e1934so3000895eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 18:40:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796611224; x=1797216024; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7pDwzjr17WQ9aUnkTHfItLY1s/LURmngYIa7Mvqu3cw=;
        b=aTrwdyrTt75JW4ZoM5fDowB/nI+rFHb1+Y4euBL0756l4KfMK2EumIBHBdUoOU+zV2
         cy00aV1i6jZO8itBYs4avfOPLwjIYBDYZKCfKO6haWQL2rOGHnW1SUum+hFkICMW2K6x
         lHmFqTVtCCVwN0YVXpkJtqylKfoEd3IRCbdIWXqOlcd4HwRmSINXDaOiRdd1lbUeFoDq
         HScIyWPku1m0sTdTjORcAqwnas46FzBWGZdOb+rhqOTjzHXzHeiRyAMqJbOj2++mgRuY
         1jdNQidPvdfojZvusw3tVWUGi7xbfyvVaC8Vgwbx6UuBxXYci7bDWNmPU3JrECEKUvfp
         e6ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611224; x=1797216024;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7pDwzjr17WQ9aUnkTHfItLY1s/LURmngYIa7Mvqu3cw=;
        b=CJOxa8oNEBWI1z6EBYFHD4zq4+Fpt+LXDkEsnsZSG+RYLYUWqrQvXDuHzEvs9nBpoA
         1yvSUobRdjkuRcbpDcPAJt4GCveVYVgGBcqR2oHct0dmqygrM3LubzdItWwVojrmYRJt
         Gviq/j0Q1ELYAZuH66M/oSq3F5IANJHqzCqAHrfZBfQiUAFdelrWxQDzqvmIE7gtsRSr
         F49lEqZzU3SmKd9zN7tC7N+UdhyYa49fYqSsizj9KgyQQ+mF4nDbVyaWyrj7coG8mH+7
         2wqGynJMImhszWcSCIbvq1HFLah3kRxC4ji70WE+2uxSyCbEznWRK6d04CNaovnuSvH+
         VFow==
X-Forwarded-Encrypted: i=1; AL+hErHrG0CkKRoeb5ZIxyxH0zPL1Q8QeEKs+RU3VP0pSfNCCUkCMGZ5mHzNRVsOHw6Gmkwn26k4LODmwxs03ck=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8rCvJwcF0GzgXo1todrtI1ESDTPjROPRKt8nP1bjCeXA/+REp
	x5/epSYN1U65dzTUFexIqG1JFjtsxhW9mJXH4kbBvfZz1gCDMUbFXG+Z7uTMHSR+bqA=
X-Gm-Gg: AZFdTZfh+8QpPM4vbA29XJQtptnQde8noPJS6orKmQGjtZmBG7cfLfBL22arbiARk6g
	qLDb8o7joUOIpV1sb9cDM3tOKKEv22x57smRl4Zti+6f8N2FISM2lYiCAV1pq6LreN1N2qPE6Xu
	gOS4XBKJlVyhQvWY8eJANEGS66dFoSr4VJvQrTwraXR7GPjn35TzBUV6N9bF+tEWJBwt/Ib6LCR
	CqreXEp4kTxWN3Y0bbnUJlJO+ashtJj/mVYJMlVACuejSRTBi5j/A17dU7Uvwu/QVNz1DsD2TUk
	DovEbVExjy930KkFVr6ZUXzZyX7rmPDCco5H1JnthtrU4OnWCrYHqzNKkKg4yn3uxVFGsnEjlmF
	VGdqdYnjCtwscuNDMk2diL82YLXSoor8rFspuzbdjm6O5iM4gPTjX9yC4VAZdjn2i7sNt9Pb63Y
	5vSCk49qteo32YuP8DChP4J/t7PRZXV+TNS9qkV4hL4+Os9e/cMQFqmpGXI7NLnLsMFRBQJfeeo
	hGQMomVCcHJxzHowgjUHQiqs9QHfmJSuYqeDx1x7lw49NJsv/PP1GtJ41S9/N7nvVwL/jjeuLuv
	scPSDtmYb5yoYPV1Yx54gEW4+ku8btKEPBTxNtqAd20oG+oSVUeT5sN6nUAzoM4+x/i5pw==
X-Received: by 2002:a05:7301:705:b0:386:c6e4:5732 with SMTP id 5a478bee46e88-38751fbfe04mr9697732eec.3.1796611223640;
        Sun, 06 Dec 2026 18:40:23 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.245])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm36386314eec.27.2026.12.06.18.40.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 18:40:23 -0800 (PST)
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
Subject: [PATCH v13 10/10] riscv: select HAVE_CMPXCHG_LOCAL
Date: Mon,  7 Dec 2026 10:35:53 +0800
Message-Id: <20261207023553.4591-11-cuiyunhui@bytedance.com>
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

Select HAVE_CMPXCHG_LOCAL so mm/vmstat.c and lib/percpu_counter.c can use
this_cpu_try_cmpxchg() for local counter updates instead of masking
local interrupts.

Suggested-by: Davidlohr Bueso <dave@stgolabs.net>
Link: https://lore.kernel.org/r/20260826010748.zphu3wh2hlm4t4o2@offworld
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 Documentation/features/locking/cmpxchg-local/arch-support.txt | 2 +-
 arch/riscv/Kconfig                                            | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/Documentation/features/locking/cmpxchg-local/arch-support.txt b/Documentation/features/locking/cmpxchg-local/arch-support.txt
index 127e8159adaa6..c9811fb5ddfd4 100644
--- a/Documentation/features/locking/cmpxchg-local/arch-support.txt
+++ b/Documentation/features/locking/cmpxchg-local/arch-support.txt
@@ -20,7 +20,7 @@
     |    openrisc: | TODO |
     |      parisc: | TODO |
     |     powerpc: | TODO |
-    |       riscv: | TODO |
+    |       riscv: |  ok  |
     |        s390: |  ok  |
     |          sh: | TODO |
     |       sparc: | TODO |
diff --git a/arch/riscv/Kconfig b/arch/riscv/Kconfig
index 5d1bab5ff3316..11cbc682bd628 100644
--- a/arch/riscv/Kconfig
+++ b/arch/riscv/Kconfig
@@ -163,6 +163,7 @@ config RISCV
 	select HAVE_ARCH_VMAP_STACK if MMU && 64BIT
 	select HAVE_ASM_MODVERSIONS
 	select HAVE_BUILDTIME_MCOUNT_SORT
+	select HAVE_CMPXCHG_LOCAL
 	select HAVE_CONTEXT_TRACKING_USER
 	select HAVE_DEBUG_KMEMLEAK
 	select HAVE_DMA_CONTIGUOUS if MMU
-- 
2.39.5

