Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668586;
	b=vhjOoVpG9Z0B5yCewbA1b8UXvn65CH+C3KcCOROUGKzqgTm8K8T+DOzPRKIUInMKKbGg
	 DhezZSkY619jk04exBzDRLGSENQj/TEYmc814uYuiVzo2GgxVxxckwoS12haLA4ADbJW1
	 guCo1GusRE1F5hMYM3KrUCgsqAgeMDc1raWSzjOhwviBg04yfcFsW6TzkJEk3CJ1hnNiH
	 H0AjYjbav5NFjhnEUce8KQM5Er+77WHVbAzj4Q5rGeGJVf+kLcXeFj+UXIYXmeKp5/Tng
	 alKPS1nI9GqWcOA5D92hnjAjTEImi5tEPGQ3JJQNfVVLquVwvuYNj/4XJmSCck86MlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668586;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=vVUscYcAskJiyn/3NoLtDuP5s0YrBcpBw6ZIVFyqogc=;
	b=YjvvxJ9ZkyOk05ed19jvdojAJtT+KFva8f6cXny4+rIGnOTboCbVgES5cwUFYlSkRKh6
	 nwuRQbCoA4chdbg5/v4IKKBYzW2OhO3E+mBkW2jxVaGkYcI4YIMOU6Us7NTZMZTKJcjxO
	 FZbzr1bCWIY/UgMSo1hMsRvW23XYF4d9W1KVWxtZ+0la9uSvRQy7av9WcIwIPmfo6QO2B
	 QR428DlGRiDTW2gzzRxEiaohKfUYYLIlbPzs6PZd+7H+ExHENf48mj+myVtqQvjjVRul/
	 /j1S331X5krzlsRMoydO0NJcg6a4c9oYuzm/CEkAw59Fs7TS3yr/gnVeOcKti/YXKFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=squebb.ca;
	spf=pass smtp.mailfrom=squebb.ca;
	dkim=pass header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm2 header.b=kdTnY5Fp;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=XTUZig3m;
	arc=none smtp.remote-ip=202.12.124.150
Received: from fout-b7-smtp.messagingengine.com (fout-b7-smtp.messagingengine.com [202.12.124.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF960606A32F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:36:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF960606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=squebb.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=squebb.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm2 header.b=kdTnY5Fp;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=XTUZig3m
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfout.stl.internal (Postfix) with ESMTP id 3D00A1D002BD
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:36:25 -0500 (EST)
Received: from stl-imap-02 ([10.204.2.93])
  by stl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 13:36:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=squebb.ca; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796668585;
	 x=1796754985; bh=vVUscYcAskJiyn/3NoLtDuP5s0YrBcpBw6ZIVFyqogc=; b=
	kdTnY5FpyXbNSqoXP9JqzqDAywKinfqVNjBiYqRRsgMFYELDSlhabtPZxoXKPkOv
	Hr8soJ5/XfJSnvn4l7ZlEKyofw9CGXrUcmbXmdsiLVqOnG8V4xZ7J0yGumzSL72z
	B3Z6dZUqq8LRwHz3HNTwTWouerDBHv8D9V1B5MCZnkjxcgwaSBUB54mA7/r5bjTb
	bYFiGH2KC5iFlpV0xXt49kjHJfHVQin6cIjc2hzIJBH20f3836aex4JLPKYWVYB5
	f8FB6ceBVGuiDylQsQTEeTggBuGvSwT9o0nzOwdz4eAni215yfA7AWdG4noePiFd
	G7+y7UlgF/jLX42CxUDdfA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796668585; x=
	1796754985; bh=vVUscYcAskJiyn/3NoLtDuP5s0YrBcpBw6ZIVFyqogc=; b=X
	TUZig3m1SnZRoNweTkQzMy4xQbBv7k9KVl/2VIozgBr4yQ3qrPnxZJl+2Ud199bQ
	CKJwQXm4lFlPw9EnNSfX5ocX+V+klIFVq1zvzjPceuB6JTeEFum4SHLrLzKNa8PL
	eDIOCxDunmbCRWT7jCIdZseP78GC3UtJhTKuiFob65Hx04JOH16M3y3EaCZG/mob
	/K+nhsoKlE4V4VjRUe2jtrGbO+df3/GdlWST/WqEgRUQIOqkvyrhpz+FyisDU6Au
	p1cDzNjU+/am20TcOmv0lCE39J6GKywHViamKM/2DsF9kvNfiPgi4EwTS4Kyprn0
	SHsedeEQuD7i+MZVuh/3Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=squebb.ca a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796668585; d=squebb.ca;
	mf=PG1wZWFyc29uLWxlbm92b0BzcXVlYmIuY2E+;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:ZrMxxRErbzm/hXdNoQbx+2X+c/orG0Vp+cyZsSuSoVFz1iH
	ICrdeYjtuoUqAs3C/Q+veR4fAK5+meS13ajoLnw0NGT4C9/HJs25NNC/Tc2lKQlj
	jvIP0C9Q8hkbAlaZHlxzNA0vq36Z22cJrZ+fDfkRwo5//O6cBvJ01WBBBotxln4O
	w03n/U4ZKIs2A44ih3tcBcOsA6TnfnAFbjvih5aQJPcISsdUwgGwDpL8OIXJvA7Y
	ToYMdtJZm1CXO2bumknWNvCLD/JF6Dql0TE0Bzj0CNgfxC6jC0nyV4t7U6D1AN04
	Dbss5tN0VTCKx78eOtjPIg4pFpkX0psib3BwaGQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:a0ipyRUyus0C8+WAFk4U6R23sh4/hJyEje3R/dFAHfg=:OSIQsqpY90qweeAPJi5v8uRYOXjkdvuE13A5CYjWh5k=;
X-ME-Sender: <xms:qPwWawC0vH1-3FvNh8cIVpbcrg4g-R38ISREN8MVeWMj0OjguOPzPQ>
    <xme:qPwWa9V3n97rGuecQAl7q0j_aOZwe3NOvA7t-a8xgDea-82x-3WCSe9zSpR1Y9xvx
    X_9e19s2JGgMlszAsBQ5f11BE6zzD1ULZDYiv1rrdjLCT-FHJgPsHs>
X-ME-Proxy-Cause: dmFkZTEOJips72uwiVsRz/sCi572KXZ+JIoPwISkGmwQA+Ca6ARJGp9ElCAlRIwOIjBoq+
    1emrACSocMNYzBTGR6NBb5j51yFI1IIJlRnaCrZp0yVccBeSxHhJ1RlxJIOev20Ysf+TWo
    FfpGvUccpkkuEFty2oP40CnIVkqTkUq4BQQAs7+7Q/R4RrW4IJqCPJkRxxw2/pdHeifQKm
    Q4Nev9LEoqmN/8+ACbOqfZQ5D7aSVEYjKAFk6J1IHbtFf4zjMpNM7QIm5sdy1JWBnf7rCy
    lzlBXOe6nTaD/xJ2ypJfhTUDkFpYElx3w5/W80VNwWkAdrah6SZoYiVG5/I8aUwIuHTdo+
    RD/6au6J593fX8+sDvHuA7PvJUudnn/pmAfergPBsFgJ8Yc4Y4Y/KpB0dFk/nt+UJ+6l2t
    24wHUOFA5Yv+E1FcZwkbY7nkuzsdE6ptLLs6/IV9ws89+97O/gRvr6vV86vfG3/fFTU33j
    5b1SIQzKK+j6vdB3f67HOm/aBKziL1Aaj22RxHs4KXB4ggA/3nHa6YGiAk8KvuzGXuAg8V
    K3CG1YOSTAeX2N7Z5MAOHGSVkKrWSDZubadb2Ya+/lfXKOa2T7o7v6C1+4I9WHvMvdHH2j
    7eDcuvRaVA9nQ+HHhaLjx0Zc80ldjiBEMb2oSgL2Fcumqn7U8QnPmZ1lYtlg
X-ME-Proxy: <xmx:qPwWa_9H8d5mky5FM7CyM1TsqjD6vlbve6OWEPlty2KlAkc_33Iotg>
    <xmx:qPwWawp3C0IpCCO_kZ07dk9tgm1QCaanZA8qNDoGKC330xJJs8SqgQ>
    <xmx:qPwWaxTbjFY-37XirQoXI4kuzFdHg9alggPamNVtiu4A4_53aYs6rA>
    <xmx:qPwWa7P13sbIq8EpPkf1bhmBF9svzAW_P9M6SbWvycm1Fmpt-4yfaw>
    <xmx:qfwWa6K2X69TDfXaM9UWlDq3FzuRoCTkzJTEU24-29TxDjd5kG1CZH26>
Feedback-ID: ibe194615:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 87A742C00085; Mon,  7 Dec 2026 13:36:24 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AWDqZBJzMO6F
Date: Mon, 07 Dec 2026 13:36:04 -0500
From: "Mark Pearson" <mpearson-lenovo@squebb.ca>
To: "Lee Jones" <lee@kernel.org>,
 "Derek J . Clark" <derekjohn.clark@gmail.com>, "Rong Zhang" <i@rong.moe>,
 "Hans de Goede" <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 "platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
Message-Id: <bf3bc078-4f89-4c6d-8615-24c32d4ef64e@app.fastmail.com>
In-Reply-To: <20261207175250.1097664-8-lee@kernel.org>
References: <20261207175250.1097664-1-lee@kernel.org>
 <20261207175250.1097664-8-lee@kernel.org>
Subject: Re: [PATCH 07/10] platform/x86: lenovo-yogabook: Free IRQ before
 yogabook_remove()
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Mon, Dec 7, 2026, at 12:42 PM, Lee Jones wrote:
> yogabook_pdev_remove() calls yogabook_remove(data) before
> free_irq(data->pen_touch_irq, data).  Because pen_touch_irq remains
> enabled while yogabook_remove() cancels data->work and calls
> device_reprobe() on kbd_dev and dig_dev, a pen-touch interrupt firing in
> that window can re-schedule data->work concurrently with teardown and
> unbind kbd_dev or dig_dev again after reprobing.
>
> Free data->pen_touch_irq before calling yogabook_remove(data) so
> teardown runs in reverse initialisation order and yogabook_remove()'s
> cancel_work_sync(&data->work) drains the work item once and for all.
>
> Fixes: 6df1523fa0b7 ("platform/x86: lenovo-yogabook: Add platform 
> driver support")
> Closes: 
> https://sashiko.dev/#/bug/linux-5a6b0327-79af-4117-975f-cd362aa3feca
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>  drivers/platform/x86/lenovo/yogabook.c | 3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)
>
> diff --git a/drivers/platform/x86/lenovo/yogabook.c 
> b/drivers/platform/x86/lenovo/yogabook.c
> index ea8173200ed2..102f078f168d 100644
> --- a/drivers/platform/x86/lenovo/yogabook.c
> +++ b/drivers/platform/x86/lenovo/yogabook.c
> @@ -524,9 +524,8 @@ static void yogabook_pdev_remove(struct 
> platform_device *pdev)
>  {
>  	struct yogabook_data *data = platform_get_drvdata(pdev);
> 
> -	yogabook_remove(data);
>  	free_irq(data->pen_touch_irq, data);
> -	cancel_work_sync(&data->work);
> +	yogabook_remove(data);
>  	put_device(data->dig_dev);
>  	put_device(data->kbd_dev);
>  }
> -- 
> 2.56.1.915.g69d5ec7298-goog

Looks good to me. 

Reviewed-by: Mark Pearson <mpearson-lenovo@squebb.ca>

Mark
