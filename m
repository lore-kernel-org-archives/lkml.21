Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006584;
	b=nKySZDKvM3Js3xUiDRR08p7UHCcnWEJQW8saihQtivDfDkGI0O820CFXr/sPrmvdesCf
	 dkzkKD7KU2g7fD0tBqXijEoF2PP4jzgCI46wImRb6M0dsICQjg5wjK+HBwJ3Ny1OHJx5i
	 /yGilXcuNKNou6nAEkgCaaFVw0KHyZB7qA1InLomMWZrj0yVAcEvoqERdt8fJM6YZAiz9
	 hSuVX+Rknlrja/w77QW/2mj0gtcxhh3aBGY2O93Ycgg2xD1eEUwnurBSHFErL/UuhffD8
	 HyDYl6PfU99yu0Jc2Ns0n9e3Dwhljzzsm4m4LB6xnGOiTbtn/pFuQoryLubYbrD3LXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+blxTaKbmTxdHg3FaltMf296XX54d03qD/42Yw7HdRw=;
	b=AjmHUcpAKF9HvLcrBWLdxxNfhESAVs3Bvmb4kM30Hdd2lTuTjoSntzqRJXM2Fu2vySSE
	 ZiM2p7SCGs1TDnsYNkc3Hb5iEdTWVFwEKoSXUV6DlTtClT7AaYO2+kJrz61vY97/1SdxU
	 WqP+UdjEZj6k+FRsQ8iW6mJrRVuzpXcSfCwUQZyUgV+HlIE42iIVhO45fP9h2LmJVDZeQ
	 Q2ViJaPbHhMrPzwkdgO9SKAYkp5iAkLQFprvC0LX5f843gicjVgJfOUVNYQ55MgsV98d5
	 L4jdDQsEAiWzBel08oijhq8ORqyAijx2/ClPMKVQcqof2WgvvrR300OwYZAwJHSxW7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cTyh4wef;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30752606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:29:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30752606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cTyh4wef
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so11294125e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:29:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797006581; x=1797611381; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+blxTaKbmTxdHg3FaltMf296XX54d03qD/42Yw7HdRw=;
        b=cTyh4wef3/+9IOilXmFqfrYaUMTdkRa/5CNaU4J0psqZ9+uHAbFE4gxwMJDsCnJlWp
         +5Jk1nvhmXri/t7MXtYYKLIofETb+VbttAlHc+iBJIZ+YJTEx7b9ehUV2lDCQ4hLBIhQ
         Ajci0l3P2lvJlYWwV44OZD5sIk1TKClblPMBSmKLx4yybR/5wmQwatXBmSsIjZ+w358M
         ENau1ABgQB68IklwPHG+brerFAoF/Afil96VaRUAj36RMa6odZbTkDh+x4rBLQtsfIv7
         O1fhp2VPfHdZNdn/qkRHQvELQqtxWYPZ49lVhVim4RjpYXOVA3MWVDKauf5klTaG99kQ
         04+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006581; x=1797611381;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+blxTaKbmTxdHg3FaltMf296XX54d03qD/42Yw7HdRw=;
        b=nAftnMuStCxokbxMv8nHg4ARYdsD7JSVCaWtKZB8Bfc2XUYr7vWGuHziLu72DKvW7R
         YjrsGfRlaXnCj4onxlJXmyq6Wz8fzVwvu3daljNpTIQa9fL1d4PfLSq9ZX3l5M9UzmFV
         vHBYHwqRGeFzClwcW7LZSYzX/pS2CPMUffxqOyVugt0dMKTeC0tuvZh0fWu12kL1Vitc
         K5kMRLCUCkoeNhJHuMAT/FfFm6N9Jfc+yTYiZ+F/JfLCHPniW5FCXOcBSSn9Hf8DT7lI
         4Dqzlw6p07r3CJv2U4tgDWL0g84NpeBxv5iPSXJDoKvxMgyZaAfml2D/eDt1avZgYr73
         Zing==
X-Forwarded-Encrypted: i=1; AL+hErFux6qZpmWjqJitrPC/Wal6ctN2sHqPpSjmBxilukZKQhsQ0WEpakPdxLNExmJSXcrEO8fWauvhmcWZVXc=@vger.kernel.org
X-Gm-Message-State: APuU4Z803+1fabtp35R9KuOoOP0pGVBrPz/aUe6h3QrJEDk4Oyboq2lA
	bThSezZygxUlgFw0qrDK61J+5ywFbLf0BHPCGbztq4qPHNyRjuKGf5TpZ0d85U7O87o=
X-Gm-Gg: AZFdTZc9yvcaUqB+e3jI6Fk766O2w0Jpjo5u7GOjWfypkaVf8AYoUZJCFpwnYj5JOBW
	uZMG5OuBTazWCUTKMhDKHxqHEuxubJD2O8sZPT91j81lFbuCuf7ufOjhT471C8Y+/joijWmvSts
	cwYGemZDZcz//s7PeGfcJnUSDYSoz+l316kKodWphigZwLkvCFY8pCcRFF5M2ZH+qKTU3tQ9Dwp
	1SqNmENtRBhTbDfsF526DZuDHdk6KedjyO3xIqoaAkKDuz7LNbC6JkyGODEyzPEC5IawSdPI/dp
	fDT8ah12DRFWJ0s3+9uFPAy7Lh44r18gxN08arHyP9qIpnTn+Eg5F9XhurisTFQHyxfnN2q0t0E
	2xsKXl1y3zJXOGAL+0VCxOAfiTH7grbNkMZPqq2Nksl7GGRSoy3MLTLp4ecgNLrrvbqWtSBjuSG
	YNhBPxF6k45TsGKM5j3QPKd3zRnzSFL7gLgA3ZDMtBnA8ZDaEsCQyn/eXmRoM0247nRj2DhWoN8
	+No7/6l/UhsCIzJrrKTnVWCusXrSivACbUparrwB0hA8NC36oJf3BGTtn+NV8gqgFH0lpnZzd3Q
	US2IupDIM3fzysh3oTpTyz6LR1rvm6eC42JC9g==
X-Received: by 2002:a05:600c:6995:b0:4bb:d46d:a400 with SMTP id 5b1f17b1804b1-4bc27a47310mr64536645e9.25.1797006581309;
        Fri, 11 Dec 2026 08:29:41 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34290bd2esm7108966f8f.47.2026.12.11.08.29.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 08:29:40 -0800 (PST)
Message-ID: <84b1f79e-b57a-4ed0-aea5-54b678da4032@linaro.org>
Date: Fri, 11 Dec 2026 18:29:39 +0200
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 4/4] mailbox: goog-mba: Introduce the goog-mba mailbox
 driver
To: Douglas Anderson <dianders@chromium.org>,
 Jassi Brar <jassisinghbrar@gmail.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
 Joonwon Kang <joonwonkang@google.com>,
 =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
 Subhash Jadavani <sjadavani@google.com>, Lucas Wei <lucaswei@google.com>,
 =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 Brian Norris <briannorris@chromium.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, Kees Cook <kees@kernel.org>,
 linux-arm-kernel@lists.infradead.org, linux-hardening@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-samsung-soc@vger.kernel.org,
 Juan Yescas <jyescas@google.com>
References: <20261211025619.3129204-1-dianders@chromium.org>
 <20261210185604.v4.4.I5cef580a62c86ba6c3465ad336fa509afbdf1476@changeid>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <20261210185604.v4.4.I5cef580a62c86ba6c3465ad336fa509afbdf1476@changeid>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi, Douglas,

Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>

A few comments below, none blocking.

> +/**
> + * goog_mba_rxq_send_data() - Mailbox send_data op for RX queue mode.
> + * @chan: The Linux mbox_chan structure associated with the mailbox.
> + * @msg: Unused; TX is not supported on RX-only queued mailboxes.
> + *
> + * Return: Always -EINVAL.
> + */
> +static int goog_mba_rxq_send_data(struct mbox_chan *chan, void *msg)
> +{
> +	struct goog_mbox_info *goog_mbox = chan->con_priv;
> +
> +	dev_err_ratelimited(goog_mbox->mba->dev,
> +			    "%pfwP: Cannot TX on RX-only queued mailbox\n",
> +			    goog_mbox->mbox.fwnode);
> +	return -EINVAL;

maybe -EOPNOTSUPP?

Either way the client never sees it: msg_submit() treats every
send_data() error as "retry later", so a refused message stays at the
head of the channel's queue, no tx_done() is called, and a blocking
mbox_send_message() only returns -ETIME after the timeout.

I think the core should fail messages the controller can never send:
keep retrying -EBUSY, plus -EAGAIN and -ENOSPC which some controllers
use for a full queue, but drop the message on any other error, report
the error through tx_done() and a blocking mbox_send_message(), and go
on with the next queued message. I can send a patch if that sounds
useful.

cut

> +	/* Start with all interrupts disabled and cleared */
> +	writel(0x0, goog_mbox->iomem + GOOG_MBA_CLIENT_IRQ_CONFIG);
> +	writel(GOOG_MBA_CLIENT_IRQ_STATUS_MSG_INT | GOOG_MBA_CLIENT_IRQ_STATUS_ACK_INT,
> +	       goog_mbox->iomem + GOOG_MBA_CLIENT_IRQ_STATUS);
Sashiko flagged this on v3 and again on v4 (part 4 of
https://sashiko.dev/#/patchset/20261211025619.3129204-1-dianders@chromium.org):
the startup ops deliberately don't clear MSG_INT so pending RX messages
aren't lost, but probe does, acking a message the remote posted before
probe without reading it. Clear only ACK_INT here?

> diff --git a/include/linux/mailbox/goog-mba-message.h b/include/linux/mailbox/goog-mba-message.h

> + * 2. Queued RX mode (google,rx-queue-payload-words):
> + *    Exposes a single receive-only channel backed by a hardware circular queue
> + *    of fixed-size slots. TX is not supported (send_data() returns -EINVAL).
cut

> + *	  completion before sending regular messages; violating either ordering
> + *	  requirement triggers a one-time kernel warning and returns -EBUSY
> + *	  from send_data(). Setting @init on a non-queued mailbox is rejected
> + *	  by send_data() with -EINVAL.
The comments might let the reader think that the core does something with
the failed, but it's not the case as per my goog_mba_rxq_send_data()
comment.

Maybe add a short paragraph on the overview and refer to it from both places,
e.g:
 * Refused messages: a message the driver cannot accept (TX on an RX queue,
 * @init misuse, wrong payload size) is a client bug. The refusal is not
 * reported through mbox_send_message() or tx_done(): the mailbox core keeps
 * the message queued on the channel and may still transmit it later.

Cheers,
ta

