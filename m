Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796559552;
	b=H2dydsNlTqHlFeto4ocTt1TXnViIKbSyqc4pQCtkY1/4XIwLFi9VZx8cMEn6bUWV6BS7
	 xGjkpIOQ9lD2PD1xJH8KtuGrg4iKLa4nh9KXPGvvF3q6yA0j6y/lXcpRGeSCp1t0Kw7Eq
	 ojjg2FTEvOfpooa6vtHw74t25NLyyoTHSwcGg+MgdICKJyFx+MckABeRHTgRVa24ZP7ls
	 XyXoWjmu0Z8Fr6THcF7caKKOLj8h67XDKKfYu6j6j/Di1/HYxAcw+U+Uc5K1sGdmnyjbh
	 c2Y1ilrJ1tbyrJQSuZYNMkOH5g4RNgkAbaiwjjMDoCNMvmLf+opmuNdQbX0QoGDu1aw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796559552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=YTrM0mLsFBQMknQjlj8leHHNhNW+gCS8sp3AE3hSZMU=;
	b=S9oTC+GpsdgU+WrvLjlE6pABxOPGPdr66JmTtbPjLfupVvhzkNObtpA4XamuzKYF1otz
	 MZ1ba2swRzUIFYL5e3BNK5hgJlaoHp3vP1S5B2OIYg0gAiVIjztYwYBBGYyGCkM3KN40p
	 uMQDSlXDQEKSrEau+bn3B0SvTeaml4drMTNeq+vnJIhg9uyCu6OIfzD+UhxAdZd7VLE6N
	 m962i4MQsfufwvv501GWgiZ95f9ZjvtaCNsv/RV/jURMo9OkinPZQcp8mqspEE9MuvZxc
	 0o9hdHRAeBGt5thMtE4L9w0AhblMt53pXftPWqfT9moCgCj4GAR/QIYhRYE3rGOxylw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QBEQSskc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E782F606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 12:19:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E782F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QBEQSskc
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-67db5e13b0cso2424865d50.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 04:19:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796559551; cv=none;
        d=google.com; s=arc-20260327;
        b=MwUiLumTUIJ91H227A4pZLAQc0yjldX8k2tqXuvgNiaiA1QaWJG9QHB9qdCXGkTyvs
         B/R3C2ZonSrI4wykdjGxeI7dwzQleutd4t9YrfrjahGNFRJzu2WRZLhQVyxBE9Ob0M3Q
         ZbjjM4HTT6Zx8Ql7WrheFRsi5HJgLYipb4Bsz4cjpYpiHPwYv0yR2h3J/yODROo6Z2ag
         f/kdWuxc5VBwKl4AIdBsD++Ik6Uy8ILB52TrSZ9XuHV5MaZfH4bSr7JfIur2GOZJ9Q7o
         NNhTQXJc8TdMv5+xDKCiJGVVY5aXWHn1FbsSxu7OELwp65KYo4lAQeEyOYIyVTGRuoOm
         8P9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=YTrM0mLsFBQMknQjlj8leHHNhNW+gCS8sp3AE3hSZMU=;
        fh=tCCiByuNZx0xUF9xYZUviBfl0hueGKkyx89+DeKkyF8=;
        b=gzYEPEfF440DJv4R0AEU2ImSp2NIR2hHQQxY/a7BzpqjYkDdfxa0LYXfPPa0E2nsh7
         PjUb+KABeqg5IemKqWT+BDVq9tfb/cjR0UDKRS7XjlbD98kME9PG9nuOqKFbHveL7JuJ
         eFxuZ6nvZtxfGosJ8CplJN5ORIdKAndl56YhtJJMNbRW14yAljSPTWnq0C8G8uSp6D5z
         ONOUqoxmJvn7YXjgNtFKyMtPgRYksdIGt4xOwrcxbK9TMYKGOG4CRjnmKtOEXCCdadSS
         ccHT3OnvsGvoqcOmQGTTjEjw1N7YCjD+wP0Jy1Y22/KoTOXxssPeokduecElpeDbvZAb
         aqaQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796559551; x=1797164351; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YTrM0mLsFBQMknQjlj8leHHNhNW+gCS8sp3AE3hSZMU=;
        b=QBEQSskc+PuNk5wHs+pYj9TfdLCFqd3GBig7PNg7y4LwKWJmnZxN6xRVHKzAhNP/2T
         5j+ByITxbxViznW5rJMLzWtrE5A15udivnXOxX26fLoZc/BTY6U23FKJcMM/uOHWsDcX
         RdLlYdqXAus1PaM3bQh6z+9TV7A4DqnBL4qZRzKMbd4HeAoE5SCUJ+luTcRfNo61z9k1
         j1JxC0ixAzUimCoZsTkYdEkEzVsBpLmX2gUm6cvH+rdkrFRyb8iC+AobV5r7p1gam6/f
         Jlwo/hrFPfXvVhpKh+s/ZKzEFRVJgDwFYgjAIRF6zA08jcAp48ozUsob7eYXh2BaGpFF
         hqBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796559551; x=1797164351;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YTrM0mLsFBQMknQjlj8leHHNhNW+gCS8sp3AE3hSZMU=;
        b=eJuJb4D/AP/zqPidgvAt7kwR2KOaUREeM2XTuB1RFzsKu0rNDeJqh54xPZtTNrJtzI
         HOO2PRYcbtEentwtdhoZxeBoGtKAXGgpZbwFtl5R/J4JKMRcSTStnwjQ+gWYPV0dipJv
         +4XbDzwgqJDvHYcv7BDLd4eDfl5nFYcK+Y0S/CfLTFyR2T+06opum2tE71k2WUWY8IdR
         bUgq4adZN3fB5Q4HVfNDRMz4e3NQUgS4SG+N8BUbfUa8FQ2QjHX9c0rL3gvESnDYbYQK
         0jA7ZGvFoPdW8GrlEpSy6NvUOejR/4o0xnzvZ8+KIqHLB4iZeUPSzAAa/uE0YYiPIUKf
         4Odg==
X-Forwarded-Encrypted: i=1; AL+hErHjXzGsDXUXFz7HFRCcQe8XX3q5hAKfGQH07S5IK6OB8nmUUQkg2ZXk8X5xrbIhUD2q8g5j8HX8tWOB7WI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuusEukOdOrquuT5l3XX1Hw2vXspId+EZU9Af1s8O5eDEyqvNw
	vpM6bfRHNsbtbRPcedNeF4AxpfmhoxulxHP7EnjOxGBgkWcS0xkUJiGLf8/JfcL5ZV/VvWgz70O
	OW6rAgHkY7iaqU34s7lgLSAiA+uvoYNxUWA==
X-Gm-Gg: AZFdTZcXFgFPKZvBoC+DZrXw6/rSNUbidquSXcPz8OSvi3EKZypP9ROa9Cz//4BH0mP
	DsE5a2LpMUKhlZrcQ/znPLQxNbTaSy/KWjXX42xdSg3l477fLPNWqbPgvQ+Jt+xyXSqP+40+IPD
	QmnKWQLAi66k0XMjyIshfovwVj1Ogjl184AFH1lVwkXIca2GUBH+6VTkTRHCcAF2OdM3uL25ZtK
	f8nTALhroO8C6gs42VKtx5PrytMe97U6WzA0FcfQF7WVAOb0iON6+vDDOoNCVjjN6Bs+qURICml
	b5tQgfTzFZlB1XHaATQESumwkNRqQZcN4GjFn7ZZzRBCznk7KHMdTOn16848Xus25ksTRqfp6Ku
	KZmnfDbZ47y6jVmdgqjsunpCdHR+CdsnKcmty
X-Received: by 2002:a05:690e:484e:b0:67b:fc8a:51b4 with SMTP id
 956f58d0204a3-67f7245fba1mr1829793d50.81.1796559551103; Sun, 06 Dec 2026
 04:19:11 -0800 (PST)
Received: from 16659893159 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 6 Dec 2026 04:19:10 -0800
From: Steve Meek <stevemeek82@gmail.com>
In-Reply-To: <20261205232510.MxJpT%mhudan21@gmail.com>
References: <20261013-rm500q-db-burst-v1-1-bb850d54e2c4@gmail.com> <20261205232510.MxJpT%mhudan21@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 6 Dec 2026 04:19:10 -0800
X-Gm-Features: Aa3M54oQ4g7rLfd56bPunlkiwXQ9nb6OgNkOYLy5Pk-qwJhrcErcz3_PqzMqq5I
Message-ID: <CAPzME4Y5KbFzJa4283VUTUHfykc1EgcUSVU4zA2G-WKfERxu3Q@mail.gmail.com>
Subject: Re: [PATCH] bus: mhi: host: pci_generic: Disable doorbell burst mode
 for Quectel RM500Q-AE
To: Muhammad Huda Nugroho <mhudan21@gmail.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>, manivannan.sadhasivam@oss.qualcomm.com, 
	jeff.hugo@oss.qualcomm.com, mhi@lists.linux.dev, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Muhammad,

If you're up for running it, the test that proved it on the D50 was
ringing the doorbell by hand at the stall, without resetting anything.
If the downlink comes straight back, the device missed or ignored a
doorbell. If it doesn't, the device has stopped on its own side, which
would fit what your debugfs showed.

What I did, on a 128-entry ring build so it actually stalls:

1. Read CHDBOFF from BAR0 + 0x18. On the RM500Q-AE it was 0x300, so
   channel 101's doorbell is CHDBOFF + 8 * 101 = 0x628.
2. At the stall, take the channel 101 context wp from
   /sys/kernel/debug/mhi/<dev>/channels (the bus address, not the local
   pointer).
3. Write 0 to the high word (doorbell + 4) first, then the wp to the
   doorbell. I used a small mmio tool on resource0 of the modem's PCI
   device.

On the D50 the downlink came back immediately every time.

If that doesn't bring yours back, it might be worth doing the same for
the downlink event ring: ERDBOFF from BAR0 + 0x20, the ring's doorbell
at ERDBOFF + 8 * ring number, written with the event ring wp from the
events file. If that's what brings it back, the device had run out of
room to post completions rather than missing a channel doorbell.

And the 128-entry ring with burst mode off would still be good to run.
If that never stalls either, it points to modem_qcom_v1 wanting the
same change.

Thanks,
Steve
