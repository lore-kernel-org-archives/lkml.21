Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796903784;
	b=08s0yCdKkg5e5HJNwiwJKR200aA1VVGwdWUqBn7KLWymib0Q7AUrLozJVjYDzuwPS6k9
	 2pKdBQO5woHXo91fVMEvUXw6S7lkUZJlErkM9BSKrOBGX+UxLXlf6d/LVG5bqryjOsSJo
	 L58/qfC1VcZNc6GYQXz5qjhhyro+h8V2dwtfILqxiUEjmfZBS8MujKpBfOoZQXvj8e1g+
	 Xu60CwxuwxA9L3/rP8w3tD0AqJXViPOP9GzYGWPc/ckoESA+2BGwtoJywa2BANZOZ5APb
	 zW00jCy9W9i5GNDS6GsrU1liwqgi6XMk69fyAwmjUjyODYRj0B6c4aGls6/ZmOZzOaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903784;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1efokuGDK+hEVs5tpGo1/OldmB215Bk5czWm+rbQ6u0=;
	b=ign4u47lMCvRY2jEGrEvTrcgtlHOxpEXSgqM2iUkjUQ2mzUfvaInRz2Bt3m6E9ISEIvR
	 QqSj+RbexjLwtjNIT0vvLJARwWvl9laA47WCe32qAvt6D57Kv/tld+PppOMO/3AtIIxi0
	 dnN6jqfWidAG9Zg2823YsvO5eQmEEf+D3cPke+NWCAiLtRh72nxx4n8sXiuFuzXvo0dLW
	 g3KLmAKMleN9r82CYEFKCLaaGyoNGPzsu3qqBfddAWeTKDmWihukNcROnrdfyQroKY2I7
	 geB82I0Q8YSPi/zenvwcxHj8AjPjjQihoL9jChHus8vcxx0w2A6IB/DNZxYNI44l2vg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=scylladb.com;
	spf=pass smtp.mailfrom=scylladb.com;
	dkim=pass header.d=scylladb.com header.i=@scylladb.com header.a=rsa-sha256 header.s=google header.b=nJ6y4fn1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.43
Received: from mail-vs1-f43.google.com (mail-vs1-f43.google.com [209.85.217.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CDA1606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:56:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CDA1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=scylladb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scylladb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=scylladb.com header.i=@scylladb.com header.a=rsa-sha256 header.s=google header.b=nJ6y4fn1
Received: by mail-vs1-f43.google.com with SMTP id ada2fe7eead31-7db1113ab5eso330495137.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:56:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796903783; cv=none;
        d=google.com; s=arc-20260327;
        b=Zr01T9JKlN+ae6W+Ml5twPkku48jcLhsgFEv4VRTiPqCyKbbxPO+lYHE26lzAOWwGs
         Ak1tp+IEeCstPbo2481xoLYTrUlh8KHfnlnQtNV6a3H68qs6gMid6KD0NEBm73HFPIpJ
         3zZOfJFKO9rVsvRy+pogg9T2/AdVsPJMzNlwWk8w4r9l4GykXTMIlcSaVDqmauPG6wdi
         Gi+7mwFOmLtdWOvzcPlcxQaGBRo4JZzXiJ6iezU8GkjsIg4kwaqdB3GG1s3J3BZQ/oyU
         Qf9M7n4yxtXkfnKcdcjO79fC8xdEMhIdjsa0rZ7Xng/QKrA2jD34JBDOuHUyoNiCJL8v
         Y8cg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1efokuGDK+hEVs5tpGo1/OldmB215Bk5czWm+rbQ6u0=;
        fh=DlOr2BP5OkIQYv5fNUICAwamum1MO3zoXA4zlPqvH7U=;
        b=EDENWioNWEIXa2m9/e/8yhr2Fc8+u5H/YsdoPlfN2PKuqYP5v+Sk4kpICo5T+JnyRY
         KUfJ1WiPWZKwBk7gSwqU8O51a0ntHLsGumS4VoIFmPCaRcdXikbo3azVcmoon3fFhUMQ
         ugacslsDHmSmmNW7V7vEcS5wPfgwsDRTbBfMs7vSQHOrS4dSVExnTg10Qv+PNP3n+Ngc
         gnlcU3f9q1U/cP3ZH5yM/hfBjPEIsLvZ/NqunDaqQMZDilWQxCIL6JY9bsLo6lkRouyb
         6wtELqB8pXGhINTO9jn8F9OCbLkcYfMQGDYeXAhfTCaoF6yMJns7XolCa2lhWp1LcE1+
         Ugfw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=scylladb.com; s=google; t=1796903783; x=1797508583; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1efokuGDK+hEVs5tpGo1/OldmB215Bk5czWm+rbQ6u0=;
        b=nJ6y4fn1T/jWmMzuT95j4JKOaecze1VFAqxCt8P1uvtuDATVU2atpG7E/RWkll33wF
         CD1U2n9/nCNW0tKv4vWeGgd5pzYpU0SESW3f7ml0M24g6mABk2Sr8IR7brRfoofy9eoO
         rNWxJDjTaSP2I4lTheO/ENId1osZvnIfI+bnwkS0gZX4oR041oDZzatVugJu48i1wqhn
         p8edbCmJ+75I/EBYBWXJZDqFMaki7G+5jZulvQeN7fdUxa7GKV3Ksvxs6rWmaVRsFuw7
         Bw+GkrucVgz4q+wAYFtYPEK52jAp+s3WjLRjxl5tge9DiulA0qyAsRL014NdC7ShHcEn
         mmrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903783; x=1797508583;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1efokuGDK+hEVs5tpGo1/OldmB215Bk5czWm+rbQ6u0=;
        b=GuCb+DZwfAHp9vcScy5XQHHNvatsL8qukgl7lq/m0Ve9xcOdKDDDmOBEJkvV3HF/24
         6tR6N/dku1pJjt1b9tTqfnJaC3MorCDlhDJwpna+cPsUxldqc8TtytIVpEULdENVUuQV
         Z0K1/TO7TyZ79H6aiLm9jiXpsrkPiR8AhYOlEjvhd6vKGdbTTI/0ethhSFhgXwb62Jb2
         Ow2Rvn4kvugHsvGFmwWkyAwiIM+7ZZs8GDuAsqw8vGmEsaRGj4xUlX+DhNa+BQLmgeCq
         v1b96CLQFa2D9dR+SEUPf8pPJS7Q84nbXmDEk8rcVSE0hZm/MxNkzL0FmlF/MzXfJ0uK
         oCjw==
X-Forwarded-Encrypted: i=1; AL+hErEyuGbPLSNaRCU/qq7zV25uJZiJY8VdpHe0OYMQiyEvGMzOlmhRyOuH0TaJidSGXJ6UJXaT7p1n14ANyro=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqtWiWPr+O1tuo2J/cC50IulbNV7jEsbvUc5kJEwkllhk7VTVi
	1vcKRg8rgqFSTMW1wW+o0iKLqMH4FRXPriC2HA38uta3hXn8Wm9CumtcFnnQ9s2xhh26nRt760y
	SCR5zN6x5EDORcpCQnXLy6jDQMUHK/QxYPiqOf8N/0Q==
X-Gm-Gg: AZFdTZetA+C1BJMGWsCa0shrTatCx9i3RatFfy+1fyPlhmW8USNg9664dBfVnO4EoKE
	0/T8TITbAcolemkiAP4NPHzBSpFyecQhpJr/RCVLzJlqk2yxfJcdRSfl2aQZSasjHdMLcffqQZ8
	29z2+aOoxxY+3l5DxlrWLy4dmISZ1QkG3anc4QJBoJPHkg1j1m7QRrc/Hemg3CmjIzBMtOYeuyr
	Mx8KNG5Zw7FiEoB3d92fxDGA4G4t2yyUFJZ+WDhWQMMQ6otrPy3FSo4LyZ/mvjLtByQCH0iRd5x
	ozo1ZOsPQsUlaV6QDgh4P4bniOkL30S2jT4PI4Qdu6jMSDChPn/jS4+MSeNQcAF5YX60C2ek8/8
	Nvbr6G96bPD6DouqVgcdJOGniaDu929ZgNP/5Zx08pweSwJuNbv61Yw1mzA4q9L1FQooiOOkDzw
	K/dbKy/ukGYQ==
X-Received: by 2002:a05:6102:a51:b0:7db:1584:498d with SMTP id
 ada2fe7eead31-7db48fc48f9mr3557176137.30.1796903783379; Thu, 10 Dec 2026
 03:56:23 -0800 (PST)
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
 <axqS0Bl-G4h1fyn9@kernel.org>
In-Reply-To: <axqS0Bl-G4h1fyn9@kernel.org>
From: Avi Kivity <avi@scylladb.com>
Date: Thu, 10 Dec 2026 13:56:11 +0200
X-Gm-Features: Aa3M54r3XCjDNGaDbg4lc1NNrn8x_OlMvjPzR5DFdqS8a3PWYCgBpC2iKvQNBz8
Message-ID: <CAF950WLGzeu0xws=AyGgYJb6VL2TUNmNPCrnnuCjZ04M-AfAjg@mail.gmail.com>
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

On Thu, Dec 10, 2026 at 1:54=E2=80=AFPM Mike Rapoport <rppt@kernel.org> wro=
te:
>
> On Thu, Dec 10, 2026 at 01:49:51PM +0200, Avi Kivity wrote:
> > On Thu, Dec 10, 2026 at 1:44=E2=80=AFPM Mike Rapoport <rppt@kernel.org>=
 wrote:
> > >
> > > Hi Avi,
> > >
> > > On Thu, Dec 10, 2026 at 12:33:56PM +0200, Avi Kivity wrote:
> > > > KHO requires a bunch of memory to be migrateable. This conflicts wi=
th
> > > > applications that preallocate and mlock the majority of system memo=
ry;
> > > > they may start, but any reserve they leave for the kernel will be
> > > > shared with this reserved movable memory, and OOM will not be far a=
way.
> > > >
> > > > Since distributions are moving to default KHO to enabled, add a way
> > > > to back off without resorting to a lengthy system restart.
> > >
> > > They really shouldn't.
> > > Which distros do that?
> >
> > Ubuntu 26.04.
>
> It feels more like a launchpad bug to file.
>

Here I can get my patches rejected as too ugly. That's a much better
experience than launchpad where I just get ignored.
