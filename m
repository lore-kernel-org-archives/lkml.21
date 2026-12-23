Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798036825;
	b=t4UfxNlOTv2mkyphuCfrY9E5IqE2duVd6K+gghGPsqx8XJ7YFth81npO+bgkHphBbAVN
	 ANfGy2teptrJvzlGY4wyv0K0ZoSdC0Fk71dyB5RkcDWrquBTlY/EL0BqJm9g+UI8L338E
	 IJbYM0LzwpOqDPUTki+h7QkSjDafEE/bTDH6XWx0xJdT5BfAUi/ztW3qZ4YJFr/lZe6zt
	 Es+o1fu6ttjf+leYAZ9VknkXlKsUhC0UwZ3YaimpVJJQc5hfE0Cj6Iof0orSxuT0R6Kg2
	 hnZcBZVHLnlegWT7hbP9BjV6IA/hpRHObO3Me23r8rhuaAqFB39iItaW97jqzX3F4Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798036825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=dv5rzZgRb8+2ZgZiDV9HB1z8wBq0ZFwq9KCrUG07bC8=;
	b=Vo3rkFFkcklk6RAE1x0pCC8ONfOQrIRRJCa3BGaqiyouT9xiSapLxJhSYPbfszSIXIFG
	 X3vir+QGNaJz8FnnblQaIeJELxgWHfiPg9oUtjbqkoEdOiMrFZstL+EHlNDSaDVvWV5Es
	 k+8mG9yDpHt9nOcn0+LXAL7mqYjkzTGfFmRSxEtHd2KcDDmwwUs5XEIAs/2pcKLyrtTOb
	 PpLTVrJdrPkr2jUNldmgYa1NOkBlh+1Mqwrjr1g3dMp8aeQOvV4wPYtWr4LlXg1JiQVLn
	 hfmQXcmCseoO4ZvZgM1ILvHMiNWAJQw8gZAKxmHij5DFOgTnHLDXe5pivX6WnwoaHkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IkghtJsZ;
	arc=none smtp.remote-ip=209.85.217.51
Received: from mail-vs1-f51.google.com (mail-vs1-f51.google.com [209.85.217.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DF45606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:40:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DF45606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IkghtJsZ
Received: by mail-vs1-f51.google.com with SMTP id ada2fe7eead31-77bf892b496so508305137.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 06:40:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798036823; x=1798641623; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dv5rzZgRb8+2ZgZiDV9HB1z8wBq0ZFwq9KCrUG07bC8=;
        b=IkghtJsZzOgcyAwmLzNWtXk5EVPNhrxoZCkyZyvqy3VCpvYVNFJS4n23TCoWQYzjf4
         ugcuWK1LGjOc45Jis+JHTpPXbtDz8pfYQfYlQuB3d/6G/Rjm84imgcGC14A6VARYX71J
         GevRbjj63z3b/F2Wfq/IxWhFcVJMZzHGPkjm81fJ6cEF7Sl2Ld14leOLKzTWu64ixvok
         lnd/tlcCWM3jyIPn0lGMB2q1xAiwrN8Okj8BSZsZR6kZzCgSNArD9mzRXE5uDPn5POlx
         +68ranEx9RD56T5FkGe+Kyjt5GUVXnDXOTmBpShiXgILKQPukQA7vzRru5OQgqeOm5wz
         oNdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798036823; x=1798641623;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dv5rzZgRb8+2ZgZiDV9HB1z8wBq0ZFwq9KCrUG07bC8=;
        b=jesGWLi1grU51l/9NRHdv7hUj8IR0gutQJV/OfaY4AjAWPYOlCVQG4i7unw+n/UI4a
         hW3x/AXY3PGEYoJELqDBebeXt/41O/jXvofLRMlciRh1+ZLH6iaocFxI1gILBe14+m/U
         w9WNRb7uSfuWR36ypMEBeR2fM4U1Cny85YPLtwdTOldOzclVeEM3VnLNmcxUKc7QzJXT
         f/mMdFQR+ZPDXhILdph0k2NGVETxVNrLGzHh5ge8XSqLFfO/Z3+AwnEdcUaCpzPrnyRe
         AYpAeEZGFX5zsX+yhHNzaR0xS1asDZDeNsJoJcDeBiEZyJqjU0PJG3hAANCSxcTQPXm6
         JcqA==
X-Forwarded-Encrypted: i=1; AL+hErGlLkNZUmWMSCahh+wpEV3KSMAk9VJBcA5wvxgnkrigME9IMnwXhPBqrkgcdJyZAro5wteePKN+K+cW7Fs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTbFdSLUufNxPnRp3plbMp7G+h6bEqRp6vPpD82ru8dxVDe6ru
	VOigf0hMd+yxoIWSVyYN7Lu/co81feldPZRbnk09hZwH0Iw6xDrOFEkE
X-Gm-Gg: AZFdTZexXam1BrFdZhYpgquSB4cOfKKu7M231m3Dge491PNOqKaF78TwRiSihGJHsfo
	5PJZo7zsZly052DXMmueccInKZ1D4BhgMYzz7D7WVeQKD5Kyas/L1+4sjdOUGGNVXtIP+RGiJoE
	JrbaUZ67lGFZT3a/VFI+mWq66tFVL4zyRJ7u1gqGYgH0DBJevcezoEnenovN7L8+jRc8bWcvTgb
	tp4f//zNxBoBveeoiKwt5KtZISREGM7PsbH7/Cz7EG8oOzCCq7feev7/M0FXLdnMHcGif6LuYtS
	EBbfX3ac5vfHFTAR4MNAMhPoGgWMkKanaZ6zvYvDVV5KLAvKVrl0EwZTRyIktr9+N6hsnA0o/ce
	2aeKtPIcoh1+Bwd13t85i41Pt+RZuZCqZOI5nUyDS5+v8EI3hIZIWyfRoQSwOvhGUFzIpf43CSC
	V9CUZ+NEnrNNsEs2iDfCesjkO5pEbnMo4Efrl30rmgR94nGh+POuvqFuX74OkO97rVOZMx3wOAW
	C9JJVSLPOa6RY6jZGdwatlzpLoO3L6W/fmBNs5kY/T1N2R+9fNKzPvzFDoBmorpn5ljjoCzs51i
	bO+KGYGqX1+UiWxNGGACmIyhaFtoUPYkuXDPdnRMX5WzWjYtUJwvKGY9D+B293aVR4ii6TJRgbe
	Rih9Lc8Y7SpLukeUy3Q7PZhemI9502m1nTw==
X-Received: by 2002:a05:6102:3e90:b0:7dd:7c5f:271a with SMTP id ada2fe7eead31-7ddc0064d49mr1896825137.33.1798036823493;
        Wed, 23 Dec 2026 06:40:23 -0800 (PST)
Received: from localhost ([2a01:cb20:411d:7100:bdb7:ed5f:58fe:8dbd])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd908c8b78sm4355873137.7.2026.12.23.06.40.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 06:40:23 -0800 (PST)
From: Jerome Tollet <jerome.tollet@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: veghag@gmail.com, jdelvare@suse.com, linux-hwmon@vger.kernel.org,
 linux-kernel@vger.kernel.org, yahoo@perenite.com, brian@bmak.me,
 vegard@stonegarden.dev, stable@vger.kernel.org
Subject: Re: [PATCH v2 2/2] hwmon: (it87) Select register bank 0 on IT8613E
Date: Wed, 23 Dec 2026 10:40:04 -0400
Message-ID: <179803680451.12650.6541914022071832815.it87-tested-by@gmail.com>
In-Reply-To: <aab1cb4e-29db-47e2-967e-944d35a65d34@roeck-us.net>
References: <20261223112410.48011-1-veghag@gmail.com>
 <20261223112410.48011-2-veghag@gmail.com>
 <179803164996.8367.8201755523464244673.it87-v2@gmail.com>
 <aab1cb4e-29db-47e2-967e-944d35a65d34@roeck-us.net>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 23, 2026, Guenter Roeck wrote:
> Your call to make, but if you want to be officially acknowledged as tester
> you would have to send a reply with a Tested-by: tag.

Thanks, Guenter. Please add this to both patches in the v2 series:

Tested-by: Jerome Tollet <jerome.tollet@gmail.com>
