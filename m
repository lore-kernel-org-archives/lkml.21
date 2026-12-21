Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797889846;
	b=Q7o5jLcor9F7pDfEmKp9IOahB7OUXwJUSBqhBYfha8RbBi2zSAwsaPmKn/seZnoYi+Hn
	 3MeIMYzXg95BYO7Q8AzlXTqjk94XwY/yDUCy7migryLRq1oIVEdJyzpkCZRX7U2bGF6Fx
	 P7Mmv/fHlbXp7WyLsmM0kmpzJWEYA3/hw/PlD/yMGn5B+fKi+vE+5zXou/YmKt+oh8akM
	 Y1tUSvbYxAavG2GgnrefLTwF6bPk1zzYf9NnWPEghJNA6m6vhHI57Y2hc1WCru4NUEjeR
	 kHyPLIQnNJBWh3pykP+KAyqOAmsiRR3Fd2D3eKAUdyg9HPuyjHrOUUgoFxsVc10/aGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797889846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=joojIfSqVziGl36bD5nCeEElVT/MSDrlNQX1x5rC5nk=;
	b=DkjgdpacjBss/6szBDQqn4uRJG5nIqd9SeJvSmyINGxJ2C9JS8oj9dGxkBSz7NGn6606
	 qW7ZZua4HkeJ5sFip/jJUOpyuC6qEQiZp+rn99cjPWeSBDEXRaC2JClzZd2aoXgmoS1Dz
	 Woo/lf5rpsv/0auhk00cka0Pwjg5JPHy04ZfIkuZxLfcS6qc+/c1rpJU9PozWM6Yiu5OA
	 8ZLCBj3yh3Kdiaa5Z2nsHsx6zKr+TmW/qSiyuSPgA/h3uc71QOFYKPbo/3+o/C0GLFRp0
	 3yL7k+71R4iC6aSyVoMx4zCzEbRbrGrpZI4EfdZD50dXY/kPs/O19HgXN0YY5RKEGtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="x/9Ozw+s";
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CABF606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 21:50:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CABF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x/9Ozw+s
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4efa7b71a17so60079f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:50:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797889844; x=1798494644; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=joojIfSqVziGl36bD5nCeEElVT/MSDrlNQX1x5rC5nk=;
        b=x/9Ozw+s536pqp7czZ8VF+C2e9EJJd0adTNr3cJgA6MobjY+v7LodQuv4Wwlg8HW6o
         qDMmO0/lvYa3XHq6rzdHS+qfyzKpB3xy/Csq60zYlYN0I4YgKgGIbV8nDDiqee2JGOjl
         c0UrC698iKRqyb/x90j6QCeksUFVdwdB5R7vCOez7ASapMIW2ORT3rLGPaAsC7uUvAKe
         do7ojXSbI84w8RQoz7ScVOYJ7w2DZmnsf+s5uaFWDkaYC2+OEtG1K9T/93eN3c3BlNIa
         XGhnDB8huGZi+bDf3u0Ko/EI7j4MU3CFU+QtZHT2POZr15YeH2oAhdXZeMXHsqx6MSqt
         bqQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797889844; x=1798494644;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=joojIfSqVziGl36bD5nCeEElVT/MSDrlNQX1x5rC5nk=;
        b=idnHGu2zdOiDC5vgxfSEI037rY4i+NhXP+Tj11mtrvk1G2c0CoIJAyUGJ/l7Mrun0W
         ZFMzzBwxN6fAk5xayUhcu4mEAJvvSPsWf2XyL3h3BE2LboTi6I3xqqlBcuVTgccTI5a6
         raBqZYs6rLutOoK6IpKNt+XPDvMSO1GMdEGHncIZ3Hp2p+7NVrMUwxTAVKYtWaeEYJIU
         h/qNCfbVWoZSkZ/okcGFiTCiJV2mLRQNn6ocYt02kuALUHUvYtHGZ56aQiXOXd99IDc3
         9NwU8fXxVghrK8vIJFqWnTcOsHOO7kBg4Iaa/SdY+aJ80jKwqQfQJ6H2T4Nq0cf8cr9y
         4hzQ==
X-Forwarded-Encrypted: i=1; AL+hErFC2pXlnUiZFbYM1+B0YzCXTB+XGbBCW0XJcEBGe/4JJ6iEukOntd1qY2+V+B0cuXrR2vuHO6dM4Nl8I9E=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOqkxk3o6TnZDYQn0FBN4ytf4m4EY6fzzHXsGtvWzIXfWKPcLM
	ynJ6uFP+DvD0pV5AIE9kMdIAbMj3oqomZCBMmdL6EfkLaCxju7KJkt90
X-Gm-Gg: AZFdTZc+SztFG7In5uzrU2GrVlYMfe0Z3OvJoWYq1BhKNunsX9E+YYehPJ9WbQVlEr7
	T58s3KeNWpJh9PDyA/be42w5t2P4aeKvFql3VYiG8KQzsiyygiRm0LOM2QWS4/UfwuWJR+4rz1+
	DfAycFEZ7ZPCsux3PF4khocuk9TxBDaugy6T97hf/S6cRSdDYxys6Zr07je37R7SrjGZ39lW+C7
	RwDHfqcBSFtPMvxsBw+erfIdAm0UNouG0pzL+TnRTnUsDl2gpKWHT8j0F4mQTpfQlwZbiFUgiXp
	4Zp+OQ6pija4o5xz6M3bbmr2iquYD0hMcK3cQep8rNkcCUnuFVVGo1aE/svp+IYthLcI3S3Wuiv
	FB/h6wwby3kFe5t7e7P68cOiE73slIoqyO7r8mH36gjqRZkFH2D9uZjBHFvR4Q18piSOTAW1BgO
	m3RbNM71x60snQMp23bTL5oo8eK4Sq7OxFCPzmNXKh+mcnJw1h22GPMPjZJ7sOdTjKtlmyTMdrm
	66zQ9lCht6QXS4phM88y1+9rrrzPY7EiQyaJ/Vo8yIej3cvX5dzySLfBxnnGGn0PkJTm8UKaySU
	STlNVxHNFt76q+HJ5359y/Ost/+QAXH5pb8rZ1f/pGcuFq/9FAE05KbmNjvZQDYSA/G+JrOW29C
	aqLZ66zk+lZw0Eug8x7WS9bAqSiLMDJzoK5dLG2mMgVw91QHeLlcP+7WXLwFNzq8kOjccC2rC+k
	usymYQGrYEhebwLxomXe9l72pN
X-Received: by 2002:a5d:5f92:0:b0:4ee:f7d9:359d with SMTP id ffacd0b85a97d-4f005e12132mr21616f8f.18.1797889844348;
        Mon, 21 Dec 2026 13:50:44 -0800 (PST)
Received: from ?IPV6:2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c? ([2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm21191102f8f.53.2026.12.21.13.50.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 13:50:43 -0800 (PST)
Message-ID: <1f8c6890-9a36-4458-833e-2cacea58c30f@gmail.com>
Date: Mon, 21 Dec 2026 21:50:41 +0000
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
Subject: Re: [PATCH] io_uring/zcrx: reclaim returned fallback buffers before
 ENOMEM
To: Juanlu Herrero <juanlu@fastmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, io-uring@vger.kernel.org,
 netdev@vger.kernel.org, stable@vger.kernel.org,
 linux-kernel@vger.kernel.org, Yedidya Feldblum <yfeldblum@meta.com>
References: <20261123-b4-zcrx-fallback-reclaim-v1-1-17e9202cbc77@fastmail.com>
 <axbrxm3vDONVez0e@devvm8761.dkl0.facebook.com>
 <842aa028-26d2-4629-b48c-57764d43c790@kernel.dk>
 <27362b48-fb8a-4be9-99e5-0f28cc6f5265@gmail.com>
 <ayCa75uLqrkNhEyH@devvm8761.dkl0.facebook.com>
Content-Language: en-US
From: Pavel Begunkov <asml.silence@gmail.com>
In-Reply-To: <ayCa75uLqrkNhEyH@devvm8761.dkl0.facebook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Juanlu,

On 12/15/26 02:02, Juanlu Herrero wrote:
> On Fri, Dec 11, 2026 at 01:16:20PM +0000, Pavel Begunkov wrote:
>> On 12/7/26 17:29, Jens Axboe wrote:
>>> On 12/7/26 10:25 AM, Juanlu Herrero wrote:
>>>> Hi Jens, Pavel,
>>>>
>>>> A gentle ping on this patch. Is there any additional testing or info I
>>>> can give to help with the review?
>>>
>>> Queued up now! Fixes looked wrong to me, I changed it to:
>>>
>>> Fixes: 825f2764919f ("io_uring/zcrx: implement device-less mode for zcrx")
>>
>> Let's not change user behaviour without properly assessing it first,
>> please. It doesn't fix 825f2764919f, the very same commit explicitly
>> says that it's a user's responsibility to kick the queue.
>>
>> Juanlu, is it an issue you've seen in the wild or is it purely a NODEV
>> enhancement? I had plans to improve NODEV, but for now it's a testing
>> feature, and it's better to avoid changing it in a way that might
>> complicate optimisations for the zero-copy path. I'm not strictly
>> against the change, but I wonder what's your use case or issue.
>>
>> -- 
>> Pavel Begunkov
>>
> 
> Hi Pavel,
> 
> Yeah we have seen this in the wild. We have an application that has a
> fast and slow paths. The fast path uses zero-copy for large payloads and
> the slow ones for smaller ones leverages the copy-fallback case. On the

Hmm, so the traffic / sockets with small payloads are not steered to the zcrx
queue? I wonder, why not use non-zcrx requests for them? And have you
tried pushing buffers with ZCRX_CTRL_FLUSH_RQ? E.g. opportunistically or
after ENOMEM?

> way back from the delivery, every buff handed back, ends in the refill
> queue and nothing is promoting said queues to the freelist so the
> enomems keep coming. I used NODEV as a testing vehicle primarily.

Gotcha

> Happy
> to re-work the solution to leave things in a better state!

My main concern is that the request path is stricter compared to the "register"
syscall in terms of sleeping, and it might be helpful to be able to synchronise
the refill queue access in a smarter way than blocking napi on a spin lock.
I'd say copy-fallback is a bad match for this scenario, whether refilling is
worked around or not. We can probably find a nicer solution with designated
areas / queues, which would be helpful for other cases as well, but it
might depend on the questions above.

-- 
Pavel Begunkov

