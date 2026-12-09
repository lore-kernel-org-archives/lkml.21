Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796791849;
	b=Ze/EX/2622GmgmBl2TlHmvWwjNAinZFe8mPeGuc/NUgX2BX5GzBW4E25pwfFR6rZPVDb
	 JcmEMBJuXEylGc8445YdxzRYIFxUYUmtAdBy5ywRkq8mFR2FZnOEZKEk3RKwjZPmdqtn9
	 sk/Lk1pSSx8pX1al4mecdm+h4KIc/6ULsh9SBmwMabvWLkq/HoCQJeC7kFU4fOOkjQpG9
	 5hIMO5FkyOquo5yzh3pICnEId851Z8dxap9bfFMu7KKTLBx8YoSkVqEl8UTRrsJJP0b3v
	 gG5dRuZ1Bj8rcLq9B+qvxvm69cZ5J6roYk/BCnu2xnqJPuEqvAdBtx9u0r5L4fP3i2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lmSMOXxQkAs2n3qhe0z/jUFu4yeOgzp3gVTOQDkz75A=;
	b=mMrL1vkRN1kbuLWlXorYwkoEhJp8SCHVCpxyTMA9nfjoBz1EanmJ1BwiXvS0+OuX2TSu
	 i74N8V0SqGWFKkyayW/YMx147XLo5fAy6/74HTG1mLrxNqK83ckF0nKszb9PvHbCCndzk
	 JW6QVfvKV9BR/XqHVAatqjaqWMRJGa66qciGhRZw2Bjd/U+PPcc+HV/EEP2Xe2C5UU3Z+
	 wKGWJALmIdT5C9hnkpaMFF2WX+2L/LtLjmX0H0fVtnoqjHa3ioN2QmVTPhWOwmH01Zgo3
	 8htuin3rxx/Lu6FmlWGRBgR2Y1bK/BG5lUKQPKZpOppZBUF+7cEMGQMkYlAij5bAqwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DyeqMYHn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39BF7606A320
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 04:50:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39BF7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DyeqMYHn
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso4450705e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 20:50:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796791847; cv=none;
        d=google.com; s=arc-20260327;
        b=oTY726J7sK5xqa8UcymPwcixBwQfPa8+HEMnZ0UpMnU2N4wbRE4622coXuQoi/+4US
         GwO0Z2ky9S3OicY0DaD7tpTPEAXJ/kDuWOEJLh9s5HFWZrwmz5kHtIIMjvhn2dqkt4/a
         UOfGRq4FrBUyKUw+fZVuNwKsQn4z6DEJhI+eRKeC7KSQXT87LeGYj7QH+he2+b+Bd6Tj
         nt25Lsnz4Jb8/MQPUpGXc59ANJ5Rdorjpb+zpe4kVKucvMxUJD7bVpnQ5vDmA7zf2x6H
         E6W/Wp7YN3rzzMaMPOjvEuBFfos1oR2NSVA7U+/BWXoqhnwP8OFDCtKZdbR5MvcAd4oD
         +mMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lmSMOXxQkAs2n3qhe0z/jUFu4yeOgzp3gVTOQDkz75A=;
        fh=ZncgvEdzOsN9oKFkPy7zeFUl+WoyM03IhbwMlmj4Lbo=;
        b=fEHRKJU3E9zy6edkk246Kk9Yly0ShAhAfjvl95rmPZpIN27BfYteYiornAiMhNsd2i
         RZqxg6+UmD4WZ0AsYNToDCXqLh5D77mX8KgMutGphtDI8PKKbRWR3InIsculE/cP7ZEv
         4JqcsSJHjgHVF0xFVQGZJbOifBah1jIs+EW09OCTr+y1+UZ5TsAEEPM19q44115TpKi0
         3zORbCJ3gyiuYOQbKScQnH93KnFE5GeDgeRqIbaH7X6QOUZ8pLXVb0BsMJNgYjshW5u2
         b9MGk3BOKUpnDa8qGjbbJKsTpQ9ApU5tNP8X9TErIKePpz4YjG/Y20T79+nmN2AujrnT
         ggEw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796791847; x=1797396647; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lmSMOXxQkAs2n3qhe0z/jUFu4yeOgzp3gVTOQDkz75A=;
        b=DyeqMYHnRpOrO2KkoIeUbm9OxdoHaJVUARHCPp2udOCR4lLE2JOXsJMSHAmXb4Oigh
         G4VXRs+labcHZFtS2knGGzBbT+FZxaNqVowWFR6M9Ll4HEXdNm8v+w4oV9FWkAAs0Hr7
         lWo/whlK6UkTM3TkG0tflM8iGbEktj4PPhIU8Ow11IBiD6R5hQzk8Vv3foXItaofx93e
         PTSUxDyIBsfcqNGQ824yviRzNi+LYXxtOKHESdXLO9+cfGtivNG6xR0B9L9aWKAFJEMG
         FsLYogtdY7N4KLqPYuJncAHk9DUkv7w7bQjkVyQHhIF+VMtiFRqpEZNozypJi/NBpj/x
         ulpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791847; x=1797396647;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lmSMOXxQkAs2n3qhe0z/jUFu4yeOgzp3gVTOQDkz75A=;
        b=DI70F5qXOZT8d1hxWS/ndZG2OYUVzLLdl5iS05HBjDcCzDL0IhFcLdlaReOFavlLVr
         82OkWKY1sGR7oFiigtwdJK5hKhL4L1ydFVNb85y6+4n/0OOwUxl2hXK0ldHhbhdNgk4e
         m67Wlmue8afpM4kSm3yXvabGg4FodSsVBmpQciBMJHYRnotdHcpOiDq4sF6serHLk3vr
         4KbvhdLJ/Fz2pwMHNHei+F5LZSRigj/k3VIOMw9XSWQ9YCILE+XY+NzdOYupYPu9pxT7
         hIWgb2jCa46ci7K4Jzs2Gn4CFaBCWnfvBY+q3rIIZmHxvR4lq5ZkQpvFP13Fhgu9tIES
         namw==
X-Forwarded-Encrypted: i=1; AL+hErEul2A0blFiv0K5o0sO7RxIiJbYqs/U+R3j95JLI46+s6/Xy2KpZhn9VDSQ5BJNvM0Tnv1/4Bksj/3vWhc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8G1Csf1DpHAqv51snbM9GEPoSp3WYaxzco6MqNZssn5zJP555E
	XcKKk+GgIaxXAXyDa+gsjqA+0Z/7xJGabAmt+CdczFILUQ6Oc8VXO9JOp9snnOMZSj68fQEAl0/
	Z/6FtnfWzuFa+1rH15Ggj3BqNyb1u4F8=
X-Gm-Gg: AZFdTZeboHylC5ota0wP6n3XgF9gK/fJrVog5PgvYOLefFF5vAv02SRcN1PHavvJxqM
	zqGab7bP7PHIaPhLQTATirgiszXDveeZL7rhaBvQGY5IRVySLabYBXMLCvqg0mWF2xIBPk6ih3O
	TYem+xaqd2VkUF43xOBwzVR7q9dpCTrWX/W5+13G47aeEkEzBO74u08dMGuKq4HqjFnjv9Vnj6Y
	sAnksnDb5YSnpOl+AWS36E4XNztzQ5cKIOtl/XZbU5S/2SxZCOt5QK+JT6rPY1DK3AA1gYlb73g
	IZoljGiYkgiuv8xEDz6RVyodwpB+mdbu7udTFst/C96+XMjJ/y84dupFty7dweAmy3m4sWEdwo5
	T0OZFVEtBjN0K4YEoDa5zZyRIyZgloMdu5vLKjQt0bgkIW/bxq7zxtOUOqgmBfLaUEmFPO7mnX8
	RWeFuVerqR7DGvgQg=
X-Received: by 2002:a05:600c:8b56:b0:4bb:875b:3d91 with SMTP id
 5b1f17b1804b1-4bc0ed447dfmr28286365e9.30.1796791847323; Tue, 08 Dec 2026
 20:50:47 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208111622.1453-1-shyckless@gmail.com> <20261208111622.1453-4-shyckless@gmail.com>
 <axgJjX47X1tmp0JJ@opensource.cirrus.com>
In-Reply-To: <axgJjX47X1tmp0JJ@opensource.cirrus.com>
From: Wong Steve <shyckless@gmail.com>
Date: Wed, 9 Dec 2026 12:50:34 +0800
X-Gm-Features: Aa3M54reZCTpvkKgcnxmyp-_YThUScE1dEtVHgCX_DXMzd12wE7PGPYB3E2guCU
Message-ID: <CA+X8SdhCFzX7xRaQFy-1sdtb4PvGLUz9pYBheHep9G65+CQfjA@mail.gmail.com>
Subject: Re: [PATCH v3 3/5] ASoC: arizona-jack: Undo the rev A MICD workaround
 when disabling jack detection
To: Charles Keepax <ckeepax@opensource.cirrus.com>
Cc: broonie@kernel.org, lgirdwood@gmail.com, hansg@kernel.org, 
	patches@opensource.cirrus.com, perex@perex.cz, tiwai@suse.com, 
	cezary.rojewski@intel.com, liam.r.girdwood@linux.intel.com, 
	peter.ujfalusi@linux.intel.com, yung-chuan.liao@linux.intel.com, 
	kai.vehmanen@linux.intel.com, pierre-louis.bossart@linux.dev, 
	linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

  On Tue, Dec 08, 2026 at 01:43:00PM +0000, Charles Keepax wrote:
  > Probably nicer to factor out the sequence from
  > arizona_stop_mic() rather than duplicate it.

  Thanks. Looking at it again, the disable path should just call
  arizona_stop_mic(): besides the rev A sequence, it also puts MICVDD
  back into bypass and disables the MICBIAS pin forced on by
  micd-force-micbias, which the open-coded version misses. v4 will do
  that, so there is nothing left to duplicate.

  Thanks,
  Suyua

Charles Keepax <ckeepax@opensource.cirrus.com> =E4=BA=8E2026=E5=B9=B412=E6=
=9C=888=E6=97=A5=E5=91=A8=E4=BA=8C 21:43=E5=86=99=E9=81=93=EF=BC=9A
>
> On Tue, Dec 08, 2026 at 07:16:20PM +0800, Wong Steve wrote:
> > diff --git a/sound/soc/codecs/arizona-jack.c b/sound/soc/codecs/arizona=
-jack.c
> > index 5e888c40c6e4..72eb8b448194 100644
> > --- a/sound/soc/codecs/arizona-jack.c
> > +++ b/sound/soc/codecs/arizona-jack.c
> > @@ -1444,6 +1444,17 @@ static int arizona_jack_disable_jack_detect(stru=
ct arizona_priv *info)
> >       if (ret < 0) {
> >               dev_err(arizona->dev, "Failed to disable micd on remove: =
%d\n", ret);
> >       } else if (change) {
> > +             if (info->micd_reva) {
> > +                     const struct reg_sequence reva[] =3D {
> > +                             { 0x80,  0x3 },
> > +                             { 0x294, 0x2 },
> > +                             { 0x80,  0x0 },
> > +                     };
> > +
> > +                     regmap_multi_reg_write(arizona->regmap, reva,
> > +                                            ARRAY_SIZE(reva));
>
> Probably nicer to factor out the sequence from
> arizona_stop_mic() rather than duplicate it.
>
> Thanks,
> Charles
