Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287223;
	b=UUNsR5cNFxWQusk/waWRvfpfvAn7xJwb1f8tJsii8qBSDWlrbxtSRiIMkHK4WBPGOxjR
	 u4UkNkejQz0hk8AsgPHLDmutAN3j7OkHWnWPYtBzjdErfnQh0F1ChGyqwwdJKiT3Bb4DN
	 WZ94d//jatd/psrltkRBFdvUiVLwDJPfvMnx/dcQHqONddKTnX+7aXQeDc3DLHMW+f2Pf
	 7ut0RBPEkCTLxD3YvtYmIb1Yu+u3OVliBes1Jl1EUKv3u1inFAe6wbY12zp7hC2BjJuX9
	 NEMQ9JTUFPcnYDIl+RBtxmt0nOux8J5Q12lgV1chDuU+5hd5KzsL4lGgA36H75KUAjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=yBKZAptKUODIjJYOvXC6O5xqVwdK6ebWvCsU2khR/U4=;
	b=eN39a5PWqN6cLBWvAV4HIt66AXb6D57DecE2iGkCr42f9srFSamZcd3hcYQvTOnPmXoH
	 me+/XU80mUJBVMp0Ufthet6dDtA87ttdk55kQqpTuapQ79KYI9JKMRNV/1rl9ndIADSDM
	 9ZrBJ++8lI3UOsOx9Jv3ebpobpCx/OVemnbYu0eZ4H5F0ygoO8CpwjbMpJcBOQYAos0pN
	 NRwbfOXd3LivzvkAYsR+jnHvfiX957UXU5euDYKDIa+eO+4ZOsejdpw/Z6SI80eHVad1g
	 CJV7qD5wlHBCmbTRbBGUJEemOjhb8c5sdD5lLw8tVe45hpcc5aYRmDMJDdmfK6ls9RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=I9GqfXR9;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FC88606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:27:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FC88606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=I9GqfXR9
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c55e785b41fso20626966b.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:27:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797287221; x=1797892021; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yBKZAptKUODIjJYOvXC6O5xqVwdK6ebWvCsU2khR/U4=;
        b=I9GqfXR93rpWvyGJ6VCaK6a9hvozebLOciYY/ahHkv5mTSzEUeuBijrTvSjVbeiISP
         ua85CGwdDJFzALBBOz59LUzCXWl2ptR7gspYMgAmZjC9zFU8LtFW5dx6+4tJN5vgQueQ
         WljJtmMFpvfrnE1Ihaflx0uiDQEYi4sTGIW00=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797287221; x=1797892021;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yBKZAptKUODIjJYOvXC6O5xqVwdK6ebWvCsU2khR/U4=;
        b=a1DC5q85ruAZuQk4n2yxb7Jjv1cT8FjobNKLivQGmteFLt+Q/NHBr6t5VCpcKdLeXD
         dUtwxhvcxRbjHEzd5EhExLx0qrnVdNP2U2BLYGgVsAqTzekoa3ma3R6aalsLmR2V90qT
         eS+F4NwDZPefywAbbnauT7RZU7pVfkSEGAxtRkAHgXhnXzk0h9xhH/i0QocoCVziG07E
         kdmuxSBqw3tio/62bMC+kNNJhTCwT/BprY/0ShnHX5VFt9PjIjoZNbjwc4Zkp4czOkGz
         LifYsPGYLV0c1ogQQufACK0qttEfuO4Ng0HxOI68ZlSwxARBjD0HneOM6ejT34I2Qatu
         Hj0A==
X-Forwarded-Encrypted: i=1; AL+hErH2JU99O0LxOlwm0vSk968DiZOxfTCVd2dR7Kp850V27JQT6XvR7g6AFtUNx4s06sW5J11+Xz8l0VrcgLM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9qNInkuBpnOs6F3izUc21eXZHNLBsEAKziHPjEaWFUr5YSjy9A
	IO4Y4RpURwSjF3FETmTrGpji+cVrw0RyEVDc/99warLBHdVfLzoQBJLJKy4bi3GLkeEbISFb9OP
	TBlMS/NE=
X-Gm-Gg: AZFdTZeQDuogHVflIlMFZdqhS18yBduV33pIpU/l8JjfZ4aU6mJg8xWPNX7cn2eA8Tf
	1l42rgUXgNRcTCDhSpPY7hK+4Fuab4LdE0TNp++wrlj1FiW2+sDQjif1piLAQd+GQzmHtSMqWny
	vyBvRU2lUPKur1r2ThEcHbARSFJy4VvIsEVbZfk9DUCEuZhYbArFJrBxcJWqXl5q/RED1Bxny0e
	vF3aYrkeIFUiqj7aq0YBxoSoqIraz1pl0nttADLFXj/0tfOSwcWhDqL+kL5oQ3U+zzXUGgpm80r
	oTieVZNIBQcWEa8Z7+o3jwOai/CQk+QUgvQ8oS39r8hyXjriIG2ArtDXkcqLUELHStAn5wu6usL
	7EHRRxWyD01y5RvMsbOdDJXWDV5EKLsK8ipx2Qbkvyd+sLexSHthEccVwYpikVQSHJ5oxRc/fQc
	++nBr/GowcsLp7T7krWgG+T8hMx8ZZ3ieq4JbAIsmRVSC8xavRVDbMupGpInOB2irJztAtESUc4
	OMkXQNv35YUN4iU7ee0jKA1ivQJNzAu1CwV+tdn7iYRzTw7zTm2KgSmYtk6k0TEMCcWjNUiGArF
	GhOm8iOMADNFOlRajacEVEktKKrvYh22FT0I0iYZ6jB1V+mJkwS6P7L+lIZwq/n9ffXJgD8ZwgO
	ldhQ=
X-Received: by 2002:a17:907:3da7:b0:c55:5de2:9e3f with SMTP id a640c23a62f3a-c564b323240mr31386666b.17.1797287220861;
        Mon, 14 Dec 2026 14:27:00 -0800 (PST)
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com. [209.85.208.49])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56018097edsm231596866b.80.2026.12.14.14.26.59
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 14:26:59 -0800 (PST)
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6c413d329b5so9822a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:26:59 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEpURWtLbSIrVRsdCQ1fRI4LJl0J8YccFasdbkS7xvxUncU6XJ7NFx25NgQYHSIJMmTKaKN0fK7rXiwLLA=@vger.kernel.org
X-Received: by 2002:a05:6402:1951:b0:6bd:304b:8cbe with SMTP id
 4fb4d7f45d1cf-6c7fa0b31a9mr33197a12.22.1797287219724; Mon, 14 Dec 2026
 14:26:59 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com> <20261214-relikt-mahlt-entzug-3b9aa0297eaf@brauner>
In-Reply-To: <20261214-relikt-mahlt-entzug-3b9aa0297eaf@brauner>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Mon, 14 Dec 2026 14:26:43 -0800
X-Gmail-Original-Message-ID: <CAHk-=whAPMSs+1E=q4YWuek9JNNgh-ECNT3uV_dve9BuKetqaA@mail.gmail.com>
X-Gm-Features: Aa3M54pZPBhSkGwSiRWJA-OiIimz5LoQfy7cPs-pdhNU1cGf-yN56xeBODGFOg0
Message-ID: <CAHk-=whAPMSs+1E=q4YWuek9JNNgh-ECNT3uV_dve9BuKetqaA@mail.gmail.com>
Subject: Re: [PATCH RFC 00/10] lockdep: don't allow page faults under marked locks
To: Christian Brauner <brauner@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Josef Bacik <josef@toxicpanda.com>, Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, 
	Thomas Gleixner <tglx@kernel.org>, x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-mm@kvack.org, 
	linux-rt-devel@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 12:53, Christian Brauner <brauner@kernel.org> wrote:
>
> It would be great if we could get this. But I have zero idea how likely
> it is that this gets done in a workable state in a reasonable amount of
> time and I'm swamped enough as it is.

I've wanted a "specialized cscope for the kernel that knows to follow
indirect branches" anyway.

Something that is more of a text grepping tool than a compiler, so
that it generates call chain graphs that are independent of
architecture and config options.

I asked claude to prototype something, with your "user copies under
namespace_sem" as a first hacky trial.

I'm expressly limiting it to our normal "operation structures" kind of
model for indirect branches: not trying to do anything truly generic,
but something that recognizes our common "VFS function pointer" kind
of patterns.

No guarantees. But I feel this is the perfect kind of thing for our
automated overlords to help with before they kill us all.

           Linus
