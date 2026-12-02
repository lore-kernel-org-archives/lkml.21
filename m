Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796251487;
	b=ASPA2bKfHLACoj5fVT1wwWpeIxxdFjG/KCZsSkM+SrVAbIH66OJYAlekIyjc0h+JWrJ3
	 KjGOjlIQdtNY8MhuCOE8o9Hui9Rt82NLiQ3LqtT4MCuJkO5JWSpa0Dv5L8aKcc5PhkAaG
	 fP+f4L1pfqgSIQo9295OG3Lf7hydYc54X3O8DzIUv+lgVl9apLLkDkHqTuNov+7k1dKrC
	 qEzIfHQrHh6SDydgfbuhC+ar65RYBKYpggFKEmY9Qg9/I8mWsLBi/ho0xnKKtAuN92xnc
	 WM5aSU2nF6UwxqUG16aM/cAcTgm0agukF8mJDYfEVItZJsGjhPPsGvFd3MBPSU3xDKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796251487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=+lVR0ONyu31aQMu0oyxe1KdWsCnTwLbjpkYZ3hXrA58=;
	b=ytBL0bekycOr25srpdPE6FbycvLdy2CvXfTIC56qoR079EwwJRV26R1Wn3NiMKLH1P71
	 iOswimmrPhSDJ0iy10WZzyA+wqDy3g7XNWi7PYk36lHrLf9FG+nvJ/XpqFTISDiea6t29
	 vqDeap9sc3DOxMuwXZ7Y9azU9dQcGu4nHVo58bFwSFYqHFi3IHFeiA9m/BLdgOPNp4aU1
	 QMcjtfps5fjszwlW+ZZTkOoCaSBShY8l17861qjfeBblRCYbPCI1XXl+YInR/LsRwYJRx
	 NG2XLCdg+jkbP5bC1HhKBanu8FsklFbMdZ93Yr9OXdN0qVhlbZKcoX67x+iSh/ENhvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=jXmxMhXX;
	arc=none smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86AD8606A68C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 22:44:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86AD8606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=jXmxMhXX
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67db8985419so4032683d50.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 14:44:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796251487; x=1796856287; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+lVR0ONyu31aQMu0oyxe1KdWsCnTwLbjpkYZ3hXrA58=;
        b=jXmxMhXXetw8Ir5TAkiTXm54LoMKIdQma+uYMhtiGcyZ//DZdG+u6fDAlI2YN3S6Pu
         1GCo7/8Fs+5bdU0cHrzKH+tmVb77CVt8JvNyV+rN3O32zCFtYBp2/lz2CI5vEZMO3srI
         M45HoCuvdRbimOJ5NJCRsOVci2nndU37JPbZw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796251487; x=1796856287;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+lVR0ONyu31aQMu0oyxe1KdWsCnTwLbjpkYZ3hXrA58=;
        b=LMCnjHhWRdmxOzTspm9XF2vMNFesFpDarQWoi7PvBpRzBxcHgzpC3Cm0jDMO9Im9qh
         e9RSHUBseQtJwUd09lsX2r3ZFFTTW4BGIw+jP+w68piLcQz1+YJKinbO3qTiVoY3qltV
         COdCzmGPxqV7mDsGzP/QqL61w6mQ5SX14Q/rSogDzlPSPN8VGyoGtr60H4Wtd9LOxDxr
         lFQDPUn4lrCcIBeDsjPJsJ3CxsQ1qkPVBi4cqaS/Lkh/KGRU+qLVQL6cw+y+lvEM+kNg
         XlfKB4QfhrY2EhzL6nrYl5ePTb3JauL/8BgGVt72xxWnk2X7ZDcplkheORw3QdDXhKrq
         EVsg==
X-Forwarded-Encrypted: i=1; AL+hErHx8Wo5O8SNFjN0QS8YvU5FyPJXYN/mnPP59Mj2OlFbnVdZAFNMLjshVcvM1GpptXJEVr7oR5/DOOHBwcQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9QK/lj63dE5rCeIGmSs5k/TfPKGBJZJkDZGbJy7OcZ6cSs0xOS
	WYJ1/9gTdW88RMVYcOkpYVs8xgF10zy7EvjnYwNsJ0F40fZbgaS3dy2joknNXxzd6CA=
X-Gm-Gg: AZFdTZehajG9d9Cj1liyhZrWJ8Ns57P+dehw/GRtuAawP1fRvZMHgMx9btX+CnixPWN
	cJTZ+/wOv6xxmeI2NRssQEmZWZMw29lffR6bA5HRdLqtvwMVeOBt5cw757sP3Tp8MnZSC1sjBJn
	5NUHp0MJGGK0OwtR9ZZXCcxoBas3oBgvzPfuRw1hyaL61wZHA6os6Z+8C/YpOQfG2harvZGZaXW
	wyh44m93PbufiwB08k4inQ9T6pzw8EZNpaxGG5Yv39mxMuJaWOFVIKBQCg7HErGhLBDoh0annEg
	c2g3h+XBs1ElkhxDVuK5+FHEtFoMiFg/Ajudp1FKEzmFFITjdRt3j5yFv9csQtubnxiVwnjjMia
	Aq1CJ2yM6POFWZ1542RxfiJjMpF5k9ZJo3J8HV3c5tXg7HhJrCB3728mj5Nln2RswcGjFwLYAJ6
	ws0aJSsuIjormXarcZ6tvNh8GZgnwVLHqDlwEsNL+vAhj5QYFxPhsrlGTLNUd9mjwNkiqkA1F96
	fJaYh88U3LLkFct4SOmiulV3n/Vlrde8QrWP+BAN/fOm8Ox+Nqd5uIIHp9CP0tcQO1f3UiSsQaS
	eD0UkyQg9oupj30I3b/oAmEnKn2naKNALYvAe0TASmfB8sun5ANZBBPwCGuRop1XWCTMeFL4yvp
	h9yonkVBfNvEc/6IjAeQZem8OAlJgRmCPBfI9BJwE3/PJjzATl+uGLaMWUnIE129nL5c7LmqU4G
	51VYsXVCb46HdrLFmhSTDEmQidyEDes6aDkC8trgCnC6W9Y1F1J9vGTNa4iH0chS8EzaZ3OrCjk
	uUcmP9hXKK/r+uQLJQzS77V0SzlrFmu336JRGUspudJ
X-Received: by 2002:a05:690e:1444:b0:67d:b0df:909b with SMTP id 956f58d0204a3-67df44101b2mr25748837d50.21.1796251486691;
        Wed, 02 Dec 2026 14:44:46 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df30e4407sm19228261d50.0.2026.12.02.14.44.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:44:46 -0800 (PST)
Date: Wed, 02 Dec 2026 14:44:43 -0800
From: Chris Down <chris@chrisdown.name>
To: Pratyush Yadav <pratyush@kernel.org>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>,
	Mike Rapoport <rppt@kernel.org>, Shuah Khan <shuah@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>, linux-kselftest@vger.kernel.org,
	kexec@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-api@vger.kernel.org
Subject: Re: [PATCH 2/2] selftests/liveupdate: Test ENOTTY for unknown ioctl
	numbers
In-Reply-To: <2vxzqzg0ufjh.fsf@kernel.org>
References: <cover.1796194107.git.chris@chrisdown.name>
	<77e3a5054b47829fd1ad103cef19fb57d93fd570.1796194107.git.chris@chrisdown.name>
	<2vxzqzg0ufjh.fsf@kernel.org>
Message-ID: <axCfW9x3EjBEqFqw@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Pratyush,

Pratyush Yadav writes:
>Why 0x3f and 0xff? I assume you use this because
>LIVEUPDATE_CMD_SESSION_BASE is 0x40, so you want to test for a command
>before and after the base. This makes sense for a session FD, but for
>/dev/liveupdate, LIVEUPDATE_CMD_BASE is 0x00, so both 0x3f and 0xff
>would test for the same condition, right?

Oh thank you, you're right. I'll fix that up for v2.

>Also, please give these numbers a name. Otherwise we will forget why
>these were used in the first place.

Will do :-)

Thanks!

Chris
