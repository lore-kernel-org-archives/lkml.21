Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796944060;
	b=ax6SWYZIqFBCIY2mGKfvC0FmuG52NZV/W9K3/Sagn/N4ZEhceqtTGivNH6wbqFoYMKTK
	 gtcVTKz9i90cFssGsZ4/f9n+jYno9gNb5rs6tfHWuzJNUFambYyQ19dg71DMlSieAtHnS
	 6+b237Abo6hKDjMmUo/EY7rDbuYc8g1ItrFT4eQoALutaXddFKBjt0i5omz7cn94tH6vn
	 F39W9H8cj94kOl+wgb2uki/Y6dUAKqhc79Qpwe1sBX6dN6KeswQf6O2gJ0NPFXlyqaDJX
	 Yp7XeT+IBS9MteyTYylpRg4J4UYY++lmcwietd1VWxUZO4sc6ZAKQ9luEXUxKTgTY9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796944060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=kzib8pTFhPQ2rf67B/obLA5eavaPAAp2G6WMbr/y7AY=;
	b=QscCOHbLskO4lSuHPzZObLK6TQp14tAynKopYsqENV63P1z09Mh2lHEBCjbKr907uKWf
	 10eg1ZyyEVWAAOZWL3zApBl2yPxG4hvPZJh+qwXjtMMKyH4eJNMRGWdRx1scbfiKNZd3T
	 Rlxb52oqa5qEcx8dP0IRL5zqlJ8k8aW66UZmlMsQIiGg1LluwvIdqOLtn8outCVie73IT
	 qxUbY/R1EQQTblV+t5VOevu9thKVrC4jUjvqKMXNMoixD+eHK1SZ57mOZ8sFAbMvq3kG0
	 5ZnJb4sIrsGCBcBKV0kj33bBWzLZ9rROtI774sjT3PHudnhLxdF3Qpb4CS10CklyUqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b="ZvR7/W0S";
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45DAD606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:07:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45DAD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=ZvR7/W0S
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c553eed3da8so50702266b.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:07:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796944058; x=1797548858; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kzib8pTFhPQ2rf67B/obLA5eavaPAAp2G6WMbr/y7AY=;
        b=ZvR7/W0SpYtYlGd+4iGzPB0lD1yOMxtalFCO3Pa9qmvfM5c3RsGrC3Jk6NlC0iTtKJ
         Jg9PViFr53YEmwqCa1jeJgND7Y9oDjo2G2yAjptCUao2lcxaSNa7melvLsuWdFvqXwPx
         MDM+kHos5cWyHWjX/+KabktufD9ZmCwliQQZo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796944058; x=1797548858;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kzib8pTFhPQ2rf67B/obLA5eavaPAAp2G6WMbr/y7AY=;
        b=NAODnen9hsJGca6BrwVWNZZEalrJ6hBUjUVhTjouDWB2PXZW1TjdjBT8AhtP9Nrihh
         JUTLj2SnpzXSjvu2C6Ni7zq7zEXQDB5H69/udf6cQP1esGxFO+sw9H/Bdu2o7UMv43NO
         SQ9WEccngy1lhaTpkbFFA6z61zn6rTR4HIcDycM3ISQFivUciSzplvmw1fq9CG/DQtzS
         l3IRewlLiBR5c5iqM1Q5uUm+kPOKsDN2Ifmifv2onoF9joK6gh+5G8HisuQGPQEDeQE8
         fZRcbEhQwC41uHRDPPmrFs07kTaCPyCvz4a0Yk8fWpYZlBdibjaFsXdweJtBpoL+zgXt
         7xmA==
X-Forwarded-Encrypted: i=1; AL+hErEjj1PgFrNY6EVInO3cJiR8pFBlvVLKILOwr0XiMebfJ4CiJG2ByMqwLHs+yw/JiYGQ/ozeubRFbFbSx0k=@vger.kernel.org
X-Gm-Message-State: APuU4Z/yCH2t592M5E9Ok+6LDEIQ93Az0U76JEnQupIPZu6VRB3lghKS
	udJsBPhbvplTMiLArWLoSIy3grdEZpBYglcgPQPyE6Dzo6UjjA7b8ADgflOSZPnc5evZNAF97r8
	qsDLxoos=
X-Gm-Gg: AZFdTZdvv5UKfbTPymXCKJQygtZ9NPlL8l3pmYrJgY6hRZgEnlp4cPgyEAjF1vRYAMf
	/REDGYEZjhSxlaKyChO6M9YFzZ64C5WdnVMqWe20XeXyJagS2SmYV/TRSRJRpJ0nJjQDyioKVLd
	Fbd2C4Fg7jZE+pLqlZmet4WfHZpolTgZy9JJwG67EE3qrtllT0xfZKrl487cYHA1qFSY+GJvDvN
	VtESjzZG++9U1oxpnUuF2XL9D5x56gjwppA75DnOjQP0Rr3FDJ/O05LdPyN1PhUxOsLnakay8/n
	Jctho8DqKXzQdEKnJcwmqZj7MSr9E5bImxNtx+SXHqTQwYWepE3bmX2kdN9GtZ1IV9PFIpCYNYg
	Gx/V/CMKM0WorAIIL6xwYqnAox8A+kl/fLo3/3HmWMvRoZtBtqwFwxvdOb2bw4EGs9Vdi0aiCLc
	4yeRWrgKBbbo2BeaN8yec2LGoblKjFCXBD/536xFbvMMamRlcD/gdITS0xZ6hxIy7229jD9gFHW
	hOQt/bD1OFYFrqTdsWD1nfjJILCwk+8Fxo+FGDlpDVueduGLgG5qKBOoyjeRTcqWQs6sguBbIcp
	NZpwjeEyajCXxRqSgUtv0sllb9tYyERPu89TNd+TvYrs5jkCCPd+EiOu9kpWGbHVDtHtp5rYdWA
	PdFs=
X-Received: by 2002:a17:907:608d:b0:c55:4633:c206 with SMTP id a640c23a62f3a-c55d117802emr39641266b.31.1796944057633;
        Thu, 10 Dec 2026 15:07:37 -0800 (PST)
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com. [209.85.208.42])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0950130sm21201166b.19.2026.12.10.15.07.37
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 15:07:37 -0800 (PST)
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso337466a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:07:37 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEIVWScK90yvJzvBD0LmHibGnHZfibjoagVNKMZd7P+1tmW9ObiFeamIkQa3dATZdPmTGXlQw/iJAy+he8=@vger.kernel.org
X-Received: by 2002:aa7:c508:0:b0:6ba:90b8:6584 with SMTP id
 4fb4d7f45d1cf-6c16be0a880mr363893a12.27.1796944056723; Thu, 10 Dec 2026
 15:07:36 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <5d17a6d2d54434e8de52150e35a5eaa948756bc0.camel@HansenPartnership.com>
In-Reply-To: <5d17a6d2d54434e8de52150e35a5eaa948756bc0.camel@HansenPartnership.com>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Thu, 10 Dec 2026 15:07:20 -0800
X-Gmail-Original-Message-ID: <CAHk-=wj3knYw9QrA_pD2uGJ3GiiwrzzU9tVJ_Sh+q4ZOAfA9kg@mail.gmail.com>
X-Gm-Features: Aa3M54oM5vTI7HJyDlbpnpxoRESz-G-3II43pTcLuqxpnsjDdttExx9ONWfm8HI
Message-ID: <CAHk-=wj3knYw9QrA_pD2uGJ3GiiwrzzU9tVJ_Sh+q4ZOAfA9kg@mail.gmail.com>
Subject: Re: [GIT PULL] SCSI fixes for 7.4-rc6+
To: James Bottomley <James.Bottomley@hansenpartnership.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-scsi <linux-scsi@vger.kernel.org>, 
	linux-kernel <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Thu, 10 Dec 2026 at 13:56, James Bottomley
<James.Bottomley@hansenpartnership.com> wrote:
>
> Note: my signing key has changed from P-256 to P-384 but the new key
> should be in the kernel keyring (if not you can do DANE auto locate
> again).  I know you are prone to yelling at people for changing gpg
> keys, so I got AI to prod the NSA into thinking someone had found a
> viable cube root attack and issue the P-256 warning so you couldn't
> blame me for being forced to do this.

I'd like to note that if you hadn't been the crypto twat and just
stayed with good old RSA, this wouldn't have happened in the first
place.

Christ, people

And yes, the make-believe people will force us off that due to -
checks magic 8-ball - those non-existent quantum computer improvements
in a few years.

               Linus
