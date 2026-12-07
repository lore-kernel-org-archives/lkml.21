Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681881;
	b=tDlPKq1ti/6NuNpclNgo2TS6gnbwZFWBkxiS+nu+RpF/Pe7TMdW5aFq3U2r85eYaA4ap
	 y1nSCfQJW8N2VxUTHOnmqPAnLQg0M9wewd9YGx0xQljRViLu1pwPaVh8ApnqNSm+kA4JN
	 +3snqbBzhdqUUnKujvIOG1/zicE4CKwruBKO6eFSQKyDW5pQjTZS3PM0Mc0zw2noCSFQf
	 ZiXGXbMn3ieOHsI3LA4tC+8K9DuCswRYvgnmrFZS1vaktmXIYdZJlIrNf1QroNr5Hwgqj
	 k/gS6n5gROMd27+lZPwjCfi8gRE8jXqeMBZwek/ug2rtMTTEKaD2nA44sClaFNEwR7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=fclN4+/opQXgGoBKW1WR76Ah7pDT8JO4YpaHQH2Eswk=;
	b=0MS5TkLQ3mx8TJf2CM+iwwczF1yo2R+aA+3CBr241uY+l2l+VOgmz9TtZ91a4lfsMJPp
	 2WYl0T+QQuIQYWAFzTeF8r8NSZCLEG6+vO7wKxAVcgMYGR7bERbj82zkhVaEd+xPB25sd
	 fRkAsEJSRn6hJAC5GHFMfC0nfqDIQRdeHhXEpHWqHSDSVyJ1QPbVz2MhhEBWO3TdvOHjI
	 GW892QseOHXdh+osHzNndD4Kf0iEY5P0q/4sUwirzerzyNJnzKL/BxfgZSxfOLb4fKucy
	 e1YandACntbY0bYBOmhuJdi0iujDgPqG2C+MxLTZtWy5XCaMBULDLSRoEd1KKbaezwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KNJk6meK;
	arc=none smtp.remote-ip=209.85.210.198
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6DF3606A330
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:18:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6DF3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KNJk6meK
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e28c8219d9so955645b3a.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:18:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796681880; x=1797286680; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fclN4+/opQXgGoBKW1WR76Ah7pDT8JO4YpaHQH2Eswk=;
        b=KNJk6meK6103dbq99noW7rX5MsDmRTwdFJY9gR4TUCX+pZAvJZq1oyV8VyotpBsyAQ
         E4SHEE6B9fGZRRmC8033WI/rmWwI1zVe/UjF+77Fgbq36PggJV94ribuPXdkH9yHYW3q
         tx5Gq2+67/ZBjOBHJKC7jI5ASDAw3IJIO0vbD3Clu0FoCNaWD4cHVXwfCvKyoryNLaPx
         0ohopawxlmb5OZcRbzmZYjGGVicOIR+LxTldKO+goj55vQrkV9Fw15MMhRNqIyLDMhxI
         Jhsp6jmLwRz5d/t8SfpJpFYSOjuOSnPB86SPtd3Q7umSCUG7M7o65zbeLCLJ8FH8CaUV
         O3Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681880; x=1797286680;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fclN4+/opQXgGoBKW1WR76Ah7pDT8JO4YpaHQH2Eswk=;
        b=KxR7jtq3sZCk2qE+yZr+H7x7Qwz+m/UgWp0OEdeqqnlpOU0VCgOwHeuAcx7OPh0zZ3
         glyPwo4iCWUPspMLe51CohY9BwydEsKjIU5Msg+i5E/wIY/8KcgwubA7Ns/tew2+gbyW
         PMizu2+4g4QCdwUQl/4uTHcPcrLw29lwHG+DH5Y7NXuuqGn4GZFNv5zAFKhHX1EegBJF
         mXD3H3yUYnWbAC6YSHTUQPHRGCnA3bnb8D0TmYd7i5If9+Jyi6ztTv6U6rTCBkKDb2rN
         ZuZz45CvpR0774b7P81pXotQfFzHvKnFMaE8Otx9qz9GOMtcWlPVvYxYQrS7XOLwvrEd
         SiLg==
X-Forwarded-Encrypted: i=1; AL+hErFA7u3oYffkITyPGiZ0QqGAqYpXSzlsTMukco+DDq/U7WKSBXl6Cr5ZFQsoekFhL5RT5hIuKUn8mZTE6+g=@vger.kernel.org
X-Gm-Message-State: APuU4Z+8pajWBEhxzqPatIYQjEKNWBYNlweCjlG7I+gIsOK4UjbWtZE5
	Lixh2ewJfvNGk/hZJnK3J0pBytd4c2Y+VBJ8yAW0UpLWg67ook1NysXo/i8v6Lr3JzrOIAJdV8M
	bZYU73g==
X-Received: from pfbit16.prod.google.com ([2002:a05:6a00:4590:b0:8dc:9e70:31e])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a00:1916:b0:8e0:71f4:6162
 with SMTP id d2e1a72fcca58-8e071f467d3mr6244436b3a.53.1796681880132; Mon, 07
 Dec 2026 14:18:00 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:34 -0800
In-Reply-To: <20261123003350.198278-1-javid.rzyv@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261123003350.198278-1-javid.rzyv@gmail.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668117722.58530.6488393707711423243.b4-ty@b4>
Subject: Re: [PATCH] KVM: selftests: Use __vmread() for the optional
 HOST_IA32_PERF_GLOBAL_CTRL field
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Javid Rzayev <javid.rzyv@gmail.com>
Cc: Shuah Khan <shuah@kernel.org>, kvm@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

On Mon, 23 Nov 2026 01:33:50 +0100, Javid Rzayev wrote:
> The HOST_IA32_PERF_GLOBAL_CTRL VMCS field exists only if the CPU supports
> the "load IA32_PERF_GLOBAL_CTRL" VM-exit control, which is not always the
> case.  E.g. when running on an Intel VM in Google Cloud with nested
> virtualization enabled and no vPMU, VMREAD of this field fails.
> 
> init_vmcs_guest_state() copies the field into GUEST_IA32_PERF_GLOBAL_CTRL.
> The write already uses __vmwrite() because the field is optional, but the
> read uses vmread(), which asserts on failure since commit 4e824a04d4fa
> ("KVM: selftests: Always assert that vmreadz() succeeds").  As a result,
> nested VMX tests (e.g. state_test, smm_test, nested_close_kvm_test) fail
> with:
> 
> [...]

Applied to kvm-x86 selftests, thanks!

[1/1] KVM: selftests: Use __vmread() for the optional HOST_IA32_PERF_GLOBAL_CTRL field
      https://github.com/kvm-x86/linux/commit/b4ba473adbc3

--
https://github.com/kvm-x86/linux/tree/next
