Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506654;
	b=NcjIjLdnp86K1q57OuZDYivnsvfSG6eZbVvoESxL+O3pNunViKv106weAEAaXS0svdrP
	 skkvj6mga3Vzvj+Ym/0dH2NgKsKLcQetoqXF9aalWOJSWAwmBnz78AE15k5mR24T+1WT3
	 +qhbu1YwHxwRIsMr7GjHpO5woMdfRrF9ZTN6njLkWNGBniFMtd3G4pDFMZtZPeYTaDImp
	 sOeYta0E71EDbxLKZMuBXUO7tpnyl6XCF26g5sqV/SOhtmvmUiar9aO4QVUeSD1a4J1WS
	 hjLocMXg50Tg61NAa4Jom+ufB3jnIWP2RKcChL40nIr0vCnZQazI4q84fsiAljDx5GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=buTKEQgLhDZc5z2fmR5zNY0xRUA09k/codzzlLnM4Dw=;
	b=VSfQa+L3fnQnBOQYTCiKkPxbW3S0qu/NrrkIN3nayRi17uss6qhw/n01QG3uM6NjWVeY
	 F9MLCGCGkm0qOrmXNV1g/79Xa+oCHKG34PaNZHvDqvx9P924Tz+LXez7sJTAxGsv9A09W
	 ziaL3aaX3C8yrSy83XMfVgj+sXtsblVn+FdqEhk07GR/kj2apjmEd2kpvZX4zaFV0O9s8
	 4yAU6u8CEQL5dcNnyVUcWLGDxsI3mkK4zcbXLF3xPiJayQ2Wr1iBX/Bj3tbMYO7/TU6Uq
	 ue1J5iSgeAivhfK1RmXXDcJbLx4vcjIq87Ah5I00dtrMGvaEElauFx1tvZNeFKd7MRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=dZJIhpqC;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA9F4606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:24:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA9F4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=dZJIhpqC
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-49d05d51553so4377915e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:24:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797506652; x=1798111452; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=buTKEQgLhDZc5z2fmR5zNY0xRUA09k/codzzlLnM4Dw=;
        b=dZJIhpqCOfpZ/PVdQzkhkcNwddNcqDGg5u69phdvJXYPJajtMPXy+CO7EDDOLiCxdQ
         2Oq+y0LhyFQReaUqzTKMrJHNMuR8tG11PNijcgxdhUEKeurJ+NzlhHA2YhQyybmPZ1c5
         5LxnoBporzY+X0Zd6fVUw77nbYtRYwz/vPHz78z+IQWKuTbKeKPUDLNbe11DkhRdYsHX
         TOFiJqziBA7HBiGCdOtGISfquGl9QZAG5kCQy65BoEUkbxmui9jTpze8GKMZcl60ByEh
         dEIe87PS+T+6t+JohVOwb5akoDp7OB+9muEut1Gt1tXir9leI7AVCxnVLpBAjuw3qGLi
         5FTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506652; x=1798111452;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=buTKEQgLhDZc5z2fmR5zNY0xRUA09k/codzzlLnM4Dw=;
        b=cXxigzapYbJFlKDu1kvcDOVpvY79hcAKypXLNJwXxbKwgtN/QmH5kaO2Aedqiuim46
         Z47YJ5VrqqauTEZshSo60bxNlrhMIvbb874S04VWzKHXN8DKIeDV/e71rZRlzbZkgr5Z
         japGWg54CTwEebxLxlwlffDg2I2bgOHQbLGYVl7eqB7Ada9XNSXRKdFqo+QRQ2xpTBKp
         kG2mvbA1MeI22NBTLak3VCzeBzD3j2L4VyLUIzgGL0AKmCnK5k228v/Pp2VUp2bQZ54t
         c33UEKSPIs1yFXSPdRJHeA2kGK3MdGMI7kXyXJJZVAIuaNT2Y+OtmdlU5FCR41xGcain
         94VQ==
X-Forwarded-Encrypted: i=1; AL+hErGcfhVrcOnCCijTdXu0/uX7U416HmsX1OF0JuPE0BujWAhSIfXTJI2e9xceC7ZMSdfg1z84ZD451k2436E=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2tzjin0XYADMUJzfjrEYGhIhKqRWDZFeZQ/ZJsnd/nxFb/L0t
	nor1wBGCGcmFcG92R0R/9eg1YueT+Flop5l7vIyPCKHfngHn5P4yX3Z0nZFqRYmE76I=
X-Gm-Gg: AZFdTZdrGJIVsfq99IimspmsoeDoDvuWHuJfca5lATjrybzGJ2tRaD9Mk6GuKXRrcr3
	moxRj/X6QeXgwozbLeOW/C4nqHrXtMTJJmgEkn/mX2N2tWdriz1OZxPVGHAQy7suYBOAqf4UOsh
	x0UXhbmMleFfH8sDHPG2cbbicalfnyb02QZoM39/ghw++w/teOJM3eiaqLO6FJ+LRvtOWEqZYlu
	zcurMUxG8xBc6Y052+OfakRGcBbDF3CMIZ7o3MxeMAa8f3eJFNjqobbcG9ZjSuhpLkyXYDnBPIS
	CNO2xCDpmJSCOFHfJkR+64GvNj0W12qvieLibY8hx3dy4npCm6QxkpCatXKULGem+TTyvzLiJsQ
	2NNypTF54gYd/Rlr/q4M2ccCNjnYfciI/F5XKJNH1vVAsXwXHKjioLlahr6m4bJ8ujT9TJQh5tk
	gqGsCkqC/v3yO0rrLsXhr+BKD4ZdvOX2JuBjKKUIPzSpEO0nbn+Xbaq3MgD9ikOLp5BT3jYvMAQ
	RbG4xHdanlvEW5QKbx+QML81pVXY6i3Rc6nih7MPEImHc0qMXWbHc4e7PxocJmd1xb8q8C7c0pP
	Mqi00JmxQttpj/VrSjz+aX/hKFaZE3y3eHOYv/NQL8dhJ/dECpncvjdrhDCj0VhT6LegYCjHIxY
	d+giBiHW6cWXw4g==
X-Received: by 2002:a05:600c:470d:b0:4bc:2433:520c with SMTP id 5b1f17b1804b1-4bd9e0cc8b4mr27129765e9.25.1797506651795;
        Thu, 17 Dec 2026 03:24:11 -0800 (PST)
Received: from ?IPV6:2001:a61:1301:8601:edf:a5a8:4ab5:4e5c? ([2001:a61:1301:8601:edf:a5a8:4ab5:4e5c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd928131b2sm116906185e9.0.2026.12.17.03.24.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 03:24:11 -0800 (PST)
Message-ID: <a9e9d02a-40dd-4192-be43-32e423921451@suse.com>
Date: Thu, 17 Dec 2026 12:24:10 +0100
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
Subject: Re: [PATCH v2 1/7] USB: serial: mxuport: use usb_control_msg_recv()
To: Crescent Hsieh <crescentcy.hsieh@moxa.com>
Cc: Johan Hovold <johan@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Fangping Cheng <FangpingFP.Cheng@moxa.com>,
 Epson Chiang <Epson.Chiang@moxa.com>, Eddie Lin <EddieSY.Lin@moxa.com>,
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261216170013.11132-1-crescentcy.hsieh@moxa.com>
 <20261216170013.11132-2-crescentcy.hsieh@moxa.com>
 <65070029-f2e1-4a4c-a9b7-31fe2187e7b1@suse.com>
 <ayQTy4qdLm1VtWVY@moxa-ThinkCentre-M90t>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <ayQTy4qdLm1VtWVY@moxa-ThinkCentre-M90t>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 17.12.26 17:54, Crescent Hsieh wrote:
> On Wed, Dec 16, 2026 at 01:17:27PM +0100, Oliver Neukum wrote:
>> On 16.12.26 18:00, Crescent Hsieh wrote:
>>
>>> @@ -682,29 +670,19 @@ static void mxuport_process_read_urb(struct urb *urb)
>>>    static bool mxuport_tx_empty(struct usb_serial_port *port)
>>>    {
>>>    	struct usb_serial *serial = port->serial;
>>> -	bool is_empty = true;
>>> +	u8 buf[sizeof(u32)];
>>
>> Hi,
>>
>> I am sorry, but this is ridiculous. Just use an u32.
>> Sometimes a simple cast where you need it is the correct solution.
> 
> Thanks for pointing that out, I'll use __be32 since the firmware sends
> the value in big-endian order.
Even better. And sorry, if I sounded harsher than intended.

	Regards
		Oliver

