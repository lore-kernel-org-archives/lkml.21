Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796945998;
	b=UKy7CoojpEHDy1Pt7mD/J28ItUYz3aQM3J92WRR0y1WeuGjtRfoqUXr7wMs+1dRpRreV
	 3dOWAjTlBKrsTm7GWF3PggmR8LPC/YlHnJRNptJdpP9cB6ZqgwucDK3RQipi0vNw1fdus
	 qUA9aY02bQX8OuuLvLuRj0s2FzyCUi+8ii96obKOzBjOVCi4Vg9Ug7QETvf5G2yxL7cm7
	 dcgkwmLOGjj3OPoFMP26iHPMugofhhOHW4a0JpKePhfKQ6O01TBp7gWaw9/Mox3fdyE9y
	 IQOIb4leC6kXZcQ/knrvOH9GS9ekThVGRltSKxLCGjJwHmXZYBv7PQ8aXiW8KCpLKgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796945998;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WiHcRmN6at929tFZbfGItr1zCBmg3AqkRtBdLF622rI=;
	b=obCg1sfHvmyRXLZ70oWrd2wBPJC1RDLthi0BRlvw2a8MxFPqdU78ZRC+jUrMFexj0u7/
	 XZuOwyJYvN16J5Bh46BCjg9afm7SbGL9nvMOLzOBeyAF2jfmNCWkXPDoGDvojwQsX06bt
	 8Bgck3Ll3kM5AD54LZIwy6PsZVQsZdbH5lDmnoqWfnw+wI96Mx92GCrO/rgw8/pU6N78o
	 CTMsSlZzN1DYhKEr+xcE2JTD5IZf8/3FvuFKlwDnGOi4XjR4I5gYUDt05lyP3iAMXPy3k
	 1xIJZTphL3I1A+msyak1dxmuF6BtR+FXaz6IHS8dy2+0Cz+90KX/DlFTyhygQAbhiNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FFj2gR7X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3F19606A681
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:39:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FFj2gR7X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81C4F1F00A10
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:39:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796945998;
	bh=WiHcRmN6at929tFZbfGItr1zCBmg3AqkRtBdLF622rI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=FFj2gR7XtI7uJPefHuopYB/2PRMMHSmSaDx6x7KUl+ELEvwNWY/+r60kbyfAyTRbD
	 O9H2zJBG+4BsmdFk2bb3BpCVWRlZWnVvF/44oEaK174hpf9RAcFi1tiAYghY4mNkFQ
	 l0I3pCSIbIma302hDqS9qfttP4qrIedz19ytnoWfzwYhkADJMWnulADgSpCMFlkVSz
	 0s5R93/tMrryOb3YBuql5JyUbW1AjLFjJmTLUjtjPhmiJNInG6m7rWVhhicXSojPEg
	 JkI9Letnv3yJIdx3uMyI3cFlPdU1jXXRJTrBgEIcHt+26htQ5KLo4Cofq+TKC4jdxw
	 kejIKBPkgsJ8Q==
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3b04c79c9b6so1308221fa.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:39:58 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGQuDIO+z+YeP4YAZRQHzEbuahn9FSCckegUv8Gd7zByTf9u8ngGeza/94K3bywwOIrUbmfP5ovdpXTxIU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1VJ1HgOuH0l4Uh87DcOR4yuKWrsfCzlu+blC5UAkot/WUQQIg
	dnwJ+zEISSz9gqgVBM6zuXCODhurqTtElZtii9XioMafoii2qzXTTwor57s05RRuJXlmPT+W5tT
	Q55i+cAld+2v03MEy/KPh2Xk5UyFyANQ=
X-Received: by 2002:a05:6512:3b10:b0:5c1:4ede:6fcb with SMTP id
 2adb3069b0e04-5c50739eeabmr33414e87.8.1796945997265; Thu, 10 Dec 2026
 15:39:57 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261015142552.4128028-1-ryan.roberts@arm.com>
 <20261015142552.4128028-10-ryan.roberts@arm.com> <CAD++jLmnVpGm9pG_g777yz6XvbyAgTBCM5moYy=gAeenhjQSEg@mail.gmail.com>
In-Reply-To: <CAD++jLmnVpGm9pG_g777yz6XvbyAgTBCM5moYy=gAeenhjQSEg@mail.gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 00:39:42 +0100
X-Gmail-Original-Message-ID: <CAD++jLnsUEHK4b8+5X4tHru7xdBr30rLSc0OrWeo+7do-ceR_Q@mail.gmail.com>
X-Gm-Features: Aa3M54rsBAhZzji6oE0mr7LwxAtlLUiatNS9rPyMPmQ_GR14ZOs1Z6JbAoOwfBQ
Message-ID: <CAD++jLnsUEHK4b8+5X4tHru7xdBr30rLSc0OrWeo+7do-ceR_Q@mail.gmail.com>
Subject: Re: [RFC PATCH v2 09/15] misc/arm-cla: Add userspace interface
To: Ryan Roberts <ryan.roberts@arm.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Arnd Bergmann <arnd@arndb.de>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
	Alex Williamson <alex@shazbot.org>, Jason Gunthorpe <jgg@nvidia.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jean-Philippe Brucker <jpb@kernel.org>, Oded Gabbay <ogabbay@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	kvmarm@lists.linux.dev, kvm@vger.kernel.org, devicetree@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org, 
	morten.rasmussen@arm.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ryan,

following up on this because I thought about it some and
have something to add.

On Tue, Nov 24, 2026 at 10:40=E2=80=AFPM Linus Walleij <linusw@kernel.org> =
wrote:

> As you mention that this absolutely will not work unless the process
> (task) is tied to the current CPU, this should be verified and enforced.
>
> Obviously the task is running on the CPU it is running on when it
> gets here. What we need to ascertain is that it absolutely cannot migrate=
.
>
> Essentially it needs to execute as a userspace version of a
> CPU-local workqueue or other CPU-bound kernel daemon
> that uses kthread_bind().
>
> You *can* of course pin a process/task to a CPU with
> sched_setaffinity() in userspace and at a minimum this
> chardev should not be allowed to be opened unless the
> process has already done this and the affinity is set to the
> current CPU and the current CPU only.
>
> You want this to be enforced, but userspace does not provide
> a way to irrevocably bind a task to a certain CPU. Interestingly
> the kernel does, PF_NO_SETAFFINITY which is used in
> kthread.c. The only thing (I think) that can affect a task with
> PF_NO_SETAFFINITY is CPU hotplug.
>
> So I suggest that you might want to pursue some syscall
> extention to sched_setaffinity() such that PF_NO_SETAFFINITY
> is set on the process inside the kernel after creation, and then
> cla_file_open() should verify that the affinity is set to the
> current CPU only, and that PF_NO_SETAFFINITY is set.

I realized I have another instance of a similar problem on my
desk: it is apparently perfectly legal to have Cortex-A7 SMP
systems where only one CPU supports hwfpe. The Broadcom
BCM6846 has this.

Now that is a low-end ARM32 system, but it has the same
very issue: if you start an APP using hwfpe on CPU0 it
absolutely must not be migrated to CPU1.

In this case that should be hammered down by the ELF loader
perhaps. But it requires the same very strict pinning mechanism
as you need for your patch series.

Since there exist hardware-dictated usecases that need
"very strict pinning" of tasks, this is something that the kernel
should support and we need to talk to the scheduler people
about this.

Yours,
Linus Walleij
