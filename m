Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796846718;
	b=p7Ug9UoPVDcRlxxR6HyyY0Yb2FrHahPT9cGlGM0/gd6giVGC2KGps5L6JRzHfAQWX7ei
	 79dHWSSp0W2L7vJRK50+Jd6tUbBuB8urmWjZ23NOvXDHJYIpsGVXPyAwDOaGHvZshMMDL
	 H4dL6VBNP6s+qrBeo6VJYVVXH/57c/UgFfZSBjIZEz87YxBN1qP5QN+te4/RZGwd+Lmyp
	 jKaephuOFA6vNqbjrEMqdWMIQ+jcT7peoy4+ED4VMGZcfGxUvIrwiTfApoAetFWP/0tcp
	 7JOIx74HHj8wutg0wo3eqbYMIO+TZcLI/GR4QUPI5pkU2ArmbadUFKGvqhGDHm2ExLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LCYkQWN2QeFVXSqecv6GegpT+6JDCaaUYQ9Dv5bzdkU=;
	b=mSsY5F9rmH6Qj1EVQ05FbZYajE3BrHgbWHlNIh0SYRDIUXaNTbouPUjUl1znir1vK9Ji
	 VT8V0SOD+gLF6FpYLzp+d0525K4t1kJoZ6PCKb4GxUc7/h0R1SitdRwICesoPFcVOygaD
	 PUACecGoNrG5Jat5jRJsxq/tDBN5LrDSfuaKQftZM3xnl8hlgCZul7ywwdwKnC6PL3X6F
	 aaT8jD7GCMLkMcYudYTVPiqdbMAEImG1OkpDZNQlQsDSdlEp8+IrnTecct1hx+ad0QXz5
	 C43QFHNLmqsPVAjKijgR8AbVHajtKpCPlwVH32T/N/giXqrXGCU7v7q5+pxZL22YZpg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bolyki.eu;
	spf=pass smtp.mailfrom=bolyki.eu;
	dkim=pass header.d=bolyki.eu header.i=@bolyki.eu header.a=rsa-sha256 header.s=google header.b=TuNi1QoI;
	arc=fail smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFA43606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 20:05:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFA43606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bolyki.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bolyki.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bolyki.eu header.i=@bolyki.eu header.a=rsa-sha256 header.s=google header.b=TuNi1QoI
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b4e18369c8so8378877b3.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 12:05:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796846717; cv=none;
        d=google.com; s=arc-20260327;
        b=NO7XdwuLv4D2byApAbxmaEN6B6P+8xboG4hsVKT98XnaHnw/9v6zuu7pWdV9R2ZCM+
         q+jVur23uK0CxQbhVhBVX6hHxL3cY9MqBPWQl2J8W+v6wQEnjbalPoCipzP6dwfc7b0n
         dNdt2jzsv9DoS4HcUWZ6vQzKD8QSqWGAoJ6Iy8QCa0yfIZnQS9PTXqKpJa6iFbhufyI4
         4Klmzl+nFRYmIYRzYW+TiqR7bjr/JIECmBF3tBSKXlvrNplpYBzLvvem8k13wLWCmTv/
         lHRrdWIGEhPeH2lf7qRUEaBwCtG3flqP+si1csFkHyhlKm7izj+vTNzFqPjTxbdQahCt
         Kjog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date
         :mime-version:references:in-reply-to:from:dkim-signature;
        bh=LCYkQWN2QeFVXSqecv6GegpT+6JDCaaUYQ9Dv5bzdkU=;
        fh=87SvYzLXxIw9eaqT2qk/rl12XWyoL84TwBc2TG6MtoM=;
        b=C8zUrYl6W7d3Wc8vyshDyOFvGZyQ1Stz0l1dVoE27+VHF+n8fyepE5W6tjPqycpsa+
         Pgg9jwse0oF5GZA0LGkeMArYddCoOGq8rXfHPgh7Us09PBOCt7+F63qu5KC4Cv3DbKr8
         ZsSYw+ABvzikwyTl/y0spNBSbw+m7k0wkOWqPltItvuVVKhOgMq7RSjJjunYWs4IwzcF
         CQ9zW4jd4YmVaEzABRJsaLn/Phyct0lAlLD6aOTe4gzW/IZ9N8XtXio0t4qFXyzqSUlT
         CdcmPBgJaKfwmBBQ/nKfxYxyv5BbVbyaQHla4v90xF4qF/bARlaslA89xPznFKC04TWA
         Z8dA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bolyki.eu; s=google; t=1796846717; x=1797451517; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LCYkQWN2QeFVXSqecv6GegpT+6JDCaaUYQ9Dv5bzdkU=;
        b=TuNi1QoIfFr7yoE6YBdHT+Roy5X6P0tyR8WopdA3tdqMdU6feYOylm7zvMKEKevBg0
         G1r+I/yeuT8gQja4qFsPoqjNLMdUyeymBUMucNXKcSCE9SFWoXlP5hD98XFE9uHkbHV5
         e8vTibaPj03vsp4bjDwNaGax2cGtFSfjGuRbWDTPCJ+Hz2Z9o3yeEQTyDE1c5GKHYzzo
         J0BHSwmJym/+Tuv48FzVf4aDTtLoGWRnOiH9RrFeqLOLL/tK7SjmwqW+zzjORHVnigb0
         HapZ108NSgYO3i85i/qV+ievUi1dPvkYgtGXd1ef47HQwO+GSrHPikrqJyM4/QBtRHpG
         G5mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796846717; x=1797451517;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LCYkQWN2QeFVXSqecv6GegpT+6JDCaaUYQ9Dv5bzdkU=;
        b=FsSg/lbn2SYq8hmLP3XU7s4fh9rgQLPVuVkjYaF6XI2RrJvvhJl8WFim66lQHRVeDn
         dwYSW8lGjyKkJY8rGp7GQNoctKzbP3YdOKLukA57N2ANXCR5yHJjqnmeSomwTIj2Hwrr
         LJpJZgOU9Ge5bYp/X3w0/G7XaJvudacfBVMykgJjS9gXEnuT6Qy6YGCpA10QyXqZ0jI2
         tIH9yTO7Ioq71fp25JJRVrzgv86RTiGra5GfWm+Vw3RN+ocvh5npWX77GkzKQRqO9FVd
         5pgGWDxx3cbL5OjfpmendFBREvwYqzVdT7pqE+nzCclukrk9fBhC/xQ5Z0jxtJXKzevH
         xnpQ==
X-Forwarded-Encrypted: i=1; AL+hErELar0qAEr/mRq1cVdIRGzbHLMOWoUPgc3DKpJytP32Wh+i/VrLiaU35sXrnu8wGuOUzWWE6t2iZRXH4S4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/eKn7Fs9lANno5mRU/uE6jgCQPJwldP6prtui+8DqIY1rvKTkT
	LEZ3iDhDvhJOEAwZM/s3SIkwIxc2UNGvXvxh6ln7ZpXUH6a9rzBBBKGecxG3K4QeP8KpdPO+bhv
	fswGp4E2SdvMDOmXP5gCq15QpJ3oeYZxabNbxOwz2qKA=
X-Gm-Gg: AZFdTZfQTM6Pb7WATk/3zk0ywLrO0VfWrI9JSU9qRndX+0ykqgIdXTvwk4VunH/HFmi
	nTJJuI5WQcPQ4hshxmbpQ6ov1Q+ICY01XOjcH345J2QBVyirYsHHhFQ8Fg7te2eRQojRkcHV6qR
	861GvrB1eCy2JQCdXjbglTMieJyCCIk2E/xnskTzxX0sTNyw+cuYr8aGK3CTpJjBkSVuTz+49gx
	EX9dyrD8c7+ebPG0wJJCyCqw4uTI/qvXwvpdSq9oaAVrUW9Tb5H/pdrE1iOVbniLwBXaOsaupKe
	Epgma/NuaewzvuWMAtYx0ASFI2T2hTLheALx2LvELySm4RcEWpm1pNLKI+Fm/VaGmovREyjH1jl
	0Gu96jXWthJZKWbTtq3g419wdl2+se3PkXBW5nt/Rh9NJRvpra70+ny2Bu7T/9rx6ewvkb+uLDB
	JhP8u0p60eiwpD/6bf9I0yPZe3wKp1110bYkuAow==
X-Received: by 2002:a05:690c:288:b0:8b5:5da1:618e with SMTP id
 00721157ae682-8b735a95d41mr14553707b3.30.1796846716752; Wed, 09 Dec 2026
 12:05:16 -0800 (PST)
Received: from 726680399651 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 9 Dec 2026 12:05:15 -0800
From: =?UTF-8?Q?Gy=C3=B6rgy_Bolyki?= <bolyki@bolyki.eu>
In-Reply-To: <20261209111108.136545-1-ampr.mhd@gmail.com>
References: <20261106200423.37769-1-ampr.mhd@gmail.com> <20261209111108.136545-1-ampr.mhd@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 9 Dec 2026 12:05:15 -0800
X-Gm-Features: Aa3M54pa8EvnNUPZa-in3KO1Bhti9Pg7DwHpDIpKpGgIToPZ6mK_T5LCsGUZLzk
Message-ID: <CADaX-_aM_ExC6WH_0qvhet_W0jKn_4zO2mrP=BPOeMCxYB=jXA@mail.gmail.com>
Subject: Re: [PATCH v2] pkcs7: Return -EOPNOTSUPP for data-taking algorithms
 in pkcs7_get_digest()
To: ampr.mhd@gmail.com
Cc: dhowells@redhat.com, linux-integrity@vger.kernel.org, 
	keyrings@vger.kernel.org, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Muhammad,

Thanks for reproducing it independently. Agreed on attribution: your
v2 found the
digest handling problem, my report covered the stack overflow it causes in
ima_eventdigest_init_common(). Reported-by for both of us on the final
fix is fine
by me, and I'm happy to test whichever version David picks.

Gy=C3=B6rgy
