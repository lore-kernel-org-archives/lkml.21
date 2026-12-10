Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890546;
	b=JaKptk876TBAXkeY2X/Hu74M+/JGtBC0qFZtzM+KTKiRaYbOVERC4pBB6thyNkFreefr
	 q/NRDmi0zm3gZ4yGAjFpgIAx3L97O/GIchVDwf5k7XygsFpzvyn70PB4Phzt63+EcSs0D
	 BUljdpX12q14aRbmWf3sbTU3N2n/qxx0/7UR4ol71xYWbV/dwj/rOm3dX4p87rQYNFu3f
	 7pzOQyjMELLkU3HtCPDl/6Gcd1Mp0YDjsOeH0ThxwHEKzb1GiWSi5oVhUgXm1bnDrPnUv
	 mXphibGZHke8gXQYYAhg+kwvWnMTxMMO7+p+zuopuvKOEjtddJGQizc0ui+c9boUHIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=uVWYR0sN5DPODkCicG29JS74ivjggjXTuLBFANtCMJY=;
	b=GmMz7iuPEXlzTqhuaGmZA7ZzQQk/BEQv9dTa/WHeB6OCtrQQyb0Fe4VZuS5Ilxb4TsCu
	 nzWEolVXUU9uJCBtKo4iuEtFn2MW71OCh8JNLQc2eqNKK3sCIhQPSv+irfn0HdSnG0oHa
	 fQKRikOz5vMlhHl6efhB15VCE9l8udlQRweBDm4DFewJwISBV9SbOKHY7ZqRI48PElW45
	 CTEOuePPCPGutUrRqJU83TdCZVtE1bMQdbeIRh0ynGDYLGCMdXvx/NC+gqJjU0gURA/Mh
	 YqsyRpYy/XnV9/WGRPl2krg7TESO6Yrd+FKhSpr/2oAz60vu3yvkTeaTMMJLCz+HcBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=s.okayama-u.ac.jp;
	spf=pass smtp.mailfrom=s.okayama-u.ac.jp;
	dkim=pass header.d=s.okayama-u.ac.jp header.i=@s.okayama-u.ac.jp header.a=rsa-sha256 header.s=google header.b=ILq7A7Ke;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D24A606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:15:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D24A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=s.okayama-u.ac.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=s.okayama-u.ac.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=s.okayama-u.ac.jp header.i=@s.okayama-u.ac.jp header.a=rsa-sha256 header.s=google header.b=ILq7A7Ke
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f052ae3c86so10971325ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:15:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=s.okayama-u.ac.jp; s=google; t=1796890545; x=1797495345; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:from:content-language:references:cc:to:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uVWYR0sN5DPODkCicG29JS74ivjggjXTuLBFANtCMJY=;
        b=ILq7A7KeohO1ktqVVXh8GyG83JVicehGBH2jFpL+OcXC7AWs2PumVGFY2wrC9JwT3T
         efijPhn/r3IepI7Hhr9hn0gbFbdGKTD3YPuIkDU/unZMa9C6kAxeIcDcIzzlfjTXw/qx
         YkB2xzpzQeKwo1zT4gRmwn0UbposJWWEo8r24=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890545; x=1797495345;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:from:content-language:references:cc:to:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uVWYR0sN5DPODkCicG29JS74ivjggjXTuLBFANtCMJY=;
        b=DEDQ4bHw/6NtnU3mGOqaEZfh7wSqhiqit9ZN/0K4Mp5FQ7hw/kfHOkCi68UmfS96xw
         5jFX6R2uPxIsiPkyzA1XJZ6FoXwvW4Yn6m5eLDYHvWlqZKqeOmT6pmxc4oPMDHChUVjc
         98BVrF7F0knTpBugoHdu5FeXnhoLA0LjW4rnkzEQ+2VRyuhz5qUbSwIb/LYQ8OGeTu+X
         T5atudVRp/M/sbn7fZyGu8naUKxClp1BDMyoiPY6hCLuUCa3AbGWyAxfZ5tPbg6p21a1
         XBCwIiiQhRu4x+ywvhNOdkhRq8QlIWBctWP+L9mX//npk7iB6vX2L5d0ZF8OTEBC1Bad
         tEWg==
X-Forwarded-Encrypted: i=1; AL+hErHFTq3UKN0NkaN7AbVszSffWh83UUQn1lftGTr9l0CLnHzi/GfkvjLw6X3+J7n/LEkvkOjFg2CvLx29fdE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHs9l5FosbJj6nvMmPioYqmx4Teg/3N+BDd7kCHs/sJMfV9ARMT
	fl8fIB4MpUThwlw3WSD5tCOVWCXxm8S+phLKMDjoiMt3XGXEizORdxKW2zhVHFJItcM=
X-Gm-Gg: AZFdTZdvyszHjpJjXo20niQFQE0n9cTAPM6BlzghTyhclYVfRS4QkiUYLgwPU8FOGrY
	jGJWvj5e5q9Ra/wA++hGjv3MJUOF+bSIRkKld7Qv6sDNQJa+V3tfP3ogdd1kIp35P4KkqrOpzRK
	14/B04FPPHCQF6VBpoNO0zAK8Hf93OPyfGaKi9fRsYvGGvpo/hbvnYaRn4qWu+9juW2yAEgBCTY
	jsYfchwxZ2z/yrFtNgLgidyVCcv6LK2J3CVjCPo6XJ8Zpy5d6ocWBFclR5r8QqQHUI7V1y65WcC
	7cqVM2GMjdlN8Xv2UzbRsGYAQtzmnUlalnULRL05InfDKv0Sgy4psMgkThGmNpDW1hIxZjaqL63
	hzaOz62ZEyDK8crW2QTKbyLxLK1iteBULzQOZ2gAnPWZoUO7Evh3UIdylpVr7HmnZzj8SEbZcIE
	zSe5RnyJLEzRjIMvPRTNqtLHm7KRw4A+NSHtvrQyXUcSAIz91PJsgL9FSpFFrbGi0ZJhi5XT0oK
	1HUonLroI+PB/p2DJ7+R/cFev/7cG5Gen0ipeQXbB8C5Um5zqxfYfAGcNnK8KnxmD2HYWbXZq0y
	1JdP5NInMiexY/3C+sbjRi0DCOmeocq6io/f0AG/gVmXHuwNB9WYzTI=
X-Received: by 2002:a17:902:d511:b0:2e2:d09f:d770 with SMTP id d9443c01a7336-2f42c577045mr58625315ad.26.1796890544784;
        Thu, 10 Dec 2026 00:15:44 -0800 (PST)
Received: from [192.168.1.85] ([150.46.201.39])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f9584sm33707715ad.62.2026.12.10.00.15.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 00:15:43 -0800 (PST)
Message-ID: <82172ce3-325f-4c21-bd00-7511ad337729@s.okayama-u.ac.jp>
Date: Thu, 10 Dec 2026 17:15:26 +0900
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
Subject: Re: [PATCH v2] x86/tsc: Require a deviating refined calibration to be
 reproduced
To: Alexander Warth <alexander.warth@mailbox.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org
Cc: "H. Peter Anvin" <hpa@zytor.com>, "Paul E. McKenney"
 <paulmck@kernel.org>, John Stultz <jstultz@google.com>,
 Stephen Boyd <sboyd@kernel.org>, NvD Ss <nvd210@gmail.com>,
 linux-kernel@vger.kernel.org
References: <20261208082825.2965621-1-alexander.warth@mailbox.org>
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
In-Reply-To: <20261208082825.2965621-1-alexander.warth@mailbox.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Tue, 8 Dec 2026, Alexander Warth wrote:
 > In code v2 differs from v1 only by the new log line; Ruka offered to
 > test v2.

Hi Alexander,

Thank you for posting v2 and for clarifying the remaining watchdog
failure case in your follow-up.

I have completed testing v2 on my Ryzen 9 5900HS system.

Test conditions:

     CPU: AMD Ryzen 9 5900HS (Zen 3, Cezanne)
     System: ASUS ROG Zephyrus G15 (GA503QR)
     BIOS: 418
     Microcode: 0xa500012
     Kernel: Ubuntu 7.0.14-based (7.0.0-44.44~24.04.1)
     CPUIdle driver: acpi_idle
     processor.max_cstate: 8 (default)
     ACPI C3: enabled
     HPET: enabled
     Clocksource watchdog: enabled
     Secure Boot: enabled
     Boot target: multi-user.target

I performed 15 consecutive warm reboots using sudo reboot on
December 10, 2026.

For consistency, I excluded the earlier successful test on
December 9 (v2-01) from the following results, since it belonged
to a separate test session. Only v2-02 through v2-16 are included.

All 15 boots discarded the first refined calibration sample,
accepted the second sample, and retained the TSC as the active
clocksource.

Summary, including the previously reported v1 A/B tests:

     Unpatched:  0/5  boots retained TSC
     v1:         5/5  boots retained TSC
     v2:        15/15 boots retained TSC

Detailed results for the 15 v2 warm reboots:

     First refined sample discarded: 15/15
     Second refined sample accepted: 15/15
     Rejected frequency: 3299.129-3299.476 MHz
     Accepted frequency: 3293.811-3293.814 MHz
     Mean accepted frequency: 3293.8123 MHz
     Mean retry interval: 1.024211 s
     TSC instability messages: 0/15
     Refinement give-up messages: 0/15

A representative log from v2-02:

     [0.000000] tsc: Detected 3293.895 MHz processor
     [1.519539] tsc: Refined TSC calibration 3299.251 MHz not confirmed, 
repeating measurement
     [2.543289] tsc: Refined TSC clocksource calibration: 3293.813 MHz
     [2.543323] clocksource: Switched to clocksource tsc

The new log message directly confirms that the first refined
sample is discarded and another measurement is performed.

I did not observe the post-calibration watchdog failure described
in your follow-up during these 15 warm reboots. The current
clocksource was checked after at least 60 seconds of uptime
for each boot.

The complete timestamped logs and test conditions for all
15 warm reboots are available at:

https://gist.github.com/mimoex/78b09e2b2c7c0b3269f0cb95d6ba5c91

These results confirm that v2 addresses the observed refined
calibration failure on my Zen 3 system under the tested
conditions.

As in the previous test series, I used a shell script generated
by ChatGPT to collect the logs. I performed all reboot tests
and ran the script myself on my own hardware.

Thank you for your work on this patch.

Tested-by: Ruka Yoshida <p5cn97m7@s.okayama-u.ac.jp>

Best regards,
Ruka Yoshida
