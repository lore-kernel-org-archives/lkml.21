Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798262714;
	b=btQiQAOJlCMJ4ovoj3xmzJlHI96xn+mtKGV7cdJkEOzv9zuGnHuPdSbj0tmvCYDgaDpC
	 3MvolR6tVTcVSstKDA+EAjqSieHoxBAuRbujg9V0ayPGVgJVLj1e6pzb12g2rKqfrbGcm
	 8XhX/UAqr19yTCQKMnGG3kDwwsx64L9x/qu1eD396DRbHAxveTSgl4V6KtgzrNiadd7Ku
	 WJFWRyRctj33hzce+qInhIl+6OB8qhT6QIGRBYhk8K1u8QXBsl54lBO4uxZ04zMOG26tK
	 5TJcoTmlrjjRkk0s7aLNTLNyfj5XV0yhW2NnmG1Xo+LylNBk1/LgSxA5B4ZmwWTr91Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798262714;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-OQ-MSGID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=azJg4i+clIfE1D2XxeJ/8MeWq95l2YH7MbTuVnjo9SE=;
	b=AHI5BepKyzjWy9aT6qor3J6AOndtUekn7Xgtuq9m2iZ9Jfr6FPnMTc5SWZIVDgHOZ7vp
	 SETWeEthw9Z3BX3CtSEI84n8jEBWixLORA2rQODGIUoD83ssSNtLbNDFJSZ8LRqs8Io4Y
	 7cTsRGLWlsdNcDn34hZDE+k86fQaXT9oNsj5tWBUIkPn6iqw/7gSSs5kx6B3S16OwTK3e
	 Qtez/eAiIZufsCXkZKm7uWOKJC0VqCBRJvqwyY9MTO+Pkf4fV8aKyIEPAsk37Tsx3p1jO
	 SWsJVl1pKPp81vejVYMQ6mCIj6t1HuDRAZQJrQDohtyoJ9+R1yJt40Xw3+YRGmgOFjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=OPTUsSM8;
	arc=none smtp.remote-ip=43.163.128.48
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.48])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59AAB606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 05:25:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59AAB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=OPTUsSM8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798262703; bh=azJg4i+clIfE1D2XxeJ/8MeWq95l2YH7MbTuVnjo9SE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=OPTUsSM8HyQQw9Yl8iWgI+Fw/w2+PECDjxopNYVAwpyt2ttMctpAmwrNlDj4lRQQR
	 98Aa2f7HxLmln00csfrLAqklJr/KUw6/pg7D0hcGGIM3YSgfyXwtjGZiit3msPxoM1
	 G4W8xE5T0mjiMSf+UCbvfxTHeLW2bFx5MtytGOPQ=
Received: from [198.18.0.1] ([240e:604:311:b457:ce38:64fc:a408:efe4])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id 640952D9; Sat, 26 Dec 2026 13:25:00 +0800
X-QQ-mid: xmsmtpt1798262700tk0s0rq4e
Message-ID: <tencent_1FCBDE52676133D6A9D8D96A5E0F6225A108@qq.com>
X-QQ-XMAILINFO: MapnONytPuziWNg5wjdpuynzL8DsgSwFtAG5tT6r5qozStyKAeNE/fSfH0boH/
	 jylRCIYOzB+rV/JQhRuYMZR/WG6ZLeAstD1hyN5sD1BQcVv2kOBePDfCd3r5D2x8X+qsZmGuNOMc
	 MVDD3f+iRU/pX4Tp4SU2TKvp0Oi6uD85T98a0fF3TN3+rqqVnSDt/MS3g/ocfS2CEmJ5uzel4wLO
	 VXTdRX7q7K87HM/CVXpqX+1ZVY/WkquGs7HUDGHePGe1SWAymzhEhPyRXfVOZ6IL2SRvZSAEuRou
	 NvFQoo7BjtuWJUWZGcBVVDIIxdnNBfkrpBGCXV2y+iYUP9ba/EnKSEaVXSMjT2yE9rds7NxrPaa5
	 kBtcq8k/DVhafj91+uLa4T2QilxKYrq+DUl6fwgwlJzH3EPJxcPmH0rd91lzLnvm+buDSCQJxMRp
	 QCgXtzcn5LdXqkdVItlBRMNHbpoqdB2sSKCGWXZdqwN6cZl6Ly3Nh22Zc3Xd/96F8JuUhSmVbbr+
	 6qXlAmrM4s8Sz55/Abgnw/eIvZNGuq4HM2cGXDY6NUJgh6ws/9mgp9rFsw5lu3GAWEC+HCk7zh7z
	 Mahl88fnC3Hnr/0GsHUJ2Ew8ldPg6AhKXP9uJOOAuykWVEaX2fou5g545Spa92CFZWVnxuKEFwFq
	 ed9aeU9IT6XfHt76J44GgrKljhEvLzdnMXrs4odV6t8YhcXg7FzxlAbUF4V0rGLj+HG1o2+VZPJC
	 3OrP4+An4gqxcPFfX4h1o+aEP70zrSJ4loGF3nio/0SuTIaHvlqqln9GGApSwwltSi7Bok+/kTwP
	 BRokxXEKp4OnOHMXIGzeV4vv41SPanYy7264YJxEzA4P9LIDz4E/hX3wGp+8nE5LjfrDYZD0EbnA
	 79XsrLdpTj6Kii3CDnHWE92AYBlFvFDgdN5fdSmq8h5ndCFdxohMLr+qXhJBj+0jm9h8d2jLJ5Qn
	 yvrdMIqs+EEjxOMEyAbEEJlZYVogQQvKFy0GFzrfB3MgwjbzYSU0GsvKVaOH4XmPQJA4IppMppWQ
	 gcv8KWxvp6+iNT75BRSryFeTdRfkWPBhI9SclMrBFsM+JLHqXnAJwd5akySO5+Wat2WIltWNT+DW
	 VjKYnUvkdKmVfoAR6CwP3YNrWagw==
X-QQ-XMRINFO: NyFYKkN4Ny6FkoHWQ69xB/ivhUQAeuxh7Q==
X-OQ-MSGID: <8513c059-46c2-425d-a3e7-75a758b26ad2@qq.com>
Date: Sat, 26 Dec 2026 13:24:58 +0800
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
Subject: Re: [PATCH v3] greybus: operation: fix NULL-deref on short request
To: Johan Hovold <johan@kernel.org>
Cc: Alex Elder <elder@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 greybus-dev@lists.linaro.org, linux-kernel@vger.kernel.org
References: <tencent_1CB189506DEFA4B38099D654FE6C2A2F2E07@qq.com>
 <tencent_617A1B9F1DCD78A45A65AB7AFD8AAD84460A@qq.com>
 <apqCRJXccCSZEMrn@hovoldconsulting.com>
Content-Language: en-US
From: Yang Zi <2959243019@qq.com>
In-Reply-To: <apqCRJXccCSZEMrn@hovoldconsulting.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


在 2026/9/4 16:33, Johan Hovold 写道:
> You should put a short change log here (after ---) when revising
> patches.
>
> No need to resend this time, but keep in mind for the future.
>
> Reviewed-by: Johan Hovold <johan@kernel.org>
>
> Johan


Hi Johan,

Friendly ping on the v3 below — Johan gave Reviewed-by on 2026-09-04
and I have not seen further comments or a merge since.

Is there anything you would like me to fix or rebase, or is it simply
waiting for the merge window? If this patch has been superseded by
64c5c62356c5 in linux-next, I am happy to drop it.

Thanks,
Yang Zi

