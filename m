Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797515995;
	b=lG+untvvGKxoljssgT50B6s1oY6TCOfy/3fZ1hT1hxzdJR3kImqnmHPKSq/HsMsf0yIp
	 PpcZfNgksf92zh3tLYqfPremNeF6s3ItTJ0Pl2Im/z8qUxKkaIhdRJaV+ni9BcPBahNNy
	 55WepAFPOECdu89yx+7gHWiJrGVx4aGaMfT019zrpwE5S8zMQOnoO2r5zknyQWfOonfPg
	 VA2wCHrBOHtU23l2gELmMXKvx94nDEKRT5Vw/zRg/llETeXTFtujug5Ll484fhTHaOez4
	 Y3jbwMqOyXWuq97QW4IwSph1fkJwpOGTYxERXU7/i/LrFH++e46ueCzC5Gx13A9JSfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=elRmtVJ7n0DCeTXSkvkpYcIvygLkQcddtkJr/4qqVKI=;
	b=5sHcFloNt3sQPNdLZhbHJ15EbMlJT+yHrmOMF6OUuVpIYaUb1CcPQuwztXc0+2aL1dwo
	 IEny3kg/I+VZ7JqbmmGSGtcTfFvJ8jNs+3w6EacVmSCplWbK4d65Tkm1/lOXGh0/r2gaf
	 OBd1T5oXVd6+bJciwb8gtQQOoB8zoI8H6vs6qE9sMm1XCke9LKHV2XFIBvUuWTkAke3yA
	 0N/IhZ6mdzCvu1djq0bHE5niad6faMLw801t3lQrdHexAR2QmVGTbYP6UxDFp89HFUZGN
	 vK0Ghi9+uhO9qgh8ggdD9GOOQR8T/rrmWm4jlJqu1wenLnp9LQjUTCCJMl+LS3Uniug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WUgTH1GJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30212606A32C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:59:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30212606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WUgTH1GJ
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c525b413cceso146820366b.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:59:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797515993; cv=none;
        d=google.com; s=arc-20260327;
        b=kgwzOZNeiPx9FOr0fWKdbOm5FYFj7PFdFoeUnz2pkbWlh/qE3AI/snZwC3XCcbQ0b9
         aQ6RW6Ikv+cDkEYaWDU9/5fk/n4FFlBOERBrEI+5s8i91ATqHLIYwfKWvTxuyhPvJzQd
         EpvN107ug+ABHbZHO1Tf3G7CXWtUkJNoB8hpSwNoMN+8GKgNXxo3LXk8gUVFiEVp93T9
         v9dGFn0PPD40t0n2g7GAi0IGjB/TQtxCLZeHOsj/IAEFQ2LIIWyp2Cg/toN8N6K1V/Tc
         eAHi8uyhQVvR3LAue76Dj7/sXIN+KTqawq3uLyOyezXlcBNMT/wbRL0wLhk3yaG/JeVm
         wSXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=elRmtVJ7n0DCeTXSkvkpYcIvygLkQcddtkJr/4qqVKI=;
        fh=vRPJZ0gG9O4KR+b5yR7CzDE2KhZYkD9vBP4Qp+4sfMA=;
        b=gpHAM2bxq+9ufvNe4PBvCESvro8P2HyACVyEvoP/VhKVdiOUvw52BkfrU0b6DfpE3F
         iiMc5FP7aPGwowuP9bB0j0YBrjI3nPA/XvOKO9RIRSSZLIgIM+nh8rrTcOmCNFY2g4nU
         ud88gzusK4i3Zoxd46zBEGo9vitJItKdSVrIul6rc4K3J+AEdipYffXV3C7UnJXbPILH
         GkGCK/ziK1NrTmiTaQHXkNvSpvjXVnsYW0t5Eo72CK6KBBQaDjk5TTAToVhHoBZK/od7
         JKOsCZG2kgCTMG7NXmdsepz3/c8M18hYEILU3OMhm7dtJ5qrTTL1Ug1oool9MysAy0gl
         46Kg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797515993; x=1798120793; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=elRmtVJ7n0DCeTXSkvkpYcIvygLkQcddtkJr/4qqVKI=;
        b=WUgTH1GJkwjncCyYvdSU793gb4zEIvjcY3Hou3c4kNU/r8SNkbYvM4eooJjfaCZJmP
         eJ47aD10X1fQ38cmj8Hn2fvGUroAehSz0XQXbsZ/UtFpGxkPlv0itvpb5/4Lpf9+q5vP
         VxdeN8L5PTYYQcoS/x3v7NclXDuP9dNOpPtJZ6mX1Fg6/w9Mo9RO+WVk9lzafCiiNi0x
         RkU4zf8zQUi0ImR84N/oSQdAo9Ts3Qnr1+YR6rVm5rj0FRQsSm04D4T1Za1jooT37ZuV
         jQt9nbImF2lpCeY2Adqx+g0EH5p+DhrXph42aBDighU+rlZPFudS+8w28Q13cHEWVym1
         086Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515993; x=1798120793;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=elRmtVJ7n0DCeTXSkvkpYcIvygLkQcddtkJr/4qqVKI=;
        b=mBREYH/3s7tcz/QbcT3l5HW1dhcMSMJo7e5ajp7UHSTxQUxjMPKeL5Mv1IYJDNib/Z
         EDF6P4y3Lb23SNhuCqQ0HXpOIYBtzcMGmbvZN923NhvkLNFlQrYizv/5V6tHhn72cVk3
         Fc5aaYq9mCYZq4fPU/nsQ32qX3C3pVI9GaD3x/XbJgUQ5+4KamZtrZqv2WaWN5ADJpKe
         SdPkd/oiokhbo8ACuYLryiYnEKYxmGPQ6FcvLLZBBcxCAlLlIeB6XacRsBc+sManRtya
         rRb94vruhr5xGw/jbosKQmB8LoyiJLeO/RFqkLk7sUT9K2cgUkppiJriCRs0NeZjHhCj
         rqBA==
X-Forwarded-Encrypted: i=1; AL+hErGUccGgNNg7dXCSGDtXhCc7/cauFfR07PhDHofHHwUi6UBpfrW8mWRX9Wax1Jg7k8Qyh6N8xQhyf1cI2VI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxB7IPcEhJfhbU1Wa1bC5DF49bR+r7a4erQiXkRlEWoc1f4xqX
	nI+H7ODEXRKesYFMlMKlcdOfYriiIatX25ZORYqigCDURKGoat5GrU1petX8XVEMFBM9qrKUV+I
	yAP1Mq/M6R/XQvIXLwO9titg4OPa6zI8=
X-Gm-Gg: AZFdTZdnB0NkRZ0KX6QXFexHu5Adp5sVBhsc+XAaZhMnKbitIhZ7GaL8tNDhSjNM6CK
	nJHbeOR3eLptPfxq/2/eZ+BswFB7XKE2OzG7F6HYeT2ElLQH3ytin54Tub7pLz9DrNxo1vMFImN
	iUbetuQhv1GioTFk2Pdr/M8CM544TyexFTnzhL1wn9ombRxqF/vr/U2DbElr8buxP2U2MV8sMm1
	KH/kKDZjAPVClxnaa/TiR5L1HKRZyAGxUWzicLdAf1Lk9//x5UZidnkdDthr0PXSpCjam2jamGo
	UWMPwhKyOvTh9o/qS3gCFGZAwU3w2ZfdsuXNU7Ew9cgWQSqw4FCBJMfz9lTqz9Wf9c6/PgiZc7/
	vnQaEtzT949YUdOvvDgSrhMHg1XZ3hihyezxOYCBdxDo93lJSuLVvvN7Pw3ccm66wIG9axXsmTS
	LPBOM=
X-Received: by 2002:a17:906:c14a:b0:c55:6b54:5ed8 with SMTP id
 a640c23a62f3a-c56a35a28aemr144243466b.12.1797515993343; Thu, 17 Dec 2026
 05:59:53 -0800 (PST)
Received: from 351440826816 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 07:59:52 -0600
From: German Pacenza <germanp1982@gmail.com>
In-Reply-To: <70034779-ba76-4797-ab19-aa464fed68f0@kernel.org>
References: <CAMkDn1mSpwRn8Aggg-rbDh+Ck8YC72g8LvkuMF5738nJBHurGA@mail.gmail.com>
 <6bf3c23d-b6a3-4932-8cdc-a6956191bb9e@leemhuis.info> <5183fe3d-766f-43b5-aebd-e47b2358b1c1@kernel.org>
 <CAMkDn1m_GAsunRW__EvDL-3nyedviArhc+M-3WP1awi_kuwXWg@mail.gmail.com>
 <56abfef7-b463-4800-97dc-f6f53204206c@kernel.org> <CAMkDn1=U0uMOODsjPz6q9rJUV1ezFtuvaBEpLbAGT2pyHYUNPQ@mail.gmail.com>
 <70034779-ba76-4797-ab19-aa464fed68f0@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 07:59:52 -0600
X-Gm-Features: Aa3M54rOz1TXaIrAap3vHF28f98h_KHzRTJyBVKdWdurVp1cVyTvEk2d_xBNSds
Message-ID: <CAMkDn1k+QuJqfoym+ySSrx3NzbVSOE_1WZh2RGQEv6XAFrqBYQ@mail.gmail.com>
Subject: Re: [REGRESSION] PipeWire startup delay after d1706f9da9f4
To: Joshua Crofts <crofts@kernel.org>, Thorsten Leemhuis <regressions@leemhuis.info>
Cc: linux-pm@vger.kernel.org, driver-core@lists.linux.dev, 
	regressions@lists.linux.dev, LKML <linux-kernel@vger.kernel.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>
Content-Type: text/plain; charset="UTF-8"

> I've attached a patch that should resolve this issue, can you please test it?
> If all goes well I'll send it to the sound subsystem.

Installed on master, it fixed the issue. Thanks.
