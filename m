Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.149.156.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546585;
	b=sXNUxdoLNWC97B0YuEwBDomCKj93EoPD9sbtE5REBdHnBs2CC1sq/icXX1/d12S8kZV+
	 tnp5AB0rLVg9BrELJiApKOKd2mK1fGJfZT61oQVaAVGMzlT6P56GGbxpdOdRqW5x/Rpwi
	 wHcazACeR+qqOJ1+axTVryCu7aAU4LkkkBjyocQFB63tk+APCaC4rmKMWpM503d2uXUec
	 j10WVbn+PDolMswvZA/d2T0fJjSltbuBQ4bQY4b27zx1Vmuq/zDc6IRzEn3s45l9Gp4xR
	 IR/0ZxR4sTghaOtpPTmnhwpJMDukwa6gt1s1Cfhks9cXpfj6u8jCFCNuzisqdXf3UiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546585;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=G56quvD/2LfZElL5Q0/BANJ9wdbgdkK05/ygBv9g/cQ=;
	b=wyqnNuwhjzxTSjUVZm5o83QN5PiDUxwCOoTmZefC2Y/CW/CWLsT8hByFQoArWA43zZaa
	 9yRKGAhugg2KmN0AHHAo6buqzTJHKNKkMy45LUfx4lmCIsjJqogF+hMIiV4nKJqFAMXjb
	 JSgrp/tTHxXxdslod2QD8+TdkxBElgD8XxRxjXjJAKXoNdz+JUvDlzbxb7eNgWokCiM9x
	 J7O1WCqo8sosLt0DiJm07wLFJf3hd3Edi6/PhbAdvcUUrhHby6YNQdYjyHDzRsFdAwDVe
	 OGQfG+TloXzrIPLZHwSp4MKvMqyUDQYR5LSnAk/leb7mORSFpzKow/PFHxnf1q8GriQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=enneenne.com;
	spf=pass smtp.mailfrom=enneenne.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=miOT37gn;
	arc=none smtp.remote-ip=62.149.156.176
Received: from smtpcmd15176.aruba.it (smtpcmd15176.aruba.it [62.149.156.176])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 332FF606A684
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:16:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 332FF606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=enneenne.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=enneenne.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=miOT37gn
Received: from [192.168.0.186] ([101.57.122.26])
	by Aruba SMTP with ESMTPSA
	id iW7UxisB275O9iW7sxRzMp; Tue, 29 Dec 2026 13:16:24 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
	t=1798546584; bh=NKM+BFi1k2L8ROU3SgAW0dQkG6mKuvIF5H5m+qwuz+c=;
	h=Date:MIME-Version:From:Subject:To:Content-Type;
	b=miOT37gn8o9NuhXcFgDhD8AhH2vzLukVYB+8s8s/eF7tsObUw2yUVnq/Mrv0hktxd
	 rSI62aBc8iymfFMdHV4y67sdpFKlggalnRxBmZ3w46eUuD2NMw81y1rFkIUrSmFsnV
	 XtJnLLTTcKNqFRKyaOqoyWIAN9o78/GZ647mdD0suOG4kbnKx7BJXLtnhkEXeMQYjX
	 T+gH9ckKtoqhIyjpU5Vw+bWG2OR/rQsNCGLwW7xYtfQu1y9yewpqM/LIwCwJuR9Pp9
	 p6TOVXDGMcdphIv5EspUC1ycx2TjS/XAIvUIoGXntbED9yNrOuldmkwxIacI7bdBCU
	 PW7OPZzFWcnyg==
Message-ID: <f7da6be0-ea16-4dd8-ad4f-7b47e6b05c09@enneenne.com>
Date: Tue, 29 Dec 2026 13:16:24 +0100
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
From: Rodolfo Giometti <giometti@enneenne.com>
Subject: Re: [PATCH 4/4] pps: clients: add Intel TIO PPS capture
To: "Voon, Weifeng" <weifeng.voon@intel.com>,
 KhaiWenTan <khai.wen.tan@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jonathan Corbet <corbet@lwn.net>
Cc: Thomas Gleixner <tglx@kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 "Zage, David" <david.zage@intel.com>,
 "Looi, Hong Aun" <hong.aun.looi@intel.com>,
 "Hall, Christopher S" <christopher.s.hall@intel.com>,
 "Tan, Khai Wen" <khai.wen.tan@intel.com>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>
References: <20261202172254.1188109-1-khai.wen.tan@linux.intel.com>
 <20261202172254.1188109-5-khai.wen.tan@linux.intel.com>
 <364ad34a-0785-4b84-85c1-9cc3a881cdb6@enneenne.com>
 <a82077b0-1da1-45a8-8b97-5ee9feffb720@linux.intel.com>
 <bb9dbbf0-73c0-44b5-b42c-b520b7720f51@enneenne.com>
 <LVWPR11MB988367D2FFB7FB11C35235AF8826A@LVWPR11MB9883.namprd11.prod.outlook.com>
Content-Language: en-US
In-Reply-To: <LVWPR11MB988367D2FFB7FB11C35235AF8826A@LVWPR11MB9883.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CMAE-Envelope: MS4xfPA78ZmCRJ68DrBOWuga847IjWd+hyFqijPBEJq0JvgJIhbfQQZHh3Bi3bPMJnBO3+mjD2PCZ0tenSACd7k+T3G1nkQh2YyDA4tSvPCC7POaU1ORk+C5
 19BjDC31sy3pWXb4vx1ZWdAKIyNoELds4xo7AWgw/7IyWOnPsEdur/5yYFX0JWAJHpCv2PJOBrqg7xswPu+ihPfEHLozcvbX8kzYMQ78Lcv0gdUbbMrDeyJc
 cqasApSXSNI/nEuFWqHl1HqYeKJJw61zcO6+OH87uY829+x3N0oiKOVeszHradzGBf/6DPdvHsYbmpfmcIS+yH5dolautpu4/woQfuWQYT25mltSR4m7YGvP
 tbKTOvR6vLW6zFUq1CxVDse8ZoV0za8IMrms7IsTBVYRHVlCQSgqdmXpWKPloQx4oXT1Vmoh9qXzM6iAFZg4ECARor5LgHoXuqvFFHcsUhbMZxKhcAXGNngY
 t/an3RASsGikw0fDTZ5LDvn4xez0QPhmoNqvPg1062JXxQq81S+njfAV37CH7Aa6GDM5xLwWyvhYwcgGc7jEeWR6VYfJvpTQCA1WmaszgkkLPbEJ89TqREog
 sOFs2qOZGHnH6QXBhO9RUP63

On 24/12/2026 10:46, Voon, Weifeng wrote:
> Thanks for your feedback. We currently do not have a concrete use
> case for runtime switching between PPS generation and capture, and
> there is no firmware involved and hence there are no firmware property
> specifying the TIO pin direction.
> Our shared TIO driver creates separate generator and client auxiliary
> devices. We could use the existing auxiliary driver bind/unbind
> interface to select the role: unbind the generator and bind the client
> for PPS capture, or vice versa. The client would start capture during
> probe and release the pin during remove, allowing us to drop
> capture_enable.
> We would need to ensure that generation remains the default and that
> the client does not automatically claim the pin at boot. Would this
> approach be acceptable?

If nobody needs to swap the role at runtime, wouldn't it be simpler if
the parent created only one device? The generator when there is no
property, so nothing changes on current systems, and the client when a
property asks for it: a board with a GPS on that pin adds it to its ACPI
tables.

With both devices there, how would you keep the client from binding at
boot?

[snip]

> We agree that we should avoid introducing a new `capture_edge` sysfs attribute.
> We will explore using `device_property_read_bool()` to read `assert-falling-edge`
> during probe, as you suggested.
> Our concern is that TIO currently has no firmware-provided polarity configuration,
> so there is no existing device property for the driver to read. We are considering
> a software node, but would still need a source for the board-specific value.

Isn't a missing property enough? For pps-gpio it means the rising edge,
and only a board that needs the falling one adds it. So I don't think you
need a software node.

Ciao,

Rodolfo

-- 
GNU/Linux Solutions                  e-mail: giometti@enneenne.com
Linux Device Driver                          giometti@linux.it
Embedded Systems                     phone:  +39 349 2432127
UNIX programming
