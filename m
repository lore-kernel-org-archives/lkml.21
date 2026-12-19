Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797705979;
	b=lg9OmMYzxHLNwWxFKTmd6UuZ3QNt8qMhWUHRoYEoUBO1L3KzR6Efi76u9BbtmaFwu//V
	 0EUUz3502+emtmNJakM/425CYVwgSystjgoJmmNptYHvFqkAJECD9qhWJ505e09ixwnkp
	 Qj6Kpi3MPDsCuEwqXHt/ZtcrIWRp+W3kOEoy7sJk/qaLwFrHi00YezO2QlKVFRaOp9v9C
	 oDydPczHhFKu/mV+nj+mbhBVKzKeXxUOemAy7UsaTZlxeDNdeis6hNS0GFTqja05qQ9jB
	 XXkzarL6c34kgcnR9/mjXRbqmMyjPUencWq6F0fmCCZhDlU+bdZeIS6BlCmEy9KPh9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797705979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JLZrvK/+A5zUpi3G0VvLJGH4phHpJDP2tNLQnWf79bM=;
	b=a+JHWPrlnVUW1IHw4h71TuaHEb93oWXTfEgcb/TGYWLUbDEx0/q8Y8iIgXBX3YW5sOdo
	 kPMSt7JNWJCqowkKaj7IHG59/pm8smVr9tLvsiP3BM1mhSRyRv/rE/HrtRrV2J5TOz7cu
	 MNpfCD2hplh36Bs3/wzE6Q3HUTrJtCY6gDWeFnHH9RQ6YWgGax9WVmL6uUnzO5UPW3jJq
	 eomhRszW1rOgYw4j86Dh1N63onUr5fD5bR9V1eeqPT6DDENxuso702WjpTCIIWyg0ReGV
	 vFClTncMYNvAu4TXxjxVt5pRAY3y3GwBIlWeIzVHTP4/Zoxq3MiblKrsiOpbkLGXaOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="Cix/k1zg";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC3DB606A33A
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 18:46:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC3DB606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Cix/k1zg
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c3a2d841cdso2938588e87.2
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 10:46:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797705977; cv=none;
        d=google.com; s=arc-20260327;
        b=hrIjXzQF9CzxGm8SVVfBROAYdhOm6iXdXqtl+pEIU5ShYeIpF12G04MZHQ1FwERqTC
         Dv7qLtg9oDQp/T6JnK47Vv8pT7+m9ZrNf0Y98aYwzo/L4Ws45Xv+jtCGlL/El/0LK+SV
         5Ig7Njwtj6Mhy3TPnDlJjsGRZVxxdiEU1G1YSz2jXFnj4zAf3S87bwIQRThbyT1XgCqe
         0JNAej32CCIHw0WoOnAYYvGWXwDlNqs5j+3qsD24KWzTv3eD2T/QJVoWXe3i4Ro/KViu
         esy/5+zSRO4q7SnD2dsLfH3Kt1BxfXUYG/buJLoYc0wJGPfDz0zxpeCp3u/hHVZsbAx2
         81cg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JLZrvK/+A5zUpi3G0VvLJGH4phHpJDP2tNLQnWf79bM=;
        fh=FV819AFcouqN+wuDgDpEQqCOf8WHuAQbAsdCh3RjZqg=;
        b=n4kNe3iHfbUZa9GAOnfVVGtizFvHXLeaXrJs61YfKI+FTf8JSDs8uzArC4de0J+0c9
         IP4ddwdVcEXkZULMaXjacETL9wWAlI2NoxTvXFCQfdDpd7p1ceb8S9kzfTk5/cJ4lKV4
         brbmwEmvfntUGFWC+qySTVtBIRD5vdgLjSX42RFrVyY32otDbYtjvBJcO4kroeEN1IPD
         Pen2iIkk+GPubik4Af/MsBuDOIjmJC/Exg+vNuzizHWwK+6M2+9lKaKcQHCMPjF8ZWWq
         m6zG1ilvdWMoxUOjW5aQ3aTMB9BWenXtQIK4yuG37xb6MmjsihM5wcWggjTIHr+oJgi7
         ZA8g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1797705977; x=1798310777; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JLZrvK/+A5zUpi3G0VvLJGH4phHpJDP2tNLQnWf79bM=;
        b=Cix/k1zgZspKgYJ3FdkKh8RiXm0PyaOXou0EGXvFkD6qwjPjcE6vS56EHMp0izWrk5
         vLgyPdqP0xuUXBKgE+a4XcvDPZ1Tov+Qi2C1jfffi74u3KxlQ7nsgHEI9oKNTMz8NZGZ
         6wJSrBGu0Cx2qDBq4KuW5Kqs3yePrtUq3s+rqgYhe0VG8kCxPXaNwGLx1ZEX4J+RdhU9
         oQgQPm3M6PvMBGwj0Eifu1YbAASypR9fpn8JMkwuApUyLys9Dt6/HlQZIVSjatzxT6pw
         nEShI4jZtwi+9PPmOcEc2UWY6FJ7TNMNsB2m+/fipWCxiHUmeoPgoPUKl1Cb9YBAYKJR
         lmKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797705977; x=1798310777;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JLZrvK/+A5zUpi3G0VvLJGH4phHpJDP2tNLQnWf79bM=;
        b=eaA/8HklwRIefnviIdI6mYcMr9Fg4u8prENccU6M242vJYlagJmmMJt9MIs7DWOmm3
         CLN3ZAWiUP69FxxNnr/v/xpGXbolDiVpyW5Mlj/QHTuJErr+kkAz0UdCztQNaAqRiXpT
         n6bNm6frDdXnWz+SPDaQvPDepQpcywRpYKXGXTp3sM4hd7r9nFzz8KqUpgxSkMVK2UaX
         mnwVcZXAX0rhu1VKGQ2TUDyAlD9RGVs5ESPWDTnA3HeSr4kRdd8KXKxwjwVIlFJa0KiB
         jojLv7EynFdVgg9YFDfaxYWlLnnDrTers4Ddl8cvz9d2VPQd4oUQpiietAydtNzifm9m
         w0Zw==
X-Forwarded-Encrypted: i=1; AL+hErEc5zWfGo4flRv6SFFgcxHme4GGsEtkUDOwfZLVJPZ1fmcp0OM2ArFY5LdxTLtuNpWa3osNlhje7axTZJU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+aOQKH6waE9yVHQpS22xybBlTnIP+YHceos/j/nytINhwAdku
	USM9150DMPlSN1mjIRD9j9rNwR58EUcNuoYsCfKVZXTKCdPjdIoO72gSQlCWhJ0iPjCkJS1MX8D
	RJGjiw7jS72dGw7J040Yqx7YMCLLTag4t1wbbpBbG
X-Gm-Gg: AZFdTZcf0J+W6MgB3L80wSRmHMdk8MzGXlu8mKmfqIdn8xxfiaq+HmNCqgzB7xBQFGS
	D7k6SSajzDgSzQ09OUWuBmgFFb2S7KnafU52DdXNFDWbVY9coXp/EVjq+dHiZQYiZSrJ9U4HjPt
	AzF2yeWMziXMpI12ZqgT30xbsYxNdq0lATEtNMc/XyfexdAJpbXYbfI/OG3FY6cqB3NG7o9Om+e
	0umraLLjuswmibXhd32xTAq2GScb67CCR3F+cDaFtC+KsuVW0I5dIWzFKb08Jv5sIabg2h8GY+1
	kbpuzrztxxDfe29Qu9wy5D6yuUsHpdPWk64Idwp+kR5IFouyMtFBXIKSAxkbyoqNVtsucKrdeez
	q23H8bEjVoGDWJx4Ba1HG/LT6jv79AoubXsBAQgy3Bs2VfFhekzX5qAo=
X-Received: by 2002:a05:6512:3a87:b0:5c5:5c16:db84 with SMTP id
 2adb3069b0e04-5c580a0cb2cmr470525e87.10.1797705976594; Sat, 19 Dec 2026
 10:46:16 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-winkt-yuppie-angezapft-4e63c719dbba@brauner>
 <8FC90E7A-1B1E-41AA-BE43-F4FCA330A65C@amacapital.net> <20261218-kernig-ringt-alzheimer-d481a59dfc60@brauner>
 <D9B2E81F-03FD-4661-88B0-DBDF7971C52D@kernel.org> <CALCETrVfvf6-jBAvGT=you0ccD+0kbpdWS1N4XT+Nm5tneinfw@mail.gmail.com>
 <1797613639.94342a57146408d7@kernel.org> <CALCETrUbmDupjCDdCOAXYoOShnkygZu0zpWM0zfQa5+F8OVi9g@mail.gmail.com>
 <1797617882.e1a12170592c97ac@kernel.org>
In-Reply-To: <1797617882.e1a12170592c97ac@kernel.org>
From: Andy Lutomirski <luto@amacapital.net>
Date: Sat, 19 Dec 2026 10:46:05 -0800
X-Gm-Features: Aa3M54oiUfucSXUsPVqN6_WFiFppeSDe_F8zDqjCV5sePv-v2tSkSyHVu-V7w3c
Message-ID: <CALCETrUK3=i1cpdDyUFYNoP4te=uqGnWbjEVrGT3hn6P09tpOQ@mail.gmail.com>
Subject: Re: CLONE_CLEAR_NNP (Re: [PATCH v2 1/4] userns: introduce capability
 bounding set for user namespaces)
To: Kees Cook <kees@kernel.org>
Cc: Christian Brauner <brauner@kernel.org>, Andy Lutomirski <luto@kernel.org>, selinux@vger.kernel.org, 
	apparmor@lists.ubuntu.com, "Hallgrimur H. Gunnarsson" <halg@google.com>, 
	Serge Hallyn <sergeh@kernel.org>, Paul Moore <paul@paul-moore.com>, 
	James Morris <jmorris@namei.org>, David Howells <dhowells@redhat.com>, 
	Jarkko Sakkinen <jarkko@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	=?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	Jonathan Calmels <jcalmels@3xx0.net>, Jann Horn <jannh@google.com>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Singh KP <kpsingh@kernel.org>, Casey Schaufler <casey@schaufler-ca.com>, 
	Linux FS Devel <linux-fsdevel@vger.kernel.org>, 
	LSM List <linux-security-module@vger.kernel.org>, 
	Linux API <linux-api@vger.kernel.org>, containers@lists.linux.dev, 
	keyrings@vger.kernel.org, 
	"open list:DOCUMENTATION" <linux-doc@vger.kernel.org>, linux-kselftest@vger.kernel.org, 
	LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 10:58=E2=80=AFAM Kees Cook <kees@kernel.org> wrote:
>
> I think you're right about the hooks. NNP needs them because an LSM polic=
y
> may rely on it, but nobody can rely on a new flag that's documented to
> go away with the next user namespace.
>
> I'd want two things from it:
>
> - A name and a prctl() of its own, so that nobody takes it for NNP by
>   mistake. PR_GET_NO_NEW_PRIVS and "NoNewPrivs:" in /proc/$pid/status
>   would keep reporting only NNP.
> - It doesn't count where we ask for NNP today, as in seccomp, Landlock,
>   and io_uring.

I think this latter one may almost completely defeat the purpose.

I thought about all this yesterday and overnight, and here's a sort of
philosophical answer in the form of a counterfactual scenario:

Suppose we we back in time (or had enormous staffing or, um, enormous
LLM resources) and we designed a spiritually Linux-like system from
scratch.  And we wanted to get the security model right, remembering
all the lessons from the last few decades.  I bet we would settle on
something where exec (or spawn) just starts a process and does nothing
that that a process couldn't do itself.  The evolution of a task's
permissions would be strictly downwards except to the extent that
another service actually hands it a capability.

IOW the result would look like L4 or Fuscia or even Windows :)

And any task would be able to ptrace its children or seccomp them or
run them with full syscall interception freely with no interaction
with the system's security policy at all.  (Okay, if we went back in
time, the debugging API would not even slightly resemble ptrace.)

And the system would have /dev/kvm or something like it, and it could
run a whole little bubble that runs actual Linux, because we brought
all of Linux and Github etc through our time machine, and doing this
is useful.  And, inside the bubble, no_new_privs starts out as zero
(because that's how Linux works), and ptrace has all of its warts,
etc.

And it would be really useful to run non-VM containers, even
containers that work *exactly* like today's Linux, because, again,
there are terabytes of useful software that want this.  And the outer
system is enlightened and even formally proven correctly implemented,
so completely unprivileged outer tasks can run a little bubble inside.
(Unless their parent turned this off via seccomp or whatever.)

And here we have a choice to make.  In the outer system, we would have
a fully strict rule that there is no such thing as privilege elevation
on exec.  (It wouldn't be controllable -- this hypothetical outer
system would simply not *have* file caps or setuid bits or even LSM
labels that are consulted on exec for any purpose than asking for
permission to read/exec the file in the first place.)  But: to the
extent that the outer kernel views the inner tasks as tasks at all,
and to the extent that the outer kernel implements exec for the inner
tasks, what does the kernel do when an inner task calls exec on a
setuid root program?

I think the correct answer is that the outer kernel should honor that
setuid root within the scope of the little bubble it's in.  And that's
what my patches try to do.  Modulo the obnoxious LSM interaction,
since we don't actually live in greenfield paradise.

--Andy
