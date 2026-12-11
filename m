Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017768;
	b=GbLySBOVPJLKIkQ6IzGQdrsdWzk0J68BPcV4IaA68zlOtNPSH2RZjHlNmob6f1Ar4fyj
	 5San2gMJHqgEDLneYGmJhD+9EG2fyqNae/X+krRCzxuNIWDyMbpK4FuJyUuZjcv7ie8Ud
	 R/90yjYMlP5r7SuclH8Eg8Z3+cffMzV5hJDLjLJJXd4AdQ3JirQOudaknU46KYbWBY2BK
	 KQK5znDt0fWGMF5dVQl5frNkEoMZfY1vnzm6V/Jdp+RosrgPfYmG3cp7l0POCe8PRgrJi
	 +Y0F0vonXO90zgM8PvfqZ2zpieMI8cEAPl47OkaOGeBefLa6hTzkkA+0nkLpuqHs8Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017768;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=dXpyIEcuYIQIDLbd94A3eCn//StB8AbVfXPhVR5ir9U=;
	b=X0vtl9AFkLwffCBFEVsZ6VokcSA76J1KDb0ZlpEq90X8mZdFuiXI2HfrTYxjqmkbsVLB
	 mFc8O62+B8Iu2C/uELWFRq6G9O0Q7ScQw2H64lQL95wmtoEs8qJzeIw6wMO36YZuQzKww
	 fln14N4rMyH7H4bqTbAILmIOgu8aEygRZpSbhq7AU9FJd3efHmXWUyMUTdTQahG1kvMJV
	 jKs3lepOfOopwRA+TLHYnw35Do++H0MpTOp6PQq0p7BRvQlgpg5SVMapfs/hBDXTBJVjX
	 gDTmHsJ6Mf7RWVDoRvIz94j710WPSHR65bH7kU1rklXfr9f3LGqOhgbj1eGmPxvM+MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f8SaYiru;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCB92606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:36:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCB92606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f8SaYiru
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc28257948so11933595e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:36:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797017766; x=1797622566; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dXpyIEcuYIQIDLbd94A3eCn//StB8AbVfXPhVR5ir9U=;
        b=f8SaYirumpDuuq72s+wZPX2gj6MlaCG3JtRDp52n745ZBqsTFfJg9ADv9ildwGOeDS
         KGtAjYZ4Cwyt08QWNHkHbJ/M6EzNfn5X50nCO4lxP5Wpf/2aAA4jZMq3C+juQ0lAMbgL
         jXlaRSqV2+X+8SiOjt0e8PQqMvIYX82RIFmUM8VhgV1in7tffTqBapc0EuWa9TEQmh8b
         ZBy15f7fvHMP2BvE3yQI+2BeF8kX3QiIfInhkg0l7R76YgO72UHub5mYls8sgIfYtoy0
         GGE+EubLjATX2ald+rMafGUhGkHgfaI3m+XfPNlyxI6eS/YrD85hfHMMDDgyXvBJB23H
         9Rkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797017766; x=1797622566;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dXpyIEcuYIQIDLbd94A3eCn//StB8AbVfXPhVR5ir9U=;
        b=Dp6XH4IH3oPWtNxrgN2y8ExRkqoOzNm4BclcSIwF40HUqNho4dE49l0WGi5AkGQfMW
         vbsw6swxMY0yIgfxfnqHNHmEiKDQtCwsTvNMtEvXD4g4F+ZK8eCG3xmhEV91GGKwOTL9
         tKix2wRPGJ+5L1tPXeYQLKjHFu6Di/bNoLjioEf9YMbRxvHEihJp3CoNKK7FvtkjXEVb
         lz5VagCiDyXHiNuQ43Sb6GReOUFRU6NoV8LiukY4b97aH7LPwDfw8sPqQsjIBYSEdFQG
         AnJcBdKxtGkV2iHCqDF7HO+MrdQju8/cRjOQCv3k/SYBzuykGJ0xjKyBpj9mkPKU1BXK
         dh0A==
X-Forwarded-Encrypted: i=1; AL+hErFlOb6iyKLdRbs6HwTkTQPhPmjweOPEt0njcoaOHAjdUW3K5Uz/HABFjykdt2ENjE9hi3JvAWrLZ2P3RGc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8iaRb3/o9bDJj4gmyLXN/+IuqbgQoenMRHwM3g+G/ouBre/dxf
	Hc19eFeupvbX5ampJP0ibKY/XwvcUuLs80PiPd0Ns2Kfgr34dhJGG/tC
X-Gm-Gg: AZFdTZckZ+uhEyZNqpLHmQgAwVogfpDt7PzsTsgvzN5p8j/OOpSKBag2HKTkW+QntFE
	ys0CU+upHZ/uHJGPH+jCJn/QM7pivLdZenxiPe6pMlWqgRDda+a0Jm+WzkgGKFIKEuaDMrO6klB
	05Yljcv1zZRhDXKGbvhIWloQYtf/HxV+wo0hxCYxy7yGKJTwR32HI3rnJOYqPhl8oPVa6PzzPhv
	CzwCvvwj06k6JlVIQEqUaRajG3R7J8KMYoAOFdHt9OzaQnoVMGeVebXJh+KSFDCG0OOiubhh0Vr
	SxiWpdmNfIsthyND/uFLmQuXp3m7loudW75U/c1GmPAdZ5riaqQAppGrvUg3rIiJ+syNnwf9ZSP
	SmiFDvEDy920cJLdmplkNKWNbRu7QIG7TVsuv7XY/+9H+wXXkASYYDwhPE+o6q4My/rBn/pwJaQ
	PVEXlFJ2d6mxIykDh5OFOny4qw+ILeDBFk1Qq2JIHqmUcb/1SNdruObCpPToRIusbKpomGfmX7m
	0PrrS9tfT6wjPJzI3ADtdAuSj2uy9bZTqIdZfmG64sIV3CeQTpMwby1+Z84iaNZp7YesxMjw4eM
	O5VZytBlMG9G8vVHrto67NxFHIHiuprfoVxbQHKH2fsbn8wxyv5I+Zd0oEbuTHBOU1mtPOW2KcQ
	CV9AmaUgOQZc8SEkXs/2ttkiYtjK1K4iBbg==
X-Received: by 2002:a05:600c:500d:b0:4bc:21d1:6aed with SMTP id 5b1f17b1804b1-4bc27a2648bmr86161955e9.24.1797017765957;
        Fri, 11 Dec 2026 11:36:05 -0800 (PST)
Received: from shift.daheim (p200300d5ff07190050f496fffe46beef.dip0.t-ipconnect.de. [2003:d5:ff07:1900:50f4:96ff:fe46:beef])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a781f4asm69745785e9.6.2026.12.11.11.36.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:36:05 -0800 (PST)
Received: from localhost ([127.0.0.1])
	by shift.daheim with esmtp (Exim 4.100.3)
	(envelope-from <chunkeey@gmail.com>)
	id 1xc6OR-00000000DNG-1Sii;
	Fri, 11 Dec 2026 20:36:04 +0100
Message-ID: <5d9ec49c-ed82-4119-9e5f-501662db7b1a@gmail.com>
Date: Fri, 11 Dec 2026 20:36:04 +0100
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
Subject: Re: [PATCH] wifi: p54: bound Longbow calibration copies in p54_scan()
To: Joas Antonio dos Santos <joasantonio108@gmail.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261211125213.14026-1-joasantonio108@gmail.com>
Content-Language: de-DE
From: Christian Lamparter <chunkeey@gmail.com>
In-Reply-To: <20261211125213.14026-1-joasantonio108@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 1:52 PM, Joas Antonio dos Santos wrote:
> On Longbow front ends p54_scan() copies one power-limit entry and one
> calibration curve entry into the scan command body with
> 
> 	memcpy(&body->longbow.power_limits, ..., output_limit->entry_size);
> 	memcpy(&body->longbow.curve_data, ..., curve_data->entry_size);
> 
> Both sizes come from the device EEPROM. A PDR_PRISM_PA_CAL_CURVE_DATA
> record sets curve_data->entry_size from points_per_channel (up to
> 2 + 255 * 8 bytes), and the _CUSTOM variants of both records take
> entry_size directly from the record through p54_convert_db(). Neither
> size is checked against the scan body, which is only 260 bytes for
> Longbow (224 bytes from curve_data onward plus 12 trailing). The skb is
> allocated for that body, so a crafted EEPROM read back from a malicious
> or broken p54 device makes the copy run past the end of the skb data and
> corrupt the slab, as soon as the interface is brought up and the first
> channel is set.
> 
> Reject entries that do not fit in the Longbow scan body, the same way a
> missing calibration entry for the channel is handled. The check keeps
> the existing copy length, so valid EEPROMs (226-byte curve entries,
> small power-limit entries) are not affected.

How did you get 226? Is this based on p54_scan_body_longbow's
struct p54_pa_curve_data_sample_longbow curve_data[8]? with the __le16 added
fro the frequency?

Anyway, yes I get the idea. But I sense something funny is going on.

Here's why: you see for >longbow< we sort of ship a eeprom in p54spi_eeprom.h
and there it says  PDR_PRISM_PA_CAL_CURVE_DATA_CUSTOM has >238 bytes< per entry.
Yes they spill that into the "__le16 unkn[6];" of p54_scan_body_longbow.
But no, other than what is written in the lmac.h "maybe more power_limits or rate_mask"
I have not any clues/insights on what these extra values are.

so rather than erroring out in p54_scan... Maybe change the eeprom parser to "say no"
when a bad eeprom tries to sneak in different entry_sizes or payload_length, offset values
for the longbow curve_data and power_limits than what is shipped inside the p54spi_eeprom.h
and let the spill happen as before? This will cause less breakage.

Cheers,
Christian

> 
> Fixes: 6917f506a03b ("p54: longbow frontend support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Joas Antonio dos Santos <joasantonio108@gmail.com>
> ---
>   drivers/net/wireless/intersil/p54/fwio.c | 9 +++++++++
>   1 file changed, 9 insertions(+)
> 
> diff --git a/drivers/net/wireless/intersil/p54/fwio.c b/drivers/net/wireless/intersil/p54/fwio.c
> index f028a7bfa7345..43b3f7e0be3bb 100644
> --- a/drivers/net/wireless/intersil/p54/fwio.c
> +++ b/drivers/net/wireless/intersil/p54/fwio.c
> @@ -475,6 +475,10 @@ int p54_scan(struct p54_common *priv, u16 mode, u16 dwell)
>   			continue;
>   
>   		if (priv->rxhw == PDR_SYNTH_FRONTEND_LONGBOW) {
> +			if (priv->output_limit->entry_size >
> +			    sizeof(body->longbow))
> +				goto err;
> +
>   			memcpy(&body->longbow.power_limits,
>   			       (void *) entry_freq + sizeof(__le16),
>   			       priv->output_limit->entry_size);
> @@ -505,6 +509,11 @@ int p54_scan(struct p54_common *priv, u16 mode, u16 dwell)
>   		}
>   
>   		if (priv->rxhw == PDR_SYNTH_FRONTEND_LONGBOW) {
> +			if (priv->curve_data->entry_size >
> +			    sizeof(body->longbow) -
> +			    offsetof(struct p54_scan_body_longbow, curve_data))
> +				goto err;
> +
>   			memcpy(&body->longbow.curve_data,
>   				entry + sizeof(__le16),
>   				priv->curve_data->entry_size);

