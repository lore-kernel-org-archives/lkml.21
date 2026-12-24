Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798074972;
	b=QJF5TojjsfP1cLWO8omionYlydl3s/Ry1VGBp2NYyaLMnbVl5E6zQ7uzCw/cOOU7BacP
	 eJgavfjt/719lDY0740HtofRRDdp8rFOpkdO98wAZaMir0WiBXYo0BF4QuHLNAoBEpsBB
	 FE94B3JWsjc1AKxcWQWea8QQoBGq743GcXkbeHrz7Omb4DLAbTJxdiaztAGSZXNSuE0/Y
	 jAiucnc7B6vJiNIROXfp94d1/EoX0u5jUReqsmXjAcbqEBUkagn/LRzE051Yqem2Lv7xu
	 12X+uEdmumsIKQbGG/YZq42CGaZVYGQKuygYNoQX2B140mj8JuIDdcIzoOGLhVa/uAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798074972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=AYKRtHG9QEGiz6G7XDLC4GXUFzkLA6WY7Fm3fwp1Ijg=;
	b=mvSykk5f2WsGHyJe4oKc+4d3PAwHipQtnz4tufijwdq6+NVrzpdosK72+YJvLdh/bqVl
	 ZXiLbe7bXoUUgiNzHVnoIiGorZ5m28PX50Z5guOpFlblTIKZGvQEhmg9KMRd4Pqsnx/dw
	 NjgpEcfd455zKHawwieYS+LGuOGy7rjhVvjW5fz1qXJ19pWOuSpzQ3zAW/hSfDi8g5vWx
	 m1SmIwtOAfFXoS3wuPb0TqOyKfpoMmiKq1WQ537qPBclrE7c6UilOax5t7Ai1sTn+GIe8
	 aqTB7rLbtLMPSF7O8gCCH1myPJ5ryxmQIxNGHeeJRlqnSNafSgU/vRYHz5vqIaQKwaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=thz7VrWW;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB7A7606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:16:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB7A7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=thz7VrWW
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso2345136eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:16:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798074971; x=1798679771; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AYKRtHG9QEGiz6G7XDLC4GXUFzkLA6WY7Fm3fwp1Ijg=;
        b=thz7VrWWXnqmmKI0826U3xUt6ON5f5P6OxyOjmaMEJt9fM/FNhpxJWqlVHlCIxbkfd
         3xyk3i+ZKqh9xoMRLE1b72gGNHaAR2RF6QJ+niIvmU1Og8Sb8AAfflZnZFwtHiDOhesA
         sSg4L6HzrpkEk75kDaCaeZZEf1PyXbS471KDnlaICFNjGbDbJgOFhchLnDe6QBmtt+ZB
         782MhoM4UvxhdkTlugStLCrjU+Ln9st2uTuPy52i6LlBn+hyR6AQZeqQ84p+N13S5yYe
         vZfA3mcSoDZIKkkS+t9N0S3IBsyiezXyVl3Xb2t/UQ8f+YsPCMbWUnKZ8wEvNK3nb8tY
         Anmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798074971; x=1798679771;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AYKRtHG9QEGiz6G7XDLC4GXUFzkLA6WY7Fm3fwp1Ijg=;
        b=pSJcJPKJmd61lG4JUeZt9lvOUMCEv+dq/W184pNJYgmvWA11re8cAZbu8gNzVFF7nd
         5ckuhyQXg6F+kBxTNEuNg70TB1EfURtsSZNGEES0wO3X4q7WpC3cTC9DypNiXfSsYDld
         Z3RVBkvdw38pg8Jawee3mZ0nYlt9SBHUqwmCM89qhxCXGyIS5Kt53/0/znzHLG/vwZqQ
         pIaNRiICZS2GyhN56+mJdSbtndqor88r4HCvYnxvJGOYubd/my//mfCXZTzAMaSjeWXh
         TxpS5vQSQb4NLG0ngWXWvdB7XUCsQrzapPItAIkXM40DvtPB5GZs7UrueCAmKpP4VDnf
         1etQ==
X-Forwarded-Encrypted: i=1; AL+hErEROqcFPe9wXLJXk/dpPzSZ7F7DoqQMG8QzalGk8eHf5jaUMDZ8qe+DY48AwrC8gN6FPgssooTja5CjCKU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcnTSDbg5UpmVy1QNIGlIU9rrAFLAA+eWtCh2ROfGjobvOoV+j
	WV8LgolnFXtMj/eryXjN91G6RKzpuy5U4lqmd8p96oQUwAbzEnG83FjYShicTo5ThR3wEngB
X-Gm-Gg: AZFdTZfAv2Wl4n4HBVW+IoRYgbyWTJaA9Vb6wncK6/wu9I66Yyf9IQg/VPzlz4vyne3
	HUv1PXVZHNS5Tv2BvqLXkthE8ZuGju8G3vZncFHkHfQ6AWEqbGXPP5MKRk68DdOBqbVODQ/WPVU
	mM3iZHS1/uO0sF89i6ezvO7u+NUOtgVcvmFGL4W85IihyOIqT/AP6eagierzPP71hCE5p02dhmZ
	mtzXkwC5zbItQvBtijfA+nCiBXRyQ34NSIvxwWlX+hiOXTP2SxHZmBXf87gfXTrfLqbe+yjtpo9
	CUvj9l9i0OvCwa/2PwI6B8wQOyj0XaWAj0C3qViJzW4gRKUayreKricHjm1Df/HepOzC/GvTdvh
	u/CQgEtqQRSBYb0DGh1JKP82immxmeMU23Q7JAqVkHtzln2FdC6HRoa+1wtne9hx0tZkDc1rgFZ
	6opdjxtEVt8lz9tjqkvEknLeeiwgOYK9X5CVfj7NbAAUHESkkoBzg9zHPKQ3xZEuLR1tO4tgUQ/
	ml7fMrP6BCoEtGdIxAdgjdArGYEAqOgtCKRpZ5y8MPPGao6FswerTJp/4CtLFPtECRv/AW8KzJ3
	6pVXrrPJlyrngu+L0FEW9YJzhKSUn/GpBT7GEkrZnz0EfzGcdA0c+6HkrKytcjZVVOXFUHdI+7i
	uF4sMjpu3R4ywDrYVt5aIEw2MyaU=
X-Received: by 2002:a05:7300:8c2c:b0:38a:44df:5d21 with SMTP id 5a478bee46e88-38b27905219mr9565630eec.25.1798074970829;
        Wed, 23 Dec 2026 17:16:10 -0800 (PST)
Received: from U-209MVH74-1929.local ([128.14.31.134])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d15cbd6dcsm5608321eec.5.2026.12.23.17.16.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:16:10 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
To: Eric Biggers <ebiggers@kernel.org>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
 "David S . Miller" <davem@davemloft.net>, linux-crypto@vger.kernel.org,
 "Jason A . Donenfeld" <Jason@zx2c4.com>, Ard Biesheuvel <ardb@kernel.org>,
 linux-kernel@vger.kernel.org, Forest Huang <foresthhys@163.com>
Subject:
 Re: [PATCH v2] crypto: aes-xts: honor continuation requests in xts-aes-lib
Date: Thu, 24 Dec 2026 09:16:07 +0800
Message-ID: <179807496796.59561.3401500516504701410@mail.gmail.com>
In-Reply-To: <20261223183753.GA2660@quark>
References: <20261223175914.94137-1-zhuruofan.zrf@alibaba-inc.com>
 <20261223183753.GA2660@quark>
Content-Type: text/plain; charset="utf-8"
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

Hi Eric,

Thanks for the pointer. I missed the earlier thread; I'll drop this patch
and leave the generic continuation rejection to Forest's series.

Thanks,
Ruofan
