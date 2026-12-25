Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798160342;
	b=VzoLSB4N2BY06UJZ+WdQEMuPhjMMrVsftRy1LSt8ahtXqNcJMB9o9DhWK3lfl4Khk97Y
	 W60tdhTrJ8UaJ/RIEAXsz9RAeZYFmSqDYcE99X7Wre4IrS9cY4k1C9MQdrS5ayehGCpPg
	 eG3lJZipm6K5t2FYPkbp5tGA5QfF5cFArzAwpuAoVDNF0tW3eP8pzzr9U0HkMDG9A/hiX
	 +Zuf9jTRbwiq/sRcNocoYA4Ot4KSP1fEsDKXf+ADkWwb4g6H0NyYAs3UaBmbjXtJrsLGF
	 iAi2zq6fssVIIzSAzPA1U0cj/rYxbBUS6yxxWP4ukP3RkpuWA0sNr36Nym1ryePwG8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798160342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1gIIl0NjvFo2x1crf1+pTFhrkEz2iYDVVFp+jhILhGQ=;
	b=U9oWbmXf7xCVldf8X2D5raquUDudXxXc/ShlgwKz2za5r3J4r2eQJ4SDph7g5kZGPZ9E
	 DEW7EDWUox6TQ4f2L1A+LDp03L6QedUDhdHT67AxusE2/BNSqWjWLXeXyUgZvWLhA/sOx
	 Shv8Z366b48jkufOZl/TnKXTSbRmBVJRSLJxAeYxcbFUae+NUjXR44DO7vwZqIBrkdBPp
	 1MYO/633Z7X8F5bKWXL6fnu/97MWvRZ6avmFrgyqcq1ABvUGwCFeTP54J+mJrC2j/cUEN
	 LsTMWo4v7bkuRiIvJQ0uSgVwIF9PNlIyWPIqL2mDIBjAFWbtra6feB2BaAKr1fkFCGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XDvzDB5C;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D18060A2604
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 00:59:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D18060A2604
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XDvzDB5C
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso22757005e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 16:59:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798160340; x=1798765140; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1gIIl0NjvFo2x1crf1+pTFhrkEz2iYDVVFp+jhILhGQ=;
        b=XDvzDB5CgpHTUjWJqIST2yNGBMAUQ9fIztoqHSFJeEWCXEyfkANaWe0Jy5BCBqGAGr
         ycoNvuzSjezr7OYYKCOT1z353uW3NYWiBEZAnx6SvZaKUr3faLGf9XWNa0X8LZZskb15
         hY/tSf8ekL2cw/ZefuwHV2lG69rcpAeonwZoo5mV20gy6L56dyYVn8///csr944qa2LQ
         5XpDwLP+KbXl2xHqjVEwh9BUoa5c8D0wsdXekgIcONDmXp4GRrTFfznUinVa4L2sxJwQ
         wGLyMmJfh7aFPKi+f45vECrZ59hNx3fsL1CsxRicKJuM6+65j4QjpMErQedzGLxkATtC
         FNxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798160340; x=1798765140;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1gIIl0NjvFo2x1crf1+pTFhrkEz2iYDVVFp+jhILhGQ=;
        b=CzYRix8yr0sHCleJrZbsuOX4KtF2D1Yc4FAq2UxAyJwbeC7xPiXVU71Nz9FRzPCwvi
         d1RN8hKfjUwaICXzMsRCsrelgMKtsnwr2O1ueh4s+JTZkyH1q1MniRcjG/cm4VCHWTY2
         rNp9E8/XY76JFBWcrYpRWN8Xn4MfTsC8mh7Fa3Kc2Rk1VbnZ54uryYJ+rfyONUjeUE0W
         dpIk/N7r5MVrHlBr0we9llRE/CDAPD1Dlby9ssBR4+3p243cXmviSQjfV4PGK01KcTxA
         vWDTqMWVI6+xiNxuArlO1ylRDGfqZR92QXgo5cLvnhHboXVVVIp8UAaJIpP/Vo072gpb
         P3Nw==
X-Forwarded-Encrypted: i=1; AL+hErG98cOF8MRK6F+F5wWt35rMVIgMdkNZ1vZrXmdjeeKZ6+/Y72HkiCUxYqaUAgkpUZJfXosY4Vdh4diZUq8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGc7MRE8srRO6wfd8JLrNMzuxQA0Tt2I9E+YZzpPjmfKpT6kHqB
	ZgakMK0PWUNiCGeF0Ph12ZE79395+10LhbNVneCjhShdbj8JrEdj+FWA
X-Gm-Gg: AZFdTZeiK+7JbxkDg68kOCVCFAOGh6vsH1PRrTxZuecXQq6ufuFEQ/69ukAYH1n5rAb
	0dzucd2dTzkJvpoEWMUsg7UADVecGmuGdqgQiBl37DxzeYmKQP1vJNe2L2nMIKtWU3KZAE2m5c/
	cxzn+fvErAOVNF8OoFCuoVcmyCPXhGVXLo5svoq9EbhbzAvmfmKSdkue9ZXNnBEGL4JobNbUjSb
	EEnqfp+BFIUDTbjko8Q3OKft0cFCHPouhF+ws2gCZwbgUD2PDiZtU9lgdFxqXz2NFxyufh+fe0I
	81jn8oe2o/vlQLRC+GNL7SU/SWvsHeZ/8AgZDxc1eeXADveR40WEqkEOPF7cVxPeJW8P5SPL7pF
	qnP2hrJ0JLdeXNwwAD3Ql9KkyA1ck/cqbKl7Hmu3AcFRBBV9cY6epAKFqdPVq8xdAA0Bpnfgekx
	Fy39Kp4giQCfwVlYIGl7Jre3XWZQDxygyqjHgSKyTj4MQcP9prZ4iCBdjJ8m/8Z0MHrIHUUDQXv
	vjKSthBy/9sgVFgrN8DjEZm4HwraBXQBS9EyOitz+tziXquq3CcSNy7tvqvISQ4hdZpriIJ+vEi
	Ydsj85wA/5+FUa7HiPJSLHmt1n5vqM15qu24CwiTzak+2C9gnRHT/TBNgsQh08JOGVNYWvgv7/k
	i+hBuxDHvIkYGlI4Lscda1AahgC09w6tAci52dQmNKA36E/PLDuL/b8jlcdrQCM8REOvMbSBimo
	rA3oLBNa5/2XorvivtmcGAZm5sz1zuyr0FwKGszKI1Nu29bIKPSY6iZhaGikajMG9apgcDH70w/
	UM=
X-Received: by 2002:a05:600c:c83:b0:4bc:38f2:701d with SMTP id 5b1f17b1804b1-4bdcf8a0cddmr179540655e9.12.1798160339987;
        Thu, 24 Dec 2026 16:58:59 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz. [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm511480135e9.3.2026.12.24.16.58.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 16:58:59 -0800 (PST)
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
Subject: [PATCH v2 4/4] powerpc/module_32: Set the type and the flags of the .plt sections
Date: Fri, 25 Dec 2026 01:58:54 +0100
Message-ID: <20261225005854.61216-5-pepe.schlehofer@gmail.com>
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

The module loader expects two empty sections for its trampolines in a
module, .plt and .init.plt, and sets only their size. ld.lld has its own
.plt section on 32-bit PowerPC, a writable table of addresses, and merges
it into the one of the module:

  ld.bfd: .plt  NOBITS    AX
  ld.lld: .plt  PROGBITS  WAX

With CONFIG_STRICT_MODULE_RWX no module can be loaded then:

  nfnetlink: section .plt (index 7) has invalid WRITE|EXEC flags

Without it, the loader copies data from the file into the table instead
of leaving it empty, and do_plt_call() can write new entries past its
end.

Set the type and the flags too, like arm, arm64, loongarch and riscv do.

Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/powerpc/kernel/module_32.c | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/arch/powerpc/kernel/module_32.c b/arch/powerpc/kernel/module_32.c
index 61152deff..d367460a9 100644
--- a/arch/powerpc/kernel/module_32.c
+++ b/arch/powerpc/kernel/module_32.c
@@ -125,6 +125,7 @@ int module_frob_arch_sections(Elf32_Ehdr *hdr,
 			      char *secstrings,
 			      struct module *me)
 {
+	Elf32_Shdr *plt;
 	unsigned int i;
 
 	/* Find .plt and .init.plt sections */
@@ -139,11 +140,20 @@ int module_frob_arch_sections(Elf32_Ehdr *hdr,
 		return -ENOEXEC;
 	}
 
-	/* Override their sizes */
-	sechdrs[me->arch.core_plt_section].sh_size
-		= get_plt_size(hdr, sechdrs, secstrings, 0);
-	sechdrs[me->arch.init_plt_section].sh_size
-		= get_plt_size(hdr, sechdrs, secstrings, 1);
+	/*
+	 * Override their sizes. ld.lld merges its own writable .plt into the
+	 * one of the module, so set the type and the flags too.
+	 */
+	plt = &sechdrs[me->arch.core_plt_section];
+	plt->sh_type = SHT_NOBITS;
+	plt->sh_flags = SHF_EXECINSTR | SHF_ALLOC;
+	plt->sh_size = get_plt_size(hdr, sechdrs, secstrings, 0);
+
+	plt = &sechdrs[me->arch.init_plt_section];
+	plt->sh_type = SHT_NOBITS;
+	plt->sh_flags = SHF_EXECINSTR | SHF_ALLOC;
+	plt->sh_size = get_plt_size(hdr, sechdrs, secstrings, 1);
+
 	return 0;
 }
 
-- 
2.54.0 (Apple Git-157)

