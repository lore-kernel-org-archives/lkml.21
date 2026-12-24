Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798133824;
	b=IIKyLlcLuGegQCtXKzqETzZLjTbdu4uFIMy6SHg2EbDQCsX7zhVxnlPD9M3vGT3iwN5x
	 PDSAUlN7Ye4x8PuqqSXaZBZXTSD3u49YC6GCVEZks9gkl/fTz7N/JKL+TVG573CUZqBAV
	 pvHsjZ1Al5lmdNth749aqiUYQU7RD8GX7vGuk4kKvIXQz8CxGW0EXU+j9iHeZfQ17VruO
	 Di/BPctSjNMqQAe68FOWDm2P9770Gb1PrNi/m9yhC8GymWtHPK8rYSXLaSUbaJEwcmEFH
	 qFY81YpqobZwB0C49PjwjIoZUTNPy6HdCwtOiN/M6P7xZMBtR85gtq5cbAaHBCBtvJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798133824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=YueAM0wY4+VmvtdXedInkZaVavd/RB3m+NmJeMRAroo=;
	b=m5VOgK/wKVfg6oVoksHpIe8+83Y+BxBThLvH5ijI+T4OuxQ6I1XXUmZY1xs+Phy7aTi4
	 BNox773nBSmWDIw3nXMF9CKS/SVqOhqq5u2aGzi3pZ9P7ChFYcatQqvRPZIlUOCVNwa+J
	 yr3NjGaB/U7VdjH18DNHwWv1hnNGDTOzLXRVsKNcZ7j3cBuN9nE001+XuqNBr58365Kht
	 LP9+0ErzCwYH8uwpAdTeilvPqD/P4P6kN9cbAxej+z335HzII4L5cgHq6kD4K9vRXgblA
	 sklWrOI8odUNiXxRU/2A1l+Q1s7OQ35Tz7IjoM3gHtQybEqsvXkYyffcUpCvrYpMfCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="AqCl/ToS";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98B1A606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 17:37:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98B1A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AqCl/ToS
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-681e81eb8d5so2555191d50.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:37:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798133823; cv=none;
        d=google.com; s=arc-20260327;
        b=DzRFRU6tklTAfD8AZO6g/wWIHpaaABLKw9TEvhVFv3gn4o5oi1KH4dgNhqYfgqYuB3
         rJ4xKmTk62JD5xmT0ya1YzteDvgZ49TY2GTDG03ESekhpgwSpzRkAF2xsnPcf6WDGwgD
         ED+syikG1Uv0PLdTS9THZycb7sH0Z9VkqmNOB/iUTRQqDQMdjR19VGKm0q4zi14U7kuI
         PgKbAluHLZvXxmU4SrtNUH48D100jf2oXLAiUAu6i+IA/ERXo8uLW0Xtqud/4MgVdBqV
         qimtqb7YAS0nyi5QMukJ4DZ/GBuj5EX9lYgf7ph8ZoZkMrw9OAKGDynw/AgUEFaLmgoL
         Xqzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=YueAM0wY4+VmvtdXedInkZaVavd/RB3m+NmJeMRAroo=;
        fh=1jPVXMhwI+9dJeSCpP4VeiqUrAVshv6NWAlpzk6z1hA=;
        b=KcprScAIwafOuWymoA7Koj5WfKMkM3khDeNknGgHsczQiWeS+5gEGQnXhHkMGlf5Qj
         w0hhHrX0X9laaI/p7UK6+8MoJEFuApYC9gTaV7KHNNnkuCt1Wlgt7+oHbvM9/Dk4KE/s
         BWqWXB1HFF53OzqAey1gLgzWS8DzRoCmlIJZm0pqA5Mx1UFbYXjBWbGYglbTZ/hTPys+
         ++eMp8veEVrIf/IavskAQwSvn/yKBR+a3cfmr3WYhsQexGRGUHdRuqmDtUBBz1F/h851
         u5WlC7D7fIg1Q2oquTBSdfstxqUX5BgmXu3vU0M7ap5/Rf1PQR7AMizg9TyUp2c0+mgO
         +9KA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798133823; x=1798738623; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YueAM0wY4+VmvtdXedInkZaVavd/RB3m+NmJeMRAroo=;
        b=AqCl/ToS7RTBzYmUs3OWZaBUC8QSLBsZUMxbpx1MhTzvkzRWMb/RqMHNRSK98r+TUD
         3sVcStiUhSFw6Mxkd5Gf77PgGYD292YGZvw4ibbB53wEco5ZEW633pRj6LSWeYmSR9Y6
         Sh+bTNbYNFZC6TEscVNIXvriiG1o68cQ1NvMQyUxebIuj5NLisBh/D2IaK5b+//7grmh
         nVw4gzms5B/tEB4vd+e/DLDuNJN2KR4HkO1Z7WrAU52YkQlZKQ/PSZT7J+LwOoGV1zbB
         JznMSDUJnMWutmsCUuKWiRY2tS3CHTIVXcGA43EGNWK4OFmyWwpGyXbmnONWh0toZDol
         BdGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798133823; x=1798738623;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YueAM0wY4+VmvtdXedInkZaVavd/RB3m+NmJeMRAroo=;
        b=DhTnZJn8rkFK8TfbT+GtIKfbcgMaFxJSqDa7h8AEe4Bhapjh85zVps3ScYoPo7h6HL
         nLB+rdLY6qPHLhD5sO1FFI4/AQWq5S4yhUToMzDm7q/LVomc+xAoOJlF1rzEOh06Zs7c
         C3L9L470DEXtpAZh2Zm2ptA/q6wSt4mRaQ786F4Ddv9zYgZHRyRm74yZlGnLrbB+yPoY
         CT8XywNuX0bho10OJPm4mjD6P1ifmSLTifGRThTmZpQk94TUzc9M+ILBqp8bto8YSKdb
         pT4FnPLaw0mYdHlclpRcFsEFSgwW9hUw3p4Uy2q8QoCFRuiSSjLz+LoReY8EnBwcFNJs
         I16w==
X-Forwarded-Encrypted: i=1; AL+hErHcMW2khMGDsaBa5bNdRBfTdboV44tDIM0WB7TNpZ26OxErQJsf1PXQFmK5wopKIdfcr7F6Ef1AYCdNUd4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHexjgwNQL/xVLUx08TlgsDGuXbKP8qZZ2pMhd0AgFY+WIu46pn
	fqSBxS6QqWo36gbxEBwyZgVjGQhdpQ4ppjrzyOR3axwQwN47tSvDGifN8qBjArijrSevUgFovcq
	kCwNfRWTUw/PQcHnB/9IomkEk1rXWU4I=
X-Gm-Gg: AZFdTZfu+k3SfB+PQZ7abBZUG6GClHn52zx2FMUPPwyfEAWSpD6fgEqfMdqLbyVTAhH
	6SfmtDUXusbAnYLYOj9ou7CMxupIbPaPuytsZmEjhtghJqZHQUtN3EJ6eMhpwbk/L6rC8nBu8yD
	xdzem4a8FyY5qpe6BDPYdK8wTdYcqhSWvDOf/pyqMYpBCIKx7AfBtsLJ8k+AMWeNqLf3uJG7vFv
	0JIG36NSmexG96kczUyAy9YIMLGTdK4PABlmZb1mTAMBpya0+jTbDBWbNIysgR/6baw+aZh8YdF
	0vqoUjyQ2JgA6JgcbBHpQJ81v3l2Rd0ph7OIKWhTMJzi4ZF89G/Dm+BLyhOiZmiRV14WBBPCVQk
	OmKoyzLsYJG+vkZqa54Y/aVGc0XXBCQpPLwBvdBRixIokwQQ1i5PJp36N5231BEtBn8cR1AD/Q7
	Pulei+pqo+1ULPX/48ac9DRRc+ItA1Nj+XogijBoGUFZlmcFNdpw==
X-Received: by 2002:a05:690e:4104:b0:67d:b8a9:2574 with SMTP id
 956f58d0204a3-6820eb1e9d3mr3276503d50.20.1798133822702; Thu, 24 Dec 2026
 09:37:02 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-feat-lenovo-wmi-other-fullspeed-v2-1-63d0446ed3f1@gmail.com>
 <20261224000739.19686-1-punnaysharma805@gmail.com> <20261224003042.1493155-1-karpenkovladyslav227@gmail.com>
In-Reply-To: <20261224003042.1493155-1-karpenkovladyslav227@gmail.com>
From: Punnay Sharma <punnaysharma805@gmail.com>
Date: Thu, 24 Dec 2026 23:06:51 +0530
X-Gm-Features: Aa3M54pwIv0ecOypEBa8n6kX1ZOz-XpdJSDFmSdsw30q3Uh70WW12W-E3l-LoAM
Message-ID: <CANw-i3k2Zor7YM81JYo-XiczKx6unjhM47BU5FiugmCtQJhCrA@mail.gmail.com>
Subject: Re: [PATCH v2] platform/x86: lenovo-wmi-other: Expose fan full speed
 via pwm1_enable
To: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
Cc: Rong Zhang <i@rong.moe>, Mark Pearson <mpearson-lenovo@squebb.ca>, 
	"Derek J. Clark" <derekjohn.clark@gmail.com>, Armin Wolf <W_Armin@gmx.de>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Hans de Goede <hansg@kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Antheas Kapenekakis <lkml@antheas.dev>, Aditya Dash <mradityadash@gmail.com>, 
	Guenter Roeck <linux@roeck-us.net>, platform-driver-x86@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Vladyslav,

On Thu, 2026-12-24 at 01:30 +0100, Vladyslav Karpenko wrote:
> May I add your Tested-by to v3, noting that Fan Test Data was ignored
> for the test?

Please leave it out for now. I will add the tag myself after I have
tested v3.

> I will wait a day or two for feedback on the warning and CMFT, test the
> warning on the 82XW, and send v3.

I recommend not rushing v3 as contributors/maintainers are not active due to
the holidays, so I'd wait until January when everybody is active again.

> Yes, I will send you the LZCN45WW DSDT and SSDT tables off-list,
> without the MSDM table.

I got them, thank you ;)

Thanks,
Punnay
