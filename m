Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646635;
	b=2Jdp/heb572sT/G92nPQk5cNZd6EGTLA8sDj4UFhhfZzq99MD/PaHbCYxFxkUwWi+6Sd
	 8afkMGiXmOpgcJgNQw9VEYAvLYz1h7sBt/yvdspvoGcTWH0VLBupitNKfi9eLby/Ob5NP
	 SC+zlqfumWLYc/DmC8XzigzhSyQpPWN6zvLGF9j4toOEFp1MHiAmpSYNmKdipJtKI62e+
	 qNXUPqa8SHH9B7qqULw1pvxB6HC/8tOGwWV6xf4dGWJIO57ZGz4YDjvrFrgvvURHzVZjR
	 acuQbn5XUBYhuIkJ1lfgtUt79Rvwo8gjKTVzAVJBDm1w9hgDJGaXyQKsZApG6j4dbQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646635;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Autocrypt:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=p5DMER7n/2h6I6/5zINYqsq3iLw/15HT1lmTMajNZJc=;
	b=LEzFwcejFAiSUjjUE5xFCr12S4wg0xuNXhqlV/LwtxSF2+a9dnO/4xMDGcuFe2KYlGWq
	 U5avZJCflJqCBcqvc33+1aF+GikZbdVArHN8rxj1Khge7N0cFsdy6ECyNYb6MGpKVOqR5
	 rP489V5ETICRSPARHGQcwEsalY5bLr0sB5ZUGgCHaXyLr5qtqvfOspHFVYio58hPzBBkp
	 xUhVep8uSor9MLxfrzZgG/IQ763uERjg9VirIzCb0R83YT2LQiYRE1qLoOWEIEl7hZv5A
	 sXkezsc0c6814mwzxLn6HR7n5tFFj2m0F5/HPOTKqwHVvR4jNnkVgEOFwP0JgzE9rvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=P0FhAQuv;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=kC4iN2bs;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C7EC606A326
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 12:30:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C7EC606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=P0FhAQuv;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=kC4iN2bs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796646634;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=p5DMER7n/2h6I6/5zINYqsq3iLw/15HT1lmTMajNZJc=;
	b=P0FhAQuvVXCXzZT8C0r49CMlKxqkN8rua1q1JdcmCmpBGta7SZZN9ytRrboD6LUgzZossj
	TJ62vXDryu5Is7b3KGE1eSpaDTIAukCdFFjCz6/SpoRRg/lxUpvWbHLnyU5XndHpyl/inU
	lFKPv9+0uve5boO6Cjb8VI01q5rbbsM=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-588-OUC4lmQ-OwiPlwblCpghBw-1; Mon, 7 Dec 2026 12:30:32 +0000
X-MC-Unique: OUC4lmQ-OwiPlwblCpghBw-1
X-Mimecast-MFC-AGG-ID: OUC4lmQ-OwiPlwblCpghBw_1796646631
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-48e1d839ddaso2198077f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 04:30:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796646631; x=1797251431; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p5DMER7n/2h6I6/5zINYqsq3iLw/15HT1lmTMajNZJc=;
        b=kC4iN2bsA91zp1xb/IPFZsr6y5WSUhlYTzLIaUwTYnciFT2mAGdFuvwnQJDX0M2ske
         AJasC5JEpr+1JkAzjo7Sy5eDq6nIsyb2sTm7cGP+rpQMixADpSI8/e7m3K2i2AXd2p22
         0KjM/SKCyAuE8CuEfhzP+sdZUtQK79tBcCbksOJyN5nrRWeYGhxmhUGGIEaczxFEhA+A
         xEF+CMKZt64rHJfb/vy7BagpvNlHoPEP9js+Ob6xJIGJmOJJAj1DeAieRzMk78OXwD1v
         akoQOiA8kcSzDTAXC5fXGkasMXSddtw7uJTEWm/EEr2xTduXWDFZ7pcVXZuNaX+56Bc9
         kKcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796646631; x=1797251431;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=p5DMER7n/2h6I6/5zINYqsq3iLw/15HT1lmTMajNZJc=;
        b=Adn+JChZNi1RlmIJNSRFtC3Zn+nUnr59Xbj54eO/WHh9RwCwzDqGdOFz3p/71zMEjc
         3zXdH6oYJ8mN3S+Zv6W45jPl/6D1MG9NrdqSSsLhCKfBmP72L0/C6uIh+8bE5xg5o6fC
         rivu9NwbyUULseLC+c31UaFkcpeNurU8rjpKvaHntiXKSvlGGzs0ZmVvg/9q2+sYiquf
         iF5MazWrq9lvv7zv+T8gLtV/1+dRS+MI1N7uUvJwVW9LwEhb9khgNGWwf7T3OvLnqSI5
         6od80TF2eyJ8sk09pcXDnf5ki25AGEUI1iWW2NqmbJNczSw67pfC49nLuDnGQ9HgyD4B
         hNlg==
X-Forwarded-Encrypted: i=1; AL+hErHwExSd+R9ufSQMEhooOTjMrGCWeKzfcsSzdMDZrzX+1dYh6klpkWmKLcP3wQClJEvN9TJegIG0i6AYYac=@vger.kernel.org
X-Gm-Message-State: APuU4Z9/8rqae4ghK3qpEWC2nAeIHVeINMs4NLepE8HCRWWlaA/iZPma
	4hvxvJk7nJJlFQf3+PGORwUa9sW2VelO5on+ObfMyOJpnk6z4rAbC2u6guC4CpHrYvcRbj3IJ9R
	+qboRfWenhRHVIL55ol076suViSetDg62NcHxckOJfs1tpxPF2FtwVf+qoDd17vu8Aw==
X-Gm-Gg: AZFdTZfgPE8uWMMGoq9DGA0EiPJAcw/bASxiRcBUSmeA4SI8ZA8gr/ABMPuWuLcOcgi
	CWdmYGOmbpY/TOHa6DRnNQqQd3nO+TDohqugWjAy/+aiM33WEw45ASlHyDsxuCjj4VZTBTVnO8P
	YsGJbuKgBXX8L/gVu25s9I060eF/a/aJIdatcNYX0N5Wz8+LhSdUF/yV1ruxIK/IbSbKGGk2DjQ
	bfhAT9P4dF78955sJxSzIVCASduHp2mtzcgsI+NMIrDaMyQsYdSNRMSKdRtTtqEJGZt7arrUKwM
	1bleDvdTq1Y4KL/Hv4BSzecFLMjnuC2xKVC4J18a/IpMI2GNseQjATSYtauIkWGLa1nHoOh0iJ2
	CNQDC/c3wJfBWJAK0PbluV4ZnNTRQoBalU+qxY1zHDXOb4xnC6eSm6MlJ8HjCP+CjOtnoFcwOiL
	Bqdw==
X-Received: by 2002:a05:600c:6298:b0:4a2:191f:7cbd with SMTP id 5b1f17b1804b1-4bbeb8776a6mr196619605e9.11.1796646631033;
        Mon, 07 Dec 2026 04:30:31 -0800 (PST)
X-Received: by 2002:a05:600c:6298:b0:4a2:191f:7cbd with SMTP id 5b1f17b1804b1-4bbeb8776a6mr196618755e9.11.1796646630492;
        Mon, 07 Dec 2026 04:30:30 -0800 (PST)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb ([195.174.134.236])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf168fc52sm87066535e9.0.2026.12.07.04.30.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:30:30 -0800 (PST)
Message-ID: <6c37d10c13281d6d2bee7480500ebb54d7e14389.camel@redhat.com>
Subject: Re: [PATCH v3 05/18] rv: Add generic monitor event tracepoints and
 BPF kfuncs
From: Gabriele Monaco <gmonaco@redhat.com>
To: Nam Cao <namcao@linutronix.de>, Alexei Starovoitov
	 <alexei.starovoitov@gmail.com>, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, bpf@vger.kernel.org, Steven Rostedt
	 <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>
Cc: Wen Yang <wen.yang@linux.dev>, Tobias Schaffner
	 <tobias.schaffner@siemens.com>, Viktor Malik <vmalik@redhat.com>, Peter
 Zijlstra <peterz@infradead.org>, John Ogness <john.ogness@linutronix.de>
Date: Mon, 07 Dec 2026 13:30:27 +0100
In-Reply-To: <875wx6yyz2.fsf@yellow.woof>
References: <20261126130004.127155-1-gmonaco@redhat.com>
	 <20261126130004.127155-6-gmonaco@redhat.com>
	 <DN6DWMLNI044.39KJNBB9RWCQY@gmail.com>
	 <091bc888a43c8b690df49bdc2292dbbd967bdd91.camel@redhat.com>
	 <DN94VGIZQ06L.7HW6JYIMAWZF@gmail.com>
	 <08aa4bd5bbe71cd546f17fa9240154d7de32966f.camel@redhat.com>
	 <DN9PPGBRV63F.21DUTL1IQVKIV@gmail.com>
	 <7d3ff99e29991dadc6630acfb2dfef867334c66d.camel@redhat.com>
	 <875wx6yyz2.fsf@yellow.woof>
Autocrypt: addr=gmonaco@redhat.com; prefer-encrypt=mutual;
 keydata=mDMEZuK5YxYJKwYBBAHaRw8BAQdAmJ3dM9Sz6/Hodu33Qrf8QH2bNeNbOikqYtxWFLVm0
 1a0JEdhYnJpZWxlIE1vbmFjbyA8Z21vbmFjb0BrZXJuZWwub3JnPoiZBBMWCgBBFiEEysoR+AuB3R
 Zwp6j270psSVh4TfIFAmjKX2MCGwMFCQWjmoAFCwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4AACgk
 Q70psSVh4TfIQuAD+JulczTN6l7oJjyroySU55Fbjdvo52xiYYlMjPG7dCTsBAMFI7dSL5zg98I+8
 cXY1J7kyNsY6/dcipqBM4RMaxXsOtCRHYWJyaWVsZSBNb25hY28gPGdtb25hY29AcmVkaGF0LmNvb
 T6InAQTFgoARAIbAwUJBaOagAULCQgHAgIiAgYVCgkICwIEFgIDAQIeBwIXgBYhBMrKEfgLgd0WcK
 eo9u9KbElYeE3yBQJoymCyAhkBAAoJEO9KbElYeE3yjX4BAJ/ETNnlHn8OjZPT77xGmal9kbT1bC1
 7DfrYVISWV2Y1AP9HdAMhWNAvtCtN2S1beYjNybuK6IzWYcFfeOV+OBWRDQ==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sun, 2026-12-06 at 20:45 +0100, Nam Cao wrote:
> Gabriele Monaco <gmonaco@redhat.com> writes:
> > On Tue, 2026-12-01 at 21:25 +0000, Alexei Starovoitov wrote:
> > > Porbably no need for copies.
> > > If your names are in rodata than __str suffix on kfunc args will do. =
Like:
> > >=20
> > > =C2=A0 void bpf_rv_da_event(const char *mon__str, const int *id__null=
able,
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 const char =
*state__str, const char *event__str,
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 const char =
*next_state__str);
>=20
> This function signature works fine for DA monitor, and somewhat fits the
> LTL monitors. But I fear it will be inadequate for future monitor types.

That's right, and it actually doesn't fit LTL completely, since it assumes
state__str to be a constant string (the verifier would scream otherwise), w=
hile
LTL builds up the state based on the states bitmap.

I need to experiment a bit the various possibilities, what you suggest late=
r
(using a struct to embed relevant data) is still on the table.

Though I'm starting to think trying to fit all monitor types in the same kf=
unc
is adding unnecessary complexity.
If all monitors can have a tracepoint printed out as "from x event -> to" (=
or
whatever more general for "event"), we can use the same generic tracepoint =
but
the kfunc calling it can be different (e.g. using const where possible).

What other types of model not fitting this pattern do you have in mind?
Sticking to a generic printk-like stuff just to share the same kfuncs/trace=
point
keeping in mind, one day, some monitor may be different enough to need this
generality isn't convincing me much.

I'd rather really have per-class generic tracepoints and let them do what's=
 best
for their class. Tools can easily adapt to that.

>=20
> I am not sure how to write a kfunc, but perhaps something along the
> lines of
>=20
> void bpf_rv_da_event(const char *mon_type__str, const char *mon__str,
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 const int *id__nullable, u=
nion rv_data *data)
>=20
> mon_type__str determines the data format in *data, and for DA monitors
> *data has (state, event, next_state).

The verifier is going to need to know about the size of data (one more
argument), then on the kernel side we'd probably need to copy away from dat=
a to
avoid concurrent changes.

That's another option that probably would fit better LTL, though we'd need =
to
define a struct type and stick to it.

I also thought about passing the string definitions as a RO map and have th=
e
kernel do all the formatting. So we'd pass the bitmaps (or states ids for D=
A)
and string arrays and let the kernel handle it.

This would have different kfuncs per class but could share the tracepoints.

The error tracepoints are still fundamentally different though, so we may n=
eed
to have separate tracepoints per class anyway.

What do you think?
Thanks,
Gabriele
