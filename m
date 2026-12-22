Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946853;
	b=RyR2EHXClsmAcUK7gjIK5QWrS3tifuowOvE7Htq+qkJpmkJ+kO4D6QaPijKna4g5D1OC
	 neUP6YeK9M1Ychz9ESRucG9wuMrUZCKSZAtCDjRWNZQ72orktYzTgb4l7KZ/LLg523izL
	 l8TayoN4f2ARaSSxFxK5vn0kRjI7leJPror+rie76Hh/b4xLl2W2Jrd+UlINjUjhPFbqW
	 M+hmPQ9VbAgFUm+WF3+pRghyxl1KU+0fKQYJCQWZ8neGxybL4/ehk+p4Sdhhq17NIURdg
	 9+LO5GgRQ+ueUuSxizxsnwuGQ0/nUxjppjkwIbL4fkVfeWjV0LsgSGIqDDMCqntxVUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946853;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=bQ+qRn0cQrCV7IAzm//uR7TqbWGMfHixJ8/mw/luRow=;
	b=bgeEBIOKtXJSB4BGeMsCDLQEDo5XAydJsFuSa11+sLmpSUUfyNxoOlBHqGyFpepiZy3K
	 ranyYO1qQwBoB3rbtkiVAv43mpBuu4imjq+J4oNmmAKwnVUBBkrBwJgcWLc4dD/w9y4Qz
	 N+UUS9nuIh2/vW18wlx4KvPSRrZ4XYemDbZSd4LC3aBOhKU36sVsWJLEthLMpP0xjsrUB
	 hKXIK+Q7lFSTzr0garr6qY8PrP0hBPM80xPQH31551at4XDyioB/HZdv7Seb3gMb2vu+x
	 KGIDM3wja208rtAW/m2v48RJOnfk0Z9B9r25ssC3WCW9ASY0iHzjDXRjCaM0sPz5WUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ieee.org;
	spf=pass smtp.mailfrom=ieee.org;
	dkim=pass header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256 header.s=google header.b="Zj/kDPcH";
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB94E606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:40:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB94E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ieee.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ieee.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256 header.s=google header.b=Zj/kDPcH
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-86448194350so489952a34.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 05:40:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ieee.org; s=google; t=1797946850; x=1798551650; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bQ+qRn0cQrCV7IAzm//uR7TqbWGMfHixJ8/mw/luRow=;
        b=Zj/kDPcHfkPD8OmWKzklVwO0arv5KZTXtxWAcqJZ67SWfyNwKhAJ5Oj8e+nXwOHK1d
         ngHkzbWBj8liZBRMia5zGhYk3ci2vIpOl7uGAEujtXfjZyjZVpczpXFuJs0YPxjFgfBe
         xX18xQmhg83DX0FgXo8EcgaYL2AAFP6KEFS6k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797946850; x=1798551650;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bQ+qRn0cQrCV7IAzm//uR7TqbWGMfHixJ8/mw/luRow=;
        b=ObNTK/UT2Fg9aU3MWqls4LXyM2Wey6KDYSP/tH79RNSF/spe+HZbAfS63f7tya1sVI
         ZdMaSB4Be7Ta+sAdpFZS8BEJWt5NcfK/Nb+AUT+xcEtGGi2zK5073B5X0NyOy2U/GyOC
         sbXRDBw/j4Wfj7hC4E7EbS6ZJ8RyvahyL54yTN6pMc2IhQFGjVoTX+iF53Xzl8VkVxKO
         /1AV3c/YP3N0yGdpCF21GfvjZEfVyXz37Wcc1pnGYkxnbGf909idIKCL0Y2EbDmfvDWD
         YhnBwfPwmXU35vAki8nROVDQG1l209y95JXQ1HI62YOuaqfc5ZqLVe4zAeE//dcy5D1Q
         NjNg==
X-Forwarded-Encrypted: i=1; AL+hErFu7waOaGj3l9bSr3i0g23QFvEwyILMGSc+OkqqRtr4toWZRFylTcbw0xc7VSgMjNrG9sFZNYSAW6ddOB4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcEa+G9N7fKDAC9TT0srJhwk7A/IcxYUlET83+vM2QznShfQER
	zGGRU3BLCDZqWMq5x+n5sXYbLHXMTqQSbtgserrknAiA5cBm/5+RAO6Gi3pmFr8nOGb/YbgnRut
	iUGZpnw==
X-Gm-Gg: AZFdTZeURBxIRXBTl9K1uDioiN2pCZhuXu+wiceqN/aOjzaxyxJBJaUr+vj0okP2+Tv
	AWeOsTQcEF64jE67gwsULXrUYPro/qXkaTDmR6ETJPt9M79P+6OR8es3TSJXBAGZr4mo9RGQFLX
	aiz1Exak6bPny03f0idxEA3VRMVUQH3Owj3TXxQPdMSM7lI7TCoZ+v5vt1Szk27OqVC0tryaTH9
	g8kUm0iXKlwh7P233FebI70e2Di/60uv+2mArF6b0144Eu8Q/pGd968CMwCJjg0nLKHiiES1/T2
	XAYWoiggUyfiZFpqJwiMdA1OavbU91Jc+mJSxR6VM51VJPQHvDrdobWh2ucdOOjFcaUIIlFAP5r
	hwv5v4bW69yc2bZNlboNfu2KDZVGbWMIovLoITx0sO1utN8Yf6jIPtfEo3wUxY0jKv3eFjWrUYR
	2p4MEavpOVJQgx2FG/Uh+51jGUJ0Sih6VQ+7sxHCG/PNQ+FbfNiD2VdvtgEnbvqtr2F6PPID8+x
	hBMMUUVlFSj8oM9LnV+uESIluZfjUVXiWOhF0AuyAhWglpsPzEZJzAlcnepQd5IWCgmw3Nn0sfz
	HleGmjBloik0IEIfqJr9dQGPzQM7goNn1WivZjk7ogBZ6sai
X-Received: by 2002:a05:6808:c2d1:b0:4d6:92d4:c804 with SMTP id 5614622812f47-5899ebcd5bfmr1676467b6e.60.1797946850611;
        Tue, 22 Dec 2026 05:40:50 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.googlemail.com with ESMTPSA id 5614622812f47-585669e8674sm6879734b6e.13.2026.12.22.05.40.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 05:40:50 -0800 (PST)
Message-ID: <4ca524d9-bfd7-4116-bbf4-d71d47f42e20@ieee.org>
Date: Tue, 22 Dec 2026 07:40:49 -0600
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
Subject: Re: [PATCH] net: ipa: use atomic_set_release() for modem_state
 transitions
To: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
Cc: Alex Elder <elder@kernel.org>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <179784542789.438758.8435227566049237943@otcaix.iscas.ac.cn>
 <fdd75c02-0ace-436c-9630-3b54957c7084@ieee.org>
 <179790806014.1290947.1168991823500545336@otcaix.iscas.ac.cn>
Content-Language: en-US
From: Alex Elder <elder@ieee.org>
In-Reply-To: <179790806014.1290947.1168991823500545336@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/21/26 8:54 PM, Yang Wang wrote:
> Hi Alex,
> 
> Thanks for the review. I found this via static analysis scanning for
> smp_mb__before/after_atomic() paired with non-RMW atomic operations,
> followed by manual review of the ipa_modem_start()/stop() paths. As
> noted, it was not reproduced on hardware.
> 
> Regards,
> Yang Wang

You should include this kind of information in your commit message.

Please create version 2 that does so; you can include my Reviewed-by
tag on that, and then the netdev maintainers can decide when they
want to merge it.

This is a bug fix, so should be OK despite net-next being closed.
   https://netdev.bots.linux.dev/net-next.html

					-Alex
