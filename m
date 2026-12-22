Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972632;
	b=ettRJSyPpbgMOE9z6NO1WL9OqOfNGQ11RxgzUGRgMR1VGJvCh80D1mgH1aWDO0aO5mXW
	 rQQISph5y5QaTovvjE6aGVOjMn9ltzozQSgRDXGLR18S0Tx/ICb2iLFjDPyo1W9XF6Tnp
	 Xe3VVMkjbmfPo1/iYzkN4JXrJLen3hCFvPnAoauATg4iB+v7wjfdL9nbC9nb5hdBQshIc
	 uQ6GO7O189Zi7WUPokGMGiaSHhubcdoZvViLmNhA7Pzugxyt80Ph9PgDtH61q3s/VrS2R
	 bjJ1e6rML4VEawqMqMGaxbQgw6RJENm3YZ0xlZHnEenVUnOEPvnLd6kslGbBlMQbmRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=xyKmu+q9KBx3OZRmt/cBNMICapmDYQ60ACpHKA1apTY=;
	b=tm9iwDn7AqkpbcOA0xPQHtIGnkHIE4hYYn1RKJEvwO8kgBEZm4eSMX0uokqWe8hCuDN5
	 01NPtGnxffrY2RwiMwHUtFAJRuATKKP7yJkM7+RyywNPRz1eNpdkN6te7GLMUQpcnF7At
	 DytatQBYfyjLEJF0Q3zxw1ZMmwAMWqpsqOJFeBovHO2Eub+wL1riGGzzeMVsR8LjvjrWZ
	 AMKRqIFaq3xIrr9QdHylZGfNbGhYSil0cN4frawKpsYYTVo+S1pzooeSLoCtCBZmweB8o
	 XFH4F+N7pk56q6A4FkqDM9rOPLXxdBXwBVUrW4xxFpd6NgWdt8FPAxS8AU/bm9hNj8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jiHXMHTr;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFC71606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:50:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFC71606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jiHXMHTr
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ef43da58a2so126671f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:50:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797972630; x=1798577430; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xyKmu+q9KBx3OZRmt/cBNMICapmDYQ60ACpHKA1apTY=;
        b=jiHXMHTrjStZIcpMpvCAjdZsqjUxlm4t8bfpo3jP5k7S/paS9EjaXw1v3TS64M54kb
         DOauHIHLqZsi1wj2qs5tJhoUhnYix6+U4WtUoR28n7pTqawJbsXnH7uvB7UICgINesbz
         lg9xP5Vz6DHsPIOmc6N7awg5hqbm/T1s6D1c28OhSLEqGI/1ZHDiVZRYkJF+cCN6wVSp
         TvjgBBFoRgAdYi6cHmjl/rWS8Ib9W7q7YE3/TMNH1TZ9A7Bu52gwWNBKCkVPatPGlvNf
         CNEXkm+gPfI6xApYdxWjyfsqOF+FEu4m3ESaxAeS6h41U2B5MNWIedGxJIVECMw+Qdby
         K8rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972630; x=1798577430;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xyKmu+q9KBx3OZRmt/cBNMICapmDYQ60ACpHKA1apTY=;
        b=YGmd6vlw6AXjp8q/Y1+TcL2IupS1gF/DPbEndeiAACnt+R+mxILm3k82KpK9yPtEwn
         /MLfKcTQoei2EqZoPQc+MxxM7zry0RPv8X1AAcAjETtTf9UI60vavPoX/VsgedZ/54Zm
         1jXQzkEPOV2Mp/xd9t8Z0QfZ26A3ewMwK6HyaNEnbsDhf5b1bZwjkfW8CNwWmYBmqKlB
         yymb/2uo2Oe+SWWzdAxZxlrXt4oq2ckRFwdkTD0eBXZUS5eg3bgJwiuXb/m2A8Vc+Hwg
         Tn/pHdRSVaoVek0YuTZoEBvROiKl6h51qzJb8tcfVjT40RbHbtkRDzjRj1sKe9otUFOX
         cnJQ==
X-Forwarded-Encrypted: i=1; AL+hErHP3tuvtIJJ1Xrcg3p5GHskTbhWgWl25f1wJVWpAhDFe3hv5zurxgWs1NABVDzgmCEAZ6mJc0o7kHDFqs0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYKWYIR0arduFjgkp1ltaPovJbPBgX6RQMNw7dXbJhXxxDJIWW
	94JCrdeUFAm822Ni7HKkJciWMbD/oggYDsTg02t/zd4lrXyowVFzlWYh
X-Gm-Gg: AZFdTZeCQeyZTsxnYmEL4VXpZa5Pf9OkoZLXHP3V3cTSvYAv4JVB9ki108CYFta+iyo
	fq4yUVKzZn0WRb07OomFRk0pVbS1JFyF5WnJKPOzh2hnyviK+aH74CDrQodPyCG/OkPsrkZyYce
	R9Hd5C4PYko3uF/qQmaTC+lh4gYn0aJuZYBBxZ1RBRYUbz6hFrDHipiBmK+ZiJaTwqhnFRQ5LHb
	YIzSoxRCDsbCwqy4OZ88S9FFnb+TmOtxFGvlfPD1sU4TVz8pIdrWxpgrHZilN2sj161uRfMd6kb
	/ov7i08Zf/FtVzrqcvS/H8ZH8LH5/a9HMzsFIKKEcza6+RtRO9SOuvXp791Df6o8xq3eTHA7mZp
	ew8LQsPU/3bghTHdZDUE+uuCBzEVBdNFD482AoBtZObQO1IL8GrZTaMfFJ+xCYm+AjT/01wtx2T
	8RziokyWRWLcz9uSsBjTNoVTaqM2JczczjdgI83vYf2fhs4pmtolmbH0x/kmXNOFhQN05Kg2wsM
	4ow84xergGAvHXDht4h0++lrpZZHHirmO/aJpwYll751HWDK7QbVZxB7Fiox5a9dNlEPZHU8u4s
	v2cq2OsA//9Hc6oVW+uHGEGbbVrK1KOhTJnNHQRzoyFLKYk/TFPgKFkzAcN8YRabdOFij4PGJ0J
	oMTBGrO6Ng8ZKiUp9ygFsqGbaWJIeNm0cgV0=
X-Received: by 2002:a05:600c:859a:b0:4bd:8f6a:97ed with SMTP id 5b1f17b1804b1-4bdcf808602mr51939965e9.0.1797972630173;
        Tue, 22 Dec 2026 12:50:30 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm207041975e9.1.2026.12.22.12.50.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 12:50:29 -0800 (PST)
Message-ID: <3fd8b506-2dfb-4974-9ddd-3b93d9cef4df@gmail.com>
Date: Tue, 22 Dec 2026 22:50:28 +0200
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
Subject: Re: [PATCH v3 RESEND 2/3] Input: aw86224 - add driver for Awinic
 AW86224
To: Gergo Koteles <soyer@irl.hu>, Dmitry Torokhov
 <dmitry.torokhov@gmail.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
 Griffin Kroah-Hartman <griffin.kroah@fairphone.com>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 phone-devel@vger.kernel.org, ~postmarketos/upstreaming@lists.sr.ht
References: <cover.1797256849.git.soyer@irl.hu>
 <376da0046854828608e85c15b19d003629b57a7c.1797256849.git.soyer@irl.hu>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <376da0046854828608e85c15b19d003629b57a7c.1797256849.git.soyer@irl.hu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Tested on a Motorola Edge 50 Pro (SM7550) with this driver on top of
v7.4-rc5 (SM7550 support is not upstream yet). The AW86224 is at 0x58,
with the reset line on a TLMM GPIO.

The chip ID check passes and the input device registers. A 1 s
FF_RUMBLE effect at full magnitude takes GLBRD5 (0x3f) from 0x00 to
0x07 while it plays and back to 0x00 afterwards, and the motor runs.

Tested-by: Andrei-Lucian Bogza <andreilucianbogza@gmail.com> # Motorola Edge 50 Pro
