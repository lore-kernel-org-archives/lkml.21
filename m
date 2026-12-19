Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797642846;
	b=JabhSbEu9Jbxy253xeRAKd9fJSD76bwyr9OUyo7LOeN/65uc3BasRtbJRjBPtFDC534Y
	 2Z8F3QyUmlCBk3OM8/V4W8eSVfytoZSrFVTz/fPVud2Ox9Z62tmR79xygFHzPshJiunnb
	 WfypssxV9sKc+aupYWhyFPxbeLXxWbfe0B4esIEZdfnacHe08lEShivXB5IpZbJR7Axzw
	 47D7NcwS0UgEbM98WlrbsAGR+CC09C7sWmorELBC1btBi2R5bxn4LIesUoTDBQ0lJCjvb
	 YKdtxmIgq7T9YgP2U1Ex1sLYgoC1VnvstRGSDAWcp+AG6u2hay7qClIEhMAm5jnMeeg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pAO02CXV0NzBr1e7DVItKclHFNSMmud1Wz/+feiJUic=;
	b=UE9PJBuHihNjEV2dE5DhYjuvfpO+f8tX29LjTfHe9LdGY8zoX5OXAGmm2mB9xqrqZsRb
	 Y4hy2t12tXjybH3Bx6vq0PqDlh+pkjBhiCZA0iiewNjW9bz1J9lJ5blxbdrOAVmKsfSd/
	 kq8dJwPMRx+0qfmF1f/Bjy4LwIcyyyJwaXoYYSjEpvXMzqw3uoJq32cJ8IHolhvCDTSWL
	 E+IdEaFs+TVuktYiugM87Ik4KfRWZ3lV8P/XyxhApTihHpcv2J0riF5bdnNwt/7KG0yqh
	 8XdqxTzGkeyFwT/BGM8Vghg3/ae4Fp43D4oF5Vn4+N+dkZV87sXzFimLrXnflwB5gEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gAicVbdJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.42
Received: from mail-vs1-f42.google.com (mail-vs1-f42.google.com [209.85.217.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D0FE606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 01:14:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D0FE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gAicVbdJ
Received: by mail-vs1-f42.google.com with SMTP id ada2fe7eead31-7db17787a16so740605137.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:14:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797642845; cv=none;
        d=google.com; s=arc-20260327;
        b=HNe9jqs2ZseXC8/mcyA31Wn/qx+wEZC6h60WY17DSruuavW9s6oNsyOlpuanPG6LJW
         0QH/k9OzimzW06PcQ0bXAY6BZVQSw2RICKlwrq5syBiwWv2fW1IOAnK/NHEkJrn2EkbF
         8KDaN8t1ABUpPYEooYb1RIztMaeXWYL+l7Loic1y2Du78ja1IQgrdAQUIkK4Ry/kcZuH
         OCiNbF4+FUNt5mDF+T3LmYioMcZAijIS8UJIFvtrMvhvutE4u+YAiyI0kr71EgDzr+iD
         lsfAkWPX4iiBytnWbhq/6FNPKx4AnL1RLOixN5T2Sa5EpRaggvvGfeNynsCToGH3utLp
         C5iQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pAO02CXV0NzBr1e7DVItKclHFNSMmud1Wz/+feiJUic=;
        fh=Y9B7jyuvxo1Jw/OWAXgvxpExmCqlvh0BgCFEkSTGU3o=;
        b=pFvNtjMwYPEBSRe1bFfHmGs2d44lWKH3ROqU9iqJaWx9t2xunTUIwTy8/rbdxZEHA1
         BxBTnQ7hWLpYQg4Ti8ClAhpON6P+15SDh+eKH0Ycm3HZbJsC660Ywgc9Jpvl5JUVzb4j
         Zg8hkZGOCQAr51PMgTuLlKxVfNVi0LIQMCRLwY6gKTlTHqUSUV+lJ//OIFsmebcVSUKv
         6TsqdxgfzkvV6kSgulqcchzgxnP4c+PRiwaGuaj09rlAoSsbnAX8mpH6M4+d1by4a+TH
         bytuUtyaX731392UR2ErWkiexuaU9SOO3gdNSXc/flksNtBmwopHJvfScqQOxlGZIP+t
         LGFw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797642845; x=1798247645; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pAO02CXV0NzBr1e7DVItKclHFNSMmud1Wz/+feiJUic=;
        b=gAicVbdJkVOaGT9B9JtQN/z4KO+Wbt4f5SR7ML9Frf3kUlo1FdyauxHGexVMj8xP3q
         UU+AaYJtg3S30zA8+jjsWZyz8xxncDJ8wtBnrn+uCBBoloaQLBGtMsK8m1ooJeUk6dFT
         /JGl7w2nRIrJUJIRKoCgCx+cft5ru7DeWpod/UFaJihwa5qEGoYgVyj+cJJzLSnMLO3z
         NpvNcrSKVrbkuAanTClgbtGljI0gnvyi6p4JBKYsMkmtmcI9FMOCm7wtLL+dMZpA82dR
         nknCBtRhTZuVABYSNpr0c70d+YFXItfK7qqzI/oeZGu197BPwzUiNtVljQy5vlDyLKiI
         6dTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797642845; x=1798247645;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pAO02CXV0NzBr1e7DVItKclHFNSMmud1Wz/+feiJUic=;
        b=JnMeeOXj9Vwkp3d5FIKyhccjahUAy90BhW74uVl7rk6Re6K1YAttautObm/qI8SHJ/
         1cmZzWH/abmPypVWSReUhvQ9p5qJF4D+YrVrj/cVlWRJ/KrBHAUfcJggCMs+TJ5K2sDD
         tWbORxEkehb0WB6n8FZ8Z5k2fPOBN4wkbjZvXvrj5mSLjjUib1qt3lsKNRAG8eYg/SHH
         POC4PR41o/q5+fdRKtTBKmwbHwhIhqrXQKJzHhra0dOtfX4bjl2XrqtgAvYH4YpshyXv
         87xwQlrOGR7wANbu1a5xPeCWN0qpHr4NFypj5N6i31aWpsaVXQNhMx56qLOyPmRm6mei
         yhjg==
X-Forwarded-Encrypted: i=1; AL+hErFckHJwoJiNge8bP+h2Ho763/hW/HggsEyUCK50jHEBdOPO/4wagaIu3NMMqfnt68RzXpI3v9NNFebpu1Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHiLKojOfGlLWda1fYNNn0Lto24SRnnvj8JjGUnnv2QP91DpH8u
	JUnYvW7rGfmQI9gdqZP/H8xaNh1IDYVhnas0RrYyHS/lA1ujKTptRjwGryOWFK6hQ85Ea3hwHmx
	8NE0ZoO6YXoBP//Q2GU33EMPDFV5Jq0g=
X-Gm-Gg: AZFdTZcG5DkG00T+p8wGYJsTU2UMtpsdsLomfQJ8PgpkDyVPwzUbjpysjcfbElBnYmF
	h3e5jdZTHLi/QF6CBeAHmNAn6ctAm37fm5Rr2Bx2jF+z/QZQ31KKBN49UD5cAlnUs04ZOZXnOWL
	N/OwZH3kYYkOafTeAlA4w6doJFpkv7aoChBzUY9g4QCVKgNlYhGzPUen5YnJoZGbdT5O3qE81i0
	NJglgfNuC7y06tUbNrJzAScraADn/mr4pGUiQlHYbAC85DEznsQYwV1sNDxdVnn7a6yP/mRwCvb
	69DbWztws4L/NyhHxlGpE3th0IHl5Fef7UqWBnlQmBSsKzLDZzudc33JkJhxJ4dI0lf8adqwJh5
	pB8zBXCUHl3xvyZH6poQsSM8e0szY09VSy/0AReSN0Y9r0tR/ahrvtlPKkaypfAAuztGyhbSxQ6
	BGwFU3igjFGTBF+y2yRtln8QjyUyj7Jvs64HTY9cAqT1GfeC5xqze2Gk8keHvviEE8zknIlj+o2
	dogmtd1pe9ahnX4drDjXRA2brnBIiXBXpBQYB62F+PpGzAnUWqa
X-Received: by 2002:a05:6102:292a:b0:7dd:8c0b:ba05 with SMTP id
 ada2fe7eead31-7dd908c41b7mr94284137.32.1797642845292; Fri, 18 Dec 2026
 17:14:05 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-submit-acx00-phy-stats-v1-v7-0-d32bb6de5669@gmail.com>
 <20261210-submit-acx00-phy-stats-v1-v7-2-d32bb6de5669@gmail.com>
 <2d96ae6c-8e91-43b0-9a20-1d5887273737@lunn.ch> <20261218165645.3d0311dc@kernel.org>
In-Reply-To: <20261218165645.3d0311dc@kernel.org>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 18 Dec 2026 18:13:54 -0700
X-Gm-Features: Aa3M54qcrg_K2lAoYY2As__-EMNVO8InXFt6vvWXNYYxQkOZ-txpBJRYf6NsvpA
Message-ID: <CADvTj4oP5Qn2OBghSo2B9+3hQvXqLGc48r=BUSWfzinY61M=xQ@mail.gmail.com>
Subject: Re: [PATCH net-next v7 2/3] ethtool: document PHY-dependent receive
 counter coverage
To: Jakub Kicinski <kuba@kernel.org>
Cc: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
	Russell King <linux@armlinux.org.uk>, Willem de Bruijn <willemb@google.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Oleksij Rempel <o.rempel@pengutronix.de>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 5:56=E2=80=AFPM Jakub Kicinski <kuba@kernel.org> wr=
ote:
>
> On Wed, 16 Dec 2026 14:23:35 +0100 Andrew Lunn wrote:
> > On Thu, Dec 10, 2026 at 05:17:56PM -0700, James Hilliard wrote:
> > > A PHY can count a frame with a bad FCS in its receive frame, byte and
> > > error counters. In particular, a frame error count does not tell us h=
ow
> > > many bytes were in the damaged frames. Describing both rx_packets and
> > > rx_bytes as successful traffic implies a guarantee that these hardwar=
e
> > > counters cannot provide directly.
> > >
> > > Document that RxFrames and RxOctets may include errored traffic and t=
hat
> > > RxErrors can overlap RxFrames. This also covers PHYs that count only
> > > successful frames, without changing the values their drivers report.
> > >
> > > Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> >
> > Reviewed-by: Andrew Lunn <andrew@lunn.ch>
>
> "may or may not" sort of definitions are pretty useless for the
> consumers IMHO. The commit message talks about how hard it
> is to subtract bad bytes, but the documentation now adds:
>
>   +Do not assume that adding ``RxErrors`` to ``RxFrames`` gives a total.
>
> So frames.. AFAICT there was some back and forth on this topic (why not
> subtract errors in drivers which need it), but I think we swung too far
> back.

So, doing subtraction like this is somewhat complicated when
it comes to correctly handling edge cases, the values are polled
separately which makes things somewhat complex as you don't
really get an atomic snapshot of both values at the same time.

We can do subtractions for frame counters but not byte counters,
in fact it's AFAIU entirely impossible to do for the byte counters
since the hardware does not report error bytes.

Since these are likely rarely used diagnostics I think it's probably
good enough to just report them more or less as-is from the PHY
registers.

> In my mind the definition of "success packets/bytes" should
> be what was passed to the next layer.

From my analysis, that isn't possible with this hardware as there
are frames which affect the PHY counters but appear impossible
to forward to the MAC.

> If we truly can't do the
> math that's fine, let's add a small asterisk. But let's _try_
> to have consistent definition across the devices.

I mean, we can't do it with bytes on this hardware since the PHY
hardware does not report error byte counts, and we know the
bytes it counts include frames that increment the error frame
counter.

I'm guessing precise behavior will vary a bit in practice between
hardware so a looser definition is probably the most practical
option.
