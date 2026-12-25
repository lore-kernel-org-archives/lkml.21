Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798160339;
	b=Br1VhUvqsd8Tghc0bqNot7LCybhizfNXBTwe00STjtn/rBZaxqUFqQuu+Ms13U9XwoUP
	 tqWzmYMB28xjHlZAIcusfEEUzs2Mbv5yEv9QMd7CNf3zsf3bFIOVcKge4OPiZ9vpRNs30
	 lcdhyWGuh3/SQORNig1uX0rE9997WFIw3aRJT1iLhAj0GMqTSaVRC4IB4B1SYdTxzrGb0
	 RaEu4r/RcVtR8bgrGrJ+YKPvQ0U4OVNExQCM8W7yUdA/3/jfJM+KykwzcGvyHqBqtf+hB
	 fxiPrXqycVLfGdpsci3m94u+qWNoG07I8dJ/rCa2SGk8teiiPEnfnwHzgEid78orzAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798160339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JiZiucWRul39ZIziBkagdd+6WcbpXfwSi8lF0fpvLCc=;
	b=RYlSwNdLRk6C9G1E4fQsj9vV9gAuBQR1oF71CzbtqGyHwkJ4GRPLsf92HgADGQ7bv8Er
	 KCQ0usif67LEx7Hat2/jqmcmjHOQ9EIv03IiQ2gxPoKnnnwD1l0ewVQ868mFc6ZXhbA22
	 k9Zm9wtZMm4DiqKpZdyf7boMCKyi+huhDcgXWwK2Mi/c4EsTYtEbGI/gre0wH1G2KMQ58
	 a1SJCZHZsJRsy+HQo48jWdG4jt9uKyQxNeaF3143+QnTiSUwQ334iixqnxdQwUgyLev7H
	 U3nSwR/MlLkMw/zPHcPJ6zAGpfmcO5lPYxAjP8nU66xzWdiIeRy1JL45+IFbxDKs66A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ik9yL+4U;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0910C606A326
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 00:58:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0910C606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ik9yL+4U
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so22282085e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 16:58:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798160337; x=1798765137; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JiZiucWRul39ZIziBkagdd+6WcbpXfwSi8lF0fpvLCc=;
        b=ik9yL+4UrNC8vBvVk5FXC/5DfI//6Ud/L4/OCc3ZqTVXkzdcET1fAq73E0c5w2Fgv7
         ixEORDbdiNwBu5RdV1rAa13c4SDkALiSQx/h+by5DgQRp4Ox2XYadLaLrtfwpK9p3nrn
         bIEBglkcnxdvnULZ1OD9nii1v7iNKMzyUbhvGhzcK5DSXgeiJa82p419/iWMSLRTPbwH
         W8H/+SgVWEcvjnDCxcNLQybOlXMc96RdKOyeCqZ0xSR+Tuyi1FFSHVGaGObJMUit8a+F
         sIcD6Al8jY1eBGBM8j/SZjfWYPOwQk3N/qMBOq/LpjQapEvHNTTB+VvxD+VlLzufWJiM
         Q5Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798160337; x=1798765137;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JiZiucWRul39ZIziBkagdd+6WcbpXfwSi8lF0fpvLCc=;
        b=rQdCvFHchgzmhRDgCF1NIbtrg9f6MFn4wzsMPeJb/bgCLLjltMUmbsmaPppEPZpHCJ
         +GXa5vSZqmTAJCxa1glsVxyImv4ZZvUzUthHCBN9W3PJ8SLRJKAaQ+NOKFUPuNqo/uIg
         Da6aICAEm0dBuKrYLsagVR7xbnttmlf+R0Do1JQxVniNcWr0QvqYqTop8f4Je/DR2Ndr
         SXvrVsjGlbohXVF3Na2z6oKRMJqooJgTym971QlSXUlRRCor5rDbqlfQ+lkJpY5oXi72
         V2+73QbowfjTbaVy34T7mpNVz8UduQUmsWcACP1fsU4CdFRdMUyrys78q4iZ+Ry6oMiv
         p5Rg==
X-Forwarded-Encrypted: i=1; AL+hErFN1C5QlMtkPkMbcmUJLjDyfjSjNYpfz7m04QjrngoRNJqeZmPbwUHyVS625nrG4CuL0yAMzSRR8KRXQu8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEj4Rx8fgp8fQvODf0LTiv3bztdQcy9kNAS17dFE3ZJwlxLlFE2
	Ku4EgC1BTZbtaYWtlo6UuitaTgFlLjSbpcryHPYZLHpOmZwX57/O6dfP
X-Gm-Gg: AZFdTZcBuJBnn0uhS7bSPN5AHpI4f3M2u80WibYLKipvunSjAVzzWZFdxNAh3rYB0rO
	C+arjSvtxepaN2WwoEfsgkq5/6TpkGO9OhfH/PwX+1fosjfywc/kGCVc/Un02N3o8QhsWEtw0hL
	b0wA/UXOOE0xn0nsZvgx5E//E07yad0mGdlG2lScRZoCpCTwBVdenrYHjvgkFYENpiD5B2171Gl
	nr5JNb1Ef6zVrlIOUDKMayOaxIJpTBwi7z1a+vRZVYp9HDTLOFqn3+7wVU9LyzMOVnAL2Ks73TM
	WWQKtBHOYsAcqVKET+iQEGjSdFqcGM7PfQYxC5BajULNlHHTnmLb7xzoCLXp1kVlM8+uC2cQlne
	JAynI0eXlxEhDc94DLfpKPcJPCtmDpEVHaB5LNXwQPH62R9Lstkfco3yu2T+xVkauv+sp3QXKjZ
	WSyqkyz/geTcBDAL83lFUs5/VxN1d24v7hloilz2e9tvRMjCJ9fjPlL0uSH5ka1YdJR07tkE+N+
	XIf1U0efpG3YFY3Bf2CGKkZ+pdVXs9XZcN5MaJSLfJXVmIh5aSTyy4Z4sjf1Knvoaoz0e3oXV5+
	XywpUhK/YFUEEO8dlxoBwwdbCq3ARxByUcEfpY48P7NOnVJePkezerZZnZ2Tcd7UkLFSKOWzOCx
	eCGxHecNSdNRjBheULtMAHEbYjKw0IAxE/deVknPOG4EZ0f70Z5USHLrxCdUfhcY7UH2KB9r0v5
	CKJdnywHInGgyo2e+E0ltBm+bj5Wl1jD2GsimWk3+SHFbltQMXYYCAGjk+XM4L4BTFT1Y1MTtmx
	BZEftVmDu5ofRVoWP1b9z4H
X-Received: by 2002:a05:600c:6287:b0:4bc:19d3:778a with SMTP id 5b1f17b1804b1-4bdcf80af8bmr180131915e9.0.1798160337470;
        Thu, 24 Dec 2026 16:58:57 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz. [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm511480135e9.3.2026.12.24.16.58.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 16:58:57 -0800 (PST)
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
	stable@vger.kernel.org,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Breno Leitao <leitao@debian.org>,
	Nayna Jain <nayna@linux.ibm.com>,
	Paulo Flabiano Smorigo <pfsmorigo@gmail.com>,
	linux-crypto@vger.kernel.org
Subject: [PATCH v2 1/4] powerpc/85xx: Use -mcpu=8548 to build for e500 cores
Date: Fri, 25 Dec 2026 01:58:51 +0100
Message-ID: <20261225005854.61216-2-pepe.schlehofer@gmail.com>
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

Since commit 45f7091aac35 ("powerpc/64: Set default CPU in Kconfig"),
clang stops with an error when it builds a kernel for e500v1 and e500v2
cores, because it does not know the 8540 CPU:

  error: unknown target CPU '8540'

Commit 4b10306e9845 ("powerpc: Disable CPU unknown by CLANG when
CC_IS_CLANG") took care of the other unknown names, but missed this one.

Both compilers know 8548 and clang maps it to its e500 model, so use that
name. The 8540 has an e500v1 core and the 8548 an e500v2 core, which adds
double precision floating point. This does not affect the kernel, which
is built with -msoft-float and does not let the compiler use SPE
instructions. With mpc85xx_smp_defconfig, GCC 8.4 and 16.2 generate the
same code for both names in arch/powerpc, kernel, mm and lib.

Change the prompt too, because the option covers both cores, and the help
text of CRYPTO_AES_PPC_SPE, which names it.

Fixes: 45f7091aac35 ("powerpc/64: Set default CPU in Kconfig")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/powerpc/crypto/Kconfig            | 2 +-
 arch/powerpc/platforms/Kconfig.cputype | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/powerpc/crypto/Kconfig b/arch/powerpc/crypto/Kconfig
index b247f7ed9..28ab15a4e 100644
--- a/arch/powerpc/crypto/Kconfig
+++ b/arch/powerpc/crypto/Kconfig
@@ -15,7 +15,7 @@ config CRYPTO_AES_PPC_SPE
 
 	  SPE is available for:
 	  - Processor Type: Freescale 8500
-	  - CPU selection: e500 (8540)
+	  - CPU selection: e500 (e500v1 and e500v2)
 
 	  This module should only be used for low power (router) devices
 	  without hardware AES acceleration (e.g. caam crypto). It reduces the
diff --git a/arch/powerpc/platforms/Kconfig.cputype b/arch/powerpc/platforms/Kconfig.cputype
index f0adbf7ec..0b566f2e9 100644
--- a/arch/powerpc/platforms/Kconfig.cputype
+++ b/arch/powerpc/platforms/Kconfig.cputype
@@ -222,7 +222,7 @@ config G4_CPU
 	select ALTIVEC
 
 config E500_CPU
-	bool "e500 (8540)"
+	bool "e500 (e500v1 and e500v2)"
 	depends on PPC_85xx && !PPC_E500MC
 
 config E500MC_CPU
@@ -259,7 +259,7 @@ config TARGET_CPU
 	default "e300c2" if E300C2_CPU
 	default "e300c3" if E300C3_CPU
 	default "G4" if G4_CPU
-	default "8540" if E500_CPU
+	default "8548" if E500_CPU
 	default "e500mc" if E500MC_CPU
 	default "powerpc" if POWERPC_CPU
 
-- 
2.54.0 (Apple Git-157)

