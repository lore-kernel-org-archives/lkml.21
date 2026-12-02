Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796221836;
	b=mRHB9B3cq6BwiiJxdgTVm1arIfh3kTTh7Hhp67SNlaRTHYI/wc8MuNhD29v/adab0WhC
	 Oqv1LqSUObBhXv4vftBV4TsaOuNS8OvEbcYauB39coFMBH6GzZuInE08kaUK96VQqTvMx
	 gZpwE9s+TqYVLxYGzbEBRp81R4ehiW47ufPkd7WrgK71Vu+Lk0SB+TgBqJLF8YkxqGdOG
	 uUKlQ/nkQKMBsNOcuUzMyIW+inXVeUp8/ms9qGEzT4Ggdt8L92I7Jk+atCeqZPePSONw9
	 NXFoLkN3dLCiU5Kehh7ntgB1p0WNmFm3y0hWos4llZhHUUR8uyXyqcZ7bFOJwBtUodw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ik7odVnxbvowzykcSzjhZZf8FoiC/fsvDa76Zkyv9fg=;
	b=Foku6ZE+ASwKe0R7b+YB2EMCtTr89msm08JCRobSyXv3MYV+D4XxHFOANdO+8t3oV06J
	 HFO9uIGS8m7YtDh/un7pImRClSRVz4GqTWR8evzvf07exbw6nS/JUHwbdR/tkLws9IGU2
	 TRMW72a+4qhATYonger4COuPlefooGT+myWiMa2N/3TYUC507jvGuZ0+Rgujr5+vDJ5Pi
	 KfRMeJoZN8umpG2+OCUI1e5lNDnlmrWqh8SuAc4EddvD85qHKOlciLa9eJ3wFgQSILxH9
	 Kw0CivgxNA14cUaSZImromqVVsX0fj4vQdZ+wJuZM0w2GIXKXJEWazLU96OQLZlXRDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J1fpv+Dn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FA68606A335
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 14:30:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FA68606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J1fpv+Dn
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b51871c5c4so89971927b3.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 06:30:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796221835; cv=none;
        d=google.com; s=arc-20260327;
        b=NyJgsRT1p5y+jqCjn43AWxhMQtjAuFnwubOgmhrfCNtmOS9rhBy4bEo71Gk6KOYxxH
         3z59BuL6SH2VhsoMpfqBERCNAVpMWIXotUDlSxzAVU9w7vbX0WXStv+TSmHQDbQM8r1p
         /Ilv/ljUsGlsUVdBBGM/1lWJfUmQe/zAjyKbGlchdsLuOaTLL+QTYrQZPbWKns6lU6dk
         jPPz19AksVM8/Wx7lYvPVizKLNck1eavyz42Ok2SQFIf+ccKL7fmQjFIXhD1dkEcP1et
         agV1IHdlvzQ6KX7GbBf7sfqyHwMjFA12pOXWg7WxHk92PwXkXsKQcBeenFiVTt9rwp/U
         hDRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ik7odVnxbvowzykcSzjhZZf8FoiC/fsvDa76Zkyv9fg=;
        fh=IxgZEEkr7WlWAwFIyZ8w9NsUqrGA+9NFIyRJFQUJbAU=;
        b=NH9axwzO1pjz00YmMmLje2J53hPYZVBysu2qSZ34WSO4MHvO5utjZQzvig/GTu7R9u
         EyrZeJmrVl/KB9h3JaphgnGTFJWwX1HD0NMAulb3JATX3i8e8uuCxZ0nWeJLatfuILut
         Y3Q+1oGuCZJnsHiwyQTbggeUN9XEEq/wKta/uQ1k61QkzuZ3N5QwdVQN7jzJLeBLKdqM
         0/VAjy3SoHRXGGL9+8EkWK1OQUA321pYfCZu0NEHrD8zm0g9OGy/oO3BhTm/qvHBnFHa
         wq+mw5jEwA130Q/rmYkrG660T0LL7DSABq2sa1tVyY0olqUt/4x+hjYGBd7h8nPBRdQ7
         wVxQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796221835; x=1796826635; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ik7odVnxbvowzykcSzjhZZf8FoiC/fsvDa76Zkyv9fg=;
        b=J1fpv+Dnf8p63lqAgQIQz+xk7QaQm24ikQ9laP39tFOMy7wvsx2X1rj72HO7KLbhfA
         HMTNXPq2Dsl8Gva7Aqr42r+X+gl894J2H6ZZA/PjQImyAlxW3H9a5ZIoOYlmUQnVN5GI
         xOjpmbF+DY7+sM94sjpfeoSmnm7p3voAv/9iyYY9bUB9RkLhpHvVQzRtToObx5N+HrDA
         nCxDjSYx9TgeHFlYjOt1jppI1ksAomJng/bylSWs9Uvng4WR++SkH/S5ii4qhmCFRHP5
         aRqDz2X0scmi7bOBlpBRHqxCp5s9PuW0tbY6k10XH6bTBH4DXkeebieK5HkNbRriEvYG
         cVyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796221835; x=1796826635;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ik7odVnxbvowzykcSzjhZZf8FoiC/fsvDa76Zkyv9fg=;
        b=2VB7telcNcp4j61a+LWoBd1Hjx2BeudsY+5+z2gHumaIXk/Zn2cA6fwqsDu4wwaQc4
         bmGTKh6vVgaOrGHgw9aCnd5Z5R/bLh+fdwikmj2zlULUijf7qh1JlmN7I9mc3+pPDc+K
         Oaa/QXdDRWtojkW5Gv/y4wLU/6G44ClHxO4lo7S35zAxT2eZLqBqYh3CR+CBjoec4qpT
         HktJaaarWz9aeYjyps9rd0Gl+Ud7RipjsRv7a+saghGcrfOjUYxUC6Fiz6YtqHeLOKts
         udX/lFJ7/N2wuLYAJNPRrKhABPjwM1UybCFC/GyKPpztsIsvd0yPUIxf0SFgYOpLE7Fg
         txvg==
X-Forwarded-Encrypted: i=1; AL+hErHF9kp8Maypp1dOdu3CutfXhCHKHdocRmEPha/h5sL9dmwr8JMxVtMekEGRmrxN7LG5Rd1hKFxaqyasqk8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9+cl40Kj/tiui9QOvve1zEc0S74UuO5+IvuzQS7pdq3mJvOrOR
	e3uAykp8dM8vj1eqYI07SGWQsRD+AVpfYJsAWZ0utZRdqxl9xAOgMVbTUXHVBoeY02L1MNmBXJI
	jyeTCCmNPGoM8w5X3t8yoaPiZF0Y4X1U=
X-Gm-Gg: AZFdTZclLiJQcwTsZJvGGjZp9Hylurp50lioDes0UBqr/i65nNqfWw5PQXsCD8MQF3f
	Py6pq3MEtpzx7TT9D51WhVblaIQcgjwRdINcQwEbtwddqO+2pb1NeI/OMhB+rDaGOuXmdBhWBK/
	OPcsNu5270zxg4gS67dl0HH74OjQEq7X33qd++Lhxm7cTjbPRXDnjlw7EEokaMjO4UZ/VqKE12H
	Igve7lTblYhWbZssan54756yErjp7V7Ni+iWUkXL9owc5aBhLLPvMqnhdeN36t/3J6dbT2E+A9j
	b7Dh6yTy4Fk8T9FVfnzzEP1y2cl+s96jNa847Mf1WNjw596mUa3qydxzDpdG3UImJyp2HVHBYIo
	n8u+fMvMyRFQ1fHbEbJ9u6sRUI0MOD6xvTUxr/qk=
X-Received: by 2002:a05:690c:f16:b0:8b0:a01e:2ce2 with SMTP id
 00721157ae682-8b518ec3105mr168389917b3.15.1796221835276; Wed, 02 Dec 2026
 06:30:35 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net> <20261129-thames-v4-8-003b1e3365bf@tomeuvizoso.net>
In-Reply-To: <20261129-thames-v4-8-003b1e3365bf@tomeuvizoso.net>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Wed, 2 Dec 2026 23:30:23 +0900
X-Gm-Features: Aa3M54q4BeEZvjWvSPE9yEbjNHP0kNFQ_mcRgxaAYV9r1pD-6MABm-BzD4Iqhc0
Message-ID: <CAKbEznuB_nMQPvFM3surM8+0gaJGYypW6BNrmfqWc--piG9Kug@mail.gmail.com>
Subject: Re: [PATCH v4 08/14] accel/thames: Add IOCTLs for job creation and submission
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Cc: Nishanth Menon <nm@ti.com>, "Andrew F. Davis" <afd@ti.com>, Randolph Sapp <rs@ti.com>, 
	Jonathan Humphreys <j-humphreys@ti.com>, Andrei Aldea <a-aldea@ti.com>, Chirag Shilwant <c-shilwant@ti.com>, 
	Vignesh Raghavendra <vigneshr@ti.com>, Beleswar Padhi <b-padhi@ti.com>, Tero Kristo <kristo@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Oded Gabbay <ogabbay@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Sumit Semwal <sumit.semwal@linaro.org>, =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Robert Nelson <robertcnelson@gmail.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	Jani Nikula <jani.nikula@linux.intel.com>, Tvrtko Ursulin <tursulin@ursulin.net>, 
	Markus Elfring <Markus.Elfring@web.de>, Bjorn Andersson <andersson@kernel.org>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, Suman Anna <s-anna@ti.com>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Philipp Stanner <phasta@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	linux-doc@vger.kernel.org, linux-media@vger.kernel.org, 
	linaro-mm-sig@lists.linaro.org, linux-remoteproc@vger.kernel.org, 
	linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Tomeu,

On Sun, Nov 29, 2026 at 8:37=E2=80=AFPM Tomeu Vizoso <tomeu@tomeuvizoso.net=
> wrote:

> +/**
> + * struct drm_thames_job_submit - Arguments passed to DRM_IOCTL_THAMES_J=
OB_SUBMIT
> + *
> + * A submission is an ordered array of Jobs, so a sequence of Dispatches=
 is
> + * one call.  The Jobs a client submits run in the order it submits them=
,
> + * across calls, and a Job submitted again while an earlier submission o=
f
> + * it is in flight runs after that one.  Jobs of different clients have =
no
> + * order between them.

IIUC, as all jobs of a client run in submission order, even across
calls, its independent jobs can't run concurrently on the two C7x cores
of the J722S: each one still waits for the job submitted before it. Is
this intended?

I sent a patch for rocket that runs such jobs in parallel. It takes the
dependencies from the BOs each job reads and writes, and runs the
independent branches of models such as inception on different cores:

    https://lore.kernel.org/dri-devel/20261202100555.3122236-1-gye976@gmail=
.com/

If it isn't intended, how about giving each job a list of syncs to wait
on (like panthor's queue submit), and ordering the jobs by those
dependencies instead of by submission order?

--=20
Thanks,
Gyeyoung
