Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796974042;
	b=GokMHyGfkN37A5LbGo5W6Mu6H0UgxI6Pwfu+jMToAbebWQFjkUtSA1yBqY5YZR/MA9Qf
	 8elXdqtIdLmgGKhczyfdil337QGZXW4+GasaFdKOGoj5+XYAunBvuIayD4PeJbE/Ul7GT
	 2gGemaSgnNlHklEdv+6JMrwSeV8x3olixCORKpv6mhK5awCYxx3Ps7MkG1bgqFq/bPycJ
	 csvnBVe6podsy5uRQ4ETvRH4Jkb4JPPBmxMIR+L0GZow/4VhFa6BmvulL46fG8B++aswJ
	 WW60/b1ldzRCHNV+SxEHksgvMhHer6zY1ukHkwf/clb3IMKytBCsxVv9OOliKCiU3kQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=ZzG2VJY9azR1IG7LnQKaflmxWfqW+RFrTSs3p1jFZ1w=;
	b=QnXHR1yI0QkZ4fNdH2ChdgHmgOwGVc+1QjHGJwcvTFq6kLAtPPfvqqB//Mvnc2cnXWxh
	 D47l4ZVqB2YOc5PdtGVusCuYxMMbagecgCSOrycJ9vKRpm8spbKLxSu1eJkfa8C0Vi95L
	 xVAKo4YXO8eK/lAqujtzgZLm7yWTrivkBL7o3TfeERvZmlsbBWRdx42Oo/kLk9g2ZjHm2
	 W4BDqKPX1qCqc8tkfJU4Ey+jGCjF2SAJMb3f4Xa9hpM/w44sTho9BhpFm+OA9QmE+dIw+
	 Onb+KpoM7ydAlAbdcr0kxGtgcfX5jC38tXsU4YAYZec6inzJCmDH4xp1Vl6zdg2POOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AV3hZKYs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.180
Received: from mail-oi1-f180.google.com (mail-oi1-f180.google.com [209.85.167.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CC95606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:27:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CC95606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AV3hZKYs
Received: by mail-oi1-f180.google.com with SMTP id 5614622812f47-4c5d8c7f326so301267b6e.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:27:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796974040; cv=none;
        d=google.com; s=arc-20260327;
        b=ootWYSyHl5mq3Q+xXGb3NlzqAiC6nGpEUPOgjVV8JtO5tHS/QVkIjQSWxETJ590B88
         qfwUrfsJvkBmh4MApsWvFgbT2f/s186j3GH5XJtKRmh2hTVpWgFq/ggngWynwHpM5idx
         bUHK4mUScw2FIOaH+pGQ6dGvrrzckgM3/rMVNBwrBVovw0sVGwV6ZoiBKYWEFg5wQ/lf
         Z6+RUIKFlpdYgyi3o46XDINnUgYOKfjT2hFyjjYvfnOk1VtOIHl6TnUJXrlKrMUoeQXl
         dHgrZE1jtQgeQzLCP5O2h2bGUvTmw1snQTq8lTeoYSb6Ugy252t+NmM78yYBJ0zDGnoL
         HODA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=ZzG2VJY9azR1IG7LnQKaflmxWfqW+RFrTSs3p1jFZ1w=;
        fh=TQY0PvjQKg6rGSNkHbzC5TWPyZpOj1TOk8EClr/WP0M=;
        b=dGlsEsUwsKaAgqXM522UGxBr+AMbDjHP+NpmPohnoGzkONvkC246OHuT+GmEeBYAAz
         VyxQRRCss+16DRtBuGtLSNiJi5Uz1lY7fcVLB97rZRNNofjqkbJ+Cajm4onSGxhFrIee
         6wKrDZ8RT4MXMyvAf5fM2K2+cpuRoi46r5Y9cCAwfB8A48etc6Up6AbTaDGpIr+m7/uq
         x7+m/bU0M6O6sZVVKuqfuDCcgC8xNiHNKSMQI+zF6kpjKBK37m3j4d+gThgqjTEysOIi
         08bwxelW8FOSKbK6kZYJ0X+R5f+jhi0EaKewccovZg4H77GcQqeRpc8d04XojUvnh2Vy
         gnqQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796974040; x=1797578840; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZzG2VJY9azR1IG7LnQKaflmxWfqW+RFrTSs3p1jFZ1w=;
        b=AV3hZKYs1tKs1gRC9CuYb3bp9TF3Suoqft7Ey2h6kNNFYwWYBJOQvtp0lUElU5NWGE
         ppwwKCq7pzLYn/T7xYnKr/fVvDkMAc53yq/ZJGXj2J10+mM4r3x5/XQAYAEMqJHaVQ8G
         WBseWptRG+BmvZTMDaoClpH9AarUYlYse+5Q4j9CCYbocIC6uwX3s0lOQP1PzF3db9xG
         L0DIcs7QmOqS5aisojbv5ioNbnfoDqxrny1md8tPCv4j9cp0qg7o62eVeG2ZSmstqSVM
         xfV2zqh/vMEWssuEagW8z9aIQcA0J6NL9Bkb9vrwEgP8eALB11/M6oCH5HQSNo/93kzK
         rzeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974040; x=1797578840;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZzG2VJY9azR1IG7LnQKaflmxWfqW+RFrTSs3p1jFZ1w=;
        b=qynNTf/7UE9CHfmc6BUwcK6YhSivrqeUbgrAyWguM0TJMBo5v7T3uCImZEcAmu6oRo
         6Ir1Z+N3LWPItd86yMroX/VikNPp3uXVU0q9Zzv3vhAhfC36OfyEaKWg0qOlsYPzM/TN
         e2S2NccvF2vIIgdv9scL/b1U2WR3qx1wDJbtQo/EZoSUum71WHdUkT2TInLpUaBWdvM+
         abA486iyE+M3+bfqP0cX8yMOtzm9AJfdhRf8Lj/DZKfZLJ3Wtia01Cr2LK1IkFBIn/cu
         fxo28RrWyzD9FAEJ5Hl+bo9cUC4gpweBD4IQixeuz8HG2ttNwIktMrVLgP7uZAe+BPjg
         3ADw==
X-Forwarded-Encrypted: i=1; AL+hErEbOr6jWuS7Z7+OXrFZ+uOSk8cjV4rIh1kC3ReDtfpK8PRmxRVUetxf6mUIiO8mPRhBYXSGsv9zS9g9FBw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+FeFadphpaVK5gi1nbeb+SQLpm5r5no1WUUHWmWdf+9q8gj+qT
	DasW4L4dGm9M+dD8ol/CTCxlAI4EIUbYw8ml96N5OaVAM0GV2EZv9aqZ6SGUvVMPSfqRTLOC4aq
	nlPnBUqlYwum1onb5Bt0PLWvL7j6vsA==
X-Gm-Gg: AZFdTZfBaiGViaC2nJkftVXPrTlJ2KYpptrsXFoEELG7+vaXeSEo8u619vJIU9d/1nL
	N+kG4aud3RrG0qkZGWJhFiWK+HWOFmow9VEBbK3KI3q/D7+cwwBt3ZhVS6D/KFX8AhQCSN43Wur
	91v/r/7n6VedrLadyNbxHO2YTdczxPJIQnCbIXGIMBw5w2qu8vqs3Ox5lhdrBR0liDLp+gjPTVN
	XF8bzwWCaijc9QAPV3PxNeC3Fhc5IbArH63T6itD6YKxprO7k+PpATClpotE/unA66j06innHd/
	piwtTPYgAmJDEgUby8jNCHZ+mWKPGRP0ZeptVCZl7flXDLa6KFUyzsswIO0Tb1mK2npOGLp+mo9
	eWVCyjaB1+c8ROgY4kIfq0+C/dz04Cm4UstWbuCUyWBNQCkRsxuQGV3DQ
X-Received: by 2002:a05:6808:6c93:b0:4b3:98f4:f057 with SMTP id
 5614622812f47-57fc5e85ea2mr2127499b6e.3.1796974040634; Thu, 10 Dec 2026
 23:27:20 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 10 Dec 2026 23:27:20 -0800
In-Reply-To: <5ef6a06e-cd2c-4190-b2a5-2413539d8b38@redhat.com>
References: <CADCevRbDr_WvspUkiwNUHOdumffa56w3iBuu8N0gKDDzfedytw@mail.gmail.com>
 <5ef6a06e-cd2c-4190-b2a5-2413539d8b38@redhat.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: yy d <dangyuyan0427@gmail.com>
Date: Thu, 10 Dec 2026 23:27:20 -0800
X-Gm-Features: Aa3M54qdy23P1R60yIFuEdC3yjS9t-cRAomt41gH-rQOIlswigg5eT-8mxuAT2Y
Message-ID: <CADCevRYpvwEk92nbVTE3=iLrDhceXGQ3n1Yj7TO6RSc1gfwRNQ@mail.gmail.com>
Subject: Re: [BUG] net: veth: null-ptr-deref / rtnl_lock deadlock in
 napi_disable() after failed veth_set_features()
To: Paolo Abeni <pabeni@redhat.com>, yy d <dangyuyan0427@gmail.com>, 
	Peter Zijlstra <peterz@infradead.org>, netdev@vger.kernel.org, aisec@cuc.edu.cn, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Paolo,

Thanks for the pointer to the syzbot report.

I have just sent the formal [PATCH net] to netdev with the Reported-by
and Closes tags referencing that syzbot thread.

Best regards,
Yuyan Dang
