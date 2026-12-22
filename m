Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955539;
	b=pNXcgpZGOxuUSAR8QLZREfWpbQ2KsEOiz167oU4mUwWO716hO3sB/3zj46m7GEQ52/RO
	 C/cQfTN3KYmZPw2nTL7qU9aArh1x9BYPaBMgw9OLXjL0ttPlc52HXxHUjz0yfKsuxj6jf
	 kUxVTx54JbpH1V4vf+RXtP+SFPS4hUkgQmECelDAJH4CawjMs7JMHVDzYYoBePzQRzkDE
	 iFYtd6ZEkoYMVVX81N7m4tr1vY4OlMsWt343dK9d8A8AV0OxkXph3j/ofU021hDPuULhV
	 E+Qv1pfLOOPrulbOLcPbuc3BJK883QGWrpZBuE7yJVpppTJ6Ezde/MQlsVXlkOip1tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955539;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Message-ID:In-Reply-To:
	 References:MIME-Version:Date:Content-Type:Content-Transfer-Encoding;
	bh=F1g7qWc9n0HipeyyTMZRF0rStKIqGGTiBpS1+DbgQTU=;
	b=rQz4scVDAmE+5J8HDQY9eVMSRko3X34V7T3/OUshiyY+wVO1sB89KG8ghgABu411gFWP
	 rhggRod8MhfhzIxHdcE+g4aZsVtPuKGgPdFFJw4bWBZkSsIzJe67WXqnln+8ZPFjeCq9y
	 wFvnB5lv2Owa+kLqGEMolWuuHc4sKuvMMwtFpnt4teNZyS8qkEvGs0FNVWpV1yv0Beued
	 qLw7+k0rqqUqzhFsoljIpCvPgnG9wVis708aUmG3lGv6k0m+QbzF2AJacnKtID/7Smbn/
	 kHlT8K/l69cRt41vN1hIyP74AUjZ4cLNCaG7W9bQLcTgtyRFBZZC51pBUfPnRKH/ATA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="OHEVasu/";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="ROXHJG/a";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADCBA606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:05:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADCBA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OHEVasu/;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ROXHJG/a
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797955537;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=F1g7qWc9n0HipeyyTMZRF0rStKIqGGTiBpS1+DbgQTU=;
	b=OHEVasu//vc835OrE7J61t3sZJ/+WNLdWlGTbA/HyHuRQodcPeDnIVl2U6G/0W7Kb2dszR
	pmIOE8gPKCrw5plEoc4fDME57r055X535VJ6fkbwrSx6rOpArqr7gQYE2hUls5tXbSVJHd
	3PnTEIv0DHQ7dbSY2+rxWeGWBq2/DEQ=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-610-4fYAgFIVM4aYhoEvw-kqlQ-1; Tue, 22 Dec 2026 16:05:35 +0000
X-MC-Unique: 4fYAgFIVM4aYhoEvw-kqlQ-1
X-Mimecast-MFC-AGG-ID: 4fYAgFIVM4aYhoEvw-kqlQ_1797955534
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4ba01393800so7237935e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:05:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797955534; x=1798560334; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:date:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F1g7qWc9n0HipeyyTMZRF0rStKIqGGTiBpS1+DbgQTU=;
        b=ROXHJG/aXhYtB9CpkHEqV0HwvUBNr8UoUEedJoKSkVoe8xhxc16f56cv3S89iVc3tP
         lajSbjr0jbcVUlLSiI/uStGw6HrMJlNUGVsXDlYfewGaPT2lA/kltvJi46QmAzFw3lG+
         f7irVL7BnLXcL6lFtTCTXVAKIW7oy9f9jOtra1GRwKQ8tQi9EQcfsbS/L7WYGsUNMo4e
         bqQCp7Bgy4jPs3DFadGXJ4qDf98pyyC5XgNxuxGHEHI1pVTDdqB5iaCv4rg3N7NdlnT2
         4tr59Q65rXE6qbOdWozc3YZpg7Vr5FYhs4uRg7zL1JGCo9IOVnMOWW2y102ZwcATxFhD
         zeCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955534; x=1798560334;
        h=content-transfer-encoding:content-type:date:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F1g7qWc9n0HipeyyTMZRF0rStKIqGGTiBpS1+DbgQTU=;
        b=iAZwStVk5Zgz3nu97FZRs2TgwJDBVw5k4CxPX3CU36XwsJ6+iJ66xTAJBwm5OHxQXB
         9DIsqSyDUqrTVQJTj4HxGgs0XvACHDxdg3ERpsTbKtBg+ZtvHyu2w24sKBpN1iB+h2wn
         hi3JTcaOZ6u/EKiM2pqC826kI7K980R9Ef4lbHu8lSPQoEI8wQqhfqGNmYe27Rtom/6N
         uABozI357+UP9OX0pG3Lj55fRAaGYUHQxAXG0bkK7lHSdYzQaN62KgNhZSOo5WX22Ka/
         Xoj3IrNEhyIx+GQ/pABsHnIcYHjdPd9JvRMXmw5o187qzOXWzL7lSEApQRHTKDrDj51V
         6dMg==
X-Forwarded-Encrypted: i=1; AL+hErFF0x0rPY4VpfvkkknnpbG498Ts1NAH84e/WOIZn5cKpfF9HAwjJKgEwvVSfIw1DK+za4ABx5kJMGRrN6w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGx04Gtwx3/H/wwgX7tJKn8pQYISNpj/syHKnwBcw42nJ+roiGI
	+/rC9Br8gZdnQysS37gayDGthpksxCyPcbi5oYQ1takMxAyei75EAJCypjFRwKoeAQBRtdbx6sX
	AD1RBPxNxkAwCa14USt9NcmExdLO9wk8NBo9ZJFn0Z7YwBjz7fw3LdylDfESWB+hYK6LJwkWm7A
	==
X-Gm-Gg: AZFdTZecuRwFKK2F1Tid7GdGcc6hnjBF+kEQU6wiEQpCkUbj4WEcf2rHin+zuI86OYl
	M3vw7zcz0fPUMJr+QzyC26CaWPvneoUqDM77yCN/F0MyzeYsEmmf2jJpevM719cC0Dj2VBS07Q7
	4L0TSzTYNLPe8vWYxruF4Ldu0tAHkfT7ETkMuCTx14erUdNTpJQTsixev8ZEE78N/DkXJNOddUN
	U+y9rIbLRXfZ/GFrQsgngoOwTBwU0BpoOLLe/PoPS9rmpIayll2r374twrl9+TEx6CDlNLkDrUv
	yRxtO+XiGu5sV5lM6TX5BH4/0XtF2cZGMz6g8LhB6MytUc78Vv05aiyefzCs8bAsmtFb7AyuAa+
	+OG63+43yDvKEjskVtB44DNu5GFo494Ed3KxqGNILaHeg7VzkatQ0pTWe3w==
X-Received: by 2002:a05:600c:e551:b0:4bc:450:d973 with SMTP id 5b1f17b1804b1-4bdcf8c0f65mr38167635e9.13.1797955534224;
        Tue, 22 Dec 2026 08:05:34 -0800 (PST)
X-Received: by 2002:a05:600c:e551:b0:4bc:450:d973 with SMTP id 5b1f17b1804b1-4bdcf8c0f65mr38167255e9.13.1797955533894;
        Tue, 22 Dec 2026 08:05:33 -0800 (PST)
Received: from [127.0.0.1] ([185.168.96.228])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0e76c8086sm3713081f8f.55.2026.12.22.08.05.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:05:33 -0800 (PST)
From: "Gabriele Monaco" <gmonaco@redhat.com>
To: wen.yang@linux.dev
Cc: "Nam Cao" <namcao@linutronix.de>, "Karl Mehltretter" <kmehltretter@gmail.com>, linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v9 01/15] rv: Represent uninitialised and dying DA
 monitors
Message-ID: <hylki-i53XVyUyY7BZr9XFvd@redhat.com>
In-Reply-To: <c268ae54bfd30593df25d0d4114f79aadd496671.1797263673.git.wen.yang@linux.dev>
References: <cover.1797263673.git.wen.yang@linux.dev>
 <c268ae54bfd30593df25d0d4114f79aadd496671.1797263673.git.wen.yang@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 16:05:32 +0000
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: quoted-printable

Hi Wen,

On 14 Dec 2026 at 17:29, wen.yang@linux.dev wrote:

> The timer callback reports a timeout only if the invariant of the
> state it lands in is violated: a timer can outlive the session that
> armed it.

So if that's the case, I believe it deserves it's own patch with=20
explanation about how it can happen.
Or better, let's discuss how this can be fixed. I'd argue it is a bug=20
for the timer to be still running when the monitor left the state with=20
an invariant. Unless the callback already started, but that means the=20
timer did expire, so it's ok to report a violation.

How did you observe it?

Thanks,
Gabriele
