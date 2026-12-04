Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392782;
	b=bcBXF0iH6DIQgYA1Dbj4w3eNpWHnsftQhBEv0W82RQvwBh9AkWn0pk+xG/FRamWxBEfU
	 qB5Uup80eCG7VF5DTz/Z88AzS+FXt89x6AIw5fO87pRsZfBRFkX4jR9dq0jzSw5JIgfpQ
	 loS4k1sONfA1h25PRHUVW4LUr/NKjY3Y9dK/M8R6juZUajUVeJdHn9ouz6KXyWPRidOva
	 Xo56W7fx/NNHbceWDpP7P/ScgyrhuxrLUmR9+u2k9gOp13OIzaQrHylnGjXsvbkI2Lvp6
	 RAOm+V2aPOGGTA/4B3j0lx4U6QWfFcTfAmV8yZAp9qu40x2+bYyDGU34oZgHmCnLErA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392782;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=8QuyeiVIsC4b9AmhMQp529cbbDbTzsXMpB1Ua0/IGdc=;
	b=11OK3vUFyLBAy2QTmEHmv/y9zmE4QLCrz7Ql6apR+MpuwrtYc3/L52O0kjaN1iNQZ4L8
	 Jamqhi0t/bXDkEublng256lJdbXdq+8owsiFpw3b0NygrXNTU6U6J3sP8I8TRpSNa0gRA
	 Fpubb5dRFC+hDbmsbqatXZV9JSfDKUpNj0XGUXzXkGIgUXd2h9QWDoK5C3wdoNko02Xc0
	 uX0+BZtR0sx25c/7O/HT5oku0F/QEoXco1FKuc/XUc7QsejOc7Fz3Oh+vbi7FQgWUk+J0
	 IgYeqAZ1+r1yIpc7ORerq8kBr7hjnxWvHkLW58By8UV3AF4DQX2hIbJ+hsf9uvPtA0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Vlvykbgx;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=RkBR6wg3;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B74D606A680
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 13:59:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B74D606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Vlvykbgx;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=RkBR6wg3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796392777;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8QuyeiVIsC4b9AmhMQp529cbbDbTzsXMpB1Ua0/IGdc=;
	b=VlvykbgxcdGJTr5CC3CzK7sE3lDE4q3n6pBQEbQ/Bzf+1j/7eDeb2g7enKJ/gRuzQ1fceA
	a/NsppbD6AWBQESQJlYdUxYgPAJkIh/4UlwGhrqVv8/7HGTy9jFWZGTPNJjqN0RumllbLC
	YnNHMNWsctFAoCIT/zKGGBDlpWU/i0Q=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-67-LbgevyVfPA2NdufrAHXl9g-1; Fri, 4 Dec 2026 13:59:36 +0000
X-MC-Unique: LbgevyVfPA2NdufrAHXl9g-1
X-Mimecast-MFC-AGG-ID: LbgevyVfPA2NdufrAHXl9g_1796392775
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4c6ed3aad4cso586304f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 05:59:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796392775; x=1796997575; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8QuyeiVIsC4b9AmhMQp529cbbDbTzsXMpB1Ua0/IGdc=;
        b=RkBR6wg3EOJXRiWs+q72lz4zuLf/2wDJXNrs1fWfoPTM/Y+JcDlWlKzuO3GqONhEto
         3bnQbw9mqAXzAtXzfH5amnwfuwrDLjM5eIzCUg6HuSMROXVjsWzZy5PjvOjsAw6d2mTP
         9Fq4SK3nvV9+GMK0BK7Qa4C41dfPic2qXvS2FaqVCtDTWszZjQ42EP58RI5iOfSvb3p/
         /ttW4UmonVP8g1bfS3iS01cmeTOmM+juCsdZm4FXfQ22EMtQmM1iFmAyra+fVfQTrqqm
         Pn03wXbVLIgVsUone/AII0aZUyohom9x30P2MDZ6XJkxyCLkmEw0O7ZTBrxP2rCbs4gM
         zosw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796392775; x=1796997575;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8QuyeiVIsC4b9AmhMQp529cbbDbTzsXMpB1Ua0/IGdc=;
        b=zTx3M2qoLNzyjho/B61cC8ntPOnYq/hWOVRBTAJdeGiNZzNnTPvUf65zW+dj0j+gIc
         WMckMG6pskUmhIvCI6Kda1wESUu557iHKqCooLzd0Kn5EdvGIehl+eqDbIld4m9BrxgA
         eUiB3rPhAjkHO79Cghnlv2492oqMW7VebTdVjJ3sDXxg0k85UNOTazHeIPh/BrW9HFGF
         x9FSInckW3LPe1GfMbngUQDlIXz5idlJR5RuO9Vajv4ELtDXwyX2AeG+8Qy+4TWPOdhv
         dIUfvghKh26pjqu/QAXhlegc/qp3k55zRVOA9J12EBDG5UygvYOqpY7piz7bJ02smdHm
         Bbfg==
X-Forwarded-Encrypted: i=1; AL+hErG6/oliPh38cSLiZL2nN5F1n1lakSIXt2s1BtpRKGVRiJVOEigsNfXfw5LkMxgdP1CBQVbhioTCuSlObVw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtb6dwVR/AIltjK1rMhFHlWHZ6M7rl/OpX9/YRoDQzJsm57KG8
	cF4J9HipRvU640c7dQhtCTctBjaZ+JjY85aD2wdrA0Z2rrVeuKFtTB6stsJ+JWfMtpS/VIRiTDC
	6k/GkeBv/GlDVekLiKJQ/eRmXU6SiXdF5TAnTaAkrHcGrEhqhImDQIWAEL2mn9Z5V9CyAovELsQ
	==
X-Gm-Gg: AZFdTZdKWt6KPwPy9+KL+Qfn+Of/L50H9ZQFXGw7iQti9WuZLie73hTYl14eGnsNzff
	XpIBUndkx11C4Q1tpWTDnaBoqQ9YLRctkZczRl1Dft2xLEojn2foyCJACfs5JM6+svLmkwEyiAt
	+NoM6nM39XBDVte3hplo2VfdQ0ymhlnHiKLfD4uaJGbEkEzZzc/LFyNaGmiUlZTS0u+9L7FmADm
	cLH0DYnV5v3VbshR5huoT9AIrMhhhHmhpo1lfci3FqRRYdHMQFZQ07aE7q1xtnOgdtqWLqlyztU
	RctZZwedtGidJdWhLft52BpNcDhS9lvxxAQ4RAop2Tz+k64eb5wfwuQ4P992rX7Jv0+Db/hI1Rz
	X93cp6wHGUB4TEfJsGLrrAmL69jb01Mhd4KPWlTODc8vmjNZGjyD+/FKE4tASqCZouQkI8CSRyB
	F+iY2r2MMYpiukDQlBUY2FTdggPqLq+O7ELfwHqLZAnNM=
X-Received: by 2002:a05:6000:29d4:b0:4d1:90cd:c422 with SMTP id ffacd0b85a97d-4d1e2a1348amr3149220f8f.3.1796392774807;
        Fri, 04 Dec 2026 05:59:34 -0800 (PST)
X-Received: by 2002:a05:6000:29d4:b0:4d1:90cd:c422 with SMTP id ffacd0b85a97d-4d1e2a1348amr3149186f8f.3.1796392774428;
        Fri, 04 Dec 2026 05:59:34 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0d4sm5763841f8f.29.2026.12.04.05.59.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 05:59:34 -0800 (PST)
Message-ID: <b3425eb8-c4a7-4dda-8e9b-38aa9c978477@redhat.com>
Date: Fri, 4 Dec 2026 14:59:32 +0100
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
Subject: Re: [PATCH net] net: pse-pd: tps23881: fix the disconnect event
 decode
To: Carlo Szelinsky <github@szelinsky.de>,
 Kory Maincent <kory.maincent@bootlin.com>,
 Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261128100648.3237097-1-github@szelinsky.de>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261128100648.3237097-1-github@szelinsky.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/28/26 11:06, Carlo Szelinsky wrote:
> tps23881_irq_event_handler() reads the fault register into ret, and
> then overwrites ret with the return value of
> tps23881_irq_event_over_current(). That value is 0 when
> tps23881_irq_event_disconnection() runs, so the disconnect bits of the
> fault register are never decoded, and no disconnect event is reported
> from them. The read clears the register, so these bits are lost.
> 
> Keep the register value in val, as the detection block below already
> does.
> 
> Fixes: 56cfc97635e9 ("net: pse-pd: tps23881: Add support for static port priority feature")
> Signed-off-by: Carlo Szelinsky <github@szelinsky.de>
Broken from day 1, low impact: this is net-next material at this point
of the cycle.

/P
