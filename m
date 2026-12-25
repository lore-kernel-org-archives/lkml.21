Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798182417;
	b=Tml0luGA2MI2CXcXjANC/FRboryRgZ9O7OO6eUnEYFbblEg3wbVT/bXyFkmq5E1RHXMj
	 nj+lfDEbYMAYDYexqU+5/9/pxZPnHkVS4c5TBdz2691l3W2lkL4Ffx/rEJKQhGoXTIfsl
	 DGeB/mJQYxDt7jmTvgHSnZ+QylPHvCJ3DAdoJcNr2AXNMk3TY/ItDs2woA0wsehdCyZxt
	 9KykExGYL/hTcmdPkLvr8SkLji15oryn6Ix5+BJS4MCvWqkaTHG8ajXhT0oveCViQPfA5
	 2eBqmGPofLZhhEPupiFtK9TJmG64MWl+gIqn0hTG929pt6m8Cuk1sG1RrKfJJxkEDjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798182417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oj8y1/HgL7K3riFveE7jP0ec09Mu9RPBVBa0SAwwWzQ=;
	b=evI9OSUGHdICL/hXxDH0iE15DmWDbMpT7b9i8eurAYFCsnT6N3G6pTcOOurbHOydLwhE
	 QeAu7FQmcIW/KfpGd1d5kYuvDkPS7we0tlsXkyFkixvHULh5U/QLgbz0/A0AQrPSpfQ/7
	 zwfaiIo2O7KV8+mkydlkVHJJDcxGkOOLVI+6GmPTUaFkHuSvblK/9Ov9LVQb2xvwV2D+p
	 d2OoIrh4t/BA1T7els067TB4lSKqD50I9oHGp5FSFlz8SfLVMUgbQV3juqWoG+e7CWvrh
	 4PZ7WG6NOw4MV6Jsls6U70MNMizhFUCTPSu6c8l7N2USnZQDcLvb27b+i4JwGmnxwAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wwp+8bZs;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F763606A320
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 07:06:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F763606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wwp+8bZs
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38431138772so4044388eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 23:06:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798182416; x=1798787216; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oj8y1/HgL7K3riFveE7jP0ec09Mu9RPBVBa0SAwwWzQ=;
        b=wwp+8bZsDH8fGTzpHVelhYjRyMJoVFjoha9JHJdStOyZDyTG9BpMvspmlPcJKEDv4M
         CYHl20UrB2PyKygdxQf5tjN5GRCT6f+w14CEcams2FJsg8av8YcYrq0zUbEqxN9R82pr
         Hx9SznjOnBTKVVlRQkEuaZ4DMERoyffvhVSAWD7i407N4429pZNGw4j2xeKwkOMvfLAF
         CcGSsQ9k4I8LPd8oggNnfe5//O9UcPg5tP44zOld5ZrHoqeTLgoN38fH8L6nZrrdEgiP
         TxlJKURV6MrsVMqM3pWVEXV41I4hsvMbWIjslTsjnTmPI/MGuUXkPape7v/kEkcBUMms
         VIkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798182416; x=1798787216;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oj8y1/HgL7K3riFveE7jP0ec09Mu9RPBVBa0SAwwWzQ=;
        b=IYc6j4iX0f1mnwnp+mCOJCedoI8jME8w0NeN097Rwfhu3PCj/8LBfw5aRoanwDLiIt
         uep23QUUEvjq01CmMBaejfUelj3hSX428drfRxwFGxgJ47pNuv1fAFYIM4KVSZhq5uOw
         bKPHcDA1cR+1+S3KhXCkH/KyV7hlbUjGN8n8YEEpvYyQeeWmxOrefcfwxGJFA3u81Uj+
         5pHQV8I5JNaZFX92yiSMCMjx1Yqyk78VkvM9wggl7clwI0l3yUeRFTVmxAdvo/TVpXB/
         XEptqaW5PSIotz8TlrMyA4jxHHmZNicd+0sp3uUDYWE2Ln6AK/GINC1kuYP0SORduj1z
         4DMA==
X-Forwarded-Encrypted: i=1; AL+hErFKpAawavEE+wDUI53QPRbhOT3ufJ8y/uNeJZQ6r6UJAUktHB+orfsGBjxNaiMK4rSRy6JzEf9xDHx8rrY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqUK5IUCOazh1rlH95GKr6Bsgiyc4nsdNUW8peyYMemsPnyw77
	KS9iy+Hrb3HV1PeceCPB9BizTRuEyjKyd9yMEfDcAXDwUl6NO50kRM+G
X-Gm-Gg: AZFdTZdiGqKlvaEuFuz8ZZKx/ry94wWmkw4UQsnB4NDWModpwvVTqMY11RX2of110qM
	t8JW1E+RW4lhtE0DXxu79TaeoBkJ7DIMddQkZhvmLBy84XPbfulyUfVBUzCITSzXqDbjjO6QQ8B
	7wf32cFqPrY65aiyTyVWyjXmT3NuRphdJIXE1qgUM2PO38cKZGNIpE+/ovpgFqx81wcVYtPkpyN
	GZdDuJ6xkMGqwwhdPCjbf1V3uWAva6NyABowvTJp3m+CK41B4hWKQy4HBhKDuLqvLVFioSTCEEc
	173qYkG5IE9OLD5zeSFP9eS5+faQ9OPIpcupci+JVJDfX/tGLTUeMDrFWOUpriebBJQcXyv0J/m
	uV66a5iZOMQ9f9mq0Qcj7A//fYBROq828c1gB0Hf7klQ7Sm/78Ny54s5s5Q0ae5qHoMQjgxpKfJ
	l1d55rrLjQBctlKSfHCNyzf3kCvCMRCD7brdWbnjeGv0LrWJcCfEKQNz6z94yrDk93LlQ3/hP6A
	J24NCqpEseuOdaG8Pt9j0zDwWGYLFPZ8bGdzliJdUZ2CUwm5wv/E86uJ5bExKaR9U1XQfxNFKLX
	iex5I1QG5aHztIInsAcGPAJKEhhok4uHShMvzhTQWhAJg8V+ryV9sbdxCbiHsAQdew==
X-Received: by 2002:a05:7300:7244:b0:389:9758:295f with SMTP id 5a478bee46e88-38b27967f12mr15312264eec.29.1798182415695;
        Thu, 24 Dec 2026 23:06:55 -0800 (PST)
Received: from localhost.localdomain ([156.239.40.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm71369026eec.24.2026.12.24.23.06.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 23:06:55 -0800 (PST)
From: Dailin Guo <dailin.guo.dev@gmail.com>
To: Daejun Park <daejun7.park@samsung.com>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Janosch Frank <frankja@linux.ibm.com>,
	Claudio Imbrenda <imbrenda@linux.ibm.com>
Cc: Steffen Eiden <seiden@linux.ibm.com>,
	Andreas Grapentin <gra@linux.ibm.com>,
	Marc Zyngier <maz@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Shuah Khan <shuah@kernel.org>,
	Nina Schoetterl-Glausch <nsg@linux.ibm.com>,
	Douglas Freimuth <freimuth@linux.ibm.com>,
	Marcelo Tosatti <mtosatti@redhat.com>,
	Avi Kivity <avi@redhat.com>,
	Dominik Dingel <dingel@linux.vnet.ibm.com>,
	kvm@vger.kernel.org,
	linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Vivek Goyal <vgoyal@redhat.com>,
	pdaejun@gmail.com,
	zyr_ms@outlook.com
Subject: Re: [PATCH 1/3] KVM: Don't treat guest reads as writes in the async #PF worker
Date: Fri, 25 Dec 2026 15:06:42 +0800
Message-ID: <20261225070642.94687-1-dailin.guo.dev@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261223-kvm-apf-read-faults-v1-1-6264215e2c1c@samsung.com>
References: <20261223-kvm-apf-read-faults-v1-1-6264215e2c1c@samsung.com>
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

Hi Daejun,

Tested this patch (with patch 3) on Intel VMX in a nested L1 guest
(Intel Core i7-8550U host), based on kvm-x86/next (692aec42b449):

- Unpatched kernel with patch 3's test (kvm_intel.ept=1):
  x86/async_pf_access_test fails as expected ("Guest read was a write
  fault in the host").

- With the series applied:
  * kvm_intel.ept=1: x86/async_pf_access_test (10/10 PASS),
                     faultin_efault_test (5/5 PASS)
  * kvm_intel.ept=0: x86/async_pf_access_test (10/10 PASS),
                     faultin_efault_test (5/5 PASS)
  No warnings or errors observed in L1 dmesg.

Tested-by: Dailin Guo <dailin.guo.dev@gmail.com>
