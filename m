Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796966396;
	b=vpL/A210N4BAR57dNQnfRJMH6d93rV619xlEKWnfKiZdjozktWxOGzCdBggDZg2TcTg1
	 izX2WIJ1BGtQz7kLHTTV+i6d/sjnzIZllmpVf1zQcTUI362rMJNFTy4HcqcqnKCdZ/Zrr
	 A952HvEHN3LnhxWgg6PlpqX+M9BJkNWz3HWSVN954O+EvWOvyXcNdLixxOU024VveHKPL
	 JHzUt0aYBfkDX5/Cr1sOR+F3Hd6jlS3rcy7aNkul4GnkAbHgwVBgx5FB4WuoWJogubGgY
	 CE6FhcJPTX4Tjwz2GqUw4Z0WlA1YmqSvlSjpPv5l//zbAZY/fRgQo58yyMrEN8wg7Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796966396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=gteVE9pjkCLQolnHhR+f8eMN+kfnleioiWBF0UIgpvE=;
	b=bCtBYqAShl44bAie4CA4kVkBHTA9lmxhi1bsGYT7YSLcHwU2tbHwJPkY2Oy0rj5Pa2kF
	 z3lBXVjgH38QCEKA2WWACt+UkbYIEuVkPOc7dYIqcG3UHFIC0UDLVxYxQ68JH0xATHEva
	 elhCJEKuluEUC5zvo+qDEaedeu6eFs/K0xy3W8mlPFoUD0z/WfP/+KuXuuhdr9v8IrmbA
	 6KixwEJyRGmRgTe03cfLigDnc4lYcyPlf+fD/7ziB4GnLu4CDEQK5T/Wp9NvnRn4vJpKR
	 H99KRmsRbZerZz0FQ6Xvg7G7AtFyJcsz6F40nkLr2VzTVGdrWXCncsYwQkQJhIiXsww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nv5Fzedy;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BDD6606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:19:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BDD6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nv5Fzedy
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so350740a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:19:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796966395; x=1797571195; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gteVE9pjkCLQolnHhR+f8eMN+kfnleioiWBF0UIgpvE=;
        b=nv5Fzedyo+glVt2OXcnnf2+wtPzQ1b2qddZimR+UIqPIZ3dggDDphom5mJiPXjW3Wj
         S/oGAI44l0LoUXoOwBSMmhmxfst04UZHR83M0aq+sPcZu2fb6zaIO7dUKDbriPp7Cchu
         GqF4ORlKwTD03VPxt0YjFIvvtdylo/M7YRfsJ3mLtyRTV9/051A04bDzzOSYETCyUqj8
         Lg/OH2esRpsdMO1bYQA0dllT42RnMlMQfJzkGXLvZ0MT1N0yolamL2MtLUd5g7+qUuwg
         X0CfOYn3evre2ZJh7ebaVFbAPfv0Sw0iv4OYfAhsXzRHpwpfFWv9RtBS84ADK1xHUNzh
         OB6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796966395; x=1797571195;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gteVE9pjkCLQolnHhR+f8eMN+kfnleioiWBF0UIgpvE=;
        b=2aV7aKVwCFqxbPn4Qd7N00Vghqs7gwMFzXBXacYg+FTKpxBRW4diU/ONRk1vpcaVKI
         1F14kjh2fTRCsJUfPvXLe5Ze8GUNESydKjhpHkEbpgjzLyz3hrYfi+q0Gj9Z2GkrOtFO
         1DVUre3VLdVjRKIfdKC5oJwWGd1H2LAWJdrQp684mkj4R+NTkY04ALr1dmL32bNjgeek
         5c4/PtCuYx4ILtIzMBtXtvHOmCDOLyemDQukQ+oljDRHBHnXA0yagd6PJm1eWKypZu8G
         3DAMZmVZ4YRpP9nGwo7q1RLlrL5JixhLWN38mwPuVJ+pJpdp0IqsRA1QjX+2d3bT4Dxj
         NcMg==
X-Forwarded-Encrypted: i=1; AL+hErEnLTowB6ayiD3nQ02PfNZJ++dGwd0eglL8eaNx7TOCIU29gltoQcBX58FvAXFZE4FwXkTEntzu6SaYHOE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGS00w0QPYs+ys4wwRQk6VOsYt8QE983pbDDJjjZOeu4Un1SgYu
	ejkr4XT1XGCDHViUXMnW5rG7gs0pG0nzuuLgPUKyP+Zu75vU25XvZ+xV
X-Gm-Gg: AZFdTZdtXZOC0hQvyKQHAg1RhOjPG8hXCGn0qDiHB07PNNaCKFLwfoy019l3G5l6ZOg
	c7m4UDQAPfQhWbdboewGQSrqEDjPI3TmX8b6rz4S98r5Kqf5ElRQmVqkXS9ML44/zVazLbCHSmU
	tlapYODyPhhr7Fjjmr2hGs55VmbxDf9Hc7fXbzqupJcnKZnmy5+B2qesIaysmzL+KaYzbl4nnOF
	xx+6xbZ3YBpro2xi+NStSylnB5WrPo3KpyOt5heW8B8QhbSEf7CjL9iOj9SG5Gihfwm4RI4xHMV
	q0jtgER+KKsJADZaiEsgUmXP8HhmEln++3MrgGyECQ/OwT5/5sbRSwMNOii3/2+gxNYKC7Bn00h
	/8hrWEWN1FdAgheT8SLSwR7zRyjsFt6ej2owkQnoZ0LdFK3d2DpxOOgk5ESWSy9vVvmHjlQF1i6
	iElnNtz5IGpqrIRlWMpv9KKjZPPOOsg4rT24uPtNexCADQBYPxur11zIe5k5QsBjEz0DhEhO0af
	C4XAxalnRcmjFhLNEuwy7HpvHsvfcK/dwAKOiG6i89MsDIb3JLFQ7xO+m6Q/FRHDYKBttQkMrl1
	BPVnNmFu/KqKzIye+iI5eWhfTgP20qEKKwvpNfN6bTHZref0HuQ9cQ8oLezEh/66P81O8xEzHmy
	SohAetA==
X-Received: by 2002:a17:90b:5690:b0:3b8:adae:ba7e with SMTP id 98e67ed59e1d1-3b8ba6d6849mr1339653a91.13.1796966395166;
        Thu, 10 Dec 2026 21:19:55 -0800 (PST)
Received: from [172.19.1.47] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f19a2308sm760520b3a.17.2026.12.10.21.19.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 21:19:54 -0800 (PST)
From: Jacky Huang <ychuang570808@gmail.com>
X-Google-Original-From: Jacky Huang <ychuang3@nuvoton.com>
Message-ID: <e04176cd-7539-4cf6-b4a3-081c37304c80@nuvoton.com>
Date: Fri, 11 Dec 2026 13:19:51 +0800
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
Cc: Shan-Chun Hung <schung@nuvoton.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Steam Lin <stlin2@winbond.com>, linux-spi@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-0-e5066ad2efe3@bootlin.com>
 <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-2-e5066ad2efe3@bootlin.com>
 <179692142444.176092.15328537165369399840.b4-review@b4>
Content-Language: en-US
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

Thanks for taking a look. I agree that the condition won't be reached on the
regular SPI message path, where the core splits transfers into chunks of
at most 4 KiB.

For supported SPI-mem operations with native CS, spi_mem_exec_op()
calls the controller's ->exec_op() directly, bypassing that splitting.
With patch 1/3 applied, the driver passes the entire data phase to 
nuvoton_qspi_txrx(),
so a data phase larger than 4 KiB can reach i == 4096 and call 
cond_resched().

Since that's the path this patch is meant to cover, I think the code can 
stay as is.


Best regards,
Jacky Huang
