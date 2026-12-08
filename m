Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796760644;
	b=c3lORcp8Fq8gjaalJqzzyREoxMxkvxVYoXqonbrDSYYMV0nsh5lZLab5suCCILlqSMh5
	 ZksSApdoH/KxhUmzi6kYlk/IsZnfFMwkjLqAZV8RlVJso+x0c2ssB7+dDeTffptlb4Kkp
	 aabJRX5Xcel6Vdiq3MMjZKaj8atdndIPGUv9K9+Y0STRj97wkDjCk+d34pNpGX9biUc55
	 T1k8A4O4iS2iJzrRTWk2vJZ7y2S/STX2cv6/YTwSA3GcEBqhRSFm+qMdWw9VKtaud5KF2
	 LbolLiZ4SWofwcBQs7T/H33+Qr1H4YocWUcXmJcnhCJWlUpjSE9upHR7D7IpsS0U07w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=KLRKyY1AiAPXnJvi+/QlrjvGD4HzqMH4inZr7ty7tvA=;
	b=X4ZWHFyahYwtTbBE9K9BCdg4a0YrRzYp/kxXUyv7GmqXCs/z0Y+aO/hcuICo5/CW5oDD
	 UFsciQJIxyCZGD7NQllFKizjS6wpEKUljUd6c56yL+R6hwkSM0lGgvSjvtFSieHsDHXoU
	 cUP0+N7fLtFKVJedrLLBH4Xjz7k2jKnGLRPi1nlQqb1ukJJjmBilqZajYj8ZdenhkFkTV
	 wM2f9/sEuZriNn2IHMKIMLMTl21yVKC6lhipA6aXJ92yY5QXFsZPV1ijtVJHS33dkpP9w
	 +i7cKaSxDO1osrGMICS2kEaebZVQW++k8ge30aLRM4eXq9ygmTZCp9XekxNDXZ5u0kw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QCqoJ0KP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55B19606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 20:10:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55B19606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QCqoJ0KP
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67db3a48dc6so230829d50.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 12:10:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796760643; cv=none;
        d=google.com; s=arc-20260327;
        b=UoRcmXGSZ/Ux1pY75R7fufXztlQ97Ct0ikCohhZEASX+iQbrN/90Tz7aVhi8jVJ733
         UGXODtD2HZa7mYgh2hM43Cgr079jWghDazCCY+F0K0wgDMNse0/U3hNO4z0JVrj6m0L1
         oen4HQlYCFisDx5bGGuGF3EXb3XleztlxAD1Te8rgDeWb+V9cjfsvQqVCNGqUKA1aLKz
         lXUB1gOtIEDKUdMA5MeorP6qD6igCsJJ3mSp7WbYRqHM6XgeTC5ntKxBEojLUmeCd90z
         eDjOrf7YGAWLvz8MZLd29b41oMfB9RtJzd1vuM+xE7V1DEQ6t54yh8rLWm6h7l0ATwta
         OkQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=KLRKyY1AiAPXnJvi+/QlrjvGD4HzqMH4inZr7ty7tvA=;
        fh=csM4RXReIrLYPYZD/qWTOmLepfvtQL9hjLtsX3XsRnM=;
        b=UMXNCYPJEM+hSJ474rMgtc7NtMala04LEqDaAoRNQXVxI9qEPqzoRXvnbIQQ7t6MWV
         SoOz3cpGbQn6KWh/nT7kI/uN0ZWAyl/wLo8iV3QeOKz1BqK8UkQ8Qk4MSVNAHQQh/Hpp
         /KLk7mvuRCDr3llaD8+5h7Pi1jQUuI7c95Fy7GDtTlGGss8RRBV09LAGGnQ7K7VwyEv4
         xjFk4RJogZFmg8OoWXEtsmmUTOuAvrw8afmH05dWXJO45JMndStGj49k9Cr6y7DXuanJ
         A0fLWehoXOpROJqfT6Vy9TTMrRXiyp+FdXu4HuamcMronCDmOty/PKoiEe0RTaWtD9Nc
         066w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796760643; x=1797365443; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KLRKyY1AiAPXnJvi+/QlrjvGD4HzqMH4inZr7ty7tvA=;
        b=QCqoJ0KPBRp4Nob2HBwLoRR1tAliRvEyqeMvVQBpBAi/V21Qo/K7QgkGEwqDuL/EF/
         oGwTk7n+llHYEp8wFAZevCRkVrC9OfoZNWkYHiCBbh5cehHWd7M9b+2W5DuBKfqCS5W/
         5S21K/rV9zw5lgCtkmUCxkgSsX1m1fu4qmlRbtkOMsqHkUHabYb2KKna3fEk5JNDqLs/
         ZrtnlsTC3uix6NQoTE4EkeP1PdWpjqM2mGMwh/egcIMphX9NgcyK6iOD3Pa6WiUQCTEI
         IWixNvEPODcfRoC+4sEDx+OOnqn+zL6a1ctrdvTmQT8ZYWAaIP8Xv0tEfl7oGefzF+uR
         WXmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796760643; x=1797365443;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KLRKyY1AiAPXnJvi+/QlrjvGD4HzqMH4inZr7ty7tvA=;
        b=UD5JDFA/sVRWrpbYRi9kuSOMpIuARHeTX2GwzYksWWKsG7BRKwbeO4mnwjVRLrJzO5
         3lxd2+KXEGxtWa3OI7bgAU6Ia2/FBeq1Lk/ZmRoyXqJHaKDPwULYR37jQXfwm6TZ+0y5
         o52qfxrWlY7fT8QvJq69uhZ/qWRJBGovK62O1zC6bMUsY3rxCvtahq0lwCs8qDxGEYpo
         Xr8J6/0U5TIyUS7v+omIvgp6t6ymXBe/gwpDqVhxXq+v4te661j6Zk4t6QQljdABabRF
         rm+1zieVRiM4tR2bDYkINLllzTYm8h6eSCwzlK1aNp7p3V9gmsmutwtUQqaIR/xotuhZ
         7sDQ==
X-Forwarded-Encrypted: i=1; AL+hErGb77ICmVEcecJpHcuptTMQH0FMj8aK6KXeKWUXtu61w+12NH4qeurwNZEDaDdJ3E2gJODzmG8uPSNSGks=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEk3pc2y07XgWLM8fH4hIJSLeqsHSMjBDJ4gEqUgfN3/3SOtSr
	DAoxuEb1Msrtpv3+dMvmMrOObdfEuOm+TvAhZu7RHh8JW0/G+JC6sbCxqZgDOTx2PLJtwyTRAHE
	eVcgks1DPTT04wXt/ScyIoH4QwJnV3DpN+1zl
X-Gm-Gg: AZFdTZe8KgLiK2M5BTD1xVUVcnxZxTzR3pXMC2ayfmNOxGAbpTurqlTKkJCWU/52bSU
	2jfAldqDH29xsTIXUUBTwFxNdFTWfALyseimxVKzOwvvN95WT+Mk5pN3ZMFKpph4P2pYv5adlJF
	JGIOE6xWX6fHMh0ZcAEd5jXC/Gx71ydOl/wsl6WC01AZwnmMvV4INz2gNKG+RgSAT/2jwaShBF/
	CnSYWCit2B8IMotYgLVIp9FMqQheGp6fhOYgiG9PQKIE3MYKbdHnRBy0w3fxPpSdPldCjMUWQh1
	7UGNPQ11NKUk1zrO9B/lvnMxt1Kz85cDnu8JyycZGsIrZJQlhCSDhKlHOr65k+2Qy0zRk8sD+h/
	gDsnkQIES0S9MdoDNA3yflVXoSmy9ICzahaJcyYmnHesdsWu46xU8JhzuXvg=
X-Received: by 2002:a05:690e:80b:20b0:67e:4603:e7c9 with SMTP id
 956f58d0204a3-6802db2e7ccmr40982d50.74.1796760643435; Tue, 08 Dec 2026
 12:10:43 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?RWZlIGF0YSBHw7xs?= <efeataguljob@gmail.com>
Date: Tue, 8 Dec 2026 23:10:30 +0300
X-Gm-Features: Aa3M54p6PhKdanBuUZ9sJiw9G4uhqrak6yT0hakMhVvd8aTYyPPDVM9omC2dlk4
Message-ID: <CAN6aPnzv5aWtwwczjnOYEGuoCXLkZ1y89Pz9Saqh5bbowz=iGg@mail.gmail.com>
Subject: Re: [BUG] KHO handover hangs when memmap reserves PMEM
To: chris.bainbridge@canonical.com
Cc: rppt@kernel.org, pasha.tatashin@soleen.com, jasonmiu@google.com, 
	pratyush@kernel.org, graf@amazon.com, ran.xiaokai@zte.com.cn, 
	regressions@lists.linux.dev, linux-kernel@vger.kernel.org, 
	kexec@lists.infradead.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"

Hi Chris,

I saw that Ubuntu 26.10 disabled KHO by default as a workaround.
Has the upstream handover hang with memmap= been fixed, or is anyone
working on it? I'd like to check whether it still occurs on current
mainline.

Thanks,
Efe
