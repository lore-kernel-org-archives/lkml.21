Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795973568;
	b=GzDmOpPa8nzEAvssVNzl3qSb1v9EbVF77FiQvhkkLddXRSRglRkAVM+ULuhs2AFdqAIA
	 i/HQ2ehOJheejzfA6DQFQJzgVqmrrnobjXtf73uFG/8uWOL5cucSDOvlPSWnLhb+2ft8X
	 gj6paLFf/EYv7frH/n6dxTFrrtyIInwkvdBJ01figmHpZmk6Kai6p74BEd/M5FMmWJoqO
	 6gxHuiJWxeGtPesgKC3MfKzWEB9Uz4SQrg/MfQDKJ8aFAxm0lDhGSQb9tpry0zcf2q0Wo
	 PVNEZwI0tNW2XBP/wjOoeLO1gZv+iPOoo92b8y/0RSz3Q6/DxeRNHgp8dG0YML1cs1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795973568;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+V8SQyI+TG06SjyQ5kvuagYGgqH/UYmbaQCeWsKB8Yg=;
	b=OgjAYWiGZqY9kzxh9bvfcsf/rNkB/EGcOuCBvUz010i2ru3evk9f4IywN0HrXZSlLBya
	 DtrkiqiSjscrpEVCfEpFb4l0qjBAWgPiccPXOQqaiFUIplfgn9a3YfPDZpG9XxLtOQkwu
	 Uq9Z7NG9tjVR947eqBQI0JMb9RmDMmCqAK95FisHlaY00/blObhhG5fOix0VYaqmqdn2B
	 MhIhdnk3fXBWpgOHxN7a0ltuxY9BWtGy7eF1hgvz50fVt8mNCqt/VjAcVvfQSa1vAJIlQ
	 27mh2DcXABUlQ2EQoN+/0WbEva6n0Y2/CPaABF/5Zhb/DyrBgimtFPFCFPNTeXaT0EQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AAmJXDrf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.170
Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com [209.85.221.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 858EB606A323
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 17:32:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 858EB606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AAmJXDrf
Received: by mail-vk1-f170.google.com with SMTP id 71dfb90a1353d-5ee2ad94713so6168468e0c.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 09:32:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795973567; cv=none;
        d=google.com; s=arc-20260327;
        b=TB3gcNwXaUjqbTSXkP5a3kOTfSzae+c5/3iCyV7OIVf9FNmm4sjePk7te5WEtaX4qQ
         HReL9k9DG2BMYuFlFBRAl70ON6sLCSgn+VM0Ts28/ydWetoFxOJqCpMFRnI4q2cJErbe
         Xybbu07RuiW/q2hCtpEP7nfeZonD6lCy08pBVLbYiJV0c9zg/r2jTde54YnhOSkELfQc
         GOytsv8xVP59vBCZTlXxFBu3H1ClyBTP34MrjZr25QVv4AE+fyrziseQB5cSAbNySp8B
         iM/Rv6Zhpb3zT6Lfgs4jm0jRW7JxSYOyxbL2f2yfUHtdY9FmWGOPfh1u1tVTzQnegwNm
         EhiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+V8SQyI+TG06SjyQ5kvuagYGgqH/UYmbaQCeWsKB8Yg=;
        fh=quAdlIrZkE517pKd9ypYuCIwPgiRKqWTDhmlVXVDoG0=;
        b=cnRVyvz4KFNGGTupvcc6fjCxrvjNXusmrYivAO5z4vWDZubivTCMjNGWW5/oGlX4kA
         4F2hpzNLOXXUk3fYE7VEY3JkW6lS6JP3G4IDU99ZCw2eTk7uaux3LwN1rB+R94xphcr6
         LTLq9FemGQgD7pDk0UeZsXDUXtjipC1qu66v1nHpEINCqjruYQ+CuxOYsLcuEQ/6+XfZ
         n02lr0GVwokxMYKtjnPIVklilMQ07Wsnqhh79LQq3BtRTWumIjv6WctDfijxHSK0EEAy
         PgY88uf9tTa3mhHKp4dJWK15CRzxwV9sshc6di+b0oD5+ZFPXHcVM9+FXWlakW5lNM+H
         gGqQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795973567; x=1796578367; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+V8SQyI+TG06SjyQ5kvuagYGgqH/UYmbaQCeWsKB8Yg=;
        b=AAmJXDrf8Ij2rsiONS08ZcAmk8TLbxF4kGi7dfHN0AjbHMIpiMvVCx8V3NmXwQYv47
         7ul23/21rOn+ZjrjEANbF0YW0xjdrUDkagiDc7sviF2Y22NqqgfTWMfKn6IA6qPF/zxW
         XQriMm3b5yfSMCyXQbB3JYNXkApsaFCd4BjpYohKAF3T9KJztzXy4JkLmxf23t0KBYEB
         JSthlZAFnvWcTv1jnJu9mBQHMuWyQrqbZmEKkQIhNFSy3GIIWLuJwZnxD0y7ekHngnxB
         nvK97cPC/s6y0gT6s/a4iHE5A+YHQdv5x6eqQ+4RLJgchUzm/T17z7VeemZ1BPB0c7jl
         Upag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795973567; x=1796578367;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+V8SQyI+TG06SjyQ5kvuagYGgqH/UYmbaQCeWsKB8Yg=;
        b=brHuHidiD3wi+FziFdyTK87wK/yCf3h+H203BeLtA3GOZul9/lPbpZfJqnERfzZJWP
         OB9aS4zh6d27l81X2ecY8kVO+tyVaw6z0m/+B7dL4vLb9OrbGwq2NxvPzNLqOPAIqR9E
         5joU1fExiHrFUhr8glQ/gU2ORcyvKHBlIJs0Guo5yxznWy7D7YgDysQjcP4ZlX0ugNZK
         WlfIqtbYySpYa6DIRS1OLq/DKHqqsNcD+7R5lTH8X3o2nnr9jGLKEG2y7n0PL5K16wVA
         GJnohoYxOhjN72t0zDmvvHA6fOzrTDFrts/amkjFYVl/KYQaC5kLXGsmCYiqaFgjc7Q1
         XUNA==
X-Forwarded-Encrypted: i=1; AL+hErGH3dK/QdM26/+TeD4SW/jD9rPKMgGRXlG4NZGvWqOfD8Qf4MBAGI1+zxxTQ/GvoWlZ5zO8o9tvCJF4EYk=@vger.kernel.org
X-Gm-Message-State: APuU4Z92RZDqkTXjErK16ZSWahsV3HGvRoX/9P1i7HkcGXrNH1fHypF0
	fg+x5gUA+XRFVdHbsiR+W0mRlScPrq3Cj6WK/Hv+nLO4EDC+ssdcewLiHekZECN2EEzAXEgp9Rq
	Vk5VkTWWuMq4NilUjWlr6O1oMLLyZExU=
X-Gm-Gg: AZFdTZcc2JkYk23ihAwtljMRArah1+pAAlBRW3eMQyVOquS8hm2cGJeOoRxF0kR7ycP
	Z2DbvyP3s43VoxjAGJummwozyzbWUkX1gEW2Vv6sPxH7z6FyDWMYy5bp7MBTh6/qyvPOIfyeIY1
	BaW5yTucx/BJOJq2zmGcAlE5Pp6rrHHtwYSIykmUMWtV/raHFwe9IT27A+t228eO/5i7m8fLWIJ
	hY+EwK+nP3yK0bIz6SNbBKxMHmJKmQ+gg9ckiCcSQeyB4KOC8S1lGVowfoCT06qbkzG82S6e0JY
	39DuPy0yKcZDu/ASXMXZgpQPsPqPZ/s8wtQcHnMn90JnxoDt837lAhzkQBgLeNigWJni6zDeLnV
	rZSAF/igXhP4oV8q1zCYgRUMwFJhguKwHSWFmdR+i+XH5GW6HDLakYZjUMmoNZpHP0QOrkSPaxZ
	TONxd8iKvoFDTyiLlBqGFjTJMpQ3Jar/IM3nQlrlZt3BYw2X+1sAGAFTLNf9cLREUM6aHrNYN19
	GUp9wOf
X-Received: by 2002:a05:6122:17a2:b0:5c9:a7af:8178 with SMTP id
 71dfb90a1353d-5ee8adf15bcmr18608734e0c.2.1795973567325; Sun, 29 Nov 2026
 09:32:47 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129085612.22266-1-jackwallner@gmail.com> <20261129085612.22266-8-jackwallner@gmail.com>
 <awwD4Mnb1qtKSfHx@devuan>
In-Reply-To: <awwD4Mnb1qtKSfHx@devuan>
From: Jack Wallner <jackwallner@gmail.com>
Date: Sun, 29 Nov 2026 09:32:36 -0800
X-Gm-Features: Aa3M54rs6NnWWd8DfAcfbzEyGARlcCr_aNnA1gjA4XDHyYiKgh4721wl-CPyBvw
Message-ID: <CAPtfcKisZ3vgF4Dr9ZB7gBZh36B0yArp9BcZ3T35SxaZQ-N6HA@mail.gmail.com>
Subject: Re: [PATCH 7/8] vdso/align: Preserve object size through PTR_ALIGN()
To: Alejandro Colomar <alx+linux-hardening@kernel.org>
Cc: Kees Cook <kees@kernel.org>, linux-hardening@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Andy Lutomirski <luto@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Vincenzo Frascino <vincenzo.frascino@arm.com>
Content-Type: text/plain; charset="UTF-8"

Hi Alex,

Agreed, that reads better.

I made both changes and reran the fortify KUnit suite with GCC 13.3 and
Clang 18: 26 of 26 pass. They will be in v2.

Thanks for the quick review, and have a lovely day too!

Jack
