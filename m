Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.149.158.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798711773;
	b=5j1ITBD7Ty8+LAGFQen2AkPlPh9203yA7zykEOzhBgUsxRwY9FDBoeB7mFc24YQ/8bHc
	 PUVdsOxQCjubin/l2LqdV3+4SbIhulHTBk8lPM7C/h3BCeDO+BRnQ7wi33S0GR4O3lHst
	 uZl6CR+rOt04/ktTRznxvFuvVJk9obzRBhW5Ws+iHxYpn1ZO325ncQpxI/0NWXyEat3lO
	 ZdKDVdYGVfiR8n3KS+yd5cttmDBiZQVka7ga82fGT2UZbzMJsh6A1r3NN6JXvLLKnRw+m
	 4DCsK9KsH0Ass0T0L53+AAOHLPAu9bSAdhPo/7XisXcs29RwlGkFC7NwdgLZUoe0DXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798711773;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=V0oMmF9a0qq2UtOrGWaTZKtyeMRsBHEVEVdyofwPa+U=;
	b=w0zvXdNvZvYZQArxZXyusZH6N0xk4ieci5f4LT9lc3QbQkF1iVRXKxU6idLUkJJ1KTvw
	 47YfRnecUeAVZy2M60U21N1iS+DzkaV/ALWohQ4DdMwQ1UiB4hY0aMyDmp8dbzMgYSgvm
	 dU2RERPmaeftKmCARiUYJlXx7uKzBX4gaiJsoCC+OWLK19VTlnf3vsibMbmp2/Sr4IXHc
	 LsHoqGh3UaUqCU6Fwm2d4xQ1Dh2dYHsTZS+GcnzHG3IYHAKhhHX1BAIyBbGTpf/wBzOZN
	 XdS3mhWQnlNW3COpf7BylFIofuV0ZXt6YWM1h1NoaOBgzuF/hDz+Y6Cg95E/ndG9VmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=enneenne.com;
	spf=pass smtp.mailfrom=enneenne.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=KIgohVAB;
	arc=none smtp.remote-ip=62.149.158.117
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23C73606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 10:09:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23C73606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=enneenne.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=enneenne.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=KIgohVAB
Received: from [192.168.0.186] ([101.57.122.26])
	by Aruba SMTP with ESMTPSA
	id jD69xn3GCW4WdjD69xEUZ2; Thu, 31 Dec 2026 11:09:30 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
	t=1798711770; bh=zGtzaE55HBSTQywWuC2ZfP8jEdhMj9FrtOhQbKHX8kU=;
	h=Date:MIME-Version:Subject:To:From:Content-Type;
	b=KIgohVABhbHXJ4MT2MZhHTql2QhSc+UZ07+4U3bUeoajKuoo5kYuNHEpS9yXz+gaL
	 5H39NQOIjsQ52DNxoxwq5YIFaP38n59BMbZdhK7H+aOnasasO+tdDjvUjLm8N3Ql8R
	 VmM0HRakZXfDB9k9UUEf7UT3jdUJzu4wbSRdJTCCctA8oxQHOpPnhPB2Xw2I3fuFqu
	 otkqyJSlcGbye5LI6vhzxGl9beP5BK+ef6lwYnJW28M4JWzAIAEd6/MmJntrGX/vQw
	 d3xkYYuv9HNY8ywFdwz8h6LGuRRh9x3BMqOd/joyutnml/xTi7tA/DmL5it2wXaK9s
	 TYK41csSZt/4g==
Message-ID: <73917cd7-e76b-409a-8ec1-231f197b026d@enneenne.com>
Date: Thu, 31 Dec 2026 11:09:29 +0100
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
Subject: Re: [PATCH] pps: generators: tio: release tio->lock before
 hrtimer_cancel()
Content-Language: en-US
To: Keqin Zhang <2024302183046@whu.edu.cn>
Cc: linux-kernel@vger.kernel.org
References: <179788097201.243262.6654558425509082176@whu.edu.cn>
From: Rodolfo Giometti <giometti@enneenne.com>
In-Reply-To: <179788097201.243262.6654558425509082176@whu.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CMAE-Envelope: MS4xfBSMbk20GX9hA/B9BNjWFKJw6cxQyAYRleCt4BzQW7XoCfVTVYeOyMXKeylyOct5ji9EbuBPwSih674Sb4ehdGCfpDTEO7aFgMyEySnKgMKf9tVx4FmX
 ViG3QPC8A0XuZUKCzcsNi/l2zVuKgLRyefbJCJZoeYD2LRe55vHH4dB3z4fbhJhxXBy8ppgliimiTrsllxgvAa+d0TyyXZy/sUU2m7IQQi/t6W6YHk7sMxTg
 5Ygm/vh9WQHVFRt5L7g23g==

On 21/12/2026 20:22, Keqin Zhang wrote:
> pps_tio_gen_enable() acquires tio->lock via guard(spinlock_irqsave) and,
> when disabling the generator, calls hrtimer_cancel(&tio->timer) while
> holding tio->lock.  Meanwhile, hrtimer_callback() acquires tio->lock via
> guard(spinlock).  If the hrtimer callback is executing concurrently when
> pps_tio_gen_enable() cancels it, both paths deadlock on tio->lock.

I'm very sorry, I missed this message! However, thanks for the patch!
Intel is already fixing the same deadlock in this series:

https://lore.kernel.org/all/20261231153637.3736847-1-khai.wen.tan@linux.intel.com/

Can you take a look at patch 5/7 and tell us if it works for you?

Ciao,

Rodolfo

-- 
GNU/Linux Solutions                  e-mail: giometti@enneenne.com
Linux Device Driver                          giometti@linux.it
Embedded Systems                     phone:  +39 349 2432127
UNIX programming
