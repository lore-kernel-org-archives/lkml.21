Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796150642;
	b=gixN0IclxfZmfmvjkRMcqOkzeoWHi9jTSlV2K3Tz1Ag11A5ZCgZSSbOR56UkYML56/jD
	 WTwn40xDybE7551LsCbbCqOH8/sFLH0iw375cLjMZIlutlbzMFIWwapD9uHJeQ2yIm1kw
	 gYqZe68aXh126PYuvgcHcaY3BNya337mzRrtSZcAWaZ4J3bj5mzW6WpPk7UdgPOdfYDCV
	 gvNAwpzlIhBrm0gZBZbtqf8vxi3zL1Mex6vVW9UQg5KZUh6xbhJHyIykOT2+sF9N/Bk4h
	 7OT9ChG8lDkYZJ3P3ymmRMsJVh8lpASOH/fiGWNKSQCBMSsqUATv+gXOXF1OWrI+/QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150642;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rX8c1IeMeuPyzv+srd/O1twGjHsLr6j2ySNvMFQJHqI=;
	b=Z/D+coJU3fdF/OXYtK6il8rnxThTO56gV0UR+Pt3jikQVTDIQJrsz5GnpkqLyrOVjjpZ
	 5jnHgC9segTfORCTU+/CEmtK46q5zd1+fE/VDxjx3Qo6CEXrhJyVolWlESkoRUHhZ+VUs
	 Bicic8FopEidY4hvow8CGlGYk682uVn5wpqFkNoY2YE1LjhOEiV1Zs/W2MXcXLDvDO3up
	 o9zi58VARkl8Ku0sPxhTeHp9KX9UYUZBjWAOHvAztH7QuprtnnR7PiUG/J3IJz3ShVqvf
	 Bp672r8fOIlyCK9wxAjUqe1IFxkhNwZEoHWQqVrZe1EZ/yJLSaPe3SGlKElyRF5FjBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ty31Moqa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B43B606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 18:44:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ty31Moqa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B0331F008A0
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 18:44:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796150642;
	bh=rX8c1IeMeuPyzv+srd/O1twGjHsLr6j2ySNvMFQJHqI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Ty31Moqaws0julo2V9ec9H4qRCee7Su0SJ2GWnVupL6qQb466H5sskFmBv7Yw374o
	 VZI8HsIed42Jb5U/QF1kgnjXvmxKbksq9eIdDQtm7PEmTfhZdu6p+5M8o520FDqg+3
	 7UwBFS6FThxEXB6HNfc3cJNXNqwAQqsWIQXmKmW/g+VC0IAy1LBY3lFMHV2xB0+4en
	 lNVHBymfNV4gDjYwO1k2WvTJ8OxMxdXzCuGolyXEF6FYNhk6Mi+hRBD7vtmq1wPGfz
	 /NsTaqxxdO9z9+XRN8tRrtaO4D+5Q7xYU720rKsK6SD1n+rxwNkO1ifj4DjFU24aUC
	 4e7zW9f/OsibA==
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3acd239776cso106330081fa.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 10:44:02 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH3y8z7S442lRo9YmcOxvn1u8EAE+owV6jdMpeWhan6XNl2EKJOTVY4SzrF6riRtSOYPWSt7hDHXcDLW1M=@vger.kernel.org
X-Gm-Message-State: APuU4Z+b9c7TaBuE/jPXZacRnSoShuunmeMJM0AU0gp1IZtor1bsw6bR
	+cAXQ3HZRUHbG0/l/YPsEv0seKm19kmZ8Wr1Uycy4Isi7UAOdILfuWCmXjWFWL5iixDRjf/5U3q
	Bph7LxRZjPEWf8xu72qzx5jGh3sx0ZHM=
X-Received: by 2002:a05:6512:6d2:b0:5c1:57c4:a756 with SMTP id
 2adb3069b0e04-5c1bc67ecfcmr11061633e87.9.1796150641117; Tue, 01 Dec 2026
 10:44:01 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261116-ux500-timer-twd-binding-v1-1-58099a54a440@kernel.org>
 <CAD++jLma2AZstGAAmCHRFouwC7fNQB5d3=LTjx42fSQBKsHDOQ@mail.gmail.com> <bb32fe8f-0fa1-464e-9818-b71799a4db90@oss.qualcomm.com>
In-Reply-To: <bb32fe8f-0fa1-464e-9818-b71799a4db90@oss.qualcomm.com>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 19:43:47 +0100
X-Gmail-Original-Message-ID: <CAD++jLkjvQ8pAEnXBpPoYLBhvx2LuAkJDt_MfbLoeSRTwee+rw@mail.gmail.com>
X-Gm-Features: Aa3M54qiZrSd8AgZjim5o_x8-l9WogBEUnUcA64KqBn6alunoc1lzqCSKBnERr4
Message-ID: <CAD++jLkjvQ8pAEnXBpPoYLBhvx2LuAkJDt_MfbLoeSRTwee+rw@mail.gmail.com>
Subject: Re: [PATCH] dt-bindings: timer: arm,twd-timer: Allow power domains
To: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Cc: Rob Herring <robh@kernel.org>, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>, linux-pm@vger.kernel.org, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 12:33=E2=80=AFPM Daniel Lezcano
<daniel.lezcano@oss.qualcomm.com> wrote:

> I can pick it

Thanks Daniel, much appreciated!

Yours,
Linus Walleij
