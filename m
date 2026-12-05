Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.213
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796480300;
	b=4wDaBFDApI+BUUs1Wbpc84YPBTqKBWfQ9JoVyGyuxWatesHBj2ewPZTaKowvTvlbURyg
	 H+MXCg2cJlDE7znHndBTAch+HZdpspFZ+LeetxdIG2n7n6nldCv9nX2xgy/0k/NK8XZw2
	 q5o2Zmv5SIgCvB4Sz3kbOeyMxxDo/wQPqvRyRfxGZ3buWLNj1B0JPhQjoL7hpcSY0HkWw
	 VbjMMEu2V6+vOqLpz9gRNi9cMk8M/UqeBzp3UKj2j5ZUc/5L3lUBkFu8chI/GvGOiMtgt
	 h43E1AlTDKVoIcp2zUX9jVxBCmkFc9WuseAOnyZRP8+iS2mdI43rnepoSnsBOuv2c4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796480300;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=U1JpUsZsvqs4l6SV5H1VMb6Amut+CIYr2Y8XhynLUdo=;
	b=uh/bLOjsYRcCjwtzJzvJiYJRCPeNCynoKusChZ6I2kOVd/Fy18/8aVJBm6f+DjlNnh5q
	 Uh8jJuZ4T2jHmAG+1IDx5/ulPm2CZuCpS22rbSDRI5m+xfBxi1+CrpFbR4mZOpP8sJmVB
	 uZNHR8NTFmR6rpXpvyiT/+AicT67BTlfgVXH6ri9K4sXanIpOA480g1FX3LnhAgR76bYL
	 MKXP+j6vjSxxmoa4SWqUybErqu5k8vvsw0IOkY6nThFaSx2hNVwligNk+cXNACD+e1pwi
	 fkDYWkHXUuYyoZrsWzI7KgBsWty8i64SGehoqlSRWq5kLxuDzuQxSz5SiGP5CQ7IoeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="RNp/dPBr";
	arc=none smtp.remote-ip=91.218.175.213
Received: from mta0.migadu.com (out-213.mta0.migadu.com [91.218.175.213])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08736606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 14:18:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08736606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RNp/dPBr
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=9G6rgfHdjMFxGGQ1KzStAaBdymIuZ5j9fxhZQB7DRng=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796480298; v=1; x=1797085098;
 b=RNp/dPBrQgOUw/2Kd7a+muO9hEOb7NHPdTLxH547NI1+1FONHDT9jhZDoIICQzYUMc7GAeur
 SV+DKJ9UydNmeNoJqAQgGlAWEKs8hWyoabKcdGq9TkPQfVZH09HosNsBhnM1LDWcvpbfOQkBhV8
 /TKfFwA8b7lDyhMC0rkdJyq0=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a6d0ee70ff0a434f;
	Sat, 05 Dec 2026 14:18:17 +0000
X-Mizu-Trace-ID: a6d0ee70ff0a434f
X-Migadu-Flow: FLOW_OUT
Message-ID: <9e2542ec-53ac-4733-a1a4-f35cf16130ce@linux.dev>
Date: Sat, 5 Dec 2026 15:18:10 +0100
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
Subject: Re: [PATCH 1/2] block: hold the disk while error injection delays a
 bio
To: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, Christoph Hellwig <hch@lst.de>,
 Jonathan Corbet <corbet@lwn.net>, linux-doc@vger.kernel.org
References: <20261205125510.29717-1-haris.iqbal@linux.dev>
 <20261205125510.29717-3-haris.iqbal@linux.dev>
 <f974c5a6-bdd0-4818-9e36-1071d825aedd@linux.dev>
 <a7da714a-a058-4c6e-aebb-77ed3eba2779@kernel.dk>
Content-Language: en-US
From: Haris Iqbal <haris.iqbal@linux.dev>
In-Reply-To: <a7da714a-a058-4c6e-aebb-77ed3eba2779@kernel.dk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/5/26 15:06, Jens Axboe wrote:
> On 12/5/26 5:59 AM, Haris Iqbal wrote:
>> Ugh. Apologies for the mixup.
>>
>> Please drop the patches marked */2 (this one, and another one), as
>> they were an older batch and they got sent because I mistakenly used
>> "send-email 000*"
> 
> Please just resend a prpoer series, this situation is enough of a mess
> as it is without potentially having more screwups.

Fair.
Sending again.

> 

