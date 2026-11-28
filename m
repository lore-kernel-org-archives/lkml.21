Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795892332;
	b=nR5GKjxs/k5kN55mZNlXrqShv4KA1YBszBsZ0+QTf5WyLRXTd48vURIgIVJV8QhzrX2M
	 cRQwt8anOipCCv6OHA07LpE1L8wKdL+efHr2NvGkNCjxMRJavUvBydy+r76SoknmfFgWF
	 +1k1UWwqNgIiLqNLyL/W2M+JDxCZSkYQD7gPMlsGWn+G5HvwWx3wNmOle8P1CQFEPHhnb
	 3Gl1Fm5YKBcV5OrTUUEI/rw44BwLqY4CScNBNe9MqWyl3mJpimZomJuxkSDL5rmeJrr+N
	 HbnftEn9lsmbDXWDd9Yhi2hEZLpDlurG+c42QqMNyJXt9pcdorVtm8VKCNm3JKOAaYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795892332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=aD4rTXdsn68KfucIZLF2ArLa4ob32Rm7vZ+qOJ10wtw=;
	b=oFKt62ELLM3kkqkaquGDT1n9UOzVjw4K6evzSwU32eEfNU5dyP1k4NN71pmiTkdY9ymr
	 ix26nqEJE2o5H0wGtL+UVsjtqJw3KWFXvoYnY/C8KEuKzJRQdTpD34WWZ74hctuwSisSG
	 vBF7IXmM3QnqF/nZXDkaDfQM0T/CNdvPILxJWMVAZOkn0tbUhyAwdjs/iWNL5jKATCHqK
	 Q1cxAJdpH+TD7wPKEnXkUljHmC/aVYkluKSiH1hAH3472ndFFvPq+G6MxgnN2q0cOjlvp
	 OcuCOhLXICAmV5F5cSimBNFLjVr4uU2VbAzaGhYat+pySyQmYt5LCxMM7/PfrhY1gRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yNEiJkUZ;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A3ED606A323
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 18:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A3ED606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yNEiJkUZ
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-9211efaca89so38226976d6.3
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 10:58:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795892331; x=1796497131; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aD4rTXdsn68KfucIZLF2ArLa4ob32Rm7vZ+qOJ10wtw=;
        b=yNEiJkUZF8NDD1iTBeRHMVW9ec9Ny9X5Di+BtChgS7ptox/RP0omi0XOOqSPdc9/mo
         cABZpnauAlvTzGkvWdGRJHvwIuMXYG/nLwuBasbtWbs8MBsINR0oBPDtxIVrCteMZw4n
         kqaumnKtwSJmOuWnRCcoc0LrlKGA/4Z8LPvW9vZ03V5xFmy0LcG8JMkhxvdwoswjIUTO
         TbgK9G0jcbwxhIUQPvIvYrac2l0OkJjcPcZNyEB1a0OYjpxRS5XUyd2vWKN5KybnyCXP
         5Uk4SFqflT5X7M7XmA46syZ2TpYd/2jof6wbpfZ/3mXpXgNL5e2RHnAlBzMePRXQIueO
         cjkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795892331; x=1796497131;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aD4rTXdsn68KfucIZLF2ArLa4ob32Rm7vZ+qOJ10wtw=;
        b=2JI3yMVoV+pZAjMS7XAQPRkxAWiFLmKq4Hzq1Id5pPLFDJfoyGYB2sjrLhb+7DWcWz
         kWHk6lmpFuxZayTUrp4WazxUuNDpxunbrw4T505m3I6jTd8Fufyqw/HpTe0lfGEikZld
         gG8cfvLpc4ZkEkLbWex4yl0DHUvdXcarKd03CxgRMrnjlB1E2K9LuCJSAwf/hr/kj/D5
         +sF9kZNFtMS0vtk1aTsY+g2fqmdJCJBksOaYoew1hXYaQTJxnAEJvkDELKmc1XjkMTuO
         DDubxjXwV1YwGvkMlUqMbw0IL2UVo9UI+dCoWAZSxN65ns4TjDQYWUgydwxitCh+BbIR
         9Oeg==
X-Forwarded-Encrypted: i=1; AL+hErHcPh/TWOhBq2W7prdvYO2+7gMsh2XEEr0poqmjkiLBSRmXj2itL7/sOC9WGBloxq6uk7bVRRvVLanc5BE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+LfdnPeO3EvwzBEz/7bobU0iiMPA2bqgR5ZO/xUhegNjobcvCz
	dq0vKIBp6zJuGo48KWfTORPbBJuW3c9v9XXr8SYUls5k8cdMbs3J5ikn
X-Gm-Gg: AZFdTZeY1JIbZfmzj5SCyl2bnoCpmU8EqMl3NM4xlclTf0n7yaxOjuDpa8cwbVpV5XV
	2d6zpsVPWU+VJE2uTyS3+quqfzXMPIa5zOyP03gOL3EKFHxZwrYjYVYa2wC8d7kZmFpU4Y26602
	7IcLU3Bb3WU6PuH4F5WSB9w5V0bzjroJ0AgZz9sx5yowywJ4e/NtOl0ovgvzplKCeWN2yoftBvN
	7IYO57q8QmhjWSYKo8kKCkYzy4nEaMRErqeAOGWy3OitA4g9qOfsY3B/yfYTyqXM5lDXQF5DUoQ
	41mBQkGoJGY8siZQAEliWpECIexhhg6bcIQdox8Rv9m4sxotFHwm7Vhe8lZwt6LB/pFXJtaMeqe
	tMzYrEMiS4sDDdj7OLKcNQDRodUd+BSCov1qeWedk0RyWmhAnK+4mrd/D075lkBAJneUDHGMxmf
	ENW9ef8+jFf2Ukm1Uyf+wuxYBaWpT2uE963FsDio23kj3rjHJLudS0nDCi0Ww6UFpPSjiPIrJPO
	pFJKQjiGIu1e0Z7+ohPBR/9WP9v8UIGDe3JhWQWCsuOHZwGXBV10bxJTYMEBRdozqRB/YoVArEL
	cDZd34dkUn5u+UqUgHeK6AzjRb4MPHMfDt55/0uabGWF9fnlO2NWT57LX5kpQbXgrnJbL5ZxKQO
	zhKra9scAdPD801hM8nUplvzE7Hkbhve/p427InK8OrZl
X-Received: by 2002:a05:6214:4704:b0:921:21ed:f9d5 with SMTP id 6a1803df08f44-92134af8629mr451470106d6.38.1795892331142;
        Sat, 28 Nov 2026 10:58:51 -0800 (PST)
Received: from smtpclient.apple (138-51-64-220-lsn-2.nat.utoronto.ca. [138.51.64.220])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm249639316d6.37.2026.11.28.10.58.50
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sat, 28 Nov 2026 10:58:50 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH] staging: greybus: fw-management: align arguments with
 open parenthesis
From: Felix Huang <akafelixab@gmail.com>
In-Reply-To: <awqSwYyS4KWsxaYL@stanley.mountain>
Date: Sat, 28 Nov 2026 13:58:39 -0500
Cc: Viresh Kumar <vireshk@kernel.org>,
 Johan Hovold <johan@kernel.org>,
 Alex Elder <elder@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 greybus-dev@lists.linaro.org,
 linux-staging@lists.linux.dev,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <D7833FD1-FC74-4783-A24D-9DF367912EB1@gmail.com>
References: <20261127-greybus-align-v1-1-4c096948e389@gmail.com>
 <awqSwYyS4KWsxaYL@stanley.mountain>
To: Dan Carpenter <error27@gmail.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)

Thanks for pointing that out. I won't be resubmitting this patch.

Best regards,
Felix

> On Nov 28, 2026, at 3:37=E2=80=AFAM, Dan Carpenter <error27@gmail.com> =
wrote:
>=20
> On Fri, Nov 27, 2026 at 07:24:15PM -0500, Felix Huang via B4 Relay =
wrote:
>> From: Felix Huang <akafelixab@gmail.com>
>>=20
>> Align multi-line function call arguments with the opening parenthesis
>> to adhere to the Linux kernel coding style and fix checkpatch.pl
>> alignment checks.
>>=20
>> Signed-off-by: Felix Huang <akafelixab@gmail.com>
>> ---
>=20
> You're working against an old tree.
>=20
> regards,
> dan carpenter
>=20

