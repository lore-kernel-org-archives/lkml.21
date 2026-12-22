Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952971;
	b=Sn1mwhz004+GQ5gqWtX3eimvo77BJaCUUjRmaiJwaW7rWYPTXyfwyU0997ARGP8O/zlX
	 +dExNb5KIfgdMQf9WOdplUpZB5T0k1cCQ1Wk3ZOrSCPDzc31AtAlEgwuNSNRpShGJ4BoK
	 8k0lkOlbhNrxeOC+G9j6VTKzdK0XavoXLQIHs98WAJzG8odkkqacYsDwwkQpNtLzO+v9G
	 cP7EKjy0aWGqvy1rdZSDme9PoxPOTE4c3PzeqYOi45Dgp0grRe7B0nVqRGwPuLvb3BArN
	 p8+pyxYxCfK8TzB1O3a3jnNX4oEWDw6UaHZPsZXB8G5kH8DZSIxWHIMpoQ3TlnZbP0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952971;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=bzMfJi9B+RuSDK4hIcIVWWwqiQmtPX9PC9H+lZlqAms=;
	b=w/rzgs/llXJD2l6hHixr2NJu1v7kGYjpIenxsUPCQlCE3nd8js4geHN+HC796PgsYnDq
	 OOMSvF8Qs6QJHFhWhV45xA5xVNiwKCVogdKmb6e32OJdbiW038lDWskwGP+WW6QCeu8kf
	 TCb+QstzAY08U0Ht7meWFdryRMjErk1AP7Y83mzPadCH3itTsX3zTHMF1eb4b9Mr0Ubxw
	 cjeVLjU76TtgbgnKFxIjKC5OwQ4g1uSsGQ1Afcee0dXzeXdERiR1bFfCW7MOGYCEvRp+7
	 /YvNj3oLYrhzCltlKchfxtKakkaxmRkfPJ6M9FShXTWpQXVXjar2n7vZIMC3vDsTlow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	arc=none smtp.remote-ip=91.218.175.1
Received: from mta0.migadu.com (out-1.mta0.migadu.com [91.218.175.1])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A6F3606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:22:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A6F3606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=bzMfJi9B+RuSDK4hIcIVWWwqiQmtPX9PC9H+lZlqAms=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797952968; v=1; x=1798557768;
 b=JlAqxZGiwu1YeBFtdflW8gQOAcRfajazG/ZcU5TTmpQOndLEdmzTQX8yKoI1U4Xxg1OvJZqP
 nDN1DdUhdaWQX8THSOoa9T0lcyoLdvrIzpVIx61+FoAyoZM5uXNTFTRGyUNey9RxDAri5vd8xK+
 jlOIDd851hi9zihZGNIaD0Fs=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d5853b7984a4b4df;
	Tue, 22 Dec 2026 15:22:47 +0000
X-Mizu-Trace-ID: d5853b7984a4b4df
X-Migadu-Flow: FLOW_OUT
Message-ID: <3ab00796-b913-42b4-8897-d55e6061abe9@linux.dev>
Date: Tue, 22 Dec 2026 15:22:46 +0000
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
To: Ivan Vecera <ivecera@redhat.com>,
 "Kubalewski, Arkadiusz" <arkadiusz.kubalewski@intel.com>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
 Jiri Pirko <jiri@resnulli.us>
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
 <2a064c11-d929-4c9e-ae79-12ae00fb084b@redhat.com>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <2a064c11-d929-4c9e-ae79-12ae00fb084b@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 22.12.2026 10:29, Ivan Vecera wrote:
> On 12/16/26 17:35, Ivan Vecera wrote:
>> On 12/16/26 12:32, Kubalewski, Arkadiusz wrote:
>>>> From: Ivan Vecera <ivecera@redhat.com>
>>>> Sent: Friday, December 11, 2026 12:32 PM
>>>>
>>>> [...]
>>  >>
>>>> Fair enough. The zl3073x channels of one type differ only in the index
>>>> the driver passes to dpll_device_get(), and netlink does not report
>>>> it. And yes, I meant the mux devices. The series brings the same gap
>>>> to ice, where TXC avoids it with a clock-id per PF. The muxes cannot
>>>> simply get different clock-ids: a port pin is registered with both, so
>>>> both must be of its owner.
>>>>
>>>> So I would rather close the gap in the core, for all drivers. Two
>>>> options for discussion:
>>>>
>>>> 1. Device index: report the index the driver passes to
>>>>     dpll_device_get() as a new attribute, and accept it as a key in
>>>>     device-id-get. It is simple and needs no driver change, but the
>>>>     number means something else in each driver.
>>>>
>>>> 2. Device label: an optional label set by the driver, like the board
>>>>     label of a pin, reported by device-get and accepted as a key by
>>>>     device-id-get. ice would name the muxes after their outputs (RCLK0,
>>>>     RCLK1), zl3073x could read the names from a new property next to
>>>>     dpll-types. It needs a small addition to the driver API, but the
>>>>     name tells the user what the device is.
>>>>
>>>> Either would be a separate series, as it is not tied to the links.
>>>> Any preference, or other ideas?
>>>
>>> We need input from Vadim and Jiri or others interested in this.
>>
>> Agreed.
>>
>>> For the idea '1' the user with id passed by a driver would still
>>> need a way to determine which is which by looking into the driver
>>> code?
>>>
>>> AFAIR label is not good way to go here, as this would tend to create
>>> multiple labels for the same issue, where userspace would not be
>>> deterministic on this.
>>
>> Fair points, both options have that weakness.
>>
>>> For the TX clk we use generic dpll type and user needs to find those
>>> through the associated pf clock id and the links between pins, so
>>> similar to your previous idea. After all, maybe a way to go here?
>>> Nevertheless a kind of magic is still there for one pf which would
>>> register 2 generic type dpll devices and they would differ in the pin
>>> connections, where user needs to find out the purpose based on pin
>>> connection.
>>>
>>> But if such is already netdev-approved, then not sure if we want to
>>> look for a new one.
>> I would go that way too. The muxes need no new key, they are found
>> through their pins like TXC: the netdev gives its port pin, the port
>> pin lists both muxes as parents, and each mux has one output pin,
>> RCLK0 or RCLK1 by its board label, linked with the zl3073x input it
>> drives. A user tells the zl3073x inputs apart the same way, by their
>> labels.
>>
>> Devices with the same module, clock-id and type are not new either:
>> zl3073x registers all its channels as PPS when the firmware has no
>> dpll-types.
>>
>> So I would keep the series as it is and leave a device-id-get key for
>> later, when Vadim, Jiri or a user ask for one.
>>
>> Vadim, Jiri, is finding the muxes through their pins fine with you?
>>
>> Unless Vadim or Jiri object, I'll send v1 with the 'link' nest renamed
>> to 'linked-pin'.
> Vadim, Jiri, any comments?
I haven't had enough time to look into all the details, but in general,
'linked-pin' will express physical topology of the board - connection between
ASIC and DPLLs through muxes, right? And user-space will be able to discover
muxes through this *fixed* objects, right? How will this muxes limit the pins
that is possible to connect with each other? I'm lost here actually...

PS. I'm going to be with limit access to email till next year, may not respond
quickly. We can continue discussion after holidays
