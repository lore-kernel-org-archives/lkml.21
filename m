Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797729354;
	b=IoxPT0Ic6b2PuZTxqY8zW+dFu9lnsSNg/WuxBhgIciHfuYm4JpcTZ+88uEVOxawM9Bvt
	 /5JKUYu8aN7Fla70BawA75/3ogrFYUxTmk+0OwURYFnQDcdy5mVFcQ9n8WQm/yiLZ/4qT
	 ZSsn5V1lug/kHyGCIYHCy+0cX4ZV2DqfY/7vZeSpPOqDcExx8o7dEAWrBXIxrpxObht8R
	 E0gkExlKWhe3XbO+NrkwRi9ximzNsdpU3nrIMwLGX0ch8zbAnnUYaWhLS2EPhB3LhAIfu
	 O9ZxwQFmvdmp1FwnoebPwvcLOfETNn9lDzuyQjfYBKCHwU+uiexnXt88VbyKFir9MDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797729354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Y1WFlALqahlBhXMZimiw5VKdasMpLin9yCptNageYfs=;
	b=5YdRaX5LdFPx1iOcjgZAH4utDb36gbcnYI5LwgYebEFeJtpMxtDzYtlG2Zhh6Sop373j
	 heT2qCOHLjLJtA6UCD42WBhogcTMIoILu++WN3Siw3PljSk9UJcq98ln+LsRaPhiDCrA3
	 Lt1gz9EAySVAA+KK7yDqxHmtEGe5O1AXBCdOLY9zZRSDvsG1SuMcAAYrjkuAGphejd8lC
	 7RSHsVW/1MQMFw4uGEXLFcVV6D4TwIL5M4hl3tvzr5Muttf8rwm4NvZQ++PfNqK4W+pK8
	 WB/xXXE/OXvnjPWxaec8sVck+93RAN95FaWfhUYJgG1uvCzdbsBEkia9XSJ6YjD3R3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=NMbPtdlQ;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02A99606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 01:15:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02A99606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=NMbPtdlQ
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1bbf8d5afe9so1586599c88.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 17:15:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797729353; x=1798334153; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y1WFlALqahlBhXMZimiw5VKdasMpLin9yCptNageYfs=;
        b=NMbPtdlQUIpzcYakU+FrxaeWivKQgJmECzYQnee+pcRr+4RigX+CYlEW/BNRmb+HAV
         j5Nie4cOecmp5YngROEDpqN087dW2nKh0G8j1Iaas4rFXd6vC3fVhbNrtpb9JhSuyekQ
         3GA24RxnoKkzObSRDPpgihtVhbJMtQMORoCpdSsUsvIDh8lEjmTH+J0ISm2MCOqOLamw
         2NK0P77ta2clGta8eUk9e68aaGOnOHye5eSZGUaz+l9z8w5JqdJRTDlhQ+Z2j3t7BVzf
         HfNwEJfrEQ6pe9kPS1AZsYLiMENW0YssaPefucwnPXCj7hfeEGux8aC085ET+cr/w0cc
         HGeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797729353; x=1798334153;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y1WFlALqahlBhXMZimiw5VKdasMpLin9yCptNageYfs=;
        b=x3S20dfC5OFVIuyx6p6Vhs26Z68Fw53QLGjIH3hpNANXCXs7fDMEKHwBAoErQ2mGER
         KIqP6THsZLPQtrXuCd0BSkok2RdiY12+ybqe3v4LQ8McanhBB7U9bkXGWg478Daoag4z
         /Y7Antg9Jgw7N9vJdVOPk5Cv8ZJGwuOWqzOFIOgKYzVFx/ADRfpT4VYmY7wxbBq/4yXq
         hoFeugGZ94HOIhlTlqOJ+4bqITU7mwWMJg3A64hPtfoPUrQQCs7BKHQiIpiXIQQYBNhZ
         BIQbq8WKDKPKsZJ0aweM8wKLEgsfS+ct4rYGW0KLSd8qvREz63d1k1T1K6/HU1xA+UdB
         czeA==
X-Forwarded-Encrypted: i=1; AL+hErEkJHCdgMs0ebAQhGMr95e2Kf2TFR/0f636YRtf8y3ya7jRyZ8/BrtuLJv0NQuRFNn962dJvEKUOryKGSM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYxMxFogYUISmABhwlI7vmIfcMoW33Ty6ybEJ3fkiWDSKVM/sm
	vDEqCvjZlSmsd0CJkMWeKBJT7YH8iDtGT1KT/s4INYQtLeXG8IstEg3HjBuG+kt5TGg=
X-Gm-Gg: AZFdTZe3XvkQgEX1nhGX5f0SsHbPHrjlEW61sj0SBSCdyIr+WPYISzgB3o42Sxdu7is
	2EBFYnuDS+gosHVIpV7Qm5cwc/oDZdvEVXmg7OZV5BR8ls0V/N9+1+76aiQPUs9TIGVq0nyHJUl
	5roHRYjveUWSQnGL1utyJfpquFeI5sQntEfEBQCHI68smEOhZ6dfpxQfmbMNYP91VZMlnB7DZOS
	sASgCTiKj1NJ9nNXi9w4KqUy6R4JFlFdJMPe6qU3mKBULo58QKnee3SlKr6EYouamYHXKC0TUmR
	eV7r1B8RsVIj78Txiy9VSmXU2jOGtpBqoQ2B/5NUnf7PbzCggs300ypGWwvPwn7ZMIlDZs5afle
	lU/rzc2s8fcqbD5t07MsiMYGfJjVEgKDFQke+axmqcgy6d3lUhgDXxDYeXjaOeEoGPvnEVxRmIL
	Eb0VefKzWDoC4QyfpDSb3nqbV2dzo7FdWuiqFQo/xzKPTPDQoxLY/Gt5vLOtyx24v3flHRquKCP
	NGrDSrLzMnfXfEbjiIkePMufEjYazB0EcphfPPTYTHGyWlyRyL4NXp7vYUIKcy/JedGuNfBLdSM
	CVjh3ZyASkr7gRrkGViN0XBZwPP6hXY1EsMaassAYVTIakqrgF/sOXkD/T1CAaJFRyQqn86HnPn
	PETRNup5LdqE1JpUUaLMDm4AAqp1D
X-Received: by 2002:a05:7023:e4e:20b0:1b6:2cac:2268 with SMTP id a92af1059eb24-1c14fa28efcmr3136764c88.19.1797729352960;
        Sat, 19 Dec 2026 17:15:52 -0800 (PST)
Received: from ?IPV6:2600:1700:5ae0:228d:e58:7bff:fe94:34ed? ([2600:1700:5ae0:228d:e58:7bff:fe94:34ed])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm10423208c88.6.2026.12.19.17.15.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 17:15:52 -0800 (PST)
Message-ID: <a74a875d-3467-4781-ae42-031d36a0114e@wkennington.com>
Date: Sat, 19 Dec 2026 17:15:51 -0800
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
Subject: Re: [PATCH net 10/13] net: ftgmac100: Fix rtnl_lock deadlock and
 serialize reset paths
To: Andrew Lunn <andrew@lunn.ch>
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>,
 linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
References: <20261218085656.3904602-1-william@wkennington.com>
 <20261218085656.3904602-11-william@wkennington.com>
 <09351ac9-6c31-43bd-9ff1-17791dc6d130@lunn.ch>
 <20261219070142.2228413-1-william@wkennington.com>
 <f9ddc8c7-5c8f-48b0-9575-4c72a0638a7a@lunn.ch>
Content-Language: en-US
From: "William A. Kennington III" <william@wkennington.com>
In-Reply-To: <f9ddc8c7-5c8f-48b0-9575-4c72a0638a7a@lunn.ch>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/19/26 02:57, Andrew Lunn wrote:
> On Sat, Dec 19, 2026 at 07:01:42AM +0000, William A. Kennington III wrote:
>> On Fri, Dec 18, 2026 at 02:00:59PM +0100, Andrew Lunn wrote:
>>> I don't know this driver too well.
>>>
>>> Why are we in this mess in the first place? Is the driver structured
>>> wrongly? Rather than adding more locks, would it be better to fix the
>>> structure of the driver?
>> Yeah... this definitely is a mess and adding more locks is not helping.
>> Let me do a bigger fixup of this and send it in v2.
> We are about to enter the merge window. Maybe split off the patches
> which are not controversial, and submit them for merging. A big
> rewrite as you suggest is net-next material, so will need to wait for
> the next cycle.


Will do, let me see if I can fix the issues I had while making sashiko 
happy enough to get them landed in a smaller changeset. I'll send some 
larger work as an RFC to net-next now and then I can follow up with the 
final set when the window opens. Feel free to drop comments on those.


William

