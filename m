Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796532288;
	b=T27im+eoDIbCDHLyE/VKuH8syST7EMGuBjLKSmelArjvY3TB02gBlFTuZK59Rcy4Hc0n
	 2dU3KeetuTVzMzGgZ1Fy/YNY/wYaWjXXL6HC3eEAjr1CvcAl96TKRrnAMnrp+JXRt23lv
	 Oan48vIBiGAAKz9BEnRjG4Cdcds7hx/RCZj4Dln0qARl2CuRGDvsJpOmrmQJKb+sDRYAK
	 R5dknS8qGqu4kGbFgMtLyBcZ8ch6tb5KwLa235dlHgYm0c81CGmG9uQVWKHaOthslY4Bw
	 +z96WrbZr69ZVrMsskaxFavv1h4bak/mMPCXrgv62z7a/RtgNQ+/8HG3J0hSnAyJ7lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796532288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=SIisI0MXGE6LbwNzZDuLTXdSchwMkrbwS8E+3ohe86k=;
	b=XHV27ht8hnJxJDOynqRDGLkIYPqCXDYPwfo18O/v3IO/R1phCwUgtck5+qNPjSgYFia/
	 VILokH4q7043nvvLtENClW1IdZf99YBCP2X4lkQJQW4xXe9qBvcg/voi54EHmheZ01942
	 N+qU5Vi1GA2Qx9QlHX5GqnMq3xYqRi7VcRz6BHevCC5+GGF9vQeRTu7PD1ivfgIjCCMK2
	 X+jv2EEjlvQ/JcHYHzk9wwPve5xo7aypcZKFJGIogns2OQ3GEn/LRgCKz4tqgh/l61Rp5
	 MP2GhBH4PtkP/EcRNO3SpuQod7tdr6eV9zveH7cf84exz7949U/pl8pUFR0Pr+HzYrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GzDavPba;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2399606A322
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 04:44:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2399606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GzDavPba
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3874cf36e63so3351052eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 20:44:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796532287; x=1797137087; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SIisI0MXGE6LbwNzZDuLTXdSchwMkrbwS8E+3ohe86k=;
        b=GzDavPbaXPZ+iBsSma0C5l/r/CBm7TQ/fF9VgUUSuNguBy5AB4k6WluweGarrhGZzk
         IbUAvTYJ+CEoayUyH3WB1ijvw9xdXTSQn6npKJKpy9bTnSWv5foktXfARFBpEWEAUq3X
         jznOWRtXNxwBjjWxnXgekKLH7+53W1618WhYD62WLTySUxStG9gibjRClB2cPez4mcTY
         J/k1mahtgNIg5zX6VAikaO3YQUqlcow2OVdJhYKhYSrKvgB/CE4YIu2VkV1x00EkRfGq
         3qHEZw3b3pJziPnRoGqZ03zejONwHZgQFd5BhxTsOGuH62p1yilzhIiUgZgH84CM4ahk
         PqoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796532287; x=1797137087;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SIisI0MXGE6LbwNzZDuLTXdSchwMkrbwS8E+3ohe86k=;
        b=GZyKSdMsZCQapFBXhd3tbj5iCCnvcsJ6pKcJq4JC8Q29nlO/tAF4cI/Ywn9XYhU26e
         ByLVKPnhsgJuppkPLzQwC4U9RCCiUKx7MB+uumafuJL+WEwr9IqhNtvFTrV2Iv3CgFuS
         M0PtDuwf/JxgE1p3YfLOjDAizpXMZh6sqZuvmg4g9Y1s4RCPfP4U3duQX/4RO2EhdLjl
         xrwi4r8j6HkDiKtLBVmeLL1JyqBsInfuq7NIhbzjb6wg/tq8z0esfJ8WSh+eb/nLnaqD
         8rUaed0UojOD0AEAKVpQ8N5OBvpG3GviXk8dPurY7PiD5pK16HxlCGV/X31BOwhWbLkd
         b/Gg==
X-Forwarded-Encrypted: i=1; AL+hErHEKyU+Hcz4ch9gCB2wBaLf+kXlCQ0qmqF/om+Phj8CInL+awwf9gYE+C5b3BtJwRUGrph0Yb/qDmFkwjU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3lWQKVASsyG2WI4qw+44coNBtY65gFrUKPjohYNnqrQycd7P3
	mewnRc3+Fs/MSkRO46XDt20Gv15CWc0x5Qvo9nMbEgCiAQJ74RcNF6rg
X-Gm-Gg: AZFdTZeV8WuUDdy4Z6jJGxnbHjSUagVa9tSNyJuuKCzauDg4trmw4hoZYAhsG9RHQBy
	YRPkcaPAujvfyvDNP6vr4ksZN8QfmLGbKCQxh9B9UQ9+PzM/XlBG7SvHoqwoih6/TEPSDqyAAkN
	41GM6HcmWW7QeqeIVEww9FqPyVtfG6HvzO6q6AYa3nSBGafEckaxuCSMgNBWGqQQLHKsfWgnqD7
	kkIvcaN199VbEotc1IwOMChEB7N8VFqPBBG1A9dyBDUHuLV5RT+t0riG8gWWBTRVidHZjV/5Nb5
	ccJwwhNaFdm335jueKseedcU6yNE50FdabacjvTT85HLkXVpE3Zr07QFwxNKUdeq4Wtt7ya3Esh
	o+mB2MJVX7K7jaBuAALLmWYwZSKbCOmtTsO5pVRGlcmwoPZHxf7ElqQKA36U9DlvQmwp9UdJR7T
	0ricKCMkgxoum+1nyR82f0VWpBlskFTUwqRkzf+GopEsLNkn0S8DypaUFZtXt1tKgv1Sr3GEsBy
	pNVagb6xE2LpHqtT0sAn2/OyZWltuhvRFk72SPOq9wopCO2kgigy2ezPaTgwvnsfHjL9Xw6RBrz
	0IuBLw+a76abCaULfpOelSvHHzjOsnqCBnyuggtZwoQX2bhLBUWsDOv1dBPYLjKoOewMvA==
X-Received: by 2002:a05:7301:db83:b0:386:fbc1:95ca with SMTP id 5a478bee46e88-38752199254mr7383193eec.33.1796532286835;
        Sat, 05 Dec 2026 20:44:46 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:9c1c:d617:9ac7:42d5])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c102esm26493058eec.13.2026.12.05.20.44.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 20:44:46 -0800 (PST)
Date: Sat, 5 Dec 2026 20:44:42 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: matemolnar88@gmail.com
Cc: Jonathan Cameron <jic23@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Chen-Yu Tsai <wens@kernel.org>, Sebastian Reichel <sre@kernel.org>, 
	Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Lee Jones <lee@kernel.org>, 
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-pm@vger.kernel.org, linux-input@vger.kernel.org, mfd@lists.linux.dev, 
	Aidan MacDonald <aidanmacdonald.0x0@gmail.com>, Alex Bee <knaerzche@gmail.com>
Subject: Re: [PATCH v7 8/9] Input: axp20x-pek: Add AXP192 support
Message-ID: <axTnsH2GJSzR2I9C@google.com>
References: <20261206-axp192-v7-0-0200fc77da53@gmail.com>
 <20261206-axp192-v7-8-0200fc77da53@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261206-axp192-v7-8-0200fc77da53@gmail.com>

On Sun, Dec 06, 2026 at 04:09:00AM +0100, Molnár Máté via B4 Relay wrote:
> From: Molnár Máté <matemolnar88@gmail.com>
> 
> The AXP192 has no rising/falling edge interrupts for the power key.
> It only raises short-press and long-press events, after the key has
> been released. Add an axp192-pek variant that reports each of those as
> a complete press, so userspace sees a normal KEY_POWER press/release.
> 
> Set the variant info before the input device is registered, as the
> interrupt handler now uses it.
> 
> Signed-off-by: Molnár Máté <matemolnar88@gmail.com>
> ---
>  drivers/input/misc/axp20x-pek.c | 29 +++++++++++++++++++++++++++--
>  1 file changed, 27 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/input/misc/axp20x-pek.c b/drivers/input/misc/axp20x-pek.c
> index a02cdabcf..739da57ca 100644
> --- a/drivers/input/misc/axp20x-pek.c
> +++ b/drivers/input/misc/axp20x-pek.c
> @@ -35,6 +35,11 @@ struct axp20x_info {
>  	unsigned int startup_mask;
>  	const struct axp20x_time *shutdown_time;
>  	unsigned int shutdown_mask;
> +	/*
> +	 * The PMIC only reports short and long presses after the button is
> +	 * released, not the edges, so each event is a complete press.
> +	 */
> +	bool press_events_only;

Does it still register 2 interrupts?

Thanks.

-- 
Dmitry
