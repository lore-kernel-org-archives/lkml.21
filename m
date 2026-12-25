Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798160341;
	b=pRP8AoX1TGqHwv017KvJVhwJm88l5aS4q8uPUnBNEg7A49H5yeZREsqZyXtHlqmP6DTZ
	 5H7j6biTM1wYLeeUwtz8TR+mYiKAmXdcSKbcRqNJMvgKrvOoJ5H9gYPt9R1i5GL+r5mTB
	 U987mvkHSv9jBjq5ELDkpwAVyxN2B1dM3k9FVIPLLEOed6LdZT+JqLfsVg0hybJeF1QeN
	 JoloYx7hNoGnxAJz8POAb4o20pxtH2DRgRRgq/LfsjVDGsZyy3yrCxfjamijMRj8LKYD3
	 3jPAq0j737zrLE6OalQ/BE739niZSuXzjzT3Us5Tp/ghi4f3cowQnhAACK6t2fhykoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798160341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lCVcwTMceMoYMUybILvcOt4/yqb9SsCpj5lZSeF9lwo=;
	b=CGRIIkvnMtjD4Uvclb1V4k6PmggJOrkbu/iBTjRmdnsY/kBxFw5jEQRoYZG5mbrEr+uc
	 6GnabxWKomXmnNedfJ852NWaj6hSOfOMeEAW/O7tiQ9X9zCeK6Q1Hr62BTN3YQ5NDzeED
	 cAbJWGnKLc6unmDgdzTeOb3dYhkEJD4gHcUv5XUYwYkblXX0q4QsDpRxYDCqMLfb2vU5R
	 010jfdkNP/XYkNHgJoByEh/6vDjK1OhVKnz2RqJjUutTcFIM3GgPMjzPztv+cGQOCCydM
	 QPUAO/KqL1gvcNqQ4QkrrjzRHuTPLvKbptSOtepLatYv2mLvaQ1MWTCmA3LlXCIjoBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZZhDf1eq;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1CBB606A6AC
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 00:59:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1CBB606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZZhDf1eq
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so26394055e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 16:59:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798160339; x=1798765139; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lCVcwTMceMoYMUybILvcOt4/yqb9SsCpj5lZSeF9lwo=;
        b=ZZhDf1eqGcJVME4bN6lYk+tygsn106GzFotE93edR11h+jr9cwTD9bVovsJIFgxFeq
         5BYvEDsiPRVy1fbXP+xF0dYX0gj7Z2iL06C7Hpnmejuu6nEztO/SoiL8KS6vVnX7Ymyu
         uU5u63uBPR4a73ka5rZNB4qvWZLzQjrQfGrUb1k3VxNrds1qgKRMykf48dhK7GZy7n7v
         F85nz0ylULCekSoNVXZpgsE13X2w/TKC0L9g1gwEknAxQqXCfGvLH7VKZXLybIZukLwt
         qVmZRnM/ekD/DyMcyVyNXIgeBb86BifchI6OpqfsM/egnL3M5tYUmUtfnO9BgS2irFIZ
         V0gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798160339; x=1798765139;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lCVcwTMceMoYMUybILvcOt4/yqb9SsCpj5lZSeF9lwo=;
        b=oNx9yyb8Ztyms50bqqMaeNnSbzCLs+if4jvP6zHRaFt7iBDYvnS0orPqTaXG643dZG
         sUfj6Fpfw7kfOMV9Hq+q66Ti7Udk3QF7UKrqbCHEOJwFTcBb2CM9j/ALdEnMMTFwrylU
         Ev1gzEuev1DwyeDU98qO3zbP2F+Gmu9UzzgZohAlPu7MZa5KcDNnF6mGvZNuTfiQ3TkZ
         djJ/Poeexu1E/8zEtwIQlr30xjcBUiH3ICBISaiF5BOj+StP1+n33y21ZTd0g+L/Uemp
         JYt85TDy/Ly1pBb3AxlOxUeTTVSauh4ag/TvoFTQ4BuNPoW9fqtiwMWB9xraF+YLq+xW
         wr8A==
X-Forwarded-Encrypted: i=1; AL+hErFFLkFcgQMeDF5/rP78x5922P9XmpbCnYSRch5hEd4XN2+qaHDR7ptQhuXICSturjwF0uG28/mnIldBsfA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZiOqF903PimB1j3ydlctvMG/Yw4nc3m2do69g+zKCmCMpbb7r
	mxbsaFjo7hVsjhmVpeIQhmujvP7POACKXLyOs1DwJR4wclDrskya25ax
X-Gm-Gg: AZFdTZeD4mv/IXMzdG91C6xm9l5nSo5Fw/TlDW5ne+i2rVACG+RJT8vzdgoKK7umNyn
	5s9wIalh03lIM67lzcTlvmdVaarX4a+stW7Ou8U34xtkBE4cw287xrVzt8mzWlpMZYg89mnS80+
	2vV2hYMkXoLCOvBrxZ+vCKnEZKyL+4nTHziEi5A7cE5AiIk9N44ldF4Nwj1hFzqhoVX3yi0PBrV
	L7VE2ohX9A1k3qPPjGlrGiDmy0TAoAYNR2EnVIJH3mrxIzMOriI6BEHHvAQMrz/cX1nU00IHFMN
	R1QCMKc6t6IP4L4n/ea3HzkMHipG2EqLUHzUdpTJ25GiIlKVarPBQ4qirKIVm8TagQ4Z1skRbXQ
	0i+5nPPLIMX9NYn+EEAPpOv/NCZPt/q21vS5QJiie30r+pJvOhjllnC3NJBnBFQ2L/bcYbJV8Cb
	NoTXyi9qfjg6PMR/Pt6vlz8L6CASZ4M6iNCf5mun79dVuL/F0wgq7VWt3c9xh0w9YhZs8Z2gXfX
	j13B/Owuilaxs0QKSiwjWoJscEOhrhAv9MkgVFcatIWsaYXEVqcS6juNVT4EbZPKX2XZZzjs4aX
	SCgyf9HkWJyJXaswqjf96iTv9j/QKzOzWPAxXAKixOJ37UzgjpMbrZfEdk5gVSbh/399FAkOI2M
	kIqcB6bwiMZQzOWykvNKZV9nTaJe31O0I/jc+eG4dP1Vq4EyLrEq/Q1NzIIwNk7dSgA6kgjj3tM
	NqQOer7oLclLCBHOkYeWDojfSOWHihaQBSzBKcmT2H1hMxK0BSQzF4NBFaWJPqW3ditn+Ahofue
	xY=
X-Received: by 2002:a05:600c:5704:b0:4bd:8348:62b1 with SMTP id 5b1f17b1804b1-4bdcf8aa300mr130769975e9.13.1798160339202;
        Thu, 24 Dec 2026 16:58:59 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz. [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm511480135e9.3.2026.12.24.16.58.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 16:58:58 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Anatolij Gustschin <agust@denx.de>,
	David Howells <dhowells@redhat.com>,
	Scott Wood <oss@buserror.net>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linuxppc-dev@lists.ozlabs.org,
	kvm@vger.kernel.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 3/4] powerpc/barrier: Include asm/synch.h for LWSYNC
Date: Fri, 25 Dec 2026 01:58:53 +0100
Message-ID: <20261225005854.61216-4-pepe.schlehofer@gmail.com>
In-Reply-To: <20261225005854.61216-1-pepe.schlehofer@gmail.com>
References: <20261225005854.61216-1-pepe.schlehofer@gmail.com>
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

asm/barrier.h uses LWSYNC, but it does not include asm/synch.h, which
defines it. Before barrier.h was split off, asm/system.h got that header
through linux/kernel.h. When linux/list.h is included before
asm/synch.h, list_empty_careful() passes the word LWSYNC to the
assembler.

GNU as takes it as the name of an instruction, and for e500 it turns it
into sync, so this works with GCC. The LLVM assembler makes a real lwsync
of it. The e500v1 and e500v2 cores do not have that instruction, and a
kernel built with clang stops early in the boot on a P2020:

  Oops: Exception in kernel mode, sig: 4 [#1]

The instruction is in finish_swait(). QEMU executes lwsync on these
cores, so the crash does not show there.

asm/synch.h tests __powerpc64__, which is not defined when the 32-bit
vDSO of a 64-bit kernel is built. With the include alone, that vDSO would
get sync instead of lwsync. Test CONFIG_PPC64 there, like commit
1f1676bb2dd5 ("powerpc/barrier: Use CONFIG_PPC64 for barrier selection")
did in asm/barrier.h. The code of 64-bit kernels stays the same.

With GCC, e500v1 and e500v2 still get a sync in these places, now with an
entry in the table of lwsync fixups like the other barriers. Other 32-bit
kernels now use the same instruction here as in their other barriers.

Fixes: ae3a197e3d0b ("Disintegrate asm/system.h for PowerPC")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/powerpc/include/asm/barrier.h | 1 +
 arch/powerpc/include/asm/synch.h   | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/powerpc/include/asm/barrier.h b/arch/powerpc/include/asm/barrier.h
index 9d2f612cf..ec9a3719f 100644
--- a/arch/powerpc/include/asm/barrier.h
+++ b/arch/powerpc/include/asm/barrier.h
@@ -9,6 +9,7 @@
 
 #ifndef __ASSEMBLER__
 #include <asm/ppc-opcode.h>
+#include <asm/synch.h>
 #endif
 
 /*
diff --git a/arch/powerpc/include/asm/synch.h b/arch/powerpc/include/asm/synch.h
index d0e9765de..ef5b941de 100644
--- a/arch/powerpc/include/asm/synch.h
+++ b/arch/powerpc/include/asm/synch.h
@@ -46,7 +46,7 @@ static inline void ppc_after_tlbiel_barrier(void)
 }
 #endif /* __ASSEMBLER__ */
 
-#if defined(__powerpc64__)
+#if defined(CONFIG_PPC64)
 #    define LWSYNC	lwsync
 #elif defined(CONFIG_PPC_E500)
 #    define LWSYNC					\
-- 
2.54.0 (Apple Git-157)

