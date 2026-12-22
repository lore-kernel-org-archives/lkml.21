Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935384;
	b=uMuxTPK9Q3KShraEwCHJ1jr6cnbfs7/PuqqAkVpoEglD8sp3yM+SZiAt4wxgShscmT6Q
	 EmTd1fKI5lOmk1F4Lf5bNJje6UOHiH0z615DcKaR4mfPtg/SSfP/TzDmNOgcLNu/1zEst
	 2rcyA3sBo9X+tIgQs49SVNwCduHW8AyPmPiKru488Lza9Ha4agAMKpgt413LvKeB3btHk
	 CLTKXCo/1FLGjgh8/i+kpod7XiTYRZ5t9CsPOxLjaFm00J4xb+Ubx7n2ajTAbpeh88ajt
	 S6uNeShMa2L4jacHmu4Bnd9/Hgk95JIt3TQ9QjLFD+i8XzA/lcfJVJ4bQRmSblT8HYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935384;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:From:To:Cc:References:Content-Language:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Scanned-By;
	bh=Bi9uhhW4MPQLCif7vYxMqu03hxhJeiXVyZcuG8+joG8=;
	b=LxwBcCp/Dg8xdpPxsnPtfNnDf7yqAxWJMvIhDnabX+fh1pLp70LBEQyv3KOjdI7h3gmW
	 awYhd86a+AJZxdZYxkkI8fmPH/Oscb8cOXwlj/5IysyHjaQXHHg7MDNL+Qob8GWUt6B/5
	 SJMVGtrw4H2Du38BVoHg9yQuBgLWfLVHpVxKmSpjZwBC44/ROfIZAm03thqIfd6ZNBE86
	 gYU4HFLJ+lm5NRUOBZxIrbXGvf+achMDumdoLP4YXYqxeik079FU5a1qcBUfwAEv/D1zY
	 MNVP4cxArxn3wbIMja9ig1TtyvvLkLh9shqSw2g3v7Narqxe///CQvQ17bxI2KT9c0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=g9XCuY0y;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47E03606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:29:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47E03606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=g9XCuY0y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797935383;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=Bi9uhhW4MPQLCif7vYxMqu03hxhJeiXVyZcuG8+joG8=;
	b=g9XCuY0ybjMZmzUm2OMhLbhE83gMRkaRCJFJ+gYbfT1/FZ6HwJOnelYNuFHVfIHdfakbKV
	/6u7kHfVS4eiJsooRYOciNe5gIrYUX5HVqfaIBfBtN1pCEpx3c+KKgQzZy/lAQ3Ie+eIzV
	yvaWp8/K1qtxqyqWqUnCGVAefw+3DXc=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-212-3uwRthFVMkCDEvkYSWGVsQ-1; Tue,
 22 Dec 2026 10:29:38 +0000
X-MC-Unique: 3uwRthFVMkCDEvkYSWGVsQ-1
X-Mimecast-MFC-AGG-ID: 3uwRthFVMkCDEvkYSWGVsQ_1797935376
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 2869F1800354;
	Tue, 22 Dec 2026 10:29:35 +0000 (UTC)
Received: from [100.91.101.41] (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 1C2F7180197E;
	Tue, 22 Dec 2026 10:29:27 +0000 (UTC)
Message-ID: <2a064c11-d929-4c9e-ae79-12ae00fb084b@redhat.com>
Date: Tue, 22 Dec 2026 11:29:26 +0100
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
Subject: Re: [PATCH RFC net-next 00/19] dpll: single-owner pins, board wiring
 as pin links
From: Ivan Vecera <ivecera@redhat.com>
To: "Kubalewski, Arkadiusz" <arkadiusz.kubalewski@intel.com>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
 Vadim Fedorenko <vadim.fedorenko@linux.dev>, Jiri Pirko <jiri@resnulli.us>
Cc: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, Donald Hunter <donald.hunter@gmail.com>,
 "Nguyen, Anthony L" <anthony.l.nguyen@intel.com>,
 "Kitszel, Przemyslaw" <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "Lobakin, Aleksander" <aleksander.lobakin@intel.com>,
 Richard Cochran <richardcochran@gmail.com>,
 "linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
 Min Li <min.li@microchip.com>, "Nitka, Grzegorz" <grzegorz.nitka@intel.com>,
 Karol Kolacinski <karol.kolacinski@intel.com>,
 Saeed Mahameed <saeedm@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>,
 "Oros, Petr" <poros@redhat.com>
References: <20261126203231.934632-1-ivecera@redhat.com>
 <MW4PR11MB6984F03386BB443ABE4CD5309B4A2@MW4PR11MB6984.namprd11.prod.outlook.com>
 <7f61b962-b2ac-4aee-b009-559c4c47deec@redhat.com>
 <SA1PR11MB69680E0717A4E49279E3BCFA9B542@SA1PR11MB6968.namprd11.prod.outlook.com>
 <c466170b-6e42-4d1f-a7a5-b3133ac1321d@redhat.com>
 <MW4PR11MB69845D846C389478C2AF50549B5E2@MW4PR11MB6984.namprd11.prod.outlook.com>
 <004a5254-5711-44d4-b982-85c425492eeb@redhat.com>
Content-Language: en-US
Autocrypt: addr=ivecera@redhat.com; keydata=
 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
In-Reply-To: <004a5254-5711-44d4-b982-85c425492eeb@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111

On 12/16/26 17:35, Ivan Vecera wrote:
> On 12/16/26 12:32, Kubalewski, Arkadiusz wrote:
>>> From: Ivan Vecera <ivecera@redhat.com>
>>> Sent: Friday, December 11, 2026 12:32 PM
>>>
>>> [...]
>  >>
>>> Fair enough. The zl3073x channels of one type differ only in the index
>>> the driver passes to dpll_device_get(), and netlink does not report
>>> it. And yes, I meant the mux devices. The series brings the same gap
>>> to ice, where TXC avoids it with a clock-id per PF. The muxes cannot
>>> simply get different clock-ids: a port pin is registered with both, so
>>> both must be of its owner.
>>>
>>> So I would rather close the gap in the core, for all drivers. Two
>>> options for discussion:
>>>
>>> 1. Device index: report the index the driver passes to
>>>     dpll_device_get() as a new attribute, and accept it as a key in
>>>     device-id-get. It is simple and needs no driver change, but the
>>>     number means something else in each driver.
>>>
>>> 2. Device label: an optional label set by the driver, like the board
>>>     label of a pin, reported by device-get and accepted as a key by
>>>     device-id-get. ice would name the muxes after their outputs (RCLK0,
>>>     RCLK1), zl3073x could read the names from a new property next to
>>>     dpll-types. It needs a small addition to the driver API, but the
>>>     name tells the user what the device is.
>>>
>>> Either would be a separate series, as it is not tied to the links.
>>> Any preference, or other ideas?
>>
>> We need input from Vadim and Jiri or others interested in this.
> 
> Agreed.
> 
>> For the idea '1' the user with id passed by a driver would still
>> need a way to determine which is which by looking into the driver
>> code?
>>
>> AFAIR label is not good way to go here, as this would tend to create
>> multiple labels for the same issue, where userspace would not be
>> deterministic on this.
> 
> Fair points, both options have that weakness.
> 
>> For the TX clk we use generic dpll type and user needs to find those
>> through the associated pf clock id and the links between pins, so
>> similar to your previous idea. After all, maybe a way to go here?
>> Nevertheless a kind of magic is still there for one pf which would
>> register 2 generic type dpll devices and they would differ in the pin
>> connections, where user needs to find out the purpose based on pin
>> connection.
>>
>> But if such is already netdev-approved, then not sure if we want to
>> look for a new one.
> I would go that way too. The muxes need no new key, they are found
> through their pins like TXC: the netdev gives its port pin, the port
> pin lists both muxes as parents, and each mux has one output pin,
> RCLK0 or RCLK1 by its board label, linked with the zl3073x input it
> drives. A user tells the zl3073x inputs apart the same way, by their
> labels.
> 
> Devices with the same module, clock-id and type are not new either:
> zl3073x registers all its channels as PPS when the firmware has no
> dpll-types.
> 
> So I would keep the series as it is and leave a device-id-get key for
> later, when Vadim, Jiri or a user ask for one.
> 
> Vadim, Jiri, is finding the muxes through their pins fine with you?
> 
> Unless Vadim or Jiri object, I'll send v1 with the 'link' nest renamed
> to 'linked-pin'.
Vadim, Jiri, any comments?

Thanks,
Ivan

