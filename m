Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797358216;
	b=Oq/6plShhnVaZKhmYXdCypupNf2qhpKkYA+7/fQ3lZh2cv2o2u9/PPxYGNGDuTJrCdwW
	 swwuvhiVBd8b+DUaaSe2Cmto5+NlMde6WbPvH/wWuM1o+OagVX8lyjY3+zgc+5EyZK5tQ
	 /aV8KGNBWjfsNIE9T0CCW1RY5YZswdVQjfceLAHBYSSIZHcN2kw63+ZKMEPzSgEY30Ahm
	 sZsU1QcmeVksCY/l6O4k9s/AvmjmIyjBxvm66lpp9kxDbOPHtMv7QIs8eEbsBhZ623uwo
	 9gD+cxUaCXimRODrQyDGly+pKNQABl9flkCCfvSDXHLkAwKIWZBXaBNITBBHVRqNm3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QPYB6z0PRn87296GUwGvXTeeBsaDtu8TUEIk3OwO8ds=;
	b=hHDpZpXLjICENcbHy8Rdr7cLlyCcJ9kto4XttkZrHhcQCU1XrlDW9zG8/3vfJiOJAxr8
	 PuASMnkRhWUSIV78sEGyP8q/qhWlasvziNSuoSy6FB3kAhVG25ivS5KSAfpoS6PIaz7Yh
	 PyuS5knRB2WDyHy4BSQtOMm1glHHOrA99760uCJPrYLeShoXnOTmvaI4/IqCzjcPFPSnH
	 jHWMmprgDt2XubsD+Cc1ymI4dzUkSzFNKfSqkAVib9uHtMhvpPTwBm17WHkNP6t8VlFji
	 t4PVNqkwIvpAXRRo8uqO3yW+pCGBBjV+EY/uNco1JdAOVX51W5F5cbrsqtkY4osMTAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T1ab3X7k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E71C606A324
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:10:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E71C606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T1ab3X7k
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-94b098d8ce5so57721185a.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:10:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797358215; cv=none;
        d=google.com; s=arc-20260327;
        b=hlASsegvvEUMe9zxHaOu2ebx7VQn9+mCxlW05Dqbtj6LskXLFfYKWuW+dUHz+iniJE
         wNmUaeZNuWsK97gaMLuW2c1Hk2CVIhacHJ3tEA/G4xyy+xbkuFId3+levSA+7X2hzZUw
         fkYeNFG3rhhT+hURW+QImy0/aAgT+oPlJE5uQiVX2buaxocORIWV3BKll7lpNkJ6B2J3
         wX8bJ6USyTA05Um8RUKlpf790LPZBmJO540W8iKIUe8fn340sktuKDIYMcllusj7cEnR
         FFzXVt9a8p8B/n2q2R8qm88tqTjsCnr/OvMC/08JWTuqHDtjHw5YcnhuUbzm3VSeBNB2
         8b3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QPYB6z0PRn87296GUwGvXTeeBsaDtu8TUEIk3OwO8ds=;
        fh=D4tiEv0NZIe+6OLn1POXvUb0/txSC93prs1KVn5Nl8Y=;
        b=WAWqBrV+WIxH24xuj1Lf49ZcEp3/RiPCn94l347bGnp/8y+VHMwzLgsqysyheNFAVX
         YKEnRGrQHJJFGMAdUQsBkqJAe1sHCWNboEJ1cEYKGpz26xshzl9Dv1/yfen8anhlS+hi
         akOGOg04keyQEWa6PGj3tQLTRICKrV109tzIChVVFw/dfl/68p2dsdh5QpyOtMRPyYWx
         +dVs+W+rVo+tDlghH/nvp0Qs9CYh8dNIY+K2K89Nx6taiHggmIE0UmkpV1/Hty6jKCA4
         UEmS0aduZQuadCy2L1SMV+ugK7vzAUTDupQhh155LH3tqREIhx+tAF8+Nnt2/R387gjC
         tN+A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797358215; x=1797963015; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QPYB6z0PRn87296GUwGvXTeeBsaDtu8TUEIk3OwO8ds=;
        b=T1ab3X7kRj43r2mztPhWRAzI8Mex8n90cecFrWJk7E80xmx/d2LOySzlSMeyN4K8S6
         RxrU9Z1bUZFgvyHij5iq3keuHWl74EoDfyPK2zzf8ZnUjrDU92T+t4K01bbsfp9+4tE0
         P5PbPERvR5G/z9boP3ErhARa+O2eT1nBfj/5h7YCiaDNIqUOM5ayxGo/cProwuE3jLqA
         QvY8P1cmpV75dinYmwApjSOzONiAwBZi4RQUajhk7LysnKCjMMWoVA+M7ku8S5UIigmy
         PXxloXMjf8i8U0c50B8EZAyLHfU5zm9wvp4QIpVR3wbEu+vt23KOjFX4wJEzmpMajBj1
         qKpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358215; x=1797963015;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QPYB6z0PRn87296GUwGvXTeeBsaDtu8TUEIk3OwO8ds=;
        b=knzcGdNQasR3oItWqceZdKEFTUxd9Pt+/9/JwNF1TNdOgUXZEDeFfAp/kxRshk+cgf
         gTENr+Xy3Iy3IMIKKVctXa9xbLmeZcwgFva4f4ziF/+AHvacopz2Yz9VToqqeC27bVDX
         RUdYo5m1jvpXpM5kbazLaattYHFtvcgkIeN3t4WYsM+UVzm7cdGV4Qzx5S+GQpX9yEG1
         zthAlegB1zwf7UOXNQSjKdLwnDyqbRgdknhgy5JhWftsTq9eD79KEBeV1Gpb2mRbw25d
         r6fI62my8U1yf+cCY2sT1HqfFmuK4f/C9srwJhlNNWhGnqPSvUAloo/GzSbKl5UufptP
         cgCw==
X-Forwarded-Encrypted: i=1; AL+hErEJ47wfKR5MxIO7th18iE346OHVEKSiMV8y1GBGURhNc4FwNkUNIBysRd5ZDnFHt5lwM0o1lvnCsgsVoTo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHI45w9Er+NRMvoujLKV/q1IUUWwrn8/pyTE4zdybdlHMOk26ne
	J9HrsCqpzB4Y1rTJ2+xYvpLB2FQxb1ymTBlDHlEFUamPbWLAxjTF0OGIyySJLjKFM7diyWrZo5R
	d70+xJALmjbhrsE31OJGyrsZvcZAK5Ww=
X-Gm-Gg: AZFdTZc2Z81J180Otwt26DPZbjBPKQ114yCu3TJLDjlIqkxmD9XXXr9/umczNlXQMTl
	iAC3VJdAVmKDZ9LPJbbcd+mZC1EaWacqSfBypYCFeB+ROu8gVcQUIkDOhnzEWO3fjKoFJpOaSZ3
	9xfBndschx+GXmYKAxdjJramXCOqBfb8+0M5QccxXqzf6h4ieL0vM9KYVKNLwTEKwUpxaRKSFCp
	p9e6OICNKfHWvxtPTDrM36Fv8xR3ppc61BQST2LbUQsrW9J9NDWzKj9IvTBKRPg+Zfdv7hXS/6A
	QhDaWVFhHUzAjRFzPFgT9AKuG2lM+OV6q0jmrfeyFL4XY7KWFNYf8alDAQvkKbRDvO6L4Qcc3kz
	LaEnCKpkpGyuhCAXK7aY0yuoHwQzwuQ5TODfTRTUzxxoq0VDVhg+6Abg=
X-Received: by 2002:a05:620a:4505:b0:943:e946:8c6d with SMTP id
 af79cd13be357-94b00314657mr2031829385a.72.1797358215157; Tue, 15 Dec 2026
 10:10:15 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129014745.3375923-15-akkun11.open@gmail.com> <f94da2e2-6be3-4f14-8e3a-9bae5d215570@gmail.com>
In-Reply-To: <f94da2e2-6be3-4f14-8e3a-9bae5d215570@gmail.com>
From: Akari Tsuyukusa <akkun11.open@gmail.com>
Date: Wed, 16 Dec 2026 03:10:05 +0900
X-Gm-Features: Aa3M54phskGHR5hJ_avnYX5sRs-bHJn9FGUUcVOW9WtTwIlpHwXb2bECodjWnyI
Message-ID: <CAKr_iV67e_dtOh3KG4XWSKCPqoqyE3bWqaq0PyvZgEOsBf3KGg@mail.gmail.com>
Subject: Re: [PATCH linux-next 14/33] clk: mediatek: Fix MT8173 onecell IDs
 after common probe migration
To: Ryan Brue <ryanbrue.dev@gmail.com>
Cc: angelogioacchino.delregno@collabora.com, bmasney+clk@redhat.com, 
	conor+dt@kernel.org, devicetree@vger.kernel.org, jbrunet+clk@baylibre.com, 
	krzk+dt@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, matthias.bgg@gmail.com, 
	miles.chen@mediatek.com, robh@kernel.org, sboyd@kernel.org, 
	wenst@chromium.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 6:56=E2=80=AFAM Ryan Brue <ryanbrue.dev@gmail.com> w=
rote:
>
> On Sun, Nov 29, 2026 at 10:47:26AM +0900, Akari Tsuyukusa wrote:
>  > Migrating the MT8173 infracfg clock driver to the common probe/remove
>  > helpers stopped using CLK_*_NR for onecell data allocation, causing
>  > a out-of-bounds registration due to an missing dummy slot for ID 0.
>
> Tested on MT8173 (Amazon Fire HD 10 2017): v7.4-rc5 with board patches
> and the mtk-clk-for-v7.5 tag merged in, KASAN on, two boots each way.

> Tested-by: Ryan Brue <ryanbrue.dev@gmail.com> # MT8173, amazon-suez

Thank you very much!
I've added your Tested-by tag to my tree for v2.

Best regards,
Akari
