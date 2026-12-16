Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432698;
	b=Fm0swIaSvd52BOu2kAhY/IXpgu3HX/WSAConzOVXFufeJ0mWuoqH55OZV9rZjNfo+Etn
	 87wtMlaMKa0yGoUwMiXeBnSfs0QoC9JL1A/xuPrjI/eY914ZQi06y3VdZKPuuZ8FiFNmO
	 3CKWkXk/930Xe84aX3BVBPzowP5U8u986oAGIaGBtVeb3A1GxiVA3Q7chEW2ezwiOBmj3
	 TzYbSHyxDzObX26Rf+j9WGayncWWS8voO5aPi2B/dP1jajN5t2BnO975Qw76/cuGtvM+L
	 I27R8Z2jveQMpYJMtzTylMaNj5EsrZuOwNqy+uED9f/t6oBZealjC/F+D6oBI1RA/AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4rklvlX/ADzRbiAh9aHbMdmMVU9A41PhvYloHmoo2EM=;
	b=snnkOvgLWTkTybM4eYl+Sb8TYzBy3AJUt2TWVph7rNmsdjJRwJfI0VPRkzhGNjGmM1ad
	 EgCmqgEOtV1lz5mv5/TQzRzoxQw+bBzKWLpqmOVmMAIWN8RCWW16vUKceoqdkt0bM7ii8
	 Zkuol8iLmg9w7TrCJFHJnhIVTNhc+ebtGMHsO6aq60Kg3FWbssyhrKa6Sl5/H54MNV/Gc
	 mZvieQ6N2kJCTciEeMN9+a+vtWkct+R1weTrqgHpwDFxXpX8Ku+aOyknJGD3HaOHihvms
	 iywiV031FeF+d5f+2m3aC8eMvLIGS6KN2MsOrwP52BV4lE0ulPGuu72WFK9+30/4Qcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tUxFN/KL";
	arc=none smtp.remote-ip=74.125.230.138
Received: from mail-qv2-f10.google.com (mail-qv2-f10.google.com [74.125.230.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98DD7606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:51:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98DD7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tUxFN/KL
Received: by mail-qv2-f10.google.com with SMTP id 6a1803df08f44-923d722fcbcso8737386d6.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:51:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797432697; x=1798037497; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4rklvlX/ADzRbiAh9aHbMdmMVU9A41PhvYloHmoo2EM=;
        b=tUxFN/KLJ4wUzyEEgmEahf/8VJysWVLY97G6KUCu5hwNwifQ9cU3ab+hM8Qk0wdkg2
         XeTD8YSn5pwgj/8IgwuxsrVje6saQqabdfLC+Q3NceT68CdtuqgFMMEdHeyoZFAwqJhK
         QzxIPh4pDg/2g+4gMBEAZNgrGKMZ4+v1MLH9+GLZM0aKDWQ9F8vQ72nnYxcMW/apj6CY
         ZPC8hygXokZkV52sw6tx4dMmqx8x9qe+wo1NQvC3j36c9ONCMzv6CXlp/cNjfpH966Gc
         9iBT4mJkOVFfPUsDRyKFZmtwRdhIo2ELUqMaCsOOPa1sS8CvoGd8tmKagzRDbKB1UkXj
         mwEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432697; x=1798037497;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4rklvlX/ADzRbiAh9aHbMdmMVU9A41PhvYloHmoo2EM=;
        b=iqvV/XcgZ5YGlEFMGUYLptZpmxJRiFsc+bpWwKyRdDx2XtQvQgLPDb0K5W6wnCK4e2
         uX9aswNPZyUKk2pRh3ZBm1T/nLFttTcCJbAVyvViaTPiRusFYf1PusY9pu+Az4RP7Jp4
         QTCEAia8PZ6gNEstVJxtCrJl35kAO4Hg97a18qAz7+zh+t+vVYmdVjGurE9laU+EmIyR
         Db0RlaUGXiAdEKp/2kT8IEdI7gEFv/8wZ89jonZ/NKy50qXK9yk8hGZw2uZBgMAtGOr0
         eItmT1sAEv8ug+6hQAq7oHZR+1mN15tLVOYg62fjV+tThb+Mq78iN/oyKty+svaE47mS
         Rj8w==
X-Forwarded-Encrypted: i=1; AL+hErGtva85K3uDCn2OHzEH+ZaVJIogIpLgE/lKcdfkCjzllGSOAiOfbEgOSLfPAEKaKxiURgoKvIa3SCG5G24=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbLqVGNmZNVGv7Z/WPIpoaU5i0EAQJ7o6hHAowJwa0g0vI4uMj
	UPZBgJuBT24pjN03ZvCVkLR6vywYXATS7mWZ4KJUUzBcMZxY5JD3KL4t
X-Gm-Gg: AZFdTZccwLkB9tHXsePaWiG1VBfboM48ZxzmZcYvAlF7a8XkN99uZYWf1yEWyvuTABl
	SLYElT+EgFO7xv7An34gNizm0rHc7CjwsPRD3rPdsY++Tjn5AYbTtvT78wsJRl0kMeZQQQIWqVf
	JVeYRcXB3CvOnhHaMek5uVTVY/4ZcJMEfd8pwsSTaTNIyoroNES80Xcaw7EPVDqavacAWXjqU15
	9gUgXPxc4vycE/P6E+IE44OjLohyR4w9ch3eUegcbi82UGB17W+U0hroVJv1iDEbdbRa0wXBL3y
	A9z4UN9ZZMX+Y+uDog4S/cbrk7NYi2PrkwXf16tbMTghCVS9hSCzJzW5JP3QsZJNKkSJe2PUTtN
	UwM0Nd+sG2UNrM0WHJhX1SarWB6kdsDzRFQzk3fnQWN5jklV50DTjxtRBwJKchsmDo4x+fKM5pp
	NLxmIaVqdsC5x6Huy5Jm5GFqASsEndTJ+FBchuZqMi3MB5PQOR9/utuyL72VeVTdj6QpJWu0ZFm
	s/DieDsDrI5NvtbdG9RIoF33d3vmoP+xJ1MiUBTIIZRjEKmpgKDEKrITVBvscuKVg3UfrAbbhkC
	udisw7zNaHwa1yxXiT+Daoo+ooNG2Brv4WxpcMNB+GPluJtbHM7reuo4aSEStg/rdMqT+KbX7+H
	pk5U=
X-Received: by 2002:a05:620a:28c7:b0:94c:96cb:96e1 with SMTP id af79cd13be357-94d45a26bb2mr526565585a.10.1797432697459;
        Wed, 16 Dec 2026 06:51:37 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3e64f985sm195324785a.22.2026.12.16.06.51.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:51:36 -0800 (PST)
Message-ID: <828e1a80-ef34-4575-9649-8527101c683f@gmail.com>
Date: Wed, 16 Dec 2026 09:51:35 -0500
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
Subject: Re: [PATCH v9 04/11] Documentation/security/keys: fixup function name
To: Hannes Reinecke <hare@kernel.org>, Keith Busch <kbusch@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
 Sagi Grimberg <sagi@grimberg.me>, Hannes Reinecke <hare@suse.de>,
 Chaitanya Kulkarni <kch@nvidia.com>, Eric Biggers <ebiggers@kernel.org>,
 David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org
References: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
 <20261216-dhchap-keyring-v4-v9-4-6fa48550137d@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <20261216-dhchap-keyring-v4-v9-4-6fa48550137d@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/16/26 07:04, Hannes Reinecke wrote:
> The function is called 'key_validate()', not 'validate_key()'.

Looks good.

Reviewed-by: Martin Belanger <martin.belanger@dell.com>
