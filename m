Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796297049;
	b=pfxwku2IE5S24+o4mwPH4KtLkLR2S2h9IA1CDnZfYEVZHUiX/K3nA2E1N4ZTaFgFVXP+
	 FD2PTdan1qE4qxFbhot2zqQAL2PZNHsKPSyWM7Rfh1TvugNsHN9ZBLUUNcmK6V47FQDA5
	 X8opJdDyMOFehSUfvjNtHW6bb3qI2HeFEtbjOTpSVhHvzjFexlhHpi4l6mqYPYoASQ5Bj
	 18jSFUfm/wTUgEUjaroBLzs1/5Qjk1XVaHleVyacqKLWfSvOdw8RAoyzoVQOYnZU0TFTh
	 8ygnxMuHYRrYPXUtAeV2ozTo3jEuWHy0izn+J17vZ2gZ29Gdmh7l9zI2C3iOIClc/Zg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4eZa6g4EWLe6UVJtsZ7yhZzcov0N7ddwVjKaLZwc3Ko=;
	b=frobH8NuLSB03uFS41DPFOwu2vqz57KU2Guhrl0u/pLB29ki9Dod0cgFtHqnW7l/vDqq
	 grF9Ug0wQW5QLdezzpXnGgNCykavteEYw20SHiykxCPv2lmfQXrChFYMPmVJkgTSFJZUR
	 8K9/O8j5tzu74YBAsOVkFYSUFDPpAPsayHlnJvhElPmTwqc2elMNr8PFnqCs2LqZygr7p
	 FXFtz92gUfGWzxMsIF/cP4ZtXFUZ2wfodtrPiL/ClhLYJbcqnDHv+ztzwq39ETiXS6Xy5
	 7euEtvrK+0t9eUjsaRKPCqkYzMpuqR5qjpEEtFO5xqPhIYrCkCZvRp6EP7aLxuy8faA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uhzsJgLi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CA22606A33B
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 11:24:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CA22606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uhzsJgLi
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c154a41f8aso1224088e87.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 03:24:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796297047; cv=none;
        d=google.com; s=arc-20260327;
        b=lDD7Weq2hEaNTtyYQhf2vk2GR0Vbm1vnVHRoTkHnbijm9a6Y2vjfqR0zBR+rgImQaA
         C3j7NaiOXESTaGBgsu5S9fh21wH6Vox/+Ywnj8ZplWcaAjCjIHt+nxvywvlEfYYtvB/b
         zb6acjzV6Hjc1Pr5Dx02k95Kwx5wffcmB2WsPB2lK78KfHBqYBJChFYjulhMDscXdx15
         wLLZF/rOMo9YTaVmBSTsxuHBT8vNKXENca1x2z+DBDRspQdStwneQJjXp/f+aH3ch7m5
         TsMy73tEZh1VZFD3LWujzSYIQvu7DIQyawKCxUUsWVsCtId3LXkseiV7MVrKo2FlksuY
         LEdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4eZa6g4EWLe6UVJtsZ7yhZzcov0N7ddwVjKaLZwc3Ko=;
        fh=hxk93mbQEVwKynyNEjOR86qZTH99vMgeEO0MxNkguSA=;
        b=qvYQcX7x3JBGaNZN/U+xG3qyz+LB0ZkS2SrbniC+NNd70E6hZ2y3ch26aZiDjS4nW8
         T4BTxNjcAA84QpVJjlM/5oPDjiWWDOe1pD79+/x+bg5gE4Q6/fWooEGrrUFmQwK/ONtP
         nhpL6I5bYK2Fg4pXirATwT6l/nXRgAvHVep1COL6EkRSCpJ6XwEwaPk7zEr0BwRarhkU
         Fi6xQHhWvDVOXgcLKlR0mDp6JCiMmE4PFwT7hzTvw8X3rTOUyq30Ez7LwC/7SxAEY//l
         oWbQF+Hr0rdRObMgBhuU9i0dwQC5MGuIi/r5p2UjinW5YCpz/Om+vxCekEjGf59uHt9T
         IgPQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796297047; x=1796901847; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4eZa6g4EWLe6UVJtsZ7yhZzcov0N7ddwVjKaLZwc3Ko=;
        b=uhzsJgLiUOX8pzrRxYTVuNlhb0MkH+kDHdvWJ4SQzcY20Xf5V6v6TUsp+9El0Byx6M
         3oK0VTxcAh+pM7Ihfnh5fxv29AfHkUNnLF9z8klhIZp7wlEzWS+NLjJw7bLj4DKp3vRK
         cn+0ZCswsfI4dFq41XgPtoC2IDsuRl7yGgRHrLgGiWNVoYCAE4ifpyGIRIoMSR2ZVk1N
         GNwDRoUTjopitqndpsbJ01d5cAaolQ27qN/1XjXtfEYPRU51GhligKLkQLXrRx9BfRG5
         NQTuXJtQyE0gBpd4ezB6M/RCDFJRdWYHqLvOb9mUeOZueAOVphgX+BTuLzvefSBGuHkd
         V13g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796297047; x=1796901847;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4eZa6g4EWLe6UVJtsZ7yhZzcov0N7ddwVjKaLZwc3Ko=;
        b=YYzp4EEgGOCuCv681S+7XVtUzGkn78Ayp7NarnG2AENYMXBfTtBwlsgluNrBfttXsT
         cnCO42i9ftn3RX51uSYzrAym0oDRwaMClQFjPIlvhevdDvY/rSN4/GFdfLjiAAgJaItK
         +gdTg/7R9Y4gJ2TMkJYiNJuaiU0sKgoyCi05q2fWORkzTml73banKk4f8kU/9mXEkeIY
         1zzS4Dv+NNyP+qSa0Wf0zC4oSplJE0bDXPRuBwzOVJ4ZYRv4KTiB2us/KQ8NzbBvGIMV
         3P6TXuQJ541YMTMaElOFoJQLjDcMaXuSMi9nocCniRcnSCFWJm2odawwNTUZZa8idIsq
         JGvg==
X-Forwarded-Encrypted: i=1; AL+hErHZkYcyNooFb/pz5lUA1ulbwSXtfWpuVfht9OUHZtkgiHg9d9KLxbE2L52JgTm7dyb28ono2QtJCT6+4r8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+jVXGt7U2k/AsHAgKfA/nOJiuICdsZcx/5lKS8FKqej1YaJjFn
	5I0we+moSj8zRS07T6Tl/eEc7GR9AbIhqWk9BPXF+0ESrVzBuqcyJVRSslf/bJ7n/BDgL9RjMn/
	b2utpMo3vJAy7sS/IHMVfk7XCx705/wk=
X-Gm-Gg: AZFdTZe5YVhnAAX1otTn2If1yma4EmRviC3RVp1cRgm1AaXvj8g0GmWTRnBpGv12Cxk
	T9KocZIGLGYy2RVwIYdB/1rXNr0eJ9X06fOHugRR/bOvCrgW8MQbLL0KeHrDFZp+teqU9n9S5+X
	QYvJYMswSPK4Rmms4z+hWdizWiJmMo1NfB/jfxLr7fb9+ANJh+my9dVgs1bSEbLBGia5PCTNbsm
	1RX15u2zmLC/Ar1yXlRb+gl62mvmNj5e0UfExYZnyaj8t/tFMrP+rsed+OQcTQWXH2JMe8oQP8H
	KD+CfYEicJNxpYIKVIVB11yQRb/hR7Kqu5725kYrLX6wKaLRng5XxpqYUWnbAdKdTbYRolvM6bA
	7RBi/AK06ONkAo7kruGDGxATOiB6LRemn2J9SPsg2UEQPsLC4w7DksAGgMOI0HbBZB8WdNq/Rym
	fswDfYTcknAKYfecgdtZ1uOaVCjzLTEf0+1+zZkwHe90NBhYgHYzPL7e8lq5OgVLaW/2R4jOq4Z
	nrER4Pk0o01FabkO5VCFQ+JhW34T8qpS5aenTA+3M1OK180G40oHBx8VUI9UxcRwOhQjcqd2w==
X-Received: by 2002:a05:6512:250c:b0:5bf:d00a:b6c0 with SMTP id
 2adb3069b0e04-5c37b1af107mr703602e87.3.1796297047114; Thu, 03 Dec 2026
 03:24:07 -0800 (PST)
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
In-Reply-To: <axFJKXaMzzkLcdXv@ashevche-desk.local>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 3 Dec 2026 12:23:55 +0100
X-Gm-Features: Aa3M54qvXiut7KmvrQmEoFXbX0IADGcWzS4EEiBUqOTbXw523i83RP9xQ8i9-jU
Message-ID: <CANiq72kgrHE1v62+Oh7=Eja67+sbpTnT83zQPey6x5UY5xmS5Q@mail.gmail.com>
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

On Thu, Dec 3, 2026 at 11:49=E2=80=AFAM Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
>
> Drop unreferred Link tag(s), if it's for Suggested-by, no need, it's impl=
ied
> that it was Suggested. Moreover, since the mentioned person is in Cc list
> they have to give a tag to confirm that.

I guess it is for the Suggested-by, which means the tags should be
swapped, but having the Link for the Suggested-by is fine and we
routinely do that. It is good to know where the suggestion came from
and to understand if it matches what was actually suggested. And, in
this one in particular, Danilo wrote some nice context and code there.

Also, Suggested-by is allowed to be added without the person giving it
explicitly (but, of course, one needs to be careful to get it right).

Cheers,
Miguel
