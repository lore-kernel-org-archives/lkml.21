Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797295486;
	b=q1d5rnbgFAQ7Y9/Kl4cN6Rv7kcgdd0lK9j7H1S0arHGsRk/QA6+fhmEmfSGdmmoRzikg
	 kalzVY+3yNGGpATLm19ti9AK0Sb3xJ9VxJcV9R16GJpWXCnEiv7TCCpHJzb4aa8SKw68n
	 38j5jonGQvbAzuia6KhMN8LZzu/VXQO9TSPkANJClHR5ysnOK+tF+EJxZRie3HKkwI6HZ
	 LvBLPL8e6FZnDfyqF8f1g7FO0Q3HSUjc6PSMYuG/BkIPmU8tQpjYM2i6MlHQCFUjC1UQp
	 kJGZNbPMRKqBQOTqeq3rxk1ujCaK6EBa30L455J+Q5Fdf8hHl5nI78S5v25YLw4/GJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797295486;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=HJyN9yuYDzMnp4BdlmfgfXa8zTroOcFhxIBkLb0ePFs=;
	b=RJOtA77dvO+nCY1yta6hTQcVjczGhPqFhTJfNHlbUVpI3l4S8tMBq9UZR8I22XlFUi89
	 f9ZrD+y1fUHPmOlhE2IbbHrgDUkQOH25oQblHMnoe82jLm03+hKe0q5c5DsSlw+xymr9T
	 rYNuU4kry4V7mwXlkzGcOWQaxt3J3BXv14xnN1zbfau4e1XYp91DV8kskXR/mAZpDVfqZ
	 G3OZ/btIprYO4r22FuAtzpRwiA/+YS3IfxdKo1K6zzeZJlIHpe44lMFEs/ZyvoybDCWZI
	 GQ4g9OCJ6hgQZeeobvEOq5EGRjY2nCGyI1kxlazi5Ghhjkgi/OsP4/tYpm4ThD3FweA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BlWL3sLY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CA7D606A32F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:44:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BlWL3sLY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A1821F0156D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:44:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797295486;
	bh=HJyN9yuYDzMnp4BdlmfgfXa8zTroOcFhxIBkLb0ePFs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=BlWL3sLYcysWApIaiagOLwttJHA4yyjTQ/3zf3xLxpsjHjqPiq0Ozk0pAHVtvD48d
	 nwA86ZEDSYv15yHgCGTqx19amtEzouxuKOQ3qVekBBnjKc9x964IZqXWnigTpqWHsr
	 PS4JHmvVzcser/8IbpWcvQEDbsZGDYVtWUAVE6MbYyBmZGqEmPrnA+lGr7m6Bk6zu2
	 nx8aK9d/ypz4f5No5V0UpXRikzaiD9eK1dlmgXwy7ES6ZlOgowsZ2PqjpIti5tyEzZ
	 Lx/BMdcvEZn3KEIZaPQzuwkgz8hPTUwjtiohuY7c1o/ciX5HifU3GjA0PCrRUIcqms
	 6hly0ElfDjO2g==
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-94c95320a9fso24110685a.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:44:46 -0800 (PST)
X-Gm-Message-State: APuU4Z97UC7coZmKWKOycLFvOWm/6Cwqqp/bvF88cmvjxKpOX3WUhxHr
	6OZyUsdWicg90oz2qSkhtoQQW0Bm/aFdwh5AJ4w64p7L35xPaku91CrI3AUIpxBUZDjFqMH0FOw
	9LjxdQmv9wADtoAy925IYCQHS7u+stno=
X-Received: by 2002:a05:620a:44d4:b0:94c:a6a7:6721 with SMTP id
 af79cd13be357-94caea1d272mr110980985a.48.1797295485748; Mon, 14 Dec 2026
 16:44:45 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208212023.2149318-1-song@kernel.org> <20261208212023.2149318-17-song@kernel.org>
 <af934a96-156f-4d6e-9a4e-44e79d4af21c@paulmck-laptop> <CAPhsuW62u8YpFYpmd0oKoua911i2853YS0G=ocdFkp=BXDrYig@mail.gmail.com>
In-Reply-To: <CAPhsuW62u8YpFYpmd0oKoua911i2853YS0G=ocdFkp=BXDrYig@mail.gmail.com>
From: Song Liu <song@kernel.org>
Date: Mon, 14 Dec 2026 16:44:34 -0800
X-Gmail-Original-Message-ID: <CAPhsuW5QUCO=+yxdEgKW56Bz81TyxP9hrL7kGidnY5RXgLQ5=g@mail.gmail.com>
X-Gm-Features: Aa3M54qXY7vou4XdQkyiUIkfZ6Ks-6D5A-Rx_SiliKmjwFfHvytwiWMEs3aieKE
Message-ID: <CAPhsuW5QUCO=+yxdEgKW56Bz81TyxP9hrL7kGidnY5RXgLQ5=g@mail.gmail.com>
Subject: Re: [PATCH v4 16/31] rcu: Make the Tiny RCU rcu_is_watching() __always_inline
To: paulmck@kernel.org
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, live-patching@vger.kernel.org, 
	rostedt@goodmis.org, mhiramat@kernel.org, mark.rutland@arm.com, 
	peterz@infradead.org, ojeda@kernel.org, david.laight.linux@gmail.com, 
	kernel-team@meta.com, Frederic Weisbecker <frederic@kernel.org>, rcu@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 4:43=E2=80=AFPM Song Liu <song@kernel.org> wrote:
>
> Hi Paul,
>
> On Tue, Dec 8, 2026 at 3:57=E2=80=AFPM Paul E. McKenney <paulmck@kernel.o=
rg> wrote:
> >
> > On Tue, Dec 08, 2026 at 01:20:08PM -0800, Song Liu wrote:
> > > ftrace_test_recursion_trylock() calls rcu_is_watching() before it has
> > > taken the recursion lock. The Tree RCU version is a notrace function,
> > > but the Tiny RCU version is a plain inline function. An out-of-line c=
opy
> > > of it is untraced only because inline implies notrace.
> > >
> > > Make it __always_inline, which implies notrace. No functional change.
> > >
> > > Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
> > > Cc: Frederic Weisbecker <frederic@kernel.org>
> > > Cc: rcu@vger.kernel.org
> > > Assisted-by: Claude:claude-opus-5
> > > Signed-off-by: Song Liu <song@kernel.org>
> >
> > Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
> >
> > For both of these, I am guessing that you want to keep them with the
> > other patches in the series.  However, if you would instead prefer that
> > they go via RCU, just let us know.
>
> As discussed in [1], we prefer to land these changes via subsystem trees.
> Could you please apply these two patches to RCU tree?

Forgot to add [1].

Thanks,
Song

[1] https://lore.kernel.org/live-patching/20261214152708.56270e66@gandalf.l=
ocal.home/
