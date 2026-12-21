Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797832744;
	b=ZQaSBr790xK3+cu5h8482jHcIyQwApYFtR7eEM2go+87dco2QFOuORub5q4rN/cfRZv0
	 FZZJzLyqoh6rE0lv805Nd6zvKOAkTwI0X9HzTMgNwDwtXz+IZEZBiyFg2vu7ykBnbbuRD
	 GhUihFtudum9nMkjSt5p50w0IUaUjcawuyD49FCF9DTfKLZp0FnweeTOmKUsRjTkOtbYw
	 STEkKB/O3Ziroboe3qQJgDTCyhkU5qYTzBcX99+aC6xMvBzH+huSO0gtvOhy5pnL5fEd9
	 b+gdwE0R1eIeJHSrMi8HfPzxxF9LZxW5s67+igOmpLG1Yp/SRWEXwde2cIA9B/PlrrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797832744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=6aeQYZ+O/pmyJyP1i8E/mKhoKdetwiNlfjZ48Q83jt8=;
	b=DThDsY1l7OIhmmjNR1YZUmLhaGpQhnikJmLllQlqhQYFfRXqtTVQZGT83Gik1R6itrch
	 MtKhAk/p+o919w2ieFaCZMTrLI9aU9pcbCJsufg/cT1W7DHmIG/oPzeRHa59EpLBxhlic
	 iVr5YZ2bBvgURzce3z/IoAChaZPgbC0ODZrOtLbza1oAx9C9VCe/K9yqBr7n8Avh5SpBK
	 0dewVeysIHc9/KCFpS0Gc+qSu0+CrngjaQ4xSem5iMDu3rkU4pNN0uOzpj1hsyQr7aAsx
	 9SMnfoFpE2rvo4Ds5HyeyBm64ZI36dHTEJGiwwrrxGuIF7U0uwX4MCwgf1BH9BKkUTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="OK/HHzE3";
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A12DF606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:59:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A12DF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OK/HHzE3
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38ab8092b33so1176387eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 21:59:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797832743; x=1798437543; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6aeQYZ+O/pmyJyP1i8E/mKhoKdetwiNlfjZ48Q83jt8=;
        b=OK/HHzE3Fhuy2M7+sUK6buRK2InAI0ujeprNA01dFXvuL5ygN5KR/BgfvenT8XhiWb
         3Fpty2zUmzLnRSBEGbrWGcwiDt7JTZ+6t6nZdQ+z1Q6sl9x7L+7UkZ+M6wWxsvyjVD4w
         8IIVGwAuKN7HW3P/j7Ox39JhEXQO9MCrfmFsVORnt2PH4OgcKedVTWYRYln4nvyzQWxn
         Sk+pMOAQ+NhHgll1zUHrXiiW2lZGq0wfc3+sygiSomGBllPFY0eZZUzKwGQvEoghG8LK
         GAa7tKq9jP1ABR0ze6XPSR3NhwHRvkQa33APH2uTzpBQYrRxn5A4l0ECk++a0aqBUmxZ
         uytw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797832743; x=1798437543;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6aeQYZ+O/pmyJyP1i8E/mKhoKdetwiNlfjZ48Q83jt8=;
        b=tXgzwD79GR8WK6dC5mY3T+StGqRpoa9MJ7yMQW2vjwUxf38+7ozVUWqiQG9hGDMG3R
         BOF6fOs899oku2SObWKOjNpuchxPO0TIY6GgxCg9e3FWwErllovQ37zU86YF+IWtWti/
         TJyqbIxiWv+da/sG9YKH/QP24ZHxqqCFQhk5rInRRA0vaWYf4A1cbZfZBenefxvydqf8
         YQY0e38UYH47wI/7gNLs85XYkIUS8D07BNFBFW4sh+ORnjE7mOessK6x+XKPL2HeyK6D
         PibpLMvbUueyfEZxKNoyNb/voS9BerXCMaFMCljJ5Hdb3qmpQxSt6zUSASsXtoj8LyeX
         mcmw==
X-Forwarded-Encrypted: i=1; AL+hErFUE9prWKdym5HjaP2AeBoauk8DNlNamuKXIhvSz2NtAjvKfMr4s8aRDr0Y8ATZOjoJ+lZL2tCXk08eOXQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2EKLM8pbHwobNvkwAuXYsYGYio77tDzQteuRBCFF2hiWRW0Jg
	tvKDsgM9wKi0F7ZjP/KSw6FurhSpkUwFzohdeLlIGr4tdVkNTQ+wDxib
X-Gm-Gg: AZFdTZeyo9eB+F/MpUt1rULskoJk2MyX6JI0Dt6/n48iJmIrO9KAyRBuW8kdr0yj0Jk
	oGP0DQVkwZRgMThiPdM1dBznRfT+Ohf+K/7sfOgh+6l1xcJp5ZLms8VkNd0Aetb8CzzMHRGzMUh
	dzzN+CxWi9BLzOX60sckHf1DoLyUTU9FI5liV1fOkYkM3u1wY6ie1pSCXt2LcC7jYsUUeqD7La6
	tLMhMiEEGRBjSXLjbiBQU3j+t4ITdY9TGvCKjCn1vNHoUrBEEZDWYex+wupbb4GrB+0VYkooIjb
	nsarpXUqxvpx2jeaEkdz7B7gpsCj+ctkfvWVrPw7vptZfmukVyuF+5qoRCU1xPFlan7EOqqlLG1
	3+Se0xPaBwcUTIQr2IED1jkviQr9ujSTpLnbiibOgM35D9PoRlHzrA8H7AWYA2dFn3swjVF903C
	7LD1lVl6M16WYW9uol/+UZY2PQpPEOalZKQvLLI9hUeUx3C2cNzfTaqNXoTnTcg2zN8IFmBhvNM
	M94WZ32sURFHxduKg1Pm9G44y7s9ubKgKWQ4qk9+zEqvg3llmCUYHjftZ9YuErGlc1eqBsyea8K
	ll1IHYTpbmcSyGFWw1IYyFSGA+N+fBPWAuo5pmTcUaWpXXF2SjzG8vlUkBqkVxwyuEqJhg6ZmO0
	y+g3Nh60cPctky6LbGBIYT41yvDQw50A1B+mQ
X-Received: by 2002:a05:701a:6999:20b0:1c4:eeca:e052 with SMTP id a92af1059eb24-1c4eecae12bmr2449955c88.8.1797832742674;
        Sun, 20 Dec 2026 21:59:02 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:2160:8954:6bc2:ce8c])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm20814952c88.3.2026.12.20.21.59.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 21:59:02 -0800 (PST)
Date: Sun, 20 Dec 2026 21:59:01 -0800
Message-ID: <dd4b40fd5c64af616ae3fa6a70a71e71@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Pufan Jin <cyan2254650260@gmail.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Doug Berger <opendmb@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Vladimir Zapolskiy <vz@mleia.com>,
	Yixun Lan <dlan@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	linux-gpio@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/9] software node: return stored argument count when nargs is 0
In-Reply-To: <20261220101410.70485-2-cyan2254650260@gmail.com>
References: <20261220101410.70485-1-cyan2254650260@gmail.com> <20261220101410.70485-2-cyan2254650260@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

On Sun, Dec 20, 2026 at 06:14:02PM +0800, Pufan Jin wrote:
> struct software_node_ref_args stores the argument count in ref->nargs,
> but software_node_get_reference_args() ignores ref->nargs and always
> uses the caller-supplied nargs when nargs_prop is NULL.
>
> This prevents callers such as gpiolib-swnode from distinguishing
> references with different argument counts, such as 2-cell (offset,
> flags) and 3-cell (bank, offset, flags) GPIO references, without
> querying a provider property like "#gpio-cells".
>
> When nargs_prop is NULL and nargs is 0, use ref->nargs in
> software_node_get_reference_args(). Existing callers passing a non-zero
> nargs or referencing zero-argument entries keep their current behavior.
> Add a KUnit check in property-entry-test.c.
>
> Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
...
> diff --git a/drivers/base/swnode.c b/drivers/base/swnode.c
> index cf495e67f0..99281e2d34 100644
> --- a/drivers/base/swnode.c
> +++ b/drivers/base/swnode.c
> @@ -571,6 +571,8 @@ software_node_get_reference_args(const struct fwnode_handle *fwnode,
>  			return error;
>  
>  		nargs = nargs_prop_val;
> +	} else if (!nargs) {
> +		nargs = ref->nargs;
>  	}
>  
>  	if (nargs > NR_FWNODE_REFERENCE_ARGS)

I agree with the bot here. Overloading nargs == 0 makes
fwnode_property_get_reference_args() behave differently for software
nodes than for OF and ACPI, which return 0 arguments. It also forces
patch 4 to call fwnode_call_int_op() directly instead of using a public
helper.

I think it would be cleaner to export a dedicated
software_node_get_reference_args() helper that uses ref->nargs directly
without falling back to fwnode->secondary, leaving
fwnode_property_get_reference_args() alone.

Thanks.

-- 
Dmitry
