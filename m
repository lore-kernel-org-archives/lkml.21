Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276361;
	b=3YeeqFQx8YD1RYQNGndpY5e41MxcaRZny6n2tluanOKMMOc6+Jzi/Fjdhoyyd2V8+3KL
	 At8V+hhek1ST+SWaiou+s6ZvTDPGPfbBvc9gp2S3hsfA6zNYvefx9vEAPrHF+oj5oYAPG
	 4sJmQo63JSshc/w/GZNdf8mymWIX9wF8qt218RvwbkPsAY8WvBK4WxvWniBqgp5Syu1vP
	 7iA9eeEH+FOsPOaHdddX3QnGTRDZp9WJ0eOKwruv6aZcil2ngfFhy8yR0OO81wefMr8mw
	 fhmMzlzWQc+5lwHLNnBtg7ls5rmhR9FxCBw+Fmch7iKYhEepD4dPvtC+uZjD3RxgR9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=nFblm2j+Kx4auxWONWnfVn9N+wpd1UA6eG2Ab9bzvl8=;
	b=pnob1x+fv3UGWqsPaKUPohmxuhOZbOIDE9fE9u/LBst8pFfiqzViSYPW0SoKKrz7bZ4c
	 qi1PP+pzkMTr7NN1TUG9x8fmUO6k1QLkNqjtEO3VJcN0WSc1peEaD79EFhFwYH102trX5
	 Qjf+6VYP0UckWByUfPCN/3VgxxxUut5zytvLbPlCJM3Q8W3nMD9mKMh8E/Uvg5UMbO5XH
	 Cb1yvKaL8NxKcp+m8Yjq6fYilIVUb4KvhLryZYJMTPOypX59FfFgQAWSah7Ic0wVumoo+
	 HiO1M9QNwOOzf+aAlO53kox67Sd1lP5vULkKtljfccsh69SpVxk89Ji7mDhGHwEWOlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Pc4ywwok;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28357606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:26:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28357606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Pc4ywwok
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c55e785b41fso458744066b.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:26:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797276359; x=1797881159; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nFblm2j+Kx4auxWONWnfVn9N+wpd1UA6eG2Ab9bzvl8=;
        b=Pc4ywwok/PUstd1tjk6zk4aIylbvUBxMWcReseIX6sxF5Lv401RRSpAKNSorQUXKbi
         sWGXeS1dOxw4JVzGlkKd87wyuHlOZjEv79XcXpUnMAjF36nDUwu6gUNUgCy7jXHVwsOt
         dEtI3gH4hloVLWXJXbV1biqH3XPeKxLwhwBQo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276359; x=1797881159;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nFblm2j+Kx4auxWONWnfVn9N+wpd1UA6eG2Ab9bzvl8=;
        b=QTRbhaKHkNnw1QpDAZDyEby0HQNhlwOwror13QwxgAKsUd4JzyxZegd49AQLgTHoFY
         db6Zix/PmvapEEeUK/xLFyjgkVoSMm6O5TKPeHDN4w0oZ2+Lr5T2MsfIS6sXr3wHd5XG
         qXDrrVuEOITvpDDtIymRtqq0IBbPIh1PS+hXewKZcyeunpoBF2bbNYgYHfYDqDriQ8+A
         qeyhzdA9hXs4rAAYR4kaT/SaDbII6e+mlwhUPDAPImqVX6dFdptwVOn+27kpKKMTwZgx
         eH2xis+UvqQJA0gYKdKvLPs8ZxxA7I0kt1vtdFhyzEMbEsA0quzstvz8CO0IiUygbQnM
         YBIg==
X-Forwarded-Encrypted: i=1; AL+hErGP3qccGlrz3rqa0ZdT6pg1IJdz8aTAv9+MRXDAY1m1JfPg6kc8+rXdb2yb2cuaCeO35fjURDs5GpsmjlI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7hYDnUWCKf1kjDHaFD5wljPoqvsSisQvm0VkWBuRUFT5N/ApI
	LBWpHMOf/eQWmHBVSh9q+cSrzbAG1ZCryq5JWli50mj33+xKnfRtsjf0+6wNM0xxLt4auUHLMw+
	EVfowa2Q2
X-Gm-Gg: AZFdTZeqmZEo1fEPTws6ZOpjSYtAbH8szX70z1I7nwbYEoGPysxIDltpbTT6xxJBtSQ
	2FeaBCdO0qxzDrjff2IyRwY0egrAmtkfsGM20m1Ln9xCCX7kvbN5JUwgRevL+EGP+GMKNWkwosz
	XAUb7XejK1tSqnNVXu/iRrKnxGqFy7LxyoMrIR8yHgF5j8pK+ZkIPPclXSxxLPRaf/oZySeJM7O
	27FxZNAp4xPxxIx4SDZ7+LlbY02LcrdKOAV39ayOAxhXiU436+/hJj/hCQm02upaMNqN8QnwM7I
	RILAbGNtBfw+8apCUHSYNQNXLmW0H63uMPhYDQaAVcnXKX5JxVh8P7nDfTx8V1gr1rhxITQpw9F
	YpQczxYmIWZwjLUQ9F4x9PK0Rvj/IVn8lAp5PUXXAqKsCvLmE/wpflN7c8Wbg/cBsiL/3U0p9uS
	V1jrcOuuLRT70oJXM29M4RgnQJI8CR6F7Z2/7t4N9Zx6mwf0ZNyAYfg4iQmE7O2dkwagECnsHFv
	J+tUc8HZjXu4AHlGpuYi6AWfhSyqcSlumTdyAcSf27I1k02t6W6TChCFwSlZn5Wk0oBYP4M2AUQ
	kDcKSFTHbO2UFvetn7I0/X5SfnLP2RgXjd/HHD2rOqWcSonyrTBy44x8LZTTbwHbENoRILM6bfX
	wE4unmy+XnQkgmA==
X-Received: by 2002:a17:907:3f24:b0:c55:8a36:5c38 with SMTP id a640c23a62f3a-c564b32312bmr2321266b.11.1797276359506;
        Mon, 14 Dec 2026 11:25:59 -0800 (PST)
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com. [209.85.221.43])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c560181710esm218020866b.81.2026.12.14.11.25.57
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 11:25:59 -0800 (PST)
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a357b1c649so2256273f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:25:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGDm0f+6gb159fUKnGkWi6MSnqS5wpCfmckSCopzW2n2RNGSOE67TzUsPsLiq6owOZB6jTAxHxiBYmgYRQ=@vger.kernel.org
X-Received: by 2002:a05:600c:4704:b0:4bb:e306:b046 with SMTP id
 5b1f17b1804b1-4bc34d696f7mr150957895e9.27.1797276356627; Mon, 14 Dec 2026
 11:25:56 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211025619.3129204-1-dianders@chromium.org>
 <20261210185604.v4.4.I5cef580a62c86ba6c3465ad336fa509afbdf1476@changeid> <84b1f79e-b57a-4ed0-aea5-54b678da4032@linaro.org>
In-Reply-To: <84b1f79e-b57a-4ed0-aea5-54b678da4032@linaro.org>
From: Doug Anderson <dianders@chromium.org>
Date: Mon, 14 Dec 2026 11:25:45 -0800
X-Gmail-Original-Message-ID: <CAD=FV=WMaJm+brn6XhR_EdfJ_6YKDVrBchmOJmHei0Gv54eOqQ@mail.gmail.com>
X-Gm-Features: Aa3M54rQjrjpWkfCgMy4ggdRXfGH71_co82Yu8GYrUptY0DvI4MscxiON-aGNFE
Message-ID: <CAD=FV=WMaJm+brn6XhR_EdfJ_6YKDVrBchmOJmHei0Gv54eOqQ@mail.gmail.com>
Subject: Re: [PATCH v4 4/4] mailbox: goog-mba: Introduce the goog-mba mailbox driver
To: Tudor Ambarus <tudor.ambarus@linaro.org>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Joonwon Kang <joonwonkang@google.com>, =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	Subhash Jadavani <sjadavani@google.com>, Lucas Wei <lucaswei@google.com>, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	Brian Norris <briannorris@chromium.org>, Peter Griffin <peter.griffin@linaro.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Kees Cook <kees@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, linux-hardening@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
	Juan Yescas <jyescas@google.com>
Content-Type: text/plain; charset="UTF-8"

Hi Tudor,

On Fri, Dec 11, 2026 at 8:29 AM Tudor Ambarus <tudor.ambarus@linaro.org> wrote:
>
> Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>
>
> A few comments below, none blocking.
>
> > +static int goog_mba_rxq_send_data(struct mbox_chan *chan, void *msg)
> > +{
> > + struct goog_mbox_info *goog_mbox = chan->con_priv;
> > +
> > + dev_err_ratelimited(goog_mbox->mba->dev,
> > +    "%pfwP: Cannot TX on RX-only queued mailbox\n",
> > +    goog_mbox->mbox.fwnode);
> > + return -EINVAL;
>
> maybe -EOPNOTSUPP?

Makes sense, switched to `-EOPNOTSUPP` in v5.


> Either way the client never sees it: msg_submit() treats every
> send_data() error as "retry later", so a refused message stays at the
> head of the channel's queue, no tx_done() is called, and a blocking
> mbox_send_message() only returns -ETIME after the timeout.
>
> I think the core should fail messages the controller can never send:
> keep retrying -EBUSY, plus -EAGAIN and -ENOSPC which some controllers
> use for a full queue, but drop the message on any other error, report
> the error through tx_done() and a blocking mbox_send_message(), and go
> on with the next queued message. I can send a patch if that sounds
> useful.

Yes, that sounds useful. Right now a permanent error from `send_data()`
silently stalls the channel (blocking sends just hit `-ETIME`, and
non-blocking sends get no completion at all), so failing non-transient
errors back to the client and moving on would be much cleaner.


> > + /* Start with all interrupts disabled and cleared */
> > + writel(0x0, goog_mbox->iomem + GOOG_MBA_CLIENT_IRQ_CONFIG);
> > + writel(GOOG_MBA_CLIENT_IRQ_STATUS_MSG_INT | GOOG_MBA_CLIENT_IRQ_STATUS_ACK_INT,
> > +       goog_mbox->iomem + GOOG_MBA_CLIENT_IRQ_STATUS);
> Sashiko flagged this on v3 and again on v4 (part 4 of
> https://sashiko.dev/#/patchset/20261211025619.3129204-1-dianders@chromium.org):
> the startup ops deliberately don't clear MSG_INT so pending RX messages
> aren't lost, but probe does, acking a message the remote posted before
> probe without reading it. Clear only ACK_INT here?

Right, clearing `MSG_INT` here was defeating the startup logic for any
message posted before probe. Changed `goog_mba_mbox_init()` in v5 to
clear only `GOOG_MBA_CLIENT_IRQ_STATUS_ACK_INT` (interrupts stay
disabled in `CLIENT_IRQ_CONFIG` and via `IRQF_NO_AUTOEN`, and TX queue
mode keeps `MSG_INT` masked in both hardware and software).

Odd that I never got the Sashiko review in my email. Maybe Jassi has
it turned off for the mailbox subsystem? Thanks for pointing me at it!


> > diff --git a/include/linux/mailbox/goog-mba-message.h b/include/linux/mailbox/goog-mba-message.h
>
> > + * 2. Queued RX mode (google,rx-queue-payload-words):
> > + *    Exposes a single receive-only channel backed by a hardware circular queue
> > + *    of fixed-size slots. TX is not supported (send_data() returns -EINVAL).
> cut
>
> > + *  completion before sending regular messages; violating either ordering
> > + *  requirement triggers a one-time kernel warning and returns -EBUSY
> > + *  from send_data(). Setting @init on a non-queued mailbox is rejected
> > + *  by send_data() with -EINVAL.
> The comments might let the reader think that the core does something with
> the failed, but it's not the case as per my goog_mba_rxq_send_data()
> comment.
>
> Maybe add a short paragraph on the overview and refer to it from both places,
> e.g:
>  * Refused messages: a message the driver cannot accept (TX on an RX queue,
>  * @init misuse, wrong payload size) is a client bug. The refusal is not
>  * reported through mbox_send_message() or tx_done(): the mailbox core keeps
>  * the message queued on the channel and may still transmit it later.

Added a "Refused messages" paragraph to the file overview in
`goog-mba-message.h` for v5 and pointed both places at it.

Thanks for all the thorough reviews and the R-b!

-Doug
