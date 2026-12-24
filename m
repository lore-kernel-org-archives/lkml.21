Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119305;
	b=HQkhVQQaY6l1HP1ukbdTeEjD+sSDwauzFXNW9vOVRoA1y6Pd1BeNNPc4MLM5/0lKVJyg
	 d7ytKxU2oyj/AAlHQ8uErKACyPA/7Cm1HKMKNT9ya9WdNWqtdV+NfBKqL9xjn8CEiEOdY
	 D/IOukai0bwCWtseZFKTW7Cv6LbYP0QGNowv4qdnhIEI6bWUQeQGSU2iWxDrxMWS7Vzv2
	 8HweVaxRuW4gQkuLKnwNYmWBxHLwcg0o79Uk4/kijglApePvNTsuZdow7dl64ZbjBt2+H
	 CNqSDLCNmCQX53s6duiXrFDeCfj3U72wusFMxHT6dtjeIpUs6LCh6jKfbLOhniN58HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119305;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:X-Last-TLS-Session-Version;
	bh=4L9KOlANj8ugbmDmypcFDhGNOH2bW0gx8akPTivLczA=;
	b=Cg3BU0Dtqp/0RGy50FaSgn7k9r5nytz9mVWHZOxDAVZH4SpZQHLCcKvV5xHS1T2L0oey
	 ACNzry3/SpKIqYcN7p58EiChzdyWOwmlWU9W7cTEO9lKy8tpAa/FH+Ai61exbmz5H3T3M
	 CwxmhqRs4MJwuMRtyIfeBU3qAwCQQeZJPL+bttaBKiLVjtZjsxOae6/ZIjmTNMXdj0wj1
	 7uEazS3L3klNYXFwx7Ys5cCIsEGNjuFiL4YifgyCOCt+i7C5diQIWRLoEmq278RHFpfAY
	 KuaRlisuP7HsL6qoR7kXmloccDuh2QfuXTRz/1KAfHNVpukTcn5DAkmw9sdpJfSg8Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=DkDRo2DQ;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22A3A606A327
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 13:35:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22A3A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=DkDRo2DQ
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id C91A8C0D61A;
	Thu, 24 Dec 2026 13:35:00 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8D81B604ED;
	Thu, 24 Dec 2026 13:35:01 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2EB57103C1A89;
	Thu, 24 Dec 2026 14:34:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798119299; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=4L9KOlANj8ugbmDmypcFDhGNOH2bW0gx8akPTivLczA=;
	b=DkDRo2DQHbC2Vztpb7Ol8U82IMGSFAmiYTS7gp1D+M5502bmeecr6rbHnBKeWVubzrC67s
	oLdsepjqTGaCnZ9wTjUYPHUs+AWpj//3JtVeh8i6pYuI7u6Xay6y/DhsyaTfJLNbQbF7Cx
	FvYUUQi8QU9Lygq9s+tboUbPofVOtxWo7JMKgSsh6SaB7e05/ixjjLc7tmBTHBzIpAUwhT
	LAOnUQa9riPgcbIpjmH6YobM1vHV92XrA49DZuqi4Ng/JwlCw40u/mygqlPLM3pZzH7oo/
	vgqF7Z7Zd3KlAYo7NtJZA/RTg6FRMKQIarqcCM1HjdVDLNwAc/YvNZBD5hWOow==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: Stephen Boyd <sboyd@kernel.org>,  Brian Masney <bmasney+clk@redhat.com>,
  Jerome Brunet <jbrunet+clk@baylibre.com>,  James Hogan
 <jhogan@kernel.org>,  Mike Turquette <mturquette@linaro.org>,  Michael
 Turquette <mturquette@baylibre.com>,  Krzysztof Kozlowski
 <krzk@kernel.org>,  Marek Szyprowski <m.szyprowski@samsung.com>,  Ulf
 Hansson <ulfh@kernel.org>,  Sergio Paracuellos
 <sergio.paracuellos@gmail.com>,  Heiko Stuebner <heiko@sntech.de>,  Neil
 Armstrong <neil.armstrong@linaro.org>,  Kevin Hilman
 <khilman@baylibre.com>,  Martin Blumenstingl
 <martin.blumenstingl@googlemail.com>,  Jonathan Corbet <corbet@lwn.net>,
  Shuah Khan <skhan@linuxfoundation.org>,  Randy Dunlap
 <rdunlap@infradead.org>,  Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
  linux-clk@vger.kernel.org,  linux-kernel@vger.kernel.org,  Stephen Boyd
 <sboyd@codeaurora.org>,  linux-arm-kernel@lists.infradead.org,
  linux-rockchip@lists.infradead.org,  linux-amlogic@lists.infradead.org,
  linux-doc@vger.kernel.org
Subject: Re: [PATCH 2/9] clk: only set req_rate when a consumer asks for a rate
In-Reply-To: <20261218-clk-ccf-range-fixups-v1-2-3c515a04a7f4@baylibre.com>
	(Jerome Brunet's message of "Fri, 18 Dec 2026 20:05:08 +0100")
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
	<20261218-clk-ccf-range-fixups-v1-2-3c515a04a7f4@baylibre.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 24 Dec 2026 14:34:47 +0100
Message-ID: <87sdzm4xag.fsf@bootlin.com>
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
X-Last-TLS-Session-Version: TLSv1.3

Hello,

On 18/12/2026 at 20:05:08 +01, Jerome Brunet <jbrunet@baylibre.com> wrote:

> req_rate is the rate that a range change aims for. It must be the last
> rate that a consumer requested. Currently, this is not always true:
>
> - At registration, req_rate gets the current rate of the clock. A
>   topology change also writes the current rate to req_rate. Thus a
>   range change can move a clock back to an old rate that no consumer
>   requested.
> - clk_set_rate_range() records the clamped rate as a request. When the
>   range becomes wider again, the clock does not return to the rate that
>   the consumer requested.
> - clk_set_rate() returns early if the clock already runs at the
>   requested rate. It does not record the request, and an older request
>   stays in place.
>
> Record req_rate only when a consumer requests a rate: clk_set_rate(),
> clk_set_rate_exclusive() and debugfs. A value of zero means that there
> is no request. In this case, a range change aims for the current rate.
>
> A topology change now drops the request of the clocks that it moves.
> This replaces the fix-up done at orphan adoption.

 Nice.

> Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
> ---
>  drivers/clk/clk.c      | 55 +++++++++++++++---------------
>  drivers/clk/clk_test.c | 90 ++++++++++++++++++++++++++++++++++++++++++++++++++
>  2 files changed, 117 insertions(+), 28 deletions(-)
>
> diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
> index 4feffd45244c..c8ab47762194 100644
> --- a/drivers/clk/clk.c
> +++ b/drivers/clk/clk.c
> @@ -79,9 +79,9 @@ struct clk_parent_map {
>   * @num_parents:       Number of possible parents.
>   * @new_parent_index:  Index of the new parent during parent change operations.
>   * @rate:              Current cached clock rate (Hz).
> - * @req_rate:          The last rate requested by a call to clk_set_rate(). It's
> - *                     initialized to clk_core->rate. It's also updated to
> - *                     clk_core->rate every time the clock is reparented, and
> + * @req_rate:          The last rate requested by a call to clk_set_rate(), or
> + *                     zero when there is none. The request is dropped every
> + *                     time the clock or one of its parents is reparented, and

I don't know how precise we want to be here, but while I understand what
you mean, I believe we do not want to reset req_rate when reparenting is
taking place during a clk_set_rate(). Maybe we could add something like
"(except during clk_set_rate())".

Regardless of this, it's a good step forward.

Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
