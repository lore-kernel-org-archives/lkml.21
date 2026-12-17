Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797480519;
	b=vK9bu7ZRUwzh8iuNGdjc6j5Y/d97BhFrgeaXnUig+ucgw+tmUI+CkCHJw/6CDXrWBFFZ
	 evaW8PO459+DzbGTOUGpV1vdVLDFn5YoZkr2eLe0OQDHE53VA3GBfIgMYrXyI9aKnddaE
	 V2BCKP3trmo2RkP25Pxjz0DxaeRhTicZYw9v6iAQprSk1LEHf5ZXOXPjuw+omS9hoie2I
	 583bXoedyWsUtUEqa7k8y2Y+b6snFeeaBTd9cvXR0HYoAfenN7W+RsQTHB9dmvxMtKjY7
	 HCdEKFiQCjkDaZyCPTPHRQFiXMXrmnTT9lHylEMyptP8ZCwuTYwH+Q0tTwgRjaR1hAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4plb+CBzloSqVQwNzGnr7UMrTNezOW22EK3b8abYqc8=;
	b=tt8Bc/WzYBElgddiIptb6cD9Zw2fW0a2NSREXqM2MDl6S28NUfLNhS0cMWzeMVWCqwqK
	 mOOhUjyTgZVJEZuICWLv9KcN7RL+gN0Odr724rJJt+1Qg6h4x66n7zwRJ92lMM70iOp2I
	 GabV1gOXLWMX6WIgpxUfmZ+29NBqkRkpfLSzQTpHxkV4P+F9b77/ed1Vzfx6h4R1IFoH1
	 RwMdGNdABOzCgIcY/Gx8onzNHz4JVXhqIb9s0MVx0+/MrG0oCjm0f/f3Al6ZDGVZstLz/
	 NbDZqFDRJiDpfglU8qSRaIdBIppZiccNcSmKs8nJQEzNAvyP3Oy+Z3l8BZVi+SgyU9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BeiKpsp5;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07F3D606A322
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:08:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07F3D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BeiKpsp5
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so297841c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:08:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797480518; x=1798085318; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4plb+CBzloSqVQwNzGnr7UMrTNezOW22EK3b8abYqc8=;
        b=BeiKpsp5HSauGM6h7gGuLaMZsiI+Tf0VseqVgBCywc6+XZTUCEgEvTzDfIExAxKO6K
         eyWWd5alAJ3JaQ49MtIVDsPnnZsEXYfodiBxBwEh71JR9tjBPfe873sQIeCEQMTdID5P
         4R6sckbbamJWu93akH+TdLQXSB0OcwxUrI9vtkbFdNTBe3SyJ5jtODup+3ajjbnnxpDs
         Cuc6eilDO7cZShFT/rABbdxkXya5dn0Fa0k1BK7toCYBbCpWL9UBe/5cUjyPEXLdIl2X
         BoQDoqBdHQ0d8uCyk1aVVqRHd6//unO3xpwVQeiV7lu/b7DJbDKgdt7cOhYJOkIXDwsq
         YebA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797480518; x=1798085318;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4plb+CBzloSqVQwNzGnr7UMrTNezOW22EK3b8abYqc8=;
        b=JOPHZekGPkry/2LE7nr15YCc3YyXa7SlpRmGHs8PYPzr7DSs9bWIna3BSLxXA1CLkz
         d0J68LYDY5ZUKSCZYPgt8MrQuDcAdMm9BT9O3c8r+9Mx023B5dXKEDowVhZNmrvarPNz
         mTPlfYy9u3J83fmEvRfrkXlkNRd0dA+boUQqNX3QuQTcmGI3vIb47fwow/nCAv6qmDph
         0dHtLhcXw1FbbWTgww3sLHg48ZjhydiY2ADCEZdszhz8gxiufP4paQMrlMNiHgvxIu+e
         dLfns/oGsb3L4CAoFj+KNy2yjp3Kh5nYTNqgwbcX1q/QMxUo/1PWNGCXCWEONjEw2Nx3
         nRnw==
X-Forwarded-Encrypted: i=1; AL+hErGbQPv5fEsA7EQ+4KGTCJO/vFi9A7ZsO80+g8cypJIHIT4nfPG3S1X3N5ZH+48NpJkdve7R4dmpKN39ieY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPARrEVribLIg9dLnBwb4t0H6ObhTsw1cY4m7u1qRdaiLzL93I
	2rfNo0mqTPSnQghndrPRyUq4CI9nhAIofJoIEdyIR3a393j+CUsZL2jy
X-Gm-Gg: AZFdTZc+4eux5IgVbMsCzRYD2AEnJVx1hIiDf+mECwd+mx+G4wjDlhSpcmH0+pbCO7k
	/0JE9RoODrSFIAM7dDstGfIQ/rFRQV4Sahr+3KAlWp4vnOZQ0D7WmGHNmgg7Fy6b+g9/ZgX30IY
	WEQn45NO0ckmeuucraBj+dykzl+orf2UtILFB0bf85fAWxlb1SE/w7/YoL65+OBbGz6lTa9K0vp
	1B4+0ITSiLecrOUIdF3TngAHrHXJ5MSDE2eZKhbU/Kh3Fh+UEzxy9be6tn1tyKfXeQu6BNJ007T
	l/J9TDspI55buwYzZhAGJ+LWlE+xIrxXXEbeLdnRtvfuN+ISWcs5T7lOUgxdFxepIkPp3NUEanx
	6c6UStj8ldErMmF4n/qCeNTrHGKCytWAd/uWN/CesL7ZsWzxZto6u4Bb5xBUQniVnssicrwgIry
	ZFeY+emJfeTdmIvjIdNUOmzMpewzWXNEgwDEx57Tqr2FoyJNmt9saXIHMDy1RFUbQ5Vgd5rUrIe
	NBL8BJE2l59MNHCDZy85EVKxGGX1YXP03cNmGbdSfYVauH+y7l2pkL/aoM80MwgUAaZFdZq5BL1
	NAPRFtczvjoOq5eeob8VFVRVyGVmOJ7/qMz0/Tbi9m4j8hvAOsNgU0Psji2rzlvJFvjd69WyOJ4
	M6SRVApaJ38EEfWLK8mBkN3XAfoj7mHce7a4orZK6kqYKVw==
X-Received: by 2002:a05:7022:b188:20b0:1b6:1eb8:cba6 with SMTP id a92af1059eb24-1bc086fd46cmr514789c88.15.1797480517974;
        Wed, 16 Dec 2026 20:08:37 -0800 (PST)
Received: from [192.168.10.126] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm14807371c88.3.2026.12.16.20.08.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 20:08:37 -0800 (PST)
Message-ID: <98e7beaf-9bd2-4127-b015-3d96731fc71a@gmail.com>
Date: Wed, 16 Dec 2026 20:08:36 -0800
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
Subject: Re: [PATCH v3 0/3] MIPS: SiByte: Add HW PMU support
To: linux-mips@vger.kernel.org
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>, James Clark
 <james.clark@linaro.org>, Thomas Gleixner <tglx@kernel.org>,
 "open list:DOCUMENTATION" <linux-doc@vger.kernel.org>,
 open list <linux-kernel@vger.kernel.org>,
 "open list:PERFORMANCE EVENTS SUBSYSTEM" <linux-perf-users@vger.kernel.org>,
 "Maciej W. Rozycki" <macro@orcam.me.uk>
References: <20261116173843.911523-1-f.fainelli@gmail.com>
Content-Language: en-US
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261116173843.911523-1-f.fainelli@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 11/16/2026 9:38 AM, Florian Fainelli wrote:
> This patch series resurrects the SiByte HW PMU support which used to be
> supported with oprofile but was later removed.
> 
> Changes in v3:
> 
> - Use boot_cpu_type() when identifying the SB1/SB1A PMU instead of
>    current_cpu_type(), avoiding a preemptible-context processor ID lookup.
> 
> Changes in v2:
> 
> • Preserve usercopy fault state during callchain unwinding. Save and
>    restore current->thread.cp0_baduaddr so faulting unwinder reads cannot
>    corrupt an interrupted usercopy’s recovery
> 
> • Balance PMU event initialization cleanup. Release resources exactly
>    once on initialization failure and install the destroy callback only on
>    success. Also check event type before rejecting unsupported attributes,
>    allowing unrelated events to fall back to another PMU
> 
> • Keep disabled PMU interrupts masked after EOI. Add an SB1 IRQ flow
>    wrapper that reapplies the mask when interrupt work disables the last
>    event; the generic CPU IRQ EOI would otherwise unmask IP7 again
> 
> • Fix a documentation heading underline in sb1-pmu.rst (Randy, sashiko)

Ping? Does this look good enough to be applied through the MIPS tree? 
Thanks!

> 
> Florian Fainelli (3):
>    MIPS: SiByte: Wire up the CPU interrupt controller
>    MIPS: perf: Add SB1 userspace callchain unwinding
>    MIPS: perf: Add SB1 and SB1A performance counter support
> 
>   Documentation/arch/mips/index.rst       |   1 +
>   Documentation/arch/mips/sb1-pmu.rst     | 162 ++++++++++
>   arch/mips/include/asm/mach-sibyte/irq.h |  10 +
>   arch/mips/kernel/perf_event.c           | 110 ++++++-
>   arch/mips/kernel/perf_event_mipsxx.c    | 397 ++++++++++++++++++++++--
>   arch/mips/sibyte/bcm1480/irq.c          |   7 +-
>   arch/mips/sibyte/sb1250/irq.c           |   3 +
>   include/linux/cpuhotplug.h              |   1 +
>   8 files changed, 666 insertions(+), 25 deletions(-)
>   create mode 100644 Documentation/arch/mips/sb1-pmu.rst
>   create mode 100644 arch/mips/include/asm/mach-sibyte/irq.h
> 

-- 
Florian

