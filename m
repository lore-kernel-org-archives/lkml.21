Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796045804;
	b=UzgGA2ifPcrVC2mdaxd1eXz+tmb/3CUbW1EQEG5PGkMKS5kNpu5ID/cQcePme5TxqvrM
	 JC33qtyoV39uGW1+jppVZBSzOzvO/gpVLF+C7yi9RwgHP2GwDtSnPJcOC5GUKKc17p+hq
	 oy1LdSlQlyYcGTZpETRYm7bnJ08DCwz9Eq9nvXck+EnI6EVvMXPNRBjpkcqkAalXXnCc9
	 B2jXUOK62Cn3DQCr0dCg+Y0iqPOcZGmnU4yswDPftEINiWPS5FVliXm+DczNl+jPHDoMY
	 mT3wfo5WlyWLvtHEXgrsB/Idi2ZGYMz6e3kikDIuEC9A5egI1oWPVnWWob+fI/3g/UQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=L/jcrQWV3MWPQaf0JQ06YrAHb8nwrS2s5CoM0FiNQBc=;
	b=XmCf6keuVzU3dYS/9T+3ywQhBeVWWzxP2eA8jAMYx1BQMZ+gaSeLsdKRLNFMmU7ta7OQ
	 GlkIBxMIVa4sW1tbiSGQ7Rfr8pO6NifJpgKkIxhjQMi7L2Ffvy5tDu1G3KV98avRennX/
	 QF2qERz6I7PNQ0o/v4rDuzbPeokn3d1xwV62sPLedn4GfJ+VwLrgFgl1wynaaJUHzdPU2
	 bib5TlkaBPEQdbbXQbhsBNwR78o6Q7CHHUb9naXXc0Iey0s0JPJhdx0PBdmZyuPULKqMf
	 Mw4cA4YfIOtPaM7LjPmMnKserBZ2DVpWAn6taGij0tEldO65lkuxLy7f1w/3abYMLGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=u22h+4Me;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83ACE606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:36:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83ACE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=u22h+4Me
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so11094449a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:36:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796045803; cv=none;
        d=google.com; s=arc-20260327;
        b=NBnfekWAPhIpuCBpQekcD0he0SnPZ8wuPe1y2fhGXPUw6T60iLw4I/O5e9iSMmGk8C
         ykvpq/Rphxs8FaZaVZDLKAwtStZCNNV9pBqaoucPYqmMeiV8Nj/Xjsc7wbeV84P+V7h/
         l/hJWaZVoDec/hIAFS2CSVzINXEAsmKtF/pCuVwhJDCsUM7uiBdYqCB5rvrS76tngP0E
         KvqZUzfwhver04mVtD+tRLpkgKJuwCGTIzx5NJ8We4LYuuLBcmXnFrqZ0SsKKHQZbWim
         cvwtabUuYQzfu4XeHQ+Ukhf1G/qHuXe93o8/WXD6mV6f5LIlCIzCP3pc8LyfUNRvibMO
         OAbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=L/jcrQWV3MWPQaf0JQ06YrAHb8nwrS2s5CoM0FiNQBc=;
        fh=6arIv/gOc1DLm9SHrH0Y7+d1so12MojRe9SuY1LfCDM=;
        b=lbGtoGEuQBIwsw6dSyNnBAzj3NtlX1IEedA6uG4F3u8TPQqIVVHzqGwb0FnvKrU+xl
         mgdM1FmJ6H0/XlvwGlGsM4cPc7RkyWEpW1x8FhN5zzCRe39JBhk1yLYAZkWpw1lx2k+b
         lSU+fRRwJtTrfuzg2DHL/WFzPfdgT3WfhAAKIkj7f8/Y/ZKYpz4nDEnlHj/2qgDKhLWw
         xcFUGy0IOSvvKfqQsaZssXymz5milXcRJRR3W7lDf5V/7Df4z84Wjc74Th2hBBthGqRG
         ct0UwHCx0mZ6slryr47UVVsaLLaaSMfqll0OCqvFnRTr/igpIY7+2d4xNdW8O+vjVrvM
         dRQw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796045803; x=1796650603; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L/jcrQWV3MWPQaf0JQ06YrAHb8nwrS2s5CoM0FiNQBc=;
        b=u22h+4MezLxa/XJEUfC3X1MrvI/Y0SCkaNJRIycoBRglSvtNqNBORkeJZT1BWULn8o
         s+QtDGCwM3KoUQwQ3YUGw7UPWmILkvaLlTN95wyxX2Tmlvmr7xx7Ywd1OGOLiZeBJ4de
         1Re9kuvD7QHIE7+V7xchWQhdnVYfQSohDspefFtdPWHATcnAPmdL6hzy/zu1sIDi6ubS
         +LT2gsDcpdxxOC2aXXv4tWzKSClMb+3w0Z6nK29FJ+XUT2f6qSGypMJMkCs0YXBfijYC
         iIBHvIiHWXnVJ7AvSs3qaEGCu/RjCZHEqMU0qo7S5VWF0EnVxuLBdOues6OXVjyomW6S
         6wpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796045803; x=1796650603;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=L/jcrQWV3MWPQaf0JQ06YrAHb8nwrS2s5CoM0FiNQBc=;
        b=UvxWdJlsmLBtXpL+Seb8x9vAiv67P2yCiDeFsvQs9zeh2c4LhZND4JQSzVPY6jVKIt
         cVrhVq6s5rHM8jRcMTDCVTPD5/s8m2mzdep2cZamnw/L/XTlVqfhSyvFMndhsengVV8T
         0T0x7jOVW1zHBLKSQvLdOL9soz/+6J9S0kwEpnDKhbl5vs23DpSTSBk6D/TLOki9zSFA
         /O5kPj4IRykMHGTZsXI74sGfiOZFgNNwqTszMa1KN2Qo8vu96ZOgRa0GVkCp9vninQ/c
         qA4y47nNqj5g9Nvt5+dgySfZkGcPCuLnD6ztu3eZJKQcsXBGN7135hCrIBQAPUl7Nf6Q
         EnpA==
X-Forwarded-Encrypted: i=1; AL+hErHYPgmL+EblgpdBLEE5FsNOP9febAKdMXYl7J7uBcE38z8hOq8Sne/Lfdif2uOk6PLfsoDGATBPYHvLKq0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8wT1G2R8Y6R2S2KoUiUPOjw3BQ2MVdORq2Jv+kWY2RCIRKYFys
	iX+AIPyNSI6vh/Qi9tsZjv9mBNJwYxw2mvq+/7txyhCyTl9eCeU9oawBqnORZpfLSlGm3M4h+0w
	iC1I3iNocm4q73OKTDeZNrCostijh1wdpUzCeS5qZEw==
X-Gm-Gg: AZFdTZeP3kwhe5XgYJ943r2BarKM5vsHAmko6ydfbbKJcImNS83aLHa9dP924oXB2uY
	JsomJ/+kBM1RiYxqh1phE2+Jzrey3Umipmu93BncDXMvq5DaVWtB0vlBEREZIzxUAb+ugUUU49M
	R/cNp9oFybon6X7odFbabWgIIknLOFsRNkfl7b6XSHivrZd7ndq64J0Y3BEteM5sEl1uRUDAfWR
	qLK+ugV01jEhFxmXhtZZMPJHVNQn/sJrDO35ZpYxzUoKh/LiqE6u+1AiE7I7OpdC+zUQK9Wej+0
	dZ4MIvr7thEQkRx9/8gzQ0qGE89x2AfMb3QWRQOyAhig3ASCCKrPZrw0Hxo2EZ8PDZlvc5zVaNo
	b6zRzOz61xL9ecKYfEyyuMeesuhWI8RhUmY8/Qln+VD1aEp64ybbhBrySox2aSRBmNd3HNw==
X-Received: by 2002:a05:6402:510:b0:6b4:201f:17d6 with SMTP id
 4fb4d7f45d1cf-6ba37e69ce8mr18346796a12.16.1796045802059; Mon, 30 Nov 2026
 05:36:42 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129201053.80590-1-christian.loehle@arm.com>
In-Reply-To: <20261129201053.80590-1-christian.loehle@arm.com>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Mon, 30 Nov 2026 14:36:30 +0100
X-Gm-Features: Aa3M54qh1bC8maQJ-6SUK2SZ75EW1c9qUUi9PPyiK_CX_32of3m6VrO6hDBi0kQ
Message-ID: <CAKfTPtDLD9EpwKWATHKGk4Uh_Ag7q7o_U8JAcdsvS+Cy_EmiBg@mail.gmail.com>
Subject: Re: [PATCH] cpufreq: schedutil: Allow use on UP kernels
To: Christian Loehle <christian.loehle@arm.com>
Cc: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, mehmet.fide@gmail.com, 
	linux-kernel@vger.kernel.org, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Viresh Kumar <viresh.kumar@linaro.org>, "open list:THERMAL" <linux-pm@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

CCing Rafael and Viresh who maintain this ;-)

On Sun, 29 Nov 2026 at 21:11, Christian Loehle <christian.loehle@arm.com> wrote:
>
> Schedutil was restricted to SMP when the scheduler did not provide
> utilization data on UP. Commit cac5cefbade9 ("sched/smp: Make SMP
> unconditional") enabled PELT accounting on UP, but schedutil's Kconfig
> restrictions remained.
>
> Allow UP kernels to build and select schedutil, including as their
> default governor. Keep the existing performance default for ARM UP by
> selecting schedutil automatically only on SMP.
>
> Signed-off-by: Christian Loehle <christian.loehle@arm.com>

Acked-by: Vincent Guittot <vincent.guittot@linaro.org>

> ---
>  drivers/cpufreq/Kconfig | 4 +---
>  1 file changed, 1 insertion(+), 3 deletions(-)
>
> diff --git a/drivers/cpufreq/Kconfig b/drivers/cpufreq/Kconfig
> index edc1299098d4..da6dd2acb3ce 100644
> --- a/drivers/cpufreq/Kconfig
> +++ b/drivers/cpufreq/Kconfig
> @@ -37,7 +37,7 @@ config CPU_FREQ_STAT
>  choice
>         prompt "Default CPUFreq governor"
>         default CPU_FREQ_DEFAULT_GOV_USERSPACE if ARM_SA1110_CPUFREQ
> -       default CPU_FREQ_DEFAULT_GOV_SCHEDUTIL if ARM64 || ARM
> +       default CPU_FREQ_DEFAULT_GOV_SCHEDUTIL if (ARM64 || ARM) && SMP
>         default CPU_FREQ_DEFAULT_GOV_SCHEDUTIL if (X86_INTEL_PSTATE || X86_AMD_PSTATE) && SMP
>         default CPU_FREQ_DEFAULT_GOV_PERFORMANCE
>         help
> @@ -97,7 +97,6 @@ config CPU_FREQ_DEFAULT_GOV_CONSERVATIVE
>
>  config CPU_FREQ_DEFAULT_GOV_SCHEDUTIL
>         bool "schedutil"
> -       depends on SMP
>         select CPU_FREQ_GOV_SCHEDUTIL
>         select CPU_FREQ_GOV_PERFORMANCE
>         help
> @@ -187,7 +186,6 @@ config CPU_FREQ_GOV_CONSERVATIVE
>
>  config CPU_FREQ_GOV_SCHEDUTIL
>         bool "'schedutil' cpufreq policy governor"
> -       depends on SMP
>         select CPU_FREQ_GOV_ATTR_SET
>         select IRQ_WORK
>         help
> --
> 2.34.1
>
