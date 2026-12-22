Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797968966;
	b=wcv+l8c/dJzjl54IAjVKcufugxCLcjVq/xEs2XmPzMLx5A5uNVljc2vB3hRHJjtOx0hR
	 UVYy/I4s8pH3yKfRh1je3BXbwyXjWDVOA/MGRG+/IfBXqmEUJMzx8FWZsQ4fflRE/42CZ
	 EPsgmas8H7nAeifqMM6GuAzfFRGMAxlWnMjsfV1DF8/yvyiKqyahd8JQmUlPfGawf035R
	 EDej17RXMHoNyzqA29HlEq8FEBTq7IIKNMcvHF3bxtx5LF1nfLdexsRVdQwIf0q2yxjZM
	 FNHgLhF0q0ltLR19gfl2fkE26WhGz1Rk3byG26tipTs7yiQmnLE0fGbU2G4drF9GaGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797968966;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=IUlsoe0zSWiopiKhN2vK436arqMVl+QFpD2EN189PsQ=;
	b=3seJTd2eZisse5YADn1geAnZb4O0IgdmZPjUU9GssAas1q+eAVBNH/KW3YwYDJYU79ly
	 nDIGAsXfoLLucfV7pLXMqY1DFTH7VnIAwI3Wjp2immH/q0CrHjavredBvHKNs6gctqvSf
	 zj/DHQpbhppwRPhfwcPANmYNBCLR5DxavFAhZsUvoOVq3tZWM8ApglamZlkdNAyoBvE6r
	 Ja5nWsnQRt4OCh5zQimdAkG639sfFfoM2wqnNAUTs0DjCKCTBVxuiMm9WSc9rkHvsE5TD
	 0oJSuCH7nvSZaGEPcgt3iIvrYgTMyjUPjgzojtb634JtJT3p8MHDz6lsGvH1FrfoA/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=QVM7OI5V;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71E6E606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:49:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71E6E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=QVM7OI5V
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6ceed5105cbso1471556a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:49:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797968964; x=1798573764; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IUlsoe0zSWiopiKhN2vK436arqMVl+QFpD2EN189PsQ=;
        b=QVM7OI5VxXp17ZqsTS/Vp6t64EP+I2JkZKIMOMPEdhCtpR3XO08TV7VlWnZx0TpXVg
         TyRW4ZwwTZ08SQhJ3RPPrwor6h3sZxY4CmdOVqkMdQw+95SPjv+2/WLKEitt6lL2vtnw
         4iEmEFMOVYFeWPSAdtSloJbDDOZAqzFAp5XQo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797968964; x=1798573764;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IUlsoe0zSWiopiKhN2vK436arqMVl+QFpD2EN189PsQ=;
        b=wZnK8DBFFfInJfHR9hsscKWhgBnDbdEVEhszHjpEhMikdgoSJHjvNwlHFfoxbu3pEs
         dStCicOHeiHgjQztu9FFvS4xVk+cA07pBmZyCzFkQkPjHcGjWX+3jNM8gbws4XUos8UM
         oGLc50VvZsHTzcYTxUf4FvvO9aNENxRDlkgxH1Ekng9ddg3P+y5H35YDBpB6S3oSvxZg
         RCf3h2vnOA74wqChM06+OtSeyc2vlnmOpc3+277cNyAHTWolQq7tvDzC1yAtEJ8bWZ9V
         u24nqGP1jOd1S2lQ6Y7i6EJ0SypTzKAvHyXY8IrPfYEF5LQQNR69Utl4vWeVc4rqOiOQ
         81IA==
X-Forwarded-Encrypted: i=1; AL+hErGGj+obZDFo/Xw0fm0cLUpy6NZjMfkYnFmesDTeJr3Nw0lHVatcW2pc6osIk4UWI8zJOqfyqHU2s9WJ/MY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9X6YWhX/XXir+mU27hAhzqg/Av3etd6G3uOqYAX4eheHjHrKI
	Hpo1lDNmN+Zk26UxuxqRa/L58L5AF654ClAyA5c/lCzWzLh3LEjFxueXLHpzao5bG7iVflCgyPO
	IPchbkcM=
X-Gm-Gg: AZFdTZcELWFFTftBtXDmnA1Z842m8zPooRlYZkV6Q85EAL0woLNTnQun7ew0rFTdJt6
	Yj1VCuazX7ABk26ZpubIKSIFAxPCOAH3gWC9gS7L7IO8CP1Mw/P45MqWaPaXMsi8KO+gIfXORuA
	/0hMGRCtHV0GIcxZeZLjyfNLjheVK4zdmgIt5z054ECdDU0qVOU1+OwF5vVFpcIDenz8G2EVVym
	+KpN4rgXlV/ZSggwXin4SZQ4YZYonZm+paMOcKN8SiWMwt2Lm/5FtEEtoQXuFmIrc2sATeToCgO
	TF3KIgPaaZ8nhTtzruNLS9pbPbvFIELWAMtovKfDwEc05xkWLWO8ZhbnRM/g43BLs3/ILN9ocWN
	2kMtfBkUjKa0qXORWowMEAJ4TVhc5u0vRuCdUqYya29J1qGgVVnTYCyoTZSl0RaYg9OT+W4YNoW
	8Ild9y3SN2/0OOaCo3IumXjWIGubtRIO7Z4d68wfxLDweF7CYJKQ2Bqc6urotMDWP9zlJ40Uaqt
	n/dPPXjDblvI6Eb6tAyG8epcHnY7a5T25sjrQaDYJZSyRuiD2tXuRMF7q8jbHOQLgQHqCkMfHy4
	y9WcydlXCQA3cDmhMlnqsx5IfxGHTbcSxv/Ao7f61TVXVRmUK0xeyluwxOBmcJDS9KnkZZGxcWQ
	8FsLApg9kjKpIVVWlt+OlPdzb
X-Received: by 2002:a05:6402:501a:b0:6d2:1dbf:49ea with SMTP id 4fb4d7f45d1cf-6d2ffabd0cfmr1765121a12.11.1797968963766;
        Tue, 22 Dec 2026 11:49:23 -0800 (PST)
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com. [209.85.208.46])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce44827310sm3121765a12.24.2026.12.22.11.49.23
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 11:49:23 -0800 (PST)
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6ceed5105cbso1471539a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:49:23 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGZaw5qlDRoH2thpVH+dCnbaOS9OTQr+aYrGd4W/LLmQnGwT1w/9FLxCrHqc4TVFnRNJgiDXYZ0QCzuGpo=@vger.kernel.org
X-Received: by 2002:a05:6402:2b96:b0:6b5:709e:2196 with SMTP id
 4fb4d7f45d1cf-6d300d11787mr1716188a12.40.1797968963055; Tue, 22 Dec 2026
 11:49:23 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219165855.4e4afaee@foz.lan>
In-Reply-To: <20261219165855.4e4afaee@foz.lan>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Tue, 22 Dec 2026 11:49:06 -0800
X-Gmail-Original-Message-ID: <CAHk-=wgkJXcdv=KDdv1nxmm6AiigEB8TjNA6QBV=0ZzdGigp-A@mail.gmail.com>
X-Gm-Features: Aa3M54olevTZDuNjsbDOiccvnBjX56b15sNYpxbVCZm9lrGq2K2Q7UUR21DfVWY
Message-ID: <CAHk-=wgkJXcdv=KDdv1nxmm6AiigEB8TjNA6QBV=0ZzdGigp-A@mail.gmail.com>
Subject: Re: [GIT PULL for v7.5] media updates
To: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Linux Media Mailing List <linux-media@vger.kernel.org>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Sat, 19 Dec 2026 at 07:59, Mauro Carvalho Chehab
<mchehab+huawei@kernel.org> wrote:
>
> Hermes Wu (17):
>       media: uapi: it6625: remove the driver-specific audio controls

More notes from my trusty automated side-kick that I decided I should
try to use this merge window...

This would seem to potentially break user space.

It seems like these driver-specific controls were new in 7.4, but if
people notice, maybe the *standard* controls should be back-ported to
7.4 so that you don't have people who start using 7.4 and then the
controls change?

IOW, maybe asking stable to take

  4ea8c13d30f5 media: v4l2-ctrls: add DV RX audio sampling rate and
present controls
  2d80995a1329 media: i2c: it6625: use the standard audio rate and
present controls
  62dfd7c0e599 media: uapi: it6625: remove the driver-specific audio controls

would make sense (I didn't check if that's sufficient?)

              Linus
