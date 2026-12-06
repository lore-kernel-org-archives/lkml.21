Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796559155;
	b=1NsFet5yFb/ArCqlh6gZpLm5pkU81myr13rlRaOvjxmLB3XiKHJ+rYkZYsIgOmVcg049
	 BsxDUzuteVDow8Y5Iwc0IUdlH+0wBj/HyEHJ4dB2SAiTphFAtLCr5WlcwGbKzn4zp2B2Z
	 RTCPvxtAzHzDO96q5z1A5gHkczged0zuAWAKsdf2/oOPjuQ1/VbxvSRWFpV43Ou+DevIj
	 miZ8E8noxLY8jZ6fG+DI7oOQ7jUvvHn0eGDEzyKnkDUL2qCk+xHVHHI64D9AjIZ2NujBJ
	 ft2/0ZJDDQtA2mVVfAnl8A1gkvYgYZ6cT/RKyImW44T2J3XnaEIFnLGC30q4sLCGvSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796559155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Qoh946x6mBHx3ZEORqbJZKHZ69Qnfqv3JE3An/LLH/g=;
	b=wSvkAd488rVBYOEUu8avRZAin3g/4xCVjEVZHdQs1J8US6lKsb1KfMg+7rX1xyDKdyx6
	 xxuYum96zvTxwNgnc7M3vcACiiNy6jC+wO3h3pxyVJSkiKikPP5pM0qCtZBu32giu4bpI
	 59hzN4DZRle7SoTp7VNZjsbyL+ypWzhF1YlMmkXaYiyIjMXyRThDwqcq6niZTRgVyUaHZ
	 ID+Av4wzAOZ0nunMQ/4UFPJFc4WWUUgt2tR94tb7yjz/b+F19UmVj88RX+Pk7QUHgDTc4
	 AeVvsh1covfb63VKHcMTIq5iBFIIP7XrYlr2/cwnxcKb6TIIXFbIR1+4K1OzGrsVpUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rTkaIdF2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBA8E606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 12:12:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBA8E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rTkaIdF2
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3adfcafaabbso17979081fa.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 04:12:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796559153; cv=none;
        d=google.com; s=arc-20260327;
        b=Xoe8VZHPtUenRiLbnVVZ+DXDAEb1kTfddCEpAqA7fme2mX3ZWA4QVKvgzF6/VF95jG
         lDoEw1encnEUJuRCzmUs1fFbPtCfHga4u2uAi+mguf8ip4tOjhGbcvoDyOI/SpTmumDD
         KCJWRjW9aURRwNzj4hyxzOx7ZKAealZdvqCh+mgXuyNvlLeNKG7VByCm8K2AtNll/Hu7
         DIZBtaAKsaeuSw/yMQhRUSZt49U9HP3Y7ilpsvtKysjjOxf41RcHou8yd6q7p1fDu6SO
         6y0N3Il/phSiJkBJM+XXXc2ntt/E8CMKefSn/9rnss42TEbtQZuC9YpJOaUQrsmNqK2b
         yNcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Qoh946x6mBHx3ZEORqbJZKHZ69Qnfqv3JE3An/LLH/g=;
        fh=LKeE6fOG1LP4bREM2jkSV11vAKscx2nDt5YfP+doHi4=;
        b=LFwj3HK9QoILu0eigQ/D6FRWgwo23JkxsdKBjR5p3BTi9ncOPh+PYW2fvSCxkUekSn
         3sBNhYfGauNdYT6dLZQTRBypKfp+EFctWzwtQOng2OTUGliCNd8f+qsWEHJ2Ve8+3U4a
         rGVhltCxDU9p0l0JkbyHm0KP09ELDW7g6oZcOrHcA1bgSV9TwVG4Qw/ozS0wiBm+jRHz
         D4ioPywNhBJiTvhGH20J+OSBcIc/emq006bfcOR7RLCy0Y7XX6qOLaKtR0G4N+/puxfj
         MW9KSFbzvtcSDVtPwRijuSh3QcKVsLUuLIgWyDDdE8h3CBIWATfjmvRRjylHnyNJKYdH
         X7+Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796559153; x=1797163953; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qoh946x6mBHx3ZEORqbJZKHZ69Qnfqv3JE3An/LLH/g=;
        b=rTkaIdF2Rahq2CQbyBmgRS/MRoc8SyBL2Pq/zfW70U1tnqv8av81F8rT8+NE0xKSgd
         3v+AqjbJJurWbIxzRYAes7bXYqfbSz1g5G8jdph7gkdi8Lial2dq1UXcX+RF3Pk+8017
         tnuYg5UFiFNv1lSQw8O1qnQOtUydSuI7goOmysGHj4m1DNLyPQt7vATSo7bcw3mJCPF8
         FU0FrYA9dInsxdfiffjxROhaCGiNUlcx/iHtKn2q2Q5z1xw4FQdV4CbrixU/yYRuK7mW
         eC58wA+3VSXN3ZzmeGDhRvKqAs4OqN/FqD4tF0hIXhi+60O0BWRtZP4cJSkxmGVjYfzX
         Yicw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796559153; x=1797163953;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Qoh946x6mBHx3ZEORqbJZKHZ69Qnfqv3JE3An/LLH/g=;
        b=nyPsPiliMyZa3kLDtaTXmt3lFplkfo4uSFjyxFT4KpeEXiAOdla1sHODJa2x0TmgE/
         41sGqwLZ334VtD1XKLqiUxSafjhfrW5HrHWzTpRs0D30rmdb4P7XfX3xhKvRs9YWXn7B
         pewF4FIjDTX6BqL8rh1r+n2JQ3itgRVcy/Ly+HUhAFVvkW5IzWqbPdtIQJQPolJddOLt
         Yv3SBk1QNJwFagoMLWgB3zW7XpCf41ltQwwe/wuILEt6fqeRJU1maRZOSWhtLudM2/ri
         X8MYzepylQXk38olk+oTwp5/yJuz3DjiRtRjWp1GZqKLcAnG/lVShsAJoT05+maBQAqc
         G+2w==
X-Forwarded-Encrypted: i=1; AL+hErHKCfS6pYVU/0n9DLsokDGF5aUr6ZXOJzZZssI0BF6blkB6twJVVFZSxKh8CBqq3qONj7GMiVTogOKY5vQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFa5cT2PylhGYS1pMSARQpMrVzmhQkmxsIqJfeJLWmkT0J3+sq7
	jLxyBYjTygytBaP+EP5SwdwcsK4NKlE4BfrjO7TLbwkrujlx8jJ8ky8xCpnFCjX6aSj4DuI6eoY
	F2cn270CpXvG3/sqqprYimG2fBLDiEHk=
X-Gm-Gg: AZFdTZc9hWafbSDTNuMsdN47CMPwcLziUY+pqZSRSaWrjM8r7BFJUDrBXGhUQt545to
	6TrG/GeA06XUvQkZNMMo8gI9yNePqUVaY0UhFytPE33Lc9F8W/v19929D/4b5NE60HApb1P2BXY
	hcxDISkVmoRZX5Qp+Hj9hj3Nhj6e/BAM5ebMWwFJgK/ved6a8I8MGLDSdAdMzmgBjAPDw3m7Tx3
	haxyEsvQZF2FWt9xL/GOzx9XU8Kt4L2SXOInW0QIt776vGmtw8zgh/elMADNirelm9r+RdviWRN
	vmcUez/veJ7zqX7bMcDpHXqVnYMBlIbWOXQMkFJMtTFvTSePvxDaPtvmn3Tq9/dVrFqaTbks148
	qQ2yFhOBSupYeXkDnjJcojRIdVJlzYiGFMstlFXEe8u3dBTiJ9bCAZESv
X-Received: by 2002:a05:6512:110c:b0:5c1:4f6f:564c with SMTP id
 2adb3069b0e04-5c3861ae785mr1676968e87.39.1796559152965; Sun, 06 Dec 2026
 04:12:32 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129-regmap-kunit-val-bits-v3-0-499917221d04@gmail.com>
 <20261129-regmap-kunit-val-bits-v3-1-499917221d04@gmail.com> <axE-k8qzXfr0lCP8@ashevche-desk.local>
In-Reply-To: <axE-k8qzXfr0lCP8@ashevche-desk.local>
From: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>
Date: Sun, 6 Dec 2026 12:12:21 +0000
X-Gm-Features: Aa3M54rJsQ8skXgr4LHUUnchxyA_Bh6cSZVY2e2ZUE02-vwUixWFZ045rV2EMio
Message-ID: <CAJsKa+5ub9gvgXt+K-kT7-MuvGLCAWhs4OC4dQqYHQMCkSdXLA@mail.gmail.com>
Subject: Re: [PATCH v3 1/3] ASoC: codecs: nau8360: set val_bits to the widest
 register size
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Mark Brown <broonie@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	driver-core@lists.linux.dev, linux-sound@vger.kernel.org, 
	Neo Chang <YLCHANG2@nuvoton.com>
Content-Type: text/plain; charset="UTF-8"

On Thu, 3 Dec 2026 at 10:04, Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
> I was asking last round (and sorry if I don't remember the answer) if we can
> use val_bits == 0 in this case like other custom cases use?

val_bits == 0 would work for the writes, but the users I found that
leave it at 0 (ad4130, ad4170-4, phy-cadence-sierra) have no cache,
while nau8360 uses a maple cache. With val_bits == 0, cache_word_size
and val_bytes become 0: the debugfs registers file prints the values
with a width of 2 * val_bytes, so they would disappear from the dump,
and regcache_get_val()/regcache_set_val() BUG() on a word size of 0.
nau8360 does not reach those today since it has no raw bus, but it
seems fragile, so I would prefer to keep val_bits = 32, the size of the
widest register.

Best regards,
Raffaele
