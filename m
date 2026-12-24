Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798120818;
	b=WuORRtC9C37EDtBF9++bMRE8pxKtKxgS1kGus+k43TnDB/s/bX0oHuxC89bS/vL0Kww5
	 02JjU8B7gWKndocxaalkcNO2r6NLcINaz+A0I7FcqvJ7YiBd2SOP5phkcvAOlnuZUbxUX
	 eNquvPqdcL+V+nlLa9E5QqX4K2ER0vDziYqSmnaunBHi6BKtgNCC0xDar4OtHvneaB3YK
	 AcLt7jtPaHku7SWZ4LkbGiilZg2+Z91TxZkaCiqDUz/6rQDGVuWrduVrCc0hkTz+2Aful
	 JSih5PI8eC5/E0WUhlHhQUukdozeYDG9MsSPqt1hHDfwGNLK3c+eRFTh0KeZm5bt+ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798120818;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:X-Last-TLS-Session-Version;
	bh=z7Pbr1vmqfsSBG190LSpgE4dlVX/j/5wwNeGuhxHP6w=;
	b=glBuCK+wwuU+wDWmVSPGJbZ7/ArR8PNki0d6+8Rbp4bhTDNkg6lEYYEc1+KEm9/aBFxD
	 8x7bcHvro6B7VJb8MERYGBFqOYL6Y+M9muDmcDhV7u14R/lnM3t//0kY31CynWSkC2ypr
	 E7XFHaEe0oWmfSBYVMHAze+VZ7v0rXfi13F9EQXda5a3XeU0ufSBuWt+gYnhqCzR8OQTN
	 8DZEEZTuYD4C8ICNAzTef2IHWbVUvH3MXiFf9w2F6e4KYADDsRaRe07G8V2YQLTMcxfAe
	 lao2Ms8shL17meH+ssdxbfBDeUiH7imwQ0qKB1Z6Iti4FhGqLJi5VqUhvED9svv+rtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="UG6A01//";
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CADC9606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 14:00:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CADC9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=UG6A01//
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id AE96EC0D61A;
	Thu, 24 Dec 2026 14:00:14 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7E481604ED;
	Thu, 24 Dec 2026 14:00:15 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8FCC9102F1ED1;
	Thu, 24 Dec 2026 15:00:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798120814; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=z7Pbr1vmqfsSBG190LSpgE4dlVX/j/5wwNeGuhxHP6w=;
	b=UG6A01//wtakrtAVkjbyeAH/5hV3BhL/7Ke2s8SA3pm/4JIutkHHsYxYSQwjwvxfJVORhs
	Ll+mdioisoLHnOQjdSsJOlgllIUtAiZYJOK5ntciJO8RtrQkx25BFTuI3JwY6UyLpISvT+
	dlYrLMNmWOYtyH+1nKLmyrXt4MCsYiC/6AlBK1GVp1OSrfzkzNxe12LMKlX0j8Pjor13nT
	cC0iI/0DeRZ8vGkICaHxdQ9mx/UF69BTGNgPZSQSQdugdrxYp7uiZ77HcVlY0/2ibSGRtZ
	5ny9pxGBBCHx3wpZvR1WcA1TNtVRZR1hSyl3IM7NldU404dxQpLOdLD8FJNlug==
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
Subject: Re: [PATCH 5/9] clk: move the protection a clock carries when it is
 reparented
In-Reply-To: <20261218-clk-ccf-range-fixups-v1-5-3c515a04a7f4@baylibre.com>
	(Jerome Brunet's message of "Fri, 18 Dec 2026 20:05:11 +0100")
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
	<20261218-clk-ccf-range-fixups-v1-5-3c515a04a7f4@baylibre.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 24 Dec 2026 15:00:06 +0100
Message-ID: <87h5g24w49.fsf@bootlin.com>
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

On 18/12/2026 at 20:05:11 +01, Jerome Brunet <jbrunet@baylibre.com> wrote:

> The protection of a clock also applies to all the clocks above it.
> clk_hw_reparent() and orphan adoption can move a protected clock. When
> this occurs, the protection stays on the old parents and the new parents
> do not get it:
>
> - The new parent can change its rate while the clock is protected.
> - The old parents stay locked.
> - When the clock releases the protection, the framework gives the
>   warning "already unprotected" for the new parent, or removes a
>   protection that another clock has on it.
>
> clk_set_parent() and clk_set_rate() do not move a protected clock.
>
> Move the protection in clk_reparent(): take it on the new parent and
> release it on the old parent.
>
> Fixes: e55a839a7a1c ("clk: add clock protection mechanism to clk core")
> Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
> ---
>  drivers/clk/clk.c      |  6 ++++++
>  drivers/clk/clk_test.c | 58 ++++++++++++++++++++++++++++++++++++++++++++++++++
>  2 files changed, 64 insertions(+)
>
> diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
> index 816a1d4dac6f..e33f99c29f9b 100644
> --- a/drivers/clk/clk.c
> +++ b/drivers/clk/clk.c
> @@ -2140,6 +2140,12 @@ static void clk_reparent(struct clk_core *core, struct clk_core *new_parent)
>  {
>  	bool was_orphan = core->orphan;
>  
> +	/* The protection on the clock moves with it to the new parent */
> +	if (clk_core_rate_is_protected(core)) {
> +		clk_core_rate_protect(new_parent);
> +		clk_core_rate_unprotect(core->parent);
> +	}
> +

That was clearly missing :)

Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
