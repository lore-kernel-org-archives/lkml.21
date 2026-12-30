Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798658783;
	b=LXAB6wY9lHWTRSdsNtWsiGV7CQ063MkXBmpES7Sds5IgQ84US51imuwI7TlieynazIjv
	 j8G3ljnY54qtQR5B0fAHxYu+UEEGsF70QRuUtP/FlxbzOMGQ3XXria3vpPWgR+wd2h76K
	 g8lKzgfJcF7isctjf6Utlc+Jclf9KY2VSwyJ08u8vFTLwNAe5Kf4m2i8fs0e1EdIkQvEG
	 3wASEjBtd9QVXK9HT6sn/Y1CXCMDE6RjjxaEBg1mdJBst6ehsO70Qm5upSjP5vZBqvs+M
	 +6QGyvP6CSae7onGJzB4Thk2X8V7yAsF4znv3BsyRkp/xbGgx6X5YeZdQ6Tf1Igv6MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798658783;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=a3RxBsPV5hfxUB8FCAJ0d8/EVolL6RzEULNzwbbDua8=;
	b=qt5uWXDsKHAPrg/TCB7UZO3kbBvIUmAFKCGwEi7TdprQ68HK7bi4airwQfqVCnKyzk+V
	 evFqCmr+UAFMu6bEqiphlu1bEw/erU5PIBPpMNLRLnBGJFON2/Q2BMq+Kw1s3HsP1C9uf
	 9IE60S61i0l2NdU8UDUt5AQB+K3lajmmiPXKkrtxtZES8tW4euC780TTngBwreL8NXxz6
	 K/YYIiyi46Dr8gp5syG2KJ0edNHtxQwNSlMYXjIsyw/k9afimeJhuToJ07qqEF0N6rWQa
	 oPOVHiDVbMyEK56cD1w8CND+nYCN9CzKJ2/4gm0eQYcOClOQUUN3zwajiNcTl6+J2nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=IKIKkDD3;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAD9E606A684
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 19:26:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAD9E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=IKIKkDD3
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4efb90d8790so4805868f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 11:26:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798658781; x=1799263581; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a3RxBsPV5hfxUB8FCAJ0d8/EVolL6RzEULNzwbbDua8=;
        b=IKIKkDD31yoUB9IIDZ7sFcNY5v0GmQN7miRk5KLuY0w7yjL9wHMtKMrR2IX8S/6v8S
         xf6qjGbgILPa7WUShtGu9zTmwXpjQucqP7e5eokaRzJKYEqQIZ+lY6r+Tvs6SRi/iIxp
         uLcD9xlKUPVVb64MlF9/IsuihtOedvLbuTD2u9VcZHKEGbxRc6LeC0vOVC106jv0YXpd
         OPRH8kqb2S87tD5YQ9rMtun0MAt2oXvCfvuyP1bZEXBT3u3niN+TwcsC/UpjY0ITeLJg
         nDOa88Rez6vtgclilhwHPG7Y/PVeBCpIYcmiATJamhCpvL0aQL/2b+SiWnjPnHJWIL3v
         y+Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798658781; x=1799263581;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a3RxBsPV5hfxUB8FCAJ0d8/EVolL6RzEULNzwbbDua8=;
        b=qOsd3Gj7fVuhufWqI6S1EqdG8hCi71zPvfyRaxwcJVuwlPtrSDZfT0JVIVVe81Ea2h
         VGG2eUT3EnonA0jyiOwDlC4/T5ylNxiPNDOjGq9N+ioig1CKOVUuy9pGplMWPwjA8ZbK
         27FwhrpjwwsNTLgtfyN42lKc9xeDoMcJabmEV6/EDk4KKgQJZ8nniOgO8Gz4YvlSXHxE
         3qO8/kCdPkJ7Eb2FLd0hiHNe/ScpS7qxWTahZHve7SPB+IY5+4jLcwoFV3Vx+14pzX/Q
         sY6XVseGo/61XcMAwphAkBrjGpHQTr8awrMw0wL3ND6+6onX80uai2NFaHtn0uYpTDps
         uVkg==
X-Forwarded-Encrypted: i=1; AL+hErF851a3y1Fo9cxMZpBPm1F+rT7/N3E3h5bXbpivo9aOTcNhPWQTdIOxhWhQlfnazYFngb2Fq1r6hn5YX5s=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1rCglJVWNHc7VyaknjO+oyKy0WbissrhfShkUMjtWWb7WH1Tf
	9VMLDSC95pD1DHY0xgZ4IKmSM3qsQh7LYI3MtXL3mhI0yK6T6y4M534n9oDTNr5Hueo=
X-Gm-Gg: AZFdTZciVF31voi6iX+F8Z7AYYO218b733sk2SYuUFs5hf04WZPY8NGe3Pq3bVrC8Eh
	hwnmieCPa2b981rJMHiJr6qnBbrjNshuTNiZe8Oy6bXztUkdDhNxpihE/qa2v5yM1zzaAUxdJJN
	EZQZdPUfYlD8STEGm3zSumFlfjM2fdeZjnVcg7giWkBNpUELojuw11trr0fmN9k9EfIwtk88Xhz
	V36NJ5kYYuAQA03uTP8S+FO7yznO4yg2ewzSyAfa2u1xhVS+UZK+bAq6sqFXJtuu8Tpl47Wk+l8
	Z8JmJNWL5ssQKPpKjJ47G5USDKcTUhsDGuyX6c8eH+nMBcNEEg9honW5hGhKZrkZC58wll2MMIl
	7wFgvWgGDeU/e7zGqwf/UeObZpcUWyfumAXkgMtLqPp0Ps/6r5UyKv+nKDgDHigZSFmRO2lceo8
	jMAY65uZQKDnhxuYTvXVu5QlriqaMF9MhUTLltQwn6AcW9WkuwuaTSDTedQm5CNk6u4DtML4BjK
	RA63+4mhImzZX4R49l8V1M7dGDbCIHq6rDdo3OqVJtCTgWYNUMoeqzBRbOodtLbD3lJ9OmPGspl
	f5t9LEEuYpyUXueJBBgKvv2s53UMJtRoKppgbX87awjN6aXXIpm92Ua5OInv4O3syjNX2g==
X-Received: by 2002:a05:6000:288b:b0:4f1:6dcc:f24b with SMTP id ffacd0b85a97d-4f17151c44dmr10169602f8f.13.1798658781111;
        Wed, 30 Dec 2026 11:26:21 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1379f6f89sm50089061f8f.52.2026.12.30.11.26.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:26:20 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, James Hogan <jhogan@kernel.org>,
 Mike Turquette <mturquette@linaro.org>, Michael
 Turquette <mturquette@baylibre.com>, Krzysztof Kozlowski <krzk@kernel.org>,
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf
 Hansson <ulfh@kernel.org>, Sergio Paracuellos
 <sergio.paracuellos@gmail.com>, Heiko Stuebner <heiko@sntech.de>, Neil
 Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Jonathan Corbet
 <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, Stephen Boyd
 <sboyd@codeaurora.org>, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, linux-amlogic@lists.infradead.org,
 linux-doc@vger.kernel.org
Subject: Re: [PATCH 2/9] clk: only set req_rate when a consumer asks for a rate
In-Reply-To: <87sdzm4xag.fsf@bootlin.com>
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
 <20261218-clk-ccf-range-fixups-v1-2-3c515a04a7f4@baylibre.com>
 <87sdzm4xag.fsf@bootlin.com>
Date: Wed, 30 Dec 2026 20:26:18 +0100
Message-ID: <1jecaysh7p.fsf@starbuckisacylon.baylibre.com>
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

On Thu 24 Dec 2026 at 14:34, Miquel Raynal <miquel.raynal@bootlin.com> wrote:

> Hello,
>
> On 18/12/2026 at 20:05:08 +01, Jerome Brunet <jbrunet@baylibre.com> wrote:
>
>> req_rate is the rate that a range change aims for. It must be the last
>> rate that a consumer requested. Currently, this is not always true:
>>
>> - At registration, req_rate gets the current rate of the clock. A
>>   topology change also writes the current rate to req_rate. Thus a
>>   range change can move a clock back to an old rate that no consumer
>>   requested.
>> - clk_set_rate_range() records the clamped rate as a request. When the
>>   range becomes wider again, the clock does not return to the rate that
>>   the consumer requested.
>> - clk_set_rate() returns early if the clock already runs at the
>>   requested rate. It does not record the request, and an older request
>>   stays in place.
>>
>> Record req_rate only when a consumer requests a rate: clk_set_rate(),
>> clk_set_rate_exclusive() and debugfs. A value of zero means that there
>> is no request. In this case, a range change aims for the current rate.
>>
>> A topology change now drops the request of the clocks that it moves.
>> This replaces the fix-up done at orphan adoption.
>
>  Nice.
>
>> Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
>> ---
>>  drivers/clk/clk.c      | 55 +++++++++++++++---------------
>>  drivers/clk/clk_test.c | 90 ++++++++++++++++++++++++++++++++++++++++++++++++++
>>  2 files changed, 117 insertions(+), 28 deletions(-)
>>
>> diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
>> index 4feffd45244c..c8ab47762194 100644
>> --- a/drivers/clk/clk.c
>> +++ b/drivers/clk/clk.c
>> @@ -79,9 +79,9 @@ struct clk_parent_map {
>>   * @num_parents:       Number of possible parents.
>>   * @new_parent_index:  Index of the new parent during parent change operations.
>>   * @rate:              Current cached clock rate (Hz).
>> - * @req_rate:          The last rate requested by a call to clk_set_rate(). It's
>> - *                     initialized to clk_core->rate. It's also updated to
>> - *                     clk_core->rate every time the clock is reparented, and
>> + * @req_rate:          The last rate requested by a call to clk_set_rate(), or
>> + *                     zero when there is none. The request is dropped every
>> + *                     time the clock or one of its parents is reparented, and
>
> I don't know how precise we want to be here, but while I understand what
> you mean, I believe we do not want to reset req_rate when reparenting is
> taking place during a clk_set_rate(). Maybe we could add something like
> "(except during clk_set_rate())".
>

I have clarified the description in v2. Thanks.

> Regardless of this, it's a good step forward.
>
> Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>

I have split this change and slightly tweaked consumer recording
when the clock is protected. I did not keep your trailer, just
in case I've made a mistake with those new changes.

>
> _______________________________________________
> Linux-rockchip mailing list
> Linux-rockchip@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-rockchip

-- 
Jerome
