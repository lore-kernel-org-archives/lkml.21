Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798102264;
	b=4As9TdEgYiUY3aqElH9+EYLb3rSHJeBoCf1mNB2ZT27crLp/kn8NB9jJJwsDaKQI+Fl0
	 VzGL5E5jBqQgKFvQSXWCluH7QvQnO+9EDt6nCwCkIUleRfsph8XZGpNWcSYeTH8iTMfuY
	 pjtO0Z/Dif9IZKbaf4Om5CoxUrnQRdbQfTfre/uzWKzicpjw5pVVRhVji4W5bUL0h97QI
	 6UooNJAoTBiXTjmfx4h31Cr7xFAXbNg6PZQutIWNZF8MvE7n9QiGAbUUOxjy45C9TiKqh
	 N0GKB5c4fwH41NfzyxmBg4LL428K4nrFB0iFuZnKHmcUe5R8z2L1VXvsWhbS+Uyb6Wg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798102264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=/WZaemQ5Nd/ZaiYkRZCGBpYl1s9vs2NZhYYJ8kDPrfE=;
	b=dNco0JomhAvZ3rfnS4aARBwM7NT3kmAyH48XcMhbJ2wf4gyOHvO/uEFtU6lnkKMzL0g7
	 jlTgCsWo9cd9KoDxzQMjVitR2HLfNKnTlMUP3CUJSNC/LxqbeNKn6IvbVuiYCQgH6ObnP
	 kzgwYh7W/X/WgJiwRJfiARL4l/kIJEBEGDh9eIAwunNeP/YpbNBsvVO4T6bvYnTHR1SLQ
	 FJ4OW9d33HsFeIAQU/trYQwPmRsuaV//lmO3ZcH8CNj+Xrm7n0scKVHzB4MrHHIuPGAW4
	 dbAwUZASNBobDMVlVohWVVeRjvZMNMBxl0bzjrccHCThWMQE4ffmXMHu5JAin7RhtGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R1e6T1CS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.75
Received: from mail-oa2-f11.google.com (mail-oa2-f11.google.com [74.125.231.75])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F5E1606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 08:51:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F5E1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R1e6T1CS
Received: by mail-oa2-f11.google.com with SMTP id 586e51a60fabf-4511f6a63edso434883fac.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 00:51:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798102263; cv=none;
        d=google.com; s=arc-20260327;
        b=pK3FsMN5kVfBVpcMOCzi/vrrG0L7zvq8L2sqJEAEKKQ93fOkIvSNDTRKLx9iFgDbN5
         iItkK86jsHW9YH4fpWSWLDrNAySn7cAFIt5JOag3tDK9d7VvrMivbMEU3VOmq8Jq6530
         KTH81TpvXm6FziRgkFwEmUZwSQJSNSNfAtGYuz7zz7pLF7Ex1REsd8YobRTNKESvKRCO
         glHC3qh53E+g8WnhpajyBcmEJls2euljxHozXqIXpwfEL3rk7KT3WwT6EgAWi6GjkeGG
         yZp2dJSWcHleKL4KmmrYYy2Y5xkdp73fbZoOSZoCZP+8hnh0mUtYotzedKyFslMZtWlO
         4LWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=/WZaemQ5Nd/ZaiYkRZCGBpYl1s9vs2NZhYYJ8kDPrfE=;
        fh=Apc3Dkpwj987Pj5DKHlu+ugmX+mmfWBUQpYq4mue9oc=;
        b=cZl66nIOrzwq9g9tl3PHW1hxiCMYG191qgSHHfLqowH1t+wH6whd3QvEDzTxb/ybKu
         a9S7mFfuistzAqCZbmwCzLqgwnxjoDohFNXp2qZ2DNGv2TKDOkPEiZiEY7E3zYqcP4WY
         UumF6cwcSnTHVs1ZL1FaY+qQj++Tekp/Ww7I3j/lwEnFJnpuD0Zf+dH+2KAjDi91F1Ek
         O1/zlH9yC9WGdbfc8xqw73eiRyTbr6VOGzjmuvUyo+7z+qDvDfu1hz2yfsq992/AWopQ
         3GSrNhtDdv1syV4lW47JYxoY4N8Kp2oN3JMRuXiYhFugPo3aTUa1nsIOfWQsQ2kXGMag
         qQtA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798102263; x=1798707063; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/WZaemQ5Nd/ZaiYkRZCGBpYl1s9vs2NZhYYJ8kDPrfE=;
        b=R1e6T1CS4jce9Xs/gH2vq+rX3OIsEduUe8imrFE2uQloDAubUkxVvCJ7dWQ774hWlQ
         sdWs/s5keMjBScqjnRolbaPCcj+onCVZZaqnJTWpT4mir1SFZ+dZcTySNAeQnyAhabXf
         8IFwvpkU92Z/BmSPWMoJOf//7loE6Tr9JCi1extSpn6B7KMtAwfBPgq7iEwetxFcC7Ks
         Mida3/fcWo/54e4z0oaWpl+1OLdAG53NNMYcM1O7T7n6YU27RIj4waPegZ8dpzrcJ2nD
         YctTdJlgiiL9CcyLu/rxVP1dAzgBlfgQZcY7XTB2qh0grSOrMe1PurSQ8Fdujg5GRyta
         nJJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798102263; x=1798707063;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/WZaemQ5Nd/ZaiYkRZCGBpYl1s9vs2NZhYYJ8kDPrfE=;
        b=HZIou+w9NWjbGJ92hhlH84lO7xwgVVCS/LkIEHAksd2liGIT2esJGN/WnnyMSUDu4a
         yUYoYA6cUBtaS3tNhqPfQA71j4tLL2uD4STyv4TveSg5dEvwp8MjtAUXXMC687aKpkeV
         dwB6LCAniVdR3ulSnTK7PVV6+jZy2a6eT547S9CARWXjXSb9dfSMgJO/+tHYFR03/+iU
         kNKI9ImIcP0zym5kPcos09N3pLk6T/KnV5Ek82rf6BLN5pFMTs4bEn4H0VeiSyB3sDBt
         tT0AvIZ4wJzhDZUH9fLYs77Axej1v/Bh3u7pjXznZ7Nx26SwoKUhcls+Zi80W0QvkIHu
         hftA==
X-Forwarded-Encrypted: i=1; AL+hErGNJZ7JNDg2jGeUxgqvG0s+Y6fW2o/H5FQByn9bSAyof/Pg2HyfgllhKnikNef0AKeX8RdI02aBCLDWjJw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFf07VO7QrAKYwOnqqnJLFPPGydaH3cWGroM58EQkdzq/k1A0Ok
	Go9DTPREwwzM+KR11XFZBjqIZ7w2nE685ck6wkC4qlGtDevqWZ6EmcPxO9+GE9IfcJ7IjPOLq61
	vQFUx7FdykYAuZmAWQnA3TcXvL5LI224=
X-Gm-Gg: AZFdTZfCfZv+ENF82c7CTpqR/RKhO744pGc5hZWAGEhihQed/lX21XA2Y+x6I/uJ9Ob
	vntTMwqQ2FTdwQkEvACWCk1CObORuPcU9RVh/AsL2ya/meM+fNAWxIhmTuUyDMZcHkkCtSN+ihw
	K2G+rduyrdPZw87b3RJt770E84m27+2HERg8Iqz977dJS6MJNpsE37q3mAjmvrzihXweiMf+llT
	GNSqYgYtI176f2OHftRdMmliuzQXdLmyI3IxjqUwO+7Ho5TcUqCY9aSu1HZeCrdsp9fIlQgCEoU
	tXsCJ97hkDxf8jV+JbXOEifZ4qjKV8DvTv2YBKD8A6F96ehAFgpGPQ8jdOokBrEqbnmubC1BYKE
	Erj1vJyLNlXDaPYZxsjNnGAIJU1ZQx+XfjQNw4LijPQvqbQTk8mRjEOiFBcj8s7j8xy4aO6Fdfa
	wf6bJk0WPoN4it4tdf6zc2xImfGb5nVGYn4/v21uewVMj42Sn2FVtBnEstw3dOFVZWrLcOqdv5M
	M2c4yMPf/VJDZj0ShIWLnywTTDYi9Zl37338g==
X-Received: by 2002:a05:6808:5389:b0:4ce:a4fc:a848 with SMTP id
 5614622812f47-5899b58f129mr7140436b6e.6.1798102263131; Thu, 24 Dec 2026
 00:51:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218103344.46366-1-dennylin0707@gmail.com> <179759561187.979496.369644725618673963.b4-review@b4>
In-Reply-To: <179759561187.979496.369644725618673963.b4-review@b4>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Thu, 24 Dec 2026 00:50:52 -0800
X-Gm-Features: Aa3M54qLwJO_MfYUdU7WqMYBZnFXQcFJlayiQ5Ixotby3R4Vx2T_N5cmTUQiPt4
Message-ID: <CAGEkeHdi8U1Bz0t5+U1To677EK5vdg1WTOF=5M6T7KSgOUKK+w@mail.gmail.com>
Subject: Re: [PATCH v2] fcntl: store the thread group's pid as the file owner
To: Pavel Tikhomirov <ptikhomirov@virtuozzo.com>
Cc: Christian Brauner <brauner@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>, 
	Alexander Mikhalitsyn <alex@amutable.com>, Jan Kara <jack@suse.cz>, Alexander Aring <alex.aring@gmail.com>, 
	Amir Goldstein <amir73il@gmail.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Jiri Slaby <jirislaby@kernel.org>, Willem de Bruijn <willemdebruijn.kernel@gmail.com>, 
	Jason Wang <jasowangio@gmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, linux-fsdevel@vger.kernel.org, 
	linux-serial@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 18, 2026 at 4:07 AM Pavel Tikhomirov
<ptikhomirov@virtuozzo.com> wrote:
> Should we have a selftest for it?

Yes. I'll send one as a separate patch.

> This has worked since F_SETOWN_EX was added, so failing now can break
> existing users, and the patch is marked for stable. Can we also accept
> thread id here and look up its thread group through f_owner_tgid(), the
> same as in F_SETOWN?

Yes, done in v3.

Thanks,
Hungyu
