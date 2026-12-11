Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980060;
	b=KGUwvbuMdB7peLQCryVMVP0uL3eeIypH+v1tOIl8t7WIZ6xthBHm3bEcZf+tRXz9HIqY
	 tZ2oLD7UbNMu/AeorTaacbt9vGrk8BbZu24/3y47Ly6SS0xkoxfv1gYhb+vftONFSkYaf
	 qe8Z6YNGfW/EY1vN3mlSqwQeW2Sy4UEOMNG3IbjHL2qtfM3z9vrRTznq4p1+CMRZG3ZIs
	 PKHUxSzVMlQGxm7B/3uD/Ig/PM46+tEjJsn+MwO5Yvk+d+cvFWTbWp/HJsWtdde3VqbjI
	 Edc96AWOoD9PukLRMrnY08jvI3dZusxoIIK0jr/rgSxiMYZeMfaTh0jDQRFvkG1rAOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZTVIh7vcCxkMsJabPOhmjvdQ0ytyRyWCIwcJD2KoLpU=;
	b=a2qtfWR1DuJ/N/GoTdZ13GjuwK4DjkuBBlFD0FibrN9tQIpBIESVsI8O3inpvClP2c4O
	 orMoH79LtkQkTuzTRvlzBSiGBrG1Ai6VvGsoJfbtDzPM93LyRI6x/vo7q/f4kwraasX2B
	 Z9HJXpIYDGZp+57GzU4zR5oZW6PO1P61bmlaw2jKyi+z/6KDylMDlMJHj8omo7urwMUMy
	 zOXm0YDWysO3H79UwZ21oZEN93NaDylteTqlqJXmyZQ6uY+toXBZR5kjeqxP3f+ESs8xs
	 C8P16DbkAcAUs+08XwxzxOGIJYq5JE6WzuwLZxCUa/ZfkU+y7VywGJ1NXtOxxOq7EvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WlFvIqFg;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0EA6606A329
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:07:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0EA6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WlFvIqFg
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce19c50af01so106877a12.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:07:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796980059; x=1797584859; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZTVIh7vcCxkMsJabPOhmjvdQ0ytyRyWCIwcJD2KoLpU=;
        b=WlFvIqFgkbo8g9gflKmb0j3GLe56oE+PKtakZHSLx+DZZRzXlKSGoXsVhGgVO2P96q
         c07uTWtEgJ8V2P3UWvlZh0SWVrSlpNME/ajhTJrfbJlTT0E0pSy9OAJEQVUyDDEmXPDD
         u4zX3yUjy+FKZI5qoWDUspSVcjfL7sQR3x6D8JVHNkXaXu2ucwGb42I45su91iYGorD/
         Y0roC3U1fa16IBOd0ce5als5WGPnh5jf13QFTrcwb6U2fGfE0ZK7yMsB/fnz5hnPvsCm
         F2j/tgjFDPJQeW1jrgx09JFi44LeNxxsiPUbkHONKi91GRDULBh6HitEBA445/oe2S95
         jVbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980059; x=1797584859;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZTVIh7vcCxkMsJabPOhmjvdQ0ytyRyWCIwcJD2KoLpU=;
        b=UgtCCfppRytLFJ0X2VEB0yEdMz3IwhVLDV1v1sjuiuk48Z6PcZsIBU/zzF0jkXoB8W
         IsxtnM/LpV0fMy8I3XvFCioiQTSmTpTGZAkfq6saB7o1GdYwL2xkMtZ1UTMo6WUt/8hw
         yGVBN+Y5xLfZ/1rYPefqrTK3fV3GJyoBirLX8sm754DKr3daQtuErG77yJBtAP0miOr2
         QTudCGPgC7hlv13zQl3/uB8L47cx0dAVe2eb8ygkpdR3KZY+3refSkJ/s76ofrAcWlGC
         Ar0UIZfEmCzV13sBcR12PsK2r6+rD1BMu0ZHF0JGkBmusOJ4W91NuSFbklx/oqvIM1f7
         NeqA==
X-Forwarded-Encrypted: i=1; AL+hErHamrg7jxtpKw0Q57YIV3oLUUyAi0/pFHFlDGRN6Ee2tC0q6peS9Ng7nNiFYHJnCBPH0mOPWFPk82IQCdk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJB6NnDueE6kRa+vtPVUCu8+qgO4tyItfV4evUcxzgryAx/56F
	rLVsC03B+qfltV1NklUkFxQyEE3pdfz18stPQ/OJwwziNgI3237FTIS4
X-Gm-Gg: AZFdTZfF949TbwVSpJECJBL2GmKmtRZiwW2OxvJJWOoC933pJtTE9ja8nfYKs0WawUb
	dFtvCAFcPRhcrDvv4MrHLaNS2S3vZ+ihre+vX4XUPzNf6mzqdM+NjBocLmXnTjdm1dQy2u5Qdl8
	RkYNheBbg9x1cEjny0uDtT62fRbKR2ga83NWJ5rK5NiOqwoSk/jUO1tUkK5PBDpHyZGR3/NlS9X
	PfI1lz01Z9U0Avz0JVJ53JGbaoli8E2uabn615IDShnLw8kFkO++DXm8sz31FqZZXuIQTM2r23Z
	47eXaXBXLEd9YNc28TD5y8foXbhtLX80zjzjcQ8rj80JbNwzoeFOKn7AqY2LVcsII/BNh0t7fCH
	Tz43BOIovkyDoLkMdLtoyC07gb5oGLNztvMDS7PV9GDgXDucfFgO21rQizzFtCqfi0vEP1sfMnn
	0IQhCPvIqLHhatNW+/6Qk69E4zjlQZ+HuZm+9JpNslVOe3mARh5eyWwatwetDOZ7aRDn/JW0E4q
	8LCtGewSZLPQNkHq/54u5kvOzabFZsoeAfvPzP7VjPCyu/Yqto0ob5OPUjpZxjdsc5nT7K9OyDM
	ApYryyV5MbWJR+S6cwpiXELpgl+cXqG02Co5fGL3GFkO6spMgpJWEG0pEv5ziaX7W4aedu29aww
	rQ0T1
X-Received: by 2002:a17:90b:2d07:b0:3b7:e5d3:2f29 with SMTP id 98e67ed59e1d1-3b8ba838391mr1741486a91.58.1796980058819;
        Fri, 11 Dec 2026 01:07:38 -0800 (PST)
Received: from [172.19.1.51] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc40ce49sm1595012a91.3.2026.12.11.01.07.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:07:38 -0800 (PST)
Message-ID: <998b5d01-bede-4f4c-8278-53515a75e2cc@gmail.com>
Date: Fri, 11 Dec 2026 17:07:33 +0800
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
Subject: Re: [PATCH v4 2/2] dmaengine: ma35d1-pdma: Add MA35D1 PDMA driver
To: Markus Elfring <Markus.Elfring@web.de>, dmaengine@vger.kernel.org,
 devicetree@vger.kernel.org, linux-hardening@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, Conor Dooley <conor+dt@kernel.org>,
 Frank Li <Frank.Li@kernel.org>, "Gustavo A. R. Silva"
 <gustavoars@kernel.org>, Jacky Huang <ychuang3@nuvoton.com>,
 Kees Cook <kees@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Rob Herring <robh@kernel.org>, Vinod Koul <vkoul@kernel.org>
Cc: Shan-Chun Hung <schung@nuvoton.com>, LKML <linux-kernel@vger.kernel.org>
References: <20261210000342.1841100-3-shanchun1218@gmail.com>
 <ec583a98-9e60-43e7-bd30-fbc52d3527fc@web.de>
Content-Language: en-US
From: Shan-Chun Hung <shanchun1218@gmail.com>
In-Reply-To: <ec583a98-9e60-43e7-bd30-fbc52d3527fc@web.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Markus,

Thanks for the review.

On 12/10/2026 5:02 PM, Markus Elfring wrote:
> …
>> +++ b/drivers/dma/ma35d1-pdma.c
>> @@ -0,0 +1,685 @@
> …
>> +static int ma35d1_pdma_probe(struct platform_device *pdev)
>> +{
>> +	int i, ret;
>> +	struct clk *pdma_clk;
>> +	struct reset_control *rst;
>> +	struct device *dev = &pdev->dev;
>> +	struct device_node *node = dev->of_node;
>> +	struct ma35d1_chan *ch;
>> +	struct ma35d1_pdmadev *pdmadev;
>> +	void __iomem *reg_base;
> …
> 
> Would you dare to reduce the scopes for any of these local variables?
I will move "i" and "ch" into the channel init loop in the next version.
> 
> Regards,
> Markus

Regards,
Shan-Chun
