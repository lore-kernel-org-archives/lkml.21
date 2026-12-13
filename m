Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797166053;
	b=uOL4qlgsDy5dNRSpxaWDR+Js2kcV6AxOqz/b1Z7mo2VSU3F6s2/r8Hn+9LeHC9P98a2v
	 rgTshwYaRW1+8tHj4bs8OKndqgzkQ3NndQ4jYBTOxhvDvk224U0VxNXN/8TZsKC9jIE2y
	 TPqae8wnyjngG3QwknW9RyVRmVtvH+6dcSoi3LSvDyahSU+LqpRWQnSUuIDAQXJyG0hXL
	 yIqnGzrPp8i3xAT0oCusJgj8J0gAwImEz3qXvSv47ld1zkFiy+cT8mGCaunZQDmuzGEZc
	 rCvgqCYvewSQVeq/SU/cF7+XxpGsRRC5pYuKx/H4N4wAbajYxVee4+0xvqKcWOrmg4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797166053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=ThoMQ2oL7QsFn5QdxsBvvSr29FMQMajifPq2nn2xB7g=;
	b=NsAvG4nbcO1mGo+EhH1po0lzDGYNGllfsBY5glWor2bC6BT+7+GSNyZyQFEZfzZDZkr8
	 z0SbWlaHeyQ6uw6l9neP+mo58GDjmr8NC8rNA+QWPWkm2gwM3K98Vv9qg8TdaKe0msLbU
	 5Lrs/ORN/grorVWc2KFWOc1ZfBfRPhPrZk9FvoKNJEv551fuXwzlQKYAs5tpY3jf6S0wQ
	 4cup89YgzdPkt/t4FT77wg6JS1gH9dWZvWs3jFJMnrZtQcFK/L9gf/T0U6g/dcmNXQ9Oj
	 oDqmKQzjlLmIl1IgVqfQiC+ERowCv4qX/rFANnkHWOOiY9MoAYni/DiRr0fsCb2Wz1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BrMAyP1S;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B4DE606A681
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 12:47:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B4DE606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BrMAyP1S
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-18818daa3e7so602087c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 04:47:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797166052; x=1797770852; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ThoMQ2oL7QsFn5QdxsBvvSr29FMQMajifPq2nn2xB7g=;
        b=BrMAyP1SXRVtaHfUYVBf0zBp/4emfPjy9TvPXs0dH6QrFJXEohKbl7U1fgELFApf/K
         l7ktqLXs+2FEJQjVcwwRQNNvKve1uvRhIUA1YhM6z4yBFlvK5L9oMiIh5d1xF3HN1H3Z
         PPJSebyZ4p0bqT+FheTkFbi0UYyML34XBM0xcmXpvAIyQCw+Hw7C7rS9BAFC+p4fUUoo
         WxtZLB/LPB1V5RunnJhR+rhnDUcP+xnsjckfU6Vsfkwap/UknaM0DSkPW92fsxV5QvHi
         OS5J6TeJGLzRDKAEHtgtqwUMlSob8BsV2t56G85NMyu1sXry2FZ8PGOwsc4azudYccpn
         A5dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797166052; x=1797770852;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ThoMQ2oL7QsFn5QdxsBvvSr29FMQMajifPq2nn2xB7g=;
        b=l3hH/zRxaHggCL+uZQlB+z+NQQtxy5pWGTArwR0iKr29VzEpnNb5z/st3PBRiXU/Ex
         l3rXFXGEWaNoE/WHquSTHWW2RNGEWyGxp3VAQu3ZpuY63xqhlKH9GQzAKIPQcTY0IqEC
         hQwFdzkAMWmJcu5XQb8FPK07imJRREY+zr/NXpXN9SSNPqNqsZqbItdSQDLH7SgVY1cd
         U5kSAbcjzt28FTst26wZnl1XFH9p7gkFEM5TjCxSdr2XBz6VG61Y7U3neQjIdrwnjpFk
         YmlDxC2JKpnA4otiTslsiRwD05j8tkHhMd+Yv49qskBL+SgJqzrOCBwxWrrgS4eaqDfI
         p/jg==
X-Forwarded-Encrypted: i=1; AL+hErG0unKviJaFRyzZMHwckVgIVDwUUdaekx3jjWBe3LUWC69TLfrntYmk7F3bfMwMR/MVClde4P90akYTA9c=@vger.kernel.org
X-Gm-Message-State: APuU4Z9JMJJCf1jOrrlc+4FKZ6MpI0VgLZUck0ZZMut6dlhInNauUHK/
	KUWZAnuFeoHoZgCyGRjv8WuVpRIGT6a+ZIIx+moBRNLqnDKP0wB2WmWj
X-Gm-Gg: AZFdTZd1pFJ4SLpS9UepfByKdZWeW03F/d0WWVSwipcb7tE/g3jSWI9/F6AOgg9Z0L8
	rBRetIUc9CtPZ6QfX6szPXe7UPgVf5hX8GdijvBtBONjcyeSNV2G3qCiQBnXFZuKV100fWjDc6d
	YLbt68999Ck73ytrCsxxL61E3CwLUJpR5tZBjBSAiwQgBdPzJlILThxX7hY+aJZvfGjHEf4pODQ
	nQxRFqN09EJD93Ya+1ivMB9qiucAAk+FrUvScQ32Gd38HGXdMxt7VbRMVbH7wfssCt25FD3vwXq
	S620MNNyO0gx99ZiwL88Fv+1D3OhpYPnYS5vJCjjX9zRESyId7oorKjQfupY+X/CD2V/Co2N4CG
	2AklabO+WJemE/ABuyWYnLVQJRzLv8ECvkLGJcGSkSVZMZQKRm7lVuk0P3D0LFZAC47zd1G8A9N
	CbR+Xhwm9iCV4VEB31UKk4BrOH7TCVQ4Jk1JjozA+kvgQcjdgS7HRBHyWKAk10sDeilpp8i8dMb
	J/LxEW6hO2uoGJDRv1t4Kv0Gr2t37OqgyIpJiJ9C+GYFzlkBTlaRsMGp/jeJGJtLATrFkWjYD2e
	4EnXz7xLPor6vbom+775xrLCbxFZT7u20gW+9UpS3c48BOrRrS3F3DRvgMYQBheMFLb50HufkLb
	yN80Lgcz2fCKzULY/Sz7oL4fJS2ZEeGyLvXw=
X-Received: by 2002:a05:701a:698d:20b0:1b5:4d7b:9ea8 with SMTP id a92af1059eb24-1b6216c00f8mr3530883c88.20.1797166052087;
        Sun, 13 Dec 2026 04:47:32 -0800 (PST)
Received: from [192.168.0.254] (KD059138194111.ppp-bb.dion.ne.jp. [59.138.194.111])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b62f33632fsm5585036c88.4.2026.12.13.04.47.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:47:31 -0800 (PST)
From: Lee Youngjoon <getfeus@gmail.com>
To: Pengyu Luo <mitltlatltl@gmail.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Hans de Goede <hansg@kernel.org>,
 Ilpo =?utf-8?q?J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, platform-driver-x86@vger.kernel.org,
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v5 3/3] usb: typec: ucsi: gaokun: Defer missing USB events per connector
Date: Sun, 13 Dec 2026 21:47:00 +0900
Message-ID: <179716602067.49732.13724476436304219675@gmail.com>
In-Reply-To: <179708174101.96393.7071592579081158475.b4-review@b4>
References: <20261205002923.1370-1-getfeus@gmail.com> <20261205002923.1370-4-getfeus@gmail.com>
 <179708174101.96393.7071592579081158475.b4-review@b4>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Pengyu,

Thanks for explaining how the first USB event was used to confirm
that PAN notifications were enabled.

> We need one usb event only, then the fallback is
> retired.

I went back to a November 24 trace from a pre-v5 test kernel on my
MateBook E Go. With a USB-C to HDMI cable, I saw this sequence on the
same right-hand port in one boot (seconds since boot, hex bytes).

  426.140  USB event 0x22
  426.144  0xd3 read    port_updt=02  port data=09/19  HPD high
  455.891  connector change (0x21), unplug
  457.919  fallback     port_updt=02  port data=02/00  HPD low
  508.789  connector change (0x21), replug
  510.815  fallback     port_updt=02  port data=09/19  HPD high

The driver saw no further 0x22 in that interval. I can't tell where
the notifications went missing. Retiring the fallback after the first
0x22 would have skipped both reads. That's why I'd keep it available
for later connector changes and cancel only the pending check for the
port handled by a USB event. I agree this deserves a short comment.

> If the port is already in queue, should we refresh/stack the ddl for
> the same port?

v5 keeps one work item per port. A new change on that port moves the
deadline to two seconds after the latest change, to give its USB event
time to arrive. Repeated changes could keep postponing the read.
The trace above doesn't settle whether we should extend the deadline.
Would you prefer to keep the first deadline when a check is pending?

Best regards,
Lee Youngjoon
