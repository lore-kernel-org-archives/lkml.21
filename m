Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796239491;
	b=dfaVpxYf2oFaaonMEZsBYyQeP0tppFBDEdN6+7mkEnh05lSMf0+PBbcz5XPt26IsU+NX
	 Pustl5P/d6KF+te4jF6dr+yQHT8UfcFMXgY7sHACWavtMllMw3nflGYkJO5R4/oVbJI5M
	 21UuAfvtcIfnfTEBun1osHFvzb3DMlSZzZDWwTPUM5BPRw8V9YicyXnzAQtcUSifpGiLe
	 SSNMd/pOCbjCnVzZP/npi0gabF7Iw1NT/FzJ2cx7RGhI6YFL7BThXn2Un//0SE8ZT8rDU
	 aDe09234bhxXWD0hMuX8ePvqeToKIh9ypTBtisimjUnE+8MU5Gn4s7H4xgPYziwCqpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796239491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=kgv0bjIOJ8CUK/rPqbz11QDIfnlKGvsE7doIG+YM+xQ=;
	b=kHrrQkjKAJHwvF1gKYcbQw35N9eefnLUIoFr6m+wheRswlo3WlMBz1x67MV5drsJmeqn
	 L12E4bEypCWB6ValLlF/+IEuJE0V4IHwbOddcLyhQ5yXN116tx3K2+acfn9asHhRwVUTv
	 2ouCy1ougUTtdDXlDu3Fd+s31wjgafFlDSO9FFhEQWh710Q504NIAVDXGhgeTkPmmwWC7
	 QWbLu7Gj097HwwdmN1WwuiT71FzM0EeFNaT0+RguxdeHTbYpy54ULLb62LsfWYHlBBiu9
	 wsnHOdmZTw2Dfi5V7QsfkZ4nSpUsOHuJcfnWS7laNv8aJ0nnXjhRVz1wPZ3I2E9Z9NQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oOrKU4uq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2828E606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 19:24:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2828E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oOrKU4uq
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a3e706b5dfso8722359f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 11:24:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796239489; cv=none;
        d=google.com; s=arc-20260327;
        b=I9jmAgph/sD1KwiDPDPtSEMEcYVCWjySQDNe4sTXn+vN5WvVNN1pYxXsMRpqvscJ5q
         eTxC88Tq3/hinJ9Lhh2P8cl5y4Q4+UZQJ8oCYWmZxHKxfPv/nKuBhEw6Iak33APlv/BX
         w+9bEGUycUfJisy+HbK2TXIITe4JJS/uwOgQFrrKTQ6P7Yg03nZMeO0jDBTCJxM6Z1xh
         abF6/P046AvhAx41zVJuVjAX2coZMPaVS4kYo4NNToEh+/bKVZqWwYolLZuCLovTy50/
         JxhegDBfrbAOAcNs6b5utgv6VHLnaMbcQrj/ZadEaGj78fK+CbCrSYYYBi4auCYJvVbw
         lPxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kgv0bjIOJ8CUK/rPqbz11QDIfnlKGvsE7doIG+YM+xQ=;
        fh=KgO5T11C0B7QAYH6DshoxSzPpIQ3vOdGjV7sS09+phs=;
        b=QFWiMqBA6Uy6Fiodk5unby855ik+P/zYycNbxjEgs1OmFgBk10/MgPfOZoyLXbO51G
         pbzjQvpiryQUyA/2OzjfTXWadP/zSPHxDCEJ7FZybkjVo7WSRzMzgjYZB8hW/+hYXr0N
         BASBo09+2ugabYttrahBNer6ALMJyyzn9yogqhuSHr7oW6BDKunvKoX83HvgqynTWu5I
         DGJmVL9AJhqh4JYcPgobED+su+b0YyOYc00utoyCs6oUXJ8MN2oBj+wisAa/EMPtUqXm
         MLsMzF9Pr7vEbWf1ML1R7H+WlNDhKcuAmdBGVPvr3Sx/xINRl2nab3AGoUO2zvEPGX7B
         iPcg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796239489; x=1796844289; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kgv0bjIOJ8CUK/rPqbz11QDIfnlKGvsE7doIG+YM+xQ=;
        b=oOrKU4uq1QiApxF3ObsoUI97NEpBXJIlHBnGDVIlYiks4vIBg0xZ0AGDYUwwPQuskt
         bSWN2ZoZnsAXwpyvkU+C6R2Ln8PnsCidlzwaJpLhjPYMc+MTugTRdBlE9u7nvYkYQyft
         oIXDKJ0RCnTl6Q+10qSD9YvY7fwf3R6TC0P/xn4rTLEy5A6W4ULr7+Bhrc2iA6nNyYb3
         UTW9KDJPdpCmhOCG7TSFvb5H6PtrRzo3wYVgRcYOLXy0V4tWQb2YOtlRct8WfsLY/rNV
         +ygdoRMDWcaa4k3BOzuTbVEhIYobvUPZBbxK01NwVK+Wxh7YS0IcW/wgadOR1Nsp9pgF
         61sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796239489; x=1796844289;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kgv0bjIOJ8CUK/rPqbz11QDIfnlKGvsE7doIG+YM+xQ=;
        b=AyVRcaPn8YxVUoMacxaZiIcrSuJPOUj4K+4nwxfOgZabG7QZTfk7fYgA6qVkU/aVet
         gQPVoz5n1vSKX7g2hW3sO6vQRgsPDK/d45cxwLv4NOeEtZ789a+ZL9F9FcG+WUpuxftP
         xTRK2ryTjRAUHXClJVTdNbXqzRkDpE0yDHYNSAHgLMlsuti2vjU0X0OJEexFYygdqu8V
         UssXnaJh0x0gQ/I8Gm0RSbvvrbbvxoGzdHQl1l9XG/mxnYD8fh79hA5DWFsYbbcFZJAO
         WyNsvFqU3g9yToncpCWtuLp3LXBm8aOQq/0I2eaYagMSAOZq6cR3oECKg2IrDsYzBtHZ
         iSxg==
X-Forwarded-Encrypted: i=1; AL+hErH1ht0hRr+WZcpRzVxaRzyMMvjg8QHv0X7XWkiEAn7wRHztrCkozu+7NDBpMEySuwlkgdJ9iFujv5pnaxk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9bzMMPb8cflt38CCF2WKvkmXTnXpytDy/S39MQvoVMLLmQ9Lfx
	EmG2pLeFzJ3d5bMS3CtrJml1nf9lqV6GByRX+sa95n1FFyZJocJDsdYDtRU8WQWtaXDqz8I7QO8
	GpiFlu2/F1o1t8x3iETtS5BlplZp6UmFAJl9p6Cg=
X-Gm-Gg: AZFdTZfIBF+tbKPS8k9aW8oJ6Km2sVs349KtD6rsCt1ECJea56CwxKvZkMJkwbW2cwf
	kiMF6BBv7dvH4pjqE+yyD1RjSuwpqcS8unaQA7UUDV9tO7JDnmvNCEBgVbvyXr0paVnKU6Uqn43
	j+Dl0v2TI+gG/R3oPU17X9vpkox5Wl6rAH6u6mQCEUCmW5LKESjOWRD2M7zACbm+1n9mrlKg7Br
	gWgbeGPRKUM7m8scGaiTnKGDTwDGvDLhSDOc2DOZbgP6EAdH/zTsDHK/JY3SyTQTmboBosIz7e9
	RHxtysx8ntKlKVEhyqGS+Xw9dkLD30f3UA+2AeA+qS6zCXnchrW07f1Oi67fJwtU+YO/2zlhoGE
	P86b7W5P0rYTGDB+LsSNSAeDuhWx1N3BXvaDpPBg5mIqcmJcvKDVAaAflDFyRKY1rXvv5SneeqP
	o4uqLMLqN8t4jxXcNT8tlgOOVQBWKstdxo0VdWndV4jZOZPTBi4XJ5sseBNFrtGQoby7mZUrura
	w6ah7WMypA258o7rpYXwXe+JB5qdNwWqJvNN0pTjyZNnrLiBzS/PA==
X-Received: by 2002:a05:6000:2283:b0:4af:e519:cccc with SMTP id
 ffacd0b85a97d-4b546663d5bmr62432616f8f.12.1796239489150; Wed, 02 Dec 2026
 11:24:49 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201061304.2825419-6-wusamuel@google.com> <20261201061304.2825419-8-wusamuel@google.com>
In-Reply-To: <20261201061304.2825419-8-wusamuel@google.com>
From: John Stultz <jstultz@google.com>
Date: Wed, 2 Dec 2026 11:24:37 -0800
X-Gm-Features: Aa3M54rNltCZaqbH4mKLZqZWJG2fscLGCvEzxau00qbar4nSAA4d9fCQnVbXBkI
Message-ID: <CANDhNCqfZGSZjEHvU9mHLtK6JRLhyT4ROE_qjv6rNAjM=xbjqA@mail.gmail.com>
Subject: Re: [PATCH 2/4] alarmtimer: Extract alarmtimer_get_next_delta() helper
To: Samuel Wu <wusamuel@google.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Miroslav Lichvar <mlichvar@redhat.com>, linux-pm@vger.kernel.org, rafael@kernel.org, 
	kernel-team@android.com, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 10:13=E2=80=AFPM Samuel Wu <wusamuel@google.com> wr=
ote:
>
> Add a small helper, alarmtimer_get_next_delta(), that does the lookup of
> the soonest alarm, and returns the delta time to it. Additionally, use
> KTIME_MAX instead of 0 as the sentinel value which means "no alarm queued=
",
> so expiries of 0 delta can be handled.
>
> Behaviorally, this means that a delta of exactly 0 returned with no RTC
> alarm set. Now, it returns -EBUSY.
>
> Signed-off-by: Samuel Wu <wusamuel@google.com>

Looks ok to me.

Acked-by: John Stultz <jstultz@google.com>
