Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990122;
	b=e/k3SjxP+cvdSzSImmYBu00dY1yPWd5uJHzi68bjusobL4pdu2oLvtBymI3PJbdqGpQo
	 BKWUTIps9wt1wMy93G/BujLY+zKCpXr+GMVM262vihhdAC5WfUNv/U06UUK3sxuQ8IaKq
	 0Qc662ZKHQdIL5OUOQd+u+epoVck2cz5vKhfql5bqkhctslA5eRZWX2i/lUHA2IQAcRAH
	 FuTH49KQSsW27znuIOozNrNcWHxPObJtBGvkT3p8ClzICp0w/Z/S/IYUOYbXsus/3MZ3a
	 j8WT1uEfDjMdoUtDKgsaOPDEryq9gGyk+eX7zH8EAM6d+9gHgCgcRfSF8ztIAODHNwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=YJgsxcmW5yPen62CFlaRwsGzuYtECg6BjTjtBdQYfck=;
	b=wM4UWHqFgzb3c4wdlPOPitglN7ddzp6Qis1gCcwWvW1s1GvHM2QuLmisOCpkSPV2ycjf
	 bOK8HMfNd82ooXz6trF0IwMZKgLB7n9BDfPNBAiHbrly334OWpH7UHx7dtARCQG7wk31R
	 rICnUOFr/9ILeWXmOdo0xBKAVv3NFDb4t52yw21FwbWZOMg3Bp6wKtRKNxz8AzO5EiZ+j
	 JWC3s/cb+ZRdfYMb9XXCy8CzI+UK6uoCCrW9infXnc1EWtKAZWTDi+KNtG6INx4dQ+aLU
	 P0Gl6nQR2eAUdcrCQpBe0c85MrclYjw+i6aRjNnTXmR36eOtqtZ+YCY5DUDdB44F5dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Qra63E0I;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4741C606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:55:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4741C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Qra63E0I
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc1c1fd5bfso7370785e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:55:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796990121; x=1797594921; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YJgsxcmW5yPen62CFlaRwsGzuYtECg6BjTjtBdQYfck=;
        b=Qra63E0IoVR+zvVFXPvHqgcSj/FJEpogmJ/SgBxL+d21ZkKnu6p8Ve8ZXZXgyTN9kK
         rs8PBq+ySXT6JH0BbpfXt7oSJyOqqnQ0q5SNMScofGa1eMJj33zH4WO7aF9Jp01+QymD
         1Gjx6sCuf9bhdUqbZ++D4DQIqYWzgU0oDWgK6xVE+xgND1LNUl5bIP3N8cpVa6mkMTeX
         B6AJQC+yFgm2Dh2eUjLDGT82SjR4nN7w4Jf/NQD+VsoZuL0oBIjJ6iQxvcnKlnwr/ooi
         k57VC5yzv/u+hAWlRr6LQR48KKZL7LEjqNsMLhSwwgJ12iK8yYNh/kSYfDGAUi4zCa0s
         I8TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990121; x=1797594921;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YJgsxcmW5yPen62CFlaRwsGzuYtECg6BjTjtBdQYfck=;
        b=WMAYK2t45waR5MXBfkgSWB7eCPu19vSlySPGMh6FMU3rE8MQ+OakFzMsW3SrnwLgth
         34UJfMRlexoSLKgNiHmgx2X+8MFXC9rWT4eCfmGOtNhrN/WSgKVqi4EfGu0NArHYwF/6
         60bVolLncVyuuD1W9kqhRQSIsXXWVal2HtM5vg0iRaMXeCtkoNnVuqyS6sykKYFwrYFf
         Pjcg2O6mCOUeEA6IrHRl4kp2MInT+hJpPaAgsbwTmxRv6WJCoVjnPcQIjb3zFfFGTeDg
         6DZgSvq7MMTmkUiSldU0VIE4jLhWsPQo3jW8UHuEtwTYI/JRTDVoO3pQLtHRPPPDyF0A
         yNcQ==
X-Forwarded-Encrypted: i=1; AL+hErFbVhPOQ8/GQqItdXcoDy0OjRsFx7bTYkKh57xGvf9BqfGTC6icuetbVFdkVgQuwS0eWf7YqsED2F0tzFA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Pfkw4iJtH5ouAGq/L4tBkhzYF8/LkVDE4VJ5vOMBPBd7hWR6s
	qlVYSWm85bXadTkUIW9Jy4uBR6X6pqDimo7vS1iCf8qU+XpTmVIbG4WjYsSI9GWQ33s=
X-Gm-Gg: AZFdTZc0T0YnFcqznGk+yIL/ewV8t4TtS8CBQrwBLNd6VCe+3SKfnrJpdlRZybbXiEc
	HU7YcVqRD8fcFLZKHRQezGGz89L9g+HdJjF0lJPnPR1dc3GLJCnW7ig7yXcKGmPLL5Af6s0d7la
	2DKA3UeuLTAITlUigsUUJNUvj6AsMBnHSZtdWYoYDwUM5tkGMz2Km2WLF8Ylg4V/e8yaVxqh0xG
	o9Kb+6CwEDRaET8/3181gg6OOxyT+DeMVbichrVvMo3QV6YARYtkyRP/6DABFIga09o1damZTD/
	xuMuOxk3o0Y5brxSGtSig1dB7c7NyVJ/cq8UUNB6oXfi0gdRoybKdDvPpVKlecr8XgQ8Vxw/TKq
	D21hLMQkXZVdIJYnCoPw50rl+AmIUrjjvyM7EkJGj8vg0QADnSqfnEf2iX6ql3VhV4IBvVsR8us
	ajoZsOklt83/8nCAXkFf3USMNwEuQEZIUozOIKepR9hQA+0fXLLQrEQxRYg1JiDtplbQUpgjyCq
	L38Ukt8O9QX7gMMowzoRVXXc7OU2P4dQCTgRDFUgRNpwTaaux174x/6gQFOxrgPgF0fUysIPOhq
	SXQPZ8FaHQTKEN82bEfgkdG0DH79cW2fOAMnMkC1oq5FAC93ZiSXdqvll5Q1
X-Received: by 2002:a05:600c:6215:b0:4bb:7e4e:de53 with SMTP id 5b1f17b1804b1-4bc27b6b4a6mr48968155e9.12.1796990120817;
        Fri, 11 Dec 2026 03:55:20 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc29f65e3bsm44366225e9.0.2026.12.11.03.55.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:55:20 -0800 (PST)
Message-ID: <c1f4e96d-8fdb-4458-b692-4f035fe2f88b@linaro.org>
Date: Fri, 11 Dec 2026 13:55:19 +0200
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 3/4] dt-bindings: mailbox: Add Google Laguna MailBox
 Array
To: Douglas Anderson <dianders@chromium.org>,
 Jassi Brar <jassisinghbrar@gmail.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
 Joonwon Kang <joonwonkang@google.com>,
 =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
 Subhash Jadavani <sjadavani@google.com>, Lucas Wei <lucaswei@google.com>,
 =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 Brian Norris <briannorris@chromium.org>,
 Peter Griffin <peter.griffin@linaro.org>, Conor Dooley
 <conor+dt@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-samsung-soc@vger.kernel.org
References: <20261211025619.3129204-1-dianders@chromium.org>
 <20261210185604.v4.3.Ia186a29119b4b5c409815b755e0c2c3965b0495f@changeid>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <20261210185604.v4.3.Ia186a29119b4b5c409815b755e0c2c3965b0495f@changeid>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/11/26 4:56 AM, Douglas Anderson wrote:
> +            mailbox@0 {
> +                reg = <0x0000 0x1000>;
> +                interrupts = <GIC_SPI 250 IRQ_TYPE_LEVEL_HIGH 0>;
> +
> +                #mbox-cells = <0>;
> +
> +                google,tx-queue-payload-words = <4>;
> +            };

Another optional nit, R-b tag stays:
dts-coding-style.rst only asks for blank lines before status and
child nodes; the ones between properties in the example could go.

