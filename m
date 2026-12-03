Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796308377;
	b=h/6oZHAr00PdSC6Yvt/1QvtWwZ3S+rtiPXRMz2/0kdqUAaKWuD8Xk2SPmXwEiPAUW6Dt
	 2FEeToXCc0vDO32Z5p+TRi0c5KSW2m00jR+6jeqznE75YTg6zm0HEf8KTyr2aYZP06+xx
	 2HzV8QPZKWKICATlIE7cOZ28iSesVrx9EYRsf989r3GmkN8vIpGbyRdXuiPD3O0TkCphw
	 ZJJNmo4xYFpTxSA7H9vrWNH9cbevN3sfEStKQuxs0NBymRMa88cOKPJIVrV4aJJ0d+YhX
	 ttHvCDMNlgNJhyfFTpeBhOeiBawEVPH6Ilb6rM5XkVn0oFRrumjH5qCQA87vGLfMyXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FmRhc6s/+9z54kvuRGx1+gGCFoXNFpaHa4tuqGJ1Zlk=;
	b=GidO83CEHloApeCDs4dbh7YbU0JToOr9ZRxbpq4A8ob81kzVM9LeLL9Q2orFZpG3ZA4i
	 C/1RluepwyWJyJCAPhBxy/D80iOEDLofu092GE9wCJj9M6UhYs7mptA459+X6KVowANKs
	 inPSbTO6BaGDDmdxp/bpTtgqxDlqzd+X13bdPrErmidk+C49pMsEQmBndhQ+wuajM75RL
	 luKD8/MflphW2BCoLEmdDUbEsu8HQp9B50Rfd9CB7eKz1goeC5mUA8KHfW2XOp3jSkJos
	 ffdP+3FEhl0+5mLHmmNHNPnz7b+aNdF0ToHeEDWYoDuMt30F4Qbs8KcICQM9Q0my5qg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cp307wkO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 168E5606A32F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:32:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 168E5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cp307wkO
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c36b5109e5so198512e87.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 06:32:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796308375; cv=none;
        d=google.com; s=arc-20260327;
        b=OjK0ND5JmrQO5RkGy0tJvFUftu2O0tFqoiYhl4YTSjTzczx3LIJg168oEWYGuV9Ns0
         irmqUY+qInGxk3rEZLqC6KFw2de0nl3tITW+vSMUWu0AeyzgGUIGZ97COq3awuYOBi6S
         RWtL8H6lfxFL7bRTZhYukGLcPEZZOtAyKrCyhkzTSgziG6K4HdPuPo0+x/Brh7V8OnfU
         YYTniHoq2Vu7NA/wrT7GHRQt0E7GX9ISKVvyNfqX5mV6dEATmi8oxDPIZ1165pD+LyA8
         TAvJjXJa65lYBpkIeIEGfOD11q5lh0a8JxGRA6ibiEY+e0LkKfLFekFAmfliNDSWKVX2
         R7Tg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FmRhc6s/+9z54kvuRGx1+gGCFoXNFpaHa4tuqGJ1Zlk=;
        fh=tMxVrUtLUsxqHO58nHBFBPBn9r/L90216e1Ds9Huj60=;
        b=j4dosLqLEcoPsv0m5rYUPH+SYV/FkxgCCtaTCv07fW7I2S0rxYEO93+AR4O2k1KTtc
         pMepQVLAU66x1S4y2m7NM0bW4b6pMhN0a9HovgVzi6/bbHmdgqMOkpKNZm3dwHFixWNK
         RZGj1NTomkIdE94zL4FwHoUA5HxzuU7shC2DQZ4xaZoAlUdBWnVe8ugxtjavWrFuDPqJ
         WSCLOWwNUl8EYshSA7zR9SfVU78xAYjJZJl58We4cu8hwLh3duNYncjaqAb7cYEptEI4
         IBlcJVSMmyzITRb87QF7SpXC/c9sTScC7yoB+spEBrMUaryKbuCsWp3Q7Ou5W9uf5eKp
         sE2g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796308375; x=1796913175; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FmRhc6s/+9z54kvuRGx1+gGCFoXNFpaHa4tuqGJ1Zlk=;
        b=cp307wkOrWgOqdkBwpKJcbELSesNa28RyoIBcFgweAURa23MnbJlXE9cY1IPa2RYyC
         6jGJT7r+rLVqUTJ8881Rm1ufgaHP0qICz4px/OpYYZ3ytVweX8JNlJHQGe7PaM7u0w/j
         Fp24lPuqMqMS45ekOgsWhDVqPmntYI1vkviyn5uL8d2VQFzrVzaxhSvSq4P1UxCDIMaY
         ceyODUXVJXYfYc1K49siLYd/A0AkwOyAZ+O7EMeZz/uRVGAVH0kW/d52/A74b9UpgJb4
         5Pq6dq84cuTNYuV2LLx4uo3jHMVpZ8L92wZMnDCfrX2oBPg8X4Zcsin7orHN+GqPHx+d
         Eu9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796308375; x=1796913175;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FmRhc6s/+9z54kvuRGx1+gGCFoXNFpaHa4tuqGJ1Zlk=;
        b=TQp0hhC0p5Dqnj3h36LeJb2O6070D7La48N2aYLgADXJa4aO/Ioga7CZ7mFsdz59iE
         SiGMKLxqQKdk5b6+h+F+cvZ/xVUJisemGk5howa/YcvL57Jg70O9fGqdVgvAOwwX92nu
         69nx+14MZ7dMO836ckhqFgQea3N7fwo4OAD6KyABBJqNdHDV9JN8FwcVy3Iyc1itT3N8
         nqG1C3kip4wz36CF7Ciy4H6t1nYLQ2XgtNArYGfXDxGsCeInQhawDN37l7SeVpaQmFtG
         f91Glt9iDmWzP86N6EBcTV8zGyfr2du5t3yTGtoOlabWfJeMbq3jQKW+V+DzHSCB/WKZ
         dhlA==
X-Forwarded-Encrypted: i=1; AL+hErHCVCZgZw8SlgTcjHV5NnD5WtWxKUPnjk4+1VXqUgvxlJMa42jy3v+TxkfGrkyx7swzLE2IlNbFwT7eNlY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9NWSbybnhytR/Mc3hRam+hY9Ua6gsqjK1p8gogQhj8BTSxkBM7
	5ayI3OxflcOKBtWzor/eTPeKWX09NqDb8Ogs3tbHKzhhTdZD9F6BNreMOkFpLixQSxagj6sP2CG
	eJYB30jqLYeQ7KTd7V3gr/9Uv8wSIms8=
X-Gm-Gg: AZFdTZftyPZhmKkw+fpPxHLnbUGRTVk+BBb6o1fEwdKEqKiNtc629na1sX5XcbwosaI
	+ZdXqg37fpDxx3bKqtC/NptVWPt+bMUCGCmm7pRl67C7aNpwm47YbDQqW5Y2FxBIVexTlT81NIc
	iEpJ5m6oXT1TJk91KK0QWESf8Bui/CcLvnmO4jtkbJusM2o//sYsxi28/M9a5brQyeZxa2ZDafa
	hsqoMuJIvvQwFd8JtwlhrZ+K8mLqqkqx09mNWW4sJ0qSRzGbKPAc3Df60x0BU6uNh8JExKQt1yL
	vPBOVODFT8+XxLQTV00panOAlneoWISTklREjIz28c6G9hjexQVn+36nRXoiZTq1seeWxkq+7Kp
	dS6a5u5323qXXkgM6qsp7gypvyCY1ll9uNLocX+h/hVoYHu926tN52i9t3NH0z1CLxBAWET5FJl
	AR+BemSKKh8XivMDzi+VoHjCuUagrQoSRGNgEB+AB2pbouEyzEcNcsh9StMXb7FrPOPLG+VYcSs
	VMD6gLHfM/40ARC/HB5LkXTK5baNHPiTWFsfbRtg4l/Ku+yYhOyN4Rd/6PFc9B/iiWwT2Yd
X-Received: by 2002:a05:6512:3e0e:b0:5c1:5703:46ed with SMTP id
 2adb3069b0e04-5c37b2cdca0mr680891e87.6.1796308373971; Thu, 03 Dec 2026
 06:32:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-b4-r000-switch-v1-0-b1463ec6dae2@nvidia.com>
 <20261203-b4-r000-switch-v1-3-b1463ec6dae2@nvidia.com> <axF2hLqWs-uJhuDb@houat>
In-Reply-To: <axF2hLqWs-uJhuDb@houat>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 3 Dec 2026 15:32:42 +0100
X-Gm-Features: Aa3M54pL8v8CjYEAmB5Y5xDEnUD4pbJZ35eYZfHQpIC6gdrtTb_jxcsN4thwm-M
Message-ID: <CANiq72kOPv-e7JBEg1=LSBzNu6vseofsbeRnLtsojCE5uws92g@mail.gmail.com>
Subject: Re: [PATCH 03/15] gpu: nova-core: gsp: populate VF information in GSP_INIT
To: Maxime Ripard <mripard@kernel.org>
Cc: Alexandre Courbot <acourbot@nvidia.com>, Danilo Krummrich <dakr@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Thomas Zimmermann <tzimmermann@suse.de>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, John Hubbard <jhubbard@nvidia.com>, 
	Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
	Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, Alok Kumar <alkumar@nvidia.com>, 
	nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
	rust-for-linux@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 3:03=E2=80=AFPM Maxime Ripard <mripard@kernel.org> w=
rote:
>
> It looks like you have a spurious comment here?

It is a workaround to get `rustfmt` to do what we want, which avoids
merge conflicts; please see:

  https://docs.kernel.org/rust/coding-guidelines.html#imports

(We are trying to get that feature stabilized in `rustfmt`; we may get
it for the next Debian Stable; otherwise, the next one)

I hope that helps!

Cheers,
Miguel
