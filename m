Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836014;
	b=soJ4p3g/DgARl/Hek9O9kMVb6TYYZnRUu/ozFIbA8hCxaebKoVK82/LJoiVl3bIcUM9i
	 Cg9VMYToxAQZgJdpvWW7M09OlcGvICDXvfqxo7/CSZV7iw2bnexWmx0t97T50gzXna7ax
	 /3JyDnbrV0QoWWlI2u5oqoFAYD55zjObK0T4k/e2R4KpxbMU2Mbs6TRwHRvVeKgn3LbZN
	 c7k8svnTMVpxNutmBbbjmS4NUGnXNxG3Bp5JKfWHEAcD9D0fKEA3PwjZpTAkZ/0xWVUde
	 b7PS9KfV+WbAhkfgp30UWGmPdb2kdylGPRaOVpiGMa6cPQiFLQoxDviOhgXBMTjlUTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836014;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=shxCa2CPNR//3z/GL2J8nngIyZmYuJPzojOLDBkDnxI=;
	b=Hjkst7ddNcJsAsMMIZ2Lie3M8DXDLe7usghvbTU2qf8ZVUVrABycETkGv6rwXSOTQftL
	 Jr3o/C3etcIyaOJ+3diJKgzTpvjkks+BOfIghjAA3cdY+zPcyFxgF2O7aqncT1J7ZwrF1
	 z5DVWwaeGx9IkWFaUEUAPc0JQqLyS4OYLfW75a5Sg0qiqHMid3qACdcrhdmrC+4g8nSlR
	 1BmYjFUNG4nyeLhYdbALbCMQIJz3kv35IKYHwgr55Gr1tEu6Ou7xQPNWOZcN+/SMZJ221
	 VX9VYWtRRJ7Zzg+yQFyVQCVITx6V451zvDjhEScv7KL9YK+qV15qko/RSCJsA2QnhEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=etqh72dr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9D98606A330
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 17:06:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=etqh72dr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A703C1F00A11
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 17:06:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836014;
	bh=shxCa2CPNR//3z/GL2J8nngIyZmYuJPzojOLDBkDnxI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=etqh72drTLBfEx9LEzXfnJZnjdIUpOhBWydrpj+ck9Gi4hAR6ojO1kNIwoXdBtNxn
	 axzVrN3Pe888LN55TmuShZD2gX5jUL0fT9Db9LkUhLHnIEgtaVVROoBGQuvQhY2bgb
	 v/6yNmkJKIKqNe1OUPw/IhLDJdSmfGEtq/5NsG9f5zDFjL485Y9RL0uKi3S8QIj8ep
	 0Rd8PIYkMyZNAIoGkwXm0kHXxTRuyeNEyViRa3LNG+zuiLOR1E+FDt0tN9Zt7L24dW
	 gyChAjovOIsmqAC8yD9Gui47QvUFmn2IInez/CVsxkRP5cpVHE1l7u3fpkTH00nmkj
	 ObpNl1RVhuGlQ==
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-93f20b304c0so115525885a.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:06:54 -0800 (PST)
X-Gm-Message-State: APuU4Z+VgRzt+IY2I2X7K96oJg56If8wMwyZdHaxfXH88CwGCvg+vsNP
	FimlruiTc5+3Uixlnc9ID2NF30xibB3HC1iAc1NjF+rr/6nONtDrCG+XsrCh88EdtewUF1XXt6C
	V727nJUScRXFIdHCshcmtKGs2HXrZCdI=
X-Received: by 2002:a05:620a:284b:b0:944:12d5:fd45 with SMTP id
 af79cd13be357-94ac2f9586amr605144385a.70.1796836013929; Wed, 09 Dec 2026
 09:06:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208212023.2149318-1-song@kernel.org> <20261208212023.2149318-12-song@kernel.org>
 <20261209112810.023c2c0c@gandalf.local.home>
In-Reply-To: <20261209112810.023c2c0c@gandalf.local.home>
From: Song Liu <song@kernel.org>
Date: Wed, 9 Dec 2026 09:06:42 -0800
X-Gmail-Original-Message-ID: <CAPhsuW6mEv7G6Hwb8iPHT3to9hVmAqgFp_RoGsGDOqk15c4F2Q@mail.gmail.com>
X-Gm-Features: Aa3M54q4OFxjuNsQ_W1fANhtDq7hLp7xsd2kErPIO4MoGYuoeUNAQRHo_YEXuaU
Message-ID: <CAPhsuW6mEv7G6Hwb8iPHT3to9hVmAqgFp_RoGsGDOqk15c4F2Q@mail.gmail.com>
Subject: Re: [PATCH v4 11/31] tracepoint: Mark __do_trace_##name() notrace
To: Steven Rostedt <rostedt@goodmis.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, live-patching@vger.kernel.org, 
	mhiramat@kernel.org, mark.rutland@arm.com, peterz@infradead.org, 
	ojeda@kernel.org, david.laight.linux@gmail.com, kernel-team@meta.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 8:28=E2=80=AFAM Steven Rostedt <rostedt@goodmis.org>=
 wrote:
[...]
> >
> >  #define __DECLARE_TRACE_SYSCALL(name, proto, args, data_proto)        =
       \
> >       __DECLARE_TRACE_COMMON(name, PARAMS(proto), PARAMS(args), PARAMS(=
data_proto)) \
> > -     static inline void __do_trace_##name(proto)                     \
> > +     static inline void notrace __do_trace_##name(proto)             \
>
> I actually do not think this is needed.
>
> There's really nothing wrong if this gets function traced. If the user
> doesn't want it, they can simply add it to the set_ftrace_notrace filter.

We can drop this patch in the next revision, or when we apply this version.

Thanks,
Song
