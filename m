Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.149.158.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042107;
	b=ZITJ3Nocxeb7Ks6L3vGEy8IT2PMnZ8HiGBjBu3ICyBUnush8fF8qgojOzbxv5z8llH9+
	 97IuLHwGRPTFWmooDPUIagJ0wrM7QWRJrtMVi9adwsVgtSJ3XnK+tu3+jWRVr2jHW0vn7
	 K4kubvQvrJHjlWv8Fr4452M8OEe4JGOjaxjRo5jOn+fTAF+WFDYIrytMm0iLPRuEphsZC
	 CnZigfIRJl8rAFtCsNwHO4JADvCmCqNzm4N5BO2EgyUX0E3dohKCsMA3NmkHTrYqYHdUB
	 4NSJIamP3emvBfd/bqAkF4h37athDtnv9zAJ08nyD422cTVjx/NsjsXU+BTkVB9cP5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042107;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=tpWmVK8j7NWAu47Dt+msz4OHaiC+9tEBAfVBmIxmRic=;
	b=FoIzd9oReNyV4NEuPs4WH495Oq7D2fEBnAMeSNLnvTwHEq34O2hlbSYdxBtt2WEtyWL2
	 7uWQdrLX2yvc1kaulOmT4+BiX8hJVAC5kle5SNuCCE4Nm7CtXo6F7I/gn5KD80+ptZWAi
	 7vgwGsH3x2AzV5AHVUNvhI8U/r0rBFThjrdFugonQSzjHMzB16Nhmx4rfxBUx6PivZcWp
	 3lfeyoINUv2qCEDuVwfJyHMl3apVFVjBI61kiPn2hEtWUvr+1Dtm8eVf7VTrmPjC918b3
	 mRdEheLPp7wsBr7suLgp2W0qelMH3ocyfu/3AjGfLcvSyKDRIL/wTRLrqOy4bN12+gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=enneenne.com;
	spf=pass smtp.mailfrom=enneenne.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=NmBr2eMJ;
	arc=none smtp.remote-ip=62.149.158.147
Received: from smtpweb147.aruba.it (smtpweb147.aruba.it [62.149.158.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1342606A687
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 16:08:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1342606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=enneenne.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=enneenne.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=NmBr2eMJ
Received: from [192.168.0.184] ([151.47.158.112])
	by Aruba SMTP with ESMTPSA
	id gOt3xeDp7hnl0gOt7xtnLS; Wed, 23 Dec 2026 17:08:26 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
	t=1798042106; bh=keZ9UQHssZNWngs2sVC1qvFaewtUnMigeqC1ygQ/oeQ=;
	h=Date:MIME-Version:Subject:To:From:Content-Type;
	b=NmBr2eMJLTzUHgGYsRXdFM0cR0pZvIToWWu+zW8HIicVqvoYbYu2+sO0IfXMQpwvo
	 NTl86B16zsYBsgmfvIEni/7/MCegBb1MDCi3pvdY2L/0HGYQeap2Kh18puaNt3s4TG
	 +B9zMXn4GNAcMJNYr8kxGiwp7vdQtuDc6nH0PqcYMcB8SydTrIK1/dlIP3mXjEz+w7
	 IeZgc/Tw4ys1VyXgWM3ckmHz2VYlb2/fVn64ayik1AWDOEtMDJ9VGGbBWN3Y+3JeQ3
	 g40Lze7FabaeNwvZJNiDskpeGGOXBdl67FQAKs3gjCK5NR+MF4vZFfKkVN1rBy0Va+
	 p+J1MZzN18+zA==
Message-ID: <bb9dbbf0-73c0-44b5-b42c-b520b7720f51@enneenne.com>
Date: Wed, 23 Dec 2026 17:08:25 +0100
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
Subject: Re: [PATCH 4/4] pps: clients: add Intel TIO PPS capture
Content-Language: en-US
To: KhaiWenTan <khai.wen.tan@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jonathan Corbet <corbet@lwn.net>
Cc: Thomas Gleixner <tglx@kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, david.zage@intel.com,
 weifeng.voon@intel.com, hong.aun.looi@intel.com,
 christopher.s.hall@intel.com, khai.wen.tan@intel.com,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org
References: <20261202172254.1188109-1-khai.wen.tan@linux.intel.com>
 <20261202172254.1188109-5-khai.wen.tan@linux.intel.com>
 <364ad34a-0785-4b84-85c1-9cc3a881cdb6@enneenne.com>
 <a82077b0-1da1-45a8-8b97-5ee9feffb720@linux.intel.com>
From: Rodolfo Giometti <giometti@enneenne.com>
In-Reply-To: <a82077b0-1da1-45a8-8b97-5ee9feffb720@linux.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CMAE-Envelope: MS4xfExawDYMypWcpuO364MdyGKiVUC2CHlL/0T5IpzraRySVfBDKw7mdWpjOt5faSzofJkqZ6T6/uqoApI7Ku/BF7ZlactB+nlV5jAPkTyfBXaxsIGhXzM6
 pEMxfJqtA+k/NFCLoKnsAeDWuRsgVVWr4YeW4MdeTsE7eTWKKo1sSQEbC7xgNIiCvdVN7DE458go19DjydE3I9I6ybJtvNwrqSU0T6Ck6cTpIN1hGdmHqHrQ
 as5O9koLk28wux2wXapNeTz27OGCtdzy10UzCnUoCnZFNmSKkj7s3/vZiLBWezsxmdZuoxpbnqzNyXv51QCX97sum/Fyn6K23GlCAFy+dsQnxmy6to7x+pOO
 9gGTkR3tfCsAtbUd5/RKu1Dr2bv6lceD69HTATfb+lLd7kCZpJa20y1xe0GDIJudHrNbEFW1OroneaI8YvAC5JRWOORqoQ7CLvak4XGPfd58D0r76csfWj7Y
 sbordzEb7KJrmaZ7Qkh4wgFubtEEIqSROgXML4PG3jhWxVox1vnA3P2fUHLi7kZo98Pjnf/3TWS/PdIlv1ya9rKk+GINpQPz6VPeAiu1YIZngj5k3BifaF2Z
 UDqLrSVPlQfrhSz+RFSSBvu6

On 23/12/2026 09:43, KhaiWenTan wrote:
> The TIO pin is exposed as a bidirectional interface, we would like to preserve the flexibility to configure its role at runtime.
> 
> Would it be acceptable to retain capture_enable to support such use cases?

Do you have a real use case for this? The role depends on what is wired
to the pin: if it is a GPS, wouldn't enabling the generator put two
outputs one against the other?

I'd prefer the role from the firmware, with the generator as default so
nothing changes on current systems. And if somebody needs to swap it at
runtime, wouldn't unbinding one driver and binding the other be enough,
without a new attribute?

[snip]

> However, the TIO hardware supports runtime configuration of the physical edge used for timestamping. We would therefore like to retain the capture_edge attribute solely for configuring the hardware edge-selection register, independently of the logical PPS event type.
> 
> As PPS_SETPARAMS does not currently propagate the requested capture mode to the underlying hardware, it cannot directly configure the physical edge selection.
> 
> What is your thought on this?

You are right about PPS_SETPARAMS, but the edge is still a property of
the board: can't you read assert-falling-edge at probe with
device_property_read_bool(), as pps-gpio does?

Ciao,

Rodolfo

-- 
GNU/Linux Solutions                  e-mail: giometti@enneenne.com
Linux Device Driver                          giometti@linux.it
Embedded Systems                     phone:  +39 349 2432127
UNIX programming
