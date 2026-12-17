Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797476234;
	b=aEmjYmQi9sBr7cnQ78NUr6KjXHiDrKIAhLnCl4bjlLjJh1xdXcTS3g6zHSx8Umh3arG7
	 u0dfld7bDR0qa5IZl/qyMhtDTqn4g5Uy+GK0AzSkDao76F/YYAGEA1php02P+BgffrULs
	 mb99iDKvZEtGaWl18EM2aTrQjGzkKRw1CpYhWdInI5AY72dOZxWwwj9hgoVRVxVTee2nL
	 dkWNQ/RdNDrqBRbZv6eD/5MTbEuUc9Si6rLmdp8TUm7sQF2ZFWx1dB5X+XLKheGEEz9bg
	 UIzhSffv69J6pFYqb/yhUgg5Hp1p0AvSes6RryGgnixp2u84GRX4PnIn+46H6jv8shg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797476234;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=3XgLZN1z5fNdMRxCPQenbDVoAeu84/EKJK27DWhUr4s=;
	b=E8bLPvF8KrS427FgaWeh6PiD/qeZeLvfC5CxqUhDopyerO7j44BqzOEoGebj8QRk4rBZ
	 45RIPcfGpM4SKKZNiFlE086NNetKg4sXhJk+jBbUg2DsdrYdabUjS7xex4v82/lusk2et
	 XMPqkpZDjTEQOQjmY5R2z0hT2cGkXSRfwsQfdTopNd6ljuBw+qe4wMmtJrzcUSs3f5z4r
	 /VGOv8pEwhpiZsnkhtVt32QxNddpUVCGYHLwl1F7NUoZ6UVya49z/Ayz0CPlbHBpcFswZ
	 pGk3UBuwM+UgbjAiCc9hEdE0OerSx5sgOet14PrG94Y/GdZZEW+BbgVMZyIu9dZxnaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zl29CW9X;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACFF9606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:57:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACFF9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zl29CW9X
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce150734d53so146162a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 18:57:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797476233; x=1798081033; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3XgLZN1z5fNdMRxCPQenbDVoAeu84/EKJK27DWhUr4s=;
        b=Zl29CW9X3W0HHLcQd8s1xYV6f4gbUXl+XQ3Py4DkJ8jtIxD5s5BS3tmMV3orXD7S6q
         0Gq2MEvYXpfvgA+a/RvzPjtIMZl4nrmyokSLZxhX9Fpzx/KQbkbRTxbN+GUwhR5g/V5S
         lJf9mUqclSliHifoqQVmOdLlqx30LeigLxuSqkZUJpSGapdNTtbvVi+qQY0AabB+QbgW
         J4Ow5SyK8rVNSvQ9ypfyZ+OkWAdNZ0EXf7MLXbsztC6d59yF6FWtznXwMIJdy+8tYI2U
         g7qlH8ytsDUx0PEuQ92VUormb3Kao4vMBXA1K8xU9z9NhjZcIcEcoyhL4JcFt4hNt0vk
         fXcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797476233; x=1798081033;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3XgLZN1z5fNdMRxCPQenbDVoAeu84/EKJK27DWhUr4s=;
        b=yQbkOkMxd5WGhTeMOJaeKWiEXpirDAOKDUMhRkHdh3ad2LuLU6HtnStj+pDDLi3jJ0
         bP3YK/tOI7Vqq7fu3GBv6x/cy1JcGjjKQjvAAHFRjVOFRsSgnE7s8C91mTS3YS5mD2nZ
         jn0Xj4qGqJ+c+IWcvfpX7agaAAKDh7936/N5lVx9V26t2d6RCRzgDbD7buam0qor+gJD
         p7YhOZ54OCr7E+1pMfEsEQEXQW0YKCRQYZqrRBzCwB1b/8FErHUhsrWcAEEQ5Z4lgDN8
         yo/ISiS3hC4cQhuOhOmgS/bhbw/TZBMax4of6C0W3UZl7bkHIt4Ca7PNBoAS9S08m0xq
         BemQ==
X-Forwarded-Encrypted: i=1; AL+hErFnMw+ztYvhgWSr3zTZscbQY39OeMceeQkxMr/VdHuLg++1Auyqmt1JZsfb6pTs6p5DwrWCBmZDSL/MIcU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWwhxfHwmWhm1aXBqlg+K/atR6yhL1R+9P8xWK7q2H7/Gz5fPS
	jHzCQUzRxE4PXq74PYKvJoruDVGMXGCvlnteiJKEfoqrtbvAJxLZTO0t
X-Gm-Gg: AZFdTZczw5dEl8by8azj4q/TrnPw7VMIrVVe6bSWW1+4FPQbWgRB6m2mRXcYHbkqVee
	VqCYt+IeZ7nyoItKre/bMXV4DNKqqDS+JZmL0XnVmL8nXi0zZO2JjPsZ68Cz7B4tgs+8OCKuuc+
	smdHNUfWZK8ijFeMgPHd/QLF82wm4GEJfkamUyzf3PNjoguCc+xZHi6ooxuQRkbfuBHxHHyKeVM
	wr0Ejw1yvq5Oif1I/DonBrXTLEiza7WIajoVFMo7UpOmqWLcwfQK9ggE6Jal/gBt/qUwNuxKlnQ
	T34/83Xa7OZltk4v4ezZWxSBLDBzCoNM55DYqqJWnsDWtOuqty8UXKURTww9KiyirfRKro08tN9
	lG/FfvW6a8ljWrfgf3Urm8IgJsM8IyiN0/fDpMcTyu824MFxA4ffdr4PZrEltw6TgIGS+KazLWB
	SSyNDQn2sdfxzKBDK7Msk/GL1f1SwAFWQ9nmzXdHV69im1MLonfybcHRmmV29yava0XbEeW5WJY
	fq5FpFv2+s2x98d131ojLX5KQEh+Ps80w5fhFyL1peHHgCXDp0qSkutMr1jmSye0wbV+93nOkho
	nGxNqP/Ui6XPoMCJf5OkjCCCwWZ3pauUrM1mStD6neGqDlye/Xay+Tm6Tj0kNtkjMcYh4b8dXb1
	I9JSEfH2GKT8V+erYsIY+vXg=
X-Received: by 2002:a05:6a21:8a84:b0:3f9:ceaa:90e with SMTP id adf61e73a8af0-429e8f8dda0mr592707637.23.1797476232892;
        Wed, 16 Dec 2026 18:57:12 -0800 (PST)
Received: from [127.0.0.1] ([2a09:bac1:76c0:450::21f:e7])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da80e750sm4273200a12.3.2026.12.16.18.57.10
        (version=TLS1_2 cipher=ECDHE-ECDSA-CHACHA20-POLY1305 bits=256/256);
        Wed, 16 Dec 2026 18:57:12 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Emil Renner Berthing <kernel@esmil.dk>,
 Hal Feng <hal.feng@starfivetech.com>, Drew Fustini <drew@beagleboard.org>,
 linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH v3 2/2] pinctrl: starfive: jh7100: Reject malformed pin properties
Date: Thu, 17 Dec 2026 10:57:08 +0800
Message-ID: <179747622893.10034.884584617892123141@gmail.com>
In-Reply-To:
 <CAD++jLkOk6+ft8JsC_onqSg6pcz9r4Azo3LjNvYzsgKAFOM-kg@mail.gmail.com>
References: <20261206023035.36598-1-zhiqizhangg@gmail.com>
 <20261206023035.36598-3-zhiqizhangg@gmail.com>
 <CAD++jLkOk6+ft8JsC_onqSg6pcz9r4Azo3LjNvYzsgKAFOM-kg@mail.gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Linus,

> This patch does not apply to the pinctrl devel branch.
>
> At this point maybe wait for v7.5-rc1 then rebase and resend?

Thanks for the heads-up. I'll wait for v7.5-rc1, then rebase onto
pinctrl devel and resend.

Best regards,
Zhiqi
