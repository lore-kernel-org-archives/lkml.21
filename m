Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796285545;
	b=lV6IlZhsEB/Cjgz84J3giT45rOKS5GLEsVv2w02wU2Ly4mg3ScZXF+1asAOP9RLPXASq
	 bZz4qJIKdXEnk89XsIbrnyE5SGra4UNGhomunILORiraEK+qSKr1uPDmg+RbEWoED8xTl
	 GK9/GSKHpyN9MQ+vM4XO7IQa8r0sFdpWgjh14sW72iTlgcvU/zaEN3I/1CDBUwlFvLYoO
	 96rfzJibST0zcy5S1ilWEUSz7SFMYQtDdszC0FMxxtO04TIllyvQ9V/0iQd8yJPsEOYQH
	 awUJZzim5hQKSuFLR9VHzFgd/hPiARqxnyq5in6fRJcCQs6N0XysXq4ef9uWNfNG8+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796285545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=xkNu5h6lO1v+nuwP8ECfgg1E4/cqra3i9/tintWjU6U=;
	b=p7usaa2avWAlR21sJGYLvh/XU97OZsniciepzrMTBmRppnrdqLfL6q/tykEEuyMsJn90
	 j7/BF1eTi4uyy5ko+IPCodzWfpwvYdAwdESiMNbXI0LrF6JHslS7jha9udpW/AQqelp6J
	 3jCQn2/n3Rz/3i0eL4pd6SFpoYtGtKtVZOF5Xpa3ZvoG+Brd6E3AgqdnuLqKps46mWV4Z
	 rRcrjFKYMwNJLRh7w0/mg2DXKOqiggZ7dLUR2LYlRQNCiWmyoJtH5Ms9xAll0Sm9oR0rp
	 8XmXyZLrVYvXsCUyvmMyjSHYH3QvpvSuFINNTu7guiy6xLBq6RQgicawbhMserYfFHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=s.okayama-u.ac.jp;
	spf=pass smtp.mailfrom=s.okayama-u.ac.jp;
	dkim=pass header.d=s.okayama-u.ac.jp header.i=@s.okayama-u.ac.jp header.a=rsa-sha256 header.s=google header.b=PKB2Aic0;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A1FF606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 08:12:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A1FF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=s.okayama-u.ac.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=s.okayama-u.ac.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=s.okayama-u.ac.jp header.i=@s.okayama-u.ac.jp header.a=rsa-sha256 header.s=google header.b=PKB2Aic0
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f04ad2c46dso83274475ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 00:12:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=s.okayama-u.ac.jp; s=google; t=1796285544; x=1796890344; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:from:content-language:references:cc:to:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xkNu5h6lO1v+nuwP8ECfgg1E4/cqra3i9/tintWjU6U=;
        b=PKB2Aic0HxJ4Scpze/u+mWxINHP8TSjj1lLVMFjPu6oWS+ykdFDY+0t3n5r5UCXM2s
         qxNPQvZvYzamy9hvfG0VHZxrZkot7MtNgu1nBEBOn47BIam1FUmVMQxkNZXr9aVtuQDL
         AWGWiKdSzyFlrGCxd7ppMZG+ZYZ7yml4n2nKo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796285544; x=1796890344;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:from:content-language:references:cc:to:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xkNu5h6lO1v+nuwP8ECfgg1E4/cqra3i9/tintWjU6U=;
        b=jdBLkDrBPjotfn6NSjm6eMIFIw2MUo3vY+cluZ5cMcaKG7ShwAf0odyVmw5GMCoYOo
         QvlHkckxqLm6voa8gBaEtAGqF7o7fFeNcrkqL66HK90r6uB/E5DTKBEtOrm+JRrP7W2b
         9/UeTyoTvzSkShRQ3JAOkXz8K/V4GsX6x1RVPLin/N2EQkuXuPXvcMd/1q61u8tJ9W8s
         7KjBvJXp+6xAeXkXbp/HYLgSvqAHzNjl9D84CEuceOJ9JO+pe7SVpAnOGywuF2IJmWM9
         AU2qSk9rb4CZWbMNwyL/s0wahSGoBbmX+gvnW0iYkD6mnwT/fj9qM2PRl5rBDYYxB2Vw
         UzhA==
X-Forwarded-Encrypted: i=1; AL+hErER75/Ty7u43HW9pUN80uh2dwAtGJwheLgywbv5o8wg72hFks9Cv8qitqFv+G7IrOru3gdfOZGPH0EmKyw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/czl1ceQcFRb8MnWszDJ4iaRic86Q4y8ltBHDw0EoTzOiYaGv8
	l6CAKfgSXDZ9Z0M+YV+SbWJpCi58HJDKG0RpRFVRpzqRjKX2NeKUIGq4PLAKJz1xWLU=
X-Gm-Gg: AZFdTZfhrCZv5VoaycLvmynW76qySOr+Nj8psfW6arvA2n/o3m/DubWo60Lqj6ZSPdM
	Ta6zQSEokqoIB81bh0P47r4n3HprxnW7XjauW9zLyI4YNYjUyMKqwU64Ru7A900Q4V6ZwYUaQ0G
	WZ6qUsjscVFFZqZrW5rPozJn7s7H8gELhxsdiLr3DgHvma5ncEYEtlc+WlcefCMrWpPmqIvIsRw
	9d4OZAzU/ef6+f2x2TEp0ogYQ+bgztpoekK07N7tlQt5cLsbvCkUdo5W1WEz7pUQ8Iyea375MXh
	8hvUH3ulrhQiBSfnrjTmOWR/sJE0qtqYwz+wRMraBioZxFtDI1not/1QcaWimL9mkNU71vZ5rkT
	wbQuZIqdqGXIDaABX8UmoqZUDMXUMpC2UtynXsTh2KZP+vz73gyZwVAjfawJ8CIYU29+bhbpRre
	29uqpaSYmyyCyhT7Hf3124zjz/KPamSCC+y3XBveCjLGFDFWJw/kRPuCFjp83NNHNZ6jFkpjvWO
	0OxiJH/GthHapsZkmwRL843n0dpd55M5bqG9LdLhEAtbRwZbuK0w+ychuRItfGOSp/9FlO6rUfL
	QegNwWByf0DTQx0udcbNQIqv9JVqm/xqnqKuIyKOlE7jolm/SMxbLA==
X-Received: by 2002:a17:902:ea0c:b0:2ed:107a:4f5d with SMTP id d9443c01a7336-2f03ef5a0a9mr494649855ad.1.1796285543782;
        Thu, 03 Dec 2026 00:12:23 -0800 (PST)
Received: from [192.168.1.85] ([150.46.201.39])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0b8a43768sm156589705ad.31.2026.12.03.00.12.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 00:12:23 -0800 (PST)
Message-ID: <6f02a36e-b399-47d7-a7eb-18e59d667a14@s.okayama-u.ac.jp>
Date: Thu, 3 Dec 2026 17:12:18 +0900
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] x86/tsc: Require a deviating refined calibration to be
 reproduced
To: Alexander Warth <alexander.warth@mailbox.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org
Cc: "H . Peter Anvin" <hpa@zytor.com>, "Paul E . McKenney"
 <paulmck@kernel.org>, John Stultz <jstultz@google.com>,
 Stephen Boyd <sboyd@kernel.org>, linux-kernel@vger.kernel.org
References: <20260922091740.344611-1-alexander.warth@mailbox.org>
Content-Language: en-US
From: Ruka Yoshida <p5cn97m7@s.okayama-u.ac.jp>
Autocrypt: addr=p5cn97m7@s.okayama-u.ac.jp; keydata=
 xjMEawD+NRYJKwYBBAHaRw8BAQdAmBxQKfVnxLsVNlFl/awgcaJZhGewIruvUBYHSeUYyOTN
 KVJ1a2EgWW9zaGlkYSA8cDVjbjk3bTdAcy5va2F5YW1hLXUuYWMuanA+wrUEExYKAF0WIQR6
 47DyYGg68Isa9ODJg+5N1SUP0gUCawD+NRsUgAAAAAAEAA5tYW51MiwyLjUrMS4xMiwwLDMC
 GwMFCQWjmoAFCwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4AACgkQyYPuTdUlD9KctgEAyww4
 qfeJARdWLH+8hYKjwxHsfYAtejUt1BPN0Aqvq4YBAIzsGLyhNHxQI37F6uUYUgW21QcSVzms
 Z2SWOM0FtiEPzjgEawD+NRIKKwYBBAGXVQEFAQEHQK7j6fDGeLtow+6TLQ/WoqCTzerblBEZ
 /DOiSoOXbPdOAwEIB8KUBBgWCgA8FiEEeuOw8mBoOvCLGvTgyYPuTdUlD9IFAmsA/jUbFIAA
 AAAABAAObWFudTIsMi41KzEuMTIsMCwzAhsMAAoJEMmD7k3VJQ/S7+IA/3iUq9vghOAB+KoD
 CizxBcZCES6/BXUCbe0sd5gLxjjtAPsEMzJAjajBdSFjmF/gQoD01lj7wZ6HemIfp8sXOo6J Cg==
Organization: Okayama University, Japan
In-Reply-To: <20260922091740.344611-1-alexander.warth@mailbox.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Tue, 22 Sep 2026, Alexander Warth wrote:
 > Not tested
 >  - One machine, one model, one BIOS revision.
 >    I have no second affected system.

Hi Alexander,

I have reproduced what appears to be the same TSC calibration issue on
an AMD Zen 3 system while investigating the reproducibility of
post-quantum cryptographic benchmarks.

My system configuration is:

     CPU: AMD Ryzen 9 5900HS (Cezanne)
     System: ASUS ROG Zephyrus G15 (GA503QR)
     BIOS: 416 and 418 (reproduced on both)
     Microcode: 0xa500012
     Kernel: Ubuntu 7.0.0-44-generic (based on 7.0.14)
     CPUIdle driver: acpi_idle

A representative failing boot:

     [0.000000] tsc: Detected 3294.109 MHz processor
     [1.712331] tsc: Refined TSC clocksource calibration: 3299.119 MHz
     [2.667337] Clocksource 'tsc' skewed -829645 ns (0 ms) over
                watchdog 'hpet' interval of 515632992 ns (515 ms)
     [2.667364] tsc: Marking TSC unstable due to clocksource watchdog
     [2.668009] clocksource: Switched to clocksource hpet

The normal refined frequency is approximately 3293.812 MHz.

On my system, processor.max_cstate=2 also appears sufficient
to avoid the issue.
My preliminary boot testswith BIOS 418 yielded the following failure counts:

     Maximum C-state    HPET enabled    HPET disabled
     C1 or C2           0/5             0/1
     C3 or default      5/5             1/1

With hpet=disable, the kernel falls back to acpi_pm instead.
Booting from power off has also avoided the issue.

I also investigated the practical impact on cryptographic benchmarks
using a locally optimized x86-64 implementation of HQC, a post-quantum
key encapsulation mechanism.

Upstream implementation: https://gitlab.com/pqc-hqc/hqc

The measurements were performed by switching between TSC and HPET
within the same boot, using the same executable pinned to CPU4.

Median of four per-run medians (ns/op):

     Workload                     TSC         HPET
     Empty interval                20         1397
     GF(2^8) inversion             70         1397
     GF inversion (batch of 256)   44.91        50.20

For HQC-1 decapsulation, enclosing two clock_gettime() calls within
the RDTSC/RDTSCP measurement interval increased the measured TSC
tick count from 283256 to 291654 (+2.96%). Measurements using the
TSC alone differed by less than 1%.

Using strace, I confirmed that 40,000 clock_gettime() calls resulted
in zero system calls with TSC and 40,000 system calls with HPET.

This additional measurement overhead can obscure small performance
improvements in cryptographic implementations and makes benchmark
results less reproducible across boots.

I have not yet directly observed a TSC discontinuity. I am currently
building an unmodified baseline kernel from the matching Ubuntu
sources and intend to test your patch on this system.

Is the September 22 patch still the preferred version for testing?

The experiments were performed on my own hardware, with ChatGPT
used to assist with the investigation and benchmark implementation.


Best regards,
Ruka Yoshida

