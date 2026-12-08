Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796743303;
	b=FC8VYC30XsilAkFZE3ilp9IL69a1uMehLsuMjjMdhDymaE2K1x9cd/CpNS4nXeou93BR
	 hGHPT1MFD3q690rVz0W5H/wa455mTsXTscwZP8qcQHSAjK6sAjZ2u872Hx1EAlbeD83uQ
	 u1sN4rhJuP9B1p2pKr9yOlgEhSOz8WWQwrEI86XNGPlzK7ToCNjEIj0PGN6BkgRpHAsOL
	 b0kLjFQ0jplnrI2YxeUnXM8GzZSN5LzeIkh3wZiBVZMeRDrg37SYa4TduHWj8cr4Q29ay
	 TYxSbxpzBOf5UUNw+piOxnhpd12j/2k24U+xEygpkWXG8zNj95Fotr3ZUHIGi+RrxrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=OqzPxk4+73Gi7gc0P9rhnLcbdEwEpUUcHwnIwCT1Gg0=;
	b=qB1rBPxHCJsYWdK5d/WDdrWgBEQ1DUomYDly9XrQiDBFsKtIvNWfO9G6Gpqe4wdrvvM3
	 cP2RC/qIq+K5GtjOw8y2Dbo0y9/qa2o1+VGfpt2FvQEO74i2kMDk911Kt8N63sveV+e9j
	 CeAKUCnt/QmYjevftUs3QcvJaep8uDBZvoYh+fwgY+IFee2U7Ilm2XbYF5QAavMDFb+BH
	 3GKmF08Ej+gobd5zPDO2DwmRF1z8GcnFuuOWN1bwuNHHcEO3E7Q9jo1UAYIh0g4TFdD2B
	 DAU463ouwPkFsX1RaVM/mlDCGz4tX9cHzfNA1FFyGtRTlYBZbS8cvLbRCpOkBotSHrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uCTTGBiu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80115606A68C
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:21:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80115606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uCTTGBiu
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-71c180e6d00so831712eaf.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:21:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796743301; cv=none;
        d=google.com; s=arc-20260327;
        b=cI8KO4XA+h6Tg8dSJpKWdw8KY9M8I+d3rKyCMfzUq3p4J/WyT3kyvKKLOhPfWp97AQ
         mP2I98TVOz0j4Ewfkj7f9GgirTaHYjiNU+jaB8I4tvYNkgsBqCdUi2cWrZSO2gisN+dq
         x9SBmgnP5Gs57fFdWsEIEqdc5wtgUMZjHYcDpVmLIZKccLo/CegLobwWa6IIrG1gjETU
         +47fgaAIhfMBFAcA9unxiqU5kPc7A93++tuLT0cKqylH/9AyQ/3UL7+NKnrCYMgH34xb
         EjgQZJ2ipqct6i8NDvYNChUQUqNFpdforc1xlqM0gTqs2fqysdaV8oOKZOeDF7FcnrEU
         fhGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=OqzPxk4+73Gi7gc0P9rhnLcbdEwEpUUcHwnIwCT1Gg0=;
        fh=jJgGxsC474GW4XnLLzzQkePlMtQLuPaybav/JFs97aY=;
        b=mp5rqETddpIfJV62ax+ww4lvMG5T8cRGicPNlG6AzxsjcnYg6vZv/RXEeYTiyNQvKu
         lDB9E7H1HuifdLWBYAy85L/xkSG5jWH6iEpTa+XQCtUuDsDHBCPp512FBklZBJm1hai2
         cBZki4MtK/KVOZ+tD2Tk4Hd5lm8iyB1jO8Qxpwlz/hywH0Fanh991i0kjV6X4ezoqoAA
         spPSNlXxJ/VZcvwFdGBvSoSc6fau34C5FWhYMSLVRGShwbRC2HyZZ8nUdK89GkSUTaCL
         QFgy7Q030ci0NuYKJLD53J+FXQdaYWQzanEWcSglsLPK0PUEpx+h90tDSmWuQAyGTeQv
         qlXQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743301; x=1797348101; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OqzPxk4+73Gi7gc0P9rhnLcbdEwEpUUcHwnIwCT1Gg0=;
        b=uCTTGBiuej7P6hnBaN3cB/GSxBfgA3EUQbkBZ3I4ZAaSUJ5HrEyVlTyfT8ioJDBq/2
         OzuUB2yVFhJ5Mx4TTaVnvdz/nydBsIgboYydlsF/x4EUXIurXxCdxRnE3ZyZjcYW0s4m
         23ngKZTlBFG8E4ZmVu8E6GINXR2czbb74AmkDkC36sywc5MdT5CSrFDX4OQJkI2R+c0P
         YIgyvqp4tWeFbaSrGyHASPr7Q5FixaRJM8IcbRXrHRZNXbkMmp7xuxY+J8oMMz0X6mdd
         a6WjCoEpARWPfchUxGI0DZ1QFtLX2sObEEM9v8lEMKmjyluG0CeiFTsjNAhM6vgjEayW
         tqMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743301; x=1797348101;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OqzPxk4+73Gi7gc0P9rhnLcbdEwEpUUcHwnIwCT1Gg0=;
        b=v4wLGlrDy82kDvHlXm2Yl8G/KfrYexYNBa4eLAZY+Fd41gc761IzYnzKf0kHSEkbI4
         d9p1/gmtWoarNkA1phWMmD+/lrCx4IhX2+BKmBcpTZ4Ak/Px8Cp9ArR/xRtxecj3xmOW
         tQ7d0X2EAjPtJctCzmCrgDzfeoCGqYAvOdRsYF1Da7B2Zz9S3S01IH7r/cq4AfX9TtoR
         GeQlac6M7dvSzQkyOiKbBpUwaBm+J59U7FEQiAYANcV7qU2qI7+gjmgWoTLa1Z1XH2RC
         pJOAZRv3ibNybaBToRmGzSQ4abZc609ZNWKuoWbbE7WYcqNh3HGtU/dlKJPz8dLm6fyv
         YXYQ==
X-Forwarded-Encrypted: i=1; AL+hErExoSgcZ9VDlJJJMup8hysZ2KuUca1UXbzHmY7BOOTane56FRuuciPkQE3vVYfWUMqc0UCcwWScSj0E3Aw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Yz8PVD5+jMTSylJP01fy8G8tYYrjNUYN/p2Pm2x3D3QAAu62N
	cGdlNKAsrXEI0Hf82l+ZyAKWnYuQ7BaG/0/D8VSKBdsr2z0yhyhsGDG5O/ZVMsTsULbT4QuxUCi
	v9TX44mC+ue5NgdrbncdCbirST14wlXk=
X-Gm-Gg: AZFdTZceJcQDvfY0a0c0TT3qdIvpVz3FnggRBm5FGiHIA0OZt2BYcbTs3QYSagT5Qya
	CV2ehn03wQs2m2B8N4pmRVfo4WdKkcxyAhgg33P6ycL/T5WOEjPrB00Yds0oMfjBWrzGEollGyC
	nffhK01xUOo1YMPbIb5BxLVxHgNdXI/TaU7VxSLZhuZB7kHkCXay2dOWic4XLsTVlp/oDCGfudJ
	i9aYqDFRR+UdM2cbTIpK9BUza3Lvz7A5/46uzj3SD29dCV93lPQ5NrfKxqILL9LsRPuBuzLrn1J
	G/QyRhdqIFjXVEggYoeYPs1tFw/Z3G9/2lZMA9x76Bqnls45c7NOS3CvCSqD1BYbA9DQcsPKgzy
	u/WDmZFMEFo9baViPwwjitaE=
X-Received: by 2002:a05:6820:f029:b0:71a:e7ba:8aef with SMTP id
 006d021491bc7-71bf1ad5ce7mr11293046eaf.13.1796743301350; Tue, 08 Dec 2026
 07:21:41 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 8 Dec 2026 07:21:40 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Yuhan Ren <kh05ifr4nd98@gmail.com>
Date: Tue, 8 Dec 2026 07:21:40 -0800
X-Gm-Features: Aa3M54ryCldI5Q6HYsg8gYN5RE8WZmWc9hYoVjHslJWwlF-03BrU4CzhVP3D1ZA
Message-ID: <CAOFUVe6kJ4GSFeFEm2La04av2KO49UX0Gw0nrpqH_0WgNFBBVQ@mail.gmail.com>
Subject: [PATCH v2] x86/sev: Fix string I/O count and retry in vc_handle_ioio()
To: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org
Cc: Tom Lendacky <thomas.lendacky@amd.com>, Joerg Roedel <joro@8bytes.org>, 
	Ashish Kalra <ashish.kalra@amd.com>, "H. Peter Anvin" <hpa@zytor.com>, linux-coco@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

vc_handle_ioio() has two bugs when emulating string I/O ((REP) INS/OUTS)
instructions.

For non-REP string I/O, op_count is set to 1 and regs->cx is left
unchanged, yet vc_handle_ioio() still evaluates:

  ret = regs->cx ? ES_RETRY : ES_OK;

Because non-REP INS/OUTS ignores rCX, any non-zero regs->cx causes
vc_handle_ioio() to return ES_RETRY instead of ES_OK. rIP stays on the
instruction while rDI/rSI advances on every #VC exception, repeating the
I/O past the single operand until it faults.

For REP-prefixed string I/O, op_count is declared as unsigned int,
truncating 64-bit regs->cx to 32 bits before clamping against
ghcb_count. When regs->cx is a non-zero multiple of 2^32, op_count and
exit_info_2 become 0, regs->cx is not decremented, and vc_handle_ioio()
loops in ES_RETRY indefinitely without making forward progress.

Set ret to ES_RETRY only inside the IOIO_REP branch when regs->cx
remains non-zero after decrementing (ret is already ES_OK at this
point), and widen op_count and ghcb_count to u64 so 64-bit repeat counts
are not truncated before clamping.

Fixes: 25189d08e516 ("x86/sev-es: Add support for handling IOIO exceptions")
Cc: stable@vger.kernel.org
Signed-off-by: Yuhan Ren <kh05ifr4nd98@gmail.com>
---
Changes in v2:
- Only assign ret = ES_RETRY when regs->cx is non-zero, as ret is already
  ES_OK (Tom Lendacky).
- Widen both op_count and ghcb_count to u64 to keep min() type-matched
  without min_t() and maintain reverse Christmas tree declaration order.

Verified against mainline commit 36727e33dc6a ("myri10ge: fix arm64 build
error"); compiled arch/x86/coco/sev/vc-handle.o with W=1.

The non-REP insb overrun was reproduced live on a bare-metal AMD EPYC
9474F SEV-SNP guest (6.8 kernel, where vc_handle_ioio() is identical): a
CAP_SYS_RAWIO userspace test executing a single non-REP insb (0x6c) at
guard - 8 with RCX = 1 advanced RDI by 8 bytes and faulted on the
PROT_NONE guard page with SIGSEGV while RCX remained 1 (standalone C
reproducer available on request). The 64-bit REP truncation livelock was
verified by code inspection.

Found during AI-assisted code review; root cause, bare-metal
reproduction, and fix were manually verified.

 arch/x86/coco/sev/vc-shared.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/arch/x86/coco/sev/vc-shared.c b/arch/x86/coco/sev/vc-shared.c
index 58b2f985d..bf9120029 100644
--- a/arch/x86/coco/sev/vc-shared.c
+++ b/arch/x86/coco/sev/vc-shared.c
@@ -320,10 +320,9 @@ static enum es_result vc_handle_ioio(struct ghcb
*ghcb, struct es_em_ctxt *ctxt)
 		/* (REP) INS/OUTS */

 		bool df = ((regs->flags & X86_EFLAGS_DF) == X86_EFLAGS_DF);
+		u64 sw_scratch, ghcb_count, op_count;
 		unsigned int io_bytes, exit_bytes;
-		unsigned int ghcb_count, op_count;
 		unsigned long es_base;
-		u64 sw_scratch;

 		/*
 		 * For the string variants with rep prefix the amount of in/out
@@ -382,10 +381,11 @@ static enum es_result vc_handle_ioio(struct ghcb
*ghcb, struct es_em_ctxt *ctxt)
 				regs->si += exit_bytes;
 		}

-		if (exit_info_1 & IOIO_REP)
+		if (exit_info_1 & IOIO_REP) {
 			regs->cx -= exit_info_2;
-
-		ret = regs->cx ? ES_RETRY : ES_OK;
+			if (regs->cx)
+				ret = ES_RETRY;
+		}

 	} else {

-- 
2.56.1
