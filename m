Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796696925;
	b=YI1LLwkXgRhAaKTRmTJHnSJaMNpJ89KA/PQZLPrdoWCl/Jw71qP6b7FFE8QihXl7avLv
	 vLYd+Vybx/lyCezu08xjWn98gFfhHc0TZLj3ErkkfjttNse+FGeegjGQQS6920JbfmVtK
	 qeLE3ZZugw2dfUDPEsUMQHGcGrbDtnF8fzHyUlyTpr9YlNHmrt5LjlJKLKjLK0dSUGCd/
	 2wNhNqLGd85zk1+8IlxdiwyUQ+73lNqHahzcAEGLAgLTuphQdopx+kM5c3Y2hIr/C85zm
	 B7CRXjCWGoWIWNrF6VZg2GYjKLwAJbe92VZ03TgXUTkgpRm6nSwnb7nWNuapjkhhm4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TScjcN5j+YTHdEf1lLH1hs4G1uwahNEWNW47oikrq+A=;
	b=Bb6EmfzzqiQl8MY7R+mGi9SYgqUT7S+MHuDbOgiEVtmQtm6idgxNRGM7ELbV7wJnGqMQ
	 V32YZiPlqNgj8H7FJhkxNtT4fSCC5NnnnBpwzqV0oPCW8BCUeMtSQL/GkZT1h6oHTmT6l
	 uIc3Nyz58YobCFJJNemjRH4Fbg8zPBwMXIii+GLai8BEt/1HqslszL5sHrWDojEsRThsA
	 UkP8z5x2R9VwdJn16qf1f+XIIikLO37CEzTsN6FqcYXq+fYm3i7MgPbBigpmuByuoazDc
	 wPI2IxQ6qW1Cr++b3bUa7rgdjvoRUMFZ8u/ONjD6k2TnvkU+h7WF6y9uVnjnelKDRmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S+MvO5zB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83D5F606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 02:28:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83D5F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S+MvO5zB
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-492f0a1b685so3365897f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 18:28:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796696924; cv=none;
        d=google.com; s=arc-20260327;
        b=d5EAEJOWlken755VVyLjY2+S4LD+Bvkmd/ZgQaXFbOyrDJx43r26gYyBfoi0mdUwhl
         m1mgZcP2CCFVPBZYx/pZIZWe9xlAHUFRdzcmRneXCD1UzBdmZsbKx8mcAB5Ug7tsFamV
         odDBlP9R2ByagAWUVtV2MRaBktkdpNdzgnrzH88mb/eouNB9H3L0aVitMzGW0IJe6H5Y
         vZ7HCue0r7yaIjn5KB4/XWOo1e1bZ1sw/x7RApfTFP678L+bsL8hIg/vYrR00Zz1KLiB
         KtayOmILHMY29ShqCwXhehQ8k330+5sVz1IAUPcsOzruAxgv4KElhiQYMDDKi8VjXplg
         HXDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TScjcN5j+YTHdEf1lLH1hs4G1uwahNEWNW47oikrq+A=;
        fh=ofu2W3M20z9FrHqBzqd9gxYZVns7VXSaDdSPJYfWTGk=;
        b=HYPVOGF+S1+vAT8gRsLclrElkgBUj9K+tuE7A0J2ZaQC0KUmkUH0XjdRZl/okDehbV
         N5rgcColhGPTdwKiDhmUL64BrDy2jld//pA7Lh7Smo14/HY3f1BsRUbsBf4nfmlvybQ4
         RvJb3eMJxziZG1PqKykfA4Dapv/mQHnMlt7fB0bNelexneeCC90KkdwDmDxVyrT7X+Dw
         78x9oBd92U02Ky5ZaNY4j/69Mdk6YX72RB3j0kUdQYEXrF/lhfJ6VtDtCyiJV54zZlbx
         Mu/jQJEYt88A5QCTVM9B9IiJaQ2iY/y5K0cF1PB9D+hB2bWM8YvrZV9mSkof2Hk1kbc0
         2dRg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796696924; x=1797301724; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TScjcN5j+YTHdEf1lLH1hs4G1uwahNEWNW47oikrq+A=;
        b=S+MvO5zBBQnhqgu0wCK9rhIhqyW+dg9Nk629aPAW5TNHSQfbKECurrBfKWXcpEduBD
         5wUa2kzxBwzSrWnusS/L9CMTTKzoohEDolol8pO8C+J+PQyA3M9cX0oZ4kbumYTNmM0k
         k/KMi+sCrbj3ptorfftmZUSSxkTNwQZCBDSF43QcUOlsT89ThWWWxNT6W6DI7RU3iyn1
         29ZWYvsOKBXeXP8swTOF7w5CagbujW/OrAx3pu/At66FnrdmSDoQciSjiq+f6gJnY1pX
         DWMFlOjsJada215F/bvOza4QhB8A/QZfkVFKmNKwUkP1yal26ZxeWk860zY7aI7owi3R
         TJZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796696924; x=1797301724;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TScjcN5j+YTHdEf1lLH1hs4G1uwahNEWNW47oikrq+A=;
        b=Zpsk3ByMA475+UOkUWgvAxP1bISUL6PUpp3DhOJqGXrU0G/PtyoyZ2MsdXr3Wo/79g
         AJ74A4aN5SVvEoza7e6HlCjq14tdsiAbnxjwhn2KD3B6YpSoQ7QNIkdw8uuoTVOsRrgv
         epgjXFwEjXwMtbkltsHmAwC7PWhqflaRW/LBkVu8ACW77lQFGrLFHx7LJ5VvAo9MRqE5
         fSA397Kz9FsjoWsYvD5pzMMXEAXd97mL16B5QadbDrOii89B8T7Cia11oSKmSWP1ObWb
         2ApPmyLrSVlwLAJULI8oPU5wTGEJ1Rb9Gw6lEyv3zQbrwjppXImFY/ZrCm7PdJirt8W3
         4aSg==
X-Forwarded-Encrypted: i=1; AL+hErFbrV3uFnafY5KhG9AjkM4haJLZ+Anco+LjjekBmpthZBfY5Jl6yG1uoQmHO5jOB5EQEhNV6EopEnkp+Zg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/wBEhXgLe0o3r4yap87ZhKiPzJrQxDY1qSfJsBJ4C4fIYQ/wUs
	qsysl7gDwXM4F6s9k2q1vIbKnWUcJAzjt3VTwtDtMsBsXvSHKitG7TZ5zUp6fyMDAur8zABszzx
	56SmVORmdihOgICrdILDfLIdS5rkaLRw=
X-Gm-Gg: AZFdTZeTXWlpqpZPTxKKVa4D5bf85+WpCzB4XfzfQhmqpnkpwb16+t1MI7eCaC282rR
	OJQaxT2oZ2wjgyWcnt1HDfFUB54upVIIygjp8mta6ELpBegRt3Im5eeH9ld2KPW4mfZSY9UDWmo
	umAl9sroQb2Jteg0jojnzItt+sbii1ySC/QJuCi7gjY8YR1qqfuVuLVUsOabt2OafLCLVE3wt7x
	0MbLQ1iQYca9VxBF70C3VNAKL/hmkw8Y4A0xl5/cmopHkREIEQir3Y8/V4JwKqQWhbXCi8QHB3H
	VfJ+5zAs3lUQU3SN0rNYCNl2BB4Z9J28HwFVX8hapzXwY/y1WpXFqjXuokqCUV6L05q4d/oPvuo
	Na2vBeME9zNtqXauKPuOjgv458a5Mg1rRYb3TZeJ37WrgBU8r+cB/JiZmrWTZ5yPAfwhvmdl0sO
	mBkFne+amph8phpX/4iw==
X-Received: by 2002:a05:600c:848d:b0:4bb:694e:496c with SMTP id
 5b1f17b1804b1-4bbeb8ae760mr224904245e9.22.1796696923367; Mon, 07 Dec 2026
 18:28:43 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201161815.1637481-1-kunwu.chan@gmail.com>
 <20261201161815.1637481-6-kunwu.chan@gmail.com> <4bf8cc09-20a9-42af-a04d-b640b785a32d@paulmck-laptop>
In-Reply-To: <4bf8cc09-20a9-42af-a04d-b640b785a32d@paulmck-laptop>
From: KunWu Chan <kunwu.chan@gmail.com>
Date: Tue, 8 Dec 2026 10:28:31 +0800
X-Gm-Features: Aa3M54oSN_uGoSpq0eRnpdw5Pa9Xym5MIsqJQgqmqXX4UL_cmf6asFFeZ86xvGw
Message-ID: <CAN_Opa-P3Gv3z4OWpQ-8Duzx3oyZORoAsXYQLwWqLKfScaYauA@mail.gmail.com>
Subject: Re: [PATCH 05/17] rcutorture: Add selftests for console writer progress
To: paulmck@kernel.org
Cc: rcu@vger.kernel.org, dwmw2@infradead.org, jiangshanlai@gmail.com, 
	josh@joshtriplett.org, work@onurozkan.dev, rostedt@goodmis.org, 
	mathieu.desnoyers@efficios.com, dave@stgolabs.net, jfern@kernel.org, 
	frederic@kernel.org, neeraj.upadhyay@kernel.org, boqun@kernel.org, 
	urezki@gmail.com, qiang.zhang@linux.dev, puranjay@kernel.org, 
	shuah@kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 2:46=E2=80=AFAM Paul E. McKenney <paulmck@kernel.org=
> wrote:
>
> On Wed, Dec 02, 2026 at 12:18:03AM +0800, Kunwu Chan wrote:
> > Cover legacy writer-progress detection in parse-console.sh before
> > changing how it compares or interprets counters.
> >
> > Require each parser invocation to exit successfully, then check the
> > diagnostic generated for that case.  Clear any previous diagnostic so a
> > reused result directory cannot supply a stale expected failure.
> >
> > Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
> > ---
> >  .../bin/parse-console-progress-test.sh        | 72 +++++++++++++++++++
> >  1 file changed, 72 insertions(+)
> >  create mode 100755 tools/testing/selftests/rcutorture/bin/parse-consol=
e-progress-test.sh
> >
> > diff --git a/tools/testing/selftests/rcutorture/bin/parse-console-progr=
ess-test.sh b/tools/testing/selftests/rcutorture/bin/parse-console-progress=
-test.sh
> > new file mode 100755
> > index 000000000000..bc51b598291c
> > --- /dev/null
> > +++ b/tools/testing/selftests/rcutorture/bin/parse-console-progress-tes=
t.sh
> > @@ -0,0 +1,72 @@
> > +#!/bin/bash
> > +# SPDX-License-Identifier: GPL-2.0-only
> > +#
> > +# Check writer progress through parse-console.sh and its diagnostic fi=
les.
> > +# Usage: parse-console-progress-test.sh [parse-console.sh [result-dire=
ctory]]
> > +#
> > +# Author: Kunwu Chan <kunwu.chan@gmail.com>
> > +
> > +set -u
> > +
> > +bindir=3D"$(cd -- "$(dirname -- "$0")" && pwd)"
> > +parser=3D"${1:-$bindir/parse-console.sh}"
> > +if test "$#" -gt 1
> > +then
> > +     t=3D"$2"
> > +     mkdir -p "$t"
> > +else
> > +     t=3D"$(mktemp -d "${TMPDIR-/tmp}/parse-console-progress-test.XXXX=
XX")" || exit 1
> > +     trap 'rm -rf "$t"' EXIT
> > +fi
> > +mkdir -p "$t/tmp"
> > +t=3D"$(cd -- "$t" && pwd)"
> > +nchecks=3D0
> > +nfailed=3D0
> > +
> > +stats () {
> > +     printf '[   %s] srcud-torture: rtc: ffff888012345678 ver: %s tfle=
: 0 %s\n' \
> > +             "${3:-5.000000}" "$1" "$2"
>
> The point of this is to generate fake console.log data to test the
> torture-tests' console-progress checks?
>

Yes. Each call to stats() generates one writer-stat line for a synthetic
console.log. For example, legacy-stall gives parse-console.sh two samples
with "ver: 106" followed by the SUCCESS line, then checks for "GP HANG"
in console.log.diags.

Thanks,
Kunwu

>                                                         Thanx, Paul
>
> > +}
> > +
> > +check () {
> > +     local name=3D"$1" expected=3D"$2" pattern=3D"${3:-.}" actual stat=
us
> > +     local dir=3D"$t/$name"
> > +
> > +     mkdir -p "$dir"
> > +     cat > "$dir/console.log"
> > +     printf 'srcud-torture: End of test: SUCCESS\n' >> "$dir/console.l=
og"
> > +     rm -f -- "$dir/console.log.diags" || exit 1
> > +     # The parser reports these console failures through its diagnosti=
cs.
> > +     TORTURE_SUITE=3Drcu LC_ALL=3DC TMPDIR=3D"$t/tmp" PATH=3D"$bindir:=
$PATH" \
> > +             bash "$parser" "$dir/console.log" "$name" > "$dir/output"=
 2>&1
> > +     status=3D$?
> > +     printf '%s\n' "$status" > "$dir/exit-status"
> > +     actual=3Dpass
> > +     if test -s "$dir/console.log.diags"
> > +     then
> > +             actual=3Dfail
> > +     fi
> > +     nchecks=3D$((nchecks + 1))
> > +     if test "$status" -eq 0 && test "$actual" =3D "$expected" &&
> > +        { test "$expected" =3D pass || grep -Eq "$pattern" "$dir/conso=
le.log.diags"; }
> > +     then
> > +             echo "ok $nchecks - $name"
> > +     else
> > +             echo "not ok $nchecks - $name (parser exit $status, $actu=
al, expected $expected)"
> > +             cat "$dir/output"
> > +             if test -f "$dir/console.log.diags"
> > +             then
> > +                     cat "$dir/console.log.diags"
> > +             fi
> > +             nfailed=3D$((nfailed + 1))
> > +     fi
> > +}
> > +
> > +check legacy-progress pass < <(stats 106 ''; stats 107 '')
> > +check legacy-stall fail 'GP HANG' < <(stats 106 ''; stats 106 '')
> > +check legacy-regression fail 'BAD SEQ' < <(stats 107 ''; stats 106 '')
> > +check legacy-nonnumeric fail 'BAD SEQ' < <(stats 106 ''; stats broken =
'')
> > +check legacy-initial-zero fail 'BAD SEQ|GP HANG' < <(stats 0 ''; stats=
 1 '')
> > +
> > +echo "1..$nchecks"
> > +test "$nfailed" -eq 0
> > --
> > 2.43.0
> >
