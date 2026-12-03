Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326609;
	b=nzGJAofWSvksjEeER8Vlup/i9bUJwsWTY2s67/JS0sKLTdC8c1IzoRRTTzsw1H2yKX9c
	 zZZey/CL8EGejGx3wrJoH4rrPzswPjNmOllOiw8ljzAxEQ8feMxus7PDsznPJ4Jss7D9C
	 OVHI7iODGd2Gwnq7yL01t3MvmcPSmT6FST3QrPqHNmPS7yp91FfQ/hjWG5G08Xw0JR+UU
	 L2t4GpeVt0+FJ5x1Pfz6M5wSNlp1eCOnL8eZqoOQGtseZ7RKaeehQe4efCQbJj/ArFNug
	 t8Gg780qGKfmtfUjZxue3BvlTlX3j2ybvzqDzlAVdvyD4xXKVFEhxYUJiBu1ouVfxGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=Ezl5IU8oQIy9JhUodA4kLq0UFMYJKar7NA4oyCG/u1I=;
	b=W4IMcsS3u0cFQY21GOGoC8JEthMdzfRCBEqcJQyqXW41G0jaUBPDQ11jTu27RxGM5T5J
	 +Nk/kXHI/SyA+dLH6OcFm6uHVY2K4gePy5AKFFoGmRpWwCoftXNL2v55S0iWKvYQi47oi
	 gsSxJZuMc2QPGIgGnLByahrsWrgGwqMK+SdMCYlkaq//TUJ2mQje5xmIyalkknbBBJm8T
	 1/GF+/s/gQw7Za6yJzDTHDX85jnx+yUSfKjQdF6seOy6UBjxOStEzj8lEzVPT6eZxcn69
	 7IJw3/oJpw3ziscLkSnB6q4kjo5Tw8oK8SykOgrVJ0n+sK6o0QasWJ9UuEeJeXd4UCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LRR4znlo;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 049EC606A69F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:36:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 049EC606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LRR4znlo
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso1680205e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:36:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796326607; x=1796931407; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ezl5IU8oQIy9JhUodA4kLq0UFMYJKar7NA4oyCG/u1I=;
        b=LRR4znlooI72wuEkbIVIFrwkWsHmiYfUzkIRxISrJYIV5qyySN6Jll1RbSnG1/u7iA
         tyjpWtK7Cd3MymY8whAJJbmf3ra4DtdbYeIS/TC1J1MRmmbYQSLiv75YA+mLG4v7ByA0
         6EQEm0bcPAGi0bCTq76tC9QsYJyH2+BHndn99Oi0/d317VpybzomGzbpWvpJ85eG8z9j
         9iail9VBfOD8sgCxqTUdaAerz509829TLj528vSaC31iXVdM5JoGuG2kUlnhHVkiL91T
         /zxiua7TSxRDN/ysb0hGsIo9zdItlYQHL0dLOv4YqQ2PwQW94I0Hycmb/UuRyM4f1Isi
         OMsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796326607; x=1796931407;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ezl5IU8oQIy9JhUodA4kLq0UFMYJKar7NA4oyCG/u1I=;
        b=njOE0mcF9QLn2NbQsfU9xJsU743jsuoXPmPavJiALoSVnlrjEfJ2JT8gLrt8Pzt6i3
         Vnjf2o8MTygzEQsEtfV8KcDS9l1BVPr2yTyWK9/r5FSLbXuWQALHgZOJHOes3EUk32LI
         oniZAMyJ/JNp5F0uggjjUqR8ypwXOP6JUFu96ubr7AigeQ+FAUEDIvIWxyw82NEtuKae
         A5lCq58XmiFSUWGXfnV8ziT95Y3ScTLQ4NLft5g3n0DY/rVDCMS77jGclH7Fz5FkQ7TQ
         tOGcjKJRdkacKDsCDpI/tBeTeQArCp+GjADHP3ubonHsaByEgMGzlCNnHV4gvQ+Qu9Fk
         sRiQ==
X-Forwarded-Encrypted: i=1; AL+hErFcy0b+db3c0S1jjyaYHM/XrOpACgjnQUwK0yIo/s6FkV/XjEga9dXFMGwz6URTiRU3gDRoOkDUnFPquuY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/38G08cOTK+rWT/75TLX0kCd4aFQCKGMNNvBp9uwWSti9EwY8Q
	ZstVkEkPceABs5eoXPqjDA38GpwHRyeSmorUp6MwP5gLSIptfQJ1LY1IbFZIr3EG+ntOt8UadHx
	DiGks
X-Gm-Gg: AZFdTZc2RaMO4YTz6FY8RcSelZI9uVBJCN1XEjJxMlXpcZwoYcspzjRQc9f64gIgTdy
	YJNvRRTLSvmAE6EN3WEUHUoj6NQHh/Tx38CXsSs9vEWTrDY9y/Rw6IBKXsIFUY6qlajH0PVYUPa
	x4BHpucM++iVxeRFTrg7dshYbqGnO6X6/qK0QEDMrbIwk06zaTxHnuaP+NcwDxiPQ8h7TJFf06f
	jrTcMEMlHL7g7niH+198avbGoEur8X93+F4nUsd7MWBp/Z2n+Q1O93AuChb+NzyXfRUhIf4WeWj
	g7m01GisP1K2iTIbzkEyRdBffYDffamKuc2ejS9d3KXhu3P8sB1HKWTW9w6o73xbk34MdLiRFxu
	29j4vv140vUW7jRdBq9fsXvU45MWdZ/H3MzKjoAX3UBtCRHROFEML9N8X2YCNWFHz3s1Soeqy70
	VMXezkQz56NtjhMOAeaXZTmTqbfea35QiNMeu0wJCNg8o9IGesNADHvBhOwiOv8I+lkT6u/ew3u
	LwMGaUMevTMPXTMV4dru/qMWW1+vkg5vxYVz6ktYO9uDeXNdEYOzFV+6gO35jPUCaQKSUxg3y79
	nKnOV7xyrdmtbQVZcUGcbtJGY6ZyjH3BKMB6VSxszj7CM0wOsg==
X-Received: by 2002:a05:600c:3ba3:b0:4bb:7571:5743 with SMTP id 5b1f17b1804b1-4bb88813444mr1017697315e9.27.1796326607405;
        Thu, 03 Dec 2026 11:36:47 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe008d0c8sm105223395e9.6.2026.12.03.11.36.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:36:47 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: Dzmitry Sankouski <dsankouski@gmail.com>, 
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 David Heidelberg <david@ixit.cz>
Cc: Marco Mattiolo <marco.mattiolo@hotmail.it>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Petr Vorel <petr.vorel@gmail.com>, dri-devel@lists.freedesktop.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, phone-devel@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Abel Vesa <abel.vesa@oss.qualcomm.com>
In-Reply-To: <20261201-crosshatch-panel-v5-0-fe5a8c0a7fb2@ixit.cz>
References: <20261201-crosshatch-panel-v5-0-fe5a8c0a7fb2@ixit.cz>
Subject: Re: (subset) [PATCH v5 0/9] Pixel 3 XL display panel support
Message-Id: <179632660653.1541542.12377092224886458793.b4-ty@b4>
Date: Thu, 03 Dec 2026 20:36:46 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

Hi,

On Tue, 01 Dec 2026 11:06:57 +0100, David Heidelberg wrote:
> Introduce Samsung AMB630QY01 (Google Pixel 3 XL) panel.
> 
> Includes refactoring and improvements to the S6E3HA8 DDIC which is also
> used by Samsung S9 (Korea version).
> 
> Patches 7 and 9 switch to the new compatibles, so they must not reach
> the qcom tree before the driver patches land.
> 
> [...]

Thanks, Applied to https://gitlab.freedesktop.org/drm/misc/kernel.git (drm-misc-next)

[1/9] dt-bindings: display: panel: s6e3ha8: Adjust to reflect the DDIC and panel used
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/a16d739987d029d76025e1a57a06cf63ba1034ae
[2/9] dt-bindings: display: panel: s6e3ha8: Add AMB630QY01 panel
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/081bedc7cf324211011ea3c77e2a1ce47c826c72
[3/9] drm/panel: s6e3ha8: Introduce AMB577PX01 panel compatible
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/9b1b064eb3c7e1841e3a34bf59283a4c2177659b
[4/9] drm/panel: s6e3ha8: Prepare for supporting multiple panels
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/f092969d56bac4c31b4ca5dcc8ee4d7dfb28a494
[5/9] drm/panel: s6e3ha8: Correct the polarity logic within
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/b42a60aeb1391e3fe1008f190af35d8b6435c826
[6/9] drm/panel: s6e3ha8: Assert reset GPIO in unprepare
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/d50fa31a7069000228bcfc6ee7e507b97cf8856c
[7/9] drm/panel: s6e3ha8: Add Samsung AMB630QY01 (Google Pixel 3 XL) panel
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/3475fc73c9382a0bd3d54632a7969a3aa7ce5835

-- 
Neil

