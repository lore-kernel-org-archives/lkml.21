Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.130
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796383177;
	b=Z/BJ4do2g9JxJdcn0sVJEEu/ZchJAx9nQwGsJRzDeXfgGcBRcBeH4wVIxpbLF2cdpaZO
	 pmVMxUYFHYr0wgWngkVAGD+ou1qDOaZke47mdzC9W/KrawLfR6SM+j8mA8ARo0UY2/8lu
	 yQq7WaiqA0DOUSJUUMesP+z42ocBXO76wEfDjBtWDN7Lb2ak4dZLZo1ZgkxrePLV7btge
	 G/j/crM1Aq5PlC+4d9krqOKCaixSIPM8FQ0z4fC6PocCFWA5LbnGmIY9RZCxWF6cNxSC+
	 ZPAJqxiaZ3FQs8hefJ8mH3gYRsaVNMHUP0qPlG6fvhNH5e4sSoQ9qWD3Ezrq45sWVRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JncUoVqcSuHartHeTijrIGrG3IQ3SmEcNWJkStJ/Fxk=;
	b=xOPeNnu+wlik4nFhVQqHIyRK7O6V5pEgyishAXERfYed41JAJW/s6Y1CBlauFJDOBzVf
	 wf+/sCoeRWQOIXGgAMLYYflaXw8Nm5dhLYTLTie2M2YO0uwNL8Qezl1S/6OeQjykWAYUC
	 D6schFYvMTQkYViH2r6Hg9lwXv3NUpZK7SIH5UsnfGVTaW7l7mmKhdQZP1p8QCkRZctRI
	 7gyK8jZ8YIrummxjlxy6rq0XrAKpEArAn1VwCUx8MErgivGxdp/BaiKuPy29e9gjD5T2O
	 4PP7lG+nZxGyaceDnPEc8lq0PGl7rt9oQPJrgQ3M7XUslm4Cdtt4PsBTmq6YmyG2SIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qCu+MaHZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.130
Received: from mail-oo2-f2.google.com (mail-oo2-f2.google.com [74.125.231.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5FFC606A330
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:19:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5FFC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qCu+MaHZ
Received: by mail-oo2-f2.google.com with SMTP id 46e09a7af769-8629f20d968so254334a34.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:19:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796383176; cv=none;
        d=google.com; s=arc-20260327;
        b=syxJLPeZkey27Ml7H36uUh+qQDOnPWaBBiG31Eal7bqfSsA21PIkFZhwDMTuV3BjwQ
         p3xHHX2ajQraeODg336kIE0IGllvFod5PGUaAqXMhsYzXY4vsFutx2ACywnF6tGY2HQ4
         JI8224rbtlmZ63zTVXytP7E1N19jG9HewOIkUR0OvtQEXbRNGMQaWSjdb3QuG1ctWvfh
         t7RcHRExcMIkjbr2s49WuhixTAtW0FByHjtYfQ5RJG5osg1v+EC465LbX/7TCghQfw8i
         gJzY+UJD7XI0Mgq1IhtzKXifRm1imTjclwyE7eiKjXpo3B4VfYaECMaorDGI+yVgPgwf
         cS8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JncUoVqcSuHartHeTijrIGrG3IQ3SmEcNWJkStJ/Fxk=;
        fh=JXiovv55gP/onTGOnclRWkBFStroXvjuLj7JMrnJJFM=;
        b=dR6SWMHnb+PQfv7UGKX+aoXcv4DuJChNVng9agjIsYd4gRacbVSY5HuX/x6xzmowAL
         3ZTOiqpf5NhFHGT1rLpvpptNwk+Q/SmlwutO9Dhd0BuiwT44UV97QVMe9VdZvnZcMage
         emfHwT/wxrWr4DoGDNDJbY1mrYqDOdGxfmUwPpAay4oP2VQIWTyVeqt6Pgpf9IGO1C2I
         EAMJCCcby7tYQ86KYlKJkkqybC8/193M7qt4R70lbQi4qf7blwKYNRXjEAunE417V5q8
         Ua6K2zlEIAagx2qMgzFLGzQSIBnISkOflvDxegQq6rQjLHnA0Ev257kzGUKZsWmjEB8A
         yJJA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383176; x=1796987976; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JncUoVqcSuHartHeTijrIGrG3IQ3SmEcNWJkStJ/Fxk=;
        b=qCu+MaHZVyQD6FVlbnhN3LKyPJZUiBhBZu/mUAwH2SACXY41fTKUf/4OdN0SxOwWmw
         +1bCTYM3MBgTVjD8YiE174pX7qQZIHUkM4857BXOk5fW7idO/vwGGXn9DEuEJ8H58gGc
         JuErHpRi3D/gayQQPIycM6MOO3gXX9QRdkHNejamZLO4LnDfY2S9YCeeXb+OQ7NZBjPf
         K0RfO/x5b9zMCBf4hRZO0obAi+2anmpTN+MeU/YT3MH6mjbCX2vri2WVEN2yyDnqf7Ce
         mpfUUcgFYmqnwCnnWbkuRdwsCeKBOkWfoMpSXs2egNbKo4ntW8tk1TICY2QWzHZTkycG
         Bdng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383176; x=1796987976;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JncUoVqcSuHartHeTijrIGrG3IQ3SmEcNWJkStJ/Fxk=;
        b=Y6YO2EmdJOdvZKPlzX84tinPKTHo/HMQJS2eFNlzUbN+8F0Pux/u8FMLHBZ5jtxPji
         eSqINmkY2K9SXYUYxqNcD6BGQ8Oa2lUmKFni+IobFdJW1HLg5hR0fKelU9+5yHhC3ibB
         s4fVK/N6TWznN6cc1UaTIm5vSvRmkXZp109k9wFdhYgrzthDTM6WB3ZQjwDNeI7RC5bj
         WCdAkZo6xdHzxJUZ6rJrj22EN0B0YILOANMVx8TTC9jzrMVH/2Z30lmEVvHh2Wids7j8
         gqbrAU7Q9O3UPNfInQAad+LU8mxnLHBYxFSTMy2+iU+56Q8nuLKqNSBLTTUhBKFiN93Z
         /3Kw==
X-Forwarded-Encrypted: i=1; AL+hErEgwTUOc+DzgvTAOfDLXr1bOyah06djo1NRXZvdPC7jmMelJC08r46ajr8jLAF1wryWQmLDgts9puNsLng=@vger.kernel.org
X-Gm-Message-State: APuU4Z/SqqjcnISaFnbDr8bNy4bAJ6mkGG6BDcKwZk1NQbHihJH7FFEV
	UwpyJhd+zjZMY0lHVaq/Fj210iWCSHbW5JsOuLgiPS9MLi2KXjZiloTyc9bFd4+4c0bPWUlpnHt
	4q/wKeW4oHz1DHsRbspwAY4eBNSQKDyE=
X-Gm-Gg: AZFdTZeaRVi7CyFPHDJa0zPhtYQKwz1VdQFjpGRkg+AR6MiXJRZoZENLdONioJxZW0Q
	eXlXn94p5kLLaTE8NEe/pxB3imGSF7bH/vD6/AcZJPm0eJaqdo4eAjdO+Zz8PO/V3x1yGOoiq9u
	gdabbDOyYhgLD1ssKznWwm24RI2N/14RbM0ZVjZj2bkd+hRDsFkUTd5zrbsriy/RTgf39mzLuor
	qyvz8VHWCrC7XDDEVQR6AijdyjM/+TrVGnipxEcBRQOFgO/N9K30xrmwDZeDLCJdSBXCTOn5rdU
	j1QZLJf4oYbCe3WpYmvYaOlNwVNgKxJKp+LfCnRW1/coBL4Z90cLkb6Wi3lLQnDitPjlH6jNOvM
	GOmy2AIgfH2mCrXo+N17ITeOFwpwuCSyktpaideSKGi1VYP0UWbIktQHVFe+hkmX/uUq8EKM8Bd
	jAod2LkE0ywCSdEVeuKJjD3riYvmmsd7wmqGlOH5uyJiP+nyQccbNb+Q==
X-Received: by 2002:a05:6820:c7ce:b0:71a:f121:3f7b with SMTP id
 006d021491bc7-71bf208f59cmr942885eaf.68.1796383175699; Fri, 04 Dec 2026
 03:19:35 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120085135.40368-1-dennylin0707@gmail.com>
In-Reply-To: <20261120085135.40368-1-dennylin0707@gmail.com>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Fri, 4 Dec 2026 03:19:24 -0800
X-Gm-Features: Aa3M54r6VeVDfvytO2QROs50svBbETlt9UIAKY0Tlh3-mYMaQqRVBOHFRYEivLw
Message-ID: <CAGEkeHcWN-gpMszvS2srcsSN4yVjdP=5S1f1Fhwzt7NLYgyn8w@mail.gmail.com>
Subject: Re: [PATCH v2] sched/psi: Check CAP_SYS_RESOURCE in the initial user namespace
To: hannes@cmpxchg.org
Cc: surenb@google.com, peterz@infradead.org, mingo@redhat.com, 
	juri.lelli@redhat.com, vincent.guittot@linaro.org, dietmar.eggemann@arm.com, 
	rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, 
	kprateek.nayak@amd.com, cerasuolodomenico@gmail.com, mic@digikod.net, 
	gnoack3000@gmail.com, didtldms2525@jnu.ac.kr, 
	linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 20, 2026 at 12:51 AM Hungyu Lin <dennylin0707@gmail.com> wrote:
> Unlike capable(), cap_raised() does not check against the initial user
> namespace and does not go through the LSM capable hook. A task that
> creates a user namespace has a full effective set inside it, so an
> unprivileged user gets privileged triggers on /proc/pressure/* and on
> delegated cgroup pressure files: windows that are not a multiple of 2s,
> served by the SCHED_FIFO psimon kthread, which the N*2s rule was meant
> to keep from unprivileged users.

Johannes, Suren, gentle ping. This has Micka=C3=ABl's Reviewed-by and
Tested-by from Micka=C3=ABl and Sieun, and it still applies cleanly to
tip/sched/core. Could you take a look?

Thanks,
Hungyu
