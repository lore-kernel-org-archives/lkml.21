Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374112;
	b=hPef7/BEMdHezzazMsv1KasIsWSQHtnAXiBFJBUk6waQal2Bn38sXu9/cOXK5XLKbu4E
	 rs8rjwpkq0i64S1d3DKVayyUUM6IM7VXzrbuBV5VhNOehDnCwULuITfivHuKhx/TfHEkz
	 SV4VYFIPqvhaPfKfEwu9t4vUuuNl+pi26btLneNDEj1C6pI0Aglu+VxhqxzKK2nB8Q2nT
	 L+AStbPLuSKPtTWWdoFkA+qy4nd7zRHTyY4Xl6FPiiN9bWEUFL8d84J8lP99zzX4Lw5k2
	 nl9cqhllDRf/14IxptOhd6RwP8JFtLwDbmpNMay8ok2S94Fwn4AGN/h78F3gZNuLSBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=zFAbSv4cznoPaem/O+hsty4xOKijYEkCsxbjv+BSZ9k=;
	b=UDMJ9zK9zWqrR5Bmh5szPDkiI5vxxYpLVFSlFXuyJ3IN3p/AFw/7yfV0tb5QJlPwcs4v
	 t3Hz5CkDYuI689AilJuhLTk2wqz2EzYg+VmGyFM3uNXMBO+NmIFqJf9CxaX4EfmV2i0Hn
	 wzHNdnIElj9Aj+HIdxd9QDecSP9jc1kY5UuW2eyIyiepAL1Awqz3RAXLkxtiL7n1BkHj7
	 BHRlyUwDDVepEkOvc8uC4ki0bUzgdxAeHXuvYY2P5i/AUPokpZbFxSOD70ZBTTGZl43nN
	 SSzgtGatiKOkc+MgUcN7gnzc9kF8l0fhyF/MRlTGofvqweBUAb977GT0g+78ILIx2Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=P4b5PzS1;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF266606A693
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 08:48:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF266606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=P4b5PzS1
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so4705415e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 00:48:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796374109; x=1796978909; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zFAbSv4cznoPaem/O+hsty4xOKijYEkCsxbjv+BSZ9k=;
        b=P4b5PzS1tB/wXC8wEqqdhXuJ46s5m1gGtfFsGJgF2eHcZamvzp/BXUUQPxmMNKWO2M
         tBLGxL1buRWZ/uHx72iIogWIP9aDfHjn84WZMvkcZO1ChHYmMWAo3+NkEyuu4Kv4fAhv
         NZzKrK8s3w8HQdHcqW7rMccUvSNsK/GtQF4Dm8JvlfB0Z6on+S89HGpA9ddZOh7LAfKg
         gUVUkMoOM9/9EmVJcmVsh13b6hd1/uh46T/OJY+Zs/yqhq4P/t8TftlfBXjsQYfSa3x6
         PfQBru+TaXB5FjJFEGglXlLs/Hvi8UjRyF2NOYecFNMNcaSIt8Gh+Ch7OHGuQPnlIycc
         R84g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374109; x=1796978909;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zFAbSv4cznoPaem/O+hsty4xOKijYEkCsxbjv+BSZ9k=;
        b=lkWdFlu+vVtNQvwk95/upHbbov3jw3Ki+clowcIVttKKcfBdad2idjkmIq0esUwmhP
         DYBuH3v3vMafqm0mhHmZzPHbEaY2djbr8QA6tRrzFSxv/4frXxI2CqxTpl0BfeVnKkkB
         dWHcvskudjRRIlHmKnhbrxC9OwVJ/baZFw/NMAs1sYIWo9uTx1vemFdu3Lm5EiaKN94S
         6z8hjIuZtd6RbS6Q3BbJLEr0DBTVzw7fzwQNPxCRuiu3goC5SHpaSXKwGTKGNxojFo8s
         rXVc0IBm6VzEldFq763gqsNqLN3nvTmE8XMP3fMnjDRxMrsLC5n6kdSw5axiEYHaX9hx
         DgZw==
X-Forwarded-Encrypted: i=1; AL+hErE0TmRTG3E00loqBrFWvjFK2j6h/kHqq4NRdPbB7PcHL0m+fLj1xPosvwoTMXR5grCvlMCxkrCe1G67teg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/AzLmu8kwkpplpG4oZyVuIgzv5liy4ao7J6VUfa5W+IirVozi8
	+eKNo6PT2CpmgOnMUA3Ic4zRlKH9VERcVL5dXbFEovv6UOkhYAAHpYq3/3Q+CCdE9EE=
X-Gm-Gg: AZFdTZc6a8YZAOzL+6T5LWdn3rPCxT2T4VLmsos3c/3NeJ+yEwxExZ9Aa3YI5P5+jrU
	1nABh9xgFMdv23abQEXVwXvY7Y0kX8ERWVwDFLByIOJb84Qox8Wqo8qiQhu3NY5rsooR0QnzKRr
	54Bn1CkJnzwLTUJhRj7/FY/m/gHNaR1ZAYdlJc7rku8DsRq6YMsRX/H4det7OnA4Gc0Qp4nmRlu
	rPXFUqcUjppO2ZGt7AG4mBXXD+aPgzH//e43w+JcAebgYn4Q6mEk57C9Lha4XIyH09Kk1jCOPZe
	Nkd1wydwxiHAF2/nlRqFmeqoL66znQW54y7bilhpCiK3PtNeRkc8Vp/9Jymxnf98+1jHnwwt9/0
	BPl1NHpTyFmYACZ1jB6pWNghAJnJa5Y+eE2oy57eTQaFCknI5YzvJIpXuM1usad+CHGBfW26lUB
	ykOiqy/rYemte64yR0l75TfTUVs3shHrdtKkMkUqvAbJoOtygOuU+15mGEdH4k7ZvN9p6eNFJzA
	1lZ1GlgtXP/XztslHC8XvLqhrBCsNgJb1TyqADVcY2frTaaL9foHx/V+O/K9nYCUZc/bPfiRF5i
	IFmRdTejA6+UjntdKUkCOJPbO531gTUGWrpIblRm
X-Received: by 2002:a05:600c:6291:b0:4bb:abcd:4233 with SMTP id 5b1f17b1804b1-4bbeb8bb713mr22940815e9.19.1796374109328;
        Fri, 04 Dec 2026 00:48:29 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00890f4sm143303625e9.8.2026.12.04.00.48.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:48:28 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 04 Dec 2026 11:48:09 +0300
Subject: [PATCH v4 5/9] KVM: arm64: nv: Discard nested SError in
 kvm_reset_vcpu()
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
Message-Id: <20261204-double_exception_v4-v4-5-523921511673@pereq.eu>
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

Vanilla KVM stores a pending SError in ->hcr_el2 but nested KVM stores
it in the NESTED_SERROR_PENDING flag.  Clear the flag for nested
SErrors when we reset the vcpu.

Fixes: 77ee70a07357 ("KVM: arm64: nv: Honor SError exception routing / masking")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v4: no change
v3: no change
v2: New patch.  I split it up like this to make backporting easier.
---
 arch/arm64/kvm/reset.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/kvm/reset.c b/arch/arm64/kvm/reset.c
index 4b1917b48edc..1899d927164c 100644
--- a/arch/arm64/kvm/reset.c
+++ b/arch/arm64/kvm/reset.c
@@ -206,6 +206,7 @@ void kvm_reset_vcpu(struct kvm_vcpu *vcpu)
 
 	/* Discard a pending SError */
 	vcpu->arch.hcr_el2 &= ~HCR_EL2_VSE;
+	vcpu_clear_flag(vcpu, NESTED_SERROR_PENDING);
 
 	/*
 	 * Additional reset state handling that PSCI may have imposed on us.

-- 
2.53.0

