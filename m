Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798525071;
	b=cpm54eyxWPCQ8t3N9IZB0c+zrVVgeDuIhvTo3XMllrZBiKgSrEM3AyJAxCD1EoubueNB
	 eJ/vV5d5vxH1TqwgTOH2kAJ1TacZHUKyoXCU/e47QwoR7jxGi3BB9SIv+8XmWYh4vTpcw
	 bUFnNpg58Xh2G46xnBtu3DjRU+i1OefO+SrurLDjaHi3EGVbKP+9Q98JdjROQ3ChA6wIL
	 2zSidaDiydP5hfOzLFB0V7Er/HNNtNDZr4knzbBeU4UiddTjqy7nEk9Huk8KhvVhTVRRD
	 yJlFykcZbVe5dYaxkFuzDeRPaXs4on4izjMvwjwxkdn5V0Tf/x/MXsLnjSPGh6XV8aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798525071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rdxuuLcBmWSNl+gK9gvswKL7UBsuk5oQWAHKITxWdrc=;
	b=d28uMQVpw4QEN8i+b8/vxvu/20l6M4pEdUK9FPq3ZbfWFhYwSKi3S68z4R1It2xR1GPx
	 y0ybj37U3h+9nwkzuB1iVFNlo82siHy23nH9FNnwanE0uO9LMBv+rKdfM8yr6Ojw+xPQB
	 /61W9e9DWxy5Cq69aEq/ArGRkzbMITLLflnJuYOS8M5QEDHdeIsHTX8MqaBLWK++RtGJc
	 vX8DWWkKVLoHndTb5ROPyGQCgLKRNRLmKpfaX5Q7voruvDHQkwNQ5hpDEUktk5szr8H9p
	 p3ymeqUs4lmqik28nw6+HQJnVWXHHX/dQ0WqAyvOObKTPw7nsm9ZE/2kwjURYYMr5fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="YGR/C8ro";
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F5CD606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 06:17:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F5CD606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YGR/C8ro
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38d03109f4cso4128468eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 22:17:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798525070; x=1799129870; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rdxuuLcBmWSNl+gK9gvswKL7UBsuk5oQWAHKITxWdrc=;
        b=YGR/C8roeA3toYzISEKGMATxtUVKj9rdatE0F86+KEc4wNKD/zz13u4fUOI2KW8K0/
         ktzXzSraQIh62brEloSZmic4CzNLd/L+Jx6Zm3sfFI+yYCKmg7hZp8rPQAFHGWZUGq1u
         77ouDAURGDkddsoSYDL05f1wude00hekzCj8dSaSPKi5Y39b3QIJGLcA0LfEH/iBJVo7
         o3T2xVZDT+22GlJwNS+MqG091xl/eEepOWnKbrSJTvn1wMxeuLPWiTaAtff8Lv37T5Jw
         xcM7aS5hxlE6/lEVcywjQ0ChjQhig+9qL+Im6cXxdQ+XCtDJ6VUJGjSkqOWTXbwb8FN4
         ebHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798525070; x=1799129870;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rdxuuLcBmWSNl+gK9gvswKL7UBsuk5oQWAHKITxWdrc=;
        b=1t2sBhmMTuYbASKHKhWQsEQgpLVbNrkleyuDdqUGnxGO8Ec2bJ2cCTZYBc1wwTRdM1
         hqeQNq3Q1c1kWwwvhUEARo6XoG25oF1GDH6IuqohlDkGUek2a3FKeOC6+9b+OQM6JaEE
         hb19sEMvikNc83UAKzKJJCGJ3mpsdl3NnWs1mNuS9m7NJEqWWQqqwvddRcQXTgaeABxK
         nYVK/ajZqGg5ISPNXYgMtKi1AAmLEfG4Ciyg4yQsYRwwt/DUJHW5jC6MlgTeoOQAFaBT
         YfKDAuUYkPqWxxF1TxJAsKMVQQmVB1ZfMd/05w0EITn88TD/RkWbGatM3imcitF1sW+T
         jNnA==
X-Forwarded-Encrypted: i=1; AL+hErHiKSxHQmJ/hPkiVNQA2jJPYwC6/CZC35pbbJ81MVwpKlfDQotqAjJ7CWGAS8jb7LvG/P2VWwsBFYH7wLg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEi5AMQQrhr4qKVyxeSMIBFMKTcEt0Y8pl25kwsmpU7G7bFdTJ9
	4HScdJmV6xvI78iXCxgF5nU904jjyFokQG9DoRk3v3TclISw8EhbVdCX
X-Gm-Gg: AZFdTZeFCRxI+tPODXc+8n4fcZOtHenJI0JCZzzbXDo+wqgmsQYD7TqqBPkCQLTkkuq
	EpO13fba3PHUB7RbCs64c6ZY8cbiES5qRX931gJF/efyqTIhzmayX6vidOhHbXDdQh+9+Vi4GZR
	gKfZf4ORJOhpFQ3/U9XdklkDedRcPFG4Js4elfthDrAyK4/+looU2chKbmV8Hdr9aalk78lf/mG
	QaYoz1bcgxL1ng1Erv86u5k7SQXXHm5dulb9S5fx0EmJk4aGlV1oJyPmGShPHlVjFtyQLzArLN6
	ohndXanrHzcNOHkZX2fYhZNgklBjNzvNV8QIRW5r5e0uSVZRqOGo3OeGCl1+DvQhH6ELztHnZDH
	y688ya4SWZ+TvLmaV8HkU1BJgl/BVJahrRqMFfEWtau48Ozi0HKdbrWFkrg4Th3V9J24NYEC1cq
	Kbi+hh9z1uOUEl2C+R/sFC2t0KMKnF2Pb223uSJhnaVVCA8+MjW58F0uRifA/F+nWu+3oeothJw
	S7Um+Xhhgae8XXHo8NUahrhl3RjBYuor4ySowHAsVLP61UB3Hb+ShCIzWjaYTD4UjUHmqBSUPBY
	cJ/b3D2N1c2vRJs7U6OZqMQ72I30gC1WvXbEyk/ayR8nPqvlj6H5zH0bBIb1
X-Received: by 2002:a05:7300:dc05:b0:38a:91d3:1ccd with SMTP id 5a478bee46e88-38b182066a6mr32556322eec.5.1798525069582;
        Mon, 28 Dec 2026 22:17:49 -0800 (PST)
Received: from amd.ban-spse ([165.204.217.251])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm46071363eec.7.2026.12.28.22.17.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:17:49 -0800 (PST)
From: Priyanka Mani <priyankamani2100@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H . Peter Anvin" <hpa@zytor.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] KVM: x86: ioapic: Return initialized data on invalid-size read
Date: Tue, 29 Dec 2026 06:17:19 +0000
Message-ID: <5cbde0aa093a09fd19d24ecc95965d077d696140.1798524776.git.priyankamani2100@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Zero the output buffer when the guest reads the in-kernel I/O APIC with an
unsupported access size.  ioapic_mmio_read() only fills the buffer for 1,
2, 4 and 8 byte reads, but reports success for all sizes, i.e. it tells the
caller that the read was handled without having written any data.

The guest can generate such a read with an access that starts in the page
below the I/O APIC and leaves a 3, 5, 6 or 7 byte fragment for the I/O
APIC, or with a far pointer load, e.g. LFS with a 32-bit operand size reads
six bytes.  As the buffer is the emulator's read cache, which isn't cleared
between instructions, the guest gets back stale data from a previously
emulated read instead of a sane value.

picdev_read() had the same flaw, which was fixed in the same way by
commit c1a6bff28cbf ("kvm: x86: i8259: return initialized data on
invalid-size read").

Fixes: 1fd4f2a5ed8f ("KVM: In-kernel I/O APIC model")
Signed-off-by: Priyanka Mani <priyankamani2100@gmail.com>
---
 arch/x86/kvm/ioapic.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/x86/kvm/ioapic.c b/arch/x86/kvm/ioapic.c
index df15d940181c..af24b6690e82 100644
--- a/arch/x86/kvm/ioapic.c
+++ b/arch/x86/kvm/ioapic.c
@@ -647,6 +647,7 @@ static int ioapic_mmio_read(struct kvm_vcpu *vcpu, struct kvm_io_device *this,
 		memcpy(val, (char *)&result, len);
 		break;
 	default:
+		memset(val, 0, len);
 		pr_warn_ratelimited("ioapic: wrong length %d\n", len);
 	}
 	return 0;

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.43.0

