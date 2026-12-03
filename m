Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796317792;
	b=sFIuqU8NQRTLReYtb+4oQDmUPpVkTc7TwfwJl9it+kzvsGoSSa2kVqDmK+2bsUG3CSkm
	 nONoTeY5g8bPFHLr0W2fUdWS9PJMIzpabLT2lYN7A2nFic4urnhiUXyXt7j1wmrSX8x2u
	 u6TvMvFHOIr4e7ebsIf7m2nZEbGZk1Y+Qm07M/usDLmACg7tfuY0zCn6oNidZWR050VyV
	 KlOF4qEPyMM6eIT8yFPfM6pxN0243AH1P2JMDkWCueBpHYkTVtpNFMohG6pTeNdHGvVjW
	 uulC80G9EPO6DdE36WFM/o8iEBlQpnWvrQ2z0fZkDjW+q8W3NOvkA9HDxd2yh+gwsAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6wfDSBSvYPgbnPX/IMDpHMCvuolkErrcQz4fZovcGL0=;
	b=3t1CKbHOM/U+ketQ4mJr+dj+ibK0vbgP0qmF96n7JGx3JbjjyXoz91xjxih8PnBBSu1Y
	 y6+2KL8WJhjEVfMR6FsPzzHCoBI+x8Jh4XUhWN31N8aQ/wq14To3CpPPD902RoemDJFec
	 vGLRwOGRo4UVFUb2fp++CZQ5SC4avgH/16LYviJA859KcLzeAgsN8OycL/BzS+iBCks1D
	 dI8sdsPTlqmXPg//gh2e3rtMzUTAGJN8yjThyNQqbLbTNLqlTYbGthJen82rQbFOCvfvY
	 OiCWguEe2Zbh5pcjQdhenfCvql2sH6bFfXuJNCs/wJBD5WoMsJHgHOd0t2TQecR6//Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QuQL9rJE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69D0E606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 17:09:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69D0E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QuQL9rJE
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55c7445cf85so327511cf.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 09:09:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796317791; cv=none;
        d=google.com; s=arc-20260327;
        b=nKxpA8dhgxl3Jku6l+AaDXnvwWxrqGhMXVIoqFm6O636rCOcUJLVfL5Op1tOjfcDCw
         Fmnha76h3tXsOrvhkF8qcRy2kPwbmNA4zZACMpEgaHu0vuoiVrcmzvgWpvzfj/pTpjZk
         P1xCjen+adSASDWaj2p5Mq+897jsBzQccfUCGsqbHuoGVx0G192nE5A5kqqT4bc+FvPj
         bGcVre72edVi02TuG5A0Qy9VbWcB1vDqr0yZZyaCm0lyXS+cY6+FlHDwq+KaTEtvCar0
         LYfnJE3J6SA6n1Ty2toA+DEH8zbl98xEF45uNPC34WbTYEhJZYSqXvSWGvZTUWA5fVxw
         wIXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6wfDSBSvYPgbnPX/IMDpHMCvuolkErrcQz4fZovcGL0=;
        fh=y1QnHWNPltk0R9dkarMMHTAPcWydChryFDMzYF8x+rc=;
        b=h2iQFjibaLx2rGaII7ZLSAte4JrzJJzuROSZPVtUqUKlK/e85BVefgCNWCPxeCYXqS
         imFBUw7UemsULGP7phWERUYL3UiXIn1c06TkvqohuwBJxkQC8aECQKe/eZ6c2kuktUjO
         LNziYLPCpsYlt0pWsiuNv37WlbEi3/4Qx7YZNl7YqsbZbN4pgWGzUZWc3DzL7CK3aOpD
         m2XtQpJhufPB5g/lBLRF7iGGaTkOYWwi8IJojgjhAQdA/Pbdg7uReKYSdfS8xuKEr+Ym
         M4zlxjl5WfHEbageelyRbLtUwuMdCa5RfRFu+xa/RU8dCmXZ+5RUPzNz2yhZg4mUhcgO
         eKxg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796317791; x=1796922591; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6wfDSBSvYPgbnPX/IMDpHMCvuolkErrcQz4fZovcGL0=;
        b=QuQL9rJEOM/HI+iLSSIVJYIQm6dHj8NadJmx+Pjh5zLhBm5bewR5Mqk8TeOd/T5NRc
         FaJWmoQTq7A+Lx+ElstV9TRWnyNPqC80TirqpzCfMVuWt5BFIUng3kxzLc3jUvfUaiSW
         Hh8BiYxLelcF1mgRut2s8bN8NBI31/VnFDRsi7miEM9HdV9r4uXtkLsj7LXHlgsjd5BF
         amwsHDPczcrHefP7UmyTeFfx6YoYs+YQwmn5AuX4IBvUTGVS4EHTWPEloUL7R0JKohsI
         dweke/eSp1OETzvCI/rlBZDyWhgQFdBYCJgyWR74KGXVceyeWkqUK+rhmhaSCfyQnGQn
         UYMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796317791; x=1796922591;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6wfDSBSvYPgbnPX/IMDpHMCvuolkErrcQz4fZovcGL0=;
        b=Ozjofk0eD5eWnAl6AbRAg65qOx8vnVlEDnLNLaZCBeocu4RY+AJ5hHnKnixv6foi89
         4xBuuD6kDom5hsEd3XAxQF+qsgTUQIbEVahZoxu1hKf9NEL6h3vsm6PdcKLhH7KnSX5g
         BYnlRNhJp1esHoCgMc+aC8e/ZEuP7/QYZF1m9+rQ4HhxeNt2pOIohjEOa3PcVEBm89ab
         NCKtFKRKnh7Bpk5CFgBgVLWc3VPKWAJQ5X4PphZigYZgan3wl6JnYs1we0YPxLUkeuKY
         N6ixvrhXoi5si110XB+sSi/6a+hDmIbwQhAdzAPnqdIiNSRAoohZZbrCBh5TlbTE1Sfl
         Rbrg==
X-Forwarded-Encrypted: i=1; AL+hErGdffCXJP1COlBkXSWYcOOqEudwoHm7ZFCrvnikgfC5L3ofZu3N5WLJ8PWjYRp7Q7SMXaH98g9AolwnwWk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/OlxIVPEKcSIfWqMoqfwr0a9jcCX1qhxS/1kQVgQRMQ5p87UpV
	B7f6BLjhS0F7IcmIb1PoSz6+VhwzcPqEDTj8GDplJGPOMlF5yIKDE7YcYkIoToFV8tZ0IvmDYG1
	fhPrtZ1M2N2bvGLazIn44k7yfZ2SeLzIxn35Iy3Ap
X-Gm-Gg: AZFdTZcSz4weUfZY3FNp15LuA/WlYA8VvKkweoTUDq6CDGfwOEe2lj6ez2PJr7SVbaP
	MLgJXeLzZ156sKWoS3YdXasry9Q2Ie7LyLDkugqtkDWBDC3khmW3JvGjbCrRE14QT3QX7jl1Fiv
	g9XekmC2EuQHEUreuzGs4fbzvwBGtJ/DtEoZiA9ez6Qi6Q3MRotTq8s+luk9HqcvXirfzHW4R+w
	nAROL8YfXtD6SoB6U355TUwvLW2Pw/J/tWmXvIcgsL2AzyyIsV9Kxb/wnubXtPqUvB4vPKQFAlL
	AgvwATzWudm56sA+4w3smLzznsuIZ016REtuOWxC9YyVaW7ncIyHQpTVOg7mRBv63KqhmCHfCJL
	HZNny0wv1clKQB4KNNAURkb1VhQaKwp4B6GSyYzHvTmjhwahYcY6ig5rDnSNwh31buRrxFXhoGI
	1Zovnt+AHjZQ==
X-Received: by 2002:a05:622a:1f94:b0:55b:ce7e:e65 with SMTP id
 d75a77b69052e-55e29b9934dmr14678461cf.12.1796317790603; Thu, 03 Dec 2026
 09:09:50 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130225340.96859-1-irogers@google.com> <20261130225340.96859-2-irogers@google.com>
 <aw6Esz54Cx2dG5JE@hovoldconsulting.com> <CAP-5=fW5r08PAHJxiVKe6=CqdhxB-95p7Ukakx3ow6yOt=UB-Q@mail.gmail.com>
 <axE8lZ5r-p3VX0ff@hovoldconsulting.com>
In-Reply-To: <axE8lZ5r-p3VX0ff@hovoldconsulting.com>
From: Ian Rogers <irogers@google.com>
Date: Thu, 3 Dec 2026 09:09:36 -0800
X-Gm-Features: Aa3M54oL5MAhaTS8WmoLRPM8ttSqmpCxkYAR-rtVqXjeCpS7wdcDREov1NTdUs4
Message-ID: <CAP-5=fVOXVc-52NT3DDZZsKxEyQt8v1YqhL8_S0WABS_ru55RA@mail.gmail.com>
Subject: Re: [PATCH 1/3] driver core: Require explicit initialization of class
 and bus_type name
To: Johan Hovold <johan@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J . Wysocki" <rafael@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Luis Chamberlain <mcgrof@kernel.org>, 
	Dave Ertman <david.m.ertman@intel.com>, Ira Weiny <iweiny@kernel.org>, 
	Leon Romanovsky <leon@kernel.org>, Kees Cook <kees@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, driver-core@lists.linux.dev, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 1:55=E2=80=AFAM Johan Hovold <johan@kernel.org> wrot=
e:
>
> On Tue, Dec 01, 2026 at 08:36:26AM -0800, Ian Rogers wrote:
> > On Tue, Dec 1, 2026 at 12:26=E2=80=AFAM Johan Hovold <johan@kernel.org>=
 wrote:
> > >
> > > On Mon, Nov 30, 2026 at 02:53:38PM -0800, Ian Rogers wrote:
> > > > class_register() and bus_register() pass .name to kobject_set_name(=
) to
> > > > register the subsystem kset in sysfs, which fails with -ENOMEM if .=
name
> > > > is NULL.
> > > >
> > > > Annotate .name on struct class and struct bus_type with __must_init=
 so
> > > > missing names are caught at compile time.
> > >
> > > I don't see the point in doing this as any superficial testing
> > > (i.e. registering the bus or class) will catch this.
>
> > You are right. The hope is to push a run time problem into a compile
> > time failure. If we have good run time test coverage a compile time
> > attribute won't catch anything new.
> >
> > For context, I gave this presentation at LPC:
> > https://lpc.events/event/20/contributions/2392/
> > And the series adding the attribute is here, with the first user being
> > kobject::release:
> > https://lore.kernel.org/lkml/20261119192520.1983406-1-irogers@google.co=
m/
>
> Thanks for the pointers.
>
> > The patches here come from a desire to try to capture this __must_init
> > behavior as much as possible. kobject::release showed issues with
> > users not initializing kobjects properly, these changes did not. I
> > think there are 3 things I can do:
> >
> > 1) try to adopt __must_init widely based on inspecting runtime code to
> > try to make runtime problems compile time ones (the approach here),
> > 2) adopt __must_init only when bugs were encountered and __must_init
> > would have prevented them,
> > 3) just avoiding __must_init altogether.
> >
> > For (2) it is also evidence that we can add runtime checks. For (3)
> > the feedback from people like Kees and Greg was that the attributes
> > were useful and we should add them.
>
> I can see it being useful for fields like .release and other callbacks
> not used during registration/probe, but for the first two patches here
> it really only helps a developer with recent clang before the very first
> test run (e.g. in the theoretical case that they forget to name their
> new bus or class).
>
> So maybe start with a variant of 1 by adding it to structs where there
> is a potential benefit?
>
> > I feel this change doesn't introduce much noise. There are advantages
> > in terms of documentation and for new users, so overall, I prefer the
> > change (and approach 1 in general).
>
> It does add some newlines and clutter to the declarations, but I guess
> that's not too much of an issue.
>
> > Do you feel the change is excessively noisy and creates churn, so you
> > don't want to see it land or are you just kind of meh on the
> > __must_init attribute idea?
>
> No, I'm fine with this. It was just seeing this applied to two instances
> where the benefit is essentially zero that threw me off.

Hi Johan,

Thanks for the clear feedback =E2=80=94 that makes a lot of sense. Focusing
__must_init on fields not exercised during basic registration/probe
(such as .owner, .release, teardown/error-path callbacks like .remove
/ detach_ioas, and flags/masks) matches where the attribute actually
caught real bugs in-tree, whereas class/bus_type::name and
auxiliary_driver did not.

Going forward I'll follow that "variant of 1" and prioritize structs
with clear non-probe/teardown benefit (plus any registration-time
fields subsystem maintainers specifically ask for - e.g. Guenter asked
to mark both owner and start on watchdog_ops once __must_init reaches
v7.5-rc1: https://lore.kernel.org/lkml/0cb20041-13a2-4b10-a019-facefe8d18ee=
@roeck-us.net/).

For this 3-patch series, I'm happy either way if you/Greg/Danilo
prefer to drop patches 1=E2=80=932 and only consider patch 3 (fw_upload_ops=
,
where cancel/poll_complete aren't necessarily exercised on basic
probe), or take them as-is.

Thanks,
Ian

> Johan
