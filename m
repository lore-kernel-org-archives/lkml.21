Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796815706;
	b=0SDwKUWOpeifTy9Wvh9U/ksk7RmjqgOVhsLayRjRNvFUi27rYxjV/HGxfAUVpkOwL8K4
	 afEEUfRwNx0ewp71cXwBRTgAdNp2MJ8BdUSOaIOznwXgJs/DXADSYZMo55J5SYLTG0XEU
	 Cf0auHOqPu/DSxWk4O0JKitv1Ki/jH94q/ZzdbMDanHM4sZ8azxI8ZPMn79xVXeNRN9+2
	 zAzJAETgpEu7FrKrmwUg5umqhCelMSWul71iZm+Aa7W554w4qUM1IyqXUMGGsOUtMDF13
	 Q2lukxNK35cZrP6uHSPdqJtB4khXGZHB8Df78t+mfj7JANl/iwaMCQe2mAti1ow9lgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815706;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+UnWJsWsqiW/yaBGsYNpA/rlJacWIMGrM9tvG4RnBow=;
	b=khFSnUYMIhVbxMEh8c+eRYXihddK9Ydm2Df1GE8uYFszypJGp2sKdT0Va31slFhRlnYh
	 xdL84AGhCGTLkdk3qCOxVtk8NQkvYkWgm//uEywbo0iRJ/17ZcTmGFxnquqwnCedIxtTY
	 5tmzDcXABmGRff/D903mlPGqA1AOqePg5Z0cKl7WAteCvmutxWedOH5X2RlGgeUAmsbis
	 168Wh1MVvINECjpppB+zEm5+pQoCquNV8ESmIjA3wPLsn8FpTiyIFdvKVY3y6oFjV4ceS
	 yQ+Bh9tsCzjGuSQ47xRGLFQhlOR2Afm8qeCYat2PlFWWCiJm0ufthTS27MnfZse9ONA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nagashi.ma;
	spf=pass smtp.mailfrom=nagashi.ma;
	dkim=pass header.d=nagashi.ma header.i=@nagashi.ma header.a=rsa-sha256 header.s=ggle-ngsma header.b=TkfTaKpg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89003606A330
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:28:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89003606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nagashi.ma
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nagashi.ma
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nagashi.ma header.i=@nagashi.ma header.a=rsa-sha256 header.s=ggle-ngsma header.b=TkfTaKpg
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c52748f6330so115600066b.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 03:28:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796815704; cv=none;
        d=google.com; s=arc-20260327;
        b=Q1JMZ6stJ1N71pqjCUuT2fHK7u6dlKYtYK7Oak2kqSq7I87ypl9jVwh/9Nm5cfFWyZ
         l4oTPhFzv0ljojoCtBCmd0DyAcenpPeObnQOPUEZXJtjr5HTWHMpnPoCGtyPOoIC1rXc
         LRiQtkuOE31NabWzjYcuF3caKdC3WU/x0mcrMGXVeIOxd0rCm8QhIw/I0deznDh1wta3
         k7tnV9KplCGCAM1logzqwTHIcvkh8FWeXOgSq5XsQaPg7oPLJQrLg6K851ouP9suY64Z
         GPKbBJYSU/xp/ZiiO9DYg4m/9AvOGMOvWU/k7HbgsjgeORqCGw3EV4scHD+71Drlqspw
         0yzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+UnWJsWsqiW/yaBGsYNpA/rlJacWIMGrM9tvG4RnBow=;
        fh=3sd8fsjlicpezSzvyQiq58/fB/YiWWTYVW6z8IOd7fo=;
        b=M0IWhOFJBZqp5WCgsNQIis0vSnkgHLwpdGXi8wKiUTxtTt5n3zKAHFHWUVEglVWvF+
         uGD2Aq3jAaR/TvE0Mj8i9k0jiISzG35k3llGaTRjLShl2oU9lOCf9g9XeLt8gD7/1ZEF
         GoI/HgAIUKPcDniBmiznfer2zVrB911rmQEElBFwaGTl1dWk6LrTvVvpOsAtE3INnTV1
         clbMiBJSylc15aRkvPTGjZjjLEnFUag7gNK3r1nOsSjuvVj7+NNMDipPhqwfumbzcq+/
         FrdhWHgoTJZDRjk9v2R1Fs4uSx5w0be5vaNNOMxJ2MW5iqikxUV13mJlCGFWlStQv3dA
         Ml+w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nagashi.ma; s=ggle-ngsma; t=1796815704; x=1797420504; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+UnWJsWsqiW/yaBGsYNpA/rlJacWIMGrM9tvG4RnBow=;
        b=TkfTaKpgC6Bym8R/oNL04TtGb5KMjoh5QfL1Ql7l16orivd7A2R/CLoShTIlEyZoud
         vgx7PwFQTpkMUolLkDUghPNiplNUemflq0BMZshxcW2cWEdjSXR0mZmXr9nSeIiQ2Qmb
         hBaLrvgL48Pyu5vUZhkl2/7PeC/7HSvW7nGbZ3EK7UPjhO23/3bTDidixzO7aV+5AX3y
         A6CENQ59lEVRisKABNZ3c2fzjUmUl8riLbZo/YHI4crxIGFDxqLzN/Gan8oknEWMx6Dr
         u3hvdLk1kDKFCeMdgf8TUPIuT6A8JCQNz+X1Tq1CImrQGokkRKWvulaQmJu4+5wIA7hm
         NPfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815704; x=1797420504;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+UnWJsWsqiW/yaBGsYNpA/rlJacWIMGrM9tvG4RnBow=;
        b=e53IBJRyZ/7p9XXXccDv7BVVvv+gzpv3ivigsSXHlvHaZgLDHbJC9Dki6lgRtN6Uk2
         Q0IfWPJ9y6zkKuUX81tLcKLYPUmrSdCyxWOGwMZzRVLlheD2AiKpvvwGzt4YTbVZVl6D
         3J38d3oVR0rKIY4dOiAoKblH85llo8W6U4vJhURlWhcKk/FSzRt7EKn0IQ10S6RS4ogm
         hlP7NRNWK/qqtt1w/qnL/2fffV5jPvGVCzj/V3PzUVJFzF0D9XsaHRWiLrNe4BGULJvM
         5iehE8Rn44Dep5ZK+QtBYS49etjy3GOYWcAXqg+3vwR9zBuzV7ib/h5ZdmTRpj4Cvs3P
         Il+g==
X-Forwarded-Encrypted: i=1; AL+hErHbiyRVSrAX0ySFzWJC7Z4A5w8acrcAatXbF+z5xQ3YD2pDC+nbVM6+AhAoJcEQDz6uNu+Q95dd6+veyWM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8aR6lgT3FGvaZeMpg1dKuilJeLh+1xZeAlvTnwn+DtZje9SdJZ
	fTjN1JZieiNxJR80P6reLn7tYYzAKInSdTNHxbHiD8gDrtfOhyJjGRZW5lj8zRVMVHdQfcCP1aX
	yZ9VpshZQBJGNsSn/i/ob7lCS2QCOjm0wYeOUwFfR
X-Gm-Gg: AZFdTZeUOptJ3SXe5mk/6GNIXVdtCD7nxqNOABxXZhb8atPA1XM/jqVllWu49R6N8l7
	mtLj327RCCFeMV70eIG/nCjhJ+YGSYD7j+ijhr85Fz0cAXQEQ1FvrWc6gw8YHUCNpeq5HjnVaRr
	9p5rPMqlBgnIarZeFPWYv1b7s94L8VJSianvZak9Iu57zy0UmI7Fz5RUsOxfExUwa1NDm0hRkCa
	3YJGAYJ9PlfYQMAjvgZyMcIBpW0MVH12/l+6EUFG9nG5XMGjhORldaTPd0/5A1kc+oVjuMB7oIx
	gtEuZnbWxfMQT9IGtGM7CXzyS5uSt3UWvTte+ksqIdqeQxxtiWwqfwUdr+8eSwVXBmN8fOqPnBX
	ELxoryJnmr+DwQWR9nSv3daDeiDPlVV5+uRVz3BrFwLDhAtVtFa+HRoflAZoirhNKzIbDWxVcIO
	LH0+yUoTSLABrsySR4Wqbvd5T7tdhIY9uErZvgdgyIsjS22gUdqgsQFA==
X-Received: by 2002:a17:907:9582:b0:c41:e0c0:e6b7 with SMTP id
 a640c23a62f3a-c55960995famr176851466b.12.1796815703935; Wed, 09 Dec 2026
 03:28:23 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261016-ath10k-series-v1-send-v1-0-c847697b3558@nagashi.ma>
 <20261016-ath10k-series-v1-send-v1-3-c847697b3558@nagashi.ma> <20261121202416.841461-1-mick@yoxcu.de>
In-Reply-To: <20261121202416.841461-1-mick@yoxcu.de>
From: "Nagashima, Shunsuke" <shunsuke@nagashi.ma>
Date: Wed, 9 Dec 2026 20:27:56 +0900
X-Gm-Features: Aa3M54pSchE9knQ9DTR6ARHPvbEY9k_5hT-vFxUpLl79YPctWHGMPBFn5ild1YQ
Message-ID: <CACB3TCK9uCuJ4vJgu19-c6fnH77EU4mq7OD8saqQ5MmHv8e4FA@mail.gmail.com>
Subject: Re: [PATCH ath-next 3/3] wifi: ath10k: bring down a station vdev that
 never came up
To: Michael Auer <mick@yoxcu.de>
Cc: Jeff Johnson <jjohnson@kernel.org>, Loic Poulain <loic.poulain@oss.qualcomm.com>, 
	linux-wireless@vger.kernel.org, ath10k@lists.infradead.org, 
	linux-kernel@vger.kernel.org, David Heidelberg <david@ixit.cz>, 
	Fabricio Akio <fabricioakio@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi Michael,

On Sat, Nov 21, 2026 at 9:24 PM Michael Auer wrote:
> Aborting a connect before association (Station.Disconnect right after
> Network.Connect in iwd) now logs "down (never up)" after the vdev
> stop. In the 20 minutes of suspend after it, the modem was in sleep
> 77 % of the time. Without a fix it never slept after such an abort
> (0 %, the phone drew 103 to 205 mA in suspend instead of about
> 20 mA).
>
> Tested-by: Michael Auer <mick@yoxcu.de> # OnePlus 6 (WCN3990)

Thank you for testing, and sorry for the late reply. I had only looked
at reconnect times, so the suspend numbers are new to me.

I will send v2 soon. It drops 1/3 (the PMF fix moves into
firmware-5.bin, as Loic suggested) and is rebased on current ath-next,
where ath10k_bss_disassoc() now resets TXBF before the down
(0517d60096ee, Orel Fichman). v2 keeps your Tested-by on both patches
(2/3 and 3/3, which become 1/2 and 2/2). Their code did not change;
the rebase only moved the context of 2/3 after the new TXBF reset.

> Normal disconnects still keep the modem awake on this phone until the
> next connect (0 % modem sleep in the same test). As your cover letter
> says, the series does not change them. I have a separate fix for that
> and can send it on top of your series.

Yes, please send it. v2 1/2 also changes ath10k_bss_disassoc() (no
down for a vdev that is not up), so please base your fix on v2.

I worked this out with Claude (AI), and AI helped me write the English.

Thanks,
Shunsuke Nagashima
