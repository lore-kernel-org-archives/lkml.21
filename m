Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798056099;
	b=TY4Bkq8eHD31uL67k0BIkk4L3Jd1s6ql80Nj1r6Y3PqMhePokbNMTau2JzTUyzwgdOge
	 8TwMYXtE3lkdwAHrIToywYXmgOiAjiLOJ5Wwh4cQXk0CdapkjZ3pcQxSe9TA5Cji4doy6
	 5vZUwa/uRe6XKVwk7SgZk7F1Nhu7KcSeSfxaOYDaJIS4xVjmuxvCMou2G7GYuB0bMueSJ
	 96Hl9rOGNTTDCWCRtTPOF/GX95q0th0J6TFYjJCIyahxjy1ULpsVVPisdeBXdD12e1F4c
	 AsXcBeCoGY5gdj8hvSkHehUwdCI/hrZh3jrH7XT1bdMa7Q+DdJIHtDqSMJT/XjRYpBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798056099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=23JL9HRP4we1Tfw65ymSsodDEZjN4DgeCDeSw+MjieI=;
	b=DubkprCfma/K7AlYqSWoMfloJ0OLKf5UPvf0sTqSDimA8y79jhaXw1srYn0Y1aCmNtEU
	 RYuY66TDP29/Rwda7nyWjHrXvuNbgOKRxB+Rw/WqHBvd4mzS72S3suqsQeJhIw+STnLV/
	 5l0u3f+szQTzpUDOq7l2W9fyHFXSllrGH57NqIjiJc/sKEP/9BB5vAieG/5RElfEFcr8v
	 torm1yxby7nnRwQ8K+oaE2gIBdzOVIoK4AnZQhouqkG6Y+76vFiDkAuN4orPAm7C3GsR5
	 55JzfPPe67m+h1JxbOtgfkveGsCE0/npdIlk3XksXXOpht5a1lwDaERcB0YlsO4FX6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=RYMWrBhE;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15C95606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 20:01:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15C95606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=RYMWrBhE
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso3441838a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:01:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1798056096; x=1798660896; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=23JL9HRP4we1Tfw65ymSsodDEZjN4DgeCDeSw+MjieI=;
        b=RYMWrBhE+jyndQ87RvzR3dwT00PwUQmhl7nn1wPfkmzfvomZtWYcumpdwZmS8pIkZP
         IsgxOmm+xIwuNAhmTj/sdmgho9rmLbd44YWeF26TAa4JsMW/CrNIW9vLR69F/mM4PrRI
         Og40bpfyscArt5Z5//+g64oFYuGGQWPUoEfnw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798056096; x=1798660896;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=23JL9HRP4we1Tfw65ymSsodDEZjN4DgeCDeSw+MjieI=;
        b=1NqQ6VqXO903XfjeYLMMA0dR+bk89SMGfzyvK8C92YIJ+9CN4Eid8XHhY18ss4nShs
         os3hDHOZ/kMzckobosa7QIW4ewqgel7D5xMuaJMf8tikchisEUZJCYZGzepUmtqITmyV
         4ziy7wwJcmu2H1rRh+HMt6SDYLi51ZbRTLHEylxvVILXNotcDt8nqgTMbRseRY+km6xD
         P+SCqk3nbo1Ox4bYQ9FSGnf7XTt7HmO4sE16k84WX2aUFaN4ZNwgBnvIFPC/m1irQkzW
         PQQXPB9mtkuguYAG75PsruDlnbd0Eto3OeYhX5Lqqm72c27CHGcvDfW4rNRwfI3/u66M
         KCcQ==
X-Forwarded-Encrypted: i=1; AL+hErE21AdW92UY3s7zOwWVhl22q9lXmrteX0QFZE6OwUSybDtSvVJntiRCfi6GhLxCF+yjj2ysJJZ5mVbkCrs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLQNl8YMOJZ4Gnk7eRt0JKzo1WdVoraODbhRqgo7X9vhn7d5Ea
	yuNtmoTw2pvv5A4zawiYgFifZU4n3TavSfb4cISzxyo9WhiQnZzJoDYR0QCHulRjak3LJ5oPnEy
	CYJBSrro=
X-Gm-Gg: AZFdTZfrXgASFJz4Bhb0EdGGrYCHF3WUWtXhB1T7zqQtPEZn6SyvxUJuhQCOsa3Qikr
	gN7icSZuvrM65iesJ3DEV8eHxE/6Sx8vdyO1yd2Or0dXlI+hMVCGpNehmoWJfVl2NOszy7bybFU
	n1TM5dln+a49XVm0OCO3P1ARV/3FKmnmRI4Njh/TEQEIn4+hQ80TEu61mpB3YherY/dP0skoPVH
	Ce2tZtlpdYi8HzBv0wiUkQDbV4fCMOl4Niq0Ls14shDuphCpj55bpzsD94gcvYV/uX9wNQ7pTkX
	R+XIKvb2YWKEH6/i0+1Kz6VkPykSw4NTscpGGFzlnrQnREMXIerO5gQgiIO/SHE8n6KQA9t/yav
	qXiQMkY95WIpPjbTWPbRGvXsbIprRO8MZDN9GsoZQLl2CJnsktqCD2GopK8ZgvFO93PxeyR9r8K
	KH7LlzZPJ9lAlTBiG2HePcuiqZ+8rolpVdBKvduMiADF214LF9BsjTWV+CsoyaVO7wDP91Gdcjf
	BvfV0mqEJHKW/KGsb51CceVKj8Uwyvi1u5i7JZvyGzU82vwFzxpcWedRC2NZ9djI80CiThDCXf+
	2B1P67Tyf/ldxUqzAMSTwiKGY3guIssKEPw4N6eq54Vws4YLYoTgQZ89Avr/+NFGNYF1xYHHFkm
	/R3hKVu00HcP0y7qi5WuGc67N
X-Received: by 2002:a05:6402:c4c1:20b0:6bb:bf06:495a with SMTP id 4fb4d7f45d1cf-6d266a8e122mr3327997a12.17.1798056096343;
        Wed, 23 Dec 2026 12:01:36 -0800 (PST)
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com. [209.85.218.42])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cf86e05b8fsm3494955a12.0.2026.12.23.12.01.35
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 12:01:35 -0800 (PST)
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c56bf0629c1so409627566b.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:01:35 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGjcbOPJTiu2bIc6IST2uGwgFhxWXJNqDK+cBMEoI+iWXq4frsE9uJ/RA9aLW2Z+y/oW/u9b+wcnGcUZPA=@vger.kernel.org
X-Received: by 2002:a17:907:3ea5:b0:c56:5a5f:fa38 with SMTP id
 a640c23a62f3a-c59ea80c655mr443571566b.14.1798056095385; Wed, 23 Dec 2026
 12:01:35 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218141801.3474219Ab5-agordeev@linux.ibm.com>
In-Reply-To: <20261218141801.3474219Ab5-agordeev@linux.ibm.com>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Wed, 23 Dec 2026 12:01:18 -0800
X-Gmail-Original-Message-ID: <CAHk-=wh=QN4HkOnOopnKZaBF0XzNfY2qopdqhmU7BUzhF+D=0g@mail.gmail.com>
X-Gm-Features: Aa3M54qLdmfv6Yyuvvr-JtUdjHo7yS-LBpSiLojow8ybEHG7eKypbtBsEQLdqsA
Message-ID: <CAHk-=wh=QN4HkOnOopnKZaBF0XzNfY2qopdqhmU7BUzhF+D=0g@mail.gmail.com>
Subject: Re: s390 updates for 7.5 merge window
To: Alexander Gordeev <agordeev@linux.ibm.com>
Cc: Vasily Gorbik <gor@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>, 
	Alex Williamson <alex@shazbot.org>, linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, 18 Dec 2026 at 06:18, Alexander Gordeev <agordeev@linux.ibm.com> wrote:
>
>   git://git.kernel.org/pub/scm/linux/kernel/git/s390/linux.git tags/s390-7.5-1

Hmm. I've merged this (commit 5d9563bc7752), but I'm not seeing any
pr-tracker-bot replies.

I don't see any on lore either, so it's not that I've lost any emails.

I think it's because the email is missing the "GIT PULL" tag. Was that
some intentional "I don't want the pr-tracker-bot noise" or what?

            Linus
