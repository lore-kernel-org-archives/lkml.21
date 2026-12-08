Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796717331;
	b=AG0mwkvN71ZtLbWe7GPo10F1e3iSZ+TupxjjCE7jQzYuXiTRA85C76tSayGqKH7i4Blw
	 U/P/w3nKR1us8HxKe7VLRph7Zs7EuCtsv4BzdI0GDGoSilT44RHSRf1+kp/ug6Z9SLE9g
	 nCUHN7cZ/kCY7NvuMWJ4VT5YoKUXZH955RHjVlJX3ID+cKZ9auYta+9DYf0/td1zIzuc3
	 OMwGFRFjqfewR9LEThP27deAe/KBH92o5ciIHhkF5rNRdX2HPU/fdCQSDcyN7fpuSZ+ry
	 VwdiXSDUfUlAu+bmHhV8FoiZfdrKVStwr707lMLYx+CL/7CzLOl6XFFp6+wyvXfPfOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796717331;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=gS53dMYumgZvL8QVXV6WZjuI0uzRvf0AUBxKR4gZYeQ=;
	b=jS4DYjwfimWbtTT9Z8Ms9BNCM/oP2jOe8yR9swkUhZAtgzmplkjvh41R65q/0BXkUHcg
	 SmOke4hT0GR3PTLqIR6x/UsI0eVl/sxQylkVapX1ER/gXY8lB9QYVMW5paXlTRbVcU6wV
	 m/+51OIJveMbh+/SvRiWtuof1Xol2rUPl9xlXogBRrpRyeKFJTVcfB9+Uqw4M+8FT1R8q
	 li3DD2y/b4MhSW1EPLGWcZu9mrYveM10NyhQcZje7bbhliU0pEgqAj78KiRgVxciux8RC
	 3XUWJaDVbBWEiAKbSkbdXqTYYcardJ+hkLdCZHVO/XMyjerPzioDk2knQedChlrA9sw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pRIX++oM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.42
Received: from mail-oa1-f42.google.com (mail-oa1-f42.google.com [209.85.160.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39A9F606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 08:08:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39A9F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pRIX++oM
Received: by mail-oa1-f42.google.com with SMTP id 586e51a60fabf-483a66818edso2144605fac.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 00:08:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796717329; cv=none;
        d=google.com; s=arc-20260327;
        b=jJ3cqKS2DPwADOf2kR6YNdAd3MZl4lPNbSnKeJOZgJvI4zpOHhOtWW270GyFCh2QaF
         72oK2mJoTWjNfTVlZBJs98lhB/7eCZuOTaIdwJS5Yt5cthQIVvpSJpOxzX3eaIPHjogA
         bktmZXHsrL1lIPF5JnjSeZ699XnTHK6HiXNabVgFZerz0a8my3AYjp1VgEZD41xl42Sl
         HP9nI+Lqc/NULq9I3aIyLzyLYcWGxpQFUr9S2ye7mzpQpjKGGQYa4GVJHgKtCdCpsAVO
         3g/tuYjKmTj/uyD+gCg+KXC9bs9SyfUVIuISK6SMVOfgebl3goaXbJEFTK0yAjPQTItH
         cRwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=gS53dMYumgZvL8QVXV6WZjuI0uzRvf0AUBxKR4gZYeQ=;
        fh=IUl+FBLC+DPcMn1knPPTCdvLe6wFyfLbnMIvOvg56tQ=;
        b=VbWLZBISKcI7KnAjYDs4K58hAEzZ13ViDCiAslkJx0p7KHyLUadfewTokyzRVG+l0i
         BFgNaIfXsjDQZbUpqR7Mv32sBZar7TM6O7CzA33T1VeYjLaiqOQqad38J899b/6osBN0
         +nH1lsAs+L7Di4M4A4yaoMu8NktrlRYvTrdkDwAFPJOmpw40v0KQX1NjEqKQ7Vr0trKt
         3fe4H2/TYQg+oAMvJWfoygoMH1V+XqwfjUCnagI7ExrAULUoUebKE3PBRfDM+XA2tSMa
         nYyUnbDlDXkliaY4TIbILaqA2W1EKDIBPBZuTWzbT/jfuVsW9iD3PQFqiHxu53Jt10TZ
         z49A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796717329; x=1797322129; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gS53dMYumgZvL8QVXV6WZjuI0uzRvf0AUBxKR4gZYeQ=;
        b=pRIX++oMCD2daeOBt6axUBQBaffGXdbYkcmNCt/QNhcL7WOFa6EhbT+mxNvnEaTTEK
         grBo9VOe7WF1XGvB+Dp8CTz+p70Hu+xrRpBTDXvYcoh9nY/YegKu2J5FwIDZxZ1zvfod
         FC/OxDyrz3cOcz3tcBWcGWBTPhfMsGa3Zgp3uNT73uEFiHGoEPV0t0soM+SW82SfOUbC
         kjGLrJKYH3Nm0yHlfOKADTMnB4+FyGd8FI+12yyvN1FOCWnB1DlBixIYakq7id2FNcn5
         iFxYFRKNWQyWCO/MaK8Z84lT4ZUUAXaqMrekRCs09Xr+CBRZeHkz1PVXHjyndTxhc2M1
         8zug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796717329; x=1797322129;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gS53dMYumgZvL8QVXV6WZjuI0uzRvf0AUBxKR4gZYeQ=;
        b=bdqyBG52dbOnfvaefiRj9UE4gH5WGU55Vn+g48PjqoDrMHrZAHGEdfsXi5nLfXRyse
         4VEI7gNuRsGQVc7aVNs7aBPIZACnPIqbBap35nKATb5VamD9sy3nUHiuG2OKHZWhLNaX
         oMw4/6aQKBwVvgYA1PmL3o/jGRZ65qERQjDjEYth+kVdpjE1A12w3JMNx3Jv/YHiTn1R
         S6a+9VkCn8gUgkGwGCw7Kyp32O9uGjp99YJj/b6IHvc/3u6ekdlUQQPcU/KXqaXDQTkT
         Kd882FnhESRyYxb5nv1tkJcJiV3s/p8uNVJzB5/guF/QqAhG5Zx2uU7JX2o8D6aSa8RG
         2iSw==
X-Forwarded-Encrypted: i=1; AL+hErFhdPBTNVjIr23FwKbK853NEtBS+JuTyV/Ngy0cf1w+c6r8nW6cuRqU1LDGuTyFNZ09zXe3ha2T2V7OItE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGi/cKIEwRyyqBpeY4UjAyVarwV7O0TtxLVq2hNXKyuHguTAW/x
	9Cvdow9eR/+TSw8OkGt4fk/eM8n8PjLvMgCUt/umR/Uhs59hC8JvOh38badZBP3l82c0rC4BO6A
	K7dApEBoeA/ICypfvg7A16BskWlXuBeE=
X-Gm-Gg: AZFdTZc7LsSBdW8gWrRbysjkEP1TNic3KzvvgWi7OSmDUjs4P7fDvdRITlVjbNI285u
	WnSfylzQBqX4OyFBATzxL78BXEkl7K++41G3494zsXRSRI2LlWUx6Cv4I7bjp1m0mQtUlt3IXUl
	JLk7MC7xKLMoXIdno5+jez5Br3DGLJCZDae7WFwoVeUVW+1Wx+lZN0/9LWP+KraRE6u6qPybI5H
	6RrbkB77H0F29MeupprSWe5fnvMK9hGU3wFE9h7jOEVIcb2efHiJeOQXGqTeW+/0HVa0+4oFZL6
	E6TPYFY3CWlghveXVscVye2u5HpKO9ZylQC8muBHdCUICDQ2/ij4KUxEYf3JtYezPPvdmHI1Uem
	/y12XH95TGT87MEHvL5kdSPOz871Zsu1VahVU9Q==
X-Received: by 2002:a05:6870:1595:b0:475:e066:770e with SMTP id
 586e51a60fabf-4e3d5d324c4mr12278632fac.21.1796717328958; Tue, 08 Dec 2026
 00:08:48 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 8 Dec 2026 08:08:48 +0000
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
Date: Tue, 8 Dec 2026 08:08:48 +0000
X-Gm-Features: Aa3M54oj6wvDY3cNvTksYi8ghmPPExrI11PtgNC7wrqj_3Xp5k66qlXVGzhGcNw
Message-ID: <CAOFUVe5OvJw7SKNLc=9MG3BroVcavz+6q6N9Eg2ZtmnDHVmNZg@mail.gmail.com>
Subject: [PATCH] x86/sev: Fix string I/O count and retry in vc_handle_ioio()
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
vc_handle_ioio() to return ES_RETRY instead of ES_OK. RIP stays on the
instruction while rDI/rSI advances on every #VC exception, repeating the
I/O past the single operand until it faults on an unmapped page.

For REP-prefixed string I/O, op_count is declared as unsigned int,
truncating 64-bit regs->cx to 32 bits before clamping against
ghcb_count. When regs->cx is a non-zero multiple of 2^32, op_count and
exit_info_2 become 0, regs->cx is not decremented, and vc_handle_ioio()
loops in ES_RETRY indefinitely without making forward progress.

Evaluate ES_RETRY only inside the IOIO_REP branch after decrementing
regs->cx, and widen op_count to u64 using min_t(u64, op_count,
ghcb_count) so 64-bit repeat counts are not truncated before clamping.

Fixes: 25189d08e516 ("x86/sev-es: Add support for handling IOIO exceptions")
Signed-off-by: Yuhan Ren <kh05ifr4nd98@gmail.com>
Cc: stable@vger.kernel.org
---
Verified against mainline commit 36727e33dc6a ("myri10ge: fix arm64 build
error").

The non-REP insb overrun was reproduced live on a bare-metal AMD EPYC
9474F SEV-SNP guest (6.8 kernel, where vc_handle_ioio() is identical): a
CAP_SYS_RAWIO userspace test executing a single non-REP insb (0x6c) at
guard - 8 with RCX = 1 advanced RDI by 8 bytes and faulted on the
PROT_NONE guard page with SIGSEGV while RCX remained 1 (standalone C
reproducer available on request). The 64-bit REP truncation livelock was
verified by code inspection.

Identified during AI-assisted code review; root cause, bare-metal
reproduction, and patch were manually verified.

 arch/x86/coco/sev/vc-shared.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/arch/x86/coco/sev/vc-shared.c b/arch/x86/coco/sev/vc-shared.c
index 58b2f985d546..e51f38061914 100644
--- a/arch/x86/coco/sev/vc-shared.c
+++ b/arch/x86/coco/sev/vc-shared.c
@@ -320,10 +320,10 @@ static enum es_result vc_handle_ioio(struct ghcb
*ghcb, struct es_em_ctxt *ctxt)
 		/* (REP) INS/OUTS */

 		bool df = ((regs->flags & X86_EFLAGS_DF) == X86_EFLAGS_DF);
-		unsigned int io_bytes, exit_bytes;
-		unsigned int ghcb_count, op_count;
+		unsigned int io_bytes, exit_bytes, ghcb_count;
 		unsigned long es_base;
 		u64 sw_scratch;
+		u64 op_count;

 		/*
 		 * For the string variants with rep prefix the amount of in/out
@@ -335,7 +335,7 @@ static enum es_result vc_handle_ioio(struct ghcb
*ghcb, struct es_em_ctxt *ctxt)
 		ghcb_count = sizeof(ghcb->shared_buffer) / io_bytes;

 		op_count    = (exit_info_1 & IOIO_REP) ? regs->cx : 1;
-		exit_info_2 = min(op_count, ghcb_count);
+		exit_info_2 = min_t(u64, op_count, ghcb_count);
 		exit_bytes  = exit_info_2 * io_bytes;

 		es_base = insn_get_seg_base(ctxt->regs, INAT_SEG_REG_ES);
@@ -382,10 +382,10 @@ static enum es_result vc_handle_ioio(struct ghcb
*ghcb, struct es_em_ctxt *ctxt)
 				regs->si += exit_bytes;
 		}

-		if (exit_info_1 & IOIO_REP)
+		if (exit_info_1 & IOIO_REP) {
 			regs->cx -= exit_info_2;
-
-		ret = regs->cx ? ES_RETRY : ES_OK;
+			ret = regs->cx ? ES_RETRY : ES_OK;
+		}

 	} else {

-- 
2.56.1
