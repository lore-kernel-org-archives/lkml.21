Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796756785;
	b=aghx8+7aYtAt4xUIGt+w/gQI8fFZjyaRD0cqP/3oIs1bwPJ36JvliwchDFQ894HH0LUM
	 SI/V1xbUunI9Mj78dxLqipEGmjfngH71uFe1ZKsI6hGz3ARieOVrQbXf0t9B+gprnOVXa
	 pe0qtKyuW7Yc4JrwLCgH+aEQ2w8ceOpygZwQyhkPyZ9/lnSeW9GbJ48l0H/CKkOIPkZ3r
	 w5ILNDwbMZrtxK4Dw87R37Pmj2Ckra14uEke2+BY72Q72hL5FrkwG35ORJ3n5/Hg0Ttez
	 tMkkebGl4Hh/oQ4Xjbhu8PSV1p3M6CnhYZmd9uO/rAGeenAufCw+ja+LhPwAY3PDRzg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756785;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=rZ+OuVnj9/2S6dkarkO9LKiU0O3PZhf/GuPBvrjQP6k=;
	b=NLhyfgjnSwxwwtYyHByQABaoM7tOS5M4Zq/jxjs9DE+nTKD3DRuAeM5r1hXF5Ums/Nif
	 V6HCPqq+GQw+/00ST9LAlkaAp7Q7nDBTyEHYG6doeNLRiYIqOtB5nZZ/XJkYWISNKEYZP
	 8PPera6qIkEGRAiDg7tTBl+80YJZ0/rkCaP8IUInFN9PpMKyiqYoF0KqNhPrXHn5ICmZ1
	 BfkEhRV+x7Crrd2zTT6i925hHLd5+DESg8CW5NKp++9U2bfhwVBpOdrhfGydIFavSlVmI
	 uidObhdqSofEedODsImMMmprkqwCYy2tzSyhGoc+R1CRQG4YzBljA7sutYqqAhQcxTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cllR3GS3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6ACF60A2606
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 19:06:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6ACF60A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cllR3GS3
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso2243915a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:06:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796756783; cv=none;
        d=google.com; s=arc-20260327;
        b=nhJJkse2oR/V7hRog3+AFQX7laZWy/REzbc+2Ni8lA2fLd4B6mrJXSpCRuIzh/QnDN
         lPsL49XfP18+JUoQPByIOVrJcJtMDS9AcxkRq0UnMKK9BO09r0c4w2rWdvvhJW5P7m65
         WW1bUn3jgQbhslgrbNYKAxmijIJJTOZzhE52oei+4T9kIN1WZVGEisOyNkXK73f+oa3q
         p3UDiXiU5jj0JuuA7BCf5sbn2Rn62FbQOtO1/GATrTnxlHadO7gd4zmloP3eC3nIpdZj
         JwbkXwVRWvuaQ8wBoKxj5BxaMf04eWX5LHZ2PlKJL80bmV8eiwtuG/wwvhd5TcDPm6ru
         af0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=rZ+OuVnj9/2S6dkarkO9LKiU0O3PZhf/GuPBvrjQP6k=;
        fh=rgZouRiWeFH/xIVXUJbtSe4pfMfsjNGyTWawFBU9dIg=;
        b=F6mv99j0y2eDHKPygVeYCt1pweAQPeCzwHrZkOdvP2zhe82jvmzbpKqHpPKD0rB0g7
         7OK1A9MzySjGwjgkkQB/iQRL8qdVQuQUSPsSWBKvyjyKzvI0Dh6FjZ0kLSIOhS6KYaKN
         ts8+an/m8gD8v4PgXtrUV6oPwpTOxR/ZBAJWe4Uv4U4r4czH2BuWtWEn/0kAQD/OEAWI
         E0O/WWCGKB0REYMO1yWs0fT7QDCR48sEPjgMKLEaoTUitko3OVqOlsnpuu9ZOKfFe7x/
         +/0KFq7Em1s0oHzcqtYe03I6/12AT7dMCRWj+8O/NxYYQbSg/3zKX+4+62JQ+b9JzHzN
         PMlA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756783; x=1797361583; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rZ+OuVnj9/2S6dkarkO9LKiU0O3PZhf/GuPBvrjQP6k=;
        b=cllR3GS3e+O1Y36h2F7nmkbJDpHApvlE3Yaak/Xec0ouX3B2I+hCMQ/zXpC2Yq/dKS
         QdskOAV9R7UOjRU2G+NSfo7Oqq0GvZElHf6eYXCbOFFJaNji+rw9T0/q8Ujgdu6f063x
         mCDVN1fwY2uKS+rBIHDnudrlR4PglCsZ73P8pWmnVIL3qq0sCareQNuPQLmLpCrpUqwp
         CZwfKmvlPsvw36fzb6w3/2ju/AhG1/zyIrTmrA6arsDsaPxv/qS70rtnGprnJzI9dfdD
         6uTbOJg5iNH80dDTvtxI1P9ne1gEpPphu9dlDhxNTw28t7FxLQlOClrCCgI2tUnaZLnm
         kyBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756783; x=1797361583;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rZ+OuVnj9/2S6dkarkO9LKiU0O3PZhf/GuPBvrjQP6k=;
        b=h3JU2tmojzFR/SZt0yJs56NdeueWZ/QdsE4FIhhqMNrc0hSHKmGPYCm9ZP9q45fPWV
         8Cmq80s03rscjU/JTpGE7pINXGGV10fTOYN/jN6JjR40rwLHI9iTTtVjLzc52vojIgPY
         a7/uLnp19+YDwQ70INvn+rw7hIXKUcmyFbU9ZOseXbnjSp4PnFryiak5o1X/xNudHl9l
         iOgnK07TO6Mwai4j7LwacLQabwXId6ryICZX8/ceYhmUlK2iDr75ClUwmfAIDYe06n9g
         AqGuMtbRGR31as/NbxdGAwfbC5mbkcI4VkFkgqoc9hx4awGZQqUlJBSTm/MqzPoYNpjw
         aGIg==
X-Forwarded-Encrypted: i=1; AL+hErGRUGZ1mUrYmh7V2Q9agRgI3Hekb2sleTalxw6+29VOtlLHQBBybP7HfR3HE5VHcy/zllNi9fIujBJe3Ew=@vger.kernel.org
X-Gm-Message-State: AB4q+uEstarp4Pan5lE/NOZaLoY0F6wg1CvoE/VK5LmEI/cWPRrmldP8
	EHIFwXE+UQR2Qfb+pRPQx+m6sTgOmYg4SETp80vS/bv+Ver6DLkMqQq4lMJxTkxhUlJRIGEpWVV
	VbLfRuYDeU/uutwFqrHiRDIfUvUPl9Bo=
X-Gm-Gg: AZFdTZcpFHUHRx8vand275yGSCBfwEchEfzRF3R37mX7qrhm1eBYuBI9n0IpkfljllZ
	LNkYanbjAikRkfJUsXeFSzNhH0F4YaF8cRmNjDcQ3DMY1DfItJTeO10p1M39l0mDnr/Hy8vOpRq
	F3JyyHWY0YoZy0VnkcF5q9J4b4bdB5mO371pihklvhxxtdFeoSORbqtiDqmvOpDXz2Xd6gMAqFC
	hqd4pthtWnVVd9aPwWJ/j30IqKs//4qyRMzKF8+Nl6ytr0A1wxHGjWM3C5ihfn/KWqXrThGkk+z
	lncmmd1V1kHojzH+EommX5VQaHOX5NJA7yKYADmOfGmAA4AX0U1nwNOE4ah0BU9b2yVkxkU8aFM
	j+yYFMBwa0dF3Ce5bdKJJNvvlQd3zNa8n512SnsNsJeQP0e8phzhV
X-Received: by 2002:aa7:c609:0:b0:6bb:20b8:3c4d with SMTP id
 4fb4d7f45d1cf-6bd69d2c460mr1877727a12.5.1796756782656; Tue, 08 Dec 2026
 11:06:22 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 8 Dec 2026 11:06:21 -0800
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 8 Dec 2026 11:06:04 -0800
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
Date: Tue, 8 Dec 2026 11:06:21 -0800
X-Gm-Features: Aa3M54rMG3Umz7hnyy-dlXARQWP9G2zmoi6ek1qp5ZNNDLuiXHYUkqHgC5ytW7Q
Message-ID: <CAAX1dv7OV0uKf1QkOveTaa1Ozf-QgEPKZJWPtsvg4T5X+rh1dg@mail.gmail.com>
Subject: [PATCH] KVM: x86: Skip kvm_mmu_new_pgd() in kvm_set_cr3() under
 nested TDP
To: seanjc@google.com, pbonzini@redhat.com
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

When an L2 guest runs with nested TDP (Nested NPT or Nested EPT),
vcpu->arch.mmu points to vcpu->arch.guest_mmu (mmu_is_nested(vcpu) is
true), whose root.pgd and prev_roots[].pgd cache L1's nested_cr3 or
EPTP rather than L2's stage-1 CR3.

While nested_svm_load_cr3() and nested_vmx_load_cr3() properly skip
kvm_mmu_new_pgd() when nested TDP is enabled, kvm_set_cr3() calls
kvm_mmu_new_pgd(vcpu, cr3) unconditionally whenever CR3 changes.

If L2 triggers kvm_set_cr3() while nested TDP is active (e.g., via an
L0-emulated 32-bit task switch or CR3 write), L2's CR3 value is passed
as the lookup key to fast_pgd_switch() on vcpu->arch.guest_mmu.  A
match against guest_mmu.prev_roots[] switches guest_mmu.root.hpa (and
on VM-Enter, hardware nested_cr3 / EPTP) to a different cached Shadow
NPT/EPT root without reloading L1's actual nested_cr3 / EPTP.  In
addition to executing with the wrong stage-2 root, a subsequent NPF
walks L1's active NPT/EPT via kvm_mmu_get_guest_pgd() while linking
child shadow pages into the mismatched guest_mmu.root.hpa via
__link_shadow_page(), persistently corrupting that cached root.

Skip kvm_mmu_new_pgd() in kvm_set_cr3() when mmu_is_nested(vcpu) is
true.  Shadow-on-shadow nested paging (nested TDP disabled) uses
root_mmu (mmu_is_nested(vcpu) == false) and continues to invoke
kvm_mmu_new_pgd() as before.

Fixes: 50c28f21d045 ("kvm: x86: Use fast CR3 switch for nested VMX")
Cc: stable@vger.kernel.org
Signed-off-by: Zhuoqian Lyu <nishikinor@gmail.com>
---
Notes:
- Per Documentation/process/security-bugs.rst and
  Documentation/process/generated-content.rst, this issue was
  identified during an AI-assisted static code audit (Google
  Antigravity / Gemini) of arch/x86/kvm/ and manually verified
  line-by-line against the kernel source; therefore it is submitted
  publicly with the fix only and without an exploit or reproducer.
- No standalone reproducer was built.  The fix was compiled (zero
  warnings) and regression-tested on bare-metal AMD EPYC 7313P running
  Linux 7.4.0-rc6+ (36727e33dc6a7655d52370afb22696a0b418d70c) with
  kvm_amd nested=1 npt=1.  The following KVM selftests passed:
    svm_nested_soft_inject_test
    svm_nested_efer_test
    svm_nested_shutdown_test
    svm_vmcall_test
    nested_tdp_fault_test
    nested_invalid_cr3_test
    nested_dirty_log_test (Nested TDP disabled & enabled)

 arch/x86/kvm/regs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/kvm/regs.c b/arch/x86/kvm/regs.c
index 3621f1a47..a71d33ff0 100644
--- a/arch/x86/kvm/regs.c
+++ b/arch/x86/kvm/regs.c
@@ -336,7 +336,7 @@ int kvm_set_cr3(struct kvm_vcpu *vcpu, unsigned long cr3)
 	if (is_pae_paging(vcpu) && !load_pdptrs(vcpu, cr3))
 		return 1;

-	if (cr3 != kvm_read_cr3(vcpu))
+	if (cr3 != kvm_read_cr3(vcpu) && !mmu_is_nested(vcpu))
 		kvm_mmu_new_pgd(vcpu, cr3);

 	vcpu->arch.cr3 = cr3;

base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
-- 
2.43.0
