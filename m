Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388068;
	b=4MnQllAh2+cHWadhKHevJ3LAs5Jx9+nsy8t3EQEQwg7zkap9UXY6uNPynDKqxvpzUsJr
	 MtiUQ3aGIqe47OVxwxtNSgTbz22jTsfSwCRYTPIHJi5VE/eSrjzI8lsOJL7YDd56aGTN8
	 NDZQnt2jRUl0TPpQ68dmVFpVkY2JuUtkndKZdVsCrQ8uCl3dZKlR/fYfu4IXn/vtP8c2m
	 C5P/O8UEv11XZLJYoFoAF33yrFIz2xUesnZr+Bydlt1BIvl2cZY0c0Nv+tVHs3rlmVpZr
	 FcSc8mqrcNWL2CoIxlLEB4DGkSLu9bdlMoTRoWvP7Am4+VBMrwvVX8cQhK/e96qDbSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388068;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5MfehjmdMvEVtctrRL/CR5+rel/vJQxQpe/RfvLLAJM=;
	b=lvLlDOdmsw/07s+SmjWi6G9IjvI+wqoylQ+Rp4DnFaa5q59f6RhtX+N4AfCXYezsTW2d
	 pmemfuKkYSiIysje11A/G6kivjjyafL0NwlNRlsMoyDOwBSKQRCHx5lh4Vv6ZbqLlCCQA
	 H3KIayFPuXgNDZtOuOHflp60waoLHSwj5T9miqBCFzQuU4qyaSEt05fm23hieVcukhPnZ
	 JZYFvDCGPhUkX9SuPF4fxWfIJX0yXgI9ErLorVyDPEghXqrPhxuNDNkSZVKmLNQU0xhc3
	 ePIgcV74UU+QPU8i1k9Is5Q9RFPfLY6ih7JBo0hk5MdpjS5mfATNwiVmP7iSU4oUYJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a8AEYKzj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8616606A337
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 12:41:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a8AEYKzj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 863D61F00931
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 12:41:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796388068;
	bh=5MfehjmdMvEVtctrRL/CR5+rel/vJQxQpe/RfvLLAJM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=a8AEYKzjA6l2UQS6IF4O1qQsI7pt8tfTmZrfOhI2cgtYlWnPJRJb5GjkTbgL5cZPE
	 vHmB9+pURkJG7WcqvxYNjX9c7JP8VFS8VQM+wMEYjbPJ4cQRBZj+ARJgCdknL3sZNC
	 tnqYXAWkx+nA4eIIsJFAaX7VYzNbNCynnCx35tjLx8GG2EjPj9AoKazSaUh0rxNtLH
	 fRLy4xcu9OSBssDMaZUHpzpU4Cl03dMvGOdvQeVOKHpHiEYLOeyyaOFRmbxI/UPcd3
	 X3cChoyt1cDMg6AO39C+fzw/5T0Qi9DigtSEq20mOkSR7Db8et1lDJzsSeGW3mW2ed
	 uMxvp3qPIF6GA==
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c126f80426so821351e87.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 04:41:08 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFuPjo64OkowudVvCG817lXpEU4io5v+GGCSoPidVmjgVgpn14CfRIH7jVUxq3MMhS/3pAofsSaSRThZmI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Ap8lhwdByNq+jRFcTbaA5dTy9Y/LO/iXKSx18k735OeFybnkw
	p7LJAmDfi5MbziofDemV+dUbvkKPDQaPOf9ZaOgJaOrG0cylee1u4SvOu/M2dVKaprp1ogoS6ra
	w1ypu5mRd1WABOF8YEacsvIpRGse7uOg=
X-Received: by 2002:a05:6512:3d0d:b0:5c0:3996:4cef with SMTP id
 2adb3069b0e04-5c38615b2c6mr481253e87.19.1796388066847; Fri, 04 Dec 2026
 04:41:06 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-fix-cpuhp-state-names-v1-0-32e62361ce1d@csail.mit.edu> <20261204-fix-cpuhp-state-names-v1-10-32e62361ce1d@csail.mit.edu>
In-Reply-To: <20261204-fix-cpuhp-state-names-v1-10-32e62361ce1d@csail.mit.edu>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Fri, 4 Dec 2026 13:40:54 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0hJbs852_Bpz=kQAxQCG7kgZ-sOHGGadTXZYrE1fx7cWQ@mail.gmail.com>
X-Gm-Features: Aa3M54pgWOtQQ21c-GgqHLx8BNK6iSc_JwycCWEEaT_jh45R3qjBln2cKvpTcAg
Message-ID: <CAJZ5v0hJbs852_Bpz=kQAxQCG7kgZ-sOHGGadTXZYrE1fx7cWQ@mail.gmail.com>
Subject: Re: [PATCH 10/14] powercap/dtpm_cpu, hotplug: Update name & callback
 to match the hotplug state
To: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Michal Simek <michal.simek@amd.com>, 
	Saeed Nowshadi <saeed.nowshadi@amd.com>, Tanmay Shah <tanmay.shah@amd.com>, 
	Tejas Patel <tejas.patel@xilinx.com>, Rajan Vaja <rajan.vaja@xilinx.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Abhyuday Godhasara <abhyuday.godhasara@xilinx.com>, Paul Walmsley <pjw@kernel.org>, 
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
	Christian Loehle <christian.loehle@arm.com>, Anup Patel <anup@brainfault.org>, 
	Atish Patra <atishp@rivosinc.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Yeoreum Yun <yeoreum.yun@arm.com>, 
	Radu Rendec <radu@rendec.net>, =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@rivosinc.com>, 
	Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
	Griffin Kroah-Hartman <griffin@kroah.com>, Lukasz Luba <lukasz.luba@arm.com>, 
	Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, 
	Etienne Carriere <etienne.carriere@linaro.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Zqiang <qiang.zhang@windriver.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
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

On Thu, Dec 3, 2026 at 8:20=E2=80=AFPM Srivatsa S. Bhat (Microsoft)
<srivatsa@csail.mit.edu> wrote:
>
> The powercap dtpm_cpu driver registers a CPU hotplug teardown callback
> at CPUHP_AP_DTPM_CPU_DEAD, but names the state "dtpm_cpu:offline". This
> is misleading because the 'offline' suffix denotes the (teardown-only
> state within the) ONLINE section, and not the PREPARE section where this
> callback actually runs.
>
> Rename it to "dtpm_cpu:dead", following the naming convention documented
> in Documentation/core-api/cpu_hotplug.rst.
>
> Also, rename the registered CPU hotplug teardown callback to match the
> state that it is associated with.
>
> No functional change intended,

So Fixes: is not applicable AFAICS.

> except for the update to the name string,
> which gets reflected in sysfs output and instrumentation.
>
> Fixes: 4570ddda4338 ("powercap/drivers/dtpm: Encapsulate even more the co=
de")
> Signed-off-by: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>
> ---
>  drivers/powercap/dtpm_cpu.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/powercap/dtpm_cpu.c b/drivers/powercap/dtpm_cpu.c
> index 21355db6419d..39dd07bf0380 100644
> --- a/drivers/powercap/dtpm_cpu.c
> +++ b/drivers/powercap/dtpm_cpu.c
> @@ -167,7 +167,7 @@ static struct dtpm_ops dtpm_ops =3D {
>         .release         =3D pd_release,
>  };
>
> -static int cpuhp_dtpm_cpu_offline(unsigned int cpu)
> +static int cpuhp_dtpm_cpu_dead(unsigned int cpu)
>  {
>         struct dtpm_cpu *dtpm_cpu;
>
> @@ -292,8 +292,8 @@ static int dtpm_cpu_init(void)
>          * callbacks at different moments when the CPU online mask is
>          * consistent with the power numbers we want to update.
>          */
> -       ret =3D cpuhp_setup_state(CPUHP_AP_DTPM_CPU_DEAD, "dtpm_cpu:offli=
ne",
> -                               NULL, cpuhp_dtpm_cpu_offline);
> +       ret =3D cpuhp_setup_state(CPUHP_AP_DTPM_CPU_DEAD, "dtpm_cpu:dead"=
,
> +                               NULL, cpuhp_dtpm_cpu_dead);
>         if (ret < 0)
>                 return ret;
>
>
> --
> 2.43.0
>
