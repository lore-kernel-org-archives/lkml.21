Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796653949;
	b=IepKMmKfiXndcjUxgQO3DAzXxOzHsF9DLLKmzSf1Lr3G2n784seb4kuaS8NIN1C8jA5q
	 RwgYkRGeAN3KV6b3EuqEJdZ+lG97BGksokLXrjnzT4ch4DHNcWffeQA+wgp3Lpyf7tdKm
	 +Hm+EknjUrYCxv6K7zNK718C/PTJ14q0b2XjiOwTcLGyjVeqNN9RFdqX7bDfz72C5iHVb
	 7IqvqoO1RE+4oGLX5vx7hzSEI85FGIQHzgl2W+T85AktGGKHah7pkhzkOwnPsgKwkd1H2
	 otlN71GFFEfJpC6IaFw62Lqzd3JyaQ9lZWT7Fz25WzBoKW2R0XmUxUwK5mK3aSMCgAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NouezZdCUWFW/b8GCNvbxi4+fyYwS24fnHW0PqGiH/Y=;
	b=5kNkDVHl0fi7yTZ4prvF1WDsx51hBnpgR1zTnaCJ7i4jz0ibz6WAcLRlBYQXlMXCqATj
	 qR+5GK4FZrOAvh8jo0Ioux3ata04yBSsKjbKvciT6gOXJk6bzGusA18V3kSIgd4rsjt4B
	 FLMsfRmGT/L3Z7okkLfAvliJ9p0Rc9yZ4G51vvR9GLD/REArmrZF1baFxdD8Gx6ucRDvq
	 JLhuGcqS6R4Ka1uwL2AoVZlKCFvGBzfvvkr1PRD/0swg2l9o4Vu8jvCVa+yVSFfEBRVgr
	 evBFYeHZhNwvGXfA+9KhK3qbmmYSIwrmGy6RHtfdGuWQWiUCcCXoMz3rY8C3HyT0K4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GvnDX7Vo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E4E7606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:32:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E4E7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GvnDX7Vo
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b546061d58so7555012c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:32:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796653948; cv=none;
        d=google.com; s=arc-20260327;
        b=aZBUvA6c3hPdBdKAi9CWxTVKIcdxe3BJ+1dk21bHUrQnnX4ytJAAIyuc4obKmkecA4
         68hp+9l/TSMIqKJuzW0e+3e4wkYKX1v6b2D2LmXDy8/VWGQETQG4d8/pZBPQqXHurPO8
         NxE8YVO4VjRqbl0bHTGVXG7m6Mk56P0CcaI19nYGkBlaoXQw3Y4LRcUxzUiJ7Ci8KVCK
         HSg9a56VYiyBcEguTsSIfkb5rOHomRNSjzS4SDXMleqwDmdsqXo+tdLDECP0xlovCmeU
         O/i6qMOCbFH4JUWdMeaWdU3WLcuRaPLQ1bX3PhS6rH3O1KMUxGkoUiee4llsftqDbxty
         IDvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NouezZdCUWFW/b8GCNvbxi4+fyYwS24fnHW0PqGiH/Y=;
        fh=NI0x02N4PRVRFFbazgL0uSZC6bBthHFmKMT1D9lOFqU=;
        b=B0JloewcahocPdEj81dZ0anAgieBQMloM1agiqNCfpzKmKgdK1DFtOM34ofayoIGsM
         aMjiKdmiummMOR2ve+XIvAiTnrYGaZdccIOZMdlEVV0Ta1Mm77GZSE3Tenc5mEg/npLA
         HMQTLkYFlzA+A5yb14Pl/GXXkHYgdKzfQmfXGrvy30AYSCqioZOL+V8ChRU3qMeFdubg
         PBKlnOUxl2GAfo0tWv86MODttuS+koF6N7LKWhH7su3m4MwJ3vf8vM47Uv0wjXECprBq
         NrFNgheA6i5JFAgAmuHqV9Xn2Oy1XZo8FOgRC8devI2Jx4DhawQDN9Yg/VxbvC76vB4d
         H0jQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796653948; x=1797258748; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NouezZdCUWFW/b8GCNvbxi4+fyYwS24fnHW0PqGiH/Y=;
        b=GvnDX7Vo2Ue7VuY7DI8URdYq+9YVgVZahInz/+cnXRnADWTPmWa4eCE5N8mAMZYl8+
         P6OGvNH+2iRjBiqM5kHrzr+E2EE3EdrxcijXqJpMe1qMtEOFUwIZShBnSbXPvfnwVSLb
         vPX3uigAOpTTRDnfeZJY0r20kmzqk4uY/rSVXWJTTsKmjisPk8ua4SVjMMWt36opUzsD
         E1PnOjhWScJkY+XZUFCLGTTS5/AiHvSAa3RGW0Poi+b0pG0xMoC4EFhU8TNMx1n6qQe4
         lfKNa3REB6n+IqvIfBo/Yu6vR4idbuwxEgJOi+FALWupOo4ooVZcKJSXSKTtxaADpHmn
         Htxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653948; x=1797258748;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NouezZdCUWFW/b8GCNvbxi4+fyYwS24fnHW0PqGiH/Y=;
        b=2HZIJdhJevWJ/KLUC6DOQxypGoqMA3qEmmb9z/AFoXwdTIp17NN20R0JaJVSQIQK0V
         FnB5vzQugqaTnwIGVsftVq13d9Xw4K4JS0rzjamSuB5cgGd0m6T2r1/OPl3njLG+tTvs
         BcYsckN+9JvLohwMKMIeLMzskgPxzJxzzYVwVdaLw7znYzHEVFJFobAEMusnJsGWT5/j
         KiwF/uNB+A+GEzJN8P/9l6qwXlHuvfCRulXqgPq3aGarBEWKjS5wHmgwYUsFlSQ0YJ+S
         SUFn3zbOaS7vGruu2R7Wo8hpJYLvW4YA72FVuztEbnOdlBMStVHIC7M/OkxKqcYc5/pD
         1HjQ==
X-Forwarded-Encrypted: i=1; AL+hErFv88ymoQPzXhH+l9QzvkQHCd57PhPbEYb8g0+/VXRlCwvJrSaZgt56pSjLbQHJl3rDPkz1lm3yJaacRr8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+J8IsGlqUrXZqa4saqZmOgqa4DMVpjAa0dfSKuI1VMbvk9eh5J
	zHvYhHRO9P14YWxFQFa1rIltfvadXgYtWtOl+j1ULO7pG02hQs4ZLYqCveaYZPHAdx5/yo0o04j
	t9gaP3wFWct6PxX91uiRECH+BeE3k0NI=
X-Gm-Gg: AZFdTZeQ3kESseZSPbd1Hz/k3fHZh4pBrKB0Jx9AsmHf2jBNL9tprjtGWDolUJiHxB/
	dN9zlSN1QlKRt91cv4/mfYwT8Yy3dx1/UYLuxLxPQZN12fvWshiEhl/TmP3JOYgiZSN7euaJ6vL
	OckOMBvKvTctOWVH2H4g8oVSKOby6oEJWZwHiN9L608LabpgnKt+vorLUg0ui5kN5osERotRVFB
	DrNNXIPC1Om20TdGgV5x4Qdo3PwUXe3uInVfg//nV706ZMW57mqWFQyGonChZIk4z6DNR6Y1NxK
	ExSGkEU2q4Z3ydzLBz1DooO+0QzpWe6xY5n31EnbREjmA1IezYMtx9os+RFWgndalj3vXLVJ1pG
	9YMDbbfC9wbBTixaZooUMCz5zmEl38QzNZZ2OjX2fJM3kUKqm0dtrpxcezicrgZw6w8smbQcflZ
	NsraI1jNpWiaUv3+pQ1imZ5LNjrYMuVXr8NW3MmfxZP79e7CJaQtA=
X-Received: by 2002:a05:701b:4518:10b0:1b5:a9e0:7f with SMTP id
 a92af1059eb24-1b5d70cc621mr9823549c88.6.1796653947901; Mon, 07 Dec 2026
 06:32:27 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-upstream-tegra-asoc-jack-v1-1-462865a0d2cb@tsv-stahl-riesa.de>
 <4fefe5a6-34b8-4842-b0a5-4c0bf081fd22@sirena.org.uk>
In-Reply-To: <4fefe5a6-34b8-4842-b0a5-4c0bf081fd22@sirena.org.uk>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Mon, 7 Dec 2026 16:32:16 +0200
X-Gm-Features: Aa3M54rNukAjTFlRKAcEeDcx_gO-m-RkVPsCwcXgtzpTocS9HE3620txrA3tn64
Message-ID: <CAPVz0n1tEw7kvueeuQR8tjN2w33cxO8L9BHqjZ9LghHVBeDMRQ@mail.gmail.com>
Subject: Re: [PATCH] ASoC: tegra: Don't report jack events to a freed jack
To: Mark Brown <broonie@kernel.org>
Cc: admin@tsv-stahl-riesa.de, Liam Girdwood <lgirdwood@gmail.com>, 
	Ion Agorria <ion@agorria.com>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Dmitry Osipenko <digetx@gmail.com>, Sheetal <sheetal@nvidia.com>, linux-sound@vger.kernel.org, 
	linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BF=D0=BD, 7 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 15:07=
 Mark Brown <broonie@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> On Mon, Dec 07, 2026 at 12:17:18AM +0100, Patrick Fischer via B4 Relay wr=
ote:
> > From: Patrick Fischer <admin@tsv-stahl-riesa.de>
> >
> > Unbinding the codec driver while the Tegra sound card is registered
> > frees the card and its struct snd_jack, but the jack detection GPIOs
> > keep reporting to it: snd_soc_jack_add_gpios() ties the GPIO, its IRQ
> > and its delayed work to the platform device of the machine driver,
> > which stays bound. On a Tegra Note 7 (Tegra114, RT5639) with a v7.3
> > based kernel and slub_debug=3DFZP, unbinding the codec and then togglin=
g
> > the detection GPIO gives
>
> This doesn't apply against current code, please check and resend.

It conflicts with my ASoC machine patches you have applied earlier. No
worries, we will sync, adjust everything and send followup. Thank you,
and sorry for inconvenience.
