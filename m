Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035865;
	b=Fmk2bRZD0QhNV6hlLA8+fr0zVihaUgu6zyHFN9XAZ/E125xrr//dPvrb4EV5Qf7x+/A3
	 sHiWEd5qbw29+vgCepObVxOf43cHEEo+WwF8nFeN6On7jU6TRPm9pl/MVeR71Z0b/f60g
	 W1fUI7h39xRKNLS6Xl54+cpOgx8mMBFfKP0Qf63B3OBKBsWUlJAdjf0pTVjb/PfP48PF4
	 KVSTXVEpZ8lF4Q9FXKHh/BI9ZdK5RFjgd3WwIrqTMd8e0MtyjVDiT9sE0sQns5YnWG70/
	 Vz5aTlsM0tce6GwszNjUqtubb7cCCRmDexweNMvM6ibdUPh7T1hmyXF/SiFglfkcIiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=5dnZJ9XWuR4I/QQHBrmwZspDanfZVvJVYIbyIjI3FRE=;
	b=pJOC4452ICn+vWV7KsUxpoWSoLj8C+lst6W7UIbfZsUkY3vPi3h+uBM3DzAwAtKln6Rk
	 1t32Q+tsovjf3mZSksFPRaDKp5Kk/LPUjLadXlotnmAQNExdkKhI5yP+X1v6ZWI6sj6rk
	 P6YM+VVgcJk3YTjPVXYbgwLU5a+4aIvNkg18Qbda06qqm4nw4fgF44wGLmFqyB69tr301
	 M2lX3QxH6Q4G4BV+EXg6qNqN0inEhVlrGlUPcF1JERpAf0/uON77QppaT/kYMAf0v5WGO
	 qitDlCN3cDQyYzBM6TspNEiaOedPoc7diOBrj/Z/VcDmHbBx6bZAuWHxvdbXw53AiFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=emORc1Hj;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DD1E606A327
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:51:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DD1E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=emORc1Hj
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so11700625a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 02:51:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796035863; x=1796640663; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5dnZJ9XWuR4I/QQHBrmwZspDanfZVvJVYIbyIjI3FRE=;
        b=emORc1Hj96HY1p+uEsuO+P1y0Yzzly/qU7Bon8tHTDWVncgwhr+fdw5zI0+VJoecYm
         HaI6Abr29MfbJgzKXjd8icI6RXM68CERYG5u+mJ/nqNifWachfbrCqQfH28SkitlTOXK
         JjgfaHRgD6O+n/cKDXu17do03Lwoyg7iJta26p5HPhe/dV+IXLG5rsiHkQwjfa/jOkK/
         7/VBgxY+1SHASHitdA85DuuhobyYODCPtrcPvDrqImbc7ao8wp4ISgI0CMDM5+j0dTrV
         /ox0EbqbEw9aYcIbUOgtNcnbbnSbKyr2qrnGDCoCOlHABOAnK558oRYk56JjAvOs8ujz
         Pv3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035863; x=1796640663;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5dnZJ9XWuR4I/QQHBrmwZspDanfZVvJVYIbyIjI3FRE=;
        b=u+p2A3xKp/bnQ/P/kAITWFSQW80sQYYJjj0erUoaLjLdYWno375XoFQJbFGuSjObr+
         GY8Vrs0hERVYg9Tqbt1JmVaZZeMlarES1L4xTE7S3HRf3ddjg5CIW03ksO2ARtUj/abF
         RbqqrepX/4+90UJAPO70GZu9qRuR976mmf/G1RUviV1ZqAJuCKXQJGfLNvriArkCJu62
         vlesm3pnCeA94kmPYMe44fHfwCTPFs3Cu5YU6FJkQCw3t2LkNct5rNr9AoEbA70/ebjK
         J0a4gWiWLbjWOe9llVSSeLTznTAy/SMH5H+5f7BahdJRD2DuSrWJWa461Bs5XVuVYV4t
         3xMA==
X-Forwarded-Encrypted: i=1; AL+hErHhKWHkjWnrufZTTScyUrd70li+tRMNKYl0VP/+97r/5gFoH0YRdwLi19gpvdyM63BRHvigUsodICLveCg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/8Nn2QqGpXk759d2ZsIin1sLhJSO2SZEy2DFcMkKUWBjdOW4Go
	IV8wqphy0EWiAwf97RB72B74hAztnH8a/eoZKIt/0sEY8WwvoCOwjbESGSPvNMAcTPQ=
X-Gm-Gg: AZFdTZfcaotPJwKqgq5vGLrbE1DlX0rGsrR8xPbVPPoo3HYc/bCbasSZ7UnxruybX2K
	YypJEgk/ZgTXQchl/9ZoxZ+WOdgcUuwJkzOc/w3SiMZrEr2Vdh5JCrgfu8pDmTxh9pcpIDe0lN0
	v846ajj7Z3zJgp8H/Yz03oUIZdQPP/wP8OrD8RtPlvhc88e2yEEmryfBc+cEWa6G8PfT0s6NNjJ
	Ewx7/KB1CrSo6h3a4RpUY2JTXXe3rC0xokMmXI2YbCkRlu9XmDiD01PJY47cMzFZumgDXnZfPL+
	WM1iP7NP8zG2pQzIHs3ExabBh65VfQc8Cv44eFOWAINsep9qBbBBPg1k9XlmxyKO80ztdEpv+h4
	KQFtdS41E+reiktdT8Og1PQXzgfr+1KmYBVvLAJ2hBTmLVSgKugPRlobxNXg93tcNNRU2w7i51/
	fxWo+GaGH8pZW12CGIzoy8kcjLf3uRheBc6brccjAKGxtnzQR4YtbYbdZUDsMlBoriPYrukzORW
	k+3O6oAmS05LQ0HgV0S4YSSFxHtwA5P+OTV4Yx6NWxELrVMTST35YNYWTepHTXlJ4GyGYfuiAzr
	oyKwd/sOIDUvRf8cUYGj+evTSkLSvis4RTGoNUtBg3i4UHHY
X-Received: by 2002:a17:907:3c92:b0:c50:51e1:c141 with SMTP id a640c23a62f3a-c513a4aea6fmr2718248466b.2.1796035862686;
        Mon, 30 Nov 2026 02:51:02 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b01e242sm1110794166b.82.2026.11.30.02.51.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:51:02 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: Jian Hu <jian.hu@amlogic.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Stephen Boyd
 <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, Kevin Hilman
 <khilman@baylibre.com>, Martin Blumenstingl
 <martin.blumenstingl@googlemail.com>, Jerome Brunet
 <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org
Subject: Re: [PATCH RFC RFT v2 2/3] clk: divider: add
 CLK_DIVIDER_INVALID_ZERO flag
In-Reply-To: <179390104085.2573818.16461908615505096359.b4-review@b4>
References: <20261029-meson_refactor_n-v2-0-ff4ac74e527b@amlogic.com>
 <20261029-meson_refactor_n-v2-2-ff4ac74e527b@amlogic.com>
 <179390104085.2573818.16461908615505096359.b4-review@b4>
Date: Mon, 30 Nov 2026 11:51:01 +0100
Message-ID: <1jjylusicq.fsf@starbuckisacylon.baylibre.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On jeu. 05 nov. 2026 at 18:50, Jerome Brunet <jbrunet@baylibre.com> wrote:

>> When a divider register reads zero, divider_recalc_rate() currently
>> emits a warning (unless CLK_DIVIDER_ALLOW_ZERO is set) and returns
>> the parent rate.
>> 
>> This behaviour assumes a zero divisor acts as a pass-through, which
>> does not apply to all hardware. Some dividers, for example PLL
>> pre-dividers on Amlogic SoCs, come out of reset with a zero value
>> that does not produce a usable clock. Returning the parent rate
>> hides this fault behind an incorrect, plausible value.
>> 
>> CLK_DIVIDER_ALLOW_ZERO only suppresses the warning while still
>> reporting the parent rate, so it cannot represent this hardware
>> behaviour.
>> 
>> Add CLK_DIVIDER_INVALID_ZERO for dividers where a zero divisor value
>> is invalid. When this flag is set, recalc_rate() returns 0, making
>> the faulty state visible to the clock framework rather than hiding it
>> as a pass-through.
>> 
>> Signed-off-by: Jian Hu <jian.hu@amlogic.com>
>> ---
>>  drivers/clk/clk-divider.c    | 3 +++
>>  include/linux/clk-provider.h | 6 ++++++
>>  2 files changed, 9 insertions(+)
>>
>> diff --git a/drivers/clk/clk-divider.c b/drivers/clk/clk-divider.c
>> index f68216c65d3d..6c1523d22477 100644
>> --- a/drivers/clk/clk-divider.c
>> +++ b/drivers/clk/clk-divider.c
>> @@ -143,6 +143,9 @@ unsigned long divider_recalc_rate(struct clk_hw *hw, unsigned long parent_rate,
>>  
>>  	div = _get_div(table, val, flags, width);
>>  	if (!div) {
>> +		if (flags & CLK_DIVIDER_INVALID_ZERO)
>> +			return 0;
>
> While I think CLK_DIVIDER_INVALID_ZERO really makes sense for a writeable divider
> only, to gracefully handle a reset value at zero that we would later correct,
> we should still handle all paths correctly. This include a RO divider and its
> determine rate path. I'll try to send something for this soon.

Hi Jian,

After looking at it, I think you should keep divider_recalc_rate() as
sent here.

For the RO divider, return -EINVAL in divider_ro_determine_rate() after
_get_div() since it is now a possible expected value.

The documentation could read like this:

CLK_DIVIDER_INVALID_ZERO - A decoded divisor of zero indicates no usable
output. recalc_rate() returns 0 instead of the parent rate.

>
>> +
>>  		WARN(!(flags & CLK_DIVIDER_ALLOW_ZERO),
>>  			"%s: Zero divisor and CLK_DIVIDER_ALLOW_ZERO not set\n",
>>  			clk_hw_get_name(hw));
>> diff --git a/include/linux/clk-provider.h b/include/linux/clk-provider.h
>> index dc8e161f9c2c..fe2dbbba49e3 100644
>> --- a/include/linux/clk-provider.h
>> +++ b/include/linux/clk-provider.h
>> @@ -744,6 +744,11 @@ struct clk_div_table {
>>   *	big endian.
>>   * CLK_DIVIDER_EVEN_INTEGERS - clock divisor is 2, 4, 6, 8, 10, etc.
>>   *	Formula is 2 * (value read from hardware + 1).
>> + * CLK_DIVIDER_INVALID_ZERO - a zero value read from the register is not a
>> + *	divide by one / bypass but an invalid setting which does not produce
>> + *	a usable clock.  recalc_rate() returns 0 so that the broken state is
>> + *	reported to the framework instead of the parent rate, without
>> + *	triggering the CLK_DIVIDER_ALLOW_ZERO warning.
>
>
>  CLK_DIVIDER_INVALID_ZERO - a zero divisor is an invalid setting with no
>  	usable output. recalc_rate() returns 0 instead of the parent rate.
> 	Takes precedence over CLK_DIVIDER_ALLOW_ZERO.
>
> -- 
> Jerome
>

-- 
Jerome
