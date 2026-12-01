Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139378;
	b=StTIFS0W6+qnHCJvea3jF7BlaeJ4d6rGx5Hfb2LuCq3YV/iawaZuR1qCrde6LphILYmI
	 r/7f94rR3Wv57J4OBk4/aLFOm+5YCClFAtNPVZUnSMdk64M7BvSn+yqPqxjN9PJOoequC
	 z3PYSYP0dbvdM3xQJRCI0ZEN2LmpgDRDtyrfoi+++jYG+AQf4VT16Tw72H0XwywFw0EKW
	 xM4YNvFekZ6VQNoz7+T8pMfHBFatXUewNj1I639pyY9gIUYjSeVSInKTo3q1ZQ8J32+77
	 gg59XXiOVO1q0/xy5GjSEibRqdEc9piOiFxN9O4pMd73mHNfR3zEXcBzJLaEx+6Sv7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139378;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=5VP0Ry3ofNXC7pM0a94j6S1aBdJlaPYMfe6sVc85mh0=;
	b=c2bqhDyrjhNGzDpCdNCyfY3ZFQt3Ugez3VGuySU2kr28/kobc9dcbt/r+TlzYhfBHoNF
	 DouAuEyHFPtTinQLfzhUkrI1JiIvDytO6Ziqk78IhmRzF2K+iFmft8dOT2Le5UgGovaAq
	 WUp6dxheprIJdgNJWBxqCinRNOVcd7JY+RqhmdF8rIBC81lsPuh30uKMTMjpHQZPgliS1
	 g2xtm/IG+Bi56zj7mh/NUvya0zppZuHVedXFUuDj2gDP85xVkW+xD2i3wT0GGy9NOjYKd
	 CyoTUcHMzOFyz856r6OhEWNL9Y8NAKo8TjZOJbmJoIvywrTn1i7/oj1tKLeUGJ9Vbmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fJABaA+u;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=aJtJn6lY;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE8AB606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:36:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE8AB606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fJABaA+u;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=aJtJn6lY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796139377;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=5VP0Ry3ofNXC7pM0a94j6S1aBdJlaPYMfe6sVc85mh0=;
	b=fJABaA+uFDXE5rPkM6DvsV6COphuP2eAXsyHcBtztqEymBOk8OSDIKMKf42XJatfyJy2C3
	UfP2SPKvGv6b2Y8dV2n6Ht5oV3pQ1+90f3RthAu2lEI89OPgV8CtXD/HJW1txUdAqsns3/
	NKaP2l8PVRcAZVo1GMhrL2E7CfKXR18=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-682-5Bici5r7NTaaIK6uPLHOwQ-1; Tue, 1 Dec 2026 15:36:14 +0000
X-MC-Unique: 5Bici5r7NTaaIK6uPLHOwQ-1
X-Mimecast-MFC-AGG-ID: 5Bici5r7NTaaIK6uPLHOwQ_1796139373
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4a0284121c6so40379555e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 07:36:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796139373; x=1796744173; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5VP0Ry3ofNXC7pM0a94j6S1aBdJlaPYMfe6sVc85mh0=;
        b=aJtJn6lYZSTYogXC7M0EsRN0YxdzchY8qwbkeFhqf3OQJYOcnZWtSBpDxZ0CCE1Ub1
         qKNtb7uzdgVlAWCwLNDPO6DVFDd8Pf1RMfy5Ygyq95tPpdu1u/etGsabQ5RBZxesC582
         CUXAFRjniy5V+BU8Y0A6wD1cDm3BFq85wP/SyogsckfqmkHFrgCirpDtxrJfUQUsh106
         RU3mtTtPX6peDKJ53LXJLUnqkEhhNU0d6qbWbGkmOujuaE8rYoVkEd8BTqIyKM5hVmqP
         mGeUngcAiOgeZR8hgPzOlyrWUQ45kj7kan9SX0Z5TpJLhC15nASFX0Pg58uLy58koOvk
         T+1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139373; x=1796744173;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5VP0Ry3ofNXC7pM0a94j6S1aBdJlaPYMfe6sVc85mh0=;
        b=WvgViUIGWna23ccpiyi5k9DeMg1hO89mfh/+T+ggY/Q+GbkC7AnWE5JSReK98xOrxT
         WVTA4xJ50QiYKI0+SiDoyQsHqc2rRIPyEKFwMK7Qff/3oofyUMf/p6050wnScFG7d/Ru
         LXAQ7YbI7oI6RIW9SvfyhEvrPIgOjWkpfCEU5uqCoIssSiD9pMDLwAzYMM/CwIO8vGxd
         fZzftu99fUIVSlYPYY2fYaPh4heQNJH2+tSh2nyCux4MtBIi+BGkWCsJeQ9UKElf2zv7
         W3HPAML1wuk/mseOnimABwBNJxmHSuDlo7MPk9TWPx9tre4pS5eVMAAPbHKVIfrErSdA
         mIdQ==
X-Gm-Message-State: APuU4Z+kqLigfUmoUTbYfPX9BZrK2xA7RshoFcRcKx3rs6FgoaQqWsKw
	RNrZJXgNyhL1TYqFIzlI9ixhYWVxcUsFmJhC4KQR15wG357yQ73AqQeFw0BWxpeGSQKV3j9LdJw
	oMWuYVJR0y15PzWG9liRtLz4+5Cq+RrxFNE25SQ06ugxHqXpY8FlkX9cQRoEmI4ZPDwknp7J7+J
	+bN7889+aBgjdMaxnm+otGTld3U3m3VL2HBoccr9KO0ssLP8y49SU=
X-Gm-Gg: AZFdTZe2ie3FrzpiP9qj8sTPtiT9oX18IZ3TmQze2+6clXEw8iqCmsnRtocmh5k/XqM
	ZoKR7gEkGMeUx161YYfKEba1vAWzwwCHbVakXJWGGmnh6QkHNwwFzyuXjKyZCIJcjEAKejwNtKc
	kJxPNQ0EXO1A2gBm3AO8o8VNpa8HcfoxyijxviAUcXgli9QBhBwlmMVD4co02QBxfGSu94+gTEu
	1VGFHL6F7ekLHEbpEQACzk+JwvoBpEPbQuSE7SLuRoLDJVlMgc83ZSPJQH719Jh6QR4vhZ4ZMzJ
	YMGihbZltc8gfmJqEaUBmWiYqez/heH1xj87pgfteFj2+vhSL0bajnAzGWh0u7p+2oML0ucQ2xS
	3C7Wg4hrIwBsuyhNneHbbk4qrLGoCYY/rRVlUBjat3xazpHaU6HQK6EtJ4vWzPGAVsC33HK5XPk
	40Kw==
X-Received: by 2002:a05:600c:6383:b0:4bb:c483:ec9c with SMTP id 5b1f17b1804b1-4bbc483eda4mr145808095e9.1.1796139373251;
        Tue, 01 Dec 2026 07:36:13 -0800 (PST)
X-Received: by 2002:a05:600c:6383:b0:4bb:c483:ec9c with SMTP id 5b1f17b1804b1-4bbc483eda4mr145807275e9.1.1796139372428;
        Tue, 01 Dec 2026 07:36:12 -0800 (PST)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb ([195.174.134.236])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b3a7sm1134909665e9.3.2026.12.01.07.36.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:36:12 -0800 (PST)
Message-ID: <d8ea35200c3b007b01f9e54f21d771652e4b6325.camel@redhat.com>
Subject: Re: [PATCH] rv: Represent uninitialised and dying DA monitors
From: Gabriele Monaco <gmonaco@redhat.com>
To: linux-kernel@vger.kernel.org, Steven Rostedt <rostedt@goodmis.org>, Nam
 Cao	 <namcao@linutronix.de>, linux-trace-kernel@vger.kernel.org
Cc: Karl Mehltretter <kmehltretter@gmail.com>, Wen Yang <wen.yang@linux.dev>
Date: Tue, 01 Dec 2026 16:36:10 +0100
In-Reply-To: <20261201073453.56226-2-gmonaco@redhat.com>
References: <20261201073453.56226-2-gmonaco@redhat.com>
Autocrypt: addr=gmonaco@redhat.com; prefer-encrypt=mutual;
 keydata=mDMEZuK5YxYJKwYBBAHaRw8BAQdAmJ3dM9Sz6/Hodu33Qrf8QH2bNeNbOikqYtxWFLVm0
 1a0JEdhYnJpZWxlIE1vbmFjbyA8Z21vbmFjb0BrZXJuZWwub3JnPoiZBBMWCgBBFiEEysoR+AuB3R
 Zwp6j270psSVh4TfIFAmjKX2MCGwMFCQWjmoAFCwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4AACgk
 Q70psSVh4TfIQuAD+JulczTN6l7oJjyroySU55Fbjdvo52xiYYlMjPG7dCTsBAMFI7dSL5zg98I+8
 cXY1J7kyNsY6/dcipqBM4RMaxXsOtCRHYWJyaWVsZSBNb25hY28gPGdtb25hY29AcmVkaGF0LmNvb
 T6InAQTFgoARAIbAwUJBaOagAULCQgHAgIiAgYVCgkICwIEFgIDAQIeBwIXgBYhBMrKEfgLgd0WcK
 eo9u9KbElYeE3yBQJoymCyAhkBAAoJEO9KbElYeE3yjX4BAJ/ETNnlHn8OjZPT77xGmal9kbT1bC1
 7DfrYVISWV2Y1AP9HdAMhWNAvtCtN2S1beYjNybuK6IzWYcFfeOV+OBWRDQ==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, 2026-12-01 at 08:34 +0100, Gabriele Monaco wrote:
> DA monitors overload the monitoring field to represent states that don't
> belong to it. For example, it is used to understand whether a timer (HA)
> was set up and hence needs cancelling.
> Racing events may cause a monitor to reset it's monitoring flag while
> concurrently a timer is started, so the monitoring flag loses meaning.
>=20
> Add 2 new flags in the struct da_monitor without increasing it's size:
> * started: the monitor was started at least once
> * dead: the destruction of the monitor was started
>=20
> These flags keep their status on reset and allow to understand when a
> monitor needs a timer to be set-up, can cancel an already initialised
> timer, or should stop starting/handling events to avoid races.
>=20
> These flags don't avoid use after free issues by themselves, but coupled
> with an RCU grace period before freeing monitors (where applicable), can
> guarantee no resources are used after free.
>=20
> Fixes: 700782ec8f65 ("rv: Add automatic cleanup handlers for per-task HA
> monitors")
> Fixes: f5587d1b6ec9 ("rv: Add Hybrid Automata monitor type")
> Signed-off-by: Gabriele Monaco <gmonaco@redhat.com>
> ---

This approach is yet again opening a can of worms..

In the end of the day what Karl proposed (initialise timers once at the
beginning) is probably the best and simplest solution.

I'm going to try and draft something like that, adding a path for per-task
monitors too.

Gabriele
