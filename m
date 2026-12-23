Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797987822;
	b=JPtFrD7J4PvDvJ4ZElFqYuDeKAhmKFiWeAbLdNos0E/+kUSSBRzMZhQ2cOVxK8kw3m2r
	 pnc3HDR4yxjQRTXH3ZWqDE71XqISoC8TIu5tf3OKi7RuKou5A9IUJcc28p1zF2XQk9Mc2
	 nDh9CRXhlw3GtVoVMJGDL9zg4RAuRBE4wCGpUpXn8Dv5PbBScAgvfj4tnY6hd4O5BmMgd
	 PS2JGDOp8BlbJEEfugNoiZAt4LDoaqGOxgUQjCGdK9M5Lm3trnTQW7dWmMfcpSGxm+51Q
	 JQIru2xkEnEi5Stt3XDj9XHLaDxh3vhspHNFRSIMT6dz/+X7RqXF3HfYdr5xfPRBokA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797987822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=qL/xE5YnOZ9GYrB6C++Oa4VcpSj2fqXSbBclHKWj3Po=;
	b=wYJUxkKEOv0/Ec6LYBcCkfcFup7ydY3Chjl6nUPSQPn5tXWvbeZ7YGMM9mHuUoHic49s
	 4enLorME3yS1/XLQrz5GhvkCoufwDPcorfDmabHTosoTBT3bfahkZn+sDvBIF1wN4PWWg
	 TqSosfLGJPrrfeNFCLimQiJCHCe9GS2kAr32e3hLoYObriEEhS0uo5zTpcYAdvBEknQf5
	 RisTESufOJ2OoPVlq/A2g3fK/iQ83ZHidFhwETEYl0rz+dUr0yc2qwanVQVBZjz4lCZJO
	 mgpck0sahHxCtthvITK+sAwEWaMfctXfgNQqAGhBA6GOgBhlaQN8ilI7yFj6SxTZkHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=voO27zwS;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26412606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 01:03:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26412606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=voO27zwS
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38431138772so1642756eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:03:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797987820; x=1798592620; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qL/xE5YnOZ9GYrB6C++Oa4VcpSj2fqXSbBclHKWj3Po=;
        b=voO27zwSCVvXhkBPg2pZi3uJJ+U5jBU7hcUaUrW+jqmyqHTB5cpOwFTj6QBd4ZvBfl
         g/6GW2MpzD1UA1qmHciWV/kRFTbmf8doO6PuoZCzEHFhPML5+JT0aTR54j5Ebx82N24t
         4GFc571YMTyp6heeNY9QlfqAt9VbLjsZ9YfB7kSzuFKXOltHHSNFenQnn09NsQUhv4QQ
         Yw6Mi5ISCso+i/qxtZYjHvEvhTQrojCHbB5Vtb++nXTFpk29H4nLs01X5fumpcu0qkR0
         5zkRgpV98Xv4wxL8qNRISX9BBr4wpPRW4K+VncPZyJPe1rOoDYUmtHnSaaAioIEAImq7
         1J7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797987820; x=1798592620;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qL/xE5YnOZ9GYrB6C++Oa4VcpSj2fqXSbBclHKWj3Po=;
        b=BlqF7b54OD2EGqab9kTDXV7dXa8PMGBCiiVctX20VNkW8exDuGYoxJZz1oocLVtdzY
         GBzpDuS4LqPqn59TIkLKBp8w1ny7Nten/ajY/S3QS+tlOTOoEqFnKqiOvOAe/3xFCi3y
         Exno4Tflrv5LdlyejSrrA6ZMCCZHuMok+kbaj6igszq2g/t1qNfGeaxwhajx4HkZJpiI
         Ioj6pJSJHReyPvIuzFFfmaHLmu0GLjYtM2JV2SMjDy+szSjvzlmjUHCDfhkC+A5xvnfj
         IPkwSNoPUQph6bo8MvN+gcQzFlFhWNp2uUNedaER4Cur1KZzyispMImX7eDQBpkBklgf
         IVZg==
X-Forwarded-Encrypted: i=1; AL+hErH4TLPvLEv5JlG4QcycY+M/yLDH0UpRtnjqjnBRgo/aBuzeWHUHXsu8HGHrET+z0xVcjV8EtVE3MGKmYWc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4uLaIiiPJGlIv68f2dLbtpgexuvqeJhDin6u3ZCqDTL1q2rv/
	bgIMUsuSmx1LGUm36Z8V6hbY4KyQJkzegnzN8HxVdGMX00KpIti9Cvd9NS+nQQ==
X-Gm-Gg: AZFdTZd7Fwg0qgjx6SjJbx0AgjuHpHlqV/HrPuaSbPPZuOL5x6HlvdBkz2gUR+/uxTN
	rvGqqZ7zv92GIXCzGAB68kKolOj6dRgGFhOu06tKc2yYGTLlYejL1/ss7DDEbrwnta1rG7pA4ub
	5behMwqQq6Knt8MNKhGkLjEJGtIs5ORztbjFSpDBq13w9H7g4ln1bnD9liFhA7+Pt16Z3CBU6H/
	/d0ABx0op6c8tf6QQspRcCrD5ABV/JMIzbMOhUlIWSSyrwVs+Os7JUKkQmzgNCQmkEbh1Syn1Fa
	1b7NU+Y/H16A3PWYifwxNeeNCaAZQgrK1hV8ADMUuVpHafoIMivCpR3LH2FfD0ATbX2ZB1d0zdr
	gn9N3IpSKLRxYva9ZBsCP8b1NyLEQe43kuavH06d2uU8aDtm72E6ElE4OozcobopCGeDNG+yihC
	1zmOptQhQyWN4IcEov8k8CG3DdeQENxV5wioE/KC9tbzkeklyBKc93MAarjc9QhPhJYPhAo3s3u
	zOZ1zpv8zxjyeRD34oK77lmqhhqTlEq+mLIUNu8AA9vhaod/AGByD11TSbe7OiF+9Ei7UOOaGlR
	ddEG0o+cK9qsvx9ivay9SDvNHVH7Qh/eqGNfDkIvdjxyuJvjeXoXmlpTUuLsjXRe79jqdoaqhxD
	o7d9lNZ+C3A7bp3l238/nI19Y
X-Received: by 2002:a05:7301:3f16:b0:387:cb1:2214 with SMTP id 5a478bee46e88-38b2790d954mr4979333eec.22.1797987820121;
        Tue, 22 Dec 2026 17:03:40 -0800 (PST)
Received: from [192.168.10.126] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a363e7csm37058729eec.17.2026.12.22.17.03.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 17:03:39 -0800 (PST)
Message-ID: <9936c351-53f6-4b1a-a5e3-f4264c70a005@gmail.com>
Date: Tue, 22 Dec 2026 17:03:38 -0800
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
From: Florian Fainelli <f.fainelli@gmail.com>
Subject: Re: [PATCH 00/21] MIPS: add PREEMPT_RT support
To: =?UTF-8?Q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>,
 Paul Burton <paulburton@kernel.org>, James Hogan <jhogan@kernel.org>,
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>, James Clark
 <james.clark@linaro.org>, Dengcheng Zhu <dzhu@wavecomp.com>,
 "Maciej W. Rozycki" <macro@orcam.me.uk>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Kevin Cernekee
 <cernekee@gmail.com>, Jonas Gorski <jonas.gorski@gmail.com>,
 John Crispin <john@phrozen.org>, Petr Cvek <petrcvekcz@gmail.com>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>, Wu Zhangjin <wuzhangjin@gmail.com>,
 David Daney <ddaney@caviumnetworks.com>, Atsushi Nemoto
 <anemo@mba.ocn.ne.jp>, Huacai Chen <chenhuacai@kernel.org>,
 Paolo Bonzini <pbonzini@redhat.com>, Sanjay Lal <sanjayl@kymasys.com>,
 Kevin Brodsky <kevin.brodsky@arm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Andrew Morton <akpm@linux-foundation.org>, Qi Zheng <qi.zheng@linux.dev>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, linux-perf-users@vger.kernel.org,
 kvm@vger.kernel.org, Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
 Gregory CLEMENT <gregory.clement@bootlin.com>,
 =?UTF-8?Q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>,
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, stable+noautosel@kernel.org
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Théo,

On 12/18/26 12:42, Théo Lebrun wrote:
> Hello all,
> 
> Working PREEMPT_RT support has been tested on Mobileye EyeQ5 and EyeQ6H.
> They have clocked a few hours~days each, running part time with runtime
> checks (to detect bugs) and part time without (to measure latency).
> 
> Cyclictest worst latency numbers are good, going from 12ms to 115µs
> worst case on EyeQ5. EyeQ6H goes from 35ms to 190µs. System workload
> was a mix of idle / hackbench / mbw / iperf3 both ways.
> 
>     # cyclictest -m -S -p90 -i200 -h400 -q -D600
> 
> Please note that a good chunk of this series is not strictly required
> for *my usecase*. The goal was to make a read-through arch/mips/ and
> fix glaring issues. Hopefully others can test and report back; I can
> give pointers to anyone unfamiliar if needed.
> 
> Below is a list of patches. A star means it is code I can run on my
> targets. The rest is all theoretical (because platform-specific code).

I gave this series a spin on a MIPS creator CI20 (JZ47xx), Sibyte 
(SB1250), Cobalt Qube2 (RM5250) and MTX-1 (Au1500) and there were a 
number of fixes that had to be done to be able to enable PREEMPT_RT, I 
could submit the platform specific ones. You probably need to take this 
on your patch series since they are not platform specific:

MIPS: cacheinfo: Use the CPU passed to the cacheinfo callbacks
MIPS: mm: Read the CPU number with interrupts off in R4K TLB flushes

https://github.com/ffainelli/linux/tree/mips-preempt-rt-fixes-upstream

Thanks for doing this work!
-- 
Florian
