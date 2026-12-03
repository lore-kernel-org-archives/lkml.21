Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304349;
	b=k3IOh4DcUPARhxEBj+q/z0ylxmAnSsGiN+NnEdqPIlIskiWCUSlXoQmC95JDmlbPrv6u
	 8fd3VVE/6IDEqUtoZj2Nm/f6/6wZEmXILyGvwKs4+iHOOJLf5ckkCHDbtZB/vRjo4Ohi7
	 aC0K/ikYDkZ/94ntyRnk0O/PlOYBGbpWcqMtA19qKDk2bInnyX8matKhEdKOODBFBvRet
	 zUPSGua9J09cgovjKfd04b4dytd9IPCyvSXMplMVHgWw9XSulUFW1Dz15BnH2EbzKeEOD
	 871oz0R1QtNmxc05tl3QAXjTo07EwS5HznhDCvfHxAa+OK++r85adbN3O6oWIpdeYGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cpBXWWwXNi/f5xrzmRlT4ItLfDI3QgqUdKM4k0vsKjY=;
	b=qrjruAsRWhqosa2w8rXyHWrtC6IKSlB8QfniFGq1AWBF4rB63koo4q8wfh4cbAiHVbIL
	 nV0uZseY+UklXylZQDbZ3Brs4hl4oFcs2gD8hFI/obQoMzwk8sgYfjWZRVpfceOH+eus+
	 RWb7qgFOIN+CuQxoPbKjLqEhScD8d7rl10SPx+klTnbkdISiNLXcFSxsSZfeD6A6rv3zy
	 XZop4vw7YaLczjhuHnCZmBTXdm/OHAiqKjyqo7TLbhukzo5ZMS++gkH7+d6CYumXdtwSr
	 taaOI7rmi9roWp75GwdbnFiUa5QvI2EfDMwYAh7ZqqpdRsCV66Z7u0TMCNh1/SUYnUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MC+1u9op;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1255B606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:25:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1255B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MC+1u9op
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso7406415a12.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 05:25:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796304348; x=1796909148; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cpBXWWwXNi/f5xrzmRlT4ItLfDI3QgqUdKM4k0vsKjY=;
        b=MC+1u9opBxEvK5Rzbl3hmLUb55cT0Zm0uauBYOshgHui3AOpXxM6TCAKDOTVbnJRdz
         uzFtgn5G/kvHA+5nSLvTVKernIX3t2J5fhcSCPHDBRZOa6IOy772ZhxG94+F0XR0KXwS
         MR9LgaRkhGka1ATgbWTNJOMHY7GIsJ1nnI8g0nr9Hrc2waFKtSAQ5NajDWOhvOaUxVZ3
         NpxJKEHw38bWE9XjCV15kCpRIkiOGTmzxL+VMURfWL653SBXgsOiJ6LJVrox8omNAZ+O
         tNhQxgm7jR9jCZc19pL3hrBVgBVUMA6yjt7n5Z3c1R5eN8xAzGHIjRd0C9EhjCvAY95l
         ATkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796304348; x=1796909148;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cpBXWWwXNi/f5xrzmRlT4ItLfDI3QgqUdKM4k0vsKjY=;
        b=XW30/R6mM0Q7X6jBCOCKbHoFzwegJ0H2ldydBvJvrr20jkwJHHiESHturY1nIj+Zg+
         dri4MVYvnS6xAoMR0c68j1P6DZRj1TrdTe7SlNeJOkzrNP9qzOL9tceG8sh70eKrxq83
         sj3fXB5yh8qwtksSYeILemIdIKO5nOk6mj6V8zx3+d+yG63XQyHWQNxsXXxqlTmr0mFP
         /C/1uJs8SkmIutvUMyGwSoRntaDqlMcRrOcVllXcnmCuVXxgMtgfXLHpOQLhhyZ+MNxc
         HuXECIt8GSyWQZ/Q+uNe09Ju9ThgGNirbRguMygl2SoleQbLqicAQo14/+EUVR4bBWJn
         rW9Q==
X-Forwarded-Encrypted: i=1; AL+hErF5vdH5Qnm+02MeJpqQ4AqTnOw+5GxXguNJpOtKKThonwji9iinoHWs98jGIyN8lbikEpGjguQCUhby+hM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9nAvrZ4lZKk4BT8h0o41wnqT7FXusVHGQjxko1ut3xcOHwmEOX
	FIAfPxV0P6PCtp0+Er/KTLJD8cYQVspzrcE80EEsVK2/fk9HJ432YzAY
X-Gm-Gg: AZFdTZfT/3+mJxJJVBWjuVncHqdz6Bw37x26VoKweAXHsygtTzhsZYA2slvHpBMnKvI
	RJKAsS0b4BalGtrRw7XSR8sEGXNd3oEZeVVFd5cm6mRm+WQzjUb3R6/zM7ZYVKEgeO+E7MCmxkJ
	u2z3IzItTXvEI4Qho63+au9MldGaHu/wJeBdBiiRsM3zb1eMO2NJn0WQtQGO5InBYFirE7bnltm
	XUhYfAZFDcui1k7UYReHNpDrbg2cxXnFbx9MCUfhwiXBnI46eiYbgPyy9+T5dw/EGJ4lzkkEmn8
	doZ8Y5ywJSMecqa+wDki/3YrZS8a7HKJ6q6BUILtM78HrkbJrw42ndhu26XXZ5ZkaHfEZ0u0z1o
	alkgfAckH2NrmzbIUni8CNGY/df3nIT2oPkIsk7pEcuqP6LrpXdQiCvAXTpFTFahJXXS6y6Puw3
	/dYAzY5j/gEbzLyAC77NrBMRByRN91VCXMCLlnZwE2ru5sl/I1xZXk34xX82aYoxwgV5t8/oWpy
	ZXvhQOxtrmb7/4j/QcFszOD+no3wXtKDa47N/jQwqwGxcATMdjJYYEcF9QlWCT+3fql0Z6ZSDO9
	7EFg/BaUV4Q31dg2ux+61zraQE5vbPOAIg==
X-Received: by 2002:a17:90b:2f8c:b0:3ab:3437:554f with SMTP id 98e67ed59e1d1-3b41c92a519mr43367317a91.29.1796304348004;
        Thu, 03 Dec 2026 05:25:48 -0800 (PST)
Received: from arm-a100.. ([140.112.28.118])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5d0e49285sm2426729a91.11.2026.12.03.05.25.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 05:25:47 -0800 (PST)
From: Tzu-Ching Yang <shingekinocore@gmail.com>
To: Yury Norov <ynorov@nvidia.com>
Cc: Max Filippov <jcmvbkbc@gmail.com>,
	Chris Zankel <chris@zankel.net>,
	Yury Norov <yury.norov@gmail.com>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Arnd Bergmann <arnd@arndb.de>,
	linux-arch@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] xtensa: bitops: use the builtins for __ffs(), ffs(), ffz() and __fls()
Date: Thu,  3 Dec 2026 21:25:36 +0800
Message-Id: <20261203132536.3260535-1-shingekinocore@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <axDUaobzJVd2s5nz@yury>
References: <20261201142253.1986402-1-shingekinocore@gmail.com> <axDUaobzJVd2s5nz@yury>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed, 02 Dec 2026, Yury Norov wrote:
> Your work is to read it yourself, make your own decision and explain
> it in your own words.

You are right. I did not state the purpose and the effect clearly and
briefly in the commit message. Instead I had an AI put the results of
several approaches and experiments into text, and submitted it after
reviewing and adjusting it. For the several approaches I had in mind,
I should also have made the decision myself, instead of handing the
data and the options to the reviewers. I am sorry for the trouble this
caused you and the other reviewers.

> OK... The patch itself looks clean. I'll take the code in bitmap-for-next,
> but not that word salad in the commit message. Please write better
> commit messages next time if you want to move your patches with me.

Thank you for taking the code change of this patch, and for your advice
and criticism. I have read the commit message you wrote for this patch.
It is clear and to the point, and it is what I should keep in mind.

For later commit messages I will take this patch as a lesson, and let
my future patches show it.

Thanks,
Tzu-Ching
