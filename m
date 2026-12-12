Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797062837;
	b=CsAiWZbo7Gx33kI4IumQWaIIx+9iVwMzpr1maSbQk39J2albSljy/mgtwz9uRRCI0aMx
	 +PMQshOswvIlWZaCMO2d/R+tw6WiC7h8Gv6v5ug4LYtMt8PA/+AuYAGvopekpYIU+w80p
	 OqWHwJZVtGx4HcZwr+B6Xt+sWvVIQ18ryMRPpD8XqylPOzVGrjwqCv6pEWjYhvPDpJy5A
	 G5y+lAZmFkMTJLhxvmoku3JU8JLHr+/F0If6ony8lBlYOGhnXx/o3T2v7IZqnskUVVB91
	 JNUE5ApV5F91M3n1JEa30HUw3YR39D0nVUP46CoZr3gnfCL9cmAyT6UOmeHh5lAqQ5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797062837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G6k+DZQKCvTEWiztQ2FW1i7BTnzeGi0vS2w7r85CXXY=;
	b=zvDBrAlgmxjkAnLRKPP2mRLaD+214QhysFvIBkGma+KfzPLMw0ydhlxHEnHxQLinISZJ
	 OcaYYh0rfkifY8DHPbFUHYQQz9DqgbC6zIdCc2ivhrogOBOU9ifXHbCYTCYVGQ4TW3toZ
	 eoWK/Kf4iROXX5TZ7LkaHSajKzlAqbr6SVMmi+/ZFZEKf5Uu4MazxSinS/u7gtjcWdN+o
	 7nF8jOV3sGZMlkyNzpUmm/tAajkg4kKnbpFYAGvrJNnMptyEhkrXVeOpOdmM7mt2SYJCY
	 FdEw2nDv9t38rhqEl4ACb5NqDzvTQOGHrcAIDZV1tO/7QSkegf+V0JA0maVPh5BOY8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ATpt663j;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1071606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 08:07:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1071606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ATpt663j
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c559930c761so252756666b.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 00:07:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797062835; x=1797667635; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G6k+DZQKCvTEWiztQ2FW1i7BTnzeGi0vS2w7r85CXXY=;
        b=ATpt663j52bxds6v5nXbp/Pm6bX1PG9e6nwpT8qNU1Hhl/mbftMRJ6LMAb+KquqhMG
         19W14PdEHmFgXz8oe7kpBMMk/fiQWWFSnCMPJ4xbiIzIXsd4gZXGEdTGhqr4SxLC7JEQ
         dNxwsuoimLo8euYJzDx1/LCbUm1UdfEF7EJgtYNp63g0QG35u3AuvA3peLRaX0VfLPji
         NWftdLHCQmEFqHw9ck2D+gc2d/KSATD8cRu7UreZNLvxVoMD4nmW1LEXHR1TujciJqZU
         O323YXzkF716qU/kaLgdDfN0Sh90SnUrJRDvmaiDTLKlqhrHNxVbKzEG6jjKE8yoAOzz
         X2bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797062835; x=1797667635;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G6k+DZQKCvTEWiztQ2FW1i7BTnzeGi0vS2w7r85CXXY=;
        b=ee4JJlBx4T6vxM4UoyDnM8qRS1BTpA1XsBsirasUkReLm96QZ5Y4926DrvrV9TbfcY
         dhlUchhaJTP1yXPc3vOht2LwA9ATQ6pV+IRUt/RMRATYz8G7e8/gJEgG63JQxd/AMVtc
         Sr7QD+hk88YgR+8M8Djz3bvtridA/bYrGUkeAiCK8C+pusDCVHbdG/S+CChrOZ0PxWt9
         mgFZpJE+er82BN2aKPaJ4u9wcrLaEb8sRH+qHjxkboXevoRf0qErHDqmlz/T/jTbQ6NT
         I/Jj6WzYw4cVWFcZhJUxyj9hd9chvjHpa0PTP3owJide0FFXiAnlgfSNRWN67RgwC5h/
         h/Kw==
X-Forwarded-Encrypted: i=1; AL+hErHIpezkCGdHJnixtRxVvrUQDjTofjrRwkhakAazCvFD+SYpytT0gGTu1KvBLrAPRp5/GDc+Gi2XFrRz9c8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+7NUpbJtq6+UgQD0Mmvj1+DqrWnCORKl5XwYn+9DM/GV2om/r5
	Jz38R6LAsdj0sM4l+gugyjsgUcj8h0srvW9f7Bw6RNK6yOLopDnOPCA=
X-Gm-Gg: AZFdTZdxrMS6tOhOuDtEeMrXg+cHio3izjGHcYCdPIQPmphc7GxkQoM6PP0rouEd7cF
	Iso7/bGiTzBnD5MqnzfbB7moiA9J2aCzO1z9Re5hauLr1rEH3WumoCgoUbAZaTKJUPGoXcZYyxQ
	qS1H3fg9O8me+SMqxtUQNN0tH5IoMqoy5LZh2FziPNEZQ192l/9zOZAt1sOMZs+JEOXFHfJJq5w
	4JaVcRqw2RcUCMfdsiKhLS1HNBU15jNEWBL21iZDqigGvjAVXkoggDqXOlcCQbSnAxroB8uZasy
	xstPTHoTbpbg//apQUdrVYrhMyloAWuJZS7yuEmC4+ghirarNlwWrYB4bPzaaf18pkpmrXTqRkh
	c0ccHTZE9rJSDAbkL25ojPrjq0EHoPEzy4lzt9DGqC+ASXPKcrKgHzSFpFip25gLG/4OBHBUdJu
	B4QZUJLP2UEQ3mCZcNmEGJlDoND2mRTDICFbGmdlPHrKswbus5vOe4TCJoXBveFHhmZKsKjWYIt
	Sb8nduUwgEaW/VZFc9Fk72pn2PN6QJKwTkOIh02Yen9bdRFUhhBhsPNP697D8/ucfhWHISW6Zrj
	zWbbrA/32a0slQrlrE4ZdRbDAgZzuoGUIAE89p+lUKIbIGY8p0pBn9V95dZqZT3jEc8P8PE0wEr
	Q/rKT5+YIROgksVEcCiPO1NPXqv5oR1W8wj7osYGcVVs8YUbMJpC1sF7W
X-Received: by 2002:a17:907:961e:b0:c29:3c97:c994 with SMTP id a640c23a62f3a-c55f3982dd0mr24169366b.35.1797062835107;
        Sat, 12 Dec 2026 00:07:15 -0800 (PST)
Received: from sohrab-omarchy.taila18b31.ts.net (2a02-a44e-4ae7-1-c0e-6d5a-8ae2-915.fixed6.kpn.net. [2a02:a44e:4ae7:1:c0e:6d5a:8ae2:915])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d096f0c7sm177191366b.34.2026.12.12.00.07.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 00:07:14 -0800 (PST)
From: Majid Hajiheidari <majidhhdri@gmail.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	=?UTF-8?q?Barnab=C3=A1s=20Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>,
	Roman Linev <admin@mswin.me>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: sm6125: Add CPU idle states
Date: Sat, 12 Dec 2026 09:07:13 +0100
Message-ID: <20261212080713.27366-1-majidhhdri@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <4c592ccf-1842-48e8-8f3f-e5c65402377d@oss.qualcomm.com>
References: <20261125215550.1834075-1-majidhhdri@gmail.com> <20261125215550.1834075-3-majidhhdri@gmail.com> <4c592ccf-1842-48e8-8f3f-e5c65402377d@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Konrad,

On 2026-12-11 17:00, Konrad Dybcio wrote:
> You might want to add the remaining ones (you can ask an LLM to
> translate trinket-pm.dtsi into arm states) in a follow-up
>
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Thanks for reviewing both patches! I'll follow up with the remaining
idle states from trinket-pm.dtsi once I test them on the Mi A3.

Thanks,
Majid
