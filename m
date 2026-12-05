Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796483868;
	b=2dAIiCV4DlNJ6kb9WH1oRI43N67tf3qRRGCTZkPbKHUMfBW6a/m2nMGWJneFx63H/jFz
	 xi6SQmV3GJAcbryH59ys3I6TCJ3+4XrpSMLuxIeO8hFAd59LT9fGA3Pxuxu0ISrq6whDb
	 VVxTB8jEALBLIp/LBJydcynuWiL00nBER1NnVbHUn4BuLhILhCVll3tJQ3/BDArorI6/i
	 CwWpWb947CsWUQNMWnMwH0fXisnCJtnBOV81MqzPWtTjU2B3MfUbWdHUM3uAOWdq/AzES
	 zO3Z5blW1EAPI0naD08WuNbCD0na9S9jMKKx5aIJasj3/JDl2kOWmsXgALz7KzVyz0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796483868;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Date:Content-Type:
	 Content-Transfer-Encoding:From:Message-ID:TLS-Required:Subject:To:Cc:
	 In-Reply-To:References;
	bh=Mm7GWle9Jw9kaCB0m1qr1qQpzOoWlhjm5PZa7nPzPtE=;
	b=CjdkzE5+54ka9joaqcZYRu2AFsE/nbmsHuK5dPYwFb5BDQIspnUq14OXcELULWqGQR/W
	 wPz9t27MwBJwTvCdzmT3OF/g/D2l25+3VrRbB4JhmtC0MUjvlsOXhylKa4uSl7u6esqk5
	 yo1EHrg4HsJnUZ3tj236ZixiX/PfEzTmqm4uHMTBGBckB+Gu9S0MEmsxO8pSG2NUgvb9V
	 1OX4Y7mrYS8wsISrhpwrXOIIlHhzLiOZEIyj9pttWSBDy71+fL2bTYSa15jsD4uXf+Xrc
	 0gAmaoM+xZhKs78r8QuMC70vSm05+XHgD4DY71Nbr/ND9YSHJmtfr7Jo3sLLGOMO7DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mieulab.com;
	spf=pass smtp.mailfrom=mieulab.com;
	dkim=pass header.d=mieulab.com header.i=@mieulab.com header.a=rsa-sha256 header.s=key1 header.b=NaZZEOKP;
	arc=none smtp.remote-ip=91.218.175.187
Received: from mta0.migadu.com (out-187.mta0.migadu.com [91.218.175.187])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23713606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 15:17:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23713606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mieulab.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mieulab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mieulab.com header.i=@mieulab.com header.a=rsa-sha256 header.s=key1 header.b=NaZZEOKP
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Mm7GWle9Jw9kaCB0m1qr1qQpzOoWlhjm5PZa7nPzPtE=;
 c=simple/simple; d=mieulab.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796483866; v=1; x=1797088666;
 b=NaZZEOKP853R70/poryqEeBzRuhPSzmdFE/9aAxKtJPv0t5IZw7wXsIE+bkV/gh9P4OY39Lb
 RvtS/r4bEYLEqfrx2Qi1RAV0iVIIeb2mpO2fhowftSlvC1FJCgtIWPMjfBne9vIyjefV/K2UUvt
 mscYwAWUcxfnDfar8m1ApsAEyxjq51LuuYOGojkF+Ra12A+U7DFtUSaX51AKqvkuAqGt4sZgnv5
 nq3s8SIIzNf1DNcGHHuHFUmsA64MVhY5jmr3YWZW9T5MqPvi2/EoW0QiNNUy3/evoryIvTnsTEL
 14XvaY7Kujz0JvWGMXJ5wk3QTcZIrGrrGzG+/4kgGQC4A==
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2ea0d1a782be4478;
	Sat, 05 Dec 2026 15:17:46 +0000
X-Mizu-Trace-ID: 2ea0d1a782be4478
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 05 Dec 2026 15:17:45 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
From: zinan@mieulab.com
Message-ID: <e798fca4f10331d4dacb80722925fa061fcd7202@mieulab.com>
TLS-Required: No
Subject: Re: [RFC PATCH 0/2] drm/meson: add HDMI support for GXLX2
To: "Neil Armstrong" <neil.armstrong@linaro.org>
Cc: "Rob Herring" <robh@kernel.org>, "Krzysztof Kozlowski"
 <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>, "Maarten
 Lankhorst" <maarten.lankhorst@linux.intel.com>, "Maxime Ripard"
 <mripard@kernel.org>, "Thomas Zimmermann" <tzimmermann@suse.de>, "David
 Airlie" <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Kevin
 Hilman" <khilman@baylibre.com>, "Jerome Brunet" <jbrunet@baylibre.com>,
 "Martin Blumenstingl" <martin.blumenstingl@googlemail.com>,
 dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <afcf78be-b017-485c-8e11-402b0948c9f8@linaro.org>
References: <20260718111527.119231-1-zinan@mieulab.com>
 <ac5ef957c03ab3bf3fdb464680f3b024a883aefa@mieulab.com>
 <afcf78be-b017-485c-8e11-402b0948c9f8@linaro.org>

> Please rebase on https://lore.kernel.org/all/20261123-meson-drm-create-=
hdmitx-phy-v4-0-3fb94f5534ca@aliel.fr/ and adapt your patch.

Hi Neil,

Thanks for pointing me to Ronald's series. I rebased the GXLX2 HDMI
changes onto v6 and posted the revised RFC:
https://lists.infradead.org/pipermail/linux-amlogic/2026-December/031503.=
html

On the HG680-LC, I tested 2560x1440 at 74.97 Hz (304.250 MHz), which
exercises the GXLX2-specific PHY setting. Stereo HDMI audio also
worked at 2560x1440 at 59.95 Hz.

Thanks,
Zinan
