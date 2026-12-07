Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675719;
	b=YmREUuFNqmAhgc9mQSiQXa1N/ZQYOLi6DSqWTo07T0mvBc4ndXdJdjDIWbnUnWb91h37
	 UqZJnqUtdjGnFxhzvcfuSIGRtfP6I8CixTAINPfqaSxkJZavpmeT5qbdFuO20BiOWxnMp
	 EsL2Gs5hPZF3CT9LOUdK4DiEaFbmQXhVkQ+GjI3vitmYWh6ETPswx+q+aOAOavHWlyVed
	 VisZleWXqLYuCjeuMsOYcjFak0KQCaoZkfdmQGGLiWVc5pGGdgZA5PjgPayYUHpeGtkh/
	 9u1fz3BOVRr/2xk+eLA3SlJvUkI0ImfwSK/hzdkRaIU+4Sm8j0aQbJbnAuEUqQmU9uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675719;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=OyKVmMoIzNALOLlsNkDGwHY3UpeaNnrlEleAsyZK2xk=;
	b=FGQPcQ68mqcxKIbD0piGByeblwSREhVQo3sXWEHHdPspqIvOqAtNSOcz5fqn7cqg2Xtu
	 mQ0EZWfn+QAnmg/2BfcRe/4UVsLteZfZCktefSfX6aYJFPEJn0A0aX9ueMhCpwR2R6Cz3
	 c+sJF5HpwlNd7qQnZ2oMVWwbuGUg+z0IGIwVKLAI2LRHoLKsPRSYfuKVXDT6M1R2S6i7/
	 Totb6hIqq6C9CnTp55m609bGwft50UBmRCk9wN8LN2XbnfHMdrCQT8UNrS0oJjM3InSuo
	 jEZR7S7NNfY+A7iNF/jKPJQzQ7QdsdLON/9gZpiiKLnh8y3M6ipWMYumSpo7M3dwuhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=uW5Qop5W;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0DD0606A32D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:35:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0DD0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=uW5Qop5W
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b51389f58cso39549027b3.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 12:35:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796675718; x=1797280518; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OyKVmMoIzNALOLlsNkDGwHY3UpeaNnrlEleAsyZK2xk=;
        b=uW5Qop5WiDd+VidefxX+BITnqSxWunbssiMrUoK3G93H6SEaBvizN4yTTfMDzvrXJK
         ty6WK98SA09q2fXWti4gmpS4AZE1iyKSCxdHfE45bu9DIVhlMOiAnWxmftSkBqCNWlRn
         CfzeFeI9RhuyKvgBzYO45uczfVvKMU7I2mxNk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675718; x=1797280518;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OyKVmMoIzNALOLlsNkDGwHY3UpeaNnrlEleAsyZK2xk=;
        b=BYZDwtK9HMCDIGeNg7+LJAvW4yx7wJQYsmksTYQLYx6H/u7lWGlib5jJAO529B3KnO
         PPvVfPqR+kw72pRDGyr+R5gGKde7sjeLba9zgN8v/mM/iIrv6DpClFdbhE7yQTeyoKYF
         ZGC+kZ0Fm+nRx0ewNhqIojojsawoleA8y1oKXcnb/ZgQMHG4awCOjID1YuT1iv/ZlK5G
         vSqfsfIlvp2iI0Tc8l5LQUvZBfTW760Iy4r8zdOTOP3IDxdZJnL1gVh9PmS7TJorusEM
         tKi6mFValDYS1VXNdE2UNa0MyCsXXY9MP29JJhW2CEPIZQMbdKMW2uHxZMRICVg/qKU9
         JSdg==
X-Forwarded-Encrypted: i=1; AL+hErHhvNbQSuAu6jb2W0f/4j6nTd6CUR56wSibRQTYuDg0dYKElDCqKyrs6q1xBEmqzWXmih6eR5nVVIuBZiw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWQOD6IPsoD+SpQsjdq6E/W/EZrjd/eZ7btQNg7B5nYVCIRFEl
	ziBix24N9UN+72rSsc7bHeFANrX7P3PRq4vZfkhmoZNgupHqBzDOz0DtIi3ln+UKpOQ=
X-Gm-Gg: AZFdTZc7FCr+RNs2K82qi/prg0RvyTUswxUUoFoGPqBuBvZguRrNsz2nOgAqJbPb0wH
	PvA77v4sPtyjyYjoJkY2opY3DcHBsIxmlIA2OHtpYy+HLkUMiZqn3BO9CZ165g9gooJVf7OnVds
	9ENpWSP5v8umtxxgxzd6V34dGFZ0Cu+l843yWjEsL90/0NRS8IN1agm8KKi4uRrPtR1/3fs85kE
	wXILnCWU46qRv0Qgs0j7CWAGmEUxBcH+pevBGOCkcw4Qyblnf0d5+CQugTt6vDrg4TsoFx7LoAF
	m3TkRu23H4Rzjzu25hmaNWtABs0m44uZruhzHl0F6Fhyd0A4WREtjUJNamNMvRTNmUIa7sdz5+W
	arj04g6ZJxz92LS60OlFmBRUmnBhE9Iy3/8cnNaMXW7VN+ModRDgPCgolOl7feKlLzmUjI+NVY+
	P/9BuNuZDW8IhEvomBOvEFya1PIR8VqpNYMO+5ikrGZ/R5sfpEFWRAj3d1p0ulRH58+WPkqtafU
	oIUtRem0Zw9YbJPDLeVW2dCSegjKpDCVriC1+FlBjKIGF45KZhi3ZmA9yp+87BZjCPt0RovHqg7
	jHG271iVwLcsow/Af3ycBpA7FHorB3cXQcFR9jYtJcQcyu/dh23FdOVXZg3nCtxXrfEpFSYcrKj
	n2IP2FXoyTh1yt99MM8hxcHKA99JYA4/vse9Tq0kUTlve3yBYnZoot+kYz8tsXU8GIWmdCrNEI2
	4rgtYdcaoijMb4dVsAFGOkk9Ws9WRer67hyfzfWVVIMS6I67GMB/5bA31uBbJmZaz+JEqXbfLUA
	v94cvdNTrPknreXN+H9Ibk=
X-Received: by 2002:a05:690c:48c3:b0:8b0:a352:f999 with SMTP id 00721157ae682-8b660651c9emr41411297b3.36.1796675717900;
        Mon, 07 Dec 2026 12:35:17 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0be01771sm4926734d50.2.2026.12.07.12.35.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:35:17 -0800 (PST)
Date: Mon, 07 Dec 2026 12:35:15 -0800
Message-ID: <8f39bcdbac601d37bc939d43e62cd03588c5b10b.1796675686.git.chris@chrisdown.name>
In-Reply-To: <cover.1796675686.git.chris@chrisdown.name>
References: <cover.1796675686.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 3/3] Documentation: kdump: Mention that the crashkernel
 offset must be aligned
To: Andrew Morton <akpm@linux-foundation.org>,
    Baoquan He <baoquan.he@linux.dev>,
    Mike Rapoport <rppt@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    Pasha Tatashin <pasha.tatashin@soleen.com>,
    Pratyush Yadav <pratyush@kernel.org>,
    Thomas Gleixner <tglx@kernel.org>,
    Ingo Molnar <mingo@redhat.com>,
    Borislav Petkov <bp@alien8.de>,
    Dave Hansen <dave.hansen@linux.intel.com>,
    x86@kernel.org,
    "H. Peter Anvin" <hpa@zytor.com>,
    linux-doc@vger.kernel.org,
    kexec@lists.infradead.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com,
    sashiko-bot@kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

kdump.rst says that if the start address in crashkernel=size@offset
isn't aligned to the architecture's alignment, the space below the
alignment point is wasted. That isn't quite true even for s390, which
rounds the start address up, since the reservation then just starts at
the next aligned address and the memory below it stays usable. But x86,
arm64, riscv and loongarch pass the offset unchanged to
reserve_crashkernel_generic(), which actually has different behaviour.
It, instead, simply reserves nothing at all, which is quite different
from what the docs say.

So, let's document the rules here to avoid confusion and kdumpless
chagrin.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/admin-guide/kdump/kdump.rst       | 15 ++++++++++-----
 Documentation/admin-guide/kernel-parameters.txt |  4 +++-
 2 files changed, 13 insertions(+), 6 deletions(-)

diff --git a/Documentation/admin-guide/kdump/kdump.rst b/Documentation/admin-guide/kdump/kdump.rst
index 7587caadbae1..b0c270ba66e6 100644
--- a/Documentation/admin-guide/kdump/kdump.rst
+++ b/Documentation/admin-guide/kdump/kdump.rst
@@ -264,10 +264,14 @@ crashkernel syntax
 
          crashkernel=256M
 
-   If the start address is specified, note that the start address of the
-   kernel will be aligned to a value (which is Arch dependent), so if the
-   start address is not then any space below the alignment point will be
-   wasted.
+   If the start address is specified, it has to be aligned to a value which
+   is arch dependent. For example, it is 1MiB on x86, and 2MiB on arm64,
+   loongarch, and 64-bit riscv. If it is not aligned properly, nothing will
+   be reserved.
+
+   However, note well that on some architectures like s390, unaligned start
+   addresses are rounded up instead, and the reservation starts at the next
+   aligned address.
 
 2) range1:size1[,range2:size2,...][@offset]
 
@@ -341,7 +345,8 @@ Boot into System Kernel
 
    On x86 and x86_64, use "crashkernel=Y[@X]". Most of the time, the
    start address 'X' is not necessary, kernel will search a suitable
-   area. Unless an explicit start address is expected.
+   area. Unless an explicit start address is expected. Note that X, if
+   explicitly specified, must be aligned to 1MiB (0x100000).
 
    On ppc64, use "crashkernel=128M@32M".
 
diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index dce9b8f3ae98..8a41b45b1e47 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -1061,7 +1061,9 @@ Kernel parameters
 			upon panic. This parameter reserves the physical
 			memory region [offset, offset + size] for that kernel
 			image. If '@offset' is omitted, then a suitable offset
-			is selected automatically.
+			is selected automatically. Some architectures require
+			offset to be aligned, and will fail to reserve anything
+			if the alignment is not cromulent.
 			[KNL, X86-64, ARM64, RISCV, LoongArch] Select a region
 			under 4G first, and fall back to reserve region above
 			4G when '@offset' hasn't been specified.
-- 
2.56.1

