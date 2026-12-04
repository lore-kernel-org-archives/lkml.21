Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374109;
	b=Lvce5N/Wiw6kBVjP7Gz84Q6LFxSw3SoT0KlB62PuskpEpBJNuWsvde7tXg13bBrv/WVZ
	 J1hoCKy57OdQDDBbrRnFDnup+fswsBmxtxobcaSz/T5rUNsXzMorkGvP0f9LQsPK/+0/y
	 wXyLjPCEZtIXwBcmMAdLL02H/O/RmL/S8W7hwYoAAnNiBJc5YoDkdy4iETGparfSIlCsN
	 KW87tSbo27wQIQAKsoTXWKxtITJaHHgs0tZpZRVQjzw6bad0Uz9xAVf6tZaR3fsBDkpT1
	 LXowOxdZwCHBzAwLj2AJ0iIrt+0jrv6adX1Vzc54NRuSXVfTxXHVxVFoLH503Ta12hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=jsSYgT8A1+R0yRXM/Xa2wY5JSG9WjFCm8ok8ZCO+nBM=;
	b=lFU10Th8T6WTcsf80bI64ocvOMPCV38vEB/Jo186mlCCdRA6Wlmz0azNjcH+SX3kz+pZ
	 qybWxC8oM2e3Jfx7GQFOvXjWmYpxAd1XeSUtN/fGxmfSocp/ClkhnfoDktZ/YHYgvGAeB
	 MxSSUU37E7FT7uOiPwlh3Zx/gvF942KGq1oImR+SJWs3HULHO6vW9ohMJDEfFW4WbvwvD
	 MiNGgY6ratEpl10NZoK6JXRhjpgrB8X1gGD7sIQr3Bx1YBN9Kz6bTRFjIfBHotXOt/XiK
	 eKPUInn5DFFQoHetEHP/Zuo0trKP9BCvX5rJyQVnUN1wcEdqv3J45hy0WznHFj6/TYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b="MnS/+5p6";
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63195606A69A
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 08:48:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63195606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=MnS/+5p6
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-491846221ffso563972f8f.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 00:48:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796374106; x=1796978906; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jsSYgT8A1+R0yRXM/Xa2wY5JSG9WjFCm8ok8ZCO+nBM=;
        b=MnS/+5p6eVHgTLvOsuYSS29DEVKeXqLo1uqCM4Hc1UZUwgqum0uUAfmJgWhczbUSaL
         +tYQx7060VpIEn6VHoPlhkgi+rFLsEuUelAyn9jfYwXDJXYcZgjTrmkGVGOBmr1XPRC4
         As0Eq9+8uw3RGpRM5gsFgjPrb8c/OYXh7OLue4+UQGNA+2cpfpkHn3DaOx1lt6ovZaQB
         yqQ3GPho7QRi7AuKzYkOZKLOGt6Qg9cOKj5L7yKe2yMz5CClR9d+1qz3JYfzk0FIPNou
         WB3yske5EY/guYy6OczxxUJjvVzEcBLSs1VCVVYFIgnqSYPQEyV/Yxt8mD6ZTuGrgDvN
         ckcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374106; x=1796978906;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jsSYgT8A1+R0yRXM/Xa2wY5JSG9WjFCm8ok8ZCO+nBM=;
        b=Exwn3zVZ881DSC+b+88z9ORWiQFeFdW+tvrvqUCvubH1Q26Sckhwq4zdBjA6UyGvdz
         2XZ4VeRkpNSZ4XyWIOT5xhczCYSREyLhrP0xck/muXaASLszwusRisDxqUwiVm7fmsl8
         vrJX4XOORkuWC6weuBO20A1Q4RA/t5VPL7nMlpPMcg+0iMtTr0BB7PJdjIDA/SE6Hyxz
         ehOjMYCvipDGP81anz1ldjDTqCraqhGSViWal+zLRMY3JSuC7IVrl6vzWpY4rAVSuorK
         VlF5cdTQ2KQ5mCXlharWHGc28qcWintAeKwn3imGBCNHdAY82XlFUDDDxL+ziCTG2wxf
         +1IA==
X-Forwarded-Encrypted: i=1; AL+hErGcMGudIH0Jg7VE8FSqNulb2shddh07CMUeYA+tyvHmT/CxWfdZblyLLWVlOKiDedaaeke9Di6wAMdWuyc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+vp8W8utbRZJ51t2o/bND62ilj2lkTqIp2erbpF7RAghQjfBy6
	aqxE+dpmFw24zaDYsFqrPsPutmxYWdiQptWeJ9T7doeqa4iTcauYxOwISP4idY39SFs=
X-Gm-Gg: AZFdTZchcWNNrcpnVOBJzYeJlfNurOAsiyrm2gyldpzXK40B3DVWhGPktEUC/M46EU2
	m9B2yCC64LJGSwmv1UtqfDCB7kBwroGv4t6TjUK8Z4QFSzNkGPYE9zhi/gzJ/Wfs8yveGYB/nOC
	5jYjdgDhMcteOy0U9oaDU8pX52bFNuuQ0d9zI1XSpjIK/tbTzqZzwyBabuVhcIw/76+pWSlLdfT
	h1Se0x5jg7fDyvE8XAW0I3qDy+pZr6akKRAc4kSs5yip9oZQxkwdUnJTajp77nt2GCm36tycfYz
	u9RRmqaTWKPpU/xB+Q8yMq2ibx/qNaBfgNhCcrXwCb7LissT5ZIMelzMzcohH3CPeuzsumMdrdi
	8KUD/bmfT3jgDOM8dgP9C8OBe9DwE70oWhsNDaL/wmD3QB4F+XezILmNe1f58qEDUFQo/Focwzp
	OsxVXbcpPajcqJZxk1awUWvhJ4oeiAPaieDDiJyjs7/6S4SnCPLK7/yf8tM/d+LXLM4OAjgfbxU
	RFfXB/nKGMOCndncf+B3dgVaThgoGyvBDcAeYyBLMdF/+y6sy6NoZGzE7WTnEQ5QDnfQdW49MZx
	BUXVgV4FzWnH8AVLiMc=
X-Received: by 2002:a05:6000:4312:b0:48d:ba3b:af36 with SMTP id ffacd0b85a97d-4d1eb4f8c10mr2570871f8f.37.1796374106526;
        Fri, 04 Dec 2026 00:48:26 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm3826655f8f.34.2026.12.04.00.48.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:48:26 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 04 Dec 2026 11:48:08 +0300
Subject: [PATCH v4 4/9] KVM: arm64: Discard a pending SError when resetting
 a vcpu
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-double_exception_v4-v4-4-523921511673@pereq.eu>
References: <20261204-double_exception_v4-v4-0-523921511673@pereq.eu>
In-Reply-To: <20261204-double_exception_v4-v4-0-523921511673@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Marcelo Tosatti <mtosatti@redhat.com>, 
 Rusty Russell <rusty@rustcorp.com.au>, James Morse <james.morse@arm.com>, 
 Eric Auger <eric.auger@redhat.com>, Sebastian Ott <sebott@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Dan Carpenter <dan@pereq.eu>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0

Resetting a vcpu with the KVM_ARM_VCPU_INIT ioctl keeps a pending
SError.  We used to rely on vcpu_reset_hcr() to clear the SError but
commit f1ff3fc5209a ("KVM: arm64: unify code to prepare traps") changed
it to only reset HCR_EL2 before the vcpu's very first KVM_RUN.

If we reboot a guest while there is a pending SError then KVM delivers
it to the freshly booted guest.

Clear HCR_EL2.VSE in kvm_reset_vcpu().

Fixes: f1ff3fc5209a ("KVM: arm64: unify code to prepare traps")
Cc: stable@vger.kernel.org
Reviewed-by: Steffen Eiden <seiden@linux.ibm.com>
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v4: no change
v3: no change
v2: new patch
---
 arch/arm64/kvm/reset.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/kvm/reset.c b/arch/arm64/kvm/reset.c
index 26081d273408..4b1917b48edc 100644
--- a/arch/arm64/kvm/reset.c
+++ b/arch/arm64/kvm/reset.c
@@ -204,6 +204,9 @@ void kvm_reset_vcpu(struct kvm_vcpu *vcpu)
 	/* Reset system registers */
 	kvm_reset_sys_regs(vcpu);
 
+	/* Discard a pending SError */
+	vcpu->arch.hcr_el2 &= ~HCR_EL2_VSE;
+
 	/*
 	 * Additional reset state handling that PSCI may have imposed on us.
 	 * Must be done after all the sys_reg reset.

-- 
2.53.0

