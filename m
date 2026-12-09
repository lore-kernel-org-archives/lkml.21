Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796817798;
	b=ZxKy5fhoRx3ojjz9i21cEGuOSbZuZhItOdeH+Dg29FuejrckLnrtlROnfUxEvX+f7AYm
	 HSh53jwnxAGu3ENPEsbJknrydwevu+3oQA70meGsuv6no/V6H18nVRLjTbroOyApvGu9S
	 et7xkgdWk81Mo1r1wlXuVvYTgyC/ciUnLHSx3bKAu0pslaDZTpuv3bT/ZS5nZlj1elmyX
	 uSSE/lHQdVFHrtjC0bwapkZboHN99SvLOKj7ABsAK2LC3F9TKYXisYt/p4FvWsAg5X01U
	 jxSH5flYN/hHK9Q4B3DnQWg3/j1tXSouQ4vZwJ+p1srUME11xd90AFm+J7Gp3ExR1yg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FuxwrNYseE6WnpG8LmE+k6iJ3yOwFv9G/K1sgapH4OU=;
	b=XDJunWyND6AlShr/OrEcm7qSO2VO9MHIvTPeRLpbiwvLKByWoLyjxmrxEIxAMUYhZuOL
	 o7DOMJSP+iqaZJIaKGG6cYFKuqam/cMR96aHAyOP8ZDFc/bUbOq+WalR5RVjw3IX6kHnn
	 tSg5puIJyqI6pEyshuSERVBoiOSiWcmDkg/7kYqC0MH8mLePVmFsVy1QTTM9DJBIPZlQB
	 CyARU6Rq1NqpY3vOEEdLRYHlxmFc1dQe57Mo07k6CCDmvb3itH0998wNxtX597+gZigdO
	 LEDLmTf0wSfEkoOVcTE/ktcoXSGXmaqqQBH+kJLjRL2mEx/R+ld6vMEm/pIs81Eo3iA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b="Pt/g2EUM";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3A4C606A338
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:03:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3A4C606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=Pt/g2EUM
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso853475a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 04:03:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796817796; cv=none;
        d=google.com; s=arc-20260327;
        b=lUzOqJlfd4NRyEIRIp2TahaxGKwN32QjFqjVS8wLR11CaU5WMYdRAzt8u1Hn0B55Hy
         HMeYrcBi3areqSzyd2hkztJInMyGbdbRbLhRpG2Qrn5/mmM50NCdD/mLyqzaf409tZ6O
         4N7M7N9s8U3UUB3ofzzarUYfbbU/cY0Iogxia1iXBTYJZTZxZA0pT2v5Xleu8Yv/jaTd
         cJ0yyIn9tereqxaHeE53gWCl1mcWcmGOOJ6dDlAGFfQ37gvPQ8fieO2vO7Hk8mo27tx+
         WhwB0FGLcgJp91iN3rFe4+w5CXoIkQMtjhv7Nzt5bgNeQRWE23jm79r11mPQ9nRbwxsi
         IM4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FuxwrNYseE6WnpG8LmE+k6iJ3yOwFv9G/K1sgapH4OU=;
        fh=1e2n6prhdNefjBrMjGnhIENpCXQKvqXR+RtmLKJSkOY=;
        b=gLijUqek+zVxXCYIm5XoVUW4cE1boENR0MNI7a8rfE2ABe2D44D+wtuk75byt5wQ18
         8IT5dVjIqVZC9jhPv1Hy+HYTH/zY/8GCheTJvCdYrggdyR6kpJA0/KmBYi3Y0rr+odZa
         PzrXs/A5/stFJZuqM3IpQSgijPuH+Olk42WPReLA3UpZn5YGOWH9XmMZdCD/lb6pguFL
         XzAlwAQLwF82gfPy+j9/7kCZpz6sOiryjHfy1u+nL9bOqrhBCVEtlAMhmcO+aYSgPF7w
         YBhOSs06poqDOaIJWiOqq4WczGJ0qCiG/DVdbffXF9eAPTNjnmHVkf7B1BlQsG84y926
         dCug==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796817796; x=1797422596; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FuxwrNYseE6WnpG8LmE+k6iJ3yOwFv9G/K1sgapH4OU=;
        b=Pt/g2EUM+CFOoFb5XOCL7KOY2fdI1WUfzIyDxoD2klrUufbkfxMPUWVANtwKsvv1F5
         vPcGhPQKNprkpLPSG7bXBxINwS2a849Gj6IHpqLMDCdEiMdklH2J42dRAaG+1jXIpGSJ
         bjTKssei1kYVgIRQZhYZ7uwt6KtRBJPjOlSdllwwPzF9EPSwTH2/dlZDAejwO2lQgcYP
         Ur42TdwOyvpkYujawsygIVRkYMxcX6kA2nWyA7WPea6CBoanwErpAIQkOzRn2eENUcxU
         +P7AZdlKh6zwtL+lrQGdgW54fNvqJja4U7fHCmO6eJJ1Y8qZ4siv/iSvStmkcPnXnW+C
         WVYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796817796; x=1797422596;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FuxwrNYseE6WnpG8LmE+k6iJ3yOwFv9G/K1sgapH4OU=;
        b=kk9JH+C6new7WCIrcrvDe7tosNq7zcbgoL6mEVCOefQQfwshfAha67HdvtNyhZZ+N+
         58S7RZzh6clG87xG7lkBhMIBJcJ/D8fiOms9q3UyhD6+nIqL7ebsx7Ayiw0yqShPQ5Xs
         pFFRuOm3b147E1DLcG5/sZdpWTTB0hMwQnvALW5/qfHMvZL6AhaxMto1VL8UzYec+CjO
         4Sk5+cqy5fJ0S+RfPc6AjbrttrgrQezFUH3TXxJYVHW6eo3VZAF3JnRCJ8c3VHqRnDWl
         fXTUtOHNYumluaTkyBhh12jt5WYarnW7cSSsF79Y/uR2SDYjfdh10aSvPCjzkL8AibXI
         Dxsw==
X-Forwarded-Encrypted: i=1; AL+hErFCC5El7kYfih8ux70jNZ75R2Z3NbF05ZzXtKHUhndpm1X78jS9cRnIjBA6+78DVYuABEDISPCypdeybGg=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0u3Awb94hdMEcbGu2yLvaiVvQaqRiv+T8ZZ9k03daDBNg3Je+
	7Hq+Gx7VRq2VfoKCS5nI1X7qgrcwoHr8VeHNGzxc6zBDql+Ixko7jXADPl/qGp/poe/noellltd
	6xocha2c399Gx+4m0JBymzw30kxvwq3pH8kRbc37nTw==
X-Gm-Gg: AZFdTZc2zU9wolcTgaT8OHxp4sna07fsXIvMhNJcvBpEf9hL34SJpdDYxu8/ThJtrCb
	ePr7bCuXM++Rmvc7iJ3PFAyT5S5TqhgNFhbDX11kKFM+2RMdtpIBqPC0yYIPQk/3MJ3rA+V02TT
	LQp6bVnoIgOVhwxp8BS7dPq7ywSswmFptNC4+1a9qccpg+VlUlUEQ68IC+KDxoB0uPt6E9O9mDi
	hvWQeOTim0oiXm6WOaUgPTiugycV0zIdWEcGGGaY55fJxUO75eltElsBfMyFR2kANglFGmzkBrH
	MA/bq5TpomBy0kfR7YVuLsf2mxN77bDhNFEKC5TNnYZcVa39FUzZctoKd1OdA5ebYemEPx54HW2
	iBxXheRo0GH51t74QzRlG4YF75EYTVyhCdpVfkTAGGL97PgXlJ6yHTkAHLUmCvoq2nqxNK3fHXr
	xTYHeXPgaNU2aSBeFfEkCIBn1d9N6pTeavNO/JRv5adPY1j55Hin9OQzcXpsCREpHVPZxM/OZ56
	UgRnfk=
X-Received: by 2002:a17:907:96a1:b0:c55:93b8:9de5 with SMTP id
 a640c23a62f3a-c55961d3cc0mr182454066b.1.1796817795872; Wed, 09 Dec 2026
 04:03:15 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu> <20261208-fix-cpuhp-state-names-v2-3-c358f263e6de@csail.mit.edu>
In-Reply-To: <20261208-fix-cpuhp-state-names-v2-3-c358f263e6de@csail.mit.edu>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 9 Dec 2026 17:33:00 +0530
X-Gm-Features: Aa3M54q_KFHDejAGFs26CrKYwgUkrBkfpaV9bwrqftCO7l2wKOkIiTdU_f1Vr0o
Message-ID: <CAAhSdy0+dtXG8SW57i1bgv13CMzSZPoQvAu5tdRk6z85Kh8m1A@mail.gmail.com>
Subject: Re: [PATCH v2 03/15] riscv, cpu/hotplug: Update name & callbacks to
 match their hotplug states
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

On Tue, Dec 8, 2026 at 2:00=E2=80=AFPM Srivatsa S. Bhat (Microsoft)
<srivatsa@csail.mit.edu> wrote:
>
> The cpuinfo CPU hotplug callback is registered at CPUHP_AP_ONLINE_DYN,
> but its state name is "riscv/cpuinfo:starting". This is misleading
> because the 'starting' suffix denotes the earlier, interrupts-disabled
> STARTING section, and not the ONLINE section.
>
> Rename it to "riscv/cpuinfo:online", following the naming convention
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
>  arch/riscv/kernel/cpu.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>
> diff --git a/arch/riscv/kernel/cpu.c b/arch/riscv/kernel/cpu.c
> index af84b97af3a1..2eb4bd346f30 100644
> --- a/arch/riscv/kernel/cpu.c
> +++ b/arch/riscv/kernel/cpu.c
> @@ -192,7 +192,7 @@ unsigned long riscv_cached_mimpid(unsigned int cpu_id=
)
>  }
>  EXPORT_SYMBOL(riscv_cached_mimpid);
>
> -static int riscv_cpuinfo_starting(unsigned int cpu)
> +static int riscv_cpuinfo_cpu_online(unsigned int cpu)
>  {
>         struct riscv_cpuinfo *ci =3D this_cpu_ptr(&riscv_cpuinfo);
>
> @@ -221,8 +221,8 @@ static int __init riscv_cpuinfo_init(void)
>  {
>         int ret;
>
> -       ret =3D cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "riscv/cpuinfo:sta=
rting",
> -                               riscv_cpuinfo_starting, NULL);
> +       ret =3D cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "riscv/cpuinfo:onl=
ine",
> +                               riscv_cpuinfo_cpu_online, NULL);
>         if (ret < 0) {
>                 pr_err("cpuinfo: failed to register hotplug callbacks.\n"=
);
>                 return ret;
>
> --
> 2.43.0
>
>
