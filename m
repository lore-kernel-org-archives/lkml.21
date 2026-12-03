Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796302894;
	b=xDPraqJRBHZWocSCctrol/PDdKtP//x3+RY2koFx+4mwbH2RRzRR9NTdHIIJ1p/SJjB/
	 q60I89mFe0gZ2iAEbINaiXMC1k/1v1YIxJwi6cyPd3mYhvYn0UqQLD3rENCJR+XyPFP6T
	 naJnT2Nrmj02xA4b0EWR1CgeqEyeoOefBlnZshbiSTW1bSVIk6vW/TXPjoq0430F4Wazf
	 fzHBdlNJN7OPs3enI3I1RWb9z3dLTk5MqFk6yQIT6Izwildx6mg0vwtOWTQTCrX20bcme
	 pDVlh8saGgA+K+CgIRPik/Kqk2v5m2dujhFdbuovg8mPmRJ2uGR0QMzr1x4UEbl3K8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=c3tkzEYfnTgcLysWhKtNjkeo7ilelnQsl4n8pHt3Goc=;
	b=fZlpkgQB5e6ekEM/XzFyyymWXrbp3Q3k8dPgWoN6Jq0mn9zBW5eprSt6qBfx9JmryQcK
	 KX6sMS+VPx3HZfgyITvyVGZCbe0yn+SHzrLzgrocgXc/ekB4Pmk2VjIzkYczytapaiiXe
	 q2MhJgapQUFF+5mYyI7Y7IWzaGr9NcOaqRXvVAmQBqnh98p2k/h0vzwTzW2ywYjxSeYcj
	 AQajLQLvfHVs0IvfISi8Yjj/NG6tlY1YqrHuyzohm2S6dsPBWpNrKzpMCOHVLy1z5R3LP
	 Ylky2NSPrCod2P1fb7J2qQLx98XhzrKY+2SY/1R32t542zrdR9slAPurqtOj4EmA/9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0jnA0nvb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1EE3606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:01:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1EE3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0jnA0nvb
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c34ba1de84so416572e87.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 05:01:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796302892; cv=none;
        d=google.com; s=arc-20260327;
        b=LBU7XqYONIPsKtYVbauKmiNRCTFrbic31ivW859c1KqjMn1nJVZOPORKD5iNy4WluO
         JSKJPnk/bIZbM8Qvv2bTacdLGi4yhqTt/3fmr6lbsHaKIJGM3kOhY/Y36Q0zltF9pcFq
         aEGdt2Rutgbp8JYO+X/73vz/n9/ZaW6IaZuJBHD2hD7TjceHLj2PGt07tvmXnagcQ4cG
         NDE1JhYYE261AKCzNm9G5wCMZuCjEVuuyViomwFzgLDSFhYGz+rCIgs1t4qlw5vrpHPw
         Ttuj80kqIp89lTe+QcpTSXe3ymYAaf6gLPteqQCDoCKhbYRLWFJmk7fmTA287Yvycvi9
         uQ1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=c3tkzEYfnTgcLysWhKtNjkeo7ilelnQsl4n8pHt3Goc=;
        fh=eXGbItI+et+RnVX8SK5Ap24O5rEAnq4KBL2sxPk5xGY=;
        b=NaKOVKWtLPGecuUFWelwMnp3QQ3keTeFxfMxPf4brFVDWZ3XgHkpyHrQT2u3ipdNmQ
         t4K3dCHHpjzQVnGOQIrPMzgLF7CrGJXi/u2prz4DRNPuttluj0NZg7gN99h+fFj1uBkp
         V6urhuOjobozQBrPnA3/2pwosm1sbRp9OEp8axFjhH5ipQCyW0k/5sBpIOQvO+w0f2OH
         uosTnvh3z2j4n8dAiZAuZ+7X7+YJMacqh5rKPoZpJYuQ/lfE4opXy2K3XxgsyBGQNpjR
         29/HFAalidx363e+C+066xs0VO8iHIM1Qr8A37nFJARQf+b2fj2uerl0QlPdQoMvcg+0
         7PeA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796302892; x=1796907692; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c3tkzEYfnTgcLysWhKtNjkeo7ilelnQsl4n8pHt3Goc=;
        b=0jnA0nvbAyYZMN7YOpaKI0DcEnqhGyJfR2Uc1pScPfsUZ1NJgyY+AMsM8AtG1goL3E
         73aE5W090M0ckGQbWt0PIDPX3q4/KqXXh9kCrOMx9O9gnToSugrMDymCmVZiQGQhnWzi
         cJo7TrJ3yY5d+4NV6wCSBdslsQREFxXzz0uh5ayE9u7fAV85WpyBGbdYVAaMrRSyis97
         abLowD1zG+JsJMQV4Kv2B23z1iR10Ehs3Vve3YDpSjqoGHROk0Qfk5tob8ZV4D67HlWh
         tLXsdqpLrPBV7EhDZ0EzNZj90JK556iM/3tZ0B90vogLBePA2XcyaXFTmNo3UfkNXLGa
         2Hxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302892; x=1796907692;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c3tkzEYfnTgcLysWhKtNjkeo7ilelnQsl4n8pHt3Goc=;
        b=lcbN6oqNqA942S+Q60SdOw7cSO+MQWta4MLxxwWE58kcVFIMRzEDCuGRi9Eo3B6BPd
         lLqHbSEGrRrFRLW+Ik+nlqy/IwqlBkiRiJ/oV4BRP6QWSUxNL2BstCK1bHk3eojcZNOh
         9ntS0m8+UL/DIe8jT59977lnSeNblaQJ9TlSdM/Na8E3xpTtdNkwVBzKB5E9Q1QxERjf
         3Dt6t8QCDoY5GEuZTnUSF4rXCGo2NUGTg53Yk8QAV+kI4/bn6C8aQVpjWEW2Hf1uruTh
         /GExe8narJlfFhAO5Ht/lNTslDc+QzCkWsij0NMndKod8L0o9fBzzpSLlryYtykIjHvL
         ocwQ==
X-Forwarded-Encrypted: i=1; AL+hErExnIXzDu5jDuRBkl42Us6jPF8jpEjPy5ZHc4RZa0sGcBWhXUjXgLmukdYieqirHC6YYtOmZ+tj3eMY8eM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8AKdz+Pd6ELXOVIdF9RMzFxPvCnPzHeJmfi2u+NA3s2WKrJegy
	da5LdsqCCM3B8F6XSI2095fEvbH4JeN+TV/nVOS/Nm297ckhFHWbkJIVP9NkTebnfppva4hhETc
	UTPgRSzHTd1MxKkO/LjFEta08WOD72dw=
X-Gm-Gg: AZFdTZfV+kGawgyaRtEbCVfylsgB8u5a703uL71gaXqGbty1HmKRR3YdM6MIaFumpw/
	tVQZzoFrsfOOM0azPJXIQSTcyRezOjWG+H3bR7ap5X7AxLA5OpwlRyxzIgTzXxVVX0IxBpjmlb9
	yXjGih7m7gQO+X/Vj2bNMQvPVra54aIcr09biwammYFornNXL+n6Mi137tJiaPfW8N7TKSzgSSY
	feh9sqjAgSCBwEwfSoYsRpG6F5ga8CE92ImutfELjcr7ElxjHfW+VmIRoz2k+BrMrkth/emfPrn
	2aziQqgV9m6OG2gJVPpiyPKO6tz06geG9IyGwXi+sqYj3EOYsizyYZQC5Z5njjnSYZqXuG3GkW6
	4at+Nnn/87/rqiuGyuYG5pVFNUF51DysDUKI7EH2/9w8sWq5LT33Pkk17w0hI5ikj8yGzOsDM+y
	Slg2VicohRjqS25Ar4n4Zp2t04rVc0/Ti2y9Y3K9Vfq1WDOAzmLD232Nzay66reYY3I3bEKKb5n
	yckEqxWUK5kouXUfi1Uu5LFpSu2XUI2pySVDyD91/RpCSsMu9oaFLT1opR6iYzWhqC5KhEi2ebQ
	RErdKn7cRNqRbYggtw==
X-Received: by 2002:a05:6512:3d1e:b0:5c1:7a17:6f69 with SMTP id
 2adb3069b0e04-5c37b6a6b4dmr839807e87.6.1796302891605; Thu, 03 Dec 2026
 05:01:31 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201165508.39336-1-muchamadcoirulanwar@gmail.com>
 <20261201165508.39336-2-muchamadcoirulanwar@gmail.com> <axFJKXaMzzkLcdXv@ashevche-desk.local>
 <CANiq72kgrHE1v62+Oh7=Eja67+sbpTnT83zQPey6x5UY5xmS5Q@mail.gmail.com>
 <axFUz_LkQH-VHc8N@ashevche-desk.local> <CANiq72kCGQvmjEBu9E9rF4FeT3n9n=5JwOAMD6XVDEYGyXNMfw@mail.gmail.com>
 <axFf0BwAZAcU1mai@ashevche-desk.local>
In-Reply-To: <axFf0BwAZAcU1mai@ashevche-desk.local>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 3 Dec 2026 14:01:19 +0100
X-Gm-Features: Aa3M54q_sj6JO2-9m45sWlfKrhTRMXHvr23DR3B99N1Kn_q1Bcl_Qjf2KouNbvE
Message-ID: <CANiq72k4LBSWOA59+-HEsrUMfCg1FScdkqGfbDiWnxVr1OvnpQ@mail.gmail.com>
Subject: Re: [RFC PATCH v8 1/4] rust: io: add FallibleIoCapable
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>, Jonathan Cameron <jic23@kernel.org>, 
	Miguel Ojeda <ojeda@kernel.org>, Igor Korotin <igor.korotin@linux.dev>, 
	Danilo Krummrich <dakr@kernel.org>, David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Alice Ryhl <aliceryhl@google.com>, 
	Mark Brown <broonie@kernel.org>, Joshua Crofts <crofts@kernel.org>, 
	Markus Probst <markus.probst@posteo.de>, Shuai Liu <847807867@qq.com>, linux-iio@vger.kernel.org, 
	linux-i2c@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	driver-core@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 1:26=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
>
> I don't. To me odd Link tags give no such a connection you have.
> As an independent reader I can't see it at all.

The connection between Reported-by and Closes/Link is documented -- in
fact, it is a "should", not just a suggestion:

  The tag should be
  followed by a Closes: tag pointing to the report, unless the report is no=
t
  available on the web. The Link: tag can be used instead of Closes:
if the patch
  fixes a part of the issue(s) being reported.

The Suggested-by one isn't documented -- we could add that explicitly
to clarify; I am happy to send a patch for that one.

Please note that the "followed" implies the order of tags is
important, which is why I was saying they should be swapped in the
case of this patch so that they are not "unreferred" anymore, as you
say.

> Doesn't matter. Link tag is often added by `b4` in order to find the mail=
 in
> the archives. That kind of Link is unreferred (as it refers to the messag=
e
> itself) and I understand all of those as this one. Which becomes especial=
ly
> confusing when there are more than a single odd Link tag...

As Mark says, those links that Linus was complaining about should use
msgid (that was the agreement that was reached), which already
disambiguates.

> Strange. If you, for example, create a patch based on my mail and add my
> Suggestion it's kinda common sense that I may or may not Ack this, right?
> So, unacknowledged Suggested-by:s are meaningless.

No, the point of the tag is to give credit to the suggester, not to
make the suggester a gatekeeper of that change or to force them to
review (if that is what you mean). And nobody should blame a suggester
if someone implemented it wrongly or if they misunderstood the idea...

That is why "unacknowledged Suggested-by:s" are useful (and common) --
it is to give credit so that people will send more ideas:

  A Suggested-by: tag indicates that the patch idea is suggested by the per=
son
  named and ensures credit to the person for the idea: if we diligently cre=
dit
  our idea reporters, they will, hopefully, be inspired to help us again in=
 the
  future. Note, this is one of only three tags you might be able to use wit=
hout
  explicit permission of the person named (see 'Tagging people requires
  permission' below for details).

For instance, I give plenty of suggestions in the list, and I don't
expect people (maintainers or authors) to wait on me to use them -- at
all.

There are plenty of commits in the log with such tags...

I hope that clarifies.

Cheers,
Miguel
