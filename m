Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374104;
	b=eWVyJST4Hmv505EoZWgU6W/39xlj1SpYS/bZYVYtTCqs0EfKC+ItYH2kqV0gD5tLaBgt
	 5TpBwlfFpE91kb6HOeREyZQ9AE96OXzMm8DdCnyYiq/5fdVcP52+T8y01diXrXqE6nxlJ
	 v3Gq9VH37yQiXUV/beADLNmQ9mcbgocBw+bxXwThaAEIj77mn1kszfSmE8TYRhIWlvTda
	 lhm55xk60BYpgEHAXmgHa+ctYYt2jMAlzWZu3bqYEdICrevThmFJXWIa9ngWFpMNTBeAq
	 pFs1lYb0gA+4LqLztQlyuSTkJotmX9jN6VdL7gn6fuCHytpi1k4PCyxNInNgoY/D4IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=fa68+9z0FXsZwd7X17lgZ6l6h7ds/0CDZkPrXWHcsAc=;
	b=uHbecLyGDkWyeMvei6I61cf/jvawYpOgUEVv3488ApTxcUJ93gYg+UW8aTroBc1t0scr
	 5Ot7Ubmg3bEOoMNSX/RhJjpg+mrrZ4R2++47AaExwzpaALKwWh7qAmrMl5lsriyGgS1mx
	 Embc1uF4eBTaTWcctSEfzPFHTQez9vHK6rpOjRqPO5k8PZl8l0nCmzNRQvUSx5/3Yqoo6
	 YSEIm7+kQ8DZwMKLvWFFLhQfgLE7tbSoIw95R+YD1ceFXS3aHHPQwVNepzvdz6N01X22r
	 frMKFr6vd2Myzemv7rNS+pNsgCpDRN7rZxGseEhhywMfyYa5opwaxM6iihzIhsPb7TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=MBjua2Tb;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8074606A687
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 08:48:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8074606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=MBjua2Tb
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a9be758734so573434f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 00:48:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796374101; x=1796978901; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fa68+9z0FXsZwd7X17lgZ6l6h7ds/0CDZkPrXWHcsAc=;
        b=MBjua2TbZ0HpLFIHMfUQOVMFqu6yoSZ37C6RiAz0kzd0THwID9rXJs9mcsnsJuq/1E
         +olh4/F7KHE57667NqaEZK2Yadsyfe87AFP1py7e/uuIpzJyHXV9+4LTOYoArLWoHapS
         /YSyyInWJZ2prYgmu0OJkGyUPscQWxdMo0xgNsWabfbZFMoSR20h+qWSBj9qMF+rUyx2
         DwNwgRPztW5ilSGMhYxzGm+r2V9p8SXITiz46L0dDLpcKk1UJdpU9oRT+5JOJtSMGCrB
         MczhZ5nfdR77leUy8odkwKbUzI7vxdizaI3qjbFYjgxp9026G+PElT8YeiZCF6lIg4GR
         GkJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374101; x=1796978901;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fa68+9z0FXsZwd7X17lgZ6l6h7ds/0CDZkPrXWHcsAc=;
        b=eI56UVa+6xvLalNWSpeOBKJ5kO5Kf4mtpGCe5vglaU8FFyhLsjBGNfmQ97QE/vs3BI
         HTfDVk2oI509GwyXqDmClMbVDCPdRRwRezE0xOniqU6Z5e4YqzEZh3cfiMbyVZmU3t0G
         M3hrkA0IkAOXvNdrkKozJbH6yx9A7hjkLjoptdG97xo/kfciupi1R/xjJauTleaUSirk
         ZNF1x2Qodnja5rWYnTnMB83A+4lzDUBFFpTHHxQbAvORqjHWTzczoJ4Ovw1vV5vLb3gj
         jRmWu2srkzLa8h7tT9/eg1MomNgLOPFwPXHU+rwy4n92kHta4NlgKoKAR46Um7XVa6Ly
         xVSw==
X-Forwarded-Encrypted: i=1; AL+hErH5joWgQEtZ+ODQebjuLzaAijnCJmkdnop/lfKrAsnTvKDrtnNcoQXWsL18KNBW7i73fzEXiE8dBBWfYn4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8x+TGw0IJWyMCB5Y5DOCVeRXUxauZAklK6J1OtJgcadSaVp6A8
	L85MIlCU7GMJPOFnMxipEJdPg9Wc3YmRcFKg5t3swl8jTOSoMKmaRbPaahXbES91JfY=
X-Gm-Gg: AZFdTZeon2gDMX7bO5xc0n5uYj7IRbEYpCluI3gtddCY3ukHibDw9ogXopVBUKkX47y
	W+arrpr9KIKjKxXFK7HgB5el2PegOBtNeilF0/bdHFR9QQ+vRPTgsDjFHaNsSFnjWIw8pMaNLQg
	CgE1BgiOOoUJdUu3Pv0R69G6L2y5uc+GTOAmK8XyCAm3h1Uv283uKYmJzDRX6b5mHPUr7uHxLvC
	xRxYPcpulCrwnExvdwg/kOOOu8Y8jQ93zg9P2VlwOrybI7YfyhigSwXqKuP0dj8+egFwcmK1dLO
	yQyXmjvyvFC4G6quw7HxG531TzAWoq+uBdm8m0cwp2r07TVMpSRrt8DvzhSUMhYFi4oa+InbMgd
	Pi2LuH5VppHB2fqEAny+OfnwCohQLLy9ezMigEA2+9rPhRl+0jyXIl/c81/UFCDF52QuTrIbmok
	jW5BrA9IlAivXe2mIrZD35hRzLux82yMc2PDbo/K68c+hmWhtAS2q6nAjEnZUsjkUXfMjg5gXwF
	Ldh440tDJQ3LZqvVCWNt/l1vkFUAwwi3cNceN3zhljxr1XoBtLdTeWmS90FKIB+qON4sGQPPYpj
	OuD5zL93CqIcBP7ZM3c=
X-Received: by 2002:a5d:64c5:0:b0:4d0:ceb6:cbc1 with SMTP id ffacd0b85a97d-4d1e8dbce3amr2827944f8f.14.1796374100816;
        Fri, 04 Dec 2026 00:48:20 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302edc3sm3923941f8f.32.2026.12.04.00.48.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:48:20 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 04 Dec 2026 11:48:06 +0300
Subject: [PATCH v4 2/9] KVM: arm64: Drop an incomplete MMIO access when
 resetting a vcpu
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
Message-Id: <20261204-double_exception_v4-v4-2-523921511673@pereq.eu>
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

When a vcpu exits to userspace for an MMIO access, the next KVM_RUN
completes it.  So for a read, the next run increments the PC counter
and copies data from userspace to the destination vcpu register.

A reset should cancel the MMIO read/write access.  Otherwise the next
run will copy memory from userspace to the vcpu and increment the PC
which skips the first instruction.

Clear vcpu->mmio_needed in kvm_reset_vcpu().

Fixes: 45e96ea6b369 ("KVM: ARM: Handle I/O aborts")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v4: no change
v3: no change
v2: new patch
---
 arch/arm64/kvm/reset.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/kvm/reset.c b/arch/arm64/kvm/reset.c
index 10eb7249aa9e..26081d273408 100644
--- a/arch/arm64/kvm/reset.c
+++ b/arch/arm64/kvm/reset.c
@@ -199,6 +199,7 @@ void kvm_reset_vcpu(struct kvm_vcpu *vcpu)
 
 	/* Reset core registers */
 	kvm_reset_vcpu_core(vcpu);
+	vcpu->mmio_needed = false;
 
 	/* Reset system registers */
 	kvm_reset_sys_regs(vcpu);

-- 
2.53.0

