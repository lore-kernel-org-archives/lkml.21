Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797230954;
	b=YA5DGzHbhiWsWj8tXlBrvAlv0iJGJvt2yRHNBKBIrQo2JVn/c1An4Tpjzc5o2cMZ9Lyz
	 spAtRuL6vldk1fFD/35DXtmLXnpSh8DqM0GUFEZBZeT9eClV/Ymyls6UAxJjPRx7exyGd
	 WsQ0iBN/AI3wxIZJzi1pfjYjHzfeCHCK35ZZhERsL0mgKAUn1kTcgBIW0g+ub9FVAoslz
	 cm4DWg0fA2WnIuRIkuBVoTranPe44g3IhF1uG8bcmyx6uKfvdO0iWg1BomPeBwp8PVYA4
	 Zr0GED/MWdgFwSJtDMD5PctSpO4S4XU6P01eUHnrS5/cwTDfjFmyhYD310b25r+p28Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=sgv1ahPjS3B+P8B4EDlk/tkWgivTs1MzjRzxA4/4VR8=;
	b=AaWexJkmAB4zvmgEcTI0+WsWu/n45/wsACyozGPPelcjuOhqFaA2YKYfg95Bud/As2zF
	 N9QbQamj92r7953ZSYD+x4vsYkGEqSzUJArQjo3g7JEsxJc/1SJlwd0rqzcHS4AGUh6AG
	 zbcfu9v7etVHBMeu/hC54c0EDiFT1JaxvxhpoaHRgdH5lJ5DQGr/RfQQCaVOru4dPeNKN
	 EuhxyPEy0Ri+Zn7U/Lv9NlXTQDvFUbK+kGj/aK9KvuXoKIf9sTSKi0h1jJAQZH/X5bRmL
	 lj2+T/wwKKsdpcdtyFVQg61y9fLTlRJDFjfCh6IkwwYfwo7DR4JhvYSZwdCZ3E3/AJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0qRgd0dT;
	arc=fail smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDA11606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:49:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDA11606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0qRgd0dT
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-537548b811aso19957471cf.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 22:49:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797230953; cv=none;
        d=google.com; s=arc-20260327;
        b=Azvl/KhLNGNGJjp0A8g8j5zB3nWcHs+iYVIb7iF/dkmobvmkaoiSKle1uZJqR0uu4+
         2AKvQjo2wJY4SvNoF2FTviF+5nXri7YBKrktBVQHJxYRF5O4e+pelduWEsqJ5kYdUe/B
         qls9KWU4BsrJ9gDHazV3VTj/+ExA3bt6d0Co6ex1HIPURI83XSTJf3IJT75Wo6SzMhuP
         X87Ck+0Hqjzy5LdOjtn1syP9MA6mzOM3ougMv8CH+kCngwzVZdHF/wiY+UVGlfYru18x
         TTGiQWQ/yDuwFtHu+HDZHR9JT1NxE94fKJp1CoIPe4OjDtJ8COXNh467bjPXZOPcbt11
         6krA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=sgv1ahPjS3B+P8B4EDlk/tkWgivTs1MzjRzxA4/4VR8=;
        fh=nB+cB2xfvny4G6GoVEMro3DQWYpcb6cy0Q5+7TMFBnQ=;
        b=WXwj2HmedS5xyCRYIz3Lk+KpAfICjTBe3jEvWr6bjFhD8RNd/7NtAqLj6lzaam2EMG
         n0UK9Pi1A2xIJcnAwl85AY8lujRtu4utkSGhEURzK+YE4iSbkjYnot3h6ywTx1W6jcM1
         gYrSWq7NGCdjd05iTLE7CrOOwcsZ7byyIoXBxUba68O60zLdTIkW1gZftkPXqSQUkF86
         4n3YWR7C5w5/3/Y3jFnY2cyviAhy4CAOJyIpu3llFPz47bsdCLOAYVeOqaL8hTk+39IS
         rUCwzcx/iwCCdEdbXdgqcn4kbGvlK+4sb8EFMbNP3RBHEZThlDtZrmk/cUIR0Ag9BFQr
         a2Gg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797230953; x=1797835753; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sgv1ahPjS3B+P8B4EDlk/tkWgivTs1MzjRzxA4/4VR8=;
        b=0qRgd0dTx4XcYzjgM+ZtNXvG5dcSmB7EpKERqfGOvmo/tOQIPGo8ctR+M3a7IIEevD
         FqJltmH8ZZd8YtuVR/pM5e52ZO+14Em+gK+S1BH9PalHWQtS0zapAP84kGwicBMgOIlc
         JIOg03mdbcb4utlQlToHyeqkrX2Ba7vacnbA5JDqtgBRT6k62PRXXTWbYrQMPRh0vrWq
         qqs7KUVSrNB3Apz4Kdi8KUMJIKJFcLjJwukOuvHuwm9eiaagr3BA+QvoAWist/RVckrV
         DqAFk27heYWK1H3dz6qb5fpzbrD99/mggywvBU/apkICHm4ZLsko9q28Pb4i5AAVbeGp
         M48w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797230953; x=1797835753;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sgv1ahPjS3B+P8B4EDlk/tkWgivTs1MzjRzxA4/4VR8=;
        b=kTdsblFfz+PQzHFsGlW777k3QX/Asz028ikPmoATrRUIiHEotuyMZ4wsePJQp90EH5
         uD0Orh1lKZlLNPkHEqWN73QH3c6PubZMtgMARGmvkRqQM0rzwOiURIN4LsU2SgusdpIX
         wuqcLALkjFiMp1yXu3l9zso/cQV6cH+eyROZh+i6iTb06VwSKW4rQqxmdJSt35W3e12j
         +oZsEvPFaHkS3to/MXin4hrQDjDlBciX5QdHw30OaMlahBkt4KDGfkgjnqgr3rxoUSEU
         73tpSfLCSil5GhBplqXH5+z00U81krD/dm1cFrbI92Ek1LKebqfEfGdpwjSt844+3JoR
         Z6oQ==
X-Forwarded-Encrypted: i=1; AL+hErH5m7KbQiJUC9xRIvb08tWD0WkXndVsd3gRSEv3z8oxnBa9AFSZKV0L+r9CKrzRg8qw+AHqnbG9QVWJ318=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Lm6L9/tgR1AX0e5yOqE4AJKATHl0Era3q9aYawRE0V0SgS1iK
	Ti+v2aMM8KF6PZ3TKgoG4fA7xj0/uUo4BaUHaL7jB5CP1hRIl84rhASvMOLkuaVkBf4hP2bAYnb
	5d6eYAKD2cQRAi/Gq4AlMXGpl8MbJu44=
X-Gm-Gg: AZFdTZcqRCgzZ58cRqVDEn1NTNXHoRPg8YN8eCw9CjsDF8YXg8jc0E2bDFy20s4ySKM
	A8l8yWYYF1NOt1y6EuyfCq498UdhcGEfXK/WsyHyEIsU1UQmZpwfXKQaGskeh7mBwRFC5YiNLSg
	6GFjJgBh76YgOXELZB0pgpIt7PXEzqUu4BaRUjFkeEirPVDDx2Yeqid6zhxa/vZqcjmgL4fvO7H
	lENnalRJMZQ6GzV4dLAxSGwlTzw5yvgCWpKBJnLermd6EzwzxNfD+jbuhOXyWvRhACPDr8ojKQD
	8/74FaidvSjtg9dFsZd/76dCmRGhPnA6s5h1zal7MaW6vAyLlxUMkyLWGZmLD7jVWFtV/Lj6jBo
	l17Vpdpg9GcKs4DHklw8XmPfyIvI67kMZEGIxDoHI+UNd1xniBX2+
X-Received: by 2002:a05:622a:1792:b0:55e:e89:9d7b with SMTP id
 d75a77b69052e-55eab5deffcmr101871961cf.67.1797230952692; Sun, 13 Dec 2026
 22:49:12 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-huaqin-hqwi-tm2127-v2-0-54b6dd89a830@gmail.com>
 <20261214-huaqin-hqwi-tm2127-v2-3-54b6dd89a830@gmail.com> <ax9hyuteZftNCEZs@qby-laptop>
In-Reply-To: <ax9hyuteZftNCEZs@qby-laptop>
From: Miqi Zhang <tsubakui39@gmail.com>
Date: Mon, 14 Dec 2026 14:49:00 +0800
X-Gm-Features: Aa3M54pajpS3NN-Fs_gF_mocvLwboSDQe8BL0Xpq3H2oAVqH8DDMqWM8pjm68kY
Message-ID: <CAA=we4-uBwL9rEkK4TVrjm3hqM7weKWv2KksVN_3F8J8MzNXLQ@mail.gmail.com>
Subject: Re: [PATCH v2 3/4] platform/x86: bitland-mifs-wmi: Export notifier registration
To: Mingyou Chen <qby140326@gmail.com>
Cc: Ilya Gladyshev <ilya.gladyshev@linux.dev>, Hans de Goede <hansg@kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Guenter Roeck <linux@roeck-us.net>, Armin Wolf <W_Armin@gmx.de>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 26/12/14 11:36AM, Mingyou Chen wrote:
> How about add a stub implementation to avoid the undefined reference
> error?

Sure, I'll add that in v3. I'll wait a couple of days for any other
feedback before sending it.
