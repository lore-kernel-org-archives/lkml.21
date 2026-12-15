Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797335921;
	b=STGxC1z3phktFwN4I/Qrp5xJEtEatCjks5sjSjlIpikUEsu/zulg89WOVoQBLh7b/+bR
	 YUT5t02IM4wWxgaoZNtnvblqcd7PzTn1rTl28JhtWj5P4DSZ7k+zDCvvBnZAalUQTh4w+
	 iuwaPWw9nybrTA7zp4tsJPzgXK2SxlD22RFnyZoxzTv71xljiVz60vF7lI4pCEw+yyeno
	 nigK7RqDPVhbIbub3dGusm5LjnrbDky3uQ1J95bDFuaM01l/4AtH5uOz7DaPF8aCcn+Zv
	 BBamODUcL/A8wnqyeeG5UFB7go3gmjX0bEF5W3EBMPv9QPfESsjmu0EJcXqi5IJMZUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sYQ73FiIQ+jeey7RbdXEOqvCO2Dii3GMC4TQrkUw0ck=;
	b=gxNjcD5F5HmJirW10rYOpRw6kTtUiYlY3rde15ADEGUTfQxB9azlzPT5iDAO1jUE0rKr
	 yeckYXZ+UIsQ2s0taCDYTT6DkpjTAZfMeO896LFfa6h7Sr8XIDHg8a06Ib13kaPcQE82K
	 UF1LoXWEgJpmI2D927uEzkSA+MAAtEBmmznbyCBDOeQbP1fMLudQqWIRbXa8omalYY568
	 FwCenQBBwH1baDKhlHrnbRvUiJOhMYS4y+T/BDxC4ii3g2vqoWy0k+QU6vbP818anoPIX
	 WzYBQ6TyQ6r4Bs54uT0xtfJOmnBazjLWXcZCIBrYXZthEPbucVggtyphsxxg3XkJK8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rPhXgD0L;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55627606A69A
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:58:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55627606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rPhXgD0L
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b2d14968c9so6559677b3.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:58:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797335920; cv=none;
        d=google.com; s=arc-20260327;
        b=jJ5KUk9Z8U2iJFe/Vu+iugm84liyRncpXUr2H5sJw6QlN7QaG0h6PGyK/PdQnIxJiQ
         Etu/Ku+qU1zJgLeM9G7Cy4onCkEhBZfFzvXw9eCCoUvRnGNKO+c3yzcYYgt1Vtv0nh4X
         Dkib1P0euQpLfeQKD+jQWNex3lJysYo0q17mc0IKLdb5ku6ol2asEKaT9jsNjrsABM1I
         zWMii3CXWvpE4TTxtFmX0+2pZHZlEAs070PAAR2krqokEEoNdnqWeGrnIooczpj6bQ9h
         ezNKVa4jZgch1SEDlnP8aHm4EG+/l6vph/LWieK74YXZe6Ac7OISwXrmtCvomwejNMOG
         QTFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sYQ73FiIQ+jeey7RbdXEOqvCO2Dii3GMC4TQrkUw0ck=;
        fh=j/XgEIc3lO42Y1FFnqoBzDCfwTOUhyaUObFo9DbEkJ4=;
        b=nXo87VvTFk+wqsDv5bQc2FY5oGeGj2EYif2QDEaiSkqB456QhiZ0uVooB4agbEZLX5
         6jLNictIkk6uJ1iKEkU4H9cW9zaWeVpRAIJ8HE31ervA3Ccvfh3eyKBgBS0fV4KcZZ/4
         F1QUmRzOkyk5Ai/WycYknNElVy/41dGYYuI9Z6NrJM6HAi2fePxWXyJAtE4aEndj9tPq
         zIsTQ2KyxFYNNAYaibhQQ2/hyLpgPgfdVhX3PTxIQioWBCHzeB0wPE6g91s6BgEKDDdN
         wqQZQyGXCwAK0of8lDj976q5P3AlG7F4GUkymiiLdgFiv/oRV1nl3z8NKtGXIGYM1FQR
         O5Iw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797335920; x=1797940720; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sYQ73FiIQ+jeey7RbdXEOqvCO2Dii3GMC4TQrkUw0ck=;
        b=rPhXgD0LqgQ6XY7zfi3mgV8j2/yK1Nb5JJ4+rc3kQPJCFDajoTalAR7FdK1FWe6Enb
         QIpCmMtBuMp5lmfpSyL1g3LGMIr9mxSCoaS9roaEGLrGKy0MrbVxLdy+4DBaDbvvXl0e
         n87uLSmlQuTHIp8pdzNoWdnL+76oQz8lm60jAGvoCwpqqQePSEn2bb1zo06qeLxmN7dP
         T2ZijJh0/BQby3mA91w2Ps3U+XwwNxGcJs2wFJoIc+vhLkP6/dOzRhA2qR1Q+FucPpFf
         KbwMeIFA46SaPBTOe2Y62eAc56bPkwJQtRZ13sz6ZL7qOaANuWaPV1uz5VJ3mDmy7rwp
         rf3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797335920; x=1797940720;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sYQ73FiIQ+jeey7RbdXEOqvCO2Dii3GMC4TQrkUw0ck=;
        b=WB6qDj8uL/QxCmgxvbIdpt+WSUqwsvhbCpM7YTzUERMDBFLQPGcp33CvYcA9BAcL6V
         E7U7UKGQ2jxLxUO5T8dbn2bwub+H9JhyifyEvh1025O07Ul+vi+LH/WmTtLhwUxFPhCx
         Dz1NYIfIuvDqNKnRHfhBLN/AXN5mwB4e/Ij4cxcPz/a3Xkj+8LnHF4LPjRqymIIVhJIL
         Gj09XTZ5jcvH4e9PKxZSjsoalZgeSExn5RWaj3/hTQIqnKYXlp8h2WHFrChXF/Dpw+P9
         UpZolO9ZsfVC4j72FDpyVdiJuNlP+0gCkjxKPyAdX9cYsel5yHJ/Z7PjIWZZuzQr04x3
         7p5Q==
X-Forwarded-Encrypted: i=1; AL+hErF98iprdk+xv+7sgOcXly5KaKpeQgRyjA+CdB3G02rFLgiuiMDF5VuUcZNct0GhBIb8uk3TznzwUb95YNk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNCQc7E+XXCWLm8nqWKdSyWDtRg1UTtmOa1YQwhjVnGc5tjdxT
	35F0vm4LLZa43xjn5vEX1PGNdoHn3GK7LqgMCSfJBfOJSY2JnYpPU/MRLef8hWEHDDL9rht6/Id
	3rSpsV58P/8EzEKuIVmBFbTI4/JfQXQ4=
X-Gm-Gg: AZFdTZd8Q5JeqlUlmklXwniauLbjGOcCsv7pxZw53StMH7IV6iOa30LJA36xU5qsHo/
	8aIQbRER1TtYqoapq0p3Toz0ZjU389Fb8Cj9tpwBysgRpXrA1yvLDniT5WnQcO59vHdMYzrAh73
	ojXSBa2Lg2s+H6Dly3DaEHd+XZrzhRWw8ZN/WisfTSRtr+4t+q+hAUuCwix0ptV9rOXFf2Df4SR
	wZVeJb5vipdtGutVnXJTSF/mFbXaU7bad9EmO85s/nJNL23nRypfQ0kvyIu85EPBp0NyVse8B4E
	vFO46nMFZhSq8BueqwA86gN0BUw6hzFURZ1isOre2SfFo2mBuVbUGGDmdf0h+CcNB+cocIkc/HM
	gS7bNnfdwdKtrTQJJ75JI1HXZMHahYrg3BE3IdJ1HtKhJ2RpHmg8pT4cnYpD5SV9M65wBmSnn8i
	0k3Yl+g3hH4RDHLhQ+y6ho7EbRYs6HZE4nBLMrOUJ7wEUZaE8pPOhVgRhIr0mrBFPYN+7tmO7FT
	PSs2L8/mkeT6MzOMa0DlG0NiA9z3xUb2JsM5e04YDsyGj+gYdbXo2glijtWmg==
X-Received: by 2002:a05:690c:e:b0:873:17c9:b054 with SMTP id
 00721157ae682-8b777501dcbmr37703597b3.21.1797335920345; Tue, 15 Dec 2026
 03:58:40 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215114347.137106-1-vaibhav.chahar26@gmail.com>
In-Reply-To: <20261215114347.137106-1-vaibhav.chahar26@gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Tue, 15 Dec 2026 13:58:04 +0200
X-Gm-Features: Aa3M54pfBw2apzwd0gXMm8LEmfIbmdLf0bsYoyqm7Qd5aDb4S_TygtUCB3EH324
Message-ID: <CAHp75VcSN647rBdviFfWFcYuJWjPBU6M1Ug41RsR7byW=+kFjA@mail.gmail.com>
Subject: Re: [PATCH] iio: adc: mcp3564: Pass new oversampling index into FIELD_PREP()
To: Vaibhav Chahar <vaibhav.chahar26@gmail.com>
Cc: Marius Cristea <marius.cristea@microchip.com>, Jonathan Cameron <jic23@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 1:44=E2=80=AFPM Vaibhav Chahar
<vaibhav.chahar26@gmail.com> wrote:
>
> In mcp3564_write_raw(), the IIO_CHAN_INFO_OVERSAMPLING_RATIO case
> calculates the new oversampling index in tmp, but passes the old
> cached value adc->oversampling into FIELD_PREP() when updating
> MCP3564_CONFIG1_REG. On the next line, adc->oversampling is updated to
> tmp, leaving the hardware in the previous state.
>
> Pass tmp instead of adc->oversampling to FIELD_PREP() so the hardware
> register matches the cached state.

Looks legit to me. FWIW,
Reviewed-by: Andy Shevchenko <andy@kernel.org>

--=20
With Best Regards,
Andy Shevchenko
