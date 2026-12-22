Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797948983;
	b=Mc0ALKfBN/KubT83zjvldFTjsdevHLKsjhq3Z9qnxKirmruucejhqjrceOTmEVLePpCC
	 OlEE7WTnYFOaZSOiWE8czSH8HD29C32dz3EFcCb+zA5+wszIyOy4bXS631vzNotY0SC9S
	 kvC59+YBOqJvVoj5Gm34vOs5bRKEq42qoIzpneAAr6zdGV7+MKjczRVkeokXSlr9THQjV
	 yD6FFGUe3AII9eqqF5miGGLacitVYmWXIhk0UURC/DtThmDoqRosS3lJX5kYr61cjARC9
	 ZWmMIm+MG1f7toT1L/t3HLJIJGQvg5RXzJL2OCe62A70ss+X7zpfLnNizTPjWRXpw9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797948983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References;
	bh=d2CpRitvbJ5G6isJPggLVMmdrw7KRXx2fh807Uls4WU=;
	b=rLzK50B7VB9lefOREScQbU5VOSEATEf1+YGvOTl4064ujbvyATu+rONjR3k6x+VmIEjM
	 FudawaVtULFNgtGKk/f4ctaXicW7z3sVtkWJRq63nyDctq7goHouCsNKSbM1hmXHA5mvf
	 u8znkmp+CaMV51WV4mnz/HnBGHk8CQp/gCb+YkVAbtW6/C55yaSsq/VmL+hQ494nHq9w2
	 o1cjOCSxrJYMh7o3YgMTnfa8NJHzi2mPyhD0srevS25fjX2kjqmTUUDnmWBKHsNr37gRd
	 869WSVyeoKzRMyrUuSob+2c3GhlvpaYRE1qC24FmVuRSvbXlLWeSd7Tjat2OewuE74A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oAsYgvzk;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C006C606A339
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:16:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C006C606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oAsYgvzk
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-387486ad5abso1570398eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:16:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797948982; x=1798553782; darn=vger.kernel.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=d2CpRitvbJ5G6isJPggLVMmdrw7KRXx2fh807Uls4WU=;
        b=oAsYgvzkgYTUUc0n7HPpVvAJoD/8H2SsuZpfe6nPlXp8G4MlwYuhwR9/p+NX0GdM9O
         cLlIUJqBKEcXy2w8R338ep+4rdo9ULjmVMuWemvcdPVWmPziQSuLjX7ZAiP9PDpTPnFh
         lcl8x+AV3jnN7cGi/7Unb6EvYD1fwGKQnVGH0F94avGvKDXLwJJiuswz4cQ8bHTw0YEf
         noiVklfNoQ8Ewkm+pNAkrP4ynlES+qmGHIOglVNFqaaJ69z9qVrs4VitVoQyaPdvBcOZ
         EgCu2vN44FNrJpMzlbiZOTrelTFcbu+CexLyc5NNPwVfLfDj/BR/QdJQnYCiWTFkMwR/
         e96w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797948982; x=1798553782;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d2CpRitvbJ5G6isJPggLVMmdrw7KRXx2fh807Uls4WU=;
        b=rtdPQvK6tlY+VpcxS/oYhVKTlRQe5InGjrICP174w/7wfydOczjlDXq76kGandpV+h
         rts8zg/w4R3Cozph079rYYxagJMQrb+ApGF+7K88FUDuulMBVq48+Hq++gQ4rXUGX8Nq
         BlD3dDBbJmQ+srWAYLsdrgKCcIto2MpLxUh6JFR0IL30YKdArixRUZuNPKDIibgnko6c
         dGGwNScpN8H/hdwnD1d5wYjzXlvCRLWrnhx/c0KP1Y+6jVq3hfBynKoZsEHuhrVwVhj1
         8CunIowjx1WXyXqEGFdI+X8ahDHXmvdEp2MYMJPpNeDP/ks8Oqgayy4oqCOU4ofBIJRn
         co6Q==
X-Forwarded-Encrypted: i=1; AL+hErGW68lhQflcMtPL9Fxd33pY8KUQ5AV3odO4jDfox4HirtstViBRtXGQB6jS2seJLwPL4RjGVRueMDfLj24=@vger.kernel.org
X-Gm-Message-State: AB4q+uHF3xnXJlhESxuSvC1uPf6MaSTyph6R71y4uw/Rt58Gi4nBac1n
	6/HYtN3sUOM4q7TwsHjIE0hX3a3+4AUA7vn6RqnM9blsvxs3z/asrPdA
X-Gm-Gg: AZFdTZc7U46WtNcsvKg3Rw0Gk9TzUFFLpTSvCX1abdx2rEI3Tlk2wiGy8NBg5VYzSM3
	UVSw7BfINXGxCta602McK+7vHYmIKsT6fpOHi2khRYQpi34SxyFyLHQuXuEltyCXocqOkw3KTaB
	Tc8LHLEkfP41sirPUhQXtFHSuXp2qGS5+3xfCjQTKO6k/1SfGc5yXASABrzP1RxG/BYF1Dci1wq
	NYC7a8X/y375lAvg6RE4tQzKoAvsi//eJ3R6ZryfoPZdigdzXoL5F195LiotLO1JkHfAB7XtO/U
	8HQVWbYkaGacdKSPoHpyAGHxTYXApE9RMuYnRh1Z5D7/NzKTGGe6UYUzfmeFtviSDrQHn+gsdSz
	IqscoIlVP7Htj9I0iWnuDp/yb4b8jzaS2IFkB1V/u7tK/aw3CtY4NzpuIkDKF2S3ZnWOlCDuaoY
	87QORTPZer56HLniRJ7FGVozL3aFd94rP2CFlzaEdvC7IzfxGXxY+sPPkOOlMmyJ/5UrcBztAxt
	ZUtL0PQ3nXBCSMaP5kZb7HpDV20I2d++qaXe4QuF3xRDaf9oRrRMs7Oo5AOQfizuGVlSRyCA/93
	auJTACN5deg/Dyd0FvNYrokfZUHdQiKU9nso4wSvlPm+CeL8
X-Received: by 2002:a05:7300:504:b0:38a:b962:e61a with SMTP id 5a478bee46e88-38b180cde8fmr2933271eec.4.1797948981693;
        Tue, 22 Dec 2026 06:16:21 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm33666206c88.7.2026.12.22.06.16.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:16:21 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Alex Williamson <alex@shazbot.org>, Narayana Murty N <nnmlinux@linux.ibm.com>
Cc: David Matlack <dmatlack@google.com>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, Vipin Sharma <vipinsh@google.com>, Raghavendra Rao Ananta <rananta@google.com>, Alex Mastro <amastro@fb.com>, Sean Christopherson <seanjc@google.com>, Jason Gunthorpe <jgg@ziepe.ca>, Rubin Du <rubind@nvidia.com>, Josh Hilke <jrhilke@google.com>, Shivaprasad G Bhat <sbhat@linux.ibm.com>, Harsh Prateek Bora <harshpb@linux.ibm.com>, kvm@vger.kernel.org, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, llvm@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, alex@shazbot.org, Madhavan Srinivasan <maddy@linux.ibm.com>
Subject: Re: [PATCH 00/15] vfio: selftests: Add 64-bit PowerPC and sPAPR TCE v2 IOMMU support
In-Reply-To: <20261221080635.07eba344@shazbot.org>
Date: Tue, 22 Dec 2026 19:36:03 +0530
Message-ID: <jyl1csvo.ritesh.list@gmail.com>
References: <20261221143109.90438-1-nnmlinux@linux.ibm.com> <20261221080635.07eba344@shazbot.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

Alex Williamson <alex@shazbot.org> writes:

> we can't even
> get SPAPR support for patches proposed on list[1][2].

> [1]https://lore.kernel.org/all/20261204102826.6541bfc6@shazbot.org/
> [2]https://lore.kernel.org/all/20261204101403.6ab8973b@shazbot.org/

Hi Alex,

These must have fallen through the cracks due to work related travels
during 1st week of December and then working through several other fixes
and patches to get in shape before v7.5 merge window.

Will get to those soon! Thanks for bringing it up.

-ritesh

