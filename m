Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797548050;
	b=UpXWC9DZ9T6/U9Fx22PAl/CbDNywEhdRQh7YoOnDr3t5i4gfLKlYpgdfevWhsI3x5PeP
	 FjFeEWo8YUivV5OuqBageB51Vw5TSAjQbXzq722qqgxdB4tSe/UQNw2uPUEbazQNxvF/I
	 52ErbLuR7mmzvcR4l9F5FYTU4F76cwgJCy0Xap/2vB9ddKpz1CxYLUZljj/JdK2HFI23w
	 kdIVHkFxGMB4xIUwoQs1dlVEKnjY7bL6qV5oNdzQGnC7dR/yoS+UkmvX4Tt+fDM60fN/v
	 WPO2tP5TLuLZaw0pJvwZnMWiWkfhq/CgbWm3swjnxXeE/LpHstdSlPM4pN3oflmfkKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548050;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=cPAYV2wkJExc23yPfMFMDBXTsYHAye1kQRvxnPqEkKk=;
	b=y57T3c2V9VdBGev6NwotnnX0uFaiZrrr2NBxY5eqBmd7Xpag2Hc03BQkeipWsJwZdllt
	 DE5N2kLKmTtbPSX6sRWnTQoIBuswcWS+gKTcGlYxT587+lzYanSwa+4/dD2X7bZq1InRB
	 DEUJwUikNz3K8d/1byQ4YnEI/Rsnv4lJg4SRqzWa0i+Wpo42XQQ+C4NTbgahB983tnUeb
	 WntO4cpx+6kZvVOESUtAstJnN8onoYDOVa/MwCDSBWgjD1hrFYCxxzI0z0EvnoM0PRQU5
	 yKxZXZHBaAcHlK7lEybKeE4P5QeJmSIL8yUQNC0I0qaDKjqhCLp81MLLjXdq8OIy+gw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=i1SLX2Ij;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EEBE606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:54:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EEBE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=i1SLX2Ij
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6c930481f2cso1900568a12.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:54:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797548049; cv=none;
        d=google.com; s=arc-20260327;
        b=HpnfSFOPAN0puhtLfHrF6NiMwwv5ctamkbgYGWZcg2pNz7soYmnAlnZJ5EX+gIrE3Y
         JfMQAECcnVjhvUYcL0v8sXTAf8javTIrmd1jOfhEGbR796ifXZK70Np9qVts/f16aplh
         XQh+VAbejUC0iKSI4SwdP0T/CZIzx5Mb17EtTg9rKxGpxa8tIioNyc/CLMlDIsIzCS5y
         wbAthm8wC1UYM6jXzfqxAi2pbM/TF5jE8O8OYXUOw59rggRkmtynzX+GDYtgoW3lRwk8
         aIoXOJHpXg52Bk7MnO+2WHfZIvkkUZvQn1gLkC9ns0nETTfo2e/zu0+4TTOcDEVy9TLp
         xfww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=cPAYV2wkJExc23yPfMFMDBXTsYHAye1kQRvxnPqEkKk=;
        fh=pJcgU0ZEcbAoMs5bCFE5vxvLNOUYHm8eAHTBQgJSl0E=;
        b=H40e8c2gE5hSFZLkJWfMfrtnkn5gqEKmLWyrV6mZAbT9iE8vhXJ4V2+eVihWDmMXhe
         nM+sR2hRt9CDvGvf7De6+7i+8jdsO1Wk+EhYdoxToI8TqqJQxP1e0B4agb3TWsOW11fx
         6qvrc0BgouUXSA5mLGcTrQMnVX93G4Itug7vwjmVlrzOvKW0DG63L2M+wp9FupKFCi1x
         7IUNYWSi498Aq3rg+p/wNjFj0kCs/G5+r5j536+cNWWGyj8SomCkH3iob6iwlLBW8yc5
         kQ81yYyIBliksV10igQ5ngk5RjFzqoLH5mySomxNtuqAWwqNCkMTfGi7cBkVxgjEoO/R
         ApGg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797548049; x=1798152849; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cPAYV2wkJExc23yPfMFMDBXTsYHAye1kQRvxnPqEkKk=;
        b=i1SLX2IjoBecLAlVnbbodwFD/kaMdM899jXEDEuS9SVrT5as5SWo1MM4NUdVxpU6h+
         YLHvOKWx3b+ybDav7RNXS1TtGkSvuXcn29Jq5Own86srluiSeAUkc0dBhl6KBQtgqwE0
         iHUPEcPGsAxZtvtD5p8mcWcRZnHnTWz+pu6zY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548049; x=1798152849;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cPAYV2wkJExc23yPfMFMDBXTsYHAye1kQRvxnPqEkKk=;
        b=OLxCn8hl4KTU4nSlR53gSpjMZnRaR0YdaN5HsW5FX+/YB/dfai2LBtzwe0BBsOcL5B
         sYZfSU60NGTnR1WJ700CJLOOjkhqF2i1JNdQROIZu3ytgB3rE5odbGFJcpruNPp4MFaA
         dIgb7u+ap/y/WmnpDAgaPTdlwjkEaiThb2dTsmblRJznPvO6fW1TZ6lOuGd/pqDVsyrC
         A7rvM+aNm5w16mxB8KCp45WnQ+pD+xsfZrB+pepYfQ6bDqXdfPD7hpMY91HN8etmk0NP
         Vz5nsZaYM6rTReZEae4GDfbTJMjkIKi1MtXpqnH6JhN3FQF4gz1kKYjiBD6OYNeTNK7M
         wFVw==
X-Forwarded-Encrypted: i=1; AL+hErF4s9/HCVZITsNZLFkEJ68YuHgL+sOvDdVI02uP8YBSRynbe1kz07LvCWCd4hGc6ixZ3em+ZeQrMsKHiU4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRR9cwtxkK2+QogZ/iBYtXhYqJCDuwRAO18xN+JZKXyOc/kXnX
	n0Z4B1aux1aUuxOeawV9wj4HhXjZPclo+GZxOyS7f4+j9rYOTpYSVvILWWOJR5MhbnJYYZR5FqT
	TMdhb6xBhea9T5lQCvSz6qsmhICNBlzjErU77TKM7yuuCyO6Ij96AVA==
X-Gm-Gg: AZFdTZc7GS1615xF39wwJ/KqpVysO/HkpddE8dLt+Ge5NmwAlKZQbGvrZ02ATs2y3i4
	X3wxqRxXaKb4vytbYbGoj7UvoxlIfVCxCeqjdsipO4DYwdb+hUsU+Ti5nOT2/1yWULNy0lM8Udg
	T817U5szixkOcI6pvtTVReMKfAHxIOe7YuV3oqYy4yiFQrAl0+Td3swS50G076yC1yo+ZtRKKu8
	ZwWDQJm19qIJi5FBjFVeeSI1c1mTFuWwiO+PGPoI0bxNmBhIwHEWGn1Scf0Sn1VTcIPXLOQt3rF
	gJN8o4wuuE6yFvPUU79KPHazV7Ny6ILQdtzYsEENts75IO8c1n1povUNa76EgH1wGLDJH41wDVU
	9OdZ262gkhykLnn8ReTeVGEF9gedXgC6y/Cv1Byxkdir34hdHlD9iOeeOMFAIZ0ZmVSf3oP5Zi3
	6HhUjtmOHa9Jozk4ih
X-Received: by 2002:a05:6402:2115:b0:6ba:7bee:e0b0 with SMTP id
 4fb4d7f45d1cf-6cb340f682amr2141604a12.8.1797548048956; Thu, 17 Dec 2026
 14:54:08 -0800 (PST)
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 17:54:07 -0500
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 10:38:27 -0600
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261113130858.RFC.v2.5.I1683fb18dd1cb29680af5efb2c2d3c3f539af0f4@changeid>
References: <20261113210918.356261-1-dianders@chromium.org> <20261113130858.RFC.v2.5.I1683fb18dd1cb29680af5efb2c2d3c3f539af0f4@changeid>
From: Simon Glass <sjg@chromium.org>
Date: Thu, 17 Dec 2026 17:54:07 -0500
X-Gm-Features: Aa3M54q4cYjPw8DIFRpDr4BrbB1-B4YIGRkMjWiN3CoEy_7cHDZQj_oNwlWqN1I
Message-ID: <CAFLszTgjKC1ef3Qbg5FRLgWHn78xe7+-7qg+boSgFo3_beoTZQ@mail.gmail.com>
Subject: Re: [RFC PATCH v2 5/5] arm64: dts: qcom: sc7180: Add
 sc7180-trogdor.fitconfig FIT config file
To: dianders@chromium.org
Cc: Devicetree-compiler@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org, 
	Julius Werner <jwerner@chromium.org>, Michal Simek <michal.simek@amd.com>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	linux-arm-kernel@lists.infradead.org, Simon Glass <sjg@chromium.org>, 
	Peter Griffin <peter.griffin@linaro.org>, linux-kbuild@vger.kernel.org, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Chen-Yu Tsai <wenst@chromium.org>, 
	Will Deacon <will@kernel.org>, Nathan Chancellor <nathan@kernel.org>, Devicetree@vger.kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Nicolas Schier <nsc@kernel.org>, linux-kernel@vger.kernel.org, 
	Saravana Kannan <saravanak@kernel.org>, Brian Norris <briannorris@chromium.org>, 
	Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	cros-qcom-dts-watchers@chromium.org
Content-Type: text/plain; charset="UTF-8"

On 2026-11-13T21:09:09, Douglas Anderson <dianders@chromium.org> wrote:
> arm64: dts: qcom: sc7180: Add sc7180-trogdor.fitconfig FIT config file
>
> Add a FIT configuration file (`sc7180-trogdor.fitconfig`) listing the
> SC7180 Trogdor family board DTBs, allowing the LZ4-compressed Trogdor
> FIT image to be built with:
>
>   make \
>     FIT_CONFIG=qcom/sc7180-trogdor.fitconfig \
>     FIT_COMPRESSION=lz4 \
>     FIT_FACTOR_DTBS=1 \
>     image.fit
>
> Having an in-tree `.fitconfig` configuration file for Trogdor produces a
> FIT image matching what downstream ChromeOS build scripts
> programmatically generate, makes it easy to use `fdtfactor` on the
> Trogdor kernel image, serves as a template for future Chromebooks (which
> could encode board/SKU matching metadata in configuration match subnodes
> rather than combinatorial `compatible` strings), and helps community
> users building upstream kernels for `sc7180-trogdor` devices.
>
> Signed-off-by: Douglas Anderson <dianders@chromium.org>
>
>  arch/arm64/boot/dts/qcom/sc7180-trogdor.fitconfig | 49 +++++++++++++++++++++++
>  1 file changed, 49 insertions(+)

Reviewed-by: Simon Glass <sjg@chromium.org>
