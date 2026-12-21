Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882901;
	b=g8481pgj8IEDlmC4sYY2XEAIDqY/hWkMhn0wA8SWx54oQ4UQ2d9v48KvJGDTdfb36g4x
	 oDdr/YpshGAAHLBfOsNgAh5wLvPofuogvy12QM5MbIea4/gvTNFaIAEA2HtuB+aY09rDF
	 l8zAS+vXWTB4HuQTthNHXYHOLotLImRH7A7YLn+yGX4Hx/fCIiz377NStpE8G39WhcIGk
	 WBmgw+3tyr3737Hze2dghxQqcdAd9J0+qDuKacZMIGDosHIfYQIv1eI7aO3g3Z+Ubz81i
	 IKjUbr/xginj9gX8VFlu8E6iEJE9hnBQZXxyJN4N4nBFmbUqmT0gjffsr9lnp8c1sjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=jp7eaGVZiN+OlmQ4mFBheWleRh83YB8MNGwNJDjU7fo=;
	b=x2KRgfpfCfMYd/lZkUSK1bWRa2YkaPONB/p3/QRe72C29TZiBw7e/NMBPV9yjyVb2Cj5
	 EV7Bsrw+9FYePmcqPQRsf5KF8PBlo/PlJS0+nugulqEin9eRyU5JNm1frnh7LrxrEWEks
	 bWDLlnu15zTerGgtQ7E+wmCreM06Jmak7QWsvC7gPqSRIRiefCE8v/ed2u+4HGsqs8kTH
	 non4749Qj/HxmRRfH58HmyjnIGejFDQUpmvrp53xeSg26dYgU81hY5HvNXRaGvK+TtffI
	 nCcO9Nkw2yW+1h9YX/rkR/XD//fsIUA4RLN7De87hIUGFz5of98/SOL+eQbUgj/EUKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=Pndx4Ppo;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7259B606A330
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 19:55:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7259B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=Pndx4Ppo
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6d0207e15b8so49746a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:55:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797882899; x=1798487699; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jp7eaGVZiN+OlmQ4mFBheWleRh83YB8MNGwNJDjU7fo=;
        b=Pndx4PpoW7VnOTLAMPQKuJSJ2CcMePV/N7K1W/mPLfSz6OuUv1FCITnwPFi0qXWacL
         kfIInxUmA1wsl/iyeJpvfgD01KMe5wm0jA6Kh1h+fOFptcpuNsEyPj6RMnQytS1qdsHz
         N0caIQASzXxOJngxfOM2vnDjky2GJ+pCYG7N8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882899; x=1798487699;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jp7eaGVZiN+OlmQ4mFBheWleRh83YB8MNGwNJDjU7fo=;
        b=l94xVyEkJh/Nps4Lr+rbYNe/vGyyASXuWTq9Cm3m9PSduBY+gXnoCm1bExU9yvo0Z6
         WP2YRrsqVjJDuZ44fBzeK029HI96vKPJTrlPs3zrEaQogM3zQf90v+KXF4871req1AyS
         4eOQ33YgXuVdDxR/blVvvlHQxjcIIG7JAFlukpd5Di1YWNJEq+Zbqk/b/UZbw/tEu5JO
         Ed9lD+hZwAsCMTdcCd0LY+wT4MNKJyaPtA67NFNRDoXJWEzCYwyKk6Ga+SupYJtw3wsa
         9yEF6HvsAL3iGN2Kjjwd92ievJBMPLUKWWNKi8ezKgJ3Hn+bfeQ4q9guwT3kquZsVVSf
         5mAA==
X-Forwarded-Encrypted: i=1; AL+hErEstZNV/6YbeIAG4Jnn6f6cKo9PVk4DNRGqAyba34ZSSYZSmUu33h3schLLDurhkQyLN8/6SKATUtS6TP0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJS7jTgzQjcfwJPHGrqRkrT9oRslaUaIAanRxg1NES7TVxMAq2
	g7KJXWKbahHT/sXjzrQucaYMX0ZoxVOX3qlWVKk0XPR8Qf01QgIXJgXMZ5UWjJU68l+acAzLEdu
	Jt6dH1ik=
X-Gm-Gg: AZFdTZfodxy1c5DnFxt7sbbGX9gT0L9qMJdLejCrCh+EUeZaPsIh0Qoy+Oy/qYmnAiJ
	uuGnqad1SjYh3eUwfTfhIXxsaTnfdYtg3KuewCcNsnejBeVN+mnzRGnxATifNDqMbwGvcRJQ2vM
	Szxwdb0uaCRXlsdTkR/lV4/O6tuUlwF7m+3QsPPze3PXIqWrOKH9X54mjuoaRTa0Al5qjFrLGhm
	c3Gs3CieM6+oRgbTbJjRqsZUDRa3ssLi/o393jePkKullQlhFtcRf9Yub9rtNBEfguEPv4ky3o9
	YqXFXs08lB7fYQsfOYRmch3+JCZD8xLlPBBalxFb5WSijNjVeh/3MVhECemLZylEQ3XCiAIk0uC
	be7/SRDIGD1UegLcwMU+a6fm4O8f6ti9aTMOaJ5QdiGFjq9ry/L+aFUqCuXIeAXml3m+TjW41Fs
	2vhq8RigNnZ6r2D5Tz31gLlwIhmwkg6CQGXG8s9m1nwfmAJAr4kJl2GZ0L2x14ZQOX/YDFVDYIs
	V90uOjEr2TDSlWctwj4sh2xy/zJnxMNccaCwNO8vKU9ZYV2s35g84nO5Stj2j/XQSy9jaY9rJuZ
	3yGDIyEbfgt2Fh606ZbOTXFG3MU2dnU9U9JCDcktJn5PZdigVjnQhhNLKLdjh3YPD1XKTzmFspj
	DwBxUu/JSZDaTLxpShJFA5GKr
X-Received: by 2002:a17:907:968c:b0:c59:97a2:fbb with SMTP id a640c23a62f3a-c599c659632mr525629266b.8.1797882898845;
        Mon, 21 Dec 2026 11:54:58 -0800 (PST)
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com. [209.85.208.42])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6326besm192739666b.50.2026.12.21.11.54.57
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 11:54:58 -0800 (PST)
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6d0207e15b8so49720a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:54:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFvfPaS9DlXFOSA/x9m8iu+k2WWgfqu9asotpS0A7WVpSjaTR23MtVRcvdsT/p68rQn5ZefU1gbdUjF8ao=@vger.kernel.org
X-Received: by 2002:a05:6402:c952:10b0:6d2:1dbf:49eb with SMTP id
 4fb4d7f45d1cf-6d21dbf4e31mr883890a12.23.1797882897745; Mon, 21 Dec 2026
 11:54:57 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220222308.3384451-1-kuba@kernel.org> <20261221185453.GA3464525@ax162>
 <20261221114912.0eb5b8db@kernel.org>
In-Reply-To: <20261221114912.0eb5b8db@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Mon, 21 Dec 2026 11:54:41 -0800
X-Gmail-Original-Message-ID: <CAHk-=wgn+wu3fWZze1HAwmhhdc59Or2GRxNM6zg1YOfuhZxA4w@mail.gmail.com>
X-Gm-Features: Aa3M54pnZcX6VusSDq98xp97KgwNclq_pfHCp4vbJW_D-lVW1FOOZzyvJJPhkQQ
Message-ID: <CAHk-=wgn+wu3fWZze1HAwmhhdc59Or2GRxNM6zg1YOfuhZxA4w@mail.gmail.com>
Subject: Re: [GIT PULL] Networking for v7.5
To: Jakub Kicinski <kuba@kernel.org>
Cc: Nathan Chancellor <nathan@kernel.org>, pabeni@redhat.com, willemb@google.com, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-bluetooth@vger.kernel.org, rosenp@gmail.com
Content-Type: text/plain; charset="UTF-8"

On Mon, 21 Dec 2026 at 11:49, Jakub Kicinski <kuba@kernel.org> wrote:
>
> Linus, if you care would you be willing to take the "fix" directly?
> Or feel free to slop code your own fix (pretty sure the posted
> patch is pure slop given the author).

I'll take the fix once I get to the networking pull. I'm working
mainly on the -tip branches and some core kernel stuff today, I think.

              Linus
