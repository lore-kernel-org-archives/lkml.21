Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797490789;
	b=cxsY3pgbdYnYAvC1d59reTpkNKFDivddGmhHVGUdAURhu9TbmInBA1KiYLPbbOfnjXLZ
	 3WdXmtwy/DyY/r9/JwHSMZIxeeEA/pcSbLD0HD0cUFFgFBuY0QTUxbI6g+KSnknlBBwLw
	 cJN4rkRwjaQcDGX+P5v6hSn1VnLDo0Sf8AvsuH4QRvPFOMSxuTPSwa+HKkPigICwKhUGg
	 NrTch+7pkvN8VfzLQPR6rJu6QpF3dq+7HhuD2FrYms8QO55BrMzDmleatYfGv3rIxkN/E
	 fk9UCqblDoWWbfT5aUGas57ZRrWEzVM6ZhCV3Tuab3E5Y3SUtoH7AVQk9BnO4+Weq4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797490789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=n/IeKCQjNBsEqwHvUkqyIy9x0JesDSHxJ3SpmJmqIyw=;
	b=hwKRbNRTQAJWkRhoiEcODoXOHqAVB2OhiotPwpod5hpq7XDiZTunBBd/XJ6dnU7nF9jd
	 QzfrrGrO7C4DtAun3DVmfIXFoWetFBwcX07uVEjXkQEnMxJqzbKV5e8XOcES3cwmo0Fxd
	 Et6TYQUmer5p/0gRMjZk7DhzgQWdpx5Be3xBG1VaFuyNAXiIZ/jcjHBIpWzALL/VcjF/L
	 TNTATXKpMX0n4fhFxWFYdk/Q7boXRkP25bIMGAquoUL9Tydnqym4v8GgoHvhBoyF3XpPs
	 1IsqF+D89qtyzRFeC3C8CzZDTbKWq6FFHLx09gWk7Cdi3scwoovfUFv6TPKVbPPoQLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kG4mw+dL;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3608606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:59:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3608606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kG4mw+dL
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-94b067cc4bdso66847685a.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:59:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797490788; x=1798095588; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n/IeKCQjNBsEqwHvUkqyIy9x0JesDSHxJ3SpmJmqIyw=;
        b=kG4mw+dLdSfjfM31c299OonJ1KFgzZuZwHR0nG33AfDQ5HDAEvMkQqqDjOcBRav6Du
         WnsPvM7aWiTVQfFyLRE8mYVV7ZtsLz++Db64IKati8fa4jnTntAlHdAYIrMEu9h+R0ay
         B4UzC9sf4c6fSdFPCADk83CfnKPK6uYOXVWUH9bQ2aSAtH0oDS4u3rG+kwNuwvh7/+gp
         7CRWBYjw9MnkL+jGYq+zXC8m1QX7uGrblqT97YWB7Ujs9sTm49G2vRgOCaSEQMC/SmMk
         gBYhrbojl7QGXRGD5f0G7jlcAOfiYW1YpqODmSOrZFt7ipZ1mdyeV0oUe7pU4ZXiB2xW
         P4sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797490788; x=1798095588;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n/IeKCQjNBsEqwHvUkqyIy9x0JesDSHxJ3SpmJmqIyw=;
        b=J9FL/axTTfLSBDPoEZPg0NIPlksSiyAYWQ0RbgGkkS8pBOo0FfmMfIVZMlXPE6rbrT
         J2gCcUyMGGgCtftDk/b69e6FEuitoT/FI7UPJCfcB2caD2JxjfVXvejToMsMTchF2eEY
         ryaMBpKF1UqdYZ/PvcAwlNfxCzb5xs0e+PG8XRCRkS0eNcgnZxKFYDmXTJ60qJkenK9a
         7/SXF3mxga4VkEnpfXfCNdbt4Inh9HOy8HD/4kJPwUdsd6lG9J/1vKciiwsFgfDaSY9Y
         KXjeOtD9OlRk1jm7gRe6ZCVzZ2eR5XTMsZm8nYaOU2ihQYZ5BVO1guj9Ji7I/+vInf02
         HD0w==
X-Forwarded-Encrypted: i=1; AL+hErGFwrJGKOwGAkiMM0ifNg9GPnGazlUarCjokUkHnKR8HuNeliGQsI2QN7rTsW7CkdKdrDDTVuGGmh25k4o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEiAE83dtl55HPomcF5HRTy5r+0iAGjsbZIAdltl69jTiClhMLY
	fKvms26l/aoDSexi9WOsmZY0ZkcblLevx5NexnYnPIDU/crUKehimCzi
X-Gm-Gg: AZFdTZfW73Zq1DVr6WbNN/GvTOmh4ImWfkYTKD99ix6TbFHNIZLeP8ZDIhMaaEsUsUc
	RcfaCXZLQ/AOyt62E7outne0YeOEPMGgi3rbeFoMLIE8UuJWSzWxsild6RO08mip5DyiZ3qNZXB
	HDHJ2IAP095lZjdUoCsisr1OEMU9gwg+cFaiYvODt3dyFFSon0wyO8yr7nWLk+zWDIlxhTWhjKS
	uOtMaQqDqm9m8IY8580k4+rVg1LLR/nDCuCEza7Cb8MlIYpSXqBythOSSJrTztx8eyzfl2TcSHz
	ceENoRmkeXYs4wFU4bEUU8i1SRQt2odZmnWCmqfaK/oSKFer4orTO3P4NsTfrAhUjHIMIfoDSee
	veVywDcZezgV3YUpGctBG5y7Xd3CAk1pOIJffdlcIUU61d5f9ke/69aEyL5jm+CoSyq81vtA5Ym
	f6Nld39SYOlWjN8aMFURfHKEdVCqojL1B5nfzrILx+Na2BY1TidYly3RN0GT35/CnVNHV6oL0F9
	GTeRWo37ZCUmYyA4njo2YsyMEDd9Kk+VFXBbP7BAFPGNQjCjasdQl7j0ItDQ2eXr3tJ3Y9MKJIk
	Xk8sex/Gu5A2/ziqthdp8eyo2FgILbcZZ5vOa6GZkAoQ9ctV8JFMeaCARcfIil20161zvHXQjXj
	ZJ8TXlEwMhrIIxpM8A8CoCCtZr2Jzbw8h5Fx0yC6AgPPMiAZdnimQK5DrWdpIyAxX69IDkEIB7w
	==
X-Received: by 2002:a05:620a:40c5:b0:94d:7587:2d63 with SMTP id af79cd13be357-94f120f337dmr144168685a.37.1797490787720;
        Wed, 16 Dec 2026 22:59:47 -0800 (PST)
Received: from ?IPV6:2600:4040:5abf:f200::9dd? ([2600:4040:5abf:f200::9dd])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d82361c3csm308135185a.39.2026.12.16.22.59.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 22:59:47 -0800 (PST)
Message-ID: <c1f5b0af-5bb6-4727-a868-8d01fbd03201@gmail.com>
Date: Thu, 17 Dec 2026 01:59:46 -0500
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
Subject: Re: [PATCH 1/3] dt-bindings: pinctrl: add MediaTek MT6835 pin
 controller
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Sean Wang <sean.wang@kernel.org>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org
References: <20261217-mt6835-pinctrl-v1-0-d20dbbb65f03@gmail.com>
 <20261217-mt6835-pinctrl-v1-1-d20dbbb65f03@gmail.com>
Content-Language: en-US
From: Haipeng Lin <jimmie.lin@gmail.com>
In-Reply-To: <20261217-mt6835-pinctrl-v1-1-d20dbbb65f03@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/17/26 12:20 AM, Haipeng Lin via B4 Relay wrote:
> From: Haipeng Lin <jimmie.lin@gmail.com>

[...]
> +  '#gpio-cells':
> +    description:
> +      Number of cells in GPIO specifier. Since the generic GPIO binding is used,
> +      the amount of cells must be specified as 2. See the below mentioned gpio
> +      binding representation for description of particular cells.
> +    const: 2

[...]

Sashiko alerted me to this stale reference. My apologies I missed it
during cleanup, will remove this description: entirely in v2 as it
is redundant.

Haipeng
