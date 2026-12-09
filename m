Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796825581;
	b=sWChTtXaFzPsZsZMJrfhEWO8enHD9uydDccjae1IbyoMFaT1+8PwUEojhy5ZxWv+IVA1
	 PPosRSzFyB9yFX6IBDarfW5XGNgOl35lWbbmbkJywnylRM17H+UXjjYQpjtJrLQ59MvII
	 JuKdIPm6CmtmrMWCNl8PS1KyisRcbodoxz2EuafYdf0plJf7YJ07QFUHx1UBkSwdcd+mR
	 FX1hRn1OIUDuew6Gbaw/1R5I3E8/JY5qC4FdJKxBhOUYYeRZx7lloAJRsNl6RqYt2QFcy
	 FFpBvdlYgvwk8RaorW9MchTQrXBNWgl6oUuGEGpkN/Zoum2VXFFeg7BzYr6t+yO10wg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825581;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=Q+zekTQ16jFQXtyuWDEcL1a55ZfEfnDeu7MM9C5AfRM=;
	b=u8+cLJcNMIUIVVo6rh56FlENrBGMxMP6TsUxjR5q2vQQsNAfQuGdiBVIzJ4mk7LiWgxs
	 zTv01vvNHNFNfgKZ2/bfq7oNXfJkaq4ahmnP4hY1/E1ACqkYJjxVl9/0+UQ73rOCDEg+4
	 PVsnKCRQHL6vLaErXB02wjiEiIpeWkv3qquj1DbrAgFmjpc/o160Ws4ziB3vArwgGnI6I
	 NcG6HIF//WMF8aOXeEvTi+scS6/KpyGw8Nr9g1K2P5M5JIUAjSVciAKn6zn74I2I6L8di
	 2qULklkbpOjhfPY0a/MVszziispJv6GiFqMBHb/rd5Uxkd348FS+KRCoisW6JIc1NlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v7IxAl8J;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AFCD606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:13:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AFCD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v7IxAl8J
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3b03082c3d9so8501281fa.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:13:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796825580; cv=none;
        d=google.com; s=arc-20260327;
        b=NrYsnR1cLFn01eSNHb3MFLX/6JxCPbazsl6bR/4FZo9ysuGPOAS3CNjZXZfTe+O5aA
         h4VBD6T8F3wfkSmjuUszafJJUXHSArJOtE4yzv+4x/6wBEqHOMI7OIBjAbCC4VaCCBec
         ZQNKhgTJHVz9hrtmCWPhecKC4ygc52KdBCdi2ndAdDmzgwZ1ePnmfGvN5/7MKmvgMHZU
         9Oa7FKir8/gEp4gUtrR77HFkdBiraDNLQaoIX2yL0gwkd0C118+mnCYiunKAIIIi1ElX
         T319krGEnapbb33YJgnWiIXGMl4FPK+II7mMFacRsQQJgdPDsKVoEDf62eJf1UzlJ4D5
         K1Aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=Q+zekTQ16jFQXtyuWDEcL1a55ZfEfnDeu7MM9C5AfRM=;
        fh=O8ApA6I0+WwFQwHdkB9y8pVPjQIeMzgNeQkJOFf0g7o=;
        b=lVs5nxsS6ksTx4v85z5yAYEkahYIs3pexRluGxImj4c2ovQXP+Ya8av3UfzkfqB6b0
         DtzkCjckdj4GOFTqDbQmpa8+AXo9rZKOkDZkqnzqvQr9Heh8X3mDw8oY9gZ0Kiw36bZI
         U1Opq0q/RjakWVIFRZFskjV604atC7rFHmllaziKoy4eBzWtWP/wfPdjtTM+vrD1Qklr
         4LLga+TU5rNBwieKIoeGdJ1YDSaEImTOQ+Qh21VbkRnte0ZeDLNzUw/0BWNg2TsdpyE5
         Tg44WT4IkLYzT5+ctpOj4VQeUuPOREPS+VxwRysV4KGhjHSnVonmbTi7xZaUQ3Scwqvs
         +QNw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796825580; x=1797430380; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q+zekTQ16jFQXtyuWDEcL1a55ZfEfnDeu7MM9C5AfRM=;
        b=v7IxAl8JT+S4slxfzJz2DJgpkqOuhT0SxTf4axR9AJJP0WzpKnFMhOxAVmiLMt1lF/
         33gLCiX9gnpvkDscTdqe6svkeFzdYXdsMQfhneTSr6+Eg3Vs/yqg0RX+jtIfe4ynJGxY
         z4Qzc85Y+R8uvHYAmN49Y/VX0kPCv8H9PZd2y9Ch+qWRIjCE8CA5MYqG6BbizQrmz+S+
         /htY9FAEYHwGLf+KkU/cxrJ7y0fGGKETiUpmWGUPSIXtxWke4KNu7WNb9ffuNej3WoI/
         06sLqeIvJ4G6QEzwXH1L0AcPiKjzndwtnbs33rFv4yjtCr7GPpdawVVRk37SkV0jsPzR
         2b3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825580; x=1797430380;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Q+zekTQ16jFQXtyuWDEcL1a55ZfEfnDeu7MM9C5AfRM=;
        b=bBtTgFhtLeQqRBZ7vnrCQN0+6Eq7m5023DWJiWtcq9PHakusCx88BvSJAEE/LwIBMu
         X56ZRAJjQJVu9Kfu58WU+YMqUdmd/1kRBk54+jA/QXyitU43OqIhf+mRo2wkIXP3hA21
         NdFJ9Kf78orOkypRjDoN7WTgns82NcsZzUQYkFNlTE8i2YUxQ72yZ4DszrM5PlnpMWVL
         66AggxSVX+qX0WbEhGKclhw2k8K5EaHOp4eSy2Su5udyNNvAnExUFBgtySzZ1er1w6rx
         D5SCnYaOjZRl/G8KkeW7t2XlWk0Iu3iGTzYEIXWPH9I5s9Xk77HBjVFqRA1ycNbzz0BQ
         8NLw==
X-Forwarded-Encrypted: i=1; AL+hErF35wjMFLThQ63tfhIZGUzGEqM7PQCcNfubduFq9GE7NoRAHjvVFhXM3KFGw+1mgDp7NwFFGR5g9ncUg44=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHlv6mx9gaTytau941PJGJWML1lDGQoSNJ9fDDg6QnoldlktWu
	WX3aqd8UUpnf8uoHy52bLrSLweUOyyzFCGOmQt/mY897lADSgeb4Lw52TeLvNiwLHFISCaVB+M6
	C2of9MYuEac7ZjqCmFQKZzQOykhvCGWE16mSKcBlbZnua
X-Gm-Gg: AZFdTZcdpW+p/iNKtVHn+SGbheyRHzWbK5tpAiYW5bq9oNmnPvlrADtmwkipsyPtJVZ
	URFdkC8CvIlBNRPIZUHKsgPYv8tYEdRejoGXyogJwKr1jDoapWy8IGK5jpupUXh5y2m80+aZFF/
	taSiI+f8OQwWQhK7xzH9VL8dxhVCQRER39XjZtrh8TcOWnAfFKnbVxo7LyEIPPVAkazjV9OVPPz
	PY8D83bzZErc0khosnh8PibiD1Sn0J4lXnricNb3WouO8gFjFyKooyYLlylviwaGkWebLfrCVLp
	az6bBd+ccwQTzK8g/Q08QiTP5yndfP0Xk13Myw/57Iaih6IcdmqJDMdQwVBAxoYUiiVvM68Vlm4
	qem8wxXC5rryTJJEqU5tk32b+J8w4ujaCnFwHlzfyB8Xe4Fb9fOfG
X-Received: by 2002:a05:6512:6ca:b0:5bf:f5a3:9a1d with SMTP id
 2adb3069b0e04-5c3b4a208b3mr728743e87.7.1796825579297; Wed, 09 Dec 2026
 06:12:59 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 9 Dec 2026 06:12:58 -0800
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 9 Dec 2026 06:08:17 -0800
From: nishikinor@gmail.com
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 9 Dec 2026 06:12:58 -0800
X-Gm-Features: Aa3M54pXDTzOa1OrQwtkfBoxgfTDOCdsyNZHicBuEN4Od5HTWLC9sxlvkHhXTBg
Message-ID: <CAAX1dv7Rsn0rQCb636rBr3qM5EVvnzbL2k4a8cWEuy74-PJhVw@mail.gmail.com>
Subject: [PATCH v2] KVM: x86: Skip kvm_mmu_new_pgd() in kvm_set_cr3() under
 nested TDP
To: seanjc@google.com, pbonzini@redhat.com
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Zhuoqian Lyu <nishikinor@gmail.com>

Skip kvm_mmu_new_pgd() in kvm_set_cr3() when mmu_is_nested(vcpu) is
true, and instead request KVM_REQ_LOAD_MMU_PGD so svm_load_mmu_pgd() /
vmx_load_mmu_pgd() still load the updated vcpu->arch.cr3 into hardware
without touching guest_mmu.root.  Shadow-on-shadow nested paging (when
L1 does not enable nested TDP) uses root_mmu (mmu_is_nested(vcpu) ==
false) and continues to invoke kvm_mmu_new_pgd() as before.

When an L2 guest runs with nested TDP (Nested NPT or Nested EPT),
vcpu->arch.mmu points to vcpu->arch.guest_mmu (mmu_is_nested(vcpu) is
true), whose root.pgd and prev_roots[].pgd cache L1's nested_cr3 or
EPTP rather than L2's stage-1 CR3.  While nested_svm_load_cr3() and
nested_vmx_load_cr3() skip kvm_mmu_new_pgd() when nested TDP is
enabled, kvm_set_cr3() calls kvm_mmu_new_pgd(vcpu, cr3) unconditionally
whenever CR3 changes.

If L2 triggers kvm_set_cr3() while nested TDP is active, L2's CR3 value
is passed to fast_pgd_switch() on vcpu->arch.guest_mmu.  On a cache
miss this unnecessarily evicts and reloads guest_mmu.root; on a match
in guest_mmu.prev_roots[], KVM can switch guest_mmu.root.hpa to a
different cached Shadow NPT/EPT root and subsequently link shadow pages
against a mismatched root on nested TDP faults.

The issue was identified using an AI-assisted static audit (Google
Antigravity / Gemini) focused on state transitions and invariant
violations, and manually verified against the kernel source.

Fixes: 50c28f21d045 ("kvm: x86: Use fast CR3 switch for nested VMX")
Cc: stable@vger.kernel.org
Signed-off-by: Zhuoqian Lyu <nishikinor@gmail.com>
---
Changes since v1:
- Request KVM_REQ_LOAD_MMU_PGD when mmu_is_nested(vcpu) is true so
  svm_load_mmu_pgd() / vmx_load_mmu_pgd() still load the updated
  vcpu->arch.cr3 into vmcb->save.cr3 / vmcs.GUEST_CR3 for non-PAE L2
  CR3 updates (caught by Sashiko AI review).
- Add in-body From: header matching Signed-off-by:.
- Move tool-assistance disclosure into the commit changelog per
  Documentation/process/generated-content.rst, lead the changelog with
  the actual change per Documentation/process/maintainer-kvm-x86.rst,
  and keep the public description focused on the bug and fix per
  Documentation/process/security-bugs.rst.
- v1: https://lore.kernel.org/kvm/CAAX1dv7OV0uKf1QkOveTaa1Ozf-QgEPKZJWPtsvg4T5X+rh1dg@mail.gmail.com/

Notes:
- Build & style verification: v2 built cleanly with W=1 and
  CONFIG_KVM_WERROR=y (CONFIG_KVM_AMD=m, CONFIG_KVM_INTEL=m,
  CONFIG_KVM_SMM=y, CONFIG_KVM_XEN=y, CONFIG_KVM_PROVE_MMU=y) on Linux
  7.4.0-rc6+ (b83b037f934e), passed checkpatch.pl --strict, and passed
  git apply --check on both mainline and kvm-x86/next.
- Runtime verification on Linux 7.4.0-rc6+ (b83b037f934e, AMD SVM under
  WSL2/Hyper-V with kvm_amd nested=1 npt=1, CONFIG_KVM_PROVE_MMU=y;
  Intel VMX hardware was not available):
  * KVM selftests: all 12 tested upstream nested SVM/TDP selftests
    passed (svm_nested_soft_inject_test, svm_nested_efer_test,
    svm_nested_shutdown_test, svm_vmcall_test, svm_int_ctl_test,
    svm_nested_pat_test [L1 nested NPT enabled & disabled],
    nested_tdp_fault_test, nested_invalid_cr3_test,
    nested_dirty_log_test [L1 nested TDP enabled & disabled],
    nested_exceptions_test, nested_vmsave_vmload_test, and
    nested_emulation_test).
  * kvm-unit-tests: svm_npt (138 tests, 3 skipped), svm_pause_filter,
    access, emulator, realmode, eventinj, idt_test, pcid-enabled,
    sieve, rmap_chain, vmexit_cr0_wp, and vmexit_cr4_pge all passed
    (access and realmode also passed with kvm_amd npt=0).  Full
    functional svm (416 tests) and svm_no_npt (403 tests) runs
    (excluding the 3 latency benchmarks that time out under nested
    Hyper-V), svm_unsupported_instruction_intercept_test, pcid-disabled,
    and emulator (with kvm_amd npt=0) produced identical results to
    unpatched 7.4.0-rc6+ (only pre-existing Hyper-V nested
    LBR/INVPCID/virq/smsw failures, zero regressions and no kernel or
    KVM_PROVE_MMU warnings in dmesg).
  * Targeted single-L2 emulated non-PAE CR3 write check under L1 nested
    NPT (observed with ftrace):
    - Unpatched: kvm_set_cr3() triggered kvm_mmu_new_pgd() followed by
      an unnecessary MMU root eviction and reload.
    - v1: kvm_mmu_new_pgd() was skipped, but svm_load_mmu_pgd() was not
      invoked prior to VMRUN and the L2 CR3 update was dropped (FAIL).
    - v2: kvm_mmu_new_pgd() and the unnecessary MMU root reload were
      avoided, while KVM_REQ_LOAD_MMU_PGD triggered svm_load_mmu_pgd()
      and loaded the updated CR3 into hardware (PASS).
  * The potential Shadow NPT corruption was identified through source
    inspection but has not been reproduced at runtime.  The targeted
    test confirms the unnecessary MMU root reload and validates the
    fix on AMD SVM.

 arch/x86/kvm/regs.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kvm/regs.c b/arch/x86/kvm/regs.c
index 3621f1a47..ee46b16fc 100644
--- a/arch/x86/kvm/regs.c
+++ b/arch/x86/kvm/regs.c
@@ -336,8 +336,12 @@ int kvm_set_cr3(struct kvm_vcpu *vcpu, unsigned long cr3)
 	if (is_pae_paging(vcpu) && !load_pdptrs(vcpu, cr3))
 		return 1;

-	if (cr3 != kvm_read_cr3(vcpu))
-		kvm_mmu_new_pgd(vcpu, cr3);
+	if (cr3 != kvm_read_cr3(vcpu)) {
+		if (!mmu_is_nested(vcpu))
+			kvm_mmu_new_pgd(vcpu, cr3);
+		else
+			kvm_make_request(KVM_REQ_LOAD_MMU_PGD, vcpu);
+	}

 	vcpu->arch.cr3 = cr3;
 	kvm_register_mark_dirty(vcpu, VCPU_REG_CR3);

base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
-- 
2.43.0
