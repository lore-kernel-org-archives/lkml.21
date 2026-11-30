Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028512;
	b=m0xGQGinBQCsz7wsapE1qzh58y11XgCix2bTsF+s3mG/ihuVzm5WH0kv75zLr0Cmtpda
	 EOVZ4qmW/xnDyRIleCTtdWTJyh0vYU/ij/SwdMSmEe1L+5I8LgxrKk6S3z9YiYdOvYfIE
	 2SeSpet6ToC/2uMZHNwHqAA5LxjC1rqfkYV2rMCXKwBWtwkqrmDbwxF3PtRgCuTAFXZS3
	 5wXmNkFAmnzoS2johaocMxgEakYG2RVvaafBgwXBf5z9+wTEOWc1spnLoDqtJSgwMyq+6
	 gOHjryiD+GbofNBm3N5FllUMftBR63xTqFU6f5m50lG6uJVx9gBkM362PN4fYHidqBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028512;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=WMH2o6WHNJQohLi1xycZEhuYENjvNoY0tcGLOiOzuOA=;
	b=LzxrfHsukCIcfnM8XiOzd8w8cO8hjq8jteDgVjss4ILi7y9I/CQ2OlB+jwNrcnSWmyjl
	 G65lpYkqpCJ+TsgSxe7IuNC6dYmFszuSvVBEt+WoGWt4+aFyrB6vphx1mO5FSSgwZyzjv
	 e/DB7nmoMPM7YlUZbmcen/09/+FJ0a96B4QkhkRotvUcCNZ1xHefmXMOxYaXFh+oGVfx3
	 eKAkdOzPCuM4al+qwcsg9JmhZRqaGBPNkTzGo1Py3Txcc8R3iSGfN1NVtYJ+oMAwKQ/Oc
	 yAYyh7HLy7XdJAeS9xX0Y6hTOa4F+ykHZAIf3grjlXoVI16sGXl538jeBa+k9qe+f1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=GtMxqxEE;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F79E606A699
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:48:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F79E606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=GtMxqxEE
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so82500905e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 00:48:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796028509; x=1796633309; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WMH2o6WHNJQohLi1xycZEhuYENjvNoY0tcGLOiOzuOA=;
        b=GtMxqxEEvZ7EhQxHIq/NB0xF+NaE/xr9nKnsFVeDsDB7j8EqyeNLyI3Qg87QyjP1wl
         fySt7FME8JfeUu1CJwfCVT20CW+JfwqQmESKsCiS2n0aW6PrkFldf01M94u9ZXLFVPZl
         QEhYNBg0o3BImD0OhBU+o5TTjwNErz1ZMxAERes0lz5oUO0+f8xBmh4ouZy1tWaAw3BC
         oO2tFsfAfDsE4glHjvoj0+1vHtiY2WCEU+5jNCnS1q2uXSYJ86qeayAOx5XIq8oIkvxb
         1UEjZxV3nwIkT4Jo269DKl9PeKIVI4LzjX68NnMche5iJ4KeKjnEWJ/r/jc3rM7LbUui
         bbcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028509; x=1796633309;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WMH2o6WHNJQohLi1xycZEhuYENjvNoY0tcGLOiOzuOA=;
        b=qhJ5eHxt3VEXhC7Y+tQNdSKEA6pA67uXucw2PsKVZXLykWNlhTZBvK9mHWDdbtDo3d
         0PZjv8Db0rQWhwD+6LoNF2cIXhqRXa9WYuEPUrZKlEmH6Zlt7EKTvENoFa+OlmXbY03L
         0kpuoedlU0FPL3jBwBXTp//4p6Jc4gwBmoNOvtpQ3VybwXxKVROMaWgzO0MoNvjGTx/C
         gnv8JG+a5SzzRM9QxX/kI7b3xZZ6eq1pG17FsLTz4itic6fY99fuYCiSONhGlliCvpWM
         H5Wkd+nTFMn9jhLHMQjBitC8ab7R5nzHU0P/Bw8J9yl6xbxhDTak3yJDiJltYiWrni5T
         hKbQ==
X-Forwarded-Encrypted: i=1; AL+hErGRcOMbzvHKqXjihHBdEt2r8w23yv0w4UfU7yi4DBhzYWLFPL/Mh9jK7/CtAaYfcy9Q8XKVK4pilJO0fUw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Ly5o2Kw4DY/RT1ZosbEEE9dtJSzM0g/Qo1cVsHiDpECYdvyb1
	rXSobEsSHKZRvfzktB/FnG9/CAOHNqAOAaliH9KKDrNcMrgNOQZavuzKDtdHbTRNnkI=
X-Gm-Gg: AZFdTZfCEI7YC1RIFMXJkm24hE84G61rzY4c3FWaJLFZQk2SyP93rurCNhJBPmP6KwI
	c5DdewyRuKPosWnQ3c4eOrO9TQ0HJIgtfntiwO0/cgCKFLY8ksP2EpL/gSf83u2wkFz9cS8DfK7
	3N/VfK8VsFwDDKbEnAlk6KFobaGJW8d5J+93lA7/27Z49Ab5px3QHcWiDWkMnXD81jUSULJEdA0
	3r9QXIOqlBXOgdekmpPlQ3ozehbWE+0UmZhCIhY8l3YKHEZuvyeJ/qk/4cCWrBfq32foKXei2Cm
	16IRrJeGUOqxUr2nrKFwdnu2c6isfAFxq6m4t0enuxjEwlFgfYSg3uf48yMdWQZbdYgez70c6HZ
	USldN8nbbjUhWMkRbhmdY0kK6cQg7YL0JTCtlJK97uhkPh1JlsLYeWOTU4SzzFowiEhhfxwdOQF
	Nyq2z5TkfUw3/mLxBFV7xXufIjYVqd3ilWHgzEMayRr822UWvunKj9mLztCjwTjVDhkWvvsdbpB
	f031YtzV3XtT8MejGTRyQBvVlRK/aJHmvaCA9MUeRZAAOBf5oMrS7vL3PxDtTy9W1W/YVgE9ht6
	VXJXmLmQI/zTXyVAoqs=
X-Received: by 2002:a05:600c:c84:b0:4a8:9a2f:d27 with SMTP id 5b1f17b1804b1-4bb8881f47emr677721945e9.25.1796028509513;
        Mon, 30 Nov 2026 00:48:29 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9065744esm518663165e9.1.2026.11.30.00.48.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:29 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Mon, 30 Nov 2026 11:48:14 +0300
Subject: [PATCH v3 2/9] KVM: arm64: Drop an incomplete MMIO access when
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
Message-Id: <20261130-double_exception_v3-v3-2-864856664b26@pereq.eu>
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

