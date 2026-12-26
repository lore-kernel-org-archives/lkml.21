Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798251550;
	b=JV7L+N6KsNPDe2580HegrwH4bhOcfkwkHHv3q2LnM2ZIIewbXWeB9T5JsLSoQQX/HmxP
	 cPj+R5thR/ftMMZNvdaHdvL7fe51By6iZkrgAfLDuarzCByqPM4mVMb+5MIHeirH1BiMw
	 mDI3P1hInL9a2UEbpnVbPN2cjPDsr4MhVEGX5h/Rh/wkPt7ObS7R3hnqZ/Ugm0CAkoTiF
	 Og7qKdoU3UHQ+0vx9GP/Lo5DF9evj3yvDLbqT406G5iUuEhr0uZQ9ayasM0ciwKSYd/wr
	 1lXEyQdOgb/z6h1w6hz6EK8IOFeoV544FEUI/7e/rCvWiUH9Z9fpdwzdpvGELMaCwrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798251550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=z1HQMo2D8SaqUTIHlYwxmaeZTQP9v+EkAdQdurWrPTg=;
	b=u6eJSCklEAAcywXy+AOAmjK1j5PL1qd/Qy1i+fMi1sWyDEmhJ9oWBET+UemchBG9QS89
	 fawHk0wnnPGeNyAhhnqWySnPhEJYoSZsyK+bIdl61Uvr0nRrLPJef5VVpCHvIlQweP6HW
	 My0/3g0Olhv9ofgV2Mj9JhGbenX33tEVVIWh2mXZbr1c3JobdMU0UYrX4Y7jzPoqiVZEV
	 JcxuvPtHh8UzzAlM4K3LjqBAomt35dj2po/DslPGGvMuiK8lzKGQpqWf0Hmfpko2bhY8k
	 ysmDQmQIp9hmCwEIICE4J0T+YqVjbpaaMn9c5jQtP1R9cm3z3lKDekeL3P3xZDzySsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="s/xvfMMr";
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB6D7606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 02:19:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB6D7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s/xvfMMr
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1aefd1bf74aso3617398c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 18:19:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798251549; x=1798856349; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=z1HQMo2D8SaqUTIHlYwxmaeZTQP9v+EkAdQdurWrPTg=;
        b=s/xvfMMru4DjiQEtIU3BLdw/oCEw7lAziacIajmYQasRSGHkU2hP0yOe0Bed8H/2pz
         uBXnPuyosArV+uI8NwKqR9i2nslM7Go2luk94WlR0GLXUXFEuJ8bZfsfurL58M1R1NJL
         +RSR05gSOmqJcmkNLp1iTgypofmB835BVfv4qAeTIvLgH4z6VMYS0zAH4aAsqtBTtpV2
         XRBkNW7SHXIaXZtdtq+zZVltjF/xb65r6aO+uUMKzBQjun7kOGi+1+CKHKe8gfX9u/cj
         YMcem1pdNeZWO6QLqSyPYyaYEw3PASfXRuMa+C58wcug7kwGf+4f1/BI/OtFOFqz3hWv
         oh/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798251549; x=1798856349;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z1HQMo2D8SaqUTIHlYwxmaeZTQP9v+EkAdQdurWrPTg=;
        b=D4xWnY6pXh3HTCEf4bLN81V7LR6MxM7yzo9KDh1bEWk9NIgdb9KYyB8ImdmMBJ2YG/
         tCwsACEdLpRUQeYglPbCwUf+NCYK/eIJM/nUH1lsEvwoRe0Lz9sPvtMhrfkOsNRuifwd
         sCrScsJLV1NBv96IgI/Vc332iNHTlsRPAD2JWfipzPNarsI4bNXatO31o/d26kufQXIc
         OGPyHoDckHivp/SBwc1jzSkEPdlbzW2ypmBfWo8LiDRyncu11Btp/ilfu8QEtwm6ZG4+
         BjcepgcesCPLlpRrE93t5Z1l25MT19XLr/ckMyP4/JWlTLYQ9G74pqWs7je7TrPArx3A
         j2TQ==
X-Forwarded-Encrypted: i=1; AL+hErH3r220tfyApKZSHSrPUTSP7HfcnvxoHpkjsd+gssmT/TUeQC1Je2MeWSU0wQ7iOJfqg1xu+2S7F9vmn4c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrj9gxVeFIFpWrmDRc+p4D/izwhnBlqutE/12nMNzgAcfx9q6A
	COPkt0Kmy/erTExz2YnLYahXWJpJoBxU4SPL2Tguv3+z12e4H7zZZTN7
X-Gm-Gg: AZFdTZeftt+VlKPYmRDtO8BxqaXikAB5BSfpgs1++SKp54NUSghbfI3GBQ0dr/i4jUF
	DlLGUtX/Q3HqW+X8ldB9qG259oDfn5FHsOa2SUYWky/3bYWEXGeWm1o+LCQv+hRfL12R4PXM/W8
	VbPogcjsh/n2T7HG05N0MYoUAjd7V63OTrhm/xYpn6iVYAZAdOOxiVyh7zT1/CTe4a7vrshIkzH
	Q3ghRiQkAPg8JhGiQ9799Ipk3Xiv+qs2bK6qZ6O4qPKwKtupbdNUBYriPZy0zJsNw/lt1cGkBw8
	opHvf8AzJ2SMm8m+yh7vk4goDKDUeA4VzJkiDf8IMbs8BLWXXYjESjXzwYi9xoS8Hz9bvw8o6tp
	4H5lyXR8nqs3IjSL5bNjV5JZsZnv63R6fS9gQQrvrgHIgksjbUWZweUcLapV/mLmzR+l0++ZSHE
	RPH76oXLUSjKd+mVG7ZNaMydlPPIQ1bpJm3nUZKUhCblQ4+LgVQItycd+8J0Jl2bUi2voqaEWdJ
	sY8IvOF8QiZmoOTf+SLWfwL+9LKtLmCbwdMwC9y6gAhjr879juS6fNS1nQ4pECps2m3G9HOGTGW
	+LVHO0lySBev16YQQ3HQ+32ZK+sbLFWUEAuyVyvFcQtSzzhLbIHPwrF5rOBYFbYB7ggYVw4gKxr
	lYhhLrqZ0LVQhN1dB
X-Received: by 2002:a05:701a:6962:10b0:1c6:77d1:15a2 with SMTP id a92af1059eb24-1c9b9c97489mr12737246c88.5.1798251548765;
        Fri, 25 Dec 2026 18:19:08 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:1c59:69ec:849c:eba])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm60850689c88.12.2026.12.25.18.19.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 18:19:08 -0800 (PST)
Date: Fri, 25 Dec 2026 18:19:05 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, Oleh Kuzhylnyi <kuzhylol@gmail.com>, linux-input@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 5/5] Input: hynitron-cst816x: set INPUT_PROP_DIRECT
Message-ID: <ay8kFSlXjxf0Dtnu@google.com>
References: <cover.1791233147.git.daniel@makrotopia.org>
 <ff91fc6f203d4442d555597cdb455b476af9da50.1791233147.git.daniel@makrotopia.org>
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
Content-Disposition: inline
In-Reply-To: <ff91fc6f203d4442d555597cdb455b476af9da50.1791233147.git.daniel@makrotopia.org>

On Mon, Oct 05, 2026 at 10:12:56PM +0100, Daniel Golle wrote:
> The sensor sits on the panel, so the coordinates it reports map
> straight onto the display. Without either direct or pointer set,
> event-codes.rst leaves userspace to deduce the device type from the
> emitted event types, where ABS_X, ABS_Y and BTN_TOUCH read as a
> touchpad and a touch becomes relative pointer motion.
> 
> Fixes: c87a819bec86 ("Input: add driver for Hynitron CST816x series")
> Signed-off-by: Daniel Golle <daniel@makrotopia.org>

Applied, thank you.

-- 
Dmitry
