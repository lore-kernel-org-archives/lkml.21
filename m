Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798019049;
	b=H/ACexsT863yYVh0xMn+ZO69+99MJmNif8ph/dO/TlZWG/1/i3v+tc4r3nCmKps5uVc/
	 z2nw6rLQd5IGCdK/cCNTMw/xYyqhR8RJmxqLCSGFQ0s741u3LGWp47COpCDgRUXKZt8A9
	 xZUwNWUcKhH+i7LVoEAAQ4EojHZfiGiYgQV0Ds1YrGvqxdAssXiOhW++k9DeaLhqp6afv
	 ZVDxeOEHEORNB1wPobs+8Ra5n1WMqmLy1pBcxUo6chqsyeP0oCGMEy8cUqaK8eB/zX5+p
	 7StJ5YrZhdgMpwkOxdUlo6dDrLG9xrrh5AB3M7OpAfW3VZhVyeDjfbCfmW3w0VUYzFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798019049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ehExyYF6JEJZG6VKkGo81IKXvEvMJvLvK5TlJHOg5gg=;
	b=jJGUoCCDgFNAHtp4cxCS6FuvOg2bUkvMx+2SfrNFdrsAbLngGhfLFneVPbtKAAbm6JFm
	 v8kpBUOG7y5ILyCu8hilfn+x8c8cPa2VllkIc/YqMMOyZPgWvJIBwMT5bpg0J4L/BtE7k
	 LhFLqyIpkMU/HkGNAjLWOxkBj9OecLFlYsWNRs2s9x7+4o6hs69Abj1eojIcgTJ6SatW9
	 gyPNOwcdsIpjnZNFv0v5MajpQpLjuC4i5c6ovoWLTBxFZ6BoNAsbYPzINIDemsyzXwyMi
	 WUlZXTcUfuCKFHmMllplmRY6c0GUdGaN5fO91+UV0+862r1vydqBMHJdbLhiSuHo4Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b="AwK/tiZ8";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78653606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:44:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78653606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=AwK/tiZ8
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdd16d737bso13900095e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 01:44:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798019047; x=1798623847; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ehExyYF6JEJZG6VKkGo81IKXvEvMJvLvK5TlJHOg5gg=;
        b=AwK/tiZ8pqNXKA+r2hzEw8Oqly7EVZzDzqhNRv/5+2MsCAZWiO8EIGwYXfAjzblrg9
         9WBBDWXFmGPfhoV9NWaMLWCJbGD/45hdpwxWrHEr49Nxoo1fDfHiRDF7G7IrFNYMY+Xi
         rtnbsN+8wzTHclZk7ADEip4SSEIfFTa46FelrPLz903w5s1r+Sp+DwRbRJMZF8D0cnFz
         Xa/qOuhi/rAZmtIyAbovgcrPzNnKARu3vYpO6Eu/h3+lMdn0SYCvv+9E1ut/VNOPEdk9
         ryRl9d9qMtNpUKynId5u8ClYton1RCwrR/+7X4Tl3oE6aZsv4HWFmWGuHSZJwjlVls4i
         UNKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798019047; x=1798623847;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ehExyYF6JEJZG6VKkGo81IKXvEvMJvLvK5TlJHOg5gg=;
        b=cDXj+eMxz8MwpFq30J8wUJji2hGxJtNVeHxrM52qo1Z7eUjDru6rQ/eZ/4OFmJdWh3
         DQhxtQUJUj1l9+5E419W7BXllHIQRwJoYvkWijGG5pgr6RmxicOMMk9EHusDnHMQKXvq
         6zoM9rxiiyEjxE3IjaT5Grd8kHQKNfQWoeHs92W7xicVKLNw07+BWBS2CpsXcVjufpc/
         ZBCvgADlezQ5nEwTZO/49gOmE3nOOUjeN/yX7+gsHr45PK4uMU2TW0EZsFdDN1jOjJmL
         LVX3kHiZ05Lg9p3Gq3A565Co4Bp1h83IQ9elB0k4w4a/Dydb7b6tfinrrf9ylLq3QWHf
         XmPQ==
X-Forwarded-Encrypted: i=1; AL+hErEh93vC1KSZNQqflDam6aIasD5nt1O2wJyp0mjYILjrQne7ckb/p2jyYDbPzaPU1VdBuN7RZpxY1S8GcRE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkW/4KhJKsGd9Wma0OZDwB5gNc8yGtVqXOx7P/Ir64cYXIIGhn
	AJZQlnQLlo6aQiAhSr9ATcU3nI9Hlb98gnDwFQYJSGQKOONhpareEpQYPbAcLM7DT6A=
X-Gm-Gg: AZFdTZds/pm8hkNisr7qdog512fsbP1DSyyceZp5ZY9sQKpwbONhlYAhL5JnA9P5/u8
	siK8oX+uZeX7QYuSdVdswSiutZF+8x/z+LwA1SkhL4Fy6/8QSZ5+MgmhMs3c014WiGsZiKs6S70
	tfUFy0EQDgybhqLylpuSfxHXTYv2lyKz8VkwvWREzXfOzSNL78hnVbhtpFaWvSwftHmxmMl9QUu
	CmHiiUbtdUxXFAJhuOwiyDz2owX+YCPBhu6nw7VpuigAGuRKt7txeq71/Q76XJqgVAAs9qXGtux
	jlij/cW2b1SLHY6UX6+drhc0ggsipHI+oxe4jcnz0rANlrIohwg/Dv5jA+8XqN1JpKd1HuJT3LX
	dw2/fMLKnkhIox8z2jg8mQTA7K/i98y28ACMzGgVvFtEblL+/oy/1iNhB3UYcjzUcdq3qoS72gb
	9O+KXpLWPmTmKDW5JStPLoX4zx3DSYJpujjyxibrZLhk9ickuQ15k2XfxUpqelgBdmFJtqMd1ko
	89fk0JTha2ieoX3ouk6J7weyxDGFbJoxrzrrbP3AyePCZgb3sVLCvk1cocU4oFrN5Bz6fBtfiyK
	N0UjbIGriBqPipPmBkz5GtS2fzPmJE0vHaO98FOMgcA=
X-Received: by 2002:a05:600c:a46:b0:4bb:8711:fcb9 with SMTP id 5b1f17b1804b1-4bdcf8bff3bmr87999625e9.33.1798019046848;
        Wed, 23 Dec 2026 01:44:06 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm35690240eec.4.2026.12.23.01.44.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 01:44:05 -0800 (PST)
Message-ID: <3dd3943e-009c-4460-a880-7357692df914@suse.com>
Date: Wed, 23 Dec 2026 20:14:00 +1030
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
Subject: Re: [PATCH v2] btrfs: annotate lockless accesses to the compression
 pool count
To: Li Kaixuan <kaixuan.li@ntu.edu.sg>, Qu Wenruo <quwenruo.btrfs@gmx.com>,
 Jiayi Zhang <zhangjiayi1014@gmail.com>
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>,
 Hanxiang Xu <xuhx@hust.edu.cn>,
 "linux-btrfs@vger.kernel.org" <linux-btrfs@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <20261222162230.130548-1-zhangjiayi1014@gmail.com>
 <a6548033-f303-4b4e-827c-3fa1d84de0cc@gmx.com>
 <20261223064620.3956273-1-zhangjiayi1014@gmail.com>
 <4c27939c-ff3e-4986-ad9e-1347f9edfef0@suse.com>
 <SEL0PF8A7A22702BC9FD57580A06D245F9EBF27A@SEL0PF8A7A22702.apcprd01.prod.exchangelabs.com>
 <07d811e5-4898-4b3e-8377-428de850b60c@gmx.com>
 <SEL0PF8A7A22702108FFD0AE87D7824CA28BF27A@SEL0PF8A7A22702.apcprd01.prod.exchangelabs.com>
Content-Language: en-US
From: Qu Wenruo <wqu@suse.com>
Autocrypt: addr=wqu@suse.com; keydata=
 xsBNBFnVga8BCACyhFP3ExcTIuB73jDIBA/vSoYcTyysFQzPvez64TUSCv1SgXEByR7fju3o
 8RfaWuHCnkkea5luuTZMqfgTXrun2dqNVYDNOV6RIVrc4YuG20yhC1epnV55fJCThqij0MRL
 1NxPKXIlEdHvN0Kov3CtWA+R1iNN0RCeVun7rmOrrjBK573aWC5sgP7YsBOLK79H3tmUtz6b
 9Imuj0ZyEsa76Xg9PX9Hn2myKj1hfWGS+5og9Va4hrwQC8ipjXik6NKR5GDV+hOZkktU81G5
 gkQtGB9jOAYRs86QG/b7PtIlbd3+pppT0gaS+wvwMs8cuNG+Pu6KO1oC4jgdseFLu7NpABEB
 AAHNGFF1IFdlbnJ1byA8d3F1QHN1c2UuY29tPsLAlAQTAQgAPgIbAwULCQgHAgYVCAkKCwIE
 FgIDAQIeAQIXgBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ujyBQkUpLw5AAoJEMI9kfOh
 Jf6o8OIH/0mqW+TQM4m2x3hCsnK+oB4yJH1qnGvIhFF/Lhs48wI02sGh6/4aA0hkCDfd9LHQ
 +ci4FUepZ9y4VS01+oIExbg/8ytzGYTzLtb44jK2GBOBVSJkMiha6jp22XFt7WUkT/tvbreu
 WWdGsaJIRQaZChy7xsMI8lqQ2WdmluZJ4LT0wD3l/l6QU1ZseMGySebdY9sVOQEOJNV7Qj92
 /KOAFNmeZshV/qDI8Iw1RTs6TvLqCcqmlZLCmJkYSVhT1RonWRren8xIRcFEgMe004IDnt7V
 qdQhk/nhTS9x9MBAhMRl0TTE1VKDLvVALsud3iZLrmmtYvwPApzGJk052f0m28vOwE0EWdWB
 rwEIAKpT62HgSzL9zwGe+WIUCMB+nOEjXAfvoUPUwk+YCEDcOdfkkM5FyBoJs8TCEuPXGXBO
 Cl5P5B8OYYnkHkGWutAVlUTV8KESOIm/KJIA7jJA+Ss9VhMjtePfgWexw+P8itFRSRrrwyUf
 E+0WcAevblUi45LjWWZgpg3A80tHP0iToOZ5MbdYk7YFBE29cDSleskfV80ZKxFv6koQocq0
 vXzTfHvXNDELAuH7Ms/WJcdUzmPyBf3Oq6mKBBH8J6XZc9LjjNZwNbyvsHSrV5bgmu/THX2n
 g/3be+iqf6OggCiy3I1NSMJ5KtR0q2H2Nx2Vqb1fYPOID8McMV9Ll6rh8S8AEQEAAcLAfAQY
 AQgAJgIbDBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ukKBQkUzDspAAoJEMI9kfOhJf6o
 SNsH/1ysUWOKmzY0rGS3ZdS61QgqMGhSWD/EJ4UiPw+xO4l4+GtX0fOAqxqsmBKqje3vyhBa
 Z5o/1Y+gNiN+E6RBcSz4b1TAd78sQ2bvT5DWOvBjeeVxHdiuQMIn4S8xk5ZpySBw5ifjoiuL
 0M33UVtJOzM8yfAeL+d/Rp4leJw72SutjkLyZTG/gJIp4pJGD/kFHn24OLL0IxEcO0gOekNZ
 os5e1R6jAJ2ILk7+MDnvU8wXHcCiVzuDhJLI1tih1uUIE50muHQJWbYuVBbdJeu8WlIDDssx
 UOCxLylNG3gDXV5MhLubPTOpp9OiFc/XC37nvkgEcrlmlOFBv4/NJCbECpo=
In-Reply-To: <SEL0PF8A7A22702108FFD0AE87D7824CA28BF27A@SEL0PF8A7A22702.apcprd01.prod.exchangelabs.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/23 20:06, Li Kaixuan 写道:
> Qu,
> 
>> If you just want to escalate, go ahead, I really don't
>> care whatever you feel.
> 
> You didn't copy the Code of Conduct Committee on this
> reply, so I'm copying them here.

Because I crafted the reply before your escalation.

> 
>> Nor respect someone who just wants to use this to
>> escalate and force anyone to lower the bar.
> 
> Which review standard would you have to lower to treat
> contributors with basic respect?
> 
>> It's also not an execute to contribute to it.
> 
> I assume you meant "excuse".
> 
> Even if a tag was wrong, that is still no excuse for the
> way you spoke to Jiayi.
> 
>> If you feel offended, then I'm sorry.
> 
> I asked you to apologize to Jiayi.
> 
> I stand by my request for a public apology to him in
> this thread.

OK, if anyone, including Jiayi, feels offended by calling an 
*assumption* stupid, I'm sorry.

> 
> Kaixuan L
