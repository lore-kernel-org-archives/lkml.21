Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659042;
	b=Kp/TJaris8JX5dF8vHIfrqNy2f2w70kPzEAvyn5fZUooT6sxVREcbiNMoqo6yqWp9BOy
	 +hRSjDTwB5tzdfIYTYeYrRsc46wC06CnWmyVdFdMRH8yaFEVQr6yEzUFcJ1zyNe6eCLWz
	 AMBvXofYxo6VHCHRo13HCXzhXVcWS+27sEYpzNQJ+ZzJ8DQBvEOIs/JrQnQfdpNRfHk5K
	 vs/kIhpcvm7V/MVyaG8NQD4FFLhtikuXorVzb42gZehjSMM/u2ByBeHBUtHmaH8subx37
	 uRmitJzc0alW8knnqWO+2AEj0iQ2CKCMdcsgKk8frr1vXzxlVxA96qkNsfZEHIbc/Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=vKjXgUAxlNcIuIV+RHudvkiHLjwGNzbPiSTmGPGcnyE=;
	b=tdAnu+YibzF3azJG6q3o66ViXzhywb9DDE7AJlbp+TWREwJyRJACNmb16Xn5NNSiTFFv
	 nBpG2fpP57DWeuFz8CM6/YNmVeRYjmSJg0bHrh7jEAjva/Isc6ZJjuOjg44Hwb8wNexdh
	 CMQUTt5B0s/d0Vfebt4Lf8M2URXGKFOqhePYnqDNex0ViN7n+PB36RGuGh2aKpbeiMui/
	 0/DyKM192tSDfqgVliiwV0JRXzdYwt/BvIDuqB6JdjfVTEg4NJfY28UpZaV/IW5pw79nb
	 LGlkpxIMA78eoPXpA3DWRRUXBlKJLwMF5xUOTOr3QZ4QIcOIzYxUtb5kY+wjkGDi56g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="iDlS/tNR";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5D9F606A685
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 19:30:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5D9F606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=iDlS/tNR
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so64160185e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 11:30:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798659040; x=1799263840; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vKjXgUAxlNcIuIV+RHudvkiHLjwGNzbPiSTmGPGcnyE=;
        b=iDlS/tNRFNftyxxHwLW/LH0jcXygIY/NoNGoRf9L+kMZZDZm89hCRYoioYukqwIcun
         Fb76ebwbw3rjOnROUPqiOCpTpS7DSsL1y2gQLRC5ToDeu5GV9aHSUvMAWfXsLlXm+b0/
         7hGTO3rokw9BT0f/4IuT4WnDgtMxWz9kxFlMPz1iqdiTce05xm9H/GDACRPR2foMOXg1
         BUCwBl4tuAN7WPie4vQBCF9b0p405YYLbHrqDFUfiRJ9IEODpMsXKD0oN3PRmxIDCRfQ
         yJkiOZrBmx2Pg5mWBScGS8HOpYBkVZkpiUVNICoc8arOvryboWpux5R/QgLZrUClc13T
         SxQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798659040; x=1799263840;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vKjXgUAxlNcIuIV+RHudvkiHLjwGNzbPiSTmGPGcnyE=;
        b=oXmrwAAGWkoji69LMPlpp8jbel1BRuA6k5aW2Y5knkSjxL9PYbxBDD3o0rUEtpf5jR
         /4/zu6ACyFMKNx+ZPHaxuqiOLCHwHxLrEXnNRUUeiBhwJTrp9ju7pYMLo1ArVRc61AH7
         cf15WfwUjeMpAQISXascF7XhkS/+R6mjNibF00qOQHg0yYGaX37eMIcljNHfCfPFq/1h
         U31tGRaO9aPZNlnhJ35pOJSPXt9FHLGoMK8VC94y5+QdUUjkHTAwzfRXtgPH19H0lfRm
         pyS2fFQuaZkdS5FVMpCKfVhVSPWch/zi1TGyIn/1Cls0SbaNy/kQlC1lvmg8ThRzzr5X
         BBvA==
X-Forwarded-Encrypted: i=1; AL+hErEo3bdN39pLa9hNHM/iitwHqHsvIdsjazbwBYtzAE6ATn1kHhbSn+Hsg7igNiNgDb6cPLibtoj4n78g7kc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjsM0eNk+2drCyGNd3YNobH5EP3kZod9eIil6YjdITzTFwDU1z
	0Y0PNYei2SKI0tc6pSAzEnadTzZhy5r/tpUwqLPt3oUtqgwRKH0o6vDamud3VWHLcfU=
X-Gm-Gg: AZFdTZcuL3JDQFu9m95ryAgMPz90MKr4gJEJt2bCSaBUavg4gtjesW7xXiX4IOPvE8w
	8O8bgeRyBlNtmSNTvF1ntuP9Tvxcq9zFZkK2S64QfKQoXCj/YBiw53QzBYo6CV2ouNbBd0LHQJH
	wLILBU8klrSXTVmeuPoA5bBhxxhjo60DBknN3yftI/L+ieOr3qwcWkremF/EoDDEukY1DDY9yrr
	Sb3Q3icXZIP1oL4DOScT8+xbz1rbYEl4eR+6B642ncLCASGst1CFdUx2DKiRTTzrbsvZBo/t/A3
	5dlDDAsbFeK+dEcU0G1bZzA/LT3cRN4GrBUowet8lQOyucEBUtSoWyVGFA4VZu8im+nQZ1TEwbS
	ZoDYuH8ddIg4cmjyJdMUgG9WLhAMMveUK4NvDC2BZGqaVrAXpF+sJG40kedmgAkGulKUef81qyO
	PGHMUDAR7qrHPHioTq9+zolJy1Ddx80Ibn16KmBpKmnc/6GTqfOmtugLD4Jp1wHM5NUIC3kCGer
	M3GuFGUB7Q75XiOiq4OEOU1md9BmCBGIfZToQEtqXoMkwKSbUW+pjEMscP8mrtHeeRaV/uuL0re
	1LYAWU+Bmp9QuvdHyG3XfzXMRRpBAzCF4gBQeS4ZzoOPmnlDA9HfQkBFXD9pmdT6zXmKQQ==
X-Received: by 2002:a05:600c:c4ab:b0:4bd:b9c9:52f with SMTP id 5b1f17b1804b1-4bdcf8bb3e6mr471661055e9.31.1798659040155;
        Wed, 30 Dec 2026 11:30:40 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm892950185e9.9.2026.12.30.11.30.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:30:39 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, James Hogan <jhogan@kernel.org>,
 Mike Turquette <mturquette@linaro.org>, Michael
 Turquette <mturquette@baylibre.com>, Krzysztof Kozlowski <krzk@kernel.org>,
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf
 Hansson <ulfh@kernel.org>, Sergio Paracuellos
 <sergio.paracuellos@gmail.com>, Heiko Stuebner <heiko@sntech.de>, Neil
 Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Jonathan Corbet
 <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, Stephen Boyd
 <sboyd@codeaurora.org>, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, linux-amlogic@lists.infradead.org,
 linux-doc@vger.kernel.org
Subject: Re: [PATCH 9/9] clk: warn about pass-through clocks with recalc_rate()
In-Reply-To: <87bj6a4vbc.fsf@bootlin.com>
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
 <20261218-clk-ccf-range-fixups-v1-9-3c515a04a7f4@baylibre.com>
 <87bj6a4vbc.fsf@bootlin.com>
Date: Wed, 30 Dec 2026 20:30:39 +0100
Message-ID: <1j7bgqsh0g.fsf@starbuckisacylon.baylibre.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Thu 24 Dec 2026 at 15:17, Miquel Raynal <miquel.raynal@bootlin.com> wrote:

> Hello,
>
>> --- a/Documentation/driver-api/clk.rst
>> +++ b/Documentation/driver-api/clk.rst
>
> ...
>
>> +A clock without ``.recalc_rate`` runs at the rate of its parent, and a
>> +rate request made to it is passed unchanged to the parent if the clock
>> +has ``CLK_SET_RATE_PARENT``.
>
> Isn't this colliding with the existing definition (clk-provider.h) which
> recommends to initialize the clock rate to 0 if there is no
> .recalc_rate? Maybe this kdoc shall be updated as well.

Indeed, I think kdoc is wrong here. I'll fix it. Thanks.

>
> _______________________________________________
> linux-amlogic mailing list
> linux-amlogic@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-amlogic

-- 
Jerome
