Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349297;
	b=VAEkeaBdDnBxM4a4bjmNmiszrDg0GQGwMMe/9Eeoys8Q+y/sBQkY6OaHg82iOCTkcxYe
	 xtWjyvjBB04xNdhbm2W3Fg/S9hjmy361IUaokgCwaU2kxln0QprH1qaOlbOaXZy9zNWVE
	 eKKW7UStirv1eOP5yLUV1KgOwb2ye3PkzFkSeqTiAiFS5U2dhs8v3LSR2wWmrETCAG1qf
	 znOHqHs4RvuecCIfmEpFBsSASyd8dm5MfvoNt+7pnWQ7EHxF9+50bKg0KHoTCLwDB/dr1
	 xhL/SotTYyrS/nEUfVaEQJyHeQM3zVLRBzI2mA9pLZFwlDkI2VuI6w1XizmOv2EgVbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=wr1t+pFcYsvwNlgIvSE8RM6hSwBBfwFZ7kQFrOQlMHk=;
	b=J97/+ah/bpmHV3b19HtMC0eVIztzlTss+v1vQZBRbzNkt46GhtGmp9DA0wO5fFcdAext
	 R3E8YRnXeB84PP9ERm7aisTRanX20kBkUqymBwmK5zmEFmCpWU2gst9hcz1Jm9C+qx8OK
	 5eCID7Vm5dKYUeunTpG4vYdSvNBhXDGWDDwupYBGlVsXa8tQjPldhwBaoSIbm6oM4IIwY
	 G2rQ54b3Ga64mN0IhPy2VScy6O2m4WXw0tyCO1wt0I6eQLRIZWJnSWiPp8N5kwo7IyO3j
	 JOSdulFqWY6F1AmUYTpNH+fURw6/hRtz/jZIozdOM+/lVHIv0wesujThai10ECQpyhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NL9nvOp7;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE563606A329
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:41:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE563606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NL9nvOp7
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso8503365e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:41:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349295; x=1797954095; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wr1t+pFcYsvwNlgIvSE8RM6hSwBBfwFZ7kQFrOQlMHk=;
        b=NL9nvOp7s/7pVCmK0o92fy/U586wtTOxL+2Ketw32zg3/eEanU9TLSgcQoszlAds9q
         WEkss7FH9o4ymqcKsZUH569ZPSNz0pndrvX3QeJ/xlJHWcdSI/QFmii5SCA2Xt8GXK6Q
         /koRQAnqw8IzwgBffo+eEBhfOofS6Z7N5kdGv+E+wK03OsngOSfPLJIMwxNb2I32pJ2D
         EC99SH+hG0Ku/t0w9/aq2bUxDkR3SJ8c2qOfO32oMALVplILMSSGHx9U51ynDKTAwWOz
         /x0EMdc2Op/lLDImDkZ+27zp7YKNxXqb8ekcLQztg7ZKJfuezSGhmYCve943k+HBhOhZ
         Nxbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349295; x=1797954095;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wr1t+pFcYsvwNlgIvSE8RM6hSwBBfwFZ7kQFrOQlMHk=;
        b=KdMOM9DwgCBPoUyNPd0OwlIfx5dIwCO8jUgSbhoOIWku5+hJ0uu2dhO3lqurSAST+P
         LJFgTU56uBxif0KAJREQp4Isxewm9QPMjkknXkeqqEhleBTMq5yoCqja+BhjxaMf8NVx
         ZzZ8ZO4cjCx+TCwMyUZM22+47KBXzpxw5EQLSMB6tTj0LTXJMen2inGs67BCdtQO7ceZ
         XuzGFJNQOvewl5Rhsf6C38mx59gA0/Bbqrp0Th4i5sz5Js6juulmhh+Mv2Vuul0heOxY
         o99fmtqPpGj8c2aH88VAsHJckyhhDrc+KLJO+5y5kHee3oEhVOXi/v9xZ1sBsOg9wxum
         X0RQ==
X-Gm-Message-State: AB4q+uFKgWcg4YDkiwnhD8+6/k7yob41I03vErwDUCAoMF2W9aDYRTgv
	eNyWdM/k/JgbhFHUjId/rdtMuUcYszo9ulUV8QOuxzLQtstgRvH/3s6BIT2Iua/XDFc=
X-Gm-Gg: AZFdTZezKu3Y3vmxkgdm1qepA4HThvBZuqzNGM5zGqbEzzcLSuveBaHBO2mG8827HEO
	1fOK0oxUyD/9eUqI7MbHK33d0RGRNAZzq4m2aaIW0OAt8GQ6A00RZ3YBXgdciqztlUFZqDLL2yg
	EoadpfR7AmT6Dno9oYTOnGwBh2Hb9vV8puoPE94ogSfsGql7VIf7Whoq7i1wW0lLF+a+MvI9oJ8
	7OJVNQKIyzJE7YAPJdlWbxbnvuKx1ugueQtSva1f/ARgc4KUn21CxR8thyaqtKBhG/zB97jqMo3
	0fdITpa9HwxlPSS/8JbQaMhY/gpvBFiHu6xCysCk+4DqK3tHMLcpyQZCquzC/w/p0nhluJIVigQ
	nJ+lZOKGqRAD5W2/OkqlNEwv8XTZrh5twmdyx8E2T+1VpxGn8F5kV9Mlb5R20mKWvVlLuhA14+y
	50F6MYgEbVOGVxwdM532YUQKi6QoOBZ5q0ATv+AMt8v9qByplrARLE/c4Db/zr9SC/y3WuTA8TP
	1aY2Wh2VAEaqFkhcvVBYetoZdxDl2X9YR5jfDorPg2qFkczuQuIP2encDlr3CB1GnEFzJPsMYm4
	pXc8dcFWF6yy5IFxNf71R24i+HmzUm4S6Q==
X-Received: by 2002:a05:600c:4f83:b0:4bc:1bc5:6d72 with SMTP id 5b1f17b1804b1-4bc3686d25emr173581105e9.11.1797349295266;
        Tue, 15 Dec 2026 07:41:35 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897903dasm82313375e9.6.2026.12.15.07.41.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:41:34 -0800 (PST)
Message-ID: <be11a1cb-f2c0-40e6-a339-270c25195292@linaro.org>
Date: Tue, 15 Dec 2026 15:41:32 +0000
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
Subject: Re: [PATCH v2 08/15] coresight, cpu/hotplug: Update name & callbacks
 to match their hotplug states
To: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>,
 Leo Yan <leo.yan@arm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>,
 Yeoreum Yun <yeoreum.yun@arm.com>, Mike Leach <mike.leach@arm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 Palmer Dabbelt <palmer@rivosinc.com>, linux-riscv@lists.infradead.org,
 linux-mips@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-renesas-soc@vger.kernel.org, linux-pm@vger.kernel.org,
 coresight@lists.linaro.org, linux-leds@vger.kernel.org,
 op-tee@lists.trustedfirmware.org, linux-perf-users@vger.kernel.org,
 linux-csky@vger.kernel.org, linux-s390@vger.kernel.org,
 Prasanna Kumar T S M <ptsm@linux.microsoft.com>,
 Saurabh Sengar <ssengar@linux.microsoft.com>,
 Thara Gopinath <tgopinath@linux.microsoft.com>,
 Jassi Brar <jassisinghbrar@gmail.com>, Michal Simek <michal.simek@amd.com>,
 Saeed Nowshadi <saeed.nowshadi@amd.com>, Tanmay Shah <tanmay.shah@amd.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>,
 Anup Patel <apatel@ventanamicro.com>,
 Conor Dooley <conor.dooley@microchip.com>, Caleb James DeLisle
 <cjd@cjdns.fr>, Daniel Lezcano <daniel.lezcano@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Herve Codina <herve.codina@bootlin.com>,
 Chris Packham <chris.packham@alliedtelesis.co.nz>,
 Markus Stockhausen <markus.stockhausen@gmx.de>,
 Sander Vanheule <sander@svanheule.net>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 Sudeep Holla <sudeep.holla@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Christian Loehle <christian.loehle@arm.com>, Anup Patel
 <anup@brainfault.org>, Atish Patra <atishp@rivosinc.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Radu Rendec <radu@rendec.net>, =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?=
 <bjorn@rivosinc.com>, Lee Jones <lee@kernel.org>,
 Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Jens Wiklander <jenswi@kernel.org>,
 Sumit Garg <sumit.garg@kernel.org>, Andrew Morton
 <akpm@linux-foundation.org>, Zqiang <qiang.zhang@windriver.com>,
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>, Guo Ren <guoren@kernel.org>,
 Mao Han <han_mao@c-sky.com>, Mete Durlu <meted@linux.ibm.com>,
 Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>
References: <20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu>
 <20261208-fix-cpuhp-state-names-v2-8-c358f263e6de@csail.mit.edu>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261208-fix-cpuhp-state-names-v2-8-c358f263e6de@csail.mit.edu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 08/12/2026 08:17, Srivatsa S. Bhat (Microsoft) wrote:
> CPUHP_AP_ARM_CORESIGHT_ONLINE belongs to the ONLINE section, but the
> CoreSight state is named "arm/coresight-core:dying". This is misleading
> because the 'dying' suffix denotes the teardown-only states in the
> earlier, interrupts-disabled STARTING section, and not the ONLINE
> section.
> 
> Rename it to "arm/coresight-core:offline" (since it only registers a
> teardown callback), following the naming convention documented in
> Documentation/core-api/cpu_hotplug.rst.
> 
> Also, rename the registered CPU hotplug teardown callback to match the
> state that it is associated with.
> 
> No functional change intended, except for the update to the name string,
> which gets reflected in sysfs output and instrumentation.
> 
> Signed-off-by: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>
> ---
>   drivers/hwtracing/coresight/coresight-core.c | 6 +++---
>   1 file changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/hwtracing/coresight/coresight-core.c b/drivers/hwtracing/coresight/coresight-core.c
> index d2f9c1fb77d9..cfddf21e29d8 100644
> --- a/drivers/hwtracing/coresight/coresight-core.c
> +++ b/drivers/hwtracing/coresight/coresight-core.c
> @@ -2014,7 +2014,7 @@ static struct notifier_block coresight_cpu_pm_nb = {
>   	.notifier_call = coresight_cpu_pm_notify,
>   };
>   
> -static int coresight_dying_cpu(unsigned int cpu)
> +static int coresight_cpu_offline(unsigned int cpu)
>   {
>   	struct coresight_path *path;
>   
> @@ -2039,8 +2039,8 @@ static int __init coresight_pm_setup(void)
>   		return ret;
>   
>   	ret = cpuhp_setup_state_nocalls(CPUHP_AP_ARM_CORESIGHT_ONLINE,
> -					"arm/coresight-core:dying",
> -					NULL, coresight_dying_cpu);
> +					"arm/coresight-core:offline",
> +					NULL, coresight_cpu_offline);
>   	if (ret)
>   		cpu_pm_unregister_notifier(&coresight_cpu_pm_nb);
>   
> 

Reviewed-by: James Clark <james.clark@linaro.org>

