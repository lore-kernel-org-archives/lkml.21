Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797672881;
	b=IieLLwonXW9zWpFy/2ysOdSRRMvqHKiWlIfmqYSdTHpBhgG8kUgO4HpklncM9ziDIWMj
	 PaWjCyUC7VtFO+T3Wc+f9VLp1VGoSf+XRHHuwy782qN7RpY7P5TRdNOVciAysnq3dkjj3
	 z4Z3oDYSNTybj6EbDWvmwy1stIBOadrYdt0f7FBN9qclBc+Ttg2uCOGEWyTLGu/3YeObV
	 1fiXKxp4E2no5WGsravHOfY/SuptU2EX1+lP0lJmPyqgaie3bZ/iviXcW+y+2uJKd3/DL
	 dfipGHq2P8ad4/WPQ+zVcSNtCrnSlCA6KaD3mJh5xjLC8HKT9HFllYq5mYJW5kiEAJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797672881;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=PNgE9Gf+4wYrCfp3a8V6INXFQ7GRCKSbEtmzTqLIh5E=;
	b=Z8NkpyUy9mRFdEk5Xj+YP+vDrErNzjQTLq5Uip+co7fuMrEHFNbGBwJ0Lg/M7XHE8Vz4
	 5tpmuhitd5a2qwX/B6/FmA8q4HwGD1IqvY3C1Iw/CC2lhV2C5Y6ubvVVhgnyMFXk3LDsh
	 aAYyWvxZf9mei2ZFUj4KIrz2jUHcLFJg0b+mjGZMX764cqwSHOq4VPUTu768i7ZmhjQGX
	 qIsJMOtL1VLfdnWl+XWoxV6fxHzgjCAHDhFh3BC+8xKGz4qhOHHFiaNcZD3A/PiMh8F7S
	 wiwwyx0Sjad2/v+ccjD9V3LZiUvq4KwI3E6gOizOE6dOvJZ7Z2ZDMk3aNii0Pd/cNXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LXhzCDlg;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=LYUrkEf6;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64FBE606A6B6
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 09:34:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64FBE606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LXhzCDlg;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=LYUrkEf6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797672879;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PNgE9Gf+4wYrCfp3a8V6INXFQ7GRCKSbEtmzTqLIh5E=;
	b=LXhzCDlgSMYYPWScQJW/pTN2fZr3J+ksel1y2ZupyRbU5nCXKnfk8/QLbv+098P+yi77+h
	4Z062S4d0/kQYh5kmP0h0QyDmMEwfcwm+KAmg4IrKJfV+BYpT5mCll7jg54qJpQNn3iAxZ
	LLKNi39spZgYCKHvTepI49b2Xym39wc=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-90-sLiqEdDxMpuUTjgDSK_pHw-1; Sat, 19 Dec 2026 09:34:37 +0000
X-MC-Unique: sLiqEdDxMpuUTjgDSK_pHw-1
X-Mimecast-MFC-AGG-ID: sLiqEdDxMpuUTjgDSK_pHw_1797672876
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4eb3f785deaso940399f8f.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 01:34:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797672876; x=1798277676; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PNgE9Gf+4wYrCfp3a8V6INXFQ7GRCKSbEtmzTqLIh5E=;
        b=LYUrkEf6IHh4G4U/H80gVgveeO7EUcojwafr5zjfWHqYI/ivYRBnAWJRNpVHybdP5o
         HYTOr4yJi5+wjxY1ljl51bKO6mLnHtsvjoZl/twX27eNLWX0z4o1Wgq0ggpQDaRegNha
         xR04bECpIF4R9fGQpYHAilQ7R9s7JYuwvhj40nnHEvNmIjub05rSlWpq28vmg/diblKw
         04NX6M/fLOMmHPRt1VgHGMJACirg9ll1XfkMfY9QIO5d0d2Lhqtt83YEL7v+ylMR2TKz
         tFat7o6p3DF+vqEZ0b2vXFfgslcEfHda6TVpjyd3yb37I+4n9VJd+gxyZuZwgIcwM5K1
         zSHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797672876; x=1798277676;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PNgE9Gf+4wYrCfp3a8V6INXFQ7GRCKSbEtmzTqLIh5E=;
        b=YPj6kBRYmrD31fvemqaUIbetWBC2KD05IWUCwcKQLrGKTb+3V8h/Fe1dXls0Dby/UY
         Yft3BGvO3IeNEX0JQ94VCWsJkNFiLczBbuJWUndFio89KKgR94tb9HEN2Fy5ZbVMLXUy
         2lFbg4i284U40/IMEPcm8OjteQ44ckAhL9+al96zCzsPhLEIMc2jNtmk9I03PCRYJAB4
         mlS/QjQCTXo6JGX1E625c45092mSy176X5+jfZBqi7eRH4lPMH0tURpMu6h4L18ep3xP
         VlIDQC5RCYY68wMWlLlRp+6iFNpS12EjWDCGwjrGJTm8ApBOi32RUmkxtcho3cuQVoBB
         7UPw==
X-Forwarded-Encrypted: i=1; AL+hErF/ArDcL654jCrmwzsd0uaKvB1jcQTe2iAgGDh9GkrkUwi7Y4TuqPCexji9+s2efZr5DVDWxCg4Z9RsaZY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpNmod4YUSfj02UPygPXV1N2mDOaaC991QMWzu74yeQsXXLZjJ
	zVUgkNE6i+Q9UxvNqA8JlCrwH3HvupcGk5FS3wm+1tvZdW2towtlBBSPYv0xAMpdxPFyHxmnTHD
	I8d/osKbEogUsV5wREjGTvNA5HG1g9AfgOAZDhBI5y6oAwomOwgSCMXpP48vs+w9zNw==
X-Gm-Gg: AZFdTZfb/GB682LdPrzv9GG6Sy//eAEM/43hXe+4hj5un6Nh0wKjHiX4jIzmoCOYSAC
	NZdTJ56NwR3861EICiLWvkp5iSra6iCVDleIHFd2AeBYYPNkdiVeS5EHlhxHx1KpdY5XGO3RfaT
	y7tJCESw3VnizTaQwIXmKJm8H44b9qRec0eeUPbqwCA4LHAnJ5xntIr58DV42leivYIDO6qVC9w
	fPCe6qcEGyBWrAwtlGa6j2+HV2dUcCtDS1wv3DxxJoekMTSj4jAzDB59K9Jgl5fjmbqKjC0tGno
	l85M55STOk4aYIIia4KHEWEfTyo6LDYtFRv+028tezTJcVr3tqLL8AxbB9aUlCT5eV/f8b8RHGb
	gto8RptpiwhUQNo+smR1TQsWTjS81keih+73/1RKNqUuze1tQsqU9SoDoyiceRIVB0KrJpWt3r8
	eANEW2dmejkMO7ZlcuRd5EodYHeadBsFnCNi14/E2w5C0++A9XikCFWaY=
X-Received: by 2002:a05:6000:5ca:b0:49b:f7e8:6f3d with SMTP id ffacd0b85a97d-4ee52caea40mr5433091f8f.18.1797672876148;
        Sat, 19 Dec 2026 01:34:36 -0800 (PST)
X-Received: by 2002:a05:6000:5ca:b0:49b:f7e8:6f3d with SMTP id ffacd0b85a97d-4ee52caea40mr5433052f8f.18.1797672875733;
        Sat, 19 Dec 2026 01:34:35 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f460f8sm2964828f8f.18.2026.12.19.01.34.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 01:34:35 -0800 (PST)
Message-ID: <cd05f3d2-1e24-4004-9159-f38e4ffb12f6@redhat.com>
Date: Sat, 19 Dec 2026 10:34:34 +0100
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
Subject: Re: [PATCH net-next] net: pse-pd: pd692x0: log a firmware problem
 only once
To: Carlo Szelinsky <github@szelinsky.de>,
 Kory Maincent <kory.maincent@bootlin.com>,
 Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261212204117.2705444-1-github@szelinsky.de>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261212204117.2705444-1-github@szelinsky.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/12/26 21:41, Carlo Szelinsky wrote:
> With an old or broken firmware, or during an update, most driver ops
> log an error on each call. A tool that reads the PSE status in a loop
> fills the log with the same line.
> 
> Log the message only when the error changes. The caller still gets
> the error code. A failed update does not always log a line, so clear
> the logged error when an update starts. The next op then logs the
> state again.
> 
> Signed-off-by: Carlo Szelinsky <github@szelinsky.de>
> ---
> Build tested only. I do not have pd692x0 hardware. Kory, can you test
> it? The AI review of the PSE LED series found this flood:
> https://lore.kernel.org/r/179677684920.3148.12008346487296489577@kernel.org
> 
> The stuck PREPARE state and the race at the start of an update are
> fixed by my pd692x0 series for net:
> https://lore.kernel.org/r/20261212203813.2704048-1-github@szelinsky.de
> 
>   drivers/net/pse-pd/pd692x0.c | 32 ++++++++++++++++++++++++++------
>   1 file changed, 26 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/net/pse-pd/pd692x0.c b/drivers/net/pse-pd/pd692x0.c
> index 665c1aaea981..2619bb38a5c1 100644
> --- a/drivers/net/pse-pd/pd692x0.c
> +++ b/drivers/net/pse-pd/pd692x0.c
> @@ -100,6 +100,7 @@ struct pd692x0_priv {
>   	struct device_node *np;
>   
>   	enum pd692x0_fw_state fw_state;
> +	int fw_logged_err;
>   	struct fw_upload *fwl;
>   	bool cancel_request;
>   
> @@ -398,21 +399,36 @@ static struct pd692x0_priv *to_pd692x0_priv(struct pse_controller_dev *pcdev)
>   
>   static int pd692x0_fw_unavailable(struct pd692x0_priv *priv)
>   {
> +	int ret;
> +
>   	switch (priv->fw_state) {
>   	case PD692X0_FW_OK:
> -		return 0;
> +		ret = 0;
> +		break;
>   	case PD692X0_FW_PREPARE:
>   	case PD692X0_FW_WRITE:
>   	case PD692X0_FW_COMPLETE:
> -		dev_err(&priv->client->dev, "Firmware update in progress!\n");

What about dev_level_ratelimited instead?

/P
