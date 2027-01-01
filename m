Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798835419;
	b=PymG3nsaw5SpUOfP+qTK9puSJyuPI7eGBtfyFcKNzsvRHJPdXfNqLC1eGJVpg9dBY0Se
	 v8JU6u4uLNamwxE6WxF/6OfP/NRFYJU3vTuCR+t9nkt5fTiLpH+NVx4Q6ksMWMyWYZ6/A
	 09V1/BF+6Vjw5JQjB7IA3OWsHv0kBYwbDGzdeDXLOAnRq4NMezjM15uJROZprUWRH7ri0
	 nqdSQxmLopajQM1U8nbzwI04Yk1Uw7awoHdSH5Htc2zekTap1w52B03ETolK8SYXe7RGp
	 6WvL/ZvuH9HLuJoM3Gu+poUd+Cv7Hzx5s5+p/Q2qb7p6bVQ/Z6O4FMcFBLEECmJJhiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798835419;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=C/y3gMkipZknCp2r4lJdmE20obXRd0AHVyMwGtK+B4g=;
	b=ppNkL/jbqMKa51hmi6nRyPIHLNvHBgok6te40Q5Ah+OSf8iUCzMRdMukfhQD8Xa8B6r8
	 HpOzXFkY+H+PfoUZ3tS8blOTOAz1zlt+jg6eoBdbHZd3A8uGwCkM4CpToryfl3kuSt9Wn
	 FOWwNT2ix6J5lSEC0h+Ex3WaLkboypUh67XjV+2uWy7AkjscExsBkoF3BRHY/FOQH1XAA
	 hhDl2Jy/SOj99HK3MQYx2jn6M5ceXpx1cm/xNeUKCqnXu+GzKTiO6elmYTEobDXQ6i/cc
	 TEmcJLC5dKcTChEiOLMOoj3s2qSXfods+BdhfzUYVXzpOj+OeBMOXE0R2lUGK9n4wOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=reusswig.codes;
	spf=pass smtp.mailfrom=reusswig.codes;
	dkim=pass header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=Qvhf62iC;
	arc=none smtp.remote-ip=185.70.43.172
Received: from mail-43172.protonmail.ch (mail-43172.protonmail.ch [185.70.43.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36848606A68C;
	Fri,  1 Jan 2027 20:30:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36848606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=Qvhf62iC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=reusswig.codes;
	s=protonmail3; t=1798835417; x=1799094617;
	bh=C/y3gMkipZknCp2r4lJdmE20obXRd0AHVyMwGtK+B4g=;
	h=From:Date:Subject:Message-Id:References:In-Reply-To:To:Cc:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=Qvhf62iCooMVwFRkyRBYHQPjsK1CLFJXBRloCbHBGGSRlNLb82pETymRWshYc+TTt
	 qh/5fwswyY+MqIim+5xJ6oFOTnSp7JVi4tVC9GU8TiMaSZb5lEdaMyvVYMJTPN1EUM
	 MVN0d/8NTFD2lPekLmTcgb3ACm9pgidkTBVDhS3vQNoqwQ1FE9a96+FOSW1kcY48uV
	 Z/aCAcJ/F2T72H3ReXp3cSZ5ZbGO0XFCk67n+7L9ZrM0lE/Vxrc9q5tvz+Hs7LfEvs
	 SkpDycC/ks5cTbi4nYUJ170KhZgnp6huclY8MTnVQDAxcQZ37XkAftFRqBQRiKEDFl
	 10ipwAFqRqMKg==
X-Pm-Submission-Id: 4k1Fmk3yMNz1DDKv
From: =?utf-8?q?Dennis_Reu=C3=9Fwig?= <dennis@reusswig.codes>
Date: Fri, 01 Jan 2027 21:29:07 +0100
Subject: [PATCH v3 08/12] KVM: nVMX: Advertise supervisor shadow-stack
 control for nested EPT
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
Message-Id: <20270101-nested-sss-v3-8-ec62e7267cd1@reusswig.codes>
References: <20270101-nested-sss-v3-0-ec62e7267cd1@reusswig.codes>
In-Reply-To: <20270101-nested-sss-v3-0-ec62e7267cd1@reusswig.codes>
To: Sean Christopherson <seanjc@google.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Gleixner <tglx@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
 "H. Peter Anvin" <hpa@zytor.com>, Jon Kohler <jon@nutanix.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Chao Gao <chao.gao@intel.com>, Maxim Levitsky <mlevitsk@redhat.com>, 
 Vitaly Kuznetsov <vkuznets@redhat.com>, 
 Panayotis Katsaloulis <panayotis@panayotis.com>, 
 Nathan Sawyer <nathan@nathan2.com>, 
 =?utf-8?q?Dennis_Reu=C3=9Fwig?= <dennis@reusswig.codes>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3245; i=dennis@reusswig.codes;
 h=from:subject:message-id; bh=xWeFmliMO7F/s15vwf6unx0s6LxiyMwgRv7B33gz8BU=;
 b=owEBbQKS/ZANAwAIAWBucoRlTGuCAcsmYgBrOAy4FekzXWbQDOisdR7XC8a6ov5yyxbDrROj3
 3ZypAy1JGuJAjMEAAEIAB0WIQS59eJ1vy/tsv/LkIBgbnKEZUxrggUCazgMuAAKCRBgbnKEZUxr
 gsQ2D/9RxIH1tdIEct6F+Di2uVe+4WTqQa10K+7RvUR0617vHtHxhagl+/QKHU4lVPyMOMrrUmn
 ZztWC1L9GUs/Ql7h14gwxCEGqiatKacJJL7fKSVjLT1rNyv/dWzmFb07xz6RWnFO6Mzti4QI/DB
 yubiiLA2K/nvW+Catuajgr5JtkEjUydwqutTPdRC8mzex6WLbDodfQ2Ruz+sablm5oEw/x6xm72
 hj8on+g3NjCTSCjgUfWCy1b10R12Ec8A36MmF3Bfx/MBbTeBmHZ+hf0Ux7iMwmQIoj8tJuvSskj
 4k0xPsgqJ33mf3o2cYJU6/PR54fjKUjNycO9IbGc/z9Mihn8c1OxUd2WhNcEnCm8AKOF+N2ixAR
 ionzd8qAxKOHdhkbH8EJCqXrELs4ZUcaNH8rqQlCMD5l+Wnxrr+9CSMfuwOkf5dV4NDzTWocAJe
 1bMVN5WCg8S0KaPOi7HwHIi3X7fMc+rrXjGA8O5p/nlEboj36UvBrlnGNcK89YrDDS80CDbu4BZ
 qL18GZgfJBEJxj7xOMrxwTr4vKmFZs9LBsLn/UJUTaqm2WB8zaxeLE+NK6CqvMnI72h8ZaBVi24
 dPGdg+xcsKPF7HTSvu0JS3thyWIW2ymAsj4c5MmGvmVTHur8qMsY+/Pzt+LKyJ48vXIdH3izPka
 sWXQoPJxt9OYG1g==
X-Developer-Key: i=dennis@reusswig.codes; a=openpgp;
 fpr=D8E955E3BCD7A0A0DEDE55D1B92D668A3A02E8CA

Since commit 606ddbfb4c02 ("KVM: nVMX: advertise MBEC to nested
guests"), Windows Hyper-V is offered MBEC and then enables CET for its
guests.  It requires supervisor shadow-stack control for EPT
(IA32_VMX_EPT_VPID_CAP bit 23), which KVM never advertised, and Windows
with virtualization-based security stops booting (Automatic Repair).

Advertise the capability if the CPU supports it, KVM supports shadow
stacks and advanced VM-exit information is offered, which is needed to
tell supervisor from user shadow-stack accesses.  Accept EPTP bit 7 in
nested_vmx_check_eptp() only if the capability is offered; bits 11:8
stay reserved.

The VMM must also expose bit 23 to L1; QEMU names it separately.

Fixes: 606ddbfb4c02 ("KVM: nVMX: advertise MBEC to nested guests")
Reported-by: Panayotis Katsaloulis <panayotis@panayotis.com>
Closes: https://lore.kernel.org/kvm/58dcd595e3187d335e103a042d196cb7@panayotis.com/
Tested-by: Panayotis Katsaloulis <panayotis@panayotis.com>
Signed-off-by: Dennis Reußwig <dennis@reusswig.codes>
---
 arch/x86/include/asm/vmx.h |  1 +
 arch/x86/kvm/vmx/nested.c  | 20 ++++++++++++++++++--
 2 files changed, 19 insertions(+), 2 deletions(-)

diff --git a/arch/x86/include/asm/vmx.h b/arch/x86/include/asm/vmx.h
index df6feba112f7..22e890f35435 100644
--- a/arch/x86/include/asm/vmx.h
+++ b/arch/x86/include/asm/vmx.h
@@ -545,6 +545,7 @@ enum vmcs_field {
 #define VMX_EPT_INVEPT_BIT			(1ull << 20)
 #define VMX_EPT_AD_BIT				    (1ull << 21)
 #define VMX_EPT_ADVANCED_VMEXIT_INFO_BIT	(1ull << 22)
+#define VMX_EPT_SSS_BIT				(1ull << 23)
 #define VMX_EPT_EXTENT_CONTEXT_BIT		(1ull << 25)
 #define VMX_EPT_EXTENT_GLOBAL_BIT		(1ull << 26)
 
diff --git a/arch/x86/kvm/vmx/nested.c b/arch/x86/kvm/vmx/nested.c
index 1a3a30608ea9..492cc7ccdb4d 100644
--- a/arch/x86/kvm/vmx/nested.c
+++ b/arch/x86/kvm/vmx/nested.c
@@ -2901,7 +2901,12 @@ static bool nested_vmx_check_eptp(struct kvm_vcpu *vcpu, u64 new_eptp)
 	}
 
 	/* Reserved bits should not be set */
-	if (CC(!kvm_vcpu_is_legal_gpa(vcpu, new_eptp) || ((new_eptp >> 7) & 0x1f)))
+	if (CC(!kvm_vcpu_is_legal_gpa(vcpu, new_eptp) || ((new_eptp >> 8) & 0xf)))
+		return false;
+
+	/* Supervisor shadow-stack control, if set, should be supported */
+	if (CC((new_eptp & VMX_EPTP_SSS_BIT) &&
+	       !(vmx->nested.msrs.ept_caps & VMX_EPT_SSS_BIT)))
 		return false;
 
 	/* AD, if set, should be supported */
@@ -7222,9 +7227,20 @@ static void nested_vmx_setup_secondary_ctls(u32 ept_caps,
 			VMX_EPTP_WB_BIT |
 			VMX_EPT_INVEPT_BIT |
 			VMX_EPT_EXECUTE_ONLY_BIT |
-			VMX_EPT_ADVANCED_VMEXIT_INFO_BIT;
+			VMX_EPT_ADVANCED_VMEXIT_INFO_BIT |
+			VMX_EPT_SSS_BIT;
 
 		msrs->ept_caps &= ept_caps;
+
+		/*
+		 * Supervisor shadow-stack control needs shadow stacks for the
+		 * guest, and advanced VM-exit information to tell supervisor
+		 * from user shadow-stack accesses in EPT violations.
+		 */
+		if (!kvm_cpu_cap_has(X86_FEATURE_SHSTK) ||
+		    !(msrs->ept_caps & VMX_EPT_ADVANCED_VMEXIT_INFO_BIT))
+			msrs->ept_caps &= ~VMX_EPT_SSS_BIT;
+
 		msrs->ept_caps |= VMX_EPT_EXTENT_GLOBAL_BIT |
 			VMX_EPT_EXTENT_CONTEXT_BIT | VMX_EPT_2MB_PAGE_BIT |
 			VMX_EPT_1GB_PAGE_BIT;

-- 
2.53.0

