Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797293499;
	b=z1OslcLbnKR7gfxgJyiJtXxAVDrDILgUpXhXZoX0tYgDtNFUrUkrzMruXoStvdAN9/d6
	 t0p/h+41/Ly4SCPDdGZMjYEnWGsBfIWZ7eTjk3Wy4r6yLJznKDuJOLP5GDCRss/zgelWr
	 1SDojZEclf1UrxX2myzQJ0l/KxzFePCJo3bNEtiLI8a4uW/t4bfSIX0/lNc0QE7MDVpVq
	 i4COm9hkmAX5RM3HjUo54XdLrCbO7YaiNY8JlqLDIkU3JI9+toBt61kNoZ3oyYiHkbcvy
	 9kzdgUxKHu+PPiinx9fcQl67MZimTq9mGnirhwBqsDnyyiw1Yissa4V00WdJ/F4ZMjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797293499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=r/GEzdiPIBTQ2ak6IjFzy2dVNzF49QK8jviha39y4vI=;
	b=BHccksGB/v8dNcZdfO/6AG+Wjg3vRwWENJrCEHf70M97qIddVBn2Zvwz1y9tyahkpW3Y
	 TY9idJpjSRYkU4zN1t08d3ZJEhVL0YNow9QVNPouip2+CBR+sF6xOFBDiDgFrWw5xvfMT
	 JWlekQhRphoK5b76vzSOB/pJBiCJKzxzdqvS8bT8IaeeU0DEbUSM9kwrfDKquU2/lqSbs
	 L4LVSiazVsHwHb1l9yv3rM/lSrhxUYrF8aK/bmzE6ktqxGLOkXw5BH618vZayPxOsiiwo
	 hY9TPOsl4cUBsXGxzEJVnI437n9bIhdxYJ6Ur/461TlBEZWDKLRhaxxB/NpbyrHiFAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="G/RaqUyH";
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AE31606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:11:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AE31606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G/RaqUyH
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-91c1f548f87so1024996d6.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:11:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797293497; x=1797898297; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r/GEzdiPIBTQ2ak6IjFzy2dVNzF49QK8jviha39y4vI=;
        b=G/RaqUyHecQVp26QPOFRQOrOmflSzC6hx2qYnzyMAF+m3I32dDOuo4I1t18rccCD4A
         KGL4a3GwYGZ264sfc/2Z/DWobiz43VPmTpM/k0lXF4P8T0NkcAgWkua3N99GKnE732B8
         fZ1yJesp68hV2OEWd7VJ+ojv8bT5HG3nbPIKdob3u9jrAsrJKS9qOSyjSWWxPNnaZWDD
         RAlvwIXYbpKVKKaLXYQ23rd02tnhUTKtBvZVXJW0Ipp7qaQyYGvrzvxgX+QyBZ1EIEe6
         D8PXYWXU3MyIUmA7v2z3GikzzhZzI8TFkk9bgaH6rRb5viB74UOvEzluIwCRPCfA3rEm
         ruYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797293497; x=1797898297;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r/GEzdiPIBTQ2ak6IjFzy2dVNzF49QK8jviha39y4vI=;
        b=xKO4vGywFAnrsBRhZmWp2ZNEcZ3nli7Fkinx5cJZT8fHEgvwOKsM9tN5C2saBbjVLA
         on1N+P7PS0lTBanqjjTkBJpI8vOVkGTDXZAnVkSN9W/4qJjAQ+CqUtgHpofDPLi3eqhO
         TXCNQD27rC0r3P1gVi6WKpZxRMBgDZUOCbaBayzTx2ktqe81eO4rdM4zVFL1pjLIQT60
         zgvZfTmEqfXB/1BQ1YoufaHYePyY+hf+qX+ey0Gt8DdcWWouL6CewjcF1Xfu5mKFG/yg
         3ks93+bJPj9jqEY9kDlJ9TlCeALjwS3E7a1h+mugEwoFR7+yIeO3O+UBEWcHEpMLI5Zv
         sVsw==
X-Forwarded-Encrypted: i=1; AL+hErEQsSUyk6f3wVz9E/UfKJgXAQ2taF9K1CZyxd8qsANtgA9gO1MTg04+BdIwd+r/vOFylCz+9Dl5U22wmvg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfqutTSH1XEFEpqLIZ7gZ+QbWSXeNNOhofWQzAqcJ7tWzAgMPS
	y58A+4K2iABCNp4M98o5iUTRKHFBFtPuJH5hJEx0JutxOuw9CJhYOCGW06w5QJwq8eE=
X-Gm-Gg: AZFdTZej9iktObZaWGw6A9lxLNxJQRX2OgPePdHKxxm1wyN0mQtAYFwPUzp2dXPRRrR
	Rt6mRlNrpdY24KKEnjVlHPVJUDrJSeOw68JZAR7LzoBEXXTsQDIcjHGi9m+YSM1gtbGJTVVkTdv
	oCa9QKR0fytuw6SseEe8Fj9MUlN/pkychw6/DLSL6od4hRLB5VpDQWrGdPO1cTeeBYa8WXZSSIw
	9Lu5N5SBqroySqaJ0kgSwo8CQXiJm5m7MANPXUcjRAoYxnuT4qYlagXJLsqoBYJWFRU81ysbjYw
	tmmy+PwpjlkEmY52boLt5tvFekc6Qr5on3oNDWKtP411Jj0mZnfp6O3YgNwcn6Q/GUucrrIUxU8
	QoXUHE5JuRTtwOmrEE1STNpEqZC2wAjqh4f9B6DxovzmcNhvgcAm3NCRaKqyjI6kigqESwWa9vX
	Ig0ME/R20ucNGsSIsXYH5L2/Ta1bAUUOypxvGfXWtGTqCJFj94R1twfv/2Ox2GPfD9Snzgl7DRx
	2Iwd67jrvpxrbG8tUn/d7zvwSefVVhy2ujqmpvY9O1+8GWXltw3hrjmfRM20UWK457pp7Pyui4K
	zVS2U1JuFElvSOnND1iYAKvir5zYZnZQw97cD6sxtrfSQdi8q+8N+lFO1NnZrKrl2ODADWWZQlO
	EyjMjWSnj50h7NCFR2zcMugmQEubSzPyHYPhOcU07oa3MVTnD7bcUM1LgypowJS8SfDXJFHW24B
	AvgG1O6rjVlN1p3fPg9X4=
X-Received: by 2002:a05:6214:5981:b0:921:2ac0:980f with SMTP id 6a1803df08f44-923fc1ab1bdmr153967316d6.55.1797293497245;
        Mon, 14 Dec 2026 16:11:37 -0800 (PST)
Received: from [10.110.1.132] (pool-108-26-173-186.bstnma.fios.verizon.net. [108.26.173.186])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924235fbfd9sm3928086d6.27.2026.12.14.16.11.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 16:11:36 -0800 (PST)
Message-ID: <f3924779-0693-4396-bed4-af6a0f85a2aa@gmail.com>
Date: Mon, 14 Dec 2026 19:11:35 -0500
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
Subject: Re: [PATCH 2/2] iio: accel: add a driver for the Bosch BMA530 and
 BMA580
To: Siratul Islam <siratul.islam@linux.dev>
Cc: Jonathan Cameron <jic23@kernel.org>, David Lechner
 <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261213-b4-bma530-v1-0-4fc743693cef@gmail.com>
 <20261213-b4-bma530-v1-2-4fc743693cef@gmail.com>
 <179723614277.1816.13837966147431726003.b4-review@b4>
Content-Language: en-US
From: Haipeng Lin <jimmie.lin@gmail.com>
In-Reply-To: <179723614277.1816.13837966147431726003.b4-review@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Sirat,

Thank you for your detailed review comments. I will prepare a v2
addressing your comments.

On 12/14/26 3:15 AM, Siratul Islam wrote:
[...]
> Add datahseet links here preferably with "Datasheet: " tag.

Thanks, here and throughout I will add Datasheet:
and annotate the magic sleep numbers as necessary. I took a look at
recent drivers and was not sure of the rules of how much to annotate
the sources of the numbers or behaviors. Happy to address any feedback
in v2.

[...]
>> +static const struct regmap_config bma530_regmap_config = {
>> +	.reg_bits = 8,
>> +	.val_bits = 8,
>> +	.max_register = BMA530_REG_CMD,
> No caching?

The driver is direct-read right now so it would save a few config
reads but not the sampling I/O. For this reason I did not implement
caching in v2 for simplicity, but happy to add.

[...]
>> +	case BMA530_CHIP_ID_XT2575:
>> +	case BMA530_CHIP_ID:
>> +		indio_dev->name = "bma530";
>> +		break;
>> +	case BMA580_CHIP_ID:
>> +		indio_dev->name = "bma580";
>> +		break;
>> +	default:
>> +		return dev_err_probe(dev, -ENODEV,
>> +				     "unexpected chip ID 0x%02x\n", val);
> Don't fail here. Since the register mapping is the same, we don't need
> to confirm which one it is. Just continue with a dev_info().
> Or you cant just use client->name.

Thank you, now using client->name, and changed to dev_info().
This allows for the XT2575 specific 0xc0 to be removed from the
driver as well since it is tolerated. I don't know why that tablet
has 0xc0 for the sensor. Elaborated on why it's a BMA530 in the 
cover letter.

[...]

Best,
Haipeng
