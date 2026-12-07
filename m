Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681928;
	b=dWR7yUH+v7y2ovZlJBk5PJ1t+etMMr9ny78Y+fqbC74vy7ZlFQEJLurWD76kMxt2eoEd
	 FJPpXyYizPjTxpXtEawhv8mk9L7LzmcEmtnutspbUzTHGO9i7LRelleX/zzlYZleK5wia
	 PBK3Nuyb3mFfiFxqvOEM55C11iQn/oTAq3zpQ4bUz6DHWmISB5iKvQrvArm6w50XmcO4U
	 bZMTLVxwKBe3zUzRKkV9JpM/QURUTYSuohWTfFGQf/Zv2z3rzdJOuTQEEfI8QGKLccrix
	 kEOMiUyC91cmWB5Mr81MuyxFTl9zwRk/0vUXe9HBDWBip1FOBSNcD35H7qIbqvArjNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=5v+DMrxjut9A+CxDf0FWvIIRj2jhXt4t2haW7xAqk9g=;
	b=Jo0Zquac4f89XTN25M5hwybGMInfn1eOMYy9wHIMioQQo+Rhdujj2O/553NVBDBdWN6Z
	 l6Z6Jx4eUyVTJoNoTRBfn4OocYGjbNEoBf+zzYnUd+02NRPtdeEDNruXL+zHdHW6dVg9T
	 1l153DavZeZfr/gs8g27+2rAA6SOfr+aXD+D/Ne4qsBEntUAGo868ZWLGJlwNS3RW1qGt
	 2XyAeZF3xvQU0pPZPQInpFmDDZcSsH0yBu63u5iLTQ1VG2QW/Z5VeLmnnCZ6dhAy6J5Ul
	 kaaHKs/HZoyt5X6NZ0mxoP/WCmqttabg/XqfgXFDln8VJm2X2k4Gm1qY+anWMfRL3oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XFqUcm4L;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE1A3606A333
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:18:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE1A3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XFqUcm4L
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b41e8c1ac0so5879624a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:18:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796681927; x=1797286727; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5v+DMrxjut9A+CxDf0FWvIIRj2jhXt4t2haW7xAqk9g=;
        b=XFqUcm4LBLz9A9cIEuMxymNi8wDt3PC3vp2S8qgzPlVAYZKuHuKRQewfHm08dbIzs4
         DTem9nlFI1pWgEbvqiW5OqA7VmCMK2Z8J/wDgcjBUYjO0V2//iyE60VTByLSbstgFoYK
         VW8LTb/vMDzwgseK1ONYCvX3Qj+4D/VNO9ySxk/PzcieQz/xzqqVZx/E4GrOR9bsTHN0
         Ajn0R2OzNhZCPmrmMUljsq0FGuyfDUGugCUb2oTiRysg6DEH7PBT3Hxf8//JX/BfnUl7
         nniNKvtjQErSPyj/SV3FDB7jXI5fOnrq2y3hnjZb00V59MCHkSSAjwMNzXn5FlgNokTY
         cJAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681927; x=1797286727;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5v+DMrxjut9A+CxDf0FWvIIRj2jhXt4t2haW7xAqk9g=;
        b=vz7AEhq/lccfzr0MrPQcjdj+FVT4KD7rCwBLn9w0MF717BqyzHiu8BCMmJy6oiU8Fp
         YEE+xAJHgeEPLJNg7rFaNvM11perj1TSlFD0z9zltxu4alYcmoV8iQ9Izr/tzr1mKr5h
         HTeBQOqFcH2/TZGUpccvqe+YMogVlix83UmBHX2F0j8WXC9mhQ48ZGygyPuV2ZJ/kgUY
         A40dmGbhNtWXA3p6k3xbRbHL8/nCSCbaGw2O5KFJcqeKbf59nawkeeIp+o9fwqMFgBKh
         rxM5+nnnhatWy1/iPCtPN3cQCSSsTL/iFZT/SI56AHcltFoh9t5KHVe4JzcOvanuI0FT
         nN6w==
X-Forwarded-Encrypted: i=1; AL+hErEHWVg6JBp2aAnBrESzdp1yyY5BkVkjbKmBtlUBEMw/Vv6SWooUofTVHm1s+yrdEEUQHNzZT4GMBrwqgxc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGU2oGFDYMrS299+Uwhn9TWd4+DUCJtb+uTRyQYcQhqHM5lOj7v
	yoSgKSeynKgWucr1M5brnxeiuWgEtFspHarlVfUJLFB9te/WtAS96iWZBVsTtmQM+JUDCcsfoG1
	YNXmY7Q==
X-Received: from pgba18-n1.prod.google.com ([2002:a05:6a02:6452:10b0:ce1:59a0:99af])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:3bcb:b0:3b3:ab74:74f7
 with SMTP id 98e67ed59e1d1-3b5e0680035mr10941433a91.39.1796681926789; Mon, 07
 Dec 2026 14:18:46 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:39 -0800
In-Reply-To: <20261120-gmem-selftests-fix-v3-0-d94ffe17ead6@amd.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261120-gmem-selftests-fix-v3-0-d94ffe17ead6@amd.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668140213.60118.17453340561292247208.b4-ty@b4>
Subject: Re: [PATCH RESEND v3 0/4] KVM: guest_memfd: fix NUMA selftests
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	David Hildenbrand <david@kernel.org>, Shuah Khan <shuah@kernel.org>, Jim Mattson <jmattson@google.com>, 
	Peter Shier <pshier@google.com>, Ricardo Koller <ricarkol@google.com>, 
	Ackerley Tng <ackerleytng@google.com>, Fuad Tabba <fuad.tabba@linux.dev>, 
	Steven Price <steven.price@arm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Shivank Garg <shivankg@amd.com>
Cc: kvm@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

On Fri, 20 Nov 2026 11:28:38 +0000, Shivank Garg wrote:
> NUMA selftests in guest_memfd_test assumes that node 0 and 1 exist and
> have memory. However, nodes can be sparse or memoryless which would
> break this selftest.  Select the nodes from MPOL_F_MEMS_ALLOWED instead.
> 
> Based on kvm-x86/next.
> 
> Tested on bare metal and in QEMU. Without this series, the test fails
> with EINVAL when node 0 or node 1 is not an allowed memory node. With it,
> the test passes for any set of allowed NUMA nodes.
> 
> [...]

Applied to kvm-x86 selftests, thanks!

[1/4] KVM: selftests: Prepare guest_memfd_test for arbitrary NUMA nodes
      https://github.com/kvm-x86/linux/commit/c62152a5fd8c
[2/4] KVM: selftests: Use an allowed memory node in test_mbind()
      https://github.com/kvm-x86/linux/commit/1abe8c261b2a
[3/4] KVM: selftests: Use allowed memory nodes in test_numa_allocation()
      https://github.com/kvm-x86/linux/commit/68dde8b33934
[4/4] KVM: selftests: Drop unused sysfs NUMA helpers
      https://github.com/kvm-x86/linux/commit/0812ed85f541

--
https://github.com/kvm-x86/linux/tree/next
