Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238756;
	b=hmvmLO8dGzmGISiCXNxXxIxA1B0WXv3+/FABxLHnjempzACyp3xHbfbZAlSwYFM6M0Gn
	 WvUoZOcKJw2r4w7D2yCs7AWfZoexgKDXuvFrZyojkjZPfzqZasJYFWibenl6MxBoemv23
	 dqTVqDCYHABEFkdqQXRJIkErk85lEtimh4xUutVUVIcvSeJPiYieHJL7uK2QO+DzpR0Vo
	 6J74H3eneo+X2k6VFeVdcTcoq6lT7qPi9MO2+14aNQ2gUt8tJI3Fl+Cq/gLLo5fq2PKqa
	 kyg5Fx7k+OCmxIPULueIo+cqEIWcWtIbtgB5MSSjX2ZS2TAJ4mciLALPz/NpQnXEK6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238756;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Autocrypt:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=PUnVduY+FH4zzlXAP4SEFuJCx5Au+9kfOgIK9xx5xm8=;
	b=camZFoN39T7EmVbbqQ6Zg6odU+x+FI8RsigumkWRwPOTpVtpNd14JcXYXsUtX6fFbweh
	 3dyPheY4kvRBra0LLcPSDQGBNfo3M6ACDYqtg9AWBVo4VGFjLGINGovQ/iZluRHwroMvL
	 Y0OgP5vYW/do4s0sZ3EmIxI/C7yGZXYzqZMCfrRIWl69tjMMLldz0q1ovT7kaCKpEJtVb
	 QcZU28xUNIZ3VMyTuYD+sbJqYWLfNm0iqZsn1RfOPFxQ8lNVgo0YVB+03A7PoYehRtEUO
	 SKcK90u6/ESrGcgDgIaG58S+yBdIaWxyebl3Ug5d4nccmkCQKgamkPppFK55rT7Wp5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TNqh4n8S;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=AGkZTwrR;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CD7F606A336
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:59:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CD7F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TNqh4n8S;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=AGkZTwrR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797238755;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=PUnVduY+FH4zzlXAP4SEFuJCx5Au+9kfOgIK9xx5xm8=;
	b=TNqh4n8SPBW+rCJvgEBDJC0elzb/q42JfmdcbHkYa1AR8mg6Hr/Z9U8R4Q2t0EwtC3yDnf
	rCbo7FPPX+Sjkov39uDpCHFqEyAZgNkq1T05Apt9Rv0yQorUFOyqYgmEImW8hTpMwosRTO
	XL/+3dxzsEHOGHqwTbLN5NjHAoipc50=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-76-X2wulozxMPK4nA8-MNVIng-1; Mon, 14 Dec 2026 08:59:12 +0000
X-MC-Unique: X2wulozxMPK4nA8-MNVIng-1
X-Mimecast-MFC-AGG-ID: X2wulozxMPK4nA8-MNVIng_1797238752
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-48fbcf023dcso1567098f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:59:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797238751; x=1797843551; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PUnVduY+FH4zzlXAP4SEFuJCx5Au+9kfOgIK9xx5xm8=;
        b=AGkZTwrRrH2Yq9FVXzOaSsOHgttTpCJdPlkKLSk/r4YDWdgsfUca6nb3IXyaB7UU1t
         D8CzMEuPK3s8RlLdCjGFtj4eX8csSZ7G3KFIEEmTwT/j8Bi/G9QfHX0EA/24j35fK6nL
         jIUXlNkjUp1hBXmeeE4P92DXfbxJsDXqY2LwNmIgH2bh6huz1BwATfYo4edNpB9rktyn
         r9ZJCSsgLPZlwsn+A50DJp70VEx1wXBujsQm5bj7ND1mdSFqVfXBVonHwHJU/IrCon33
         wthHWyGphou4FYa4wc7flItTizNApjIsuiHiK8oneDhQVi/hUMwpv9GfIwwBp54nz50P
         8FYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797238751; x=1797843551;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PUnVduY+FH4zzlXAP4SEFuJCx5Au+9kfOgIK9xx5xm8=;
        b=D2i3GeVagqz0WubMTidKDNVMqJu+90OsuoK0wGxr0aOtc3MN4rJXSQBbsKffNsqtQr
         SK0RLCfNriAVQQVmuG+tTYJDEf4tcKoh4OhFTnbFl5nJ2j2ZBQIx6lIpXqJCbT+/+1js
         ahfUsfs29R5xeCqItCYVDQFmI8xdIZcV6yAmYb1ogakmT6MmM+T+r9J5xFT2LjRrhB53
         gmb2u7L1+PBUz93OFeu7nK2sNoOXF9PRqQDOkmKRJj9NXqNHCP0G3vBzIIF1S+zjWIHZ
         L4j2ZWtKm56fSscBcPCYMMjS6TQpFKcJiuedbcj+SUmNshZ3qsf5gequ0o70LYAX+yGg
         7Bgw==
X-Forwarded-Encrypted: i=1; AL+hErFG8Vsx+FO0XKJzDyaWHEWOfozCKQx+SIxF/c5+UR0DTImC4qMwVlg++qH0oaOBi/T79uxPrOn1W+9T7dM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEktFRGArOzymMUvGThSi116tlPk++nrYAfTNO+B3a+KQbijONo
	dBkMlukVS3XyiA3QU368FZZ4TdAihTf2vXsjxOfhmmcyufJmwIZyNHewOYyLNfvzoDkLmPxT14u
	HOw6SUN6Ot83p8LZ2clyqD4kJ8khqJJNws53KHnS0x6Ml+x8a9WGhn7eenGnjkR1ELg==
X-Gm-Gg: AZFdTZfFPvsbgn5vd43LFg2xDapyNZtezoJLYgUUDTKXtaRoExDtbxA1ogWzCtSD/r1
	qpn3bUJtppEdqNUPRIF3jht3Z7WLC5GLfRau5EHr+FqqYI/sLQwXSJyznzRspwFV8DhtpqGyGff
	z74KXzmLMKTQEejJ1GGiiSIWJGJUaxMiB/i9326RdpXVXMfiSW4JpinFQEO/NReGBf2Q1GvEwzV
	YM0x/zuNCCz37uGyIpd7+ifs/Fczrg1rX7Utm7hxRAjxFfcHeldad24pA9TOn5pEFF/XL0S1G8r
	XBGWfrMARjyqxdMC5V5BE3gyINZEK5GhGbJxVYOZNfpH8j6SSE88Ox4IyFz5pVWMQ9HzJomHths
	5A6xKPIDmDClZ6qZ0b8C1F2dt7Uy/gTpSgiMZcd5sFLlchueu4t1exD1toFwXT/BzWTgWpolaoU
	cF
X-Received: by 2002:a05:6000:2484:b0:4e2:b959:d45 with SMTP id ffacd0b85a97d-4e55823f46cmr8516483f8f.29.1797238751460;
        Mon, 14 Dec 2026 00:59:11 -0800 (PST)
X-Received: by 2002:a05:6000:2484:b0:4e2:b959:d45 with SMTP id ffacd0b85a97d-4e55823f46cmr8516458f8f.29.1797238751014;
        Mon, 14 Dec 2026 00:59:11 -0800 (PST)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb ([195.174.133.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d9166sm9433783f8f.24.2026.12.14.00.59.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:59:10 -0800 (PST)
Message-ID: <38172c3464dce707eba16c238d05aeb0c7a2655b.camel@redhat.com>
Subject: Re: [RFC PATCH v2 0/9] rv: Verify generic IRQ context transitions
From: Gabriele Monaco <gmonaco@redhat.com>
To: Karl Mehltretter <kmehltretter@gmail.com>
Cc: Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu
 <mhiramat@kernel.org>,  Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Thomas Gleixner <tglx@kernel.org>, Sebastian Andrzej Siewior	
 <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, Ingo Molnar
	 <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, Andy Lutomirski
	 <luto@kernel.org>, Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot	
 <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, Valentin
 Schneider <vschneid@redhat.com>,  K Prateek Nayak <kprateek.nayak@amd.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Wen Yang <wen.yang@linux.dev>,
 linux-trace-kernel@vger.kernel.org, 	linux-rt-devel@lists.linux.dev,
 linux-doc@vger.kernel.org, 	linux-kernel@vger.kernel.org
Date: Mon, 14 Dec 2026 09:59:07 +0100
In-Reply-To: <awq_lh1x7P6NQrx8@gmail.com>
References: <20261107171252.25090-1-kmehltretter@gmail.com>
	 <9419fa94de8acc8f1ae445004b77d20d0be3e98e.camel@redhat.com>
	 <awq_lh1x7P6NQrx8@gmail.com>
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

Took so long to come back to this, but here I am.

On Sat, 2026-11-28 at 12:54 +0100, Karl Mehltretter wrote:
> Good point. With the BUG_ON() in preempt_schedule_irq(), every irqexit
> check is already enforced elsewhere.
>=20
> It seems dropping irqexit and its scheduler tracepoints is best.

Agree, it doesn't add much value at this point.

> For irqstate, I injected faults on arm64 and x86_64, with and without
> lockdep, and went through past IRQ context fixes:

How do you inject faults? Do you change the code to allow some unexpected e=
vent
ordering? Or simply simulate events in the model?

> - Its only unique catch was an injected traced entry paired with a raw
> =C2=A0 exit.

So if we see something like this on a real run, do you see a potential kern=
el
bug tied to it? Or only wrong tracepoint reporting?

In other words, if the tracepoints you receive give the exact representatio=
n of
the system (no missing events) and the model is correct, what may be causin=
g
this?

I cannot think of anything else but a bad state corruption, not something w=
e
quite expect. But I may be missing something.

Validating existing tracepoints are consistent is also a use-case, by the w=
ay.
But actual bugs are obviously more catchy.

> - A leaked PREEMPT_RT serving-softirq bit was reported first by RCU or
> =C2=A0 lockdep, even with lockdep compiled out.

Do you mean even without lockdep, RCU would eventually report it?

> - It would not have caught any of the past bugs I looked at. Most were
> =C2=A0 preempt_count disagreeing with lockdep, irqtime or nohz.

What bugs are you referring to? Can you think of what is the rule that is
essentially violated? Would that fit an RV model (e.g. DA/HA or LTL)?

> - On a Raspberry Pi 500+, it added about 73 ns to each
> =C2=A0 irq_enter_rcu()/irq_exit_rcu() pair and had no measurable effect o=
n
> =C2=A0 hackbench or locktorture. PROVE_LOCKING added only 12 ns to the pa=
ir
> =C2=A0 but made hackbench eight times slower.

That's reasonable, lockdep adds a significant overhead, if this model can c=
atch
even a subset of bugs you'd need lockdep for. Having it on production kerne=
ls is
definitely a use case.

> How do you see it? The results above only measure detection beyond the
> existing checks. Is irqstate worth a v3 for other reasons, such as
> running a model of the IRQ context rules on production kernels, or is
> there something you would like me to investigate first?

As I said, it isn't clear to me if you could get this monitor report violat=
ions
that only (built-in) lockdep would report. If you could, that's certainly a=
dding
value.

Otherwise, since you're adding most of the tracepoints and then roughly onl=
y
validate them, we'd need to see if irq folks think they are at least useful=
 for
observability purpose.

Thanks,
Gabriele
