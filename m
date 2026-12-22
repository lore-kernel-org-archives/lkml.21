Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953865;
	b=WK5OzVEnA9RgpFWwJg1m0KwSyjRMLzP/iTUvuS1av5SMIjuQBDnhAW2aeBNGOIMKWNOl
	 C+QG/mcN5BIAtH7bKUuoksJ2XJd8e7HtTTWSo3upVlYo1HCadRvYebN7vej7EE1nTRQNV
	 3TDpc2O+FzQf5Sk9im1ab6FET3HHjsJoPafNcaDo/sHZNAMKz0OWWvREYWwcI/6pThHdt
	 YFbvFUsHfa0bVZzx4WUZVEbHiPxDgU4RcyD5Yas8XQz1Qb53L23fO7cVdst6+RATlus2M
	 EjbUUMQoItWxuMt0lgwtphsw5R6QZywtFE2UaPl7FFdmH1hSdn7h24ej64M+G0Sk7sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 To:Cc:Subject:From:X-Mailer:References:In-Reply-To;
	bh=cUC7vAe2wfLBkrbbD2ISQ7UN74hXccEo2ljDq6NNjLI=;
	b=sXCbCOjxZkzwm5avypFTXGrU5uILbft8f5b/pkhqgpkXfCfzm3/wqs8HxjS885jL4qUX
	 Wv2NpzE0ouBzEaSKFF8HYIev76Ci7xuoeUxMgXFkiPC9IJNZbsAClLexOj7qRGbgzQ+Pc
	 xe/pOvBLOWTkASaSXlnx6nRl8MHdRC5hgEQQnuWGWUg6O7LV25vsLeKAmoxD8SaifDb4J
	 gOoGmDCzmSYSqrKjLHljyUFF+S4Qv+tX19vjzyx+O9wweyf3PTb1VGsdB5mV96lfIRqtv
	 rN/woEUwp0B8zWlTboQ/rjTJ8hv3HNi4dQwNdtp8LJ/IqfI3iyeWadcf2imYUgHwgSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=ZJ9CbLXr;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CB37606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:37:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CB37606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=ZJ9CbLXr
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so9044085e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 07:37:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797953863; x=1798558663; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cUC7vAe2wfLBkrbbD2ISQ7UN74hXccEo2ljDq6NNjLI=;
        b=ZJ9CbLXrtCQ+4Q3YOr40+xufGnzXVv/NA1fW+XESofu02Mt6brvfJ5KiaOKq0AtYfa
         01AamW6/mXXg3Z2ApvFLll20z9Dc9MO2YKZzqHWzIl2oFoSF65bSHnaw0e5qP8WXq+ny
         1ie5leulbUALOGdQxzm+IlX6ZNFxv8QJNyPk+V3fCkIH0iccOTcTzIRo54SWPlZH6kKf
         q+QioOkB6UK5sdNNbSG/o+oPPuN3qLecRaXbK+apfQhgj+k2OLmCR+IBkGJby111G9Bo
         GNHjDDlvjVmWh9/A9v3D6O38UDNfD0HKuYjvQpMnswL/C4kPD2pcxhq3olARS97Zk1KH
         Gpdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797953863; x=1798558663;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cUC7vAe2wfLBkrbbD2ISQ7UN74hXccEo2ljDq6NNjLI=;
        b=A0rR3s51nssYLjvtCaFTb/cYMaRmyY67Bry9VfBO/2CKOt/B5x1xv2nlb35u8fl86E
         jViquBHahzOek73R+9vqTM9b2Peu8oXodbF6QAO5LcgZvYrW/0Zztzp3LUu8ZMtXh2cb
         2hgs0N5rfkAuJUxvDBEKCBCXJsprvdJ/CqOP0/0bw4lJu22ATLm9L3JNFJwu8+8NGcF6
         F/jGNPj8OMCAYwqyzIfeA94IfCmP3d67JDiregkkAapUKOwGI1UDz5C5a+0qQwx6ei7H
         6wB8Qh1vgBbMqJfoHRlIJ0Bsj/uZtCe46Njqr8yF6NMg9kARUCd0UudYYuoD+c8PhluA
         IMWg==
X-Forwarded-Encrypted: i=1; AL+hErEGPULVJ+efiDkjo9MSZ/INsiwkz4OsyGDpDjcwrhyhYNwLNTWFMBCNLRUvJflrsTllA/XTKgJhm1ZHNKs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGz440ksmE5/VVgJm6Au9LrC11zXpJRiavlWOpU/JlaJvGyMVvu
	hXOACMiHoRmn5dQXcY4TezamQvX/gVWI7tCur0eDUkKeRCtmxXhI75UsODyZBcpr5g==
X-Gm-Gg: AZFdTZfCDmxPANUzswKZCwAg/fzTLMjFYCDa28HlHHxB9M6DvZzZBAds/nXD094qXSK
	v5wzQsFV44vvXl7mx6ZlZ/h4PfwVCAnTcCb+f79MXutrUxgYinRNuV/51E+cSr0Nlo4Cs67Lqby
	yIKdqf4gvtWjWqUL0qwh254jsLjXAbfXlgMIBSkj31EyG3bjPLHVzOxnsbfiElqgNCbmjZA7daj
	dfpeKQZuer3FaW+uU1fuWCpJtvRYFIktaRgf8+bfFs6RTLHc4XVn/cEh7sC8gNvTSnlANp+FO1r
	unFvQW0isDSZVvI7i42gcqU+nW64uVtUCemtMIqdSYgRT6WZJcWnbQZbJ/3L9tbvBsaGMoNnFy3
	mFfMaczSx5KfLd0okrTZoBL9S2toECizsLASxDUXNm5x3j3lJBasWsoNKFs4qo+zFiDmdojAhei
	nI9nyhwCA8SXZsPLlkFzp6EcfDlUl/xWt/KBSBSIBEzL6rH+BiutaY8Q3OfdNHpJfgYUznWVC6m
	3upJFrAfw7o9foMiUEcAq8keE+2R3xOR+F9bSIZ5r6G5Qz5Btgk5xAOIU2S2HB1An2GMJp9Xpkt
	oYAF5LmIiCHaBpuL/1+XobtERBlMXqi0eXEhaW4DyVlUoaga4qDM82d32WlulOWOZ5PNcw==
X-Received: by 2002:a05:600c:8b74:b0:4bd:c248:797a with SMTP id 5b1f17b1804b1-4bdcf88f629mr46415235e9.5.1797953863532;
        Tue, 22 Dec 2026 07:37:43 -0800 (PST)
Received: from localhost (c131-94.icpnet.pl. [85.221.131.94])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm245379275e9.11.2026.12.22.07.37.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 07:37:43 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 16:37:41 +0100
Message-Id: <DNRDG9I7P3GX.D9QYP9R6GTB0@9elements.com>
To: "Andrew Lunn" <andrew@lunn.ch>
Cc: <netdev-bot+sashiko@kernel.org>, <verdun@hpe.com>,
 <nick.hawkins@hpe.com>, <p.zabel@pengutronix.de>, <robh@kernel.org>,
 <krzk+dt@kernel.org>, <conor+dt@kernel.org>, <andrew+netdev@lunn.ch>,
 <davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
 <pabeni@redhat.com>, <hkallweit1@gmail.com>, <ratbert@faraday-tech.com>,
 <marcello.bauer@9elements.com>, <linux@armlinux.org.uk>,
 <tan.siewert@9elements.com>, <devicetree@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>,
 <georg.hackel@9elements.com>
Subject: Re: [PATCH net-next v4 5/6] net: ethernet: add HPE GXP UMAC driver
From: "Michal Gorlas" <michal.gorlas@9elements.com>
X-Mailer: aerc 0.22.1
References: <20261217-umac-v4-5-5b09ed224277@9elements.com>
 <179787964766.3147.16663954144813611385@kernel.org>
 <DNQUBW9A0PT3.1JZ9BFTDCSHUJ@9elements.com>
 <51e8987c-a0a8-48ae-a938-044446d2270e@lunn.ch>
In-Reply-To: <51e8987c-a0a8-48ae-a938-044446d2270e@lunn.ch>

On Tue Dec 22, 2026 at 11:27 AM CET, Andrew Lunn wrote:
>> > If the reset also clears the PCS registers, would the management port
>> > keep reporting carrier at the old speed? Its PCS would stay at reset
>> > defaults until the external PHY link flaps.
>>=20
>> It does not clear PCS regs. In the previous revision there was the same =
remark,
>> and I have checked that case on the board.
>
> Maybe add a comment to the code, if there is not one already. Knowing
> the scope of a reset is something a human would also like to know when
> debugging issues.

I think that I haven't add it yet. Will do then.

>
>> Again, all boards "in the wild" are having two UMAC's (phy and ncsi).
>
> That is not too strong an argument. Can you at least make a single
> instance design fail in an obvious way, an error message and return
> -EINVAL?  That should keep the LLM happy, if you care about that, but
> also make it clear to whoever designs such a board that they have some
> work to do to get it working correctly

Alright, will do.

>
> 	Andrew

Best,
Michal
