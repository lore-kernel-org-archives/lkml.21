Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797802911;
	b=RZjurJ8iJvCtYPQEY8ldPYEHrV9Lwy9ECOm/1voSeWZjnO5xOEIkqu/913WbT88A9KBC
	 rnhsFBWeyKXcP668pmnDhHejZ5MyYfUceN5Mv92EKM+qFDDe8XgMh1eV/5mfYHAO5ZZ5+
	 ztjpZtEHPpFN7s4/DhZ1I+lhsR0mE6WofmRdHNymBh6OyIMNVPun1ZP58RUio2+DitRsh
	 MZpR1q8cZMGsgRkcRKPvOO75A0cbGrl82WrEr+BWNTRTXoFlL76raotRAtfbq+pXAjtKI
	 xGWD+AMDlUTmHp41WusHlIonSIFpUF75DyymptPOOIxUn22fkq0NQoq3rOs3BCB1/BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797802911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=W/Z6QPjBDRE6JQ7d7+2EzEi1okxbm0kgTMAVkZ8XaxU=;
	b=ihgFPtwijQPS2iiwVUy3EBZS03v7CByBKb9PJF2PBPiRh9Qrg+2N6GK7UQhxojckw5Di
	 3SMztVnTvWONvu05Iig+R0mE4xNKWApVze27Z7nB6gCrrC9QeRvumcxlyeggWCr/Gwb05
	 fpVCZCY0tcwQ8pe5Vqdm4XiTMEL+gcHx481ZtIDlVhngxu++HLTDnT/shVGi33S7PoGZY
	 oFU8QmjvGDFAG35UHsRrJnHDN0LnQGds3Qww8Ynz2v0S+m6hXyQ7uTroU//b5GzzvE7mv
	 hUOkHrSw78lF73AB5e0Cqn8Lz7C7lDpTapa1pKT6HoZ3BMoIEMgo8VFcKcQDAt+h1Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=N3jV0VzC;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B96D1606A687
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 21:41:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B96D1606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=N3jV0VzC
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso33651415e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:41:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797802909; x=1798407709; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=W/Z6QPjBDRE6JQ7d7+2EzEi1okxbm0kgTMAVkZ8XaxU=;
        b=N3jV0VzCacEsM48HsPa4xKqwT/D8/ncD4BWaDxANy6kfcdbfqt0vdq4zXQdJiBpbH+
         dkA5kGh0Zd77GNvvE0m3rN99FfATrD1hMrPPXwWHcMbbQBi2dIa6/NSS/ENDkiJE2ZiI
         FR9y2NJnHAkyO8NXQWqDOwHdnbxOjlZMteC0s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797802909; x=1798407709;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W/Z6QPjBDRE6JQ7d7+2EzEi1okxbm0kgTMAVkZ8XaxU=;
        b=jlqD2ID3wW5U1LzCVNJbWm1BOsA3hPYdbhLvBXbAkYG0lMV/xNqCOLrZ4u4I5n+5R/
         aLGuZxwcqImPMLpPEIoPcW4ey2yWU1TdOWZf9v8VY1BrLxcy6GgWMd23IQS3ZicScdDt
         rg3fS0bAdAGB7mjruOhamtPUKdOwJJKjUJTp0Csld70D0kQOkaIPzyHCDFOXUXZd2ck3
         YEpPMAEhBujI8efgugECX1s0E46VKnbGmwHsWHDQiXK3XAf+bNFmdKix6xMpaoP92eCE
         G2HJlL73cOSNgQ6BsIb3FbTXWWxhmhpdYBjlkNyHmprI/FBD1KF5Ao16lvUuYb4etRlL
         tqzA==
X-Forwarded-Encrypted: i=1; AL+hErFwmN0TaNLP0yEMkLFon72HI+IM5clueu6FhJBMmgCrJjo4sW826dhTulw7Q5jZZAauizjTW6M0YVPLcO0=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7VmINNEaACI2/FqNPwqeqtCDwaw1/X3dAUsEv2GKxuKzT0Y1z
	IdadIBQ42+aVo06bNOhGDZJR0Q9wSz3nNOK6MBWo53wPJY+9N5D1mL3AnaE0KkuSJdE=
X-Gm-Gg: AZFdTZfO9h8/fTypblThig+h7FbwwMjbRYL84PAPPp3NrWR18YdpG5E5ZiXqQNDGb6p
	83neugSdipaJbWyzVInkg3oApQ8SbH4vsx4VHpdgJ/Ip3XVzKa30D6PUiQrZpho8Db13+Anxbzo
	W/feIKLa7FNW5e6ivZlKud888qhNmOQ93g13Uf4BmKJ0ksIpRQ8ve1woM4o0f/343ghPq3AOFQ1
	x1lZ5zDohBp4j+Mg9yrMDp0yP4PFxGfgddd0QpP+7Bnk7IwNt77n0UO6aTrjKfA4Cdj/c+3gckk
	MWbx2yMjT6Tazf4rNmh2KvMIq3eC56iIqEtRdu8YiPzwKFgaWhBW9LJVwOk2Tl/BuYxfkKvLbgC
	TzfZmmN9OZ35jOeHyz7G21S2pXCMTHmIxPPzhy9CRUmSjkV/cil8kUoNvIEqMRoRqum7WEMazwc
	olWMqYDpYyuJW7cGJM0bvYoXWQzZtbIttRPOaIlQQXePhXQ+YjQ4hDHBqzJKwL/d7lQ4S94GzVi
	pVT4ArF/PlSFGz43LhGo75USSBkTkhx0hxFzhjLf4bhJyWnIi6TNeXbwskTwqFC7Y6BPyFULnmH
	99GztxvU4SMlGg1qGB5uexGge6ZFQz2epFawcudLd/1tgRQS8QEAh0gdtqqxAvwN8f3+KWb7J2U
	+/qb8gtJBoveCqLrvNZXfD/mWJAuizaLpE6h3MdpC+9e85F/uPQFi2lxvGNzEGjGdWem7c3nIuU
	YnXDv3LkrJnaOd8yWO7q1WmZuLwkSVEfQeqx7QmsgHEERYWIyxrU27fpMtmAJPdLo7WiDvq5dw+
	LYefH0zddjJHlar63O0z0jkqc2hYM8hbRbD84UseTw=
X-Received: by 2002:a05:600c:4f87:b0:4bd:b6b5:6a33 with SMTP id 5b1f17b1804b1-4bdb6b56af6mr67571855e9.7.1797802909153;
        Sun, 20 Dec 2026 13:41:49 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm13326307f8f.9.2026.12.20.13.41.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 13:41:47 -0800 (PST)
Date: Sun, 20 Dec 2026 13:41:45 -0800
From: Chris Down <chris@chrisdown.name>
To: Mike Rapoport <rppt@kernel.org>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, kexec@lists.infradead.org,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/7] liveupdate: Make failed retrieves distinguishable
 from dropped files
Message-ID: <ayhLmfxB3vpBwNEU@chrisdown.name>
References: <cover.1795857773.git.chris@chrisdown.name>
 <796edd4ceaa5cf5a28403dab816c04c47754c4df.1795857773.git.chris@chrisdown.name>
 <awyHcLHeKAYz-8-0@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <awyHcLHeKAYz-8-0@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Mike,

Mike Rapoport writes:
>> +What:		/sys/class/misc/liveupdate/incoming/
>
>I wonder if we want to link this from /sys/kernel/liveupdate or that would
>be too much?

Pasha would prefer /sys/kernel/liveupdate/ as well, so I'll put it there.

>> +What:		/sys/class/misc/liveupdate/incoming/sessions
>> +What:		/sys/class/misc/liveupdate/incoming/files
>
>For instance, I suspect that 'sessions' and 'files' would grow new attrs,
>so maybe it's worth giving each a directory?

Sure, v3 will give each a directory inside incoming/.

Thanks!

Chris
