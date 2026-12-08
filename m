Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747073;
	b=0GqmUG2xVoTIOSorAzbRx/RAt0AD8D/XnlCADIcRuXcaNJkjow9/BsaGCthDZ65wClYn
	 5SEe30SwTNHyx9aPmairsssu7caG2eipG36AlmNQlecVQRQTHElR+/IVZ0CsAVEEC/6RE
	 FI+hhhlQTLvIKU7/SwiojgzeGPFxiqNWUICdiC3CGOI5lRuEHLFBrAmPqCLOPRVdkBAnD
	 9Wj7IYNwmE4JpQbs9hY1ysRK3FlxNrLZh0KaFSKDDAiWophjthEKzPBI43r+2Se1JFnXE
	 bSE7hb5PCTHoQzAMwU58aNp/0DU+xG+makOsGZhgR4jQYvuC/k+UE5ukmvo58/GWE9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747073;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/31wtQvbV+1/ysv1XE7YXrzoQ2OQYRFjP+0hCLayCOo=;
	b=jO14wTtTJnu17k4NGLAZT/MyUs0gtgerVf0cF1PnemB+P48lKLJmq6dCbInItVLKqlFs
	 hPWHwwPe1OFBOTwCWx5FqSkDLLMDz19FkYoV5ismAge5p4PI/WaAZ6ww4Odde1m46w/9t
	 biikBTiyAklX0sK/LwtLbn+K26F8cXLb3WrNyRw7eTvoCFguJLA0l2qSxIPEWup3iD+CG
	 78unk21uQmkpkDqwYA6HBqMiYiYuizwVKeN8mBWR8zTv5nOy0qKixcVdLx0WmYt7MyXZd
	 p5GUvjO03acmjRSntlkX81CVS+GoxRcpPEJBwdKZ86oxGYTYdJAGspTN9uOu9LK5HIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MpNNW7eL;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEFD3606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:24:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEFD3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MpNNW7eL
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso3120148c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:24:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796747072; x=1797351872; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/31wtQvbV+1/ysv1XE7YXrzoQ2OQYRFjP+0hCLayCOo=;
        b=MpNNW7eLI+YvUp8zVwBofniCI9swdFnih5pWRXKoYjM+PTIHDcpiL0JIt0wvYJH+Ux
         nwS295OEKbxzxvuCzrZatOB0Q/bX4wqpexONxkfWdWqurWkPC/QmJ/c0SKM8v33sY6Ch
         HWsH2e5rgj2sxZTiVohzmO5zRLrmfhzzNVW4aEh/ggIuwEDwh7q1ztX2LVvWHO7ECUUf
         AUw9pH2O6RtplIRImnagJ6pOgSKTNwRvGHJZupio2Pz5bwpuDOuqVofKIRjgtcOAHVZp
         tC0O9/91nqsySiBhQmHqrwKeRldy1I24r9S3bBwGb2sLFu3F48cdH45l1cRAQKzJugLm
         xPNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747072; x=1797351872;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/31wtQvbV+1/ysv1XE7YXrzoQ2OQYRFjP+0hCLayCOo=;
        b=CcUgbmUP6L4v1F6DAaDwAD5yMyftfbFSv9lwLRE0hmNUB9FOBqxCy0Q8oahA4z+WAR
         WgUJtHgfB3Dgps3I4X+ubNXCN8O6FQlbtEweIWlKqcIDfoeesasjWTF14fECLMn53v0r
         9JEHFjk1YXhDI4hvIq6QbOKwFVSV7CqLgYx/VcmTQObxGrRH04Kf8a76KMvHYG82lpf1
         jinRJe10/+ZOl4S9KSf6E/KCbOwq3Kz489shBwZ/WFoCnkYgg0U8fG/LW0fZFbLpYYbC
         TX80gg4FAvOAqY8xfi/mJF3Ik2w3gi4vWIKcVVD/chDXM9Pv/SYpRFEsbWMLEtxMo/eN
         TF+g==
X-Forwarded-Encrypted: i=1; AL+hErEVZfMWzbxeOXHAeeRIptxPjGqHg5l8wtr9JsiTaB4Pno2hiMjcaG0Ca9jmQ8Puqr2QqHpHUzZyHcN52DE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ZGyxbBoZ8izj+uTkBrmLKl/BJ2yTyrGz6H3fYzn/UudoNa8U+
	LTX3svBZh7sejqC/ztpgNB8nPnRrkYw24YaQRk0dYxK53sKvZb7hE+CNMIKJmReTFHQ=
X-Gm-Gg: AZFdTZejCmpCIGzKAX4Rkd/OW6OjBeSydljHVuPYmFYu+29U1WJkljOtYOtY6BXdmNV
	g4mO3Xbm0zpmaBNALiJ//LiFP4WdaeT2VmUpaHBQN4GUVv9it/61vbbiXiE5vkMlen0RHRxn1Tk
	cEjYq7oweNm7BaUNLLTr335U1mRI5YiYaLOlN5lNU9S4bHwxvmtgBA3kRvVEe8r4ypRLmpcxiP7
	dPHpOs1lN+XvV3+TrMV0S6L2/iDELVJuEap6IpCs+0jmt1q4ZFgI5s8/4+Felg9/7+UewzH9G8v
	uQ0s9K45EfslAQOmdyzKyWHthTw4i1Bn7XdlXzVfzxf9OJBX+zcigvGIBQPu92rj0oGJ9NkD16e
	Dg01vcJbO6vRsC2WykpH7S3ezWfjoD7YEI+d6txla7OAzJ6NQcZm4CnFKCR2NP/tRRy0BZlqsmU
	G64J8vgdQwyJ4M78Mi3mOMu4dZARIfX9RISa+A1cOqUw+ZbOP20x4EPWFs89WCsP3u3yy03/uVz
	dp3tTWTlCIr+9IgPzTM48EmpPMLKggVCwf7KL21qvzhQCrGwuZa3Z3SGfU1lIL1AGd6tEmusoVc
	Z83CdVXFFQtzVrwdp0ssVSGOJTl3EA==
X-Received: by 2002:a05:701a:c9cc:10b0:1b5:d170:5ac2 with SMTP id a92af1059eb24-1b5d70d1a4emr13640617c88.15.1796747071822;
        Tue, 08 Dec 2026 08:24:31 -0800 (PST)
Received: from appleA3448 ([192.220.16.113])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6487115sm43633477c88.15.2026.12.08.08.24.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:24:31 -0800 (PST)
From: Yuhan Ren <kh05ifr4nd98@gmail.com>
To: Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org
Cc: Tom Lendacky <thomas.lendacky@amd.com>,
	Joerg Roedel <joro@8bytes.org>,
	Ashish Kalra <ashish.kalra@amd.com>,
	"H. Peter Anvin" <hpa@zytor.com>,
	linux-coco@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] x86/sev: Fix string I/O count and retry in vc_handle_ioio()
Date: Tue,  8 Dec 2026 11:24:26 -0500
Message-ID: <20261208162426.76369-1-kh05ifr4nd98@gmail.com>
X-Mailer: git-send-email 2.56.1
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
Changes in v3:
- Resend via git send-email without line wrapping (v2 hunk headers were
  line-wrapped by the mail client).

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
@@ -320,10 +320,9 @@ static enum es_result vc_handle_ioio(struct ghcb *ghcb, struct es_em_ctxt *ctxt)
 		/* (REP) INS/OUTS */
 
 		bool df = ((regs->flags & X86_EFLAGS_DF) == X86_EFLAGS_DF);
+		u64 sw_scratch, ghcb_count, op_count;
 		unsigned int io_bytes, exit_bytes;
-		unsigned int ghcb_count, op_count;
 		unsigned long es_base;
-		u64 sw_scratch;
 
 		/*
 		 * For the string variants with rep prefix the amount of in/out
@@ -382,10 +381,11 @@ static enum es_result vc_handle_ioio(struct ghcb *ghcb, struct es_em_ctxt *ctxt)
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
