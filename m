Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797269192;
	b=Sg6IoXfM1b1astZGYytiek9HmdoMfDINKk8O13EvjJtknfqyxzig40jRxBP7beiPF1nA
	 DBd4NwmKn8Xzn2F1ovAD1W0IcPEd/tRA+jV5VfkwpGzVTJBkDYIoShmQljmA7KmfHwH6m
	 9XHhwGvStxqgII+paLSr5sc8thdj4pC7gc6t/aySQXQ2hreG4qDKObAFi0GRPPtcNSTpi
	 MPX4DrQzMun2B384hzx+iduKUAvFknR0gCV/04yvbo9OsL3HxaV47IUDe43ySnAqG6RyR
	 JQyXCRGnhiGLgEdnFpAxPLbs4eI/wVpXXGaNF4riUwsTgl9+GJMBt47Ba+JWPSob9zQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269192;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=U0Rk53IdjxTZXuT++hQkcl6oddd7EcspOnsHYok64gI=;
	b=CziQPnS9jlyjU5JgXf6IvZwrxbiIJBCk0wZ/kaz67vVtjCV7PtZUjddgWfmV0hoal2Pv
	 H79DbK3kZixVsUK8DWKg8mUa4xl/w+ckVL7mXZG5sxIYYmD2of3KGYygIpGiiRs6qYWN4
	 uH5Q2VyCR8AL36uOK9X9LYVMPzeuz3AoNTr5sIrMysnZsVPfBfcD2+oV19tcHZYDloue3
	 5LLz7MaWUkeHPLeWlD58tPGexSzXz1W2OHQDQ2TFj1zLNHddLFy/jypnQ3kGr8yJEkgV1
	 +m8k4Ew10Qcx8J9/mx/rwgXNQIJA5KpFr2iQ6xOGuC1KKufnMH6ZuzLFelGo1TJqCkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pJR1WtlJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FA52606A32D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:26:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FA52606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pJR1WtlJ
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c3ab888421so321640e87.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:26:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797269191; cv=none;
        d=google.com; s=arc-20260327;
        b=P4RDAdhxyy0u+ImpXZnOCawHLjppmfnqsSZ7Zqmk6uTtXYPUjigHZ5l5VTFObvl3Zm
         yrH3TdEUY6ClkH4IKroKrRc+oCJrxQkCIhHpSEhhYvQRT8Y0RBR76wQGIMz5HTmVHsa3
         cp9n58/P3RNnzUjdTDlHNRvB4Y8jrfhfkloJNZqIHw5C9x7ucE0F8n5aISi0JvN2wbvF
         vWSbiwCUMS4v1hVU00RnBhOShFD/ya0i/IoxKA92ciddl8FJ18YtACBLGAKx8I+nODvH
         EnaYTSVPg7tXKjrg/lij221QbwFveZU1q/Af9u7nR9nQtjtvA11OurM7i1mKBd3fzt5m
         GVHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=U0Rk53IdjxTZXuT++hQkcl6oddd7EcspOnsHYok64gI=;
        fh=vYdsvRPgobDLoNTqgd6s0uyKmwhCTpzwpM8DHn2PpG4=;
        b=Ii97+axnxgkFp3BfmBxKblBSBRSV95K6p11v+ULS15H9GOLGcB/ibpC/f5vzroiJge
         NyJkfFPRlXXvlV4ayCPeeaRiOwc0US8Jb7wAtV/fFVKELgrs6sq52XtCsE8trGKRw00P
         UlfWGZCBEfXnM0cu9PhBOd4NcXTbfovV1ampC5PhpvG7xwtibTNuSzBTKAp1Oh3WLd9E
         fBWrxJZajXXtHluNfqFvxOyktf2mxR4jwB4dlwcurepVr8Muzd9HpJGGwtgIwACqwDG8
         zKPSZQE7KF/Cswf5Br39VgXKtwIuzbFvcmJqaQWFV6htocB3e3qmOUcioTr9vD+TJg4v
         3Jog==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269191; x=1797873991; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=U0Rk53IdjxTZXuT++hQkcl6oddd7EcspOnsHYok64gI=;
        b=pJR1WtlJfU8yIoTP6IbzYI1SgnMN0ePZqhmFkr6mGSCt3zeLaN1GavXtkoeV8mukm4
         baeXuahuXbK3Ui/epj0XmY/ZDkXoLvl1qBJYsg8xIc/UBXdo9YAHpQk/j6wFsIUuiO8W
         6kpIkbjVUK9Tu+wh2l7ohRro1TtKtkqapuPHLGBRKSEIPpmKxq4X9Txjkslf8a/PIb7T
         PKv0P0XNvrI60VWHpCX9u4RXc6nsEnYOKWKvtPNwab3W3leMrb8ehnusOWnku4F7H/MQ
         GFDKHd8GnbWra3SRoUGcFdoUpr1FpqJTQsK0SlNlaZyyxHKG/hwrKKG6ZR+oQ2Nkb6HY
         493A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269191; x=1797873991;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U0Rk53IdjxTZXuT++hQkcl6oddd7EcspOnsHYok64gI=;
        b=yeCMrMPGboRD+oub5G1o2K6XYz5FQFqp33vp/i3cunayWpmmlRQ0ZPMTkU0f4ud2pI
         ot0bgqiDSnFRZ3yXqSioJdSr599jeXTbYElBGm9CItYOtEKEGVgkzdGCtX5u6aTYCZYX
         WgBLFF0/L8VEsefJ3OzK+wv5Ux3Os5tj74QSckhMwTH8VTeLR+dPkyurlBbBKBkXNBX6
         +Sve3RODI85tHM/nS+KqiRg/h2ZWt6rqws9YQM8E06tgx4xhWObpeSVM0lja1sH9dgSP
         bsiFE2DpRaOfY6nb+D8JTEmM4eyicv4CBurJ0QriTN2yuiBESZZdXM0OLnproOFwYfpi
         A3Tg==
X-Forwarded-Encrypted: i=1; AL+hErEbhJQ93lFm2DSY6GkF1FiGQSx/AqxeY0ALQM+ALbhtWdu8ZylmR4Natbp2DkadaWi05Q9EUuJcy0BIApA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3CoYX2IqMwjRd+9xEFuvo2KYBzTpLUwt/nMFbMok+U8aiEHgp
	s87AZJ667ADAnAyi8ehHirHHStjr08LBVzyNERDoz7D+clOA9spaQWeexRQ1PHH8/qJBsGCotE4
	r0vPx15FsYSDSK2NunNtloR9MgIH1O0w=
X-Gm-Gg: AZFdTZfKFqfqoraEDCkOaXU2O3imdDA6NpI4GZLJVjgIpxOeFLeMlhwMShXV74+U7LD
	ohum/Bv0duqeR+jZ4/gjz7CiCa4eguaXx6mIWQbg0+9wlGmsbhSIObkS0y58PYgvoF6jINKmu3E
	zegHzNWWi1igokDdqDocqtSguRlqIiEvRpalyrKyhK4MIgPc+2oxjC+ZMZ3v1uW8CFEfX/hnoeN
	4oyua7GqI/1JZllYQipI/YVFFE6Ahmd8hVVwHn3YoNKupDG9RoJTGzWDv9JnR6f4E5/f+FXfgMB
	JDQKWx+dGpBDkNd/xs+aIOqllR0N4krTlWkFr3ewN+6K+aauySVMLVSMNq7Wv6965U+Q8c6TxsE
	DCAk8onzpLZrdR7K4B3tLkLgM3M3mnpPcCfuVnSj8SLPkIFSz3uBSqFP5aZOY1MskW8dJj6NBQd
	uPCEiEax7Lz+loSxrhoX59/39NN9gBcU3y32Synn2hlscjOpIIxtLGu7yVgG0RnU4v0vmlMJwVL
	Oa7rwQnadGAUPP/CAI6gqZtr33kGXjlqWyw15vYkwxTo0Fk+CwIrHxClNZDAhWs67CXRfU=
X-Received: by 2002:a05:6512:3e14:b0:5c1:7a17:6f69 with SMTP id
 2adb3069b0e04-5c512836a2fmr2721936e87.6.1797269190768; Mon, 14 Dec 2026
 09:26:30 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <ayAYwfckVFsvoKCT@sirena.org.uk>
In-Reply-To: <ayAYwfckVFsvoKCT@sirena.org.uk>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Mon, 14 Dec 2026 18:26:18 +0100
X-Gm-Features: Aa3M54oFJNP7Xvz39f6IkTCz0mF7nG5GDq_crNvTcMDyOTO7MbwpbO2QNGXKadA
Message-ID: <CANiq72mAH+42h3g04i-YKv3RNhPz0y85DN9rj_vw_YqHOdQ8xA@mail.gmail.com>
Subject: Re: linux-next: manual merge of the drm-tip tree with the rust tree
To: Mark Brown <broonie@kernel.org>
Cc: Danilo Krummrich <dakr@kernel.org>, Dave Airlie <airlied@redhat.com>, 
	DRI <dri-devel@lists.freedesktop.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, 
	Linux Next Mailing List <linux-next@vger.kernel.org>, Miguel Ojeda <ojeda@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 5:26=E2=80=AFPM Mark Brown <broonie@kernel.org> wro=
te:
>
> I fixed it up (see below) and can carry the fix as necessary. This

Looks good, thanks!

Cheers,
Miguel
