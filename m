Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317768;
	b=IzR3nogCG/Ugll4I8kVKuvFcUnrpIr7lPuDqx6YyGpuBdV506YQqR45jdfXITFbbbotT
	 mXUrXhJJzmuB+TpBye6aIdTVCuer2BTPmORleJ9jiFp/C4YkLBas6Spz4J9Kthgf7cqC5
	 RceFaaOxuu88gfeQjqHiSO8E3lmmWxdv8JfDO5GMTQzXUALVh3AHp6EAabx8U0/UJh7yQ
	 NVwwzA/5ZnWVqksoOSBI8Mv3vpogEthc44+R4HbUXXZlDf7Z9DMGI1aUUip0kUwtFubH1
	 WFG6WVpxTTjIokqFZkWUSfGSGai5izORey+HQclIzkFixK+9P5KP0HZQtaauIqdhfHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317768;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=WDnWkM3466AsCMXcPkciRo7DmfHFjaUAm5EQa0Tg2K0=;
	b=5krQfo3aKY7GhpDOH2Nx06jhXYbvdl6r/21PGedvRGhiQTTm5pFF9IeEEh8LOKvDXqZg
	 5iurR7cn9E4P+YmjU1Ryl8vtslnpIgJh/TKwx5tPxhObD9SaEi1DZ0UWrwGfdZkKbKfIC
	 fwl/UyN5uyIPlM/QoCRM2c3OH0HeoMwkkLLJQspR4UCT0995gGIred8X4SdTAb4S0lrP7
	 ilAOjgCF67x+04ljlX/KqE7roIC8azlxyTRHgwYIOXVYAFGStRs9mW/RkCzs3ETipsrJL
	 Zf2dgsv+Nt+Y4zrtj/3TEK3mgAq7SJt8kqCFQ1nzKUvy2kURfQoq5VHJBvdjHWurvQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O4MtY85R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1163606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 17:09:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O4MtY85R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C26D1F00896
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 17:09:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796317768;
	bh=WDnWkM3466AsCMXcPkciRo7DmfHFjaUAm5EQa0Tg2K0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=O4MtY85Raa8zlpko4H8hX+EvImMrJaxteJkVsI2vf05O+l+VoLAVyARqDUytjUWT0
	 5Twk1wVx6I5eUnysIeb5cIrkxn31EN0DjqLetD+S40HnQPCvEI5Jcp7El2f6Anykki
	 iAw/xcppLlfWc6lljfSpJ+J9Fi3zbwVfqHpEtJu7PLz6eh5Km2YvuuxiDmRZAhaQCN
	 wexJz3uiD1G8NpH0tRGtMejQ8JCS1jH2g+hd3gY0PRpEOcrUf+sBEtX5Nfo1S0H005
	 KtvOcaAZ8BOPwou2ICWjvgaQk73xUatSVtQpCyQR8UYshaA6c3keMx3+9l/2ZHUHBU
	 3SY19M4aY1Daw==
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c3683264fcso2352633e87.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 09:09:28 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFa5WOd6yVF53G2clvCPztwKZJjfzxaAs7odWyXNDqWr6IEusci/07OWBV88wVU3Nof8xJAkjidMp1ph78=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Mp3+IZXabaTxxAwgTzbZNzwcsnMp2uTLYi982QZyckauOMSgk
	xvSZEldFwwuWFdV40wdbQds0SaZ63rzGcDdJ+bkUWJf+79vY5ltSTn3fb67SXCR2gEdp7XWOyHC
	kz3yVQfQp/pg2PSGble7OyCDmjSw31Sg=
X-Received: by 2002:a05:6512:1592:b0:5c3:77f4:12b4 with SMTP id
 2adb3069b0e04-5c377f41422mr834998e87.36.1796317767047; Thu, 03 Dec 2026
 09:09:27 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202082511.1475746-1-navonjohnlukose@gmail.com>
In-Reply-To: <20261202082511.1475746-1-navonjohnlukose@gmail.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Thu, 3 Dec 2026 18:09:13 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0j7mb6dGFumY9PLC8sda-7E1gSfg-=ruwQavPMX=cLHHw@mail.gmail.com>
X-Gm-Features: Aa3M54rMgbwi0nJXxMpQZMS9HP6shGvCb4ApNRWnWhedjALQ3Ey2FcnHq6iLt1s
Message-ID: <CAJZ5v0j7mb6dGFumY9PLC8sda-7E1gSfg-=ruwQavPMX=cLHHw@mail.gmail.com>
Subject: Re: [PATCH] cpuidle: teo: Keep the tick when intercepts predict a
 short idle period
To: Navon John Lukose <navonjohnlukose@gmail.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Christian Loehle <christian.loehle@arm.com>, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: multipart/mixed; boundary="00000000000068ba800661bdd22b"

--00000000000068ba800661bdd22b
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 9:25=E2=80=AFAM Navon John Lukose
<navonjohnlukose@gmail.com> wrote:
>
> When the intercepts metrics make teo_select() pick a state shallower
> than the sleep length allows, the idle duration is expected to be below
> the target residency of the deeper state that was rejected. Whether or
> not to stop the tick is still decided from the sleep length though, so
> if the expected wakeup does not come, the CPU stays in the shallow state
> with the tick stopped until the next timer. Before commit 21d28cd2fa5f
> ("cpuidle: teo: Do not call tick_nohz_get_sleep_length() upfront") the
> middle of the selected state's bin was used as the expected idle
> duration in that case, which kept the tick for shallow states.
>
> Cap duration_ns at the target residency of the shallowest state
> rejected because of intercepts before using it for the tick decision.
>
> On an Arrow Lake-H laptop (HZ=3D1000, intel_idle _CST states C1/C2/C3
> with target residencies of 1/381/3144 us), idle with the display off,
> psys power drops from 2.23 W to 1.16 W and package C10 residency rises
> from 38% to 57%. Over five loads waking a task every 1.5-3 ms, psys
> drops by 0.86 W on average, and for cross-CPU pipe wakeups every
> 1.5-2 ms the p90 wakeup latency rises by 15-19 us.
>
> Fixes: 21d28cd2fa5f ("cpuidle: teo: Do not call tick_nohz_get_sleep_lengt=
h() upfront")
> Signed-off-by: Navon John Lukose <navonjohnlukose@gmail.com>
> ---
> Measured with teo.c built as a module on 7.3, stock and patched, in 8
> interleaved 100 s idle rounds and 6 interleaved rounds of each periodic
> load. menu gets 1.25 W and 67% PC10 at idle on the same machine.
>
> C1 residencies longer than one tick go from 522-1398 to 1-4 per minute.
> C2 can still be entered with the tick stopped, because C3's target
> residency is above one tick and the pre-6.6 code stopped the tick there
> as well. That is where the remaining PC10 gap to menu comes from (PC6
> 16% vs 2%).
>
>  drivers/cpuidle/governors/teo.c | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
>
> diff --git a/drivers/cpuidle/governors/teo.c b/drivers/cpuidle/governors/=
teo.c
> index 735894a1a7f..b8b8b58468c 100644
> --- a/drivers/cpuidle/governors/teo.c
> +++ b/drivers/cpuidle/governors/teo.c
> @@ -319,6 +319,7 @@ static int teo_select(struct cpuidle_driver *drv, str=
uct cpuidle_device *dev,
>         int intercept_max_idx =3D -1;
>         int constraint_idx =3D 0;
>         int idx0 =3D 0, idx =3D -1;
> +       s64 intercept_ns =3D KTIME_MAX;

You only need this to decide whether or not to stop the tick, right?

>         s64 duration_ns;
>         int i;
>
> @@ -419,6 +420,8 @@ static int teo_select(struct cpuidle_driver *drv, str=
uct cpuidle_device *dev,
>                         if (dev->states_usage[i].disable)
>                                 continue;
>
> +                       /* State idx is rejected, so expect a shorter idl=
e duration. */
> +                       intercept_ns =3D drv->states[idx].target_residenc=
y_ns;
>                         idx =3D i;
>                         if (2 * intercept_sum > idx_intercept_sum &&
>                             i <=3D intercept_max_idx)
> @@ -500,6 +503,15 @@ static int teo_select(struct cpuidle_driver *drv, st=
ruct cpuidle_device *dev,
>                 return idx;
>         }
>
> +       /*
> +        * If the candidate state has been selected because of intercepts=
, the
> +        * idle duration is expected to be below the target residency of =
the
> +        * shallowest state rejected for this reason, so use that value i=
nstead
> +        * of the sleep length when deciding whether or not to stop the t=
ick.
> +        */
> +       if (duration_ns > intercept_ns)
> +               duration_ns =3D intercept_ns;

And this is too early AFAICS.

First off, if idx is 0, the tick will not stop anyway.

> +
>         if (!idx)
>                 goto out_tick;
>

Then there is this code

if (drv->states[idx].target_residency_ns > duration_ns)
        idx =3D teo_find_shallower_state(drv, dev, idx, duration_ns);

which compares the target residency of state idx with duration_ns and
the former cannot be greater than intercept_ns.  It can only be
greater than duration_ns if duration_ns is less than intercept_ns,
which is not the case in which duration_ns becomes intercept_ns.

The next conditional doesn't even look at duration_ns (even though it
may update it), so the first one for which intercept_ns is relevant is
the one right after the "end" label and that one compares duration_ns
with TICK_NSEC.

This means that the attached patch should work for you if I'm not mistaken.

Can you please check it?

--00000000000068ba800661bdd22b
Content-Type: text/x-patch; charset="US-ASCII"; name="cpuidle-teo-intercept.patch"
Content-Disposition: attachment; filename="cpuidle-teo-intercept.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_mx7t6wy10>
X-Attachment-Id: f_mx7t6wy10

LS0tCiBkcml2ZXJzL2NwdWlkbGUvZ292ZXJub3JzL3Rlby5jIHwgICAyMiArKysrKysrKysrKysr
KysrKy0tLS0tCiAxIGZpbGUgY2hhbmdlZCwgMTcgaW5zZXJ0aW9ucygrKSwgNSBkZWxldGlvbnMo
LSkKCi0tLSBhL2RyaXZlcnMvY3B1aWRsZS9nb3Zlcm5vcnMvdGVvLmMKKysrIGIvZHJpdmVycy9j
cHVpZGxlL2dvdmVybm9ycy90ZW8uYwpAQCAtMzA5LDYgKzMwOSw3IEBAIHN0YXRpYyBpbnQgdGVv
X3NlbGVjdChzdHJ1Y3QgY3B1aWRsZV9kcmkKIAkJICAgICAgYm9vbCAqc3RvcF90aWNrKQogewog
CXN0cnVjdCB0ZW9fY3B1ICpjcHVfZGF0YSA9IHRoaXNfY3B1X3B0cigmdGVvX2NwdXMpOworCWJv
b2wgdGlja19pbnRlcmNlcHRfdW5saWtlbHkgPSB0cnVlOwogCXM2NCBsYXRlbmN5X3JlcSA9IGRl
di0+bGF0ZW5jeV9yZXE7CiAJa3RpbWVfdCBkZWx0YV90aWNrID0gVElDS19OU0VDIC8gMjsKIAl1
bnNpZ25lZCBpbnQgaWR4X2ludGVyY2VwdF9zdW0gPSAwOwpAQCAtNDE5LDYgKzQyMCwxNCBAQCBz
dGF0aWMgaW50IHRlb19zZWxlY3Qoc3RydWN0IGNwdWlkbGVfZHJpCiAJCQlpZiAoZGV2LT5zdGF0
ZXNfdXNhZ2VbaV0uZGlzYWJsZSkKIAkJCQljb250aW51ZTsKIAorCQkJLyoKKwkJCSAqIEFuIGlu
dGVyY2VwdCBiZWxvdyB0aGUgdGFyZ2V0IHJlc2lkZW5jeSBvZiBzdGF0ZSBpZHgKKwkJCSAqIGlz
IGxpa2VseSwgc28gaWYgaXQgaXMgZ29pbmcgdG8gaW50ZXJmZXJlIHdpdGggdGhlCisJCQkgKiB0
aWNrLCBzdG9wcGluZyB0aGUgdGljayBzaG91bGQgYmUgYXZvaWRlZC4KKwkJCSAqLworCQkJaWYg
KGRydi0+c3RhdGVzW2lkeF0udGFyZ2V0X3Jlc2lkZW5jeV9ucyA8IFRJQ0tfTlNFQykKKwkJCQl0
aWNrX2ludGVyY2VwdF91bmxpa2VseSA9IGZhbHNlOworCiAJCQlpZHggPSBpOwogCQkJaWYgKDIg
KiBpbnRlcmNlcHRfc3VtID4gaWR4X2ludGVyY2VwdF9zdW0gJiYKIAkJCSAgICBpIDw9IGludGVy
Y2VwdF9tYXhfaWR4KQpAQCAtNTIwLDEzICs1MjksMTYgQEAgc3RhdGljIGludCB0ZW9fc2VsZWN0
KHN0cnVjdCBjcHVpZGxlX2RyaQogCQlkdXJhdGlvbl9ucyA9IFRJQ0tfTlNFQyAvIDI7CiAKIGVu
ZDoKKwlpZiAodGlja19ub2h6X3RpY2tfc3RvcHBlZCgpKQorCQlyZXR1cm4gaWR4OworCiAJLyoK
LQkgKiBBbGxvdyB0aGUgdGljayB0byBiZSBzdG9wcGVkIHVubGVzcyB0aGUgc2VsZWN0ZWQgc3Rh
dGUgaXMgYSBwb2xsaW5nCi0JICogb25lIG9yIHRoZSBleHBlY3RlZCBpZGxlIGR1cmF0aW9uIGlz
IHNob3J0ZXIgdGhhbiB0aGUgdGljayBwZXJpb2QKLQkgKiBsZW5ndGguCisJICogQWxsb3cgdGhl
IHRpY2sgdG8gYmUgc3RvcHBlZCBpZiB0aGUgc2VsZWN0ZWQgc3RhdGUgaXMgbm90IGEgcG9sbGlu
ZworCSAqIG9uZSwgdGhlIGV4cGVjdGVkIGlkbGUgZHVyYXRpb24gaXMgYXQgbGVhc3QgZXF1YWwg
dG8gdGhlIHRpY2sgcGVyaW9kCisJICogbGVuZ3RoLCBhbmQgbm8gaW50ZXJjZXB0cyBiZWxvdyB0
aGUgdGljayBwZXJpb2QgbGVuZ3RoIGFyZSBleHBlY3RlZC4KIAkgKi8KLQlpZiAoKCEoZHJ2LT5z
dGF0ZXNbaWR4XS5mbGFncyAmIENQVUlETEVfRkxBR19QT0xMSU5HKSAmJgotCSAgICBkdXJhdGlv
bl9ucyA+PSBUSUNLX05TRUMpIHx8IHRpY2tfbm9oel90aWNrX3N0b3BwZWQoKSkKKwlpZiAoIShk
cnYtPnN0YXRlc1tpZHhdLmZsYWdzICYgQ1BVSURMRV9GTEFHX1BPTExJTkcpICYmCisJICAgIGR1
cmF0aW9uX25zID49IFRJQ0tfTlNFQyAmJiB0aWNrX2ludGVyY2VwdF91bmxpa2VseSkKIAkJcmV0
dXJuIGlkeDsKIAogCS8qCg==
--00000000000068ba800661bdd22b--
