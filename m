Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796310699;
	b=U1246HO7qwZZw9gvxAroQpxUsomjyaJA451yShK3kfqSrYLuL7BbQoY6lNhwwZVkR/gZ
	 y8raXt/MRzs2TmeOAMNPTera5D079Lb1v6xfpMhdXPjkMJUjJ5s/z1gULhRtENkDrKtSV
	 6IQDW52N1fj9uRsepDXWQkwG4ZIthVHons/pAHMlJw/yjy1wsZw/mSExdjgjHp1q6LMoD
	 If5HQ3A7vgvWr7pN6PdxPi5hilBSBqMdF6ekBFKMqMdKCvDUlcdllEcIEUbh0dtNGhSOX
	 2wIrOWbfjKoGwKglx33oP6vqYZpSrIrOpgzTohWSSsIen2skD7VfNafNRGyn8ur7U4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7IviPmSXw4ku9xFe/gUiyfq39+JToKXh0se5Lh0ESHM=;
	b=IMZyRg1wB/Qy15MGJwWGmRja9Hs/XuybIz4qSkHpcc3DidGEFIZI/zRkFnhR6lvARPKe
	 5ZN0JJYAz4EOEdu/gf0AOSeyY6yJNBPn1BgTN1rXMdS/DgiL8IUp4Z3B4D4IByYgDVAry
	 HXUmW1dG7fYvIHlJiBUTgVx2HlSPi8q/HX3oAexhXBOYOvZGsLXVeGe96GMc2AakcTwI2
	 I3wmJYWR2i2Myh+ox0FMNA0U9FUb3/uijrvYwWWhNE7T6dHVdlsAk/jB1Jg2KuRZxKxG0
	 NquRsijEV9/MaMLXRFqZlyGrTSnI0fmU+boDf7rCdDi1aw8L5E9sj1w7u4Xs0QEaJHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EEpy7Ffd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34A50606A33E
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 15:11:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34A50606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EEpy7Ffd
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3ab3cb83f54so10928641fa.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 07:11:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796310697; cv=none;
        d=google.com; s=arc-20260327;
        b=JHdCPVDc8BTXvOVm0q3AOFKJ9pNt0pn6l+yOLZcLr6khcMIoMtkZ5sZ3ctnh0A1TAP
         Bwav3r16zj6j4eTfZ3fnvO9KEZI3bbS003S3lWgsGBYzrEpUa8VfuoqLsOE0b6W6T5lM
         txyvDiFXiPbixZjC9XTjtbP4zpZWWrEY9wMswliq5bYgNrfjdSj4mBTcmLMwluvDcThN
         L1kmz3d0kxW7X/WFvA8uyoGGYkGW7HS4l/fFShgMASj3RYOwNFCaElfUJKUc9UQXEh2r
         DCBD9t1JD56BDTWD2bSlBQQZOS0++pCCSWJSJJw0dEObFjnt7wecuJUNS/L1grKZPYnt
         CoAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7IviPmSXw4ku9xFe/gUiyfq39+JToKXh0se5Lh0ESHM=;
        fh=mdu8vgwapn7yyH7CciggFH7trEn6DK79hX2a8V13P0k=;
        b=I4LxlPMevjo2WKHpqS5nIWeLtqpMwIXcg4q5XLOKLToQpMdmahALSJdc00CGK/7JBb
         E7LrbsHiCAaCWNTqux26xkZ/jF18E50F9uobk1IkOmlh6e8omhKnTL7GxDNpZ4r+D7NL
         FIPPCMZnIa+Evmm6J4lFSWyvbRnAwIi9q93SHk4gaj9VuVMxtBfTvXrIEWNU3xBWP7pB
         +mXcmi9iECurjTyjxyCjkYjd5agVBSH6JViVO/YlkBRFh1ASGAyZs1Pf9AdhRfZ9R6J4
         mQhRw5HY+t2uRJjl25qYe15jBlbPqkuPwa8sNjj0jpzQ7wOXTDdH11OcghsHtcXHVXAD
         30ZQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796310697; x=1796915497; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7IviPmSXw4ku9xFe/gUiyfq39+JToKXh0se5Lh0ESHM=;
        b=EEpy7FfdG4Jy9SASeCsnt0rXQUTQPEhPcOuAAjU9UH1UruzC0ogre/CKY/gA/SzLyx
         zqfe+3NVOMSm2ElswJk7hc/3gwu/0sJjyoYwqHvgQTusUat6cijvKNIHVfFlf0QZbhTF
         TidYVNNvi/x1cTZeaK+kc5FJKlPkvnfyzwNzAeAUKVDhKl/CElLztUvZpoDaVHbwmube
         +edAvpf4gcUG4WgfKIfFJoh44+sCQC/HSzxhlI/4/UoOfqsM+QYPF0zSfzvvUGkH7gqQ
         VT/EwOdI2HJdwnY5OobRpYXG1ZZkJWs0fOW7w+YF1dD5qP+T0FawpixeRFoiV4OYdnMP
         TWeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796310697; x=1796915497;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7IviPmSXw4ku9xFe/gUiyfq39+JToKXh0se5Lh0ESHM=;
        b=qngpYt03QYPfej0d+69LIKEQfm7cT/LYHiXiteHlOqGg7hZDUTR62ZlGOnfh208iE/
         K0tyJZAIxGlwfgxQLd3N5YHyIqqy6n2yoQxH9UPcz/R2Pp0r/YZDfwZxVs3M8kPtgFHD
         QkmN3bhbOVtfLkbVftEtibOJ0nZaIeBQW2l+WpqvA8IGJCpNXXdd5wR7zyN/ImHfIkUH
         aIQscZRibRSmCWOqmo9SzwjhM5Rh+USNBsatkSIktLB+ORYdhih+tfwJsuYLK/UdhIFh
         nr5aFYGcT8uJ4TeE6FChygCOLWcJfmuZhg+Q8N3DVlR6ZqZd/R5cz4wmEOmycrqMCvLv
         EzGw==
X-Forwarded-Encrypted: i=1; AL+hErGc3n/ZM0b7SmLS/wyK+nSwU7rxpMphUGJ9oFzbRKqV5BDn1+tR4pGIjkVXzxqKD2PzMC5kTXlWhkiH03w=@vger.kernel.org
X-Gm-Message-State: APuU4Z/551xOrRJphaxTwNpf0rs+DoUS9+hFEC7IuPHkNR/duBPOAOBr
	mlyqjfKyZHr+/HZwVRVmFxXHiMHZWTdV36Amdyk9OR0m4GdPGm+wymLf5GoxyoS+2jnfvJWdFxE
	fw7wwQUrZq7i43OiMOgB2dUAKU8JRdwmlwix5
X-Gm-Gg: AZFdTZcoa8gtWy1L3UqALeXDamUemX3yScTS8Hvq2xNioSIQqs4vAWA71vBUvr1U/qu
	u65ZGeLzuXqV3MmcZvKBC3Ekncwy4Nv32eErRfi4jRV6HDLgVzvJXCqc/e3llwVnLJsMNdJ+6tD
	Q6ex+GXZtwZHqrUiIofqDDj48+A8n2EE0AUCEBNmRPHfoWNU46D/fFYs7qWlYcw4BFYeEAMXyGu
	QzDcFzUpnmmnnEkUrQPQgtONs0Q3uuYNlS5ORLbEgV1aqcMYaTeAUbWtotjwZFyf/aoI5sTjW3P
	KybhulsZCX59J60W6Lbh/oCwaYX6EqEiwigB4PUF6JPpqsu4RtQJIF6UOYQ/bGHggDKXyfQoM8i
	dig3wFqvrbwsIXYmCHXLp5d22/hMURsUQMHB3tAANnjdytNyqqwfcGP43WcFdbH5hFhodXO/nFK
	648KbuqEEmjq3oQ0Owqie5GCNmm5LPgLS2JRPW+1dmOfKrkbQVNSP0EwKH8o89qMYAc1rbyeBD+
	Pxkf5A46i6evQDpwzC++DGso38NAhEzDFa/jD8kjEaKrVhi086juUB+dOA1/5Oah6pomPHU
X-Received: by 2002:a05:6512:250c:b0:5bf:fab6:c41a with SMTP id
 2adb3069b0e04-5c37b1a7a30mr869928e87.3.1796310697200; Thu, 03 Dec 2026
 07:11:37 -0800 (PST)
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
 <axFf0BwAZAcU1mai@ashevche-desk.local> <CANiq72k4LBSWOA59+-HEsrUMfCg1FScdkqGfbDiWnxVr1OvnpQ@mail.gmail.com>
 <axF5yvztR_VnOXmO@ashevche-desk.local>
In-Reply-To: <axF5yvztR_VnOXmO@ashevche-desk.local>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 3 Dec 2026 16:11:25 +0100
X-Gm-Features: Aa3M54qmqaa3L9SLwmsNpgEJCAfJKQHQjVseoyR6vaqWZALnn9F0xYTvJFVHEZA
Message-ID: <CANiq72kGySL7Sc4cSecn=AWmLBK5KjrkfCX9T=z83LbFtkt9pA@mail.gmail.com>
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

On Thu, Dec 3, 2026 at 3:16=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
>
> Please! We really need to clarify more to avoid such time-consuming
> discussions.

Sounds good, will do.

> Yes, it's fine, but Closes + Reported-by are distinct even if in a wrong =
order.
> (and even if there are 2+ of those pairs, but yes, order helps to connect=
).
>
> Link is broader tag. And when unreferred it's really hard to see. Even in=
 the
> above citation the Link is only allowed when the issue is fixed *partiall=
y*
> which means to me that the commit message should probably mention that
> explicitly and use _referred_ Link tag.

Hmm... I am not sure I follow or if we are disagreeing or not here.

If the issue is closed, then one uses Closes. If it is partially
closed, then one uses Link. Either way, it follows the Reported-by and
thus it is clear it is about the report. It is unrelated to other Link
tags used by the commit message (which yes, would ideally be
"referred" from the text, and ideally not placed right below that kind
of tag).

If it is not obvious why the commit only partially closes it, then
sure, one can add a comment in the commit message. I am not
disagreeing with that (on in general with adding clarifications where
needed).

Similarly, Suggested-by can be followed by a Link (the docs don't say
that, but that is my suggestion, so that we can consider those also
"referred").

And then there are the msgid ones which are also "referred" since they
have a different domain for that purpose.

And then there are other Links, for which, yeah, I agree one should
add a reference when useful (though not mandatory today, from my
reading of the docs).

At the end of the day, this is about trying to confer information
without repeating ourselves too much...

> No, the point is to have the same (or close enough) idea to be implemente=
d.
> If the suggestion was a doctored record, how can we rely on it? It has to
> be acknowledged. Or at least it should need an acknowledgement.

I don't follow what you are trying to say. The tag doesn't require
permission, and thus nobody should hold you accountable for someone
else's mistake.

Nobody "relies" on this tag for anything, or at least I am not
understanding what you meant by "rely on it". What do you think people
rely on it for?

> Yes, if anybody uses *my* name for something, I really wanna check that.
> There were several cases when I explicitly mentioned that Suggested-by
> with my name was a mistake. And that's why it needs the acknowledgement.
>
> We need to clarify this in the documentation as well.

That would be a change to the current policy (from my reading of the
docs, at least, i.e. not just a clarification), which may be fine (and
I understand it can be frustrating if someone makes a mistake with
your name), but there is a cost to require permission in all cases
too, i.e. it is a balance.

In any case, when someone adds such a tag, there is a chance to
correct the mistake, since one should be Cc'd, plus the maintainer
should also check the tags make sense when applying. But mistakes can
still happen, of course.

Recommending a Link to follow the Suggested-by may reduce the number
of mistakes too, which is why I was bringing it up.

Cheers,
Miguel
