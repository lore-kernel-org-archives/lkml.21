Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527653;
	b=vSt4rvRKZwS9Kaxxs7P7KqwkaQVblmRzjXrG3PngsJlM8TFGCoKxr29vmAiioiMMWbht
	 ZoNFgygRLhGFuvx2gbJF3AWK2eKBjFCfCEkw/SwzjgGbwT45/ZU1Qn7mIUwUBEg4Cypns
	 QXh/8n2+sB1Pl6CSV2DDy5U9MaC/c6aExN2BpVmaRT41f/nU7WIgkze6F/RVO+Z52Xoxa
	 19CZHTUNynvl6XpAxFf6it1FXe9L2Ghdq2WQ9K1CpgYVcGY5v09OAwOx4vBje4gzHbCsG
	 QMObnv+QGFWfwixfJ1E196w1KKUA17HmxOPZIoVkqNE2M+A4kzN/Djj9H+8pciof6HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527653;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=OqHPWyRd+xJseiziZ8uWD0X3z+Ls4Evu/M9u89Iht20=;
	b=XjVdbP9hNQj4+kjgLRkzglFn1HdJZzVlwJK2peQOylsnAszN7e77DdUmfC5l0YxVjEis
	 KF/BsXDsQuvUSLRpwiHGbLnf1F3M97dv1Pv/cFDztxQXHh4R+y4SVnpi+O9vHlZRwo+hE
	 ANxdYzkmNEbNs5Sly1l69UwJfXcP4S5SNkXaiPzcJmJnBe/8eImN/tVIdn7cg/hQGRsPH
	 ODQH8ylGdnE67R9gbyboczAvi5pQ8VW/yxj3Z2Q7vFgN8aEq5mc/EK4488dWQww/W+stP
	 n6OIjSK4beNexl2UY4Zb7v1Z/kKbat1HvbVdQvpgZ4H9Sb5pQaxTnRBiS8UPyYElv9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ifwiv5vu;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=RVxeZPXG;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F214606C0AA
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:14:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F214606C0AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ifwiv5vu;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=RVxeZPXG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797527651;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OqHPWyRd+xJseiziZ8uWD0X3z+Ls4Evu/M9u89Iht20=;
	b=ifwiv5vuLJIqUXNUReDsQP9RdO8NiOaK6wJt4ynItf315FWQXHcv+A19W+Q3SV5c1aOyaA
	ZFF3Rtm6HkGUVAtlvUBNI7DtqMNNtj2CB7uTwnMhjDIyJO8cupZibzLNI6UuQwtkJ2P42W
	pf94/AXqueYNtMksauRB/evTNGFYp3w=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-635-ZpJV2CQvOmehbsK0sdbw9A-1; Thu, 17 Dec 2026 17:14:09 +0000
X-MC-Unique: ZpJV2CQvOmehbsK0sdbw9A-1
X-Mimecast-MFC-AGG-ID: ZpJV2CQvOmehbsK0sdbw9A_1797527648
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4e4e1376c6fso717485f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:14:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797527648; x=1798132448; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OqHPWyRd+xJseiziZ8uWD0X3z+Ls4Evu/M9u89Iht20=;
        b=RVxeZPXGOrf4WfchGdFc6Mnb1LmnA86msUDcYGiy2ArJqtKCGY5wkLp5THttzjA8kc
         r4gwuOTxiIpVHkYTzT6WkAurzmMcjwu5/OdcsGLWvPOutIr0hv1RDSqgCqAN+iVx4Lps
         KxcNPkMrjqlHGSPluBXqaIcUXh84eWKIoQeXKK5cIQhnXtmD0dV1XETo8q0KCm7Of8BW
         Uyu6w6HCugr7ArOreEDhscpHT6ueREzFxizYkxb+G3Vvo6uAMu4vyg0rgVt5R+001pE+
         ybl1GBbN/eJ4y21L+FBg4DjBcOLH2s5yg4w54kYBZNz/7VljxH2SzS80yzbHcL3aM7QR
         3a+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527648; x=1798132448;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OqHPWyRd+xJseiziZ8uWD0X3z+Ls4Evu/M9u89Iht20=;
        b=GJfwV69D02JELr5xYxeOqGr+ajLIrtZziKSfzjmp7VHqojR7hGGQ4J+5dUFUqnA1vE
         XQfSTaVO54a4zp2C8bhJ/qPL0waDqaAErNkr/6k0oNvuYQF5so4BIPXmpi7O6cWMq2JX
         rFBYyWId7KPRxT7teSIt5OOZfg61TVBa1+PxaRitkZlJ7WDsqi/AEcFUr/359jNEUsEf
         63Qoy0ER7Xi7bh9Wlj2cbrKoWO5f8ZvdsTnl8qEA2x2vAzRTIVST1z9SuqWCgGaJU5w6
         5wScICcHMa12M7YqwWRQisZpEl0DMrKwd3OWkREwb+/U5gJI7gP5uwBiooBqSMa4qSM+
         fXjA==
X-Forwarded-Encrypted: i=1; AL+hErEdmGPlqgg1ufQyI7kNxZlXrZX+7YFyuJ+BeXwUGsmuyqwFjt6kdefI7nk140o/CondrziYY6tmfar6w0I=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQmZRw0KovE8kTXF3vlotEfXClgZn19nJYz14eCjh+w9fDm207
	2NBEzQPAKSoVeDMjeeyotN74pNwdpi640RF5zqeu5VPZXtIao68gFj+pcYG6TKNu3HB9QpUT+Ni
	PzjIeMF5z/tv6xbciZAT8L7VeXo7CTqFh79knnWqGFAUsdE4Q6XpS/mlbWwEetNQ7Xg==
X-Gm-Gg: AZFdTZeLQ1HG2raoxS2ccQteaUWXo8kcNx9AguBbljOEDKLI8mvUyi4fBfCUo9sKmo3
	7mz0+SNNGz6PHI+gp6O51oWISkW2p49oA4P3s0/PACv4KkyjH7TyOeAiOqBAknzc/oSE8KF+zB2
	dB5PA5Ivns3Dmkt2VWX1BWeMDwQn2Krp3x69N8SgPn6tiGq2P/O7rajVIMa0AfCzjCpeXFUecB7
	CVuNC2mAWDhBgcYB32H02npTR8hJy0xEuCij4CF/g7lz4NorFlDGiUN15/+O7FjnNN257sF2vFE
	TgXiPu9ELo9oM9cQzdkykIBxK0O6Vqjstsd7XqJL21KS6/g95zLndWwewYZLyWutM2H97ZNbXax
	B05lVLYG06qqFNKo7lkscJ93Yxe6pnd3vrXyV7ntiFf17w0sn/IwpRVGFGJXirh56BgkXKhGQBs
	iyP9LMo7K+8nM4BykEfGsQYwdajfNp99mjTMQWIyAqZXVj9HLfNHrLnm4=
X-Received: by 2002:a05:6000:613:b0:4ec:d913:46ee with SMTP id ffacd0b85a97d-4ecd9134961mr1728636f8f.2.1797527647772;
        Thu, 17 Dec 2026 09:14:07 -0800 (PST)
X-Received: by 2002:a05:6000:613:b0:4ec:d913:46ee with SMTP id ffacd0b85a97d-4ecd9134961mr1728552f8f.2.1797527647184;
        Thu, 17 Dec 2026 09:14:07 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327ac1sm15368712f8f.36.2026.12.17.09.14.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 09:14:06 -0800 (PST)
Message-ID: <63c3b37a-8cc1-4e50-828d-073f7a36d633@redhat.com>
Date: Thu, 17 Dec 2026 18:14:05 +0100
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
Subject: Re: [PATCH net-next v25 00/15] net: dsa: realtek: rtl8365mb: add
 support for RTL8367S-VB
To: Mieczyslaw Nalewaj <namiltd@yahoo.com>, linusw@kernel.org,
 andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org, davem@davemloft.net,
 edumazet@google.com, linux@armlinux.org.uk, luizluca@gmail.com,
 maxime.chevallier@bootlin.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, alvin.sipraga@analog.com, gusfmora@gmail.com,
 kuncy7@gmail.com, fabianotassotti@gmail.com, gabonpivovich@gmail.com,
 contact@c127.dev, o.rempel@pengutronix.de
References: <9d1c4cee-d768-44a5-8a5e-bdd666391f53.ref@yahoo.com>
 <9d1c4cee-d768-44a5-8a5e-bdd666391f53@yahoo.com>
 <b2e1c364-c5a5-4bc5-aa2f-21b223b5d9fa@redhat.com>
 <388b8c0d-8ae4-47fa-badc-6dabff2048d3@yahoo.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <388b8c0d-8ae4-47fa-badc-6dabff2048d3@yahoo.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/17/26 17:25, Mieczyslaw Nalewaj wrote:
> On 12/14/2026 12:46 PM, Paolo Abeni wrote:
>> On 12/13/26 17:21, Mieczyslaw Nalewaj wrote:
>>> This series adds support for the RTL8367S-VB (chip ID 0x6642) to the
>>> rtl8365mb driver. The chip belongs to a new "family D" that differs from
>>> the existing family C in its VLAN and L2 table layouts, speed/RGMII
>>> configuration, SerDes (SDS13) and untagged PCP handling.
> [...]
> 
>> This grossly violates the netdev policies:
>>
>> https://elixir.bootlin.com/linux/v7.4-rc4/source/Documentation/process/maintainer-netdev.rst#L15
>>
>> Additionally this series is threaded to some lore-unknown message. That in
>> turn has a good chance of breaking the nipa tools.
>>
>> I'm setting this series to 'changes requested'. Do not repost before upcoming
>> merge window completes.
> 
> Even though net-next is not closed yet, I understand that I should wait until the 
 > upcoming merge window completes and net-next reopens before posting v26.
 > Please correct me if I am wrong.

Exactly.

/P
