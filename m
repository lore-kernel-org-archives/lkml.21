Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798586392;
	b=Q9Q5KSpg4HPvZipzItqnqEDNnxrVTqgkZNyGKas9/nixm1/IYUY2Mi+u5r5g5nZ5bPBY
	 Atg02fpvaJh2SuoRIQ3qHBSlTv50aETymlNn9hGnh8LN3DK1rKPKciQ70YMSh4Kw1LMCH
	 cc3rQk+uTxw57feG6uXS24Bo08tAVHa47lw1/BbpDo1gB/WgWWaKjvWy3NEuS0R7YE3wx
	 hjVkGskK7/aPpw3uluhhQXhwr9shiU4TgOAFJEjBPSkwqMpMkG9AeaqaCePklQLQV0tJj
	 gi42zmEbxaPIW6q40zoRWMfK0yO8cFk1MD/e/P8HX5MZwbxmtQgg+2FMnKjIkPwSHOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798586392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Qn4iwlILvshkn2NJgvUlQPt7vVk78PFbAq4IT7cQU8Q=;
	b=cPDpY610+fCL2I/Hcxpg55bN5b48oejHNB/yOdvgroli8hvSt6Wesa+E3g+0yvq2Ri26
	 rvplM3T/hRAhQn949quKB15A2jvNvp4t017xHSdAB9m73GZLdFD6SDqugo4ZwNohhWaBr
	 AEpRTQahM71XbYkRTCH2pQ07UhfVnVqX79ODB+QQci9GcDicbanW0qn59t67Nu+naDneI
	 f6l1SpDpvQaJmdFpEW6C7aMIV0gLhNOoV8fgr/XzVdLn/BWS60fc0jKGeSvT9ZL5361kN
	 Zy13xOSzyvoXMkWwyCcNyGMhV8NtvatsO9TLD5umzTgmwVs/TJOTF3osoaKiVVTu5mw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WIZocJHQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91FED606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 23:19:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91FED606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WIZocJHQ
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4f1506ad89cso2122920f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:19:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798586391; cv=none;
        d=google.com; s=arc-20260327;
        b=hGSFIgiZz6ZQPuED5e30N5MYd5OJ0odgODOS2XwAZvJTKkT32BDjeZ5k6V089R4rJO
         XEkxNC/jw86X8veqt1zEM6x5qlXuARCL5kKJjI9iIU62XkGJIpXdADGAMVOAt864ti54
         sM/DYQbKcoBbpUFquISozYLwEsAYTHYR0IGB8QQyB90T1gzrEvMo8rZAhcyHLqdu291t
         jAoq19Ib2HVbPiN1q/FxbFDMQDQq65juX6SUIbuNb4TviU5KWXvSpgZ2LSy6qtzKi76P
         fTelEDVkJ4Rdel4GcUUc9TZ+1ewhSk3uCcGNFeJJmad5cxQAyHYhEXDRy91Kv/yZz1Y2
         6l4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Qn4iwlILvshkn2NJgvUlQPt7vVk78PFbAq4IT7cQU8Q=;
        fh=IhbIcMup7ps3snFjei1GDUmNn+kVrQfhayKeM1w5KGA=;
        b=MyOI9CwjFpLenTq7PO9/qwRoZN3+j+/bCuEqbShmWP+mIXYECHiWUshufQ6OCQjcCu
         L35hmIdMmO6s6Y0gU3cncrHLK6M5fN/vAec8NkmKp1YCNptzWSm87NS/vQiVNaHvmkAX
         wi8jhERomem2oVooJguZ4tUt1l6hQtdRe7ldu9RbkZOPCXFbmT0dmpJNPLpjoq4EbUS2
         Z9ZZgA0DdoLZecMkw1ste+/XlFwVJAFYKCygYFP3rmJoCqmgkT+u7vFYPFksvRVkwrlk
         7WTBf8dgeUPO4vKgl2WPjYmk+V1NuoPXdfSvxhtRqLPFeVbhiy4bmC3KhvqIgMQi4ZOz
         IqcA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798586391; x=1799191191; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qn4iwlILvshkn2NJgvUlQPt7vVk78PFbAq4IT7cQU8Q=;
        b=WIZocJHQSywIpESptrymTp9jsK9Krnkg/UEpd0WaFdHnmlfGgjiRm0+wF8hphpYuWw
         +1mdlJia/TuRDV2x1aOa+h4iEOTug1FAI6Qr6bIcQsVM5mMS7ZkgmP/qPsTbnXQOLPKd
         e/JyR9Oe8tfvjUBJholNuOUmbUb3QrI38HgkKpSG1zRqxkBQIZRF8xseBxj0yRExyWTa
         ve2+2uO6oZ0gdyqw9LZm64ykJl8vwV1qW07mBoY/PTwtWfWHizQGFAr0NARsvWSDyq4m
         9/vgy5lt6bj4xxUasggFJ7MYhlyRJAkrb6kUOIKrzWh8NikNUkW/bTzMyzKHV7uCElKz
         rn6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798586391; x=1799191191;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qn4iwlILvshkn2NJgvUlQPt7vVk78PFbAq4IT7cQU8Q=;
        b=g79XIV7GsK3ByRkGe4r8+i3DaIcPwkN0iKFPyPd+OJ8kEjBWFzYsaotuDFwz5BlGd6
         7RC5XscWcvKIuqZ/RPr6e8/7e2JiYSjrUsxvqENB4kMxUMJ5gF2h0BqBk5cw+dVPc0hi
         gUH/hwrczVcjM3V4L4oyHKRpU51teDptlzwhCib7A1eqQZAI4mKU96qoePq6fqpV/3Pt
         DdytpKYvzLtMi6a71xSfgcC0/lNbd0LlkdU6KJ3OGVUSfNPv3pgts2u422wTLgKJlCBq
         J+o8QTF090fp3YQaIBlvZTL34/SNi6jyuIIf5gYAXRtSNwyMaAJhDJkcWB1Fz35vFUZp
         BkxA==
X-Forwarded-Encrypted: i=1; AL+hErFnQm7NZMQt1Yk7v4G7jbK4qmScKTCH2Gax31bXzJsa5Qo8JePutJqnRy07BdYL2pIYx25W0pnymqFY0qQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNYfm6f3xN7pjGRtGK1QLFNMHCHkmjd4NSDlV31KasRtqeZjdC
	4y5oQOZ1ddsxnFC8VGIuGOG9rhT6v8+a4POKb/JA1qOudjaawxfqGEEaGC/y4nlVW45OOia1N0t
	aW8GmM2kHGMgOBHm0u/MlUVYKr0OewhM=
X-Gm-Gg: AZFdTZeEAxLCkyQEtu1m7flBKXVCehY4tG+sKltH3qmqsMSxMtVseOJXAPQzaVoe5bn
	vTTQmjNc/KIldo3vWbjs/Y5xoAGz6FoEjDCcjah3trak6wEd9JNSCn4rEL9d9bktAgn771+cYTK
	t6QlUQcWF9l5UugRZcgZBPQL4TIsoVRWgkwMZRBTLyTbenAeDbrXw2ci/0Ps4fktPEm0XBCLjrV
	Lr+VBNj2SEVA/MJ2maYV9VJRjB2yNOaLriyvWUwQwksrPWcxn9Bgd1X1UooHSIux7HkZWY+gSR+
	QviVXWmJT59VKjXMWZkDjJC7yElHPJyPKBLPkVO+/UPbKJmmws4uPTapUlAyeSJqigC7I5W/Sc1
	5qUo+DCIgs+EIbog7yTt4D+A5JWblpC6XOx/hCLVgHa4UJXXQ1qGGE9M2HakwMr2EnM0fPQ7Bwy
	nejlP0M/w+zA4NKjVbXaOFWR8GDocorn8Rvvdx
X-Received: by 2002:a5d:5f56:0:b0:4f1:5523:1c3c with SMTP id
 ffacd0b85a97d-4f155231f33mr32161834f8f.53.1798586390754; Tue, 29 Dec 2026
 15:19:50 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-wpan-v3-0-dd4004475a78@gmail.com> <20261228170358.1d82cfd2@kernel.org>
In-Reply-To: <20261228170358.1d82cfd2@kernel.org>
From: Wong Steve <shyckless@gmail.com>
Date: Wed, 30 Dec 2026 07:19:38 +0800
X-Gm-Features: Aa3M54rtN5979cFC_FpnloNgPIyq2O8KOWUIaBoiE4zwt5n3K-Ftb7WVGE4uzBg
Message-ID: <CA+X8Sdi4RCei3c1Ckn+9QTWkuM+0qZyvVP4Dg_YX1Sf=1A0KQw@mail.gmail.com>
Subject: Re: [PATCH wpan v3 0/2] mac802154: Keep starting and stopping the
 device balanced
To: Jakub Kicinski <kuba@kernel.org>
Cc: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>, miquel.raynal@bootlin.com, 
	alex.aring@gmail.com, davem@davemloft.net, linux-wpan@vger.kernel.org, 
	michael.hennerich@analog.com, linux-kernel@vger.kernel.org, pabeni@redhat.com, 
	horms@kernel.org, edumazet@kernel.org, netdev@vger.kernel.org, 
	andrew+netdev@lunn.ch
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jakub,

  Yes, the one on patch 1 is right: with only the check in drv_stop(), an
  abort during a scan can now start the device twice, which is worse than
  before. Please don't apply v3, including patch 1, which has Miquel's
  Reviewed-by.

  I'll send a v4 with a different approach: the scan worker takes the RTNL
  for drv_stop() as well, drops it for synchronize_net(), and checks the
  state again after taking it back. Patch 2 is dropped.

  Miquel, sorry for the time you spent on v3.

  Thanks,
  Suyuan

Jakub Kicinski <kuba@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=8829=E6=97=
=A5=E5=91=A8=E4=BA=8C 09:04=E5=86=99=E9=81=93=EF=BC=9A
>
> On Thu, 17 Dec 2026 18:34:22 +0000 Suyuan Wang via B4 Relay wrote:
> > Several drivers enable their interrupt in start() and disable it in
> > stop(). mac802154 does not always call the two in pairs, and then the
> > interrupt stays disabled or is enabled twice:
>
> At least some of the Sashiko findings look real
> --
> pw-bot: cr
