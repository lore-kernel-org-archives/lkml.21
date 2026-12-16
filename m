Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430330;
	b=oK8CwvR0o5qyWNuctPO2+L8ryMa93Nz/DZneJCFtXhoOXzCOBuHHovkiTnU4o6BTLHxT
	 XCoJQrwLzt08EG89ZqOqKNSyBorHr/5rGs+czYGhDauXI8JRU/2YkhtDM4MGLV+g2zlQI
	 MT/4VXo8xkcdWUSnUwzz8OUL7l75j6hIdKil4wP2rM1/bsUeepje3VlJFKy6Rd2B3ptHZ
	 /ZjSMBDpz9Cusu63AM1XZ9cm7E6MvQguymmIJlB1tWC3e09BLPg+d54HuWNxx6wUCoOPo
	 KrtW0DKIv1VW0WU016ezadrb29QwFdKH+8czYn8+1xbtv0RTzaP8qiTd5lZ0jxDD49Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430330;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Rl8yCYypPdSSet1p8gxXHw+zUpIjm13sTe3wyxAR0ew=;
	b=j655FKmVtTtQ8X3kiyllQ1NeGLZtF9uNy38YC8yzFz7X+cUcQFn2d2HSdDJgs2h0rUZU
	 r+CDXgTpuG1GoTRjs7XQ2BMHveKnMP3ObIzEIS0D/2afgujE3YfOzzOqpIKc5c+yjsTfN
	 NkQluFe0Dpx6/sywOqi0wsswnfYezg2/gdK295jaDccpx/lFYe/3AZyNXE91d+2/HvvQr
	 5vMdL+bRB8skQthmXdKaS4lOTNKvoMiRKLZe3szMIrV8u3KeLV/mzaQtYBo1LbgqbksoD
	 sDFCUVeLepv9ZDqGAzFkOu5PyNibPruLTXRooHn/XqdeMBESCk/1UgWI7H5hpi2Y4dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=hs8xfuu3;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 304F2606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:12:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 304F2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=hs8xfuu3
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-49412eb1474so1252917f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:12:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797430328; x=1798035128; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rl8yCYypPdSSet1p8gxXHw+zUpIjm13sTe3wyxAR0ew=;
        b=hs8xfuu3raw59fRx4VRf+igajSPIm/P/DsTPzMzG7Mhw3V/7jUVSN4id0e1VYqIrsg
         KxJnPotJMuXrGm84p2PCIOv1dRi4Zwt90eCrEJ/prsrMfm3nVRsKVqmnH/Zq0Tz6IfAV
         7cAZC08+BGf7p/rQnSVhfhlvYpPHoQKwQwX8LhloMocJBp3Z1Ba3arxPwXD6fi2hMsU2
         s7qlT30wcLYEpPn4oAP5uY8QPkyQovb1lsBw+OZHyWlRewKaopwrocoUVOSJ9nyrd2nb
         Q6wDZUfsiRSdiZDLS99oe1ZpdnO77ApDfcgVw6MvdcMj+xV8IsROEIl91VHgQV2+o7f4
         Ghww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430328; x=1798035128;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rl8yCYypPdSSet1p8gxXHw+zUpIjm13sTe3wyxAR0ew=;
        b=DIkYTAwrPwcsOJGO9UQdJxhhNyBgEUUWes0/nN067/U1wUOB5wBalaEfXEWESikdHB
         Vr+D++/ZNJWFIXzHOWKtj2leBLXAcQvUHJX88z9hINEQ2w/ArkuIEugSDLmLOLQO0BMj
         J0N+hFxugc7gkBfS40gsAYlAdpxzprVVx0QFYRUp8jqsIlRROrs3KJxRo0kUO9zw5H4r
         MCJ0diE4WeacX124QTaybCGVxoUMcerzkbSLcLSv7wxrK7Hq58Zk6hNYHTElL3+a91y9
         kvWapSF7MRDEu5cWmw/8/TffI24hVWgsr8NaA3q7Fqj8KJgAUIr5sxJgJyP9IBV6mo5q
         YsFA==
X-Forwarded-Encrypted: i=1; AL+hErFJHjSYXXl89k4I1bM/P5KEvauwNHij9FR/DTmTCFU1WnGW9gXDlARuow7dwd+rLa+bCPz/+JW0JMmxS4w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUHu3St1SAs4rO69KJTCtufRemlcE3Yjs0W7YzpnnTtrdQv8Qh
	ILxoK4+R4rH1vT+lP+d8TGvB7vfBgDjyoVWR6BRJzPQaIsNw8Q9gL2k2rARNMmb1/Yw=
X-Gm-Gg: AZFdTZdciSc7kPNPqWWftiIkrTfF5j9WAtgM9CmHU2bI/rs5LvLK9HUkkK/fVTv+8ZB
	HX/KRyHvrkf24u1xX01RSKh537AuB0bN4fcPMMTjaEOH7tRy8nrcNe5Ve7KQVwTtY2+6oPjBEEW
	d6gsiJLbidrWGDwbxHmnOcSG+Rybb58Ss7pZb9YnjnxX3eXCD9iN78SeRnyp9G5ExjwhhageS8Y
	2oroNtuM7IrUlgJrWJKoCIfwo5e+KnCp5hADuwrTjnXMQ12fg6xC+RjcsXmGSszr7GgrqUfBs4L
	x4leMCGtNjQ72UPBrfUIdnDkDludQlM/zIFnCn0xXEVHC7jQPEbTs7uFhffSTwwE/fofNHcBmnn
	tzz7+da/XMEFhLTAjv+bNKt6YroQQEWl3kDFOOc6ZNuC8iCbqHdLE+Gsf+m/e5kx8lsMHYWnBvS
	hObx8GDa+Pfu0IENXcjSnE/Z4wbSN7Q4cXGE0+wy5odeR4wrOQwvABOLnPbis6lgavstfr+vZkr
	BM4lpaVJXbQBQDt7hJAYzm5NK2rNqgovABmuRRfBJwVeu4VrH6Jv8Y8gL5PRmk7iZn6knZRsdVG
	auD6R6M7sv9J8AkHBIJ0uKObMtEJPyrtPKcKV/5tEFqOws0OzisAWKFJf4HCgulQ3GPybAlF2Q=
	=
X-Received: by 2002:a05:6000:220a:b0:4eb:65e7:b4b6 with SMTP id ffacd0b85a97d-4eb65e7b678mr1048156f8f.44.1797430328585;
        Wed, 16 Dec 2026 06:12:08 -0800 (PST)
Received: from [192.168.3.100] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm6143076f8f.8.2026.12.16.06.12.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:12:08 -0800 (PST)
Message-ID: <57d9c35a-bad8-4943-9aba-54d9a2eed65b@baylibre.com>
Date: Wed, 16 Dec 2026 15:12:07 +0100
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
Subject: Re: [PATCH v6 0/7] ASoC: meson: gx: add base support for I2S audio
 input
Content-Language: en-US
To: Mark Brown <broonie@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>, Liam Girdwood
 <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
 Kevin Hilman <khilman@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org,
 linux-kernel@vger.kernel.org,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
 <c18f254a-cdcb-4a1f-867c-0130a2003e70@sirena.org.uk>
From: Valerio Setti <vsetti@baylibre.com>
In-Reply-To: <c18f254a-cdcb-4a1f-867c-0130a2003e70@sirena.org.uk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 1:03 PM, Mark Brown wrote:
> On Wed, Dec 16, 2026 at 12:16:18PM +0100, Valerio Setti wrote:
>> This series is the 2nd part of the initial RFC [1] proposed to add audio
>> input support to the Meson GX SoCs. After the AIU reshaping series [2] that
>> has recently been merged, this one adds the audio input path itself.
> 
> This doesn't apply against current code, please check and resend.

Oh, I'm really sorry, I didn't noticed that you already applied the 
series to 'for-7.5' branch.
I will update the series and just send the difference.
Thanks for the notification.

-- 
Valerio

