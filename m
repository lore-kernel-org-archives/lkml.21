Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796966727;
	b=f4NDbBt53lbFe/WoANrvUIbWXCUMGaOWIY2Uj5TuWGoay7TTGCEfwUEVy2F+B53wYZ11
	 V2J+zxGOtMavLVZPnFG3wwlXXvpE581Xf9OVHqh/ctKJzrDFF2vjnNOcv0sxgTuBJtJNR
	 +fchaKNUZUWgtIzI+RDHZI8xXk1lvFDFFZTyD+yVRqp6ZroABCGzo2HFv+AraifSrna9T
	 7CQD+7uKYUHBrcQ5/zrII32RGwedUjbOBZ6WEezusdC6+SrSvDqBiqJYZT0+6xnYVFm0R
	 Qgx8KeBT2YlpQUqRlC/tQzqDB0W3YJSEvCXKS9mugEb2eZZg1YM3kg22wKAkGmMb/qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796966727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=On6dzb4fpRwQkT7pGNF4hyohK66ZpzJlJbEsHiUFMPc=;
	b=AQt6JOe94yAGjxsF3g/lh9fX4HV8BeaOqsG+MWpmrnmAUxuaPJwNXM0c6kQHSZLnXXNP
	 lHxoiZ0DxQxw/NAkzfytiYWJSzTADr2e0Gc0uMlGr1n/tztpye25lNKZKJWnCHze7MhKC
	 SmfXUk8BBHVydY4b4EGQRwjD5AXd/pOwDkODF3wqx0V0rWc2x2eJ/pPZZB0bgjDRY2xH5
	 H7IAU9GhHykJCTqu2Ygz66DryFcdnp5ykgIPJsnQ3JMBcepWMQB+rH5Ce/AJkcayQGeQG
	 IaPGJKsRX9JTlcsPMHQNkAmndMCLS3vDEtVSJn1Bzz5TJ+NGHfVc+vhV2TvH2aNGugQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K38kytdz;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B11B2606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:25:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B11B2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K38kytdz
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b877050391so173434a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:25:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796966726; x=1797571526; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=On6dzb4fpRwQkT7pGNF4hyohK66ZpzJlJbEsHiUFMPc=;
        b=K38kytdzK/SCl2mlI9AC0N5kzyO7EmCnxm/ySpdP2Hmbu0fNmNIJK+zhHMC5edPfJD
         ExCyYTblI72XgeLu6/hIu3ixm99Lli8uCop7UlVngZN+ywZsKsZdjhdGsYSqgug8/Im4
         /Y+4IQ0/GaD7c7TqiViu/gp4u+8GtRRlF/w+AiZkJQpQz9WbcOFwsgzAblzcJMJszkJ4
         8bfe8L8cQIbCJMkI10PEGu8Bn7UvSlB54h/sQoNvm+Rsw0W+ZoMECDO4stxz6XCIKO/D
         lriKZ2+TB2305S7Q77eO6VQ3D7bd9lTjZ3jhbgN/B+aYJmIRy5ZjDj4qtsHu7b/IY1QW
         mnbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796966726; x=1797571526;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=On6dzb4fpRwQkT7pGNF4hyohK66ZpzJlJbEsHiUFMPc=;
        b=X4t1VRqLOzLQ5P6LqjiDwTnoS+ispM6PZmZuz1q1vFgkNKQITrmWoitW3xze2x4Tea
         9Hr4118KHI3tfl9l4HeoXu2E9AMHZ+bZCW4IvtBMX47tZ/kN8VfZ0nLWVAGRvacmdq7A
         lzNl9sO3khRv/2zD7NkCufngRMHvKVk8pUBe+DdIpSa552oenhlrjo6lUGhJ95fdmuHD
         +2CQSRcqHh4DIWfd+LKG9HfI91Ytk0yBitlLjYTSMomEoE9NQb8VhEXvCZ2AIwLghG7F
         pxza8s3c3qnDk8Q2S7BnzMKfMmx6UKvDhkpkXVibVOFvA9i6UsKAwlMilFBtPd/iifLE
         dI7Q==
X-Forwarded-Encrypted: i=1; AL+hErEvO1thseoQHv+zNAPkwGeQmg8NzPDPT5EsRVc7OcFWi30JI29vDi052t2+oxvyP5snf1/yKF89hDQvtTM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFn34f5J6I9Y9TjyrQHFax68rCT+MAGsE6qZYE23UoF68ARs+Hg
	ylGjmPQLQaLmRy1cfw4Vl6m+twB16mZ6x9xDTBhkfKou555YAsCsu2IW
X-Gm-Gg: AZFdTZeDIHEgM01qXO5RDVfcr/+6coOPGi+VSjGtLciGFs1vzbUL61BW0HFPsse1bdZ
	46b1t1TvJue4yu1dmgOeFyM8bwmld2DvRnvlGK6df759S+G4TSMAjAObH1W+At04C0DGHzRuKRt
	k4GUvXyaUsK+xDSdR8kx1T58OBieJ5H5cwyw6p435Quzl3mladKilalr3UA70pBaodqHMHwo7qa
	vTnK7yYW0rh6oyM6T+a2AAO8jgifnB5deVT+B3tBQh7KpE3OoiEFzCbSxqJTLF0RyT28M056t98
	5v4BgcXnUlydIRoxUvQXqvd1glwTPSGaGnbU/Dm3xSXjwMZYPkhpQVWseZ4pn4ddSuf2MRQKZMj
	s4R9NmsxNyQUxDoM5e8Aa1I0DdvopNDKfW0hWorX0SIjxWfMqXvuHegh+x9y0lvVDIBKqRiyvrC
	nzMK3+QHeiFv6eFDNkyRMO0fWUW2fRluYgNJhfjrWxqGWjLmTiDzSCT+IXNxZIPJJO0WtM6GtjH
	QbRMf7NpK7SH+tvfG50kHeNH7mauFOIh1Q+mCC13Im9uXhwxtv19FsHb6Sy58JjwaYBt0ZNNr8s
	0PlpHkQ3nZtSWu9qr/qOsKIUyHV+JhxzTmX1QgH1wFKa3WitB4cVG6A3upGSRLvejjkK2v7yitq
	SMiuHl1hBNg==
X-Received: by 2002:a17:90b:4c0d:b0:3b1:bd6d:fcc2 with SMTP id 98e67ed59e1d1-3b8c311ca5amr357856a91.40.1796966725688;
        Thu, 10 Dec 2026 21:25:25 -0800 (PST)
Received: from [172.19.1.47] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf002b59sm1453982a91.4.2026.12.10.21.25.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 21:25:25 -0800 (PST)
Message-ID: <64170943-95eb-465e-ac34-e2bcbaabb568@gmail.com>
Date: Fri, 11 Dec 2026 13:25:21 +0800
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
To: Mark Brown <broonie@kernel.org>, Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Steam Lin <stlin2@winbond.com>, linux-spi@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-0-e5066ad2efe3@bootlin.com>
 <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-2-e5066ad2efe3@bootlin.com>
 <179692142444.176092.15328537165369399840.b4-review@b4>
Content-Language: en-US
From: Jacky Huang <ychuang570808@gmail.com>
In-Reply-To: <179692142444.176092.15328537165369399840.b4-review@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

>> The driver performs every transfer byte by byte in PIO mode, polling the
>> FIFO status between each byte. Since spi-mem operations can span over an
>> entire block (128 or 256 kiB), the CPU may be kept in this loop for a
>> long time.
>>
>> The spi-mem ->exec_op() path does not go through __spi_pump_messages(),
>> which is where the SPI core adds a cond_resched() after a transfer. On
>> kernels without involuntary preemption (unlikely on embedded systems
>> with this controller, but still), nothing would yield in between. To
>> avoid keeping the CPU for ourselves for too long in these cases, add a
>> cond_resched() point every 4 KiB in the data loop.
>>
>> Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
>> ---
>>   drivers/spi/spi-ma35d1-qspi.c | 3 +++
>>   1 file changed, 3 insertions(+)
>>
>> diff --git a/drivers/spi/spi-ma35d1-qspi.c b/drivers/spi/spi-ma35d1-qspi.c
>> index 1ec631afa403..65dbad6f63c7 100644
>> --- a/drivers/spi/spi-ma35d1-qspi.c
>> +++ b/drivers/spi/spi-ma35d1-qspi.c
>> @@ -328,6 +328,9 @@ static int nuvoton_qspi_txrx(struct nuvoton_qspi *qspi, const void *txbuf,
>>                val = nuvoton_qspi_read(qspi, NUVOTON_QSPI_RX_OFFSET);
>>                if (rxbuf)
>>                        nuvoton_qspi_rx_byte(rxbuf, i, val);
>> +
>> +             if (i && !(i % NUVOTON_QSPI_MAX_TRANSFER_SIZE))
>> +                     cond_resched();
> This won't trigger for NUVOTON_QSPI_MAX_TRANSFER_SIZE or smaller
> transfers but the driver asks the core to split the message into chunks
> of that size so it should never trigger.
>
> --
> Mark Brown <broonie@kernel.org>

Hi Mark,

Thanks for taking a look. I agree that the condition won't be reached on 
the regular
SPI message path, where the core splits transfers into chunks of at most 
4 KiB.

For supported SPI-mem operations with native CS, spi_mem_exec_op() calls the
controller's ->exec_op() directly, bypassing that splitting. With patch 
1/3 applied,
the driver passes the entire data phase to nuvoton_qspi_txrx(), so a 
data phase
larger than 4 KiB can reach i == 4096 and call cond_resched().

Since that's the path this patch is meant to cover, I think the code can 
stay as is.


Best regards,
Jacky Huang

