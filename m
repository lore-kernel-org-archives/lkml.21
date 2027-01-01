Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762772;
	b=dnRGNNcL7NU54GO6tmI261VGL1H51WfqD+gITDzps2AFL8CiOv2cMnDJX1xwbCmXH2tz
	 gcWqbpDlD2AJaY043Ejn/hOQ1TOIBXZIBCn7nGVYI3eNvkW4yeNr27b+ypz87vAdHFe2y
	 dgc7OJHAh0knqksOTKWnqm/GAGNS0knPpQ6CZcWkXlc0Va2L4oTjAk6Ip7yZ/wWStIc4y
	 kRcXKxo3LzFjBCSTTzYmkfBMGa7/rg2WjqQsxSlETGBEjcHNu2XbbezYbiZZFRDJKYeoY
	 WYMVGQJ1lG8Lhwg552642eJto33jcs7l9Xjd9XeKXPcEDcMTmqtUfxkAjzNY2yl9L6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762772;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=V/u75PmFeO13dcDpzcygw5PxS0JvN3G9UFrd+ie9J5c=;
	b=pHYhGkE/vVLRS/vCbVO4N7ZsA6JAAfgFFNm97PcRATAoD+EmiFIivF7j6tkFco/r+w9O
	 t0o+3dTavYyQUDLrE6smly9YAPiv8hHvhTk1gzoH4AWLNrTJl2d2FWtGfgonp3MhQtPaZ
	 DJvKDh2iXJw9CqlHRX495EpTLh7zaekHtJeMZfNpLukM/w0Uhg8t3Ae2/CleJT9QPyRC2
	 HoGPxuo/QhAuIJLUwlLryz1zJ8pwhYh1kI05VPcSiVhtrfnFGLk89tPEtll2KlVEqzYwO
	 VEDRNVKTbMEWq446zUAhMaDbA+tZQLGzWCBvtOkGSrbl3sukk82fKaPNkyopNOU2mXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jyw71tj0;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 208BB606A684
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 00:19:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 208BB606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jyw71tj0
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so49551145e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 16:19:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762770; x=1799367570; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=V/u75PmFeO13dcDpzcygw5PxS0JvN3G9UFrd+ie9J5c=;
        b=jyw71tj0iTCjYRFwPlzTfKHDoYUoIHWaYMgIW7Q7KUTN65vxSmsq2smWJyXq/ccHuS
         V99XcZ7E6PYJ3BPvecj/4ddOD8EU4ZpkYM8t5UmQjJDv6/BocmqIR4vthhzV8s0hYPmn
         zQGhMwhz2l/EkqZLS1u4oS677hxfU/exDKo2tUhHVYu9ZMCRU5IpoQ8e6gkitXYbNtFd
         TXc+4UjwQJGLW9KJhse3azbMsXP5JjWl3hk1ABx+MzAvWx21qFEKgYyHAYFeb+kD5FFE
         eisPDM4Sf98F7r4tqUoO969Ov18nJwLtZJXuapJpwWZIrDDKoy7l5wruAGU53MjciVml
         9sRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762770; x=1799367570;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=V/u75PmFeO13dcDpzcygw5PxS0JvN3G9UFrd+ie9J5c=;
        b=g9wqtRZ7DikSheDqCiJRErDL/M1PLEG3B/USJw0OmcKtxVrEzboKoUpw4ZsYBsFhve
         Vl00cUNXBhRC94uIC0OvjOAmbA2mrKDtV/11wQXVili6PxyQSEOhnd0vn0k/IjEDayN/
         F+NDn7DRXcNWsvTZqWZrIXHF53jMr9kDeXEih+ypH4xxJJeG2Nvsmza2Q87oSM5pa4w0
         l1tOBLcyhCsbeZ+IsTNG0D0MSs+3R5bWYrQgZzjSGZv76azsJk9qnmhT2trjXGbnNzgC
         j6459g5LwoOQ1lm+r8nEYy5tZ6qVhNr+eYxIhW/RMUiHEDz+/5W7HSAUQoHS556LppSX
         VlQg==
X-Forwarded-Encrypted: i=1; AL+hErEaOwsbC3r2ElA7+jsGbyXiyoM/wNkWfkLn/LCJ5nIdciflaiKHVcf0SlSe1rx95lQIWdSfBnbbthgub2g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYF7/QxaixgS+MJn00jGH+a4buqKBIoFw2+3bn6JxA4WC5J8lN
	ig9P3I+CCdY2VJG1tGOMvnlmAQmwVcI28ngBniNuDg4kswiAj8KJaADe
X-Gm-Gg: AZFdTZc8fQGi/w2QHgEy5ZIAjJpsBWFYB7qlaZVCXuRohroJoEADabLZIgDxTfFYXw4
	qoxO5IeK7+h8Qt1qxWnOGm8PP/vpUWgqBGqhXNhtcs5/zIoJzHeroCbBCGTctcqq7EsBhOJWt01
	pVl1JuMfUswZlpO4KD4YW4VdHvISJyT0hhjgv/8S20cDePBObHJDhghLc+/Gf6lyruK4GsPjVIu
	+jcSfQL95mYG3+wjLwUltxMV45h1CD8y/UIapOUjf7FDzDNnpuNGZggvDGOGPCcVKjQYMQ0rY6g
	7VQPOdDEI56Zk1AwpzH3lATI3SYpXgjxrueYse06kQCTVUefr1mwo1Gwu37cZ5NdmiN7AAUSKdm
	FZPwCJaGfsvvy7yYPhxxCX+3cE7vUjKPVLbmr+1JZUwdUsSQZ8CHkANZH85T4A+coNwFcXpSHOn
	avB122VBSVdFlerTUgYqD7TYJmqlCuzdFPxLVBaZmta5Dns1K4ckSI7cz95IMsMQsPEA/ZUdt0V
	jLvYK5FDn0R6K1fFkwNB6Y426qpenyzO37Zi2RGEJ0U8JXNfofobuxnB0Wl4jaLn0BxO7vlgzVu
	McYdW0xqOWMeEzAEpE6k2t8HufWAzpyousGReR6L1JOkTB3rZbXny689Tw==
X-Received: by 2002:a05:600c:4e53:b0:4bd:8449:790b with SMTP id 5b1f17b1804b1-4bdcf8be8c4mr474855265e9.5.1798762770465;
        Thu, 31 Dec 2026 16:19:30 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm826375655e9.12.2026.12.31.16.19.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:19:30 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:19:24 +0300
Subject: [PATCH] KVM: nSVM: Derive L2's EFER.LMA from EFER.LME and CR0.PG
 on VMRUN
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-kvm-nsvm-efer-lma-v1-1-870b3b577980@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI2ND3eyyXN28YiCRmpZapJuTm6ibamJsbm6ZYmyckpyoBNRXUJSallk
 BNjM6FsIvLk3KSk0uARmkVFsLACWjeIt1AAAA
X-Change-ID: 20261231-kvm-nsvm-efer-lma-e43779d33dca
To: Sean Christopherson <seanjc@google.com>, 
 Paolo Bonzini <pbonzini@redhat.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, 
 x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, kvm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762769; l=3461;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=omOlPUPIxUjWvRkmWxaOune0QRhWqmIpAQfUCvhg/rU=;
 b=HX1x37ePfwqKltfKH8QupGngUtqLySt8YPxiQxci6Dkh/BpvmQzHaK2OKCqqYGNlERWQ5rWra
 sf+KSzQnP8lDS7CWkuugEc4+LLd0BpdfCygk1WhZ+sAMbeYHk5GFWGN
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

VMRUN ignores EFER.LMA in the VMCB save area, and nested_vmcb_check_save()
accordingly doesn't check it against EFER.LME and CR0.PG.
nested_vmcb02_prepare_save() only clears EFER.LMA when EFER.LME is clear
and otherwise relies on svm_set_cr0() to fix it up. But svm_set_cr0() only
updates EFER.LMA when CR0.PG changes, and L1 is always paging when it
executes VMRUN. So if vmcb12 has EFER.LME=1, EFER.LMA=0, CR0.PG=1 and
CR4.PAE=1, vcpu->arch.efer ends up with EFER.LMA clear even though
EFER.LME, CR0.PG and CR4.PAE are all set.

Since commit a9ec87610ccf ("KVM: x86: Recompute EFER.LMA instead of
inheriting the current value on EFER writes"), the next EFER write that
KVM handles for L2, e.g. a WRMSR to EFER that L1 doesn't intercept or
KVM_SET_MSRS from userspace, recomputes EFER.LMA and hits the
WARN_ON_ONCE() in set_efer(). The stale value also feeds is_long_mode()
and the MMU role until then.

Do what VMRUN does and derive EFER.LMA from EFER.LME and CR0.PG instead.
nested_vmcb_check_save() already guarantees CR4.PAE when both are set.
This also covers the opposite case of a stale EFER.LMA=1 with CR0.PG=0
in vmcb12.

Fixes: a9ec87610ccf ("KVM: x86: Recompute EFER.LMA instead of inheriting the current value on EFER writes")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-182134@kernel.org/
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
Sashiko flagged this path in its review of the EFER.LMA series. On v1
Sean replied that this looks like a KVM bug and that the WARN should stay
and the underlying bug be fixed; on v2 he doubted the reports were
reachable. As far as I can tell L1 only needs to run L2 with
EFER.LME=1, EFER.LMA=0, CR0.PG=1, CR4.PAE=1 in vmcb12, which
nested_vmcb_check_save() accepts, and not intercept EFER writes. I
didn't find a fix on the list or in kvm-x86/next, so here is one for
the VMRUN path.

The same reports also describe L1's EFER restored from vmcb01 on

"KVM: nSVM: Check validity of vmcs01 save area copied from SMRAM on RSM"
series touches the RSM side.

Based on current mainline (f69035c81d). Build-tested with LLVM=1 W=1 on
x86_64. Not tested on AMD hardware, and no reproducer was run.
---
 arch/x86/kvm/svm/nested.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kvm/svm/nested.c b/arch/x86/kvm/svm/nested.c
index 81d768ec82..c161bb84c7 100644
--- a/arch/x86/kvm/svm/nested.c
+++ b/arch/x86/kvm/svm/nested.c
@@ -784,8 +784,15 @@ static void nested_vmcb02_prepare_save(struct vcpu_svm *svm)
 
 	kvm_set_rflags(vcpu, save->rflags | X86_EFLAGS_FIXED);
 
-	/* SVM ignores EFER.LMA if EFER.LME=0 (instead of failing VMRUN). */
-	if (!(svm->nested.save.efer & EFER_LME))
+	/*
+	 * VMRUN ignores EFER.LMA in the VMCB and derives it from EFER.LME and
+	 * CR0.PG.  Do the same here: svm_set_cr0() only updates EFER.LMA when
+	 * CR0.PG changes, and L1 is already paging when it executes VMRUN.
+	 */
+	if ((svm->nested.save.efer & EFER_LME) &&
+	    (svm->nested.save.cr0 & X86_CR0_PG))
+		svm->nested.save.efer |= EFER_LMA;
+	else
 		svm->nested.save.efer &= ~EFER_LMA;
 
 	svm_set_efer(vcpu, svm->nested.save.efer);

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261231-kvm-nsvm-efer-lma-e43779d33dca

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

