Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796883310;
	b=qdexeIdULqHL1G+BwQW6Z3UQq9bpslB1x+JuYkAc9+QSH6Kkf6zW1/mnXwsfXbXSHhZd
	 xP7qov/VhTY4p6KvORl5t1pHvT9vUFeT4bHa6dkADx/ju9AMY3d0oV8JeYtZo3Supq4e6
	 +i76Hi66BrVfH8vCGe1PDP0ePvFUdLMHSqot/8gEAvw4FZU8IjrqTWsQWvkgwdcFsNiEP
	 AIll2fx7A8K76NsFaGmd1Y9gG6N/qx9m+tkDIqZYsmNsXy0sTBJDJ+ji/mkN8o9QTkYI9
	 KXiS3rxY0EdwwR+tb5FE72kCcDOwRcO7H/83puCGW2O0bS4g+j4UmX8BWghsQG3VhXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796883310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=3zS/wAa971Q7JqVd3NudkKuTN8hGIjUBetV4wIB9D7E=;
	b=W9CAfOSqyQcUsGUYqSwQ8MsZdNGUhxHucI3wVUu/gNVjIgwi//SRJN/BNtiVwKVWKnTk
	 a3oVESvciISI94uU8ucZzD71fY6nxKrO735wK6o75miXswfISvgvJi+g+AZSSv9PVR966
	 eUAAKMOTgJIyXPcFArW/IXJydpPZwphmpWRCW4Vpl3HL0p7gkS12WtvmKNLqGDS9yb11a
	 cmDLd7iSK0BoD+KOS/kt20yr7amAZ3D/IKzk7yh1duj3+oCLVpH81usX3y+wHKSNQ7+3b
	 rDGjadgIzb1qFN3B6YvCOH18iEwoobsZ2jRqWdYKcG/1CVbKujn91WL3ldhdB/H/8lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NonrQIaK;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DC35606A329
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:15:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DC35606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NonrQIaK
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce12ecc2af9so335708a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 22:15:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796883310; x=1797488110; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3zS/wAa971Q7JqVd3NudkKuTN8hGIjUBetV4wIB9D7E=;
        b=NonrQIaKxOeULnOxZNzxAdUV6rIM/TOt5m5nvoQizG/mBJEvHBtZAhyAt7vDVA1crz
         /Vrf0/SWAZpfTSK+Y47o9aygpICDZAo6ECBy+vNmvaejoBXHTrRNP37WD/zlAVPgxqy/
         UGlSmF6sFzd+guRaN3O4AbwTtZmQumiZOoXycOIW47yfNz+fFhaIwDrBgBssE3hAV1b3
         2YRoHHs/qxKFAZOdJAYiMsjdvkKVZFlMFb5dBfex3Z5qCN/OrszxD/aa43L7sy2WIA4X
         Y7Glh6YRSjcxlZJgAV3YgefQc3XslrKSkrNXLH5mXZml1t7PK3IDDLDnEV6GW6rtlKGh
         v/dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796883310; x=1797488110;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3zS/wAa971Q7JqVd3NudkKuTN8hGIjUBetV4wIB9D7E=;
        b=13N/w6Aum28I/65JyXrdjW7iRfXwnafcdm9bauu9NMbd573NFaUPPrLiKO16AHzf1c
         wK5YVvEujn3d7wvcrjC7kNiAUBJV6lp5AVs2ZgDaeDcH51TMyaxcRdLQqT5TcxPxVKzx
         eKw6Q4CWdXNP/iMnHYezifBcyGLcfxezuTVDac2bqJUcbiaMLfhbpojgH6v7EEeM7gEI
         as659O/5fSVzW/BtPaLyovEbCvJnFX9E8sp1yqgV7MabqBY9Hz6lG6OJfD6Oe7wwvXr9
         nQUBD+covkVwUUyIlM+SMhxPhHgMaKZ916d+gltCNj6dDvwhczdu/iNrcwD99YeYjFQY
         HEnQ==
X-Forwarded-Encrypted: i=1; AL+hErHB5QWLQ9iAI9VjCmS4GQuq5Qq49gemkLbEV1WtewQ0bWyGhPfSId/W+aqbJ4zX0PUYYwtchm1HTJsbdVE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5Q17RwGaa/2lq0cJ/NxtE5UWcn83cEx4pz2dsZrKszP0uM+g+
	WuXx8XWOlyufMEXUorffVYAWM89MXTKPff0WXz5woJwfyd2MYWcQXHRH
X-Gm-Gg: AZFdTZeA7vnOlpXtZ9qM7vT38CTJIA3Tyg5FlyGabGllJEC7ri4bwa5dTxkTiwb2nis
	3LZ7M41zwJ8XmRPJFOos9kGSOmezFV2GA0j+F6W5hTTqJd8qKFOxzn7SswLCNGCbCdIuBDTtuJN
	68u1SQ8+69fmV/2h8U0u7V1PCgHo30unDD2h1sM1HMENg+F5SkbNEqSWCry/RiOOJmZoyk9Va1h
	Uq41SAKCs9YceiqjoxrszSqlPrrkReQN0kYLBXx7NcU5Y0b/fnYA9MqNW3Z8M8wyc/95BozRMXA
	5NFyUjlw6BKwan+aFT3VETYmRiCZk0H69c1u13SZOTX8XSaBNvoy8HbvPhrwCBFm3E6WUQKzxVW
	kvLsbCpDuDr9fyKDaVz85kF4cQ7EHo9wF2OVQDrwpX++4Ug8Rv1Q2miGL+D+cy1Jjlv9H0dJrTw
	7xTqAXCEeTFmn9WGR2twi//lfpTdhOjpnlHPkoSdNPM5ysaZddhzqKzdhs0oOmjloAWNNonRPqb
	pSwMRF71ufFEd6G1fUAauKXhbOjUEPan9xIX93F1ZIg1a71rIOlvxw3+k193idMa3HvqYXI4w0F
	AA93GL0PWd3GK7CICBvZcGgsOqnHT1Vq0X0DssKAMdqcssy01LO8+uwnNfyzgCPmKk5q7LOQIHK
	Wn+9f3bG79A==
X-Received: by 2002:a17:90b:4d12:b0:3b5:8c3d:85b7 with SMTP id 98e67ed59e1d1-3b89d2dac49mr1211357a91.55.1796883309345;
        Wed, 09 Dec 2026 22:15:09 -0800 (PST)
Received: from [172.19.1.47] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e5fa5f1ee6sm1792580b3a.24.2026.12.09.22.15.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 22:15:08 -0800 (PST)
Message-ID: <d0724476-c94b-4685-86bd-444d73050c14@gmail.com>
Date: Thu, 10 Dec 2026 14:15:05 +0800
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
Subject: Re: [PATCH 2/3] spi: ma35d1-qspi: reschedule during long PIO
 transfers
To: Miquel Raynal <miquel.raynal@bootlin.com>,
 Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>,
 Mark Brown <broonie@kernel.org>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Steam Lin <stlin2@winbond.com>, linux-spi@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-0-e5066ad2efe3@bootlin.com>
 <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-2-e5066ad2efe3@bootlin.com>
Content-Language: en-US
From: Jacky Huang <ychuang570808@gmail.com>
In-Reply-To: <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-2-e5066ad2efe3@bootlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


> On Wed, Nov 18, 2026, Miquel Raynal wrote:The driver performs every transfer byte by byte in PIO mode, polling the
> FIFO status between each byte. Since spi-mem operations can span over an
> entire block (128 or 256 kiB), the CPU may be kept in this loop for a
> long time.
>

Reviewed-by: Jacky Huang <ychuang3@nuvoton.com>

Best regards,
Jacky Huang



