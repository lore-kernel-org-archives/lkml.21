Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796903980;
	b=kR/QtW6Kk3+StXBVFDf+vsOaSzAYk4RgGVUST+hGO9+KrEID6UXyTGiMgfGgBzUwbTDm
	 X/6rFuywluRH4ILaV4EgZwqgyyLL4K3LtA0yTp6Q3ozsCtS8kfIzsPGfA423NkKNfe80w
	 I9mgAIZLfOb6+HxdtjW0RRULnQ/2YXTEJmG/hLgUnXsB9bs4cstleIxVzfenArFQ9mbXU
	 mkPtYCIkTC6WwBCUWg/F1Squk+E7V2WXeJ3y+kjvPeEJXCamPjlZDfZYIvm4P94CeWVmV
	 HAKJtoJ7PjKuzCcMjhgHFK0kNhinA3TK5zyZRbQbHS7tfpQ7SRGtHBgjF1YpxbVEzdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ziRZRKVRwqNntLNOKQokvu6Z6Y4+EaAILMh4BUAbSb4=;
	b=SaqZ4HM+ZIt6iDXBJVNUEMsI747ef/2/TpWIVc7lcpNmzAfA3AyFi/9lYgtYaIQZohj8
	 1B+abRKXGliLjg0UkiDEav5dPMckd/Uun907S3FVdnx/K2DxjG3LZ0sKxHYUAOGa7oLuD
	 L/DZJRwLytU3KcIOZfHVdLEg8y4Zf9tyqbmNgHS36qG6AKOO5cQpBmXZv1Z0w4SeUq9r+
	 3lSyKzul1s0YBNmCLXoKCNnqAk7WEDeI9QKjxpfrVvdSmIWcJTGQmFLXrOit4om4/27Ez
	 a70CSHLL4iipc1CN25Rfv1aM66b9DQgJDFoT7vyMs0ktuGPBlXi2xXHbpuoFSjX7cGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=scylladb.com;
	spf=pass smtp.mailfrom=scylladb.com;
	dkim=pass header.d=scylladb.com header.i=@scylladb.com header.a=rsa-sha256 header.s=google header.b="sWYuCT/f";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.54
Received: from mail-ua1-f54.google.com (mail-ua1-f54.google.com [209.85.222.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06809606A681
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:59:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06809606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=scylladb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scylladb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=scylladb.com header.i=@scylladb.com header.a=rsa-sha256 header.s=google header.b=sWYuCT/f
Received: by mail-ua1-f54.google.com with SMTP id a1e0cc1a2514c-9a103509210so432130241.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:59:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796903979; cv=none;
        d=google.com; s=arc-20260327;
        b=V0ocaAOuscZxjPLJ1HY0dVgpjKLhFKSupiy+Wbij2uaOGdpOKEnjqfJKlhkWcNFs/N
         zS/uKmYqBd1Sn5Wxaf6o25vhfpUgupeHJJc0JeHjs2Vmilbrc8hHgo6pj03OKe4kjzO6
         d2qZYzOBY0hUW20xf3iq2ee/7VknTKKNR+f534nN4Gr5T8Oh/jEMZOnM+GRKtxbHMar8
         C8rzebkfePsPK0/I7oEu1r5tg7lq9F6EQIlIPN5HNm0LVrOf4cF5n2NRFK3e8VymG00g
         bR1tJNtu9FzLj5nXi5cFOwEhpW+E5HFjxXrLkOnaYylSaYAmTN/aID0xK/mI50WHT+8e
         h7wQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ziRZRKVRwqNntLNOKQokvu6Z6Y4+EaAILMh4BUAbSb4=;
        fh=eGl+sMp5AYgNPD6Vpq0ZoVMNGe26azKDZVViFVUyXbo=;
        b=KGEjw9Umz0dGSSF06PA9gtPLFalOFfazJn/W2pmiyAE/MbGKIT3Uj3o66g7KwxYSSp
         53ycf4Kjytq4nBqoZClS703HvSqVal+cTEmla8goJx/IOa6AblDfJ10LNv4C1wN/zSDP
         IrNb6C8FZfD1BXEZ/KOiG6apD4KSbI9pbDxF//HpfrBwwXa2xv//Yit1DupPLBieAhkD
         R8r7N4XyPQb72qSw5md+xOpvwQTW19aEeqsHr7tjNIRgZi/2v+5UFe2lpBZRs3H4X3jA
         HCDDbJjyXZyGpMVkRsulAjhZsR0rSEFOvg9lhPe1HpVhHr/WGy23gPLcmL7kOgPeOX9G
         uJww==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=scylladb.com; s=google; t=1796903979; x=1797508779; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ziRZRKVRwqNntLNOKQokvu6Z6Y4+EaAILMh4BUAbSb4=;
        b=sWYuCT/fNznitNgR8oZhVJpqFbFsE7rbfTtwXNPOJMOhdE9HImLZyGfs/omdGMKSp1
         9POaR3uIeYAKr8G/vDH0e2Fus9YKedbUtGSx/3LsivFK0FSokE1oUmgbEt0ZVBmuJngj
         wXZPj/Nl/Fd5wIbCfqDc1VOhoBvUZ0dV/PT4j/dGh9V5lGhB//I2BFiUZk0oQGiJVunC
         ISndtVl1j1l5JSTZ5ruSzO8s5oR04qsNRPOIPfNvrAXsTkfe9j5u+AD0aAo9B0HFWmi7
         nzVeZ00uOGe3DEl0xV0Gc8WrpMTvJPSy0BihmAO5+5D1BfDME6lCHNdXZxJWc9a/IhBV
         +/EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903979; x=1797508779;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ziRZRKVRwqNntLNOKQokvu6Z6Y4+EaAILMh4BUAbSb4=;
        b=l1spDNIJruxW8ib9ZbtUyZ3ffz7uqC4AVHRk5vaSogaz2BLM6cFmGVA/OO0kAnEPIW
         wM+K8rd1N10gCCQ+rb/RoW1jB6WzjC+OWp4dJrpHDo0bJlmhwty/MpeE9WJWGTRD3+O7
         CWEtkXSvgfqhB07j+1+CAa6PRTeeYrUqQWy0AqqZxDIUl4u7JTNTu8afc+CNks09GzI2
         Eiju6rkvTqPLxXaABcEX1+FHjO82A0s81t1JfPNzmkxGAqttYcr8IYRHbCxAKHvxPbSo
         Au8yO1c7iA1lK5BB2tynSaBWRXcKkFXHt0VcouAnc/SitDcy6sTmC6VO/9p9J/2HUZ/r
         GkBQ==
X-Forwarded-Encrypted: i=1; AL+hErF0bG1FpnGKGmNrL1hHn2bxtDk8N5iHlRpBunCeF21iexbSqQeGH3QBsCwpi8mR5k60qmz0hmvlik4QM1o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOHMo7WQ9ARLDs6AuEl2qeocVnNCgQB3fQWpWuJ0ghkZwwgyLY
	rIjQC/qezPLslY19Tw534HMoAHLn5GHJKSxIVY9ZMKC7SE1Yy0LA1oibZu1PnaMaX679wIs2FgL
	gcDVAtT633sHjRjggrcv3u71ZJcs4fYdgRSaGDo1bWA==
X-Gm-Gg: AZFdTZcxB8RuKk1PPp+18X6Z2IafXKuiaBb1A9KOcb/qjCL4BYzfqt4tbl0qrUikc0O
	718+C1sCxCnkNZBdrREjbi58YwjVKXZhJxDeW8cscZrgOAugEz6fnumRi440lcIsmzze1eKVqa6
	gC912iAMtBxpPJJErHXBybtlP8D5g0t4ptrelUMgppnRRiaGOAIotHYgr7yQj/aJtpFWhGlk0N5
	KBu6VAN4jFiHvtIXudShrQkaig+Tqt5G4wjCmZyFAtLaaRJscikE2daCSNR0VKIw3Kp8B+PZQ6F
	KOnId5xdQwRDHnEmvmLSNIgbFPKIDIOmhWbHI4199mz86Hm+aWKnVY+NyOdUzxg4bQaJ0Ty9SMC
	QGkD/rewjwaz5ebRQtwAxu97snbjFNvrOKHOVBrTjSpDmq3VUWnGhGX/XRIv+RFga4lAZzunf+/
	z4TgurRAOFMw==
X-Received: by 2002:a05:6122:e16c:b0:5f0:4596:8a1e with SMTP id
 71dfb90a1353d-5f0532f61e3mr2982556e0c.8.1796903979003; Thu, 10 Dec 2026
 03:59:39 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com>
 <axqQpqETfz0db_qO@kernel.org> <CAF950WJk0_qx8NOVmMzcGeP9K8Rtnhw03JOg=fJqaa-G4_1Nyw@mail.gmail.com>
 <axqS0Bl-G4h1fyn9@kernel.org> <CAF950WLGzeu0xws=AyGgYJb6VL2TUNmNPCrnnuCjZ04M-AfAjg@mail.gmail.com>
In-Reply-To: <CAF950WLGzeu0xws=AyGgYJb6VL2TUNmNPCrnnuCjZ04M-AfAjg@mail.gmail.com>
From: Avi Kivity <avi@scylladb.com>
Date: Thu, 10 Dec 2026 13:59:28 +0200
X-Gm-Features: Aa3M54rKECSThFLD5zpKh94qNbV7uJqwtYYM9-P1t_X9hLw3dyQgIO-xUOuoPmY
Message-ID: <CAF950W+kz_-OLRD1Q9UcJsK0LvPo5BAwDU-FO6zg8xjY0KBddw@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] kho: allow disabling at runtime
To: Mike Rapoport <rppt@kernel.org>
Cc: linux-mm@kvack.org, kexec@lists.infradead.org, 
	Alexander Graf <graf@amazon.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Pasha Tatashin <tatashin@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 1:56=E2=80=AFPM Avi Kivity <avi@scylladb.com> wrote=
:
>
> On Thu, Dec 10, 2026 at 1:54=E2=80=AFPM Mike Rapoport <rppt@kernel.org> w=
rote:
> >
> > On Thu, Dec 10, 2026 at 01:49:51PM +0200, Avi Kivity wrote:
> > > On Thu, Dec 10, 2026 at 1:44=E2=80=AFPM Mike Rapoport <rppt@kernel.or=
g> wrote:
> > > >
> > > > Hi Avi,
> > > >
> > > > On Thu, Dec 10, 2026 at 12:33:56PM +0200, Avi Kivity wrote:
> > > > > KHO requires a bunch of memory to be migrateable. This conflicts =
with
> > > > > applications that preallocate and mlock the majority of system me=
mory;
> > > > > they may start, but any reserve they leave for the kernel will be
> > > > > shared with this reserved movable memory, and OOM will not be far=
 away.
> > > > >
> > > > > Since distributions are moving to default KHO to enabled, add a w=
ay
> > > > > to back off without resorting to a lengthy system restart.
> > > >
> > > > They really shouldn't.
> > > > Which distros do that?
> > >
> > > Ubuntu 26.04.
> >
> > It feels more like a launchpad bug to file.
> >
>
> Here I can get my patches rejected as too ugly. That's a much better
> experience than launchpad where I just get ignored.

And what will I write in my bug report? I don't know the reasons you
think distributions should disable KHO.
