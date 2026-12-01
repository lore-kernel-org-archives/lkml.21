Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796092242;
	b=1U3rKA2+xmR2jBoXN29DH8HhLIzrpPnJuvrDsSxABguUOhOvGlIlmiBvgDVXVRUfCbKs
	 +bpaJD38eAhd3bZdIMRSjO6IxDUgmpMjRWd/APhIVZQpBVsbm6y8xCR2u7WRfDfWuowjv
	 G8hYKO1Yd75sEzroanwKeKMx2P4DACO88F9Tu6I+FefjzDDxxoPM6GtvEuN7uLTb4gAyh
	 m2Kk0ikZ04DsW6KpdZf6VvGcyFS+wZfGgXStwRelNqc2Qz99JeBuYX01f6AZHN1CXrl3L
	 3ZkfSBL7jndTasHvS5oQ5TTtxH27PubSJE48N/elqzPhMYClVYCrYmve7W0YScfQaUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796092242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=FkAsap3ZSf8A6VaYrWEH7Jlfft1qp3L6LuatG8QF6jE=;
	b=250w9AcedSQQLT+/AiW6u9DMbbpAgRFI9rKJWfNFtsil5bMXq0e38tGuH6SvJJW8cQbp
	 EwKU+Pcr2dwMbxgxTTT8nkauEf8SbDJ25VtbfMAu422NoRfP46FVnAX3YFGrj7XEE+v5q
	 NL2xvm61iIv2372YIIksysG2sYkwcdluHFgV4Rx/wvQ85/Tm7c744/Th7TCsU4ldP1y+o
	 neoskax0DAG2b+YmB8Ws/Sslyz4OO/ZatqreQken3hSdBhrsrhHj4bXlJSWUF8A7GNx8g
	 xjttSoCPQOZ+r0OwNba7S4HYEaCQ2EO5LhlbYSpwuJN86zNQPEKzGasyIrDMS9/mv+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vYqxS8G1;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3230E606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 02:30:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3230E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vYqxS8G1
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38699cf08dfso15429984eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:30:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796092241; x=1796697041; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FkAsap3ZSf8A6VaYrWEH7Jlfft1qp3L6LuatG8QF6jE=;
        b=vYqxS8G1RdDJs7vuoNiak7KbJZmSpYMe+BdQO/y0ts2GcJR1EOB/LRegakYF7Gcly0
         KZGsdJThKvG7K12ilVcG5WmmAjUUqMcKeAKZr6LrbIM1qpDRDmFkwfb6NwBPom9Eb2EP
         WjR5F4KxygfIUi7K1+8rtgeJDIVDO2VaW0NM9wDilmmizHJtxAQR1if3nVWH+rAS4G6V
         LBah8igBf8RopbEg0pm16UjOWmIDQmQ32XJSPCeYJrgA6NeF1bSN/3i+H7l5W2keiNCe
         ugoP5VE3Wlij3Y5nPk7dHey7BIX34MHf65r6kR6BuhOeI812xjpyp2GPFZUjYMTu+VHS
         NdnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092241; x=1796697041;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FkAsap3ZSf8A6VaYrWEH7Jlfft1qp3L6LuatG8QF6jE=;
        b=gAebsi5+Yz1iZ8fL4MT+pEVQ+wC64R/TJ1d3aDiIXdhAbvy04Nl74ALKR/ToE41x9V
         z4JwEBdtwTwSOh+5V7aMNLH8WGnJ3rNcjofTR/Gr5guYmEDarVeSs5SOTlLU/lUEO129
         StzX9TpzoB3jAmkH3oU8aoRDMd0LwajG9Z2M+KgSWpqno67PDkTNJe830sog74ZYOyZo
         bJLhxK2j8jxOzSFiBCBOWfg0wYbgI9fLtG0O3j6F+paKlqs51eNA8nl7pXye6Wps4ZC5
         oJiBxkJw82QNOcnUvt6C88qWA+OeUGzdplEf+w9P0YmvxRmuUTyq02+8L8Ri3taJcz4M
         66Yg==
X-Forwarded-Encrypted: i=1; AL+hErG+cOPahj+g8jks2nLXnyBfcRJlnx+R/ShBpiXkkEcDNvvxFn2Axt8hUsncwaVImDgPGVD8SwjGnoo2XQw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+rmi9ljn1xzo6shpigvzHwbfGvMIh8JBUpg6YBOQ+EePDpf6z6
	M38KdRPGokjT9tsPa2D4ey6ajD/S3x2MMs3dJh8IGsQDnvhBwb5/cFZO
X-Gm-Gg: AZFdTZfHbFOpVW9Rtd/ZIyqRyR1pNOyrGEMUU1bOx6L4gQvckSIVb/uHyNyx+uwoOdc
	W/un8jFvU8u09ukWRUMzXC0AV9YLwtksneSRiEgjK5ggxDSZPNDApmG5XM29HkxrSqHCoyw2BsM
	Z5WIh6PmVRUAgd6pzE5Ew60yLcgqQAIqa+5ygiPYVPICwbIvvytod3WplD8ffavZwMESCxv70mV
	bHubmezOPnGvrAsPNEUty9OlB7K2j8O5+k2eGlgwMl3h4RmmYdLScwqdND3Nfe8/nfNzI+vyZmw
	2C00Un5v3bUjK6IJGZjtDkpHzK2iA8QkyR5XSnoDBRaqV+an2XnEqgq7jqpC0++P8FwRaPrq+4B
	PQsvWiwPbS1Y1cuxBcbrRxS1I3/I7PUkJGVlCpC/ivwEzjrTACiqh8xoKmThwHuAxUkI+74QNMC
	C9+Pz4cARCU5q8G9v5b1SnCdXPkJKXIAc56RdLE/Or4akh3jZNn5CmnGTwuhgo23NPu6T9NO8OD
	KmJxA1F7rF9a7Ke/gxmfBOg7FyXbMl0QyVr73JRMZflRcumZfSdvYAi+d873B2uqfVEvfENpPxt
	O6Z99hgtMWh58W+gI3RDld3h+6IwVequdUA2Uc2Hjo3pibVsZAyH0tVaK1dAmUD3VrKs
X-Received: by 2002:a05:7300:8807:b0:369:5583:bf4c with SMTP id 5a478bee46e88-3856ff5bb62mr35992877eec.28.1796092241004;
        Mon, 30 Nov 2026 18:30:41 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:9f42:1ffe:38c8:d6a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e96bdsm96714881eec.7.2026.11.30.18.30.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:30:40 -0800 (PST)
Date: Mon, 30 Nov 2026 18:30:39 -0800
Message-ID: <325f9e8691d99808ca84e9b1d30a6718@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>
Cc: Russell King <linux@armlinux.org.uk>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Mark Brown <broonie@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	patches@opensource.cirrus.com,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/4] ARM: s3c: crag6410-module: software node conversion and cleanups
In-Reply-To: <20261027-crag6410-module-swnode-v1-0-2f885799b6ad@gmail.com>
References: <20261027-crag6410-module-swnode-v1-0-2f885799b6ad@gmail.com>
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

Hi,

On Tue, Oct 27, 2026 at 02:29:54PM -0700, Dmitry Torokhov wrote:
> Convert extension module definitions for the Samsung S3C6410 Cragganmore
> board to use software nodes and property entries instead of GPIO lookup
> tables. This also fixes GPIO chip label errors, corrects the WM5102 LDO
> enable GPIO lookup name, and drops the custom WM8958 device name that
> broke regulator supply matching.
>
> Additionally, remove the unused CODEC_GPIO_BASE definition and switch
> codec platform data to dynamic GPIO base allocation, drop the empty
> wm0010 platform data, and configure the S3C_EINT(4) falling edge trigger
> type for wm0010 in board setup code in preparation for dropping
> platform data in the codec driver.

Gentle ping on this series. It still applies cleanly to next-20261130
and has no dependencies on other series; please let me know if it needs
a resend or any changes.

Thanks.

-- 
Dmitry
