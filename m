Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797087838;
	b=ktJdPO56ntzoQ6yYFRHuka6cI2qyLG/oxcxBR8DgvJzFmCvEKzNCicgHSybpdcJZqpGe
	 ockTVemrdrW2fpv9MRgucamm1h95BepqyxtqgIME49VUIm8shpLeeRScJMcPIzUL/KVbB
	 MbyRTM16gJtAbowfPljpKW0MdAtsa7d30EJ3FlLxjGuSvYn9uOEZ+rmJ9wVxjbNin68f3
	 UFI5xK9Snj4KWKxB10nTKYMjGX50z4Gf5B9AcJr4Kwbrm5dt2upk2ygmPYI9S43/dMEff
	 vAPhNyiVDsNadfS0xIGYEYWfwjwdACCYu/+57E7A5vVRYAS3K29RkftFk+38IEAX11g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gDLsMjfWysFhymn+ZDF7ogQ9cLwttKlFLBxDaL18a9U=;
	b=tmnZIWUPKLVeO0LEkyTjTDZE36RvKCf+3RDTR/8qyX2K7a3SsRtO+Xmilg5UfyqjhoAw
	 hd+6tnxl/kN2sxEchIE/5Fw/aDb5DQKg3/Xp51sBnaJ/y/8A1ahIl4jfmhV2wmZOmCW8l
	 Iu/9En1i2uKHxnEhKxXbyvGoF/GYhhs1MaIOTiChciQfglAGeWXQX3hRmR04zheqSgkEZ
	 H4ouErIRhM1GbzkiH4Oxp9oYpW/JN9JH8r+mIvog8avSRWhioK9EiNTGk6d/nU1lqv+3p
	 FZVv3Sqcl28LaI/r7t2Iz5q/EMRQv6QKhbsu61VvTtVYlQKk58IRJzvbwAKhp97afCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DmcNosJr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43A39606A325
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:03:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43A39606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DmcNosJr
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b4fb5d96b3so20794437b3.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 07:03:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797087837; cv=none;
        d=google.com; s=arc-20260327;
        b=VCASPF8a2YgoStcGgT+qYUnXiGmLc/UzuiXwVJKDMwhuascpytquH9YH6KjUrUljF8
         4DEjYVJMm9Dg1f77KSPouywCQGrCIvQ60XAan6iwwTP6ibojSAXNjJlVAMyZScCwyUD/
         caqLHcdkHzM0aP7B7hmRlEKewfrwxG5bsDilz0Q7Nk8+JlCTfJ0Tk0O+K0ecRraNgRv5
         y69g+dLrGDybvLnUZckAl5L6zfl/cEJ/CywxXdlH65q+KJswBhliuWaiZtlQA5SHRBYc
         y6f+4SBElZeTnWmPlB1U2kvkTUku9VDAoriPJ50EAktG6hFnSa6COkFhk9Jvf0LVaL/2
         Uhbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gDLsMjfWysFhymn+ZDF7ogQ9cLwttKlFLBxDaL18a9U=;
        fh=G1/HwYf9cW/Ao2HpeHdajgwOr0LFs5c1pgsNHEeCNzs=;
        b=SQ269KTPdD1uppxhd/J8PQqbVb21ZMXWmI5E6X7M/g1Vd94JK3+R8BiLZJX4nBDuuI
         Kd2lZ5I57Lxp/5QrvDPejMmCkEulgC6aizSEf8ooWfUZJjQRB/rYBbVfa1G5VezsiNWF
         A3z2vasBoQ/JLRYXhsMTx8I2X/48EOiY4R6OB15+hV3zXVYOwM9AkG70Z1wUDaxlEvzd
         Tytd8zxt5IuYlsL0Ldyi4dtFtzHAqPny+bV6IUIjxQ64cVAGww8G8oIPB/YA66gQ4MGR
         hpT4zdqZ0eNWKowqg4y47fjKMMnUoy7taTGtrP0kW1W+uAaYwqHIw0C5iYKIcDbXTPX5
         Jn7w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797087837; x=1797692637; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gDLsMjfWysFhymn+ZDF7ogQ9cLwttKlFLBxDaL18a9U=;
        b=DmcNosJrTx24jwGQr8mvFFM1vQcW3DYIWQCaE6yDavBKb7yWYA7b2ke2dxmowyuM3P
         bhx+9HfkEnajc/3SubnE5/pLtDiCuVJoH+j8R9ZS2b3k/bspjig88T+LJxkwTmFXQdt/
         rky/8v0cnd0EkGJfuhwOhaZXrl4w5d5VJ9VWKCIGujDpirIcepCRG0wbTiv5zHuxPFic
         HKnaDETo4oDArsj6hQQUde4yGocuvpftSwtBWZ4k9j5SZQr1/apJWg7lee2ux8ZV3dy2
         ZWzfN9b148yYCA7SKJweZMCVVDtUuaskj1IPtoW80N7dOLQG4MhuJrg68aVE1n8LImG/
         kfCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797087837; x=1797692637;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gDLsMjfWysFhymn+ZDF7ogQ9cLwttKlFLBxDaL18a9U=;
        b=v/Q+NftSauFjj/BRtztIWaKwdkUIzr8G8QWuevui5XedwJDPICfBAD3fE+08h1V8R0
         +AHgwgxmzD1vdUjjKauxclsUXw/6vpfT/8QVqO258ss4+fp+zq9ouedk6PG0bg7G/JIK
         4ZWNJvS5Ua1T4MYYLhGA9iW+WOaKYvleh4avISkZxjPZT1BJw4HfRaHyrQR9kHy3XOV0
         CIDh614g4YK//QPqZsjrYYblloUZ9P/ARih2nLAlwPMGm4wJ3/SFkYU+7qJL+nmPM8wB
         ucFehfTSv0DFy0CT8MCMUxlvWRpt5B8UTHXRIXjdCCmi0MmkYqF6GoqCTfJspLTXvNTy
         p1FA==
X-Forwarded-Encrypted: i=1; AL+hErERxn8DzYowum+7JpZNY4WxBi8JnWl+AHYorA7x5/XAlZeG+r1AtwHko+w32V7AkesiFKXnkkbvG++GZiQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIfy2FbQa1uEPss3jaK1QeiV32cdeIxdApMjv+K+fQF9qzzVwZ
	zgbQxTpoPAAO4mi5aWNRL18XedpN4HR8+gd1zFct6UbdKnffCqVCPX8TdFM6rKhfQLM74fyWs7t
	pocrYEht2XLNyuIj3C7enafRHRvUQNSA=
X-Gm-Gg: AZFdTZeQMU4YNucvM1stXwMXoDsrI2hXbYiTj/sbXzvUTHNhTI+JwxveAEQ1/REj0yN
	AIaRrjoAWmYNsuIZA+9L6CYH7LbCCa1PwuiA5MwyCs//TQYyV69ayTtniLDGzkYBRkQlIiDGNfM
	sFx3FRw/bPENHrgJ04XVluuL9agHDzJocuOSROI+UCZnh/nf2H/rdlrYdoOHI9n+y/P2LAMmNwE
	xWjRv4LfFNkaxZ/fVM0OH2AKiQGUIzIahjViB9K5EybO9X0zl3jjGFV0TmJqCIADsWC5GufKSZw
	7sUNOA9zoriKmofgOC9PMAsaOgVLDGRhD1+xwJx1yW6NSr9PVEV2ywWGnk/2dmZdSenGwHgTlBC
	qhoVUuVoWAoEU/aVVCVnLDvNVLD8aIIdhBZZplqlzD2SQCi8F+eD351tHaq9ABc0CPyy3
X-Received: by 2002:a05:690c:397:b0:87e:645c:182b with SMTP id
 00721157ae682-8b76fd6afb6mr7432777b3.26.1797087837246; Sat, 12 Dec 2026
 07:03:57 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-max17135-v2-0-83c7d4e04dba@gmail.com>
 <20261209-max17135-v2-1-83c7d4e04dba@gmail.com> <179685379813.65207.1340494861916028450.b4-review@b4>
In-Reply-To: <179685379813.65207.1340494861916028450.b4-review@b4>
From: Michiel van Beers <michielvanbeers@gmail.com>
Date: Sat, 12 Dec 2026 16:03:45 +0100
X-Gm-Features: Aa3M54pglJBo3MosaPJLJhKw3gZ_YWPERcUIOWCjr9w2t82YmrCkJuP1qxYCv_A
Message-ID: <CALcvxfEHg6LO6CHNg5An0tVAuPY8bkbkc0e7k-KwvaPfQVDy=A@mail.gmail.com>
Subject: Re: [PATCH v2 1/3] regulator: dt-bindings: Add Maxim MAX17135
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, 
	Andreas Kemnade <andreas@kemnade.info>, Pablo Mazzini <pmazzini@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 11:03=E2=80=AFPM Mark Brown <broonie@kernel.org> wro=
te:

> The datasheet shows two pins, IN and INN:
> [...]
> which don't appear tied together.

Good point. v3 will keep vin-supply for IN and add vinn-supply for INN,
both required.

Warm regards,

Michiel
