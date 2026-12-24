Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798072789;
	b=fB4MwOUGQEIW0u3YKKkbwcxpPPQMREHAdmn3yo0nNexPtcxea5DTkzZPZH83odtZC58O
	 oG+qmbbjjrELXq0RQox8522xNETX1C3zRwfhsHRwrSqXjnlwjZcSMEfNHNrdyTRMbETfq
	 lLagGLpK5bLAs1LjDdRssSHJ5ALBKC9QRZ4z7A/ZoWs+nkAlGf39hs2bdzHbEtAxUBetv
	 rGKy4w6nhodOnyRbahr4oeCae51gRox1xf9hvYhD3PanFTaE7VgSLN/svJWdcX3iFH8gm
	 ByzNdfsaNkWwS3MDGkwOuwLRrvk/9xNEP0aRvc/3ixIvHz89nyIuwR8k0JmfqcpgNlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798072789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=NCADG6YNKX/CePlkfIxkEELg/ZgQL/r1YCNxBE7KU5I=;
	b=xZbt7tqa4z/BxU1MF6npQGHKLI5I7CYhodebg91Y5ul0pfprRhhOBBKo7A1loh+c9RcP
	 CFPdKDH9kz5lrAMwIqG/j1/ClhcHX52MRIY6uQFUQ8gnhb8Ia4hPlE7De2rmxdI0T4Qt5
	 cEy8RPJh1JpG2qXtvz4g96pY2dmZbp9QFEUSNCzLsPuxcMh5+sGHRgigFnm3ueRls5azJ
	 AMS/yB/IPB2IG/roIt4i8DvpFCaiiP5HY/1nQWH3oLFJzY7QejnIVfn0XjYgRxDP+S89e
	 vYw3IqxbmkpKrjb8Xj3V+9i2ZyW007L7+ouoCGnAb4eIuqgW+k8pP34Lxtrt0i+pabw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="eI/fEw+u";
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16E46606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 00:39:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16E46606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=eI/fEw+u
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-386bd881d39so1979467eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 16:39:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798072787; x=1798677587; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NCADG6YNKX/CePlkfIxkEELg/ZgQL/r1YCNxBE7KU5I=;
        b=eI/fEw+uSxUkoCoofTNHf0OV9Ya4d5hdmuW5OEC/2DmWXyw1thCmdozCzhCFgXawOG
         5+v55C5JmrRuiecCwBS/5G8a+Vyo0a3QEoovjPj2yYSWsCCAphUnSo/RZLluBKugekM0
         eg4PHTIMGQ78lqaLF7mLMj3M9FWYSV8q+25EStf/iIlFforprNr79PbzISxi5XfPfdEf
         ijEbTfncj2ODY6pzfnAmj1szR2VgZCpxnRlPAzUitBae1Vmi9WEwTMmiTOzCyMYWynST
         EOwT4s9QTaTycuZk6kyQfKCY45rMT2z5rNrZhnh+ZhJWHQNRN2t90ck4astlQTZAGUNk
         EbEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798072787; x=1798677587;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NCADG6YNKX/CePlkfIxkEELg/ZgQL/r1YCNxBE7KU5I=;
        b=Siawc30Xa1pRQHe7GfAclREAfDHZvtRK20tKl4mYt9YOSd/+2ZBcoUBvMkDYCciwyR
         ZwMcF81jm6UiShcx1hhQKRaaqZn4rljB68fBOBReU5xKZaAVhVl2zk23c84vvFYiWDOO
         4wttuiF8DMJGof4vF70mjDRV3INzHgM4VXEvI+B1YZaxFLskxUVupAF4hTxeqPZz9EpH
         JG20lyQhe8CQEgyDffoF7a3NvO5DoYFs+RGlVgcOJe0hlXzBq7FYuTwMYF7M1hff/ALJ
         FTjiScPodq29CGqdQFMmw5z/ec4gBscCDrUrgBSy6XZuPI/AY3qN+7cGxXoPoYVAhY7U
         VGgA==
X-Forwarded-Encrypted: i=1; AL+hErFkkzeAmtTtV/He99GQpr9y1sGAM2oIOaA4ykNNOuxjvDGbs8hSu8y3On3AvKIkCHWUQSShK+RNN7oyheo=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5OHZfVCSGE083p5kUJWOCNFxfc4DVaRMH/sf4GMeaG55Qcp4J
	H+vzB4T+PukPhvQKlIFvg7aDnaV+IjqZ2iyxH/oitMKyyGPckF3cC9GJhTRyLbrpLbPqnKHms6p
	HXUd8wWM=
X-Gm-Gg: AZFdTZdh8XPH5TfraD9kd21f/ABjBlqeV/6LuSl4EbYYtkNgZre2+Z9VNUJOJdG4SYf
	6gAC3yrZFgfJqGeZRWdPkLD9p8QuU2aLloiPnVWvbWOC8mDiLFxwSzrRHeWU7NyN8kTWHFf2l0i
	R1OlnSVVj+x0rfqY5i1j1/2bZuYs6YEqgMAIucZ70Qo47kKKRmwwUM5vq1qKX13fMGXjXvfsgeu
	Cb+JDeo3YAKq6mtNoV5H0F5IXy1NSqNbFoixyKAeahGa07SjvxBBHYg791vejFlPGqi4B+oRF4B
	TEenGTjT5ApRizfN+fqo/wfkkJJMf3zC808zAyk6hu+KfQdTVO9uvyhCW0IMefYnRAFMklsf4Dh
	daDiWR5O51+ajVJHafWxVu1TEiIx+dRFrgoQPwGFUM+Gr5uKLVsBEpvDqGR0cwLaL4e61bP4L+i
	5NzcsigUyy3PL9p25/fgkpizRjPWMO46alW2k+RgsdTE7st7d514DY/DHU/bNiYTojKeo61/oMK
	z4xTN3dJaOvtCx8WD46YosPDdax8HnKm0YTPzw1C50o8ofPV4bKRV+c2eps3+aewqiQ+RBHRK6M
	bHRxidnUr61HPwAP/G70js9/yi/l0+3LN98+0Ah5JuQXcBH8iZpo0lWw+IWJekMuyxp/StBobCK
	MFxAV8o+GGTIy68gbQ/A+b820+LoiyEmbptJtR8r+Kwdj05njQy+/CiqLEQdVS7go/Qe1veJv
X-Received: by 2002:a05:7301:4181:b0:38a:3d57:ad5 with SMTP id 5a478bee46e88-38b2785b111mr10933392eec.11.1798072787064;
        Wed, 23 Dec 2026 16:39:47 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a338226sm46332278eec.14.2026.12.23.16.39.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 16:39:46 -0800 (PST)
Message-ID: <61006c59-4012-4272-a71e-be64d401c3d5@kernel.dk>
Date: Wed, 23 Dec 2026 17:39:45 -0700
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
Subject: Re: [syzbot] [io-uring?] WARNING in io_sq_thread_stop (2)
To: syzbot <syzbot+d8744aae9bc6488aa7a9@syzkaller.appspotmail.com>,
 io-uring@vger.kernel.org, linux-kernel@vger.kernel.org,
 syzkaller-bugs@googlegroups.com
References: <6b2c5a4e.730ae3bf.1c51ce.0036.GAE@google.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <6b2c5a4e.730ae3bf.1c51ce.0036.GAE@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/23/26 4:33 PM, syzbot wrote:
> Hello,
> 
> syzbot found the following issue on:

This is ancient.

#syz fix: io_uring/sqpoll: don't set IO_SQ_THREAD_SHOULD_STOP on thread exit

-- 
Jens Axboe

