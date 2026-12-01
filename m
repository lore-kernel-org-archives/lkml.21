Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100057;
	b=Y0ioNchc7Gw14m8bEp9pTQx7SJDu9T0JykGXmiE0cDKthGxCgjsOqeWjypHSSK9306kp
	 yqcaCvQpYzEUjwsU8yR7RMEKJfkrODqunSdi5ABKqx6ydruij1lzvwElLIscIK0Ld9VHh
	 EFdrT4xcbUe7wDzEMyq4VKYPYckWlQIz4JXt6rM9g9mQtROTg63dLnZxuk2rPFiF30QOi
	 JmDrATNZWTACv1/qWFOUPMiuUjVQWi55XqVdoa3a10k7hp4+g3tPuee2NWVXh07KoOO7o
	 ZHUPU/2sphkYD2kggOFltSGPlavnbG2aOfuKJ/hccqwlUhfC33/lDhxkLvspcEeFB4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100057;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=j4Ymrc6GQoPVPvd392UNRGCDjSB8juIDJPxJLWSqKIw=;
	b=IQnXukfn1s7JP5Ii/tfRQZfp4k8wEbp8oI7CNn91NNLsH2ZNo4hKNdQkOjAx1Vb3KdOS
	 8g+/kpa4dMMRsr+yqtMZ/YOcpsw2puFFYEgQIS6Pxa/GoJBZNXJB34wSD9avnLmz9KBJa
	 t2NmcnSyuY55oEZDfhxZBb7nY7QTOb4FUE/4qQwYr+NN6+asEYw1VxGyyL+qNPiUGi5Wv
	 6LyAP/wfgrr4D7dTRRIoVSYFkP7hezfdRB1M/k8cNAyf37tq2cFcv0wNwCymEoUBh8HJk
	 Fr8Rw4xqg81RuIdw9MxrFLHq3CqBDmNPuT0pGPzag86CuPhqfE/NfLk6bGVvonOJemw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ozSNlCup;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 464C9606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 04:40:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ozSNlCup
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 854C01F00925
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 04:40:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796100056;
	bh=j4Ymrc6GQoPVPvd392UNRGCDjSB8juIDJPxJLWSqKIw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ozSNlCup7xqn/FphvtzY28jKnEdfQXB87aHvw1FrFPrAmLfSN/t0qq6EE6toq+Rue
	 7Wa7Vf56RLH0+WQZhM04VQhhwjhGYhSYJ2nfn7TeNE6z61GemVkaB2kGPX2/GtWUwp
	 rXSDDkXvk5v0+b2KVryru2b/8mhnJ2vAwOSzPN6e+nZ9eVTrkj2Guc3+QclsT7gUay
	 NcnWe9/nja3/YtEeTq9AhJmkbMGHQqkJuPxXVThgmxCVb9K2YyfQMFR6EgAA8+F6ZO
	 V6EjwNxdTEMzpBxCdaX0f7ZUVOCqqEowBPtQkPiMZDbrnL36/Wm+EyOALlQm1lBSqc
	 Eb3dlAq/yqCLA==
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-930c0f9c1b1so1193814885a.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:40:56 -0800 (PST)
X-Gm-Message-State: APuU4Z8UK5PDUOBNGxKisv/1Sz9skeulQfUlXLwM5qj0BgwhKwm/pv66
	q5fa9T/dp8lU/sLhnVtLN51G2DCG57kFSy7xFb5+acJw5WwQDlfp6X8bu4t8U9C4lgNui8kxE0v
	gpswD7Di8EEbum/nH/8rXcExWY4v2IaE=
X-Received: by 2002:a05:620a:3914:b0:949:673f:72c1 with SMTP id
 af79cd13be357-949bac9c6e7mr5272357385a.83.1796100055644; Mon, 30 Nov 2026
 20:40:55 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261023011049.1164625-1-song@kernel.org> <20261023011049.1164625-8-song@kernel.org>
 <20261023093256.20d3e300@gandalf.local.home> <CAPhsuW78w86tV3gwRWQMOdWUK7Rcc8dSsp==XypKdB5BMP6QiQ@mail.gmail.com>
 <20261028210844.105c431f@fedora> <CAPhsuW54Tco1Y_khWHeomq_ZTxvDoHFuX77w9cqojuXCrhGKWg@mail.gmail.com>
 <20261029134721.66bb584c@gandalf.local.home> <CAPhsuW5t2OqERqVm5LDCGDjae17LNpijqRgB3mbi8Mmv41P2RQ@mail.gmail.com>
 <20261116103450.4575d61b@gandalf.local.home> <CAPhsuW6p79QFdHUg6RBprTbOVPuhFmd9mNrQqFBJuadMX-bKzQ@mail.gmail.com>
 <20261130131001.4ad016a9@gandalf.local.home> <20261130131151.1f2bbae6@gandalf.local.home>
In-Reply-To: <20261130131151.1f2bbae6@gandalf.local.home>
From: Song Liu <song@kernel.org>
Date: Mon, 30 Nov 2026 20:40:43 -0800
X-Gmail-Original-Message-ID: <CAPhsuW6qqFgkeneda8iXpZV_rzb8TtSXLnxYs+9kkq9rkcv3eQ@mail.gmail.com>
X-Gm-Features: Aa3M54pHl_SobexxO6dLT57axgTySDxw8Zrikr8g7F6C6hmGq-EzhZsDSTUWA98
Message-ID: <CAPhsuW6qqFgkeneda8iXpZV_rzb8TtSXLnxYs+9kkq9rkcv3eQ@mail.gmail.com>
Subject: Re: [PATCH v2 07/16] tracepoint: Mark __do_trace_##name() notrace
To: Steven Rostedt <rostedt@goodmis.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	live-patching@vger.kernel.org, mhiramat@kernel.org, mark.rutland@arm.com, 
	kernel-team@meta.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Steven,

On Mon, Nov 30, 2026 at 11:12=E2=80=AFAM Steven Rostedt <rostedt@goodmis.or=
g> wrote:
>
> On Mon, 30 Nov 2026 13:10:01 -0500
> Steven Rostedt <rostedt@goodmis.org> wrote:
>
> > Ah, I never updated Patchwork to delegate these patches to me and was s=
till
> > thinking they were going through the BPF tree.
> >
> > I'll pull them into a separate branch and start testing them.
>
> They no longer apply to mainline. Can you send another version and rebase
> on either rc4 or rc5?

Please find v3 here:

https://lore.kernel.org/lkml/20261201042201.3199928-1-song@kernel.org/

It includes a few more notrace annotations.

Thanks,
Song
