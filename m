Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796817821;
	b=huiRYYdaa1CCgN1o2vFNOlS3bIjGyET4IV4iZQVYT96WcvHVhy/OGjx+GShkYUdrZ6J1
	 3jGxcDOmKugws2X12jdln6ZQqGXAKeT4nMMn2bfYqTcOpvvp6nqt3CSqvv5d9J02jMDJp
	 SMFsK7l2cnHUqIAesXXz5A/KgN0Ou+Aq8oVsx3Pa9TpfdK8NHqFHu+7alngZnJ1n9c4PK
	 qhTeC6+JYflJj5KrS32clqONJ7A8TSQerNALOT3cq7fqja9rqbzK735KZyQK/HWlft/eU
	 pAAKQfTMpNDC81DEkVMGJrD1xqeG26vZjS+9ij9fgIk2LoO9filhsh0U93JmnKYjJwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rlTsC6J2T+sHciEAN4SWv3nlIbqvnIDsTZAZXR0zSDQ=;
	b=sbBxnEmBGjlUMb6AFmhfyg8VBQNuiaAhMOqe+9AEab8i5Ygg4WgZxzppiRvjayIOHOPg
	 tpCGy83aOdZBDVGY5y1rhc6Yk1SEiXtNwO2YofMFlxg66VVFD7K68k6QJ1WDSx9Iyq/ZF
	 USMXh5a8n7GPoZVy+o3DQzBdOpi7G34rABHqQtfIqgir+yvWEo15zuqYeWVjegYtnmGKi
	 xbCmXBof2DPopmPa7dmzfepeScjwF50EioeXELytje7NK2Rb0YshhwhbW9fn3fZ5+yxtD
	 exRKYRq7WlEAIuG+fdTLruPfH6V6uEliunSGYULSy84TJ2zKMuDntiWZbpcSaGih0Iw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=Ni7+qP6C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BE90606A68B
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:03:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BE90606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=Ni7+qP6C
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so618805f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 04:03:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796817819; cv=none;
        d=google.com; s=arc-20260327;
        b=HEKBX1HXe1GLqPnWEaSu1lB7LWIoQEV9/bxn61iAEIFdaVeqLnoCSBK44lx7ptT8Bk
         2RMjdUMQSXmdaZzslKYz0juqawP/I3juYpWVAqvuzeNp0Q5v2e+ta/6l6BCc5ol77GMz
         nCnHFRu96jRV1uSv9aglmPqMK4cxy8kvg+4l3bdRjSf2zT015OwCHQCNPxuakTImSXZP
         l6sOEyCLQFpXwmG9wAtjQdKZQt4dv94vw6LgnQabcly80EB1uhjysdT8V7a3B9MaLnAP
         O6aKWwN80N01E3OmESsx4pN29ZA9rhn99QonxDqKkMgBMf1/MPkw06GZOM/7n+7PpLB9
         yK5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rlTsC6J2T+sHciEAN4SWv3nlIbqvnIDsTZAZXR0zSDQ=;
        fh=dY3DS9/x5wzFhbn5KUqQHgMYY16ztM9/7HknzHqR2/E=;
        b=VNr+izPhaT+0a60T/zEe0zL452ZBOdWkFaHXNQXOprJdMY/xu5ivOUzR9fIE6NFvfs
         tWaV4HnEleR0Q8th7UaTiFISLn0lL1HJUfRDURlB0RZW3J2iLbq1K5zs8j8nl9IhyK7L
         +ATDF0+XR3dJR0cfMYCs5T1Q6p89Tp9/91qF4H5aTboi/Rmlbp2LyU0OQXaP5synutFO
         F2qn3vCclULhEQBcuGfHbAR9CDFYiE1h/uvppIcz04vN8ck5F3frcZ358MAhHz7AzlNg
         8ZabOT6HmT79rMnTwia9mrtT1rCohDsLgYpBh14qphHiGk5aj9JnEVtkI563sh+QjISU
         nbQw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796817819; x=1797422619; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rlTsC6J2T+sHciEAN4SWv3nlIbqvnIDsTZAZXR0zSDQ=;
        b=Ni7+qP6CiTRHisShr47wp2LmlifcUMpSy4pN6eS/xzccQqKJLFTPkGYXSou/6DeQ/c
         kavu1YFq89geg0tOmuREmLUaFtXz4AWt1a2nwZBhYrG72Ce1myEsfhNtCN68zSu4UZoC
         O6MNmCvLAMSMcJQR2GgAf+0BCxSCxFHGjl0hEqSSciFxy7g/oWzwts4LBt2raQCyno+u
         g03Qhb/lfaKz4Nchr/zlxxpxwuQTklM10l6VMw3s/oKSBblNiMR+xFy91f0TmxpWgQxy
         dgrz4pCNEN9N+EdoYVIOr4eI4Wda71BMjeJWBebGh+Z35zmwdkxq4SFyy7683l4bBqVR
         gLxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796817819; x=1797422619;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rlTsC6J2T+sHciEAN4SWv3nlIbqvnIDsTZAZXR0zSDQ=;
        b=Arr8sCpFS+1gz5HpI8/k1dPpVe11FDBTTZjy0X8wXDraOW1GZtAZJ4XzbAecmArXPX
         PCBtS6XFmT9UlnIrFPKldb3WHTMQtKaaJZGSnRtVMhP5AYJ69HsuJlAbp75H9Q6b1OQw
         d8E4knnWkz1GxiSczq5v2rMjpB88CHFnXPw0eNFnJvw3Bg5wqcLT9kej/d2iqPSAdqMp
         XxuId/VzDMry1MAA9ECfOPTc/ihCngwLxd56OlNy1VA3xU9CHmUWcaQXtmWHPxOTG4Wf
         ivdMwLX/etlaDSw1L6vdMnoRXCnCSOq8gFcE1gZpewkXyErhGZHkKJSQsAQUPSvvhpXn
         jFCA==
X-Forwarded-Encrypted: i=1; AL+hErFCHjhtD4zA19yJP78aUcaOas0Wzptj3zJ/qfMqn1nrE1Mg7cfTPM+KBmPfxKxz+W86lwRTpV4+edmyE5A=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9b1TwDikRL9iWeFTGCgXdm5N+EkpkA4sYTUZXRr4NRldvArWD
	tU2DZtZXTeXIUTlliSDgbeuL6QIRooFnD96yuE/q7HNKcjNR9u8WUeC3dNyxPcF3+cIgiptFMha
	bMbuFdZUlxeNYLmOr8yExgrDgTTKSgTVQupfs/h31CA==
X-Gm-Gg: AZFdTZfqvqj1NZIs1ITfXEyestv15D+Y0vb0xcibfuneQy8HtabHrQ92yNKB/0VtSpS
	rHS7VnRL4dl8m3y9woYCwDt8LAsCioyRWb5Ao0Thkwm7Ut6Zat6jljfxk9ewHy0xcC1uBHoTZSI
	BNmGud2crJn2jiQbLQCbBwhEBVQ68LsnTaOrIxBtvlYeI1YO2Td8XASEV83qhQGPVi9cPuJ/rBk
	Ky9TaxDtjYOp0Y8j3X6DkEpib9kq/ndBWUCx0MqdzmeCfEr12dM/jitFsDEHfNNbaOM/TFSt/Mn
	IaX02JnAAcPpjVzf9uJTB/2v5gV2GfpRVWWFtPwCWz8RdSkfDvt4w9/qJPqGlHO11gWllGDwYZW
	AbvgqCzd2OkHZgb1vBZaen6SZrrhju0w/KBJzc8fdefHkGIRaVkt6XcL904rI+AnB/JkzF97fO2
	Lxhlfpp7nuC8Eq1NxcW9TdrWyrA5o/rDpEqVFpCtp0TIU5YbNkLfCp406H
X-Received: by 2002:a05:6000:112:b0:4bc:38c7:aad6 with SMTP id
 ffacd0b85a97d-4e04a07f9d1mr3543544f8f.36.1796817819147; Wed, 09 Dec 2026
 04:03:39 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu> <20261208-fix-cpuhp-state-names-v2-6-c358f263e6de@csail.mit.edu>
In-Reply-To: <20261208-fix-cpuhp-state-names-v2-6-c358f263e6de@csail.mit.edu>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 9 Dec 2026 17:33:23 +0530
X-Gm-Features: Aa3M54pYACqgr4Q0aqZbWTnTvLCmz2_0oVW4lYPqd6qtv7J5Vp-Hun36hjJZTXk
Message-ID: <CAAhSdy1g+BF4Dt57RR5kPd6CTwJD1p9QCC1eVQ+xEcnGGyPgXg@mail.gmail.com>
Subject: Re: [PATCH v2 06/15] cpuidle/riscv, cpu/hotplug: Update name &
 callbacks to match their hotplug states
To: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Michal Simek <michal.simek@amd.com>, 
	Saeed Nowshadi <saeed.nowshadi@amd.com>, Tanmay Shah <tanmay.shah@amd.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Heinrich Schuchardt <heinrich.schuchardt@canonical.com>, 
	Anup Patel <apatel@ventanamicro.com>, Conor Dooley <conor.dooley@microchip.com>, 
	Caleb James DeLisle <cjd@cjdns.fr>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Herve Codina <herve.codina@bootlin.com>, 
	Chris Packham <chris.packham@alliedtelesis.co.nz>, 
	Markus Stockhausen <markus.stockhausen@gmx.de>, Sander Vanheule <sander@svanheule.net>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Sudeep Holla <sudeep.holla@kernel.org>, 
	Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Christian Loehle <christian.loehle@arm.com>, Atish Patra <atishp@rivosinc.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Yeoreum Yun <yeoreum.yun@arm.com>, 
	Radu Rendec <radu@rendec.net>, =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@rivosinc.com>, 
	Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
	Griffin Kroah-Hartman <griffin@kroah.com>, Lukasz Luba <lukasz.luba@arm.com>, 
	Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Zqiang <qiang.zhang@windriver.com>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
	Adrian Hunter <adrian.hunter@intel.com>, Guo Ren <guoren@kernel.org>, Mao Han <han_mao@c-sky.com>, 
	Mete Durlu <meted@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>, 
	Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Palmer Dabbelt <palmer@rivosinc.com>, linux-riscv@lists.infradead.org, 
	linux-mips@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
	linux-renesas-soc@vger.kernel.org, linux-pm@vger.kernel.org, 
	coresight@lists.linaro.org, linux-leds@vger.kernel.org, 
	op-tee@lists.trustedfirmware.org, linux-perf-users@vger.kernel.org, 
	linux-csky@vger.kernel.org, linux-s390@vger.kernel.org, 
	Prasanna Kumar T S M <ptsm@linux.microsoft.com>, Saurabh Sengar <ssengar@linux.microsoft.com>, 
	Thara Gopinath <tgopinath@linux.microsoft.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 2:01=E2=80=AFPM Srivatsa S. Bhat (Microsoft)
<srivatsa@csail.mit.edu> wrote:
>
> The RISC-V SBI idle driver registers its hotplug callbacks at
> CPUHP_AP_CPU_PM_STARTING, but its state name ends in ':online'. This is
> misleading because this state belongs to the STARTING section, whose
> callbacks run with interrupts disabled, and not to the ONLINE section.
>
> Change the suffix to ':starting', following the naming convention
> documented in Documentation/core-api/cpu_hotplug.rst.
>
> Also, rename the registered CPU hotplug startup and teardown callbacks
> to match the states that they are associated with.
>
> No functional change intended, except for the update to the name string,
> which gets reflected in sysfs output and instrumentation.
>
> Reviewed-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
> Signed-off-by: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>

LGTM.

Reviewed-by: Anup Patel <anup@brainfault.org>

Regards,
Anup

> ---
>  drivers/cpuidle/cpuidle-riscv-sbi.c | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/cpuidle/cpuidle-riscv-sbi.c b/drivers/cpuidle/cpuidl=
e-riscv-sbi.c
> index eacffd4c02fe..94e9c54ebdd6 100644
> --- a/drivers/cpuidle/cpuidle-riscv-sbi.c
> +++ b/drivers/cpuidle/cpuidle-riscv-sbi.c
> @@ -144,7 +144,7 @@ static int sbi_enter_s2idle_domain_idle_state(struct =
cpuidle_device *dev,
>         return __sbi_enter_domain_idle_state(dev, drv, idx, true);
>  }
>
> -static int sbi_cpuidle_cpuhp_up(unsigned int cpu)
> +static int sbi_cpuidle_cpu_starting(unsigned int cpu)
>  {
>         struct device *pd_dev =3D __this_cpu_read(sbi_cpuidle_data.dev);
>
> @@ -154,7 +154,7 @@ static int sbi_cpuidle_cpuhp_up(unsigned int cpu)
>         return 0;
>  }
>
> -static int sbi_cpuidle_cpuhp_down(unsigned int cpu)
> +static int sbi_cpuidle_cpu_dying(unsigned int cpu)
>  {
>         struct device *pd_dev =3D __this_cpu_read(sbi_cpuidle_data.dev);
>
> @@ -175,9 +175,9 @@ static void sbi_idle_init_cpuhp(void)
>                 return;
>
>         err =3D cpuhp_setup_state_nocalls(CPUHP_AP_CPU_PM_STARTING,
> -                                       "cpuidle/sbi:online",
> -                                       sbi_cpuidle_cpuhp_up,
> -                                       sbi_cpuidle_cpuhp_down);
> +                                       "cpuidle/sbi:starting",
> +                                       sbi_cpuidle_cpu_starting,
> +                                       sbi_cpuidle_cpu_dying);
>         if (err)
>                 pr_warn("Failed %d while setup cpuhp state\n", err);
>  }
>
> --
> 2.43.0
>
