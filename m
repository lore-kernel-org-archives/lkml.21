Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798379996;
	b=daBhkCSfctT185USQirDaG73iRQI7PAqfOG57IjQAsHM0+dqpUMDBYM8cD9ko+NEYlzJ
	 VQXP5nAfQlhCMvW3ULnSyS57U/S5DyIvtua/YCW8bL5bNm1MJphwwzBU4W9/h+pb6n2Pb
	 TPvhF/69l21qIe1TW+zt5h4e2Q0lhmQnBDAgYvHSbk3Eas6HkIn2kq9BqiDSNj1mO++GD
	 ILUuGKVxQ0YkNx/SJCexe+HY0+R7KBHA44JA4GRgTWMFEG3cxXIePhlzZSbQTan5wz8Qy
	 4I5nYkPy/iBTYqsmKVnZ48suoqzEAZvkp056URjC+HFb2vFgohGMQdnPpti29XI0dhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798379996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=D80Z07j86XKIzJ+MuhWsf3H3ubF2653T18TDjfzCXFY=;
	b=rGq+4tzhAgDB8jcP8DEp07QMtG5qLlGV0n2J+ZlMqkej/Sj7RKunldvjjWoqSbExQGmI
	 YDiVLLmlz6inDsZGdpvdPAJuzKe7WMHaZOHT7JYBCcPvC7LYbl0VmNY74pyHRH4/a1AKf
	 VztRgiH9PWBIW2uRd6YRsWvzfuwe9GFu+nglbdmH6eKMnoaG8LQeRiDaw4VmhnDdLrDKD
	 o5i00dyBZAerLxW1C/5hLjdTxIlHXmPTZ9B77qoyj7dldi4k33SHSTBt1xrZCwv4VpcII
	 EoJAK+1pEDPb1+07TI0ezaICDn4x4TBDxjyRgpk3B2Ggnu0mwcc9M9FUSSTxpJmdwLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W31QvuSU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98F8D606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 13:59:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98F8D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W31QvuSU
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b90daf44d5so42216357b3.2
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 05:59:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798379994; cv=none;
        d=google.com; s=arc-20260327;
        b=AdXyMCZuyzehmcAOYBLESow5GfyGpdCn0ciJHJjUWJqulSi7P+VVZirnMCxlj3QRB4
         1aSzvR/pqJMfsTo7owtwfhfVS+IR51Zwt2JauxvGrdhn1Lr0jhul2VlipPhrAKvOnAo7
         Gon98xkOoOLFcx9Dm9TJqCPr6kwgNZgXNnxdg/735ZD63JTV+WIg+L00iT3xd+yj5eHS
         vz8zZ+9t5uDMJX0h9RLwrKSAyaLwlgV8bNhlh4FdRsGikoKSnEiM05dX+PH0s+lZ1Yva
         zwEemQ9Y5xgWvwyvwhiu3bbyKuDlWhDWmBYT+CtNZ6xrjLcE0BkgMmSUsp0PiJ1tNVxf
         THSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=D80Z07j86XKIzJ+MuhWsf3H3ubF2653T18TDjfzCXFY=;
        fh=l0A926dGFqGmHNqxYMYq3crJbpTZtGLt0VWWX8x7Ia4=;
        b=AODacpWVIltdK4O2mvPAC6qfuNu/995oXJjvqoAXa43apoX8KqUgpDwLnNSemgAX9Y
         80reWf//6pBA6qgLEpJvqtPnBi60ZjSwHLF3pEcpr+53joFC6WY/MbjnPYxLy58PIVJi
         YTFCbz7eD3Nt/OEWyv+531UqAHHN1K4kW03wCrEknmif1iEpnnxA7kjFtkW2vdxljI5G
         p0miJVoQuqbHeuurqrGPIOSxgGw3SNsfQixKT7I1LmlMYy1LSNaH4cGgzaNAPLtP1lWr
         W+9s08xfvIpwEQx4QKiuR1IfoUVJYTqHaTXcBCVYF8aAHLyKcIsa9FBfMK/jL4txVDx5
         vkSQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798379994; x=1798984794; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=D80Z07j86XKIzJ+MuhWsf3H3ubF2653T18TDjfzCXFY=;
        b=W31QvuSUOPIhOa2tWpjnLz24faeIjOGXxfWTmkEXw6+sztcll0lYnfLbAdCezw+eH/
         N0LFyJ2V2piY4f/vMRn/+iiPROcAGTbn9HtRKjG8yNwHyrqAgaF7weqWLNrtqyF6kVoa
         VlwbjeA2F7t/l76qE4JF0uHmJGjsADiIPwAqt4ZoWCNgdOMc7kMSI4Hp7KrUt/hwlB/2
         W0wGjY1PaY3ZcbrgDJ8ScbLeWd5lN740M9Soxb++WXtyApKKYjG4q/MqG+8sMJxhsOSB
         2KV9C5NXh+UesWl+C9uRqU6rzArWZfBkw4/qHzr1nop/suyR4xi9OP4EUyxe2M4wrrLU
         c1Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798379994; x=1798984794;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D80Z07j86XKIzJ+MuhWsf3H3ubF2653T18TDjfzCXFY=;
        b=psb4CqrES/2DSuiQtu0+UuBpYfZF8MNuX6o30/UHpdUWwz0OaqAGtme0KN2XmDDt7G
         JLaGYVWeON/ayjddTYiL8mxcSWQH/PK340BHr+s2XKeaB9nTRnIrNk9VEEYCVegKRmlZ
         BFJtDtTd5LgfBATeapfJzjnsCXeTW5atwWXzIR/jiLSJeXkdyR2tioCQ1Srgat0ecFX6
         J8Yek/9i0P/xGoCE8p6HR40hcEEuFUxkU3zjgMXgSv5aOXhKxkLLSmferIq/rGTWvrm3
         4Qm3R+6/tqnX8Su3WcTRMUB+RtBb+CFoYZQ871oQsjyrqJAUiaD/ZomU7d9ZP4UZtbJT
         p/Pg==
X-Forwarded-Encrypted: i=1; AL+hErEwZE9lye2ftk5fAt6B4v/eAQj5MHgmqzPTIwjBT5VMpSvEO4qDrsFtHo5NZmn701+EMTS2k02h5VneO6c=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6qV6MSlQ28997E8x7CCuKY9idhwjoR4uati7p5/QbI+I5xXOp
	QusgJkuA3xVgSbhPda8HdWK5HUVw9Q4PTu4SKkqNnU4CeEPJQ3+qvv200VYYTPvP+ltNVPU9AbS
	Rx3Snm0Q7EievwqqQVK3DUbKEgyFnVEc=
X-Gm-Gg: AZFdTZfruR3zx7i2L2bsvl02glSpDsJoKWDAi9N9WAI51FT2maxc/nFIFc4KP5fnGd7
	ly2nLYzfS/BioPtoR5z4HKfkA11b0sRZZMJ8y1jfbFfZgiY5EZGzllki6tICJRdpONKQ8DmOe2f
	qBwBiouXwo57FaVeHemE3Xk6rXi6Xw/NRO4qwDhxxFdE1Oc6QbhAJyQ0/fKHvVLKxvMZVmYTEJU
	jfkxb/LEuYpknQQJIDdILYmHqbVM8BgqevImcXPGcn6gs9DRu7EX+Yvh0pQLoE0MHGvG77fdqGd
	yg/jVVG1rBcQ2Q/d60Js+/7HqEzsuu07kA16kwQdRpGZUc+xkqIVVskwdc3YGjqnGmvovjYEp/w
	6ov9bV5SfXDEkpKNbR2BCsFEWcyMwdPaPNFHufav1jehdaAkZkIkPSV1dJ28ydkjsutwuFfl4l5
	Vg/PusggN41kFj6M2BNIBGMODsAu0qSArFpGCSX9rzpieHbY1pDQrVWT1Zy5QR2rqWqryCWbNdJ
	MLKuAiqJkuyzIUi/SJSN5inciFQPef+Hr4E10KRjMPQX7Wa9/ZWvA==
X-Received: by 2002:a05:690c:e3ca:b0:8b9:4f5:9ea1 with SMTP id
 00721157ae682-8b919220d80mr52300987b3.20.1798379994473; Sun, 27 Dec 2026
 05:59:54 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261225135352.78621-1-bishnuneup4ne@gmail.com>
 <20261225205848.4282d3ba@pumpkin> <ay-1iDYbM44SpT19@google.com> <20261227131654.46ca1c15@pumpkin>
In-Reply-To: <20261227131654.46ca1c15@pumpkin>
From: Bishnu Neupane <bishnuneup4ne@gmail.com>
Date: Sun, 27 Dec 2026 19:44:42 +0545
X-Gm-Features: Aa3M54rK_TPz13gXatFSSGjbu0o4lqYXmt7pj6BphuPazBJte-14JrUzXj8pgVs
Message-ID: <CAPMkEqYLz4TiC0XfkCF4T8F=N=xk+8FBLnezOBO15vVcF4jecw@mail.gmail.com>
Subject: Re: [PATCH v2] lib/math: handle x < 2 in slow_is_prime_number()
To: David Laight <david.laight.linux@gmail.com>
Cc: Kuan-Wei Chiu <visitorckw@gmail.com>, akpm@linux-foundation.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi David,

Thanks for the corrected version =E2=80=94 I checked it against brute force=
 for
0..199999 and it matches, so the issues were only in the earlier draft.

On the sieve: the cached bitmap is the fast path used by
is_prime_number() and next_prime_number() for small and sequential
values; slow_is_prime_number() is only the fallback when the sieve
allocation fails, or called directly by the KUnit test. So the sieve
isn't there for the slow path's benefit.

Given the API is currently only used by the drm selftests and its own
KUnit test, I'd still prefer to keep this patch minimal. Switching the
slow path to the 6k +/- 1 loop could be a separate follow-up if anyone
wants it, but I don't think it's needed for this fix.

Regards,
Bishnu Neupane

On Sun, Dec 27, 2026 at 7:01=E2=80=AFPM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Sat, 26 Dec 2026 20:39:36 +0800
> Kuan-Wei Chiu <visitorckw@gmail.com> wrote:
>
> > Hi David,
> >
> > On Fri, Dec 25, 2026 at 08:58:48PM +0000, David Laight wrote:
> > > On Fri, 25 Dec 2026 19:38:52 +0545
> > > Bishnu Neupane <bishnuneup4ne@gmail.com> wrote:
> > >
> > > > slow_is_prime_number(1) currently returns true: int_sqrt(1) is 1, t=
he
> > > > trial-division loop does not run, and the final check sees y =3D=3D=
 1.
> > > >
> > > > Return false for inputs smaller than 2 before computing the square =
root,
> > > > matching the definition of a prime number as an integer greater tha=
n 1.
> > > >
> > > > The public is_prime_number() and next_prime_number() API serves sma=
ll
> > > > values from the cached bitmap and only enters the slow paths for
> > > > x >=3D p->sz or x >=3D p->last, so this is not reachable through th=
ose
> > > > interfaces.  It is a correctness cleanup of the helper; extend the =
KUnit
> > > > test loop to cover inputs below 2.
> > >
> > > How about (untested):
> > > static bool nothing_like_as_slow_prime_number(unsigned long x)
> > > {
> > >     unsigned long y;
> > >
> > >     if (x <=3D 3)
> > >             return x >=3D 2;
> > >     if (!(x % 2) || !(x % 3))
> > >             return false;
> > >     for (y =3D 5; x / y >=3D y; y +=3D 4) {
> > >             if (!(x % y))
> > >                     return x !=3D y;
>
>                         return false;
>
> > >             y +=3D 2;
> > >             if (!(x % y))
> > >                     return x !=3D y;
>
>                         return false;
> > >     }
> > >     return false;
>
>         return true;
>
> > > }
> > >
> > > You can ignore multiples of 5 the same way, I think the sequence is
> > > 2 4 2 4 2 4 6 2 6 4 2 4 2 4 6 2 6 ...
> > > but the gain diminishes a lot with each prime you ignore.
> > > Starting with the low numbers has to be better, you only need to chec=
k
> > > the primes and they are much denser near the bottom.
> > >
> > If the prime number API were used in any real use cases or hot paths,
> > I think this would definitely be worth considering. However, AFAICS it
> > is currently only used by drm selftests and its own kunit test, so I
> > wonder if we really need to optimize its performance.
>
> If the performance doesn't matter why bother with the sieve?
> (I didn't look at the sieve code - I last wrote one in the 1970s.)
> Just dividing by increasing odd numbers sounds like it might be enough.
> Skipping the multiples of 3 as well is trivial and removes 1/3 of the
> divisions.
> Going up not down is also likely to find a divisor much more quickly.
>
> I just tested this version - seems ok:
>
> static int prime(unsigned long x)
> {
>         unsigned long y;
>
>         if (x <=3D 3)
>                 return x >=3D 2;
>         if (!(x % 2) || !(x % 3))
>                 return 0;
>         for (y =3D 5; x / y >=3D y; y +=3D 6) {
>                 if (!(x % y) || !(x % (y + 2)))
>                         return 0;
>         }
>         return 1;
> }
>
> gcc only does the divide once when you do both (x / y) and (x % y).
>
> David
>
> >
> > Regards,
> > Kuan-Wei
>
