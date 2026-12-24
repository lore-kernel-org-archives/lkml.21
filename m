Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798076115;
	b=Y/Ckh2faK48TCTyiiMwivInnxPE6RBQdrTwWbzqLQnfzWob0TezZezXKCTa7Bs9wbea/
	 L/96rxBwYVtfnIHwFkhm2Gx4Do46egEHlksVMuogiIfL+/1aznFFOibdpFP/90mtpp9z5
	 /Xh3W7kl0QybnxGsPhUcFtK46eOflLRUE1Ty9Cb6HjyXpWaqCzMkbZ3vMiy44vdKL/Z+K
	 zLHp36PqskOVfbCQfpXxyx5XzdutLI85u+EKWd1Nh5F3ywC/6kakDNdfrjFyHImlJx0di
	 iQ1TTQCCCaybRN4XFooYJ7P4zQ1S34thwKFmaDv1NXQCwR+ua9nns4t3vmi51JVREyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798076115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=adPdpJ9f3fE6BSRaIqTGgivEyEb47xo1lGDmCJAkIqE=;
	b=FOVzki6aRrUlI/uqf4ijh9rUPWQut80XvAFQQ21miK0oXSftz0T6vkgxmdiYl5UWQFUB
	 B5hy1An27QR60+xc5fl+E8gz/SIZoldjfc3wwdKtTsXLBCb1oPZOcr7pKVKu/+OtbkaAa
	 GgB3JQa7mosAf7Gz78+Dps24JgS7YD7nIN49tFxdNxxNPnVicSnundm1o0MXCFc+bqcvc
	 YcR46NTfKchOXPPS1hdgIpT/IF4jkkygnmACkiqV8pKX0vLZ7143tcMtkdch/Kqhxintr
	 skjDCL2KGyO6RMqw5pqKnBAHPKhMCXD7ChGX8s/MmSGnABPX5jnGoi5FMQetgdGGNxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=aZA6N3W0;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC4B9606A685
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:35:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC4B9606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=aZA6N3W0
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6d2903075dbso2154340a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:35:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1798076113; x=1798680913; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=adPdpJ9f3fE6BSRaIqTGgivEyEb47xo1lGDmCJAkIqE=;
        b=aZA6N3W0UpoO3K+gtJBd2bvpGfM5dXB8MCuuA3H/1wDtxBMT2Q+1m8zWa2YpbgIBDJ
         cxlgzwcvPpR+SQUP/dq+7WGF534enR5OiV7O+bPx/b9xLNi3qZwMJ3yzVaT2RKZmdRiN
         hsOUNo8kfXGescwHAfaJEv9aTxXbNw8qrSNXg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798076113; x=1798680913;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=adPdpJ9f3fE6BSRaIqTGgivEyEb47xo1lGDmCJAkIqE=;
        b=fTKlmwoGcTg5qcS/mnLn07tKDh692kL3IhzTGm6RKlEubUd3L4b+4KvCkPGSVRqhtl
         d9QU+grsniSDJ7Dqo/SiFfrZddBtVkTxJzDYpGLDRZMdqdrpCzc4DTSLoU61919yS5NO
         GhIaERQe+MAbwg8P/UhOyQtzNowR5898VuRpFetiBrx1TTh/Z7zg76cIsvUWrcacgqal
         wd5GAGnVEr4Chq1jAg83vNVEMnKQKOMcobNMJGWEP7L32Z+Q+bzyabEPSh+umh4BFPvd
         cCxLPBXmGy7f8LnF0b5kNzCs/i9XYszejXBiKmV6g/7id3uoXn7APRBFhlIq1hNkJnjI
         oW/A==
X-Gm-Message-State: AB4q+uFVfozcOA58iIuONb5rmDFIhkvSDZsA09tg0/uD3jkDl5wkgVsy
	vIU75nrcWXvaokWi4fINcG3JVsb7jk+xWR2b9vmo6exHVuBoWdCHqBJyycrpC2nBcdbVB6/Em/8
	gffFyUy8=
X-Gm-Gg: AZFdTZflhMYDo2KirhbjJEiwFaZx5dxwY3Xr/x5HaI+NICuZNqyJ5Dx0ruNgIDdbP1q
	yEmte7Yqhbx+1VR6oDvHxiWzCXRc8gxyDPxCie4owgO5Kv3N9L7QR7OwJQFoeAZkKOT6Aidsw0Y
	6pXCV6zM18LY82bTLpD6D81kGqCXoxUYzDyCspefs4dqz3FnkZKJNS6iHRi9JO7DnmeQ1NrVw3w
	jjpzj40j8qSQxhcmrvg4WgrDoiLNQbg4WpEFRtXRk0+Y+C8LdvxYPyiPRGMGG/T1PDc2/DjpDSS
	uVB3Pasu47jqEnIBApvsIshWE1eB/kzKOq+t5K9h1kKDAH2VYSwlOw9oVLvPG/ZnqVf7U2brsh2
	Z4LSwyNmDDQXPvJxXzL+pB2X7q45/lKOF3cG6ys8/ZfEU4AYOjb8c16DWzKkXBjwD++AfFps2ur
	Pmu8fqUWb+0GYmy4py6is8YKAkDfEaUEPTugYbCVMaTLVffzV9DXtVYkzaV0kmqqUqzZyjQl45f
	j9dzcXSn4nGlHHw6epVWZ9CpxT0fVNo/6vWjV0/Fhs43s6qRRMw3xN7vnyFg5jbIocfgqK3LnsD
	SnTwfUe6zZ1B82spNSREU+9P2VU3IeATLJ6IaEEmqmQeFjOT5+aEWErcO1hzmQe0Y2P67ibS+q2
	D9+WM5XTo9VRCwm9JbhHQLFYM
X-Received: by 2002:a05:6402:1d4d:b0:6d5:117b:d0f5 with SMTP id 4fb4d7f45d1cf-6d5117bd4dfmr1606956a12.39.1798076113009;
        Wed, 23 Dec 2026 17:35:13 -0800 (PST)
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com. [209.85.208.42])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d15ff4d300sm2983772a12.32.2026.12.23.17.35.12
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 17:35:12 -0800 (PST)
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6d0207e15b8so3279773a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:35:12 -0800 (PST)
X-Received: by 2002:a05:6402:13cc:b0:6bc:7784:9499 with SMTP id
 4fb4d7f45d1cf-6d30083c2c5mr4548645a12.38.1798076112421; Wed, 23 Dec 2026
 17:35:12 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179806758089.2122741.8623621352650262847.tglx@fw13> <179806758818.2122741.15175534029716636639.tglx@fw13>
In-Reply-To: <179806758818.2122741.15175534029716636639.tglx@fw13>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Wed, 23 Dec 2026 17:34:54 -0800
X-Gmail-Original-Message-ID: <CAHk-=wiuTsCTpZwApdok+Br47ugLmrzkJfDeNgijNpZ2xMdToQ@mail.gmail.com>
X-Gm-Features: Aa3M54pCQOH8tdxm0Tvfam9M5IHYlsju0L5RniuZt2Q4UqT9u-L3dqlQMwnaE2M
Message-ID: <CAHk-=wiuTsCTpZwApdok+Br47ugLmrzkJfDeNgijNpZ2xMdToQ@mail.gmail.com>
Subject: Re: [GIT pull] timers/core for v7.5-rc1
To: Thomas Gleixner <tglx@kernel.org>
Cc: linux-kernel@vger.kernel.org, x86@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 23 Dec 2026 at 15:14, Thomas Gleixner <tglx@kernel.org> wrote:
>
>    - Add support for multiple RTC wakeup sources in alarm timers

Hmm. So this merge window I am trying to get the bulk of my merges
done early before xmas - like I sometimes do for travel, and to make
sure I don't miss anything I decided to try double-checking everything
with AI as the merges get done. It's actually working so well that I
think I'll continue to do that even when *not* hurrying.

Anyway, that double-check noticed that this part of the merge message
doesn't seem to actually be true, and after looking through the
commits, I agree. There seems to be some preparatory cleanup work for
it, but alarmtimer_rtc_add_device() still has

        if (wakeup_ctl.rtc)
                return -EBUSY;

and there seems to be still one single RTC wakeup source.

I'm doing the pull but editing the message a bit. It's quite possible
that I'm mis-reading something or just mis-understood what you meant.

              Linus
