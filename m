Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796629598;
	b=JSdPooIvaRe283OwcDAESLcIvYNo7CBnYu9Vy0jHjLUy+sjuLKqp+1QHNMh2X3jY8imb
	 BuCuv9OnUZ5aMulhQqSeOXwOuP8eMcrHLlkmqEkcaGrCsdWoBwAufjQKvA/5T0fQ84l1r
	 EOfucuww029N7SvC3aOYWyrhmtDD7aXI0D9PPiNd1ACFyyoYAiMcSnYsy+2ybDJZYNBCm
	 xC51u8LSIcnvdRD97KlGBfk8lzfXAfj2oni4vfYeq8Y5phCtPGAFL2DOTrLYSNr63Lenu
	 1biLPuTQJqAITVr2w6xFwDwzbwHgiGUuezLBv6PpMZejO9qZHdvTBo55Q6dhkbDGJcw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629598;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type:Content-Transfer-Encoding;
	bh=bdt39JxbORJc4a6ryG4th3ZJLu9vfwe0W5D9uxyRJdI=;
	b=FbcYn4TFAxGcCqeQf6bh7sV6btMCQF3zz7HwUl+T1MyTGH7DjBJXNifSnTZ5irWaHYXY
	 3U/ePXn47I1YwY/eT6g/igRY4GZN2CzPbTo7SGRA+fxEH3vJST46JKF5mGsWXGfXmQJ/P
	 SwpgDo9dEy/7CxszNOXEnN4CRGBCcrbEuzjwLsY4mAImNEyEHsiIyUN2NOHiClUYmG9o9
	 XuFWAAT/PR8Fv84NN6ICWKviyiEk49P+ScH4uoEP+PJgs5o/HB/Vm04GD8Tupvaq9blcj
	 DA46Da2rhgrIdOVJuoaWd6LuUXSW6eIHOZggLd+z0AH6bUTnsresxxoE7NfJlHLNylw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fA4u79F1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80BA7606A333
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 07:46:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80BA7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fA4u79F1
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3b008db1662so25220661fa.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 23:46:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796629597; cv=none;
        d=google.com; s=arc-20260327;
        b=VbPdT8Eoa/zJ0cBx2eoPi0vdi5uYJfpeyFxI3Ou1b8gY0DTpgghb47FSCeyNsBXrmV
         l/EMYqo7NTvh7ZVFcPZnuTwY9HgZCJUp1xDex5gPCxGkeMriQv0ylNiZR7RGfXIX3UAH
         bBvFQ51gUW7r/S7JRI8HBg4XN1jM1XkX5or6C/RzUn0n0/JiJZbZUrps/nXfkZdST5xN
         IDcd4ZS7y7zLyg8HOsAw1WnNFrtkKm/PYyL37OtdckOoCp1jz66OE2V/5+/F7Fl8dqOR
         JACP+UAW1W8qTyUNqZ5yugQa6vW9vxNRw44PJJzlM1W376e8F5mtS2W3Yoh+z57hgE02
         Pv4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :mime-version:references:in-reply-to:dkim-signature;
        bh=bdt39JxbORJc4a6ryG4th3ZJLu9vfwe0W5D9uxyRJdI=;
        fh=FeB2e+vNTnLhWpQRnRv8C8tSWC5DYBqtb0mxLnYLMYA=;
        b=VWO097ZQWNgprpdYrBOQC0EaoMEe6w9JB4nC18Sb+6taAAE+UX4XGBkGH/DWK6SZQM
         eYKnMwQgcI8e93olTUIskwFi/QeOW+SH7ZsSG8NNpCm/eItVc+Z+aEQaHUUFuAyj3Vxu
         H64jpNmtFhi81EG8+QpIMymBvNLkrY9Z8PxOS6PShs272RzZNmuyDshP/+aRn6IHGTyH
         RUb7kulvY/IJvUK//ay928+0zk+L9zoxUT1tU+j+Urn84HUknlEmVZuslKFJdqvFsVw7
         XHEPz0j4bAMiN/FcXF85JCHQJZ91c/MprWwTzrxzRHYlCIj9aRqTNY9WV93HHE75F4Hw
         MiCA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796629597; x=1797234397; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:references:in-reply-to:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bdt39JxbORJc4a6ryG4th3ZJLu9vfwe0W5D9uxyRJdI=;
        b=fA4u79F1ezOxJ3rKvmTkTlDKq7UWFRwdFHHukBFIHtCmVXcv7kSRyFq81T2YoBAraF
         8TXUwK/gct3RrGA7sTjRw7sFFFLMcqvralFnBUCcHtZRMETE9oPPCdJZENYhTsG1qb2j
         3kVOOM84Y7HoYxhFwuJZCjVvFbGKejS10hpUGaWxfFHYctnhuSR5vi1nBpV1zz1v3Ajk
         eeealgnJM3MbNqSepi+U1ikeCDEu/GVUk9xFSIWOKGLh7qgv2VI17T1dc2Jz46nnkvCj
         XSc5XlxFwxYTbAFuwiLlD8/wHnSUVZx2vDoOsIf5RsdwVHQWYpVO3tMHFBZzuhVlgs+I
         Rawg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796629597; x=1797234397;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:references:in-reply-to:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bdt39JxbORJc4a6ryG4th3ZJLu9vfwe0W5D9uxyRJdI=;
        b=eXKWVPNKhA3PzMKR0JHxTyF8UiwmuTDSfnTR7Vt1b/OZonGuPHD/Sr1Fe3msEVhLm0
         ioM4Teyd7+uj4XAHRKpI+kpFmN3tUSJ+72D7fV5+k3Pt75DeD3d2lJfaORlPjRcZqoUb
         clQW1nl1zhged6dpgJ+VhUBMlC+VePj+YChSCgSYg+dKZaED6+VLvjOCppx5KpOI8HWG
         RNCcIE235XD5Oaa7u20Ob8rWq8dW9nP8faAwbtTWVFuEO4AuS9xOiCYrpXw7QMw++os/
         xG4Cr+aMFDNF8dj846yXsPXiFoUKzh1uR8p7lJu1KYCP9h5pE3UsEaLkgzua6Kr81CKS
         xgxg==
X-Forwarded-Encrypted: i=1; AL+hErHvljIL1UrmQljDoBz8gh96V666Nh9UQ9VPOyTZVGhcIeKKh0Ev2TdLS2EoWV0heN4+aoxGTf3jQkxQN6E=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWSpHIsSIMYgX0fJWEuFIdqwFi2fcicIsOIZL4Ada6G0gshXtZ
	KMwiz/nFS89wU/n0gHj9BTALVq2bu2S7wdiJK7F8WKuL9vJygzMfb+NUoZL7zsfcKwg8tpk6xFs
	hnQksXyvPDOlSUZe1Sj6qf/VHbeTF2Hs=
X-Gm-Gg: AZFdTZfYpSV/2+HbajYl9zZp6UtbpATYFoUgL1WTGhJacLvIPhLfxP59cExI7oX+YF8
	X13+8KFBtvAk9DVwQbllFHVYi+qIKxDECxYn8AzGQBTSZTqGDqVSjo/WYwk29XzCKmVYGhQsxz5
	UUpO1vAUvuiMpvUmsVidYN4XBo11GtW0MjRZrpI1euqOaB5S4A3I7tEFvB5udFcmj2lvS+04h43
	3Tvjl7RK8iTZbGQkmxJCCsG/uKXosWiNV3cvwB8YwRs4pWlbv1DJFHzwOWilkFdLaLfn45Gr9xT
	guO1MuJCkU2xEy794XUlXn2+R+iHY7UlfQsi1FB9II/YCHOd/9mvy0RZpH3Qf/HdrHRFHHOXOnh
	YUqBo5ezjhX42dAY4jmLZauROxCWr9F3au6yxsIk67jVqNulk0Xqpj0TJb+4wKNGk4MhzyigoRm
	/sPNK6gh6GgRoPgYKV
X-Received: by 2002:a05:651c:514:b0:3a3:61ec:43c7 with SMTP id
 38308e7fff4ca-3aff0ee68bamr29162941fa.24.1796629596508; Sun, 06 Dec 2026
 23:46:36 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 6 Dec 2026 23:46:34 -0800
In-Reply-To: <179661713395.531324.11436943405336457859.b4-reply@b4>
References: <20261206-ov7251-strobe-ncont-v4-0-f4562c3cf5b5@gmail.com>
 <20261206-ov7251-strobe-ncont-v4-3-f4562c3cf5b5@gmail.com> <179661713395.531324.11436943405336457859.b4-reply@b4>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Robert IJtsma <robertijtsma@gmail.com>
Date: Sun, 6 Dec 2026 23:46:34 -0800
X-Gm-Features: Aa3M54owa88us7lbCLb6PNYKKxG83XfD2PYh_LTmbZueXpvloRAq0pLYGb-YYII
Message-ID: <CAPcTEm8yHf2Rv-98TO_xcgkzQ-FFz3B_GZeP_DUqzfCz-fDLcg@mail.gmail.com>
Subject: Re: [PATCH v4 3/4] media: dt-bindings: ovti,ov7251: allow clock-noncontinuous
To: Krzysztof Kozlowski <krzk@kernel.org>, Robert Ijtsma <robertijtsma@gmail.com>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jacopo Mondi <jacopo@jmondi.org>, Todor Tomov <todor.too@gmail.com>, 
	Daniel Scally <djrscally@gmail.com>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Antoine Pichot <antoine.pichot@gmail.com>, Dave Stevenson <dave.stevenson@raspberrypi.com>, 
	linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 07, 2026 at 05:18:53AM +0100, Krzysztof Kozlowski wrote:
> It's already there through $ref, no?

Indeed =E2=80=94 endpoint already references video-interfaces.yaml with
unevaluatedProperties: false, so clock-noncontinuous is already covered.
Thanks for catching that; I'll drop patch 3/4 in v5.

Best regards,
Robert
