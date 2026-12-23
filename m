Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.64
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797988866;
	b=S6wAGHo097fvZIVahWPanePlJq8rkp2OfvwqWnrmo6GTfJPm3P4yFIQs3eHQUEWEsjwq
	 fyEhNKoeaoIOBtt6PMSSsuW88CwiyTg4SZTU9LHI6xe1coFCnESISMBUhokN/P1R642yM
	 av0cG3MRCjUxf1I4LR7ERfSZNyQxy3YE3cdTnnLMw8TiWCOamXOw0ENqYcmjozsJkcPhD
	 rKEenpzX2l+w5FMdsmKnP6acu6Z0KvrFnRIwKNTIqbb21wHQ5UNGZwn2MhfZdoW7ofk7t
	 VWatjK4DqFC0zvAdE1KKTwczZGifF7gY29SVKl5ItBmm+W7va1STWf8JNPismAbV0WA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797988866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=tvgAsMzTI1dsckuRLpC9L8fOHfSOuJ9jIOguiwEZuMs=;
	b=nfndgray4Ye+7VyE5sw3MKL9rLXFGQSOXoLw2qFXTUUwbL7t0P4p0koRsuyjYtigswB4
	 Zc7d7x6tPyAzN4xIPqkz1gdJjgjAV6ANrbXouVD5grmOkuXkAeeq7PmIWnK/DM3EzZoxq
	 CpyVhb5MwCFkrbifbe7XROl+1CXxOdbPASyfvfZy2Zz7rttLBYdXRu6RPAVpblUJq+a9z
	 zaNTYF7LaWBltdt/499T1PfWOL7lTQxwfyb4/ir6UleGsinbFJ5VyGNXswTodYano+EiG
	 PDh67kfAY/dZzorfE3h5Jymne1aw5y8gh1425v/JREf93m21SoXoFKdZiKM0CHbFm3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FETd1Ftn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.64
Received: from mail-lr2-f0.google.com (mail-lr2-f0.google.com [74.125.230.64])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CF11606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 01:21:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CF11606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FETd1Ftn
Received: by mail-lr2-f0.google.com with SMTP id 38308e7fff4ca-3c2a750eb62so5780351fa.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:21:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797988864; cv=none;
        d=google.com; s=arc-20260327;
        b=Q3E4JocvHFKxDqRq1QAF5fsKhd2A7LWzFdqslkwIJRbIaDuQVverH1XXv4cJWBmooh
         u6bypghFUf7x/5PUg1qnBrPMQCGyDlZQlS9mXdKVVr+M5cXYdiNUcYbOig1NIvQJHSmo
         n34DZ7vUO8f4Or01BystImOGNOx+26U3nJyjnA2WOljI/+eldPkHACRtb3NkUAog5/PD
         9BEY4zF6JOBea2F8orMrwBCk2Y2iiSrBFKnmeIdOYR+Y7EkGC9/yrsUIMqFk//u58LGJ
         pLqNfhAuHSpohaw6FPyxlDi0bWEB+O4gcZQDZ3xYnIWX8m/05SS6O5BII7rnZhm3zkOz
         9qVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=tvgAsMzTI1dsckuRLpC9L8fOHfSOuJ9jIOguiwEZuMs=;
        fh=e/MpMXe7MEskbQpJXIU4c6tp0FfXNKPp8q5xrzF7V6E=;
        b=gxqNsHLuNYRm7KvPW1Axlzj7X0+nEm7U4qxgmAptzPC7o2SR9FYRr5UuQlM3fAQqj3
         ruBQwvObHcVjXDV+RTBSuyi+4m7/J2gsV/iATbNExut86kmK8vF36Gr/uuJXjzSeKaLu
         1FqhcLOtoJRrxyFPm/rScgcUlM93uAGiDZ7bh1cC9JORTNhflWaA7rSTVsd9Vkq3z1ZQ
         zHTRuljt9q5Ty2brlh2xtHEGkXWh83HXUVQNseP+ZMYQydM+nvsGONW8bwXunmLHuBw1
         rWa7TpIclihI8I/SXAvYFzMeDv5aR16MfjOo4/JWzkRsT8m66gxss6Njee1+uc0FWtO/
         JPpw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797988864; x=1798593664; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tvgAsMzTI1dsckuRLpC9L8fOHfSOuJ9jIOguiwEZuMs=;
        b=FETd1Ftnx1RakTg0Ke6yZAQDOvSMVebhJtpKBIKX//V6JnXZ3JK51S8ObpcebHkpwR
         MPWYeMuuMlZT7HlyflINr4BEbJTQOniPXvujRvwgbZ2Q0iwvs3pACl5kTWXFrvtStbqn
         TT4/PJgNmwjamU27r2iGWDdF/Fxua4EJFnpON9FGi4TBfEjz/LX81op+4Gd4dbFx8P3q
         96q2Aez9XLGUqIiC2HFFpf7Wv54bUF3yUwRNHr7dvt6b5qaOr8Nxp1fgIThPlwtg340z
         h7lSLv38Canedr/GucaFxfp6t/TOonYGurGbK7JeJDZha9HXOjHAyQU2HTifM+8lYpd4
         5uzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797988864; x=1798593664;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tvgAsMzTI1dsckuRLpC9L8fOHfSOuJ9jIOguiwEZuMs=;
        b=0yn5perFA3SE1E6vZjnky0v5UlvtOZKfpauBJqVFlL+Y5AfIVkKBQDWXYq2OTYFGkc
         IqlGAnuk46KTb1Yj5QfL27mvt8fg1BPSEwiBPNGRAHH4lXqWT/mXCtZ6VrfNU/bjszMb
         pCocdTi+T7UNxWpEqxOUT+UDcEGsqlR408KKNNi2u4GKXWwaukG401TMvgXvMHOsYt2M
         2r3UquHAXVnHyPYEZSXEfGukEqo112S+AfVKXBmSQU2Jqdoprw597KQNSwaR/dsX1+sS
         3FQq+pRtMRqLDPnLtXv31GnDQTmgOmwQBhvQ+AqidrOOmB8tXanNlH17M+qxH7EQcauZ
         k5Og==
X-Forwarded-Encrypted: i=1; AL+hErGtS950kNS+33E1KQjUvN/a8zS5s3zUJwOtA5EThmhQHQu2UZXpMmkVO1iOGrs/Sj3bKEQ7OsbZbgEmwzc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZl0FgDE6Zi20BBHa6KVcWekUz1vxJlvIushFJcBupkvQfqp9I
	JUfPtxiB9VhfzpiR+RSj1VTqEUGqi7smZCrFa7r7bf7z7BQ+YWraO4a4xv50veZC0o68VJzzK78
	4THPzKb8C7/dX6efGZw3qqpzwbJRlkwM=
X-Gm-Gg: AZFdTZepj8UvQB70KEQ3Eso7NxjEkHODRHKH/HH+t5OXuDvrZOPV8Ug3EUJuSa5ab8J
	N78JXfcCDXWSeFLDT+Td6NNQ0dxcPBw7bfCwvGk/SjqldDwR0iOiRE+s8pJ2MMbmHc/aXE5DU1v
	MZrN3IPEYB1sPLX7xwUk7Lnpd2722Xho8shOkuSWyoNUjZAxa4uJQh4hgLzDlHssg5Ea3VNurcv
	jNOHdiANTUcO/C2wWIhQQIOtao7F9R/NqqpDgFYC2VcVlvJGqdhY7NERexRqE/ZLDrkPZmgfCA8
	hXdO+piOa+ve2Bde/PWP49mrZFywn4Yespz/SRd3SSm96izNHWpDBy3Qdwyl21wn6sA58CRQj11
	3svaJuv4QwlhJqL0q53KpieMYLpcuWKb1HutPuAYX2c4OGmYTUO3AY7VX4CKjR6GkpyF8TppSj4
	p2MqRa/vz8ucUcMvMmTDApXWr2kB1stBYPJmrMHp5XOIZm
X-Received: by 2002:a05:6512:1307:b0:5c5:c3be:5d8a with SMTP id
 2adb3069b0e04-5c5c3be60e0mr173034e87.67.1797988863446; Tue, 22 Dec 2026
 17:21:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222023407.41401-1-langerseth15@gmail.com>
 <20261222170241.GA3243299@ax162> <CAAY2dPnmPEUNg1kh5b=jDiDe+hEhwC-kraNekMLwTK+B18Dyyw@mail.gmail.com>
 <20261222224612.GA210245@ax162>
In-Reply-To: <20261222224612.GA210245@ax162>
From: Seth <langerseth15@gmail.com>
Date: Tue, 22 Dec 2026 19:20:45 -0600
X-Gm-Features: Aa3M54rsIpV5nfnS6-IW1jSs_V2TKkYxGZJ3hzh06hwbaYz45IUDNahD0mkRetI
Message-ID: <CAAY2dP=6ZvmvgjdXrzbvQGMDbNuCwv3Pqt0nr8GE8v-WLOKY-A@mail.gmail.com>
Subject: Re: [PATCH] kbuild: quote variable expansions in scripts/build-version
To: Nathan Chancellor <nathan@kernel.org>
Cc: nsc@kernel.org, masahiroy@kernel.org, linux-kbuild@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> Otherwise we would have found these issues already,
> most of these scripts are quite old.

Thank you for the explanation. It's helpful to understand
that addressing a static checker warning can itself be a
valid justification for a patch. I also appreciate the
explanation of why the unexpected input scenario would
not occur in practice.

I'm a high school student who wants to contribute however
I can, and small changes like this are within my abilities
as a hobby scripter. I'm grateful that you picked up my
first patch and that it made it into 7.4.

If you're still interested in the change, I'd be happy to
submit a v2 with the revised justification. I will apply
your feedback in the future.

Thank you,
Seth
