Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306292;
	b=fH7JfBNlcu9rDn0ln/cKKrzIE6ncdxlLKXbmT71PIkrC0BJSfbWsmvSLIVIGLmniEEiN
	 hZkyKy7NGHJ00M4SX/a4Ic0OiNXBt103OpHPLA1iLM7R37P3mnDZfWqnWdxB2dKsyOYcs
	 HHYjJ6BGUOsA33qsljURFz071qJWbxvaH140bjQqTIhTbz0FVxX9tErSGvm+jbRvXK+0u
	 Fs3ahjebtUzDapWRfU0Nzx/oZ6ov0H+wz7tzwxGiP/UcH/rjvMd3h5E8oiKSwEoOhhhd4
	 HBN/RFsVRH8GQafn3GQF8KrCW5HczKXovTjVwpmQA4pMMvDKm1ia2t9OEJbPMivNtcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oeujaHEKvOeYIQov/qGxCZC5PNWL384FOeXk8usl6zU=;
	b=KZskDyB1h5MufKNX89nshTY8cGe0X3tPHJ+Y3TySZHNtLf+mJLkvoVjzhhoXHRUZrUhw
	 kZCKsqeQu2OrBIfS9G2yshOfMTxxZRh8QOxBUgXrknqcIgBxxYc9kGZhETt4FtAz9znNL
	 F9pYr++YjfXK89y1u8XdWgok9rzWSRFYRXxPDWQ+vqMabHHDrfD73rgXg0uQX6PsOJ/xP
	 OUUXjmVR8o2rl+oewBoBtEkJJJg/7ffVobnaYFC9gdjFp6lTMRdU/c0Ay5Hl6yfn/EgKR
	 oJ+z+G9rkl6wnGpPMhslfXRCseIfaKvp4jXzXuYg/MZEkI9jPE3tTJ9e1f/SIvq6GVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=bsTKOtX6;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0FCA606A32F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:58:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0FCA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=bsTKOtX6
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8b271e573adso6269473b3a.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 05:58:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796306291; x=1796911091; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=oeujaHEKvOeYIQov/qGxCZC5PNWL384FOeXk8usl6zU=;
        b=bsTKOtX6L70YyBL1VDx7M0GBfgGX3b2ebuZ+JJ4/Dn3zHqksJjXmV1N6DHxnjkopY/
         h0DXNDiXzCzqy5u4adKB21MXn/QcWvudYVZDmBTXEseel1SmV8REFprPlyoJbJApK7Xv
         irDLoZkqtIbmoGDgd3BQrZQGgi8NWo0o6Ou+I34J3Gyb+WknBhW/g205Xgyij/x6+Qax
         Rp342uNWFoae5KSZljTwPuL9zizb5JkhbLbPycQpWcSXpBXMS/+dPcKhUOE8YFYJB+7y
         BeyjMVVffFLQ4hM0qIZNf+II7zwPp+tpRtOmJ/kEb+NaDVofL4mlWk4KFjc6MkB4v3ro
         vilA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306291; x=1796911091;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=oeujaHEKvOeYIQov/qGxCZC5PNWL384FOeXk8usl6zU=;
        b=wiyOizLpNn/cRNj+bJiblcFNykw/K6GGbXpRcSbTN2QNRDllKVegFidW2MnH6hfVrH
         5eNmD6YzEqM4EkX4x/23s4fOXNX8SOAToT1YXXRnOD1xSzqnkW92BozTpwocTc43yTQt
         CbhLFHDHyW9Ot1/wcSoqjXmnA+a1TwTDulva+946O3dG7Xba9PjUazJUl2Fno/D1juYm
         /DzvMiZmjMdmwJZepP9r0rc8ezeFfSkFTTw6j9l0XyDfRFNjbEQ3bvargcjVoVh8LRKN
         BnI9LUGCoQifMQfunTLqrnIxSpxJ8/QoQ2M/jRTeoWDGl+Ai+2DOinIEpYGTPHNMk0Mu
         INWg==
X-Forwarded-Encrypted: i=1; AL+hErF4fpxyxcCKJbMvu3HHc2tea5WkeVwtAW81Xujop9w9heA31DxEndYN74Fnq4qG3crzYCcr7JWQyTorSow=@vger.kernel.org
X-Gm-Message-State: APuU4Z937T+NavEx8MY6i01g2lU63C6rPpjnB3J3RZmqfsoIpawobM4P
	ftAKLappR8m++dWYkeojXr6LxRWR9cF7XXWVrMyGk3c4lOMZt8ueI4nK92Pxs8C/Efc=
X-Gm-Gg: AZFdTZcqRa6asMRJT+D4D7P8R1UIDU3wmSYwRUT85xmbDl0xYKRqIakU+7R/x6ccKJo
	S2h6+fuS/Jkp7ANiURUJXbRWrjO9AJW+egRS54TaJE1ul7fUeSjwl7uzcZPiCXCCx58NhslmtQa
	IXn4gWdUZF55PNO+KVm7bMkUOzE2pof1T7vLPN52BceySVH/E+CkeZH74wdfWTSVLat/RGh8/iE
	4QjFOqj7xGCrb9ymzK0amDgrYlPMF54f9O1mvRTjgWdVq2+i+TVgnwU8Zm8KlCGs7eVtwVrJrWh
	lmt7juw4MJYTmfoIHfo4jKYJHJm1328mUmydnIvU07QrZeDdsG9kHuuMCa6quOBxRLnX0/DEPqm
	G8AzokPWGNhpHyNLz/mVSRxRr8lX1GwUWHrZ0YmM3Jpe6EqWuc0SETpce6oowWkpBubs3FDwmgE
	bBu4rLfB+5nc1yabUjG6L3sIBWislMYs9OURm1XPR8m4lwoDb12B5tMdKR0xC7rTuL88mXo1uUV
	M+e3XayRnRQZDyozk8wGDAG/JBWQS1I1i4+nEAiSEOZON62SV3iyi5PXfKgJhUVf7cWks8nXN//
	pRgLgN7l5RXw39eHPt1FBPEZ/RZCGwZu7s1e62NE3beCy8wljBbMuNCZRebD3PIai4Sv
X-Received: by 2002:a05:6a21:798c:b0:3f9:9114:8048 with SMTP id adf61e73a8af0-4014c253962mr41619162637.43.1796306291061;
        Thu, 03 Dec 2026 05:58:11 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4aca2sm23807023b3a.32.2026.12.03.05.57.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 05:58:10 -0800 (PST)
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
Subject: [PATCH v11 10/10] riscv: select HAVE_CMPXCHG_LOCAL
Date: Thu,  3 Dec 2026 21:53:28 +0800
Message-Id: <20261203135328.32990-11-cuiyunhui@bytedance.com>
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
