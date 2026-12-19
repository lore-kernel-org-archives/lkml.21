Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720976;
	b=WyKm/TZRFPR7Mid4Y0eKXR7IMLb2EesXJCJhdyLsyuNVnu8TaTfQU+xATt6Jka5HvQoQ
	 PFs+tcLlcAh75Ka9bM1s4ISQbT2A+0wVp5k8YMnM+FqyICALP9J3dbMyv0xKKL9VmHXLW
	 WOO8nA9WSWwY3Z/9lj3Rqxg4xHQ2H3s/4T1Me1UXImwOsaEqEsDoOPgBsKxX7TjL3pQrV
	 VLScQaE+/zeOEtjK3edNyH03JxUiNuFtq7TwfDP9XVLR4Lzj93AZKljh23seoJYIXl24U
	 Ls+vBELvZ6BLYzIU2o7VWaQssoLDIfKL1mUsjX0jEB1mqJ9I1t8YXhtL0W4c4QT9nDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=J52sCEts53ePsWz9I1oLsQO97/whztyzw38jRm15Nho=;
	b=T0xbdJIiBGpQP5Gx3OJu+YYVNDcoh/Zo8298fTJnL5Hsm6t6mcZ9rEtPc85CV28sYKBv
	 RU1YHS2kjSi0tz7oNYmp6dKb800k1YulV4eyVyLw3NWM3Wz/c6FOaFPEsrbGHYMYwiTmn
	 3TmkvMUq+Giv0Bs1ZB9fP/iV20ONarleduAz3gPif4HTn1X99wuAzaOR4fDJ8D9SXsPGg
	 HJ2q97Em2XZlfVT2ZnhdMBnmKe/Q5dERjk2a4K1yA/hLUhK8YLPx1aQQPmsVQw8Mj6pyF
	 xBgiBqmRKy5H9dD3mLlSInEBys/CGWBdo0NOomIf2AbTwnaUalLO5C/eem6ANVkcbdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=brauner.io;
	spf=pass smtp.mailfrom=brauner.io;
	dkim=pass header.d=brauner.io header.i=@brauner.io header.a=rsa-sha256 header.s=google header.b=PP6pQTlM;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1629606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 22:56:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1629606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brauner.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=brauner.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brauner.io header.i=@brauner.io header.a=rsa-sha256 header.s=google header.b=PP6pQTlM
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ed8035aad4so999733f8f.2
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 14:56:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brauner.io; s=google; t=1797720974; x=1798325774; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J52sCEts53ePsWz9I1oLsQO97/whztyzw38jRm15Nho=;
        b=PP6pQTlMWheiGMOi2T15SVr1a67TdT0mY7wUiKQETKktYKjuTuxvu1B5Rsyt2mT2CX
         TcKN583geVXDO2kvfc8KP8s35RDtIl+MS6T0NAo2iZEDqKk7sjhgE11JXf0lRTgjAXwn
         kfUjhIyymu+NicQu/lrKmSFnM2zX+ECStqtUdopU1i1/6H7X+BlWyElqOdlY7gslIAc4
         lOi+AsVEJ42lpekdqFEtIPiSixK7NMhmZIozN2YTOW98AgWNiR+WlwvBNADHbWgJiHHx
         GN9ILPjvMzWoZAL1JAetlIyRYVI1klKXRL7pbeokxN9P3U7Rsoc1l93xBoSdMWG815Zb
         NaBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720974; x=1798325774;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J52sCEts53ePsWz9I1oLsQO97/whztyzw38jRm15Nho=;
        b=ehHShkHizSjSmjnLyMHCRfP5qbBSCsGjJt6lWFRt2MCiPJFKpBg8HsGyIcP08dKxeB
         wB8dbl49VfsGWHXH15dQkut/02a3V6KkaCJzE/tXq0v1Wbc9dtOf+dO0q1vaKzSFRACo
         nPMA1pfQjHZ/65svMlJpxUoRFSE183WpV7fnXySTLwy5wO48OFO4H8KsC1KcZP1wmfMp
         ButXrHLFs+vjRtXTRE/czI9mqomvBwZ+NuCRS7HPJe4WnFvciIrv7IQEaFsT/EF2BsQP
         QTFKF3hgBAXiFDQAuK6/8pQRMzB8BvudWKeadm0WwWoD/yWhVIJ71w3Sy8hFyRn/J4+q
         NkXA==
X-Forwarded-Encrypted: i=1; AL+hErE6bjJl7DdDT93ztfiZ98L9FLMmavSOfH3ql49M2Q5p3y2H6cLEKhY5qbppFCpX9dT/wraSN8HvplgSqbY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMiFOEINfnJ+Edp4v/ORz5lOXboi8gmMeagGLgYRohlcZHHnFc
	mnL89cpMYOq3UZ2Emwym3EWzyoLs081sXZ6ku/XAjpgKzxhEz8p+fpvTzsAPGrU7/ZE=
X-Gm-Gg: AZFdTZcpZBHLtaI3VO4y3h2XPIEqod4UpMldYtRYFqSdM0hO8H4rFOEVVjcaZQZHaCo
	dFuPPceCD9Ctzn+MSods8oxK4i7Ej3rWRtzbZlIlTait6PgafUwzEKH2ZPVlV/dPq3TRb0RRpVi
	dJS75Mw9UA1IOzETVgRn+WKLlGGJ8ZQloT20gFmjbhUVUYXCX88fzzLgsKYg+JliddeTK5K1Xt4
	b4dbdL5ucDG7Rt3jjPzlDjTKcyCrU19YLGRAc99op4yvQDyZPFggvyhQ2f2cN9z6qHmlcQdptl3
	mW2C7+uCIc4QpKWwT5cGxlgYIam77PvIVIQ6w/t6t9Z7Nf/WG5I0/LnYb+eigI4I3Wrl+7NtrXT
	BD6RrLvVgGUUY2Qq/PWSxVuaxpKX1Fg+EQb50Qglf/cpDQVr+s5jdQAXLCJ3kDfvTxUllryB3yG
	h7b2/aw9lbGP1tZgAse8Yf/Cz3nVqbFdQdVTPeOHk/K9BABs7RuUFqUkNk68eTndwAG9ZSg/Y/3
	o7TEaPn7pb7gmkRt9huRIfQpArsHnBf5HTPMVzDpWBjtazI7J8AtEpRYsusONAtX9kGtfVNoOCV
	/+pPFK0jOg3MFj7KH77fTf8gCj6oj6SGHm48rxZukdC9R4cq0vUBGnRmIuImHgqDCoC8yw==
X-Received: by 2002:a05:600c:6610:b0:4bc:9068:fc5a with SMTP id 5b1f17b1804b1-4bdb28c2582mr51462505e9.19.1797720974254;
        Sat, 19 Dec 2026 14:56:14 -0800 (PST)
Received: from so61 (p4fed3c15.dip0.t-ipconnect.de. [79.237.60.21])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cd03dasm5978583f8f.55.2026.12.19.14.56.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:56:14 -0800 (PST)
Date: Sat, 19 Dec 2026 23:56:13 +0100
From: Christian Brauner <christian@brauner.io>
To: Josef Bacik <josef@bacik.io>
Cc: "Serge E. Hallyn" <serge@hallyn.com>, 
	Micah Morton <mortonm@chromium.org>, Paul Moore <paul@paul-moore.com>, 
	Alexander Mikhalitsyn <alex@amutable.com>, linux-security-module@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Mimi Zohar <zohar@linux.ibm.com>, 
	Christian Brauner <christian@brauner.io>
Subject: Re: [PATCH] safesetid: don't print the raw value of a kuid_t
Message-ID: <20261219-gerne-grabbeigaben-pyjama-ea6152d27298@brauner>
References: <20261215-b4-safesetid-ids-v1-1-17f381ae737c@bacik.io>
 <ayMGEE8umU+y4T4s@hallyn.com>
 <ayMG6nruT+JAv70w@hallyn.com>
 <1797520657.2b5adf290519e3b8@bacik.io>
 <ayQO+N8BCxSszTEG@hallyn.com>
 <1797527289.bdf261c5d0c570de@bacik.io>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <1797527289.bdf261c5d0c570de@bacik.io>

On Thu, Dec 17, 2026 at 12:15:54PM -0500, Josef Bacik wrote:
> On Thu, Dec 17, 2026 at 10:34:00AM -0600, Serge E. Hallyn wrote:
> > Is there a mailing list or git tree where the changes for 'isolated user
> > namespaces' have been posted for review?
> 
> Not yet, Alex is still working on them, they're a required pre-requisite
> to the cells work. You'll for sure be cc'ed on it when he sends it out.
> We were hoping to get it out before the holidays but there's weird
> corner cases that we need to get nailed down, so it may not be until
> after the holidays. Getting these random silly fixes out first helps
> keep that series limited to just the feature and not all this prep work
> + the feature. Thanks,

Plus, it's really wonky to just get at the raw value instead of using
the proper helpers.
