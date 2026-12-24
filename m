Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798104544;
	b=mxn3CKQEM0hlTFDcbY7fsZNP46WIxgIc0errMSpVgocfoV1Io8rFd62JiyqdJ3OxWRqp
	 L7YL/rxY5B7S5J2a/s+nBdFu7x5I19+GGMJ6pHAg4ChbOb+g/5uC+1KUh9xghbT4+S8qN
	 KjQGsSsnYSw5QvU5Rd6t+/nt8bSVitkQRNUFgdvTODL2aJDajFy8qLP5t1ThMEhEtvWlO
	 IqvOOk8pU19Z+nOFDbxLmwVk4Lbi1zkYXhExlkeE54JRvtkklkWuvAx5xW+ccvLZ//O7G
	 od2dxRuLfbQbEoJXcYIgfX4AjOI+6pIG2Qvf4LpCBa18zFrtGmxZC54Cp/aBItmKmHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=e1lz6ofIWDv54dthcO3WP9r1+sGSIgNjGTxCG0m+hqM=;
	b=cRxcq9u945goxUtkCh9IBy/lVVI1+1DwZDi5M0sN2egOEuaWvb425msNf23OxFYGy8Sa
	 UyT+1sM8iNZbpMc+EVXr6mp7bOS8z7IgDZ2dDZg4a6k3E2KYdtpwMovHpY6yNQkom2tkx
	 Ds4zXpK43SDFtM61vJBA4cKWpRZFh4+Jez9aXx/dRKZz4Ip/2946mmAHNhgTAQeE2fNsf
	 iOPU9CuBlVcxNxvNI9o7ztGxk2OGMgzuYiXFlNZwT1jcZIb/UIi64lRqvVSrI76hSRv+r
	 7GIM9Qmflqx3r5lhhIoLpXlV3M61YMLrEKLuhLBt1ylIoKRRmLwMnpfrpRXpO6vLalw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C9Hx2l4Z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 277B6606A320
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:29:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 277B6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C9Hx2l4Z
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-924930e4f4dso2950806d6.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:29:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798104543; cv=none;
        d=google.com; s=arc-20260327;
        b=VNeAEBAegcb9wy7vHjxFgBdY4yVu8uQiPuL8trcoeyj3Wk0qwFoeJD/TBVC+v2aLSR
         9DXglMsv9TRgyrAcgoRp4CAKik3lDMU2k/1gnCXOPCr2QD2FPgQRqlOxwyCpbVSUSyoa
         EY25bBgXBVZ17sW6qLcGWmWv+c3PdADW1GhPWGBaEzWdQl1i6dpdOvyWk+k0+u2iOLcV
         N8QFSqNv8HboZP8lBTRpGZcwG+Y6/mxrhmt7SiidqM5WwPM1sjD3ThUcMdroOuwfz+4/
         fIa4FntdJ/kU7G5UfPs5mDhXlqUpyyRz4il8xQnHDJ5nNDxu9XE28inKyRj8YSoxGntG
         31tg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=e1lz6ofIWDv54dthcO3WP9r1+sGSIgNjGTxCG0m+hqM=;
        fh=i/VSaDIrNLRX7z/sNss+Y8RqQyAAuWo4fwbJoUxwrz0=;
        b=fQaQw58s2QvT8+TIJ5GvCu1HU/6yMlQwaHz70HDoQLmB0W8PcNJ1HzVSY1C0a+OLkS
         x2pyra6Qdk8cJ9UcXQhJoB5GP9x+lQDhi/71HrAHT24K9fcFdjfavoGMR70FlQO6nbzH
         IYAsS6qtnsxFXFQmrFUKKPaEtlm8iQT2YgKbSVgEFRHsOlvpjh/Nr5//1wH9nVzXhTqv
         3Cnzf0inm2xSZq5Rzrmau7SPndZH97u+JVYGtshyDljDe9d2RDLyi9/CqAVUDA65RiIf
         /T/YOEN60fUXqyYluucvZUQ6y2Kih0J3FtoE+WpZ5gK8CbVNCYyy3/mNZqsgahGIShmn
         dMyQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798104543; x=1798709343; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e1lz6ofIWDv54dthcO3WP9r1+sGSIgNjGTxCG0m+hqM=;
        b=C9Hx2l4ZBPHqTDfkSLCUYmZNrU3NQwXVQbX5XeHLtpUIAMVs+J/4kpFqyEqLwq5er7
         QOry04uOmzCxdoVDlp4C+A8nAo9Jg7bDcW3+DzkLwOksAzgJzMQY56ONcT7b75SwwYy6
         wFwtEI6V737Ak4QQE6aqCNoBUm7RYpLQviKd6C0+kkANqg4qLfy029egWqLFp6HZetGD
         V1J5R03rIRuK3LqafqtAJGp/okSIGF0kVpsNil3Wgqu+F9w6fKO5+WB1tepofASqea0n
         /px0ZmQOdcovgYjLDsKJdV6+lmDrBO9Pop4+LFWFB+HTwbl0ffPy+ski5pUa0Bz9OVkS
         xtsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798104543; x=1798709343;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=e1lz6ofIWDv54dthcO3WP9r1+sGSIgNjGTxCG0m+hqM=;
        b=dI33PHP2O/k7kr7P5r6Q2KP/QPet/j63b2PHi1C7oYs6iQPMCY2WJ31YLDMrCOwFXz
         sscJviF6LZNyHTiaHEm/4ZtWstEK/g0k5idCbFQ+eRCy2BjWv6lSxuqnPg29ykk/Y90J
         fj4mijwaqpUNEUH/Yqo6+XyEUcFhqIEDOF3Gk2GfK95sSjAHPXe+nZ0VjI37EqgunZrx
         BVkpMhBL/SpTfO7s13C2+Pn+p8k0dUgWCuVAZWbT7mxkR1GXCQORRXGLxLib51hqLX+8
         MGwTjXfBJ9BJMGLDXD6VAj/tHdQwjBNHWdHVTrZsBckt/pMLB25RIjk+CDNzjEq0LnsT
         zYxw==
X-Forwarded-Encrypted: i=1; AL+hErH139P5Z033/abhbuc9QBm0wTjNVwNdxLCIqusAJlaEaFN44LGKbMaPGrrH3M2HQRRzIm69nRFx8t0k2ss=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6MVvjYima7umWGVgNR28mJYUU+vr/53Jtm3+E0k2pfm+8acvD
	FGTZyaeZtmV+uUKwVpxzwBbPCgcb+4IPKXWjTIZgumbJzB+CJBc9m5sA7cSo3L6Ll9rc90zH9IZ
	vUQtQY4VMZdBk/1J1PLy2E9QWLpzAPkc=
X-Gm-Gg: AZFdTZcFhAguV3zBbMMY5Cplt2WkhHIZnH/NLuJudFFZOLkjzBaV8nSEVzQWyJBZzdP
	0WwlNgpG7JFlAspyP0CKHdyUPql2Eq9cegp6KQAfeSG/cyWbxzbL13CIyzpZIHJufzvnxuatC9z
	GliN1B5lPBGOexsgI7W4AChboA/XYlDMq2gHWFXrJWLXRSmJzqRBsITDYtCjIYq5ND1q2a3XLCG
	RGgQ7m1cHz8DGHcifVawqpdKeI4kW13TWORxODLRJujgZJ+cfEQQrMYNtleFHlMVoG9obQJSEUQ
	GPqHfm0tpscK9YfYTTVCoUAqkX8Nwy90NuJkxdAojkhq45cd0D2FnjqEkt3gkXxLN6BNa6dS9Pb
	J/zeiSbvzR+Ct9VrW/7hwr0PChyU5MB5evHWqIVCJNn3ddEF4L5oOeeXhnA==
X-Received: by 2002:a05:6214:1313:b0:924:8a27:beb4 with SMTP id
 6a1803df08f44-9249fce3551mr202206246d6.5.1798104543125; Thu, 24 Dec 2026
 01:29:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222-sc2-pinctrl-v2-0-1c5966113162@gmail.com>
 <20261222-sc2-pinctrl-v2-1-1c5966113162@gmail.com> <20261223-bazooka-mantra-61d57d5ce88e@spud>
In-Reply-To: <20261223-bazooka-mantra-61d57d5ce88e@spud>
From: Mayank Raut <msingh2127@gmail.com>
Date: Thu, 24 Dec 2026 14:58:52 +0530
X-Gm-Features: Aa3M54ou7DlafUeafgGzQsrYouYsL7xyd6-R1U0Yx_5ILqjiVD6qgBfJ48SqKKM
Message-ID: <CAEsGsFnOomk53qAh4h+Y7oBvnjXay-5hBZt3mmcQbpV6t3uVLg@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: pinctrl: amlogic: Add SC2 peripherals
 pin controller
To: Conor Dooley <conor@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Bartosz Golaszewski <brgl@kernel.org>, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 23, 2026 at 11:10:07PM +0000, Conor Dooley wrote:
> On Tue, Dec 22, 2026 at 09:08:20AM +0000, Mayank Raut via B4 Relay wrote:
> > +#define GPIO_TEST_N 86
>
> Is this an actual pin?

Yes. TEST_N is a real pad on SC2. It is the last pin of the peripherals
pin controller and a one-pin bank of its own (pin 86), with its own mux
field (bits 3:0 of PERIPHS_PIN_MUX_F) and its own GPIO, pull and
drive-strength registers. Patch 2/2 registers it as the TEST_N bank, so
it can be used as a normal GPIO. The A4, A5 and S7 bindings describe
the same pad as a one-pin bank too.

Mayank
