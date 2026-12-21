Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797840634;
	b=UG0H9aBkK4VlKHEzMy70QLuuMyQ7bIyCFQMr4pVh42nfmtqPAhanrrxz3a5TVTR+pnz8
	 FotZQqfwkUx1+EHpGgf8qPgmUDCLzcRVy+aNW77HAooF6pZdA/ZT+KkBfz3UXfZgFNzwq
	 LVs1/U3d5K+2EZBBSge61zS5YO3mPKS6CZa5s5GcBbVQB9vFxkhll6DUabA8ACGCJUwwq
	 koMjT20YIhvu64TYYYCwFVh9N6gK9h85c23PPefyafB8QnnyLN7smuOEhdEBVWV0n/aBk
	 GGhquxx2d7zswtlgYmUu6JKKBPU8+Krp5FvCFIpmQ5dlF+ZxOKKKWVzyzHSkbjjwmpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840634;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LO5Q2Fxgy8jF8Ffh58i9HJcP5Del3uY8MKhSrpWKNtg=;
	b=hHDU4odGNl5jFC7AwI4RNvCEqkkuprkCAVnIW0HqMAmyzFZSlZctytOeGKznwENfl+mI
	 roA6VaFsG/guLNZYzGlWm2M3Sl+MWqq6Q/VS7XIp3FibNk9GFRVayWW0EHW7apIfsZibZ
	 cNeOK1VjANAro8N9l3kThKNWXDJbXaZuewFk7hNxWUu+ADAV0YSxw/fTsYCg18W5k4hMU
	 GGgSCdZ2pE7GvAM7fiIOboeteKY33sClR30VbtJzdjupAAN7zqLlej3EMsDQu6J2UR/iH
	 fVUm76Ud4bG7cg2Ga893+GZpSNvVoshvGfcbaM/52Umf1FJRiOxWAoPsYhhOzk8eD3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sr1riWdi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70655606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:10:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70655606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sr1riWdi
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b8dd58ed59so17208687b3.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 00:10:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797840632; cv=none;
        d=google.com; s=arc-20260327;
        b=L86mBA73uNM+NezzRjSsIUnntkxFomGeu9zyZiPuB+8sas4aNf13lsBeH1MDtWTNCt
         sPQ78n0bLFVvJ3uEs5lksME4xciF0TkpaU6sSrN5N1q3bogwpzNBFKy5XF5QF3p2umHR
         8buAqIRJ+aFSQyWX/mWjx7YZjm1vfK4fyiL3Ek76mGdFf8yTS3ulfKuOH66/ZSPcxVnv
         ehZJCv/T+xhZQM/7DQa5TGy7kx/HA8kh/P6dNFW5PuzHnAWS/7BrHNmUfkDnK3Ebq76r
         mVWczIIFqRMxnOatn8oq5ZuRPQtiEDMRq5kLExSyH1pzTq2RsMgfQzl144+AI5HpSQaK
         PTyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LO5Q2Fxgy8jF8Ffh58i9HJcP5Del3uY8MKhSrpWKNtg=;
        fh=KScfFZb6O2CoNTUkfgwEAdZ/7hpOLWJfn7XOirpRRuc=;
        b=iU87Hg0ZL4d/ceKlRHFHLdJXJ6Uz68GoY1Ixer/iTa0sdms0rlw9TwLRWcNla8vmMn
         7RgO4YWHU01tPg0E0c9F6RE00IrI1UDriA9CTgl6RlHLc+odzqL8Bxjq/C0aP5SHX555
         d/gD79dV+jONWKTE4/RBO7aZeaKkSXCRHV1yVc4EEgC0dEojNt5x24rlJdBfHRuaWsm1
         tAgJK2EdBASE9CbqsOt2FMYdHnKefe1zBCTB2BsEPJIOe9/JWTI3qydHiCec9AFWQyGr
         yHw2RvVpH6NFVraIY73INe8WIF4YWBt9VCnuwrFqBIKknS/g8irRnGaWYzVNKB9Kbcyq
         QZRw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797840632; x=1798445432; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LO5Q2Fxgy8jF8Ffh58i9HJcP5Del3uY8MKhSrpWKNtg=;
        b=sr1riWdizldAoDLFaruX+tbDoWf2DQ6YjW9JHkP80yB3rQjMGT3uh8J0AQclLuUik2
         EhiQmq4O1lZJzp2SKjxxrbE7+Ag8RrSpf64Px0DqCwmDebaPdN6vZYvFkGzrZqAZgW4b
         rsahuz9XtJ22gRNdXnAIEH0FoaeXuqgwhXRUvxU6iSJYpQiBHw+kUQY1e0OOdqrlfOpX
         ABicyiOPWwEOf3paoEOO2jS4sgKXnuO7GF4ZbvXtWUAiqOdeZMoB8Hhnx8/Z/1xlA5iq
         OuCOXX2hysVr/QMatRa2CSrAhzIsGEnaxHbvYMaHPPv7ie0CvwdK6hrrPlCatG2OGVUT
         K0Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797840632; x=1798445432;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LO5Q2Fxgy8jF8Ffh58i9HJcP5Del3uY8MKhSrpWKNtg=;
        b=sd9Zj2EOC6meTst2J4PGP/y0+CvzK7JasO06d1xo7ZwB+ZPZEoWSB4Pv/3v6tlfR03
         DuPa1Mtb+AHdychjOtXcir7gNYyOYs+5e/Xk/z7+dP7prhyGaCeXlushrGUrmd8O7Chr
         DTyMFFmxXa6PIhl2yTbijmWAPlnlGU/8Mgk55QdVVi8yRMBeYEbS7r9UKvAcF9MeX16V
         S4VGBN1VqI37nDS6iYQsVIIAAXOCkpNn89DZejQkzJnLekFt9iAWfAtisqFuXql43x28
         8cFiAEcdEvjs6r6jfrhqfelJeMlIWPhmcwaOXtUiVj+VOZj4cJmuOwfaFWZi4m+MD9Bb
         yynw==
X-Forwarded-Encrypted: i=1; AL+hErEafeeiLW7LGvvOcaXpnaeq8A3sjpUDUVrZwjT5sv9ThqMc+rGafHOQfTUxe3xXltBmjUNR6sTqqb8OY7U=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvSuUU2D1R+2TQ3YxjNhoqhQ6ZBiY77HkxWNklQ0jX01o1Bpj/
	Ym8Ku8LJK/9kmtDSONmniwB7eaEYqoCRQRdH5a3FLHTs3+yw/iFgf9N1i7Q3BAxS2ZuAmj25Ayk
	onYJJhTW+qWqT//jyqMEV5/Y0A5EagGiZw9jU+NsBDr5pM04=
X-Gm-Gg: AZFdTZeiydVqNJ8lNR3q8apJGPArinpI3zOmnodxdVE22JyWhKJIcwNyX11tX7mAUmo
	JvFT6pe/ydFsX0iN2qWEaKXSyVBToRpJ6y3VOEoYl8QpDZAA2TbYJbGRNnnOvykoar8zrpHR3D3
	mM2ihZ93knLp2QucpYNkK118a4pO56JQRSULS/0Odeyq7vdZArdKzYBiB6r0VWbOKR7ERZhc2Gn
	truuVc73PKI6zZXGpmGHpj9C08wwakTk+ihFsdxNgNQ6j/4slvqHD2qyoVdaI9Tp6huPf0wetbj
	Jva+oBPy0jM1qJmLEuX8qVYrZbpbkmpoLRtBBl7fRAO17zyx7adkRGT6RZtXsGobigZVT17EX3C
	oeWPFYu37qVUbp/NQ4dSXstK5rsZv9hRdOD/wzPWiONG6PvYeBenRjL1tCDemaVxe3e4Tads2+v
	5LDoC3Fw==
X-Received: by 2002:a05:690c:e20e:10b0:8b9:48a:c1e3 with SMTP id
 00721157ae682-8b9048ac511mr2606457b3.25.1797840632388; Mon, 21 Dec 2026
 00:10:32 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179782863722.34224.13529767765107963232@gmail.com> <ayi8r496HaRYyYbG@fedora>
In-Reply-To: <ayi8r496HaRYyYbG@fedora>
From: =?UTF-8?B?5LiB5rOw5qOL?= <yinshibai114@gmail.com>
Date: Mon, 21 Dec 2026 16:10:15 +0800
X-Gm-Features: Aa3M54qI3KEM8EmWh9DTdJ7g9JiRgKuI0DGd7R28EcvdOVa7xShYlODd1qzw3eo
Message-ID: <CAOhL8pZf94s8QL_5CZKWSZTGPYJCiqce9B5eM+2dpu5cQ2rNQw@mail.gmail.com>
Subject: Re: [PATCH] selftests/run_kselftest.sh: Report failures for missing collections
To: Hangbin Liu <hangbin.liu@linux.dev>
Cc: Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org, 
	Brendan Jackman <brendan.jackman@linux.dev>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Hangbin,

Thanks for the review.

> Why are you removing the test directly? Are you trying to simulate a
> scenario where the test directory gets removed? I'm not sure why this
> is happening. A test install failure should abort the installation proces=
s.

Moving the directory was only a minimal way to reproduce a failed cd.
I also reproduced it without removing any files or changing
kselftest-list.txt:

In a temporary installation, I ran `./run_kselftest.sh -c size` as an
unprivileged user. With the root-owned `size` directory at mode 0755,
`get_size` passed. At mode 0700, `cd` printed a permission error on
stderr, yet the runner still printed a plan of 1..1, reported zero
failures and exited with status 0 (observed with both dash and bash).

Also, runner.sh already reports a warning and a KTAP failure when an
individual test file is missing, whereas run_kselftest.sh silently
skips an entire collection when `cd "$collection"` fails.

> I think this issue exists before this commit, no?

You're right. I re-tested the earlier revisions with a single
unavailable collection: the parent of d9e6269e3303 exited with status
1, while d9e6269e3303 ("selftests/run_kselftest.sh: exit with error if
tests fail") exited with status 0. Commit 2964f6b816c2 later added the
global KTAP plan, making the missing results more visible.

I'll update the Fixes tag in v2 to point to d9e6269e3303.

> Reporting only that the test failed does not provide the reason.
> A report stating that the collection directory is missing would be more
> accurate.

Agreed. In v2 I'll add a KTAP diagnostic explaining why the collection
could not be entered (distinguishing a missing directory from an
inaccessible one), while keeping one failure result per selected test,
and I'll document the permissions reproducer in the commit message.

Thanks,
Taiqi


On Mon, Dec 21, 2026 at 1:44=E2=80=AFPM Hangbin Liu <hangbin.liu@linux.dev>=
 wrote:
>
> Hi Taiqi,
> On Mon, Dec 21, 2026 at 12:50:37PM +0800, Taiqi Ding wrote:
> > The KTAP plan counts every selected test in kselftest-list.txt. If the
> > runner cannot enter a collection directory, it skips run_many() without
> > reporting any results for that collection. The failure count stays at
> > zero, so a job can succeed without running a single test.
> >
> > For example, in a temporary kselftest installation, move the
> > kselftest_harness directory aside and run:
>
> Why are you removing the test directly? Are you trying to simulate a
> scenario where the test directory gets removed? I=E2=80=99m not sure why =
this
> is happening. A test install failure should abort the installation proces=
s.
>
> >
> >   ./run_kselftest.sh -c kselftest_harness
> >
> > The runner prints a plan of 1..1, reports zero passes and zero failures
> > and exits with status 0.
> >
> > Report a failure for each selected test in the inaccessible collection
> > and continue with the next one. This keeps the results in sync with the
> > plan and lets the usual exit status handling honor --no-error-on-fail.
> >
> > Tested with dash and bash using installed kselftest_harness and size
> > tests, including partial installations, filtering and dry runs.
> >
> > OpenAI Codex helped find and reproduce this runner bug, write the fix
> > and changelog, and test it in response to a request to check selftest
> > coverage and report a reproducible failure.
> >
> > Fixes: 2964f6b816c2 ("selftests: Use ktap helpers for runner.sh")
>
> I think this issue exists before this commit, no?
>
> > Signed-off-by: Taiqi Ding <yinshibai114@gmail.com>
> > ---
> >  tools/testing/selftests/run_kselftest.sh | 8 +++++++-
> >  1 file changed, 7 insertions(+), 1 deletion(-)
> >
> > diff --git a/tools/testing/selftests/run_kselftest.sh b/tools/testing/s=
elftests/run_kselftest.sh
> > index e11b0e93b..c5ec09d05 100755
> > --- a/tools/testing/selftests/run_kselftest.sh
> > +++ b/tools/testing/selftests/run_kselftest.sh
> > @@ -151,7 +151,13 @@ ktap_set_plan "$total"
> >  for collection in $collections ; do
> >       [ -w /dev/kmsg ] && echo "kselftest: Running tests in $collection=
" >> /dev/kmsg
> >       tests=3D$(echo "$available" | grep "^$collection:" | cut -d: -f2)
> > -     $dryrun cd "$collection" && $dryrun run_many $tests
> > +     if ! $dryrun cd "$collection" ; then
> > +             for test in $tests ; do
> > +                     ktap_test_fail "selftests: $collection: $test"
> > +             done
>
> Reporting only that the test failed does not provide the reason.
> A report stating that the collection directory is missing would be more
> accurate.
>
> Thanks
> Hangbin
> > +             continue
> > +     fi
> > +     $dryrun run_many $tests
> >       $dryrun cd "$curdir"
> >  done
> >
> >
> > base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
> > --
> > 2.47.3
> >
