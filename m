Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028521;
	b=rvet0rjdgf/OX2GTlmt5VrQoDD8IFZF9DSOc0kLmKGpHYBW16JgZJaxZUoHmdkcq5V2p
	 Fpcfkq5p4BszXj1AcLexenfhuc5WsRQHYUqYV1VAOQWQ7DdqSKFSTKeX9cX+mfEg4Qiot
	 uAe7gx9QtbJ1PqVS66U4U1xy3YaP2EPTDuQhs30w6blUsCFavts8qVad04TFDiCkgkSGj
	 OQOyYiO3+xGXaoNgcI7JVzwYnOOZCGZZTEhreFz7g2DFPy10NsbyA/ca/vtPwIL5z18+P
	 dtvCIKLBEy2kcOh813h9OSj/1brDHEYogEIpWicGXWEubssIOrmM7RQHwDa+9OACcwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=nIHVmc6cVI6OaXbHsG/Nsd9cKZX4w3HTjqutkD5KvjU=;
	b=enqVHeufsQ3Vb2JklKhX8kH77pTpDvAzlhS3ZvBgR6V+FNEkZVsgytQagk6mDd9cAC0v
	 utYu4y/QlqpT1lnTuWfyrpaYepBS/CH82rlsBKtEzpzdVYRFC952Jrcq3Erf+y8Sha6gt
	 uDtMn1dLKBh3sW8ZorRvSX/HP4RUhrWSlsBkCQp7qtKkLFA99yGmfAyeb4Zh51cltOxw8
	 ySf1PUG1HDKVs+xzBWbZBUHn8aOal2yTprSqYO2dRrZr6d2N5vSUicOcNmEL4iz9gGD3D
	 mfza+vRiNYEgl4Z2/wb4OhCMrU/ppm4tDsn7AoTt+/U7+ZjvAca2t0ci1gAghJ8daXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=atnFxtez;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6A69606A32E
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:48:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6A69606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=atnFxtez
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-491971ac844so8839420f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 00:48:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796028518; x=1796633318; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nIHVmc6cVI6OaXbHsG/Nsd9cKZX4w3HTjqutkD5KvjU=;
        b=atnFxtezWmgHF5mEGEAcOlYF2FwDjqaGUG8KKy2aoME/pwgngKXZpVzCu7sokKlhRT
         Sh8P5p081826CZbEmx4aD2v45C29PLpAr8FSbklo7BXWiOYh36uB5kT9+be/AlsOKOuV
         NBOI0QcLvi2JwFfUFLiqn4q+FTBuOaBFbqtOEz37w2epFLV9/HMpRjt7TsE8UpQH/Lra
         yNLFa1XnHk/PzVy8LoDYMTtUYhN2jt54+gx84+XS/HRid+BP9fIq6N45QaxWEt7+A6ZD
         NPLiyewqXZggwUUfF8MXsPmTuNDsGSY5EzpheqZUqEWDuwlCgqsGKTw9isNGYpQl6i6f
         qqcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028518; x=1796633318;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nIHVmc6cVI6OaXbHsG/Nsd9cKZX4w3HTjqutkD5KvjU=;
        b=ef8OTCBBHkYOdZBw6KUK+Jk9YVw6DgEDw8LojOM3Xsn/S6gIY9gOkTRV8c9kx7OLqa
         bg4yzAKsHwLqfSYffiKyjS1VcUJl0/Qh+FoufjGK2CbQT3EQ7w0lN7DHxOovWcEQJ8ZS
         3VnuVUdxf3RHK4amjvUFMx9UsZ8R/KwwP8YOvJDXBZO7/mFH4DHiCoIJTVJjNUol02Ij
         fYELvXH5FLlttqSSZYAIidaMf+HM0j3/rZs+Eshr2ezFj43WkegSk2TAXq/4OGT8ooyR
         xKrSytguf745tkY6R0YlvCZMB/5hDs9WA4qU76fXdNCVHGZfQUT98/edcHMjZt3O5evK
         G8pg==
X-Forwarded-Encrypted: i=1; AL+hErFX0t0k3kDklheLImR6UyZnT59zxT86LNyYl6oSQRhkKNq1z1ooB1HbDKb8EfrxBmA/53u0yA7wFa4zlcY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+i9HYDo0U2/+lgG7oDvdpPgBOS3TD6RTeJzv3srQZOed2lbhoK
	0fZ0KbIlY36jbtG6shFnO8KhYhx/k7ul8WSSg1TokHzvfVkNouVZWv1C2yTmZMDGULnVdp/uk3p
	13PpQwGk=
X-Gm-Gg: AZFdTZe35XoafrvtIAxw4nZC6d98jw113C4DKEpZeTnBZZtNWltsNh/j41vJ0xevMXH
	uxMQduhms22sb6zF0GlMIu5t2wt2K+4cwng9wdnPeuqLCLQNib/ndWRLtMjCGCLHFWncg1wwct1
	ziT1utSpyuB6trPZMDiPBkIcdBnyju+Pc9XsZQoLARvG2cTxctHXwsCcIftnygCwIchDJcimDdN
	URv3m+2dze69nXmKit9OWNnkdE+/DvhT8I2YShiIt04XdvZJmFl2QiRLdArjhHAslb5teGmbdPQ
	fWZ2pMkNCDgBaohzYElRvXyd2upB2PGFwtJIy/DoSLybqvfjd/jP9h3CKBnNhjFfep5qIKjnTD6
	pdLFXeh0gSfoX11w75Yine/no9DsoocuLd0TkYHGEFLG1xMpOYk4novbaYKIzywlmZLLwgXR4Pw
	r13T5mUdABG6MDpObi7sj+AVz2cF7kw31uuARX8hESSF5mx7p1QO5yflW6YgyabwnKaEV9Jg7Sc
	RLEji7JZmm3bcECvE7d0glj+toXyij/xJSanJCavys5z1L6ZB1OZbW1xw+kKr9k+Uf2/0fWD65o
	HOa8GeBLmsF/w0f8/CGS
X-Received: by 2002:a05:6000:2881:b0:491:ef0a:1f5d with SMTP id ffacd0b85a97d-4be2d386aefmr20426362f8f.39.1796028518034;
        Mon, 30 Nov 2026 00:48:38 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe48sm57666215f8f.23.2026.11.30.00.48.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:37 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Mon, 30 Nov 2026 11:48:17 +0300
Subject: [PATCH v3 5/9] KVM: arm64: nv: Discard nested SError in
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
Message-Id: <20261130-double_exception_v3-v3-5-864856664b26@pereq.eu>
References: <20261130-double_exception_v3-v3-0-864856664b26@pereq.eu>
In-Reply-To: <20261130-double_exception_v3-v3-0-864856664b26@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Rusty Russell <rusty@rustcorp.com.au>, 
 Marcelo Tosatti <mtosatti@redhat.com>, James Morse <james.morse@arm.com>, 
 Sebastian Ott <sebott@redhat.com>, Eric Auger <eric.auger@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: Dan Carpenter <dan@pereq.eu>, Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0

Vanilla KVM stores a pending SError in ->hcr_el2 but nested KVM stores
it in the NESTED_SERROR_PENDING flag.  Clear the flag for nested
SErrors when we reset the vcpu.

Fixes: 77ee70a07357 ("KVM: arm64: nv: Honor SError exception routing / masking")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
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

