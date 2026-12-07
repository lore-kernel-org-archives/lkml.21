Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655518;
	b=XzwBIV/VbAziu39OGyWkXFrxLuWoIDYIWQIW4A6xbgNeDMZhjkwg/4Nu76jHMUCWCwZp
	 mbHorvOLLh5arFlilTPcHjZ0N9I9yrMS96gx8MUMQOmlChfRKrF8BoWTDXrKqOVcExDhl
	 Ulv3p5QOqGamN1Bnqmj8br4hirUUOUTc4dEA9nqBxtRQSnmHY0mJi8skRvhywMUNQq/qM
	 4NmaGMocFMLAWgJGKBIWN1nBuqph3LeZiQUCMrTA1++3hSDeDhG7DO6/VXqHDkyE0uxbi
	 bJrFOznlWPTIPQX3plhis9YlxbnX7G2rbkx5r6FVKgCu1ZD62HMl0cQTwFA+FfsCA2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655518;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=wcd0v746Y3/DaX0BOpwdIexIS/z2wBSgZuS5fntEO38=;
	b=ILFNvpgHuZTFgDpuRen3fy0zTduv+MbRbifYNgx8HAlWMoKmwEy4Msa/1OV2j73Of1fA
	 RqMUO5qltZiTN9uUJxG5nrxeltfJPl/pV4h1iKJ4hKUT4vW6fjdVpTijxuyaQE/9jaT1/
	 C3qpFdqWmWWYxDfCWKpPlxWimj4h4eymqAUf2K2sLMM6ul0F3uuEqLqZyeV2RMFLFrN0x
	 6+Sxc0lelxGlYULfcqSPug7Pz6kM9UyEwf96jBJJzqKVax3mZjhjBNa8SGJi3EO3IjTZ8
	 n5fwJew1Zx5yAFWRxZDx2BX1ay1y1gui7DzJPpXGrZM7Q5wB0OBlJL8PfSAekrskoxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iX9ajGtK;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=DvZmv8Ia;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5607606A693
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:58:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5607606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iX9ajGtK;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=DvZmv8Ia
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796655515;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=wcd0v746Y3/DaX0BOpwdIexIS/z2wBSgZuS5fntEO38=;
	b=iX9ajGtKAS/SQ+NYhDctHN8M9PUDyRVshC4DpLSWlT8f+Up3Aas3azv4mHYT1ZuJNmm3z5
	3DOXKYAUrUSjB/K+PU527kUMKV/a9ctoEhWTyCDrG+Lp2BZmj0CSluozNGVV3ghSLqOW8I
	5gSt9NM5q3wg02Tx0k/s12TKFf5HR9I=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-468-Vw3OpH5lMCmRaUpV5pb5Jg-1; Mon, 7 Dec 2026 14:58:31 +0000
X-MC-Unique: Vw3OpH5lMCmRaUpV5pb5Jg-1
X-Mimecast-MFC-AGG-ID: Vw3OpH5lMCmRaUpV5pb5Jg_1796655509
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4bcda4c853aso2570854f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:58:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796655509; x=1797260309; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wcd0v746Y3/DaX0BOpwdIexIS/z2wBSgZuS5fntEO38=;
        b=DvZmv8IapTfDeW29jKhhqCMpSNgx75XHRyeSMlK8HwMt+uABCOGh+WJtt2S32pSw+l
         n2f7FEF3eCE7s8BCU1/iNj2FJi2lv55Xku6cSy1ByPVUtW+arr9cH7uDqKzjGkM8xiNX
         bbrcPf6vpoS4J3Jmv9mOQ8h5q1wH6JrCiQ6By8JqmrIqkymI2FQAvWM5uNukSNNDpSqL
         TlxkERbEX9FndcvVddW5hKpR7jXGpEtYDtxoTWnmBfflu/H8nIehRtgM1e9M64oYdb1x
         /+aU2vUyo4ckjPuCdm2p9e3DzBzlFlU5x4Speh9qlk3ytdHZRwwGGmfgv0PpVeN5Ctme
         lgpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796655509; x=1797260309;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wcd0v746Y3/DaX0BOpwdIexIS/z2wBSgZuS5fntEO38=;
        b=L2A501SSkIBS2C3sAnSZJ3cOJ4Bl6S+jA3UbLU4xXSX2aXXIGpFAqN/gGXzcQMwEUw
         2jUjhNIOzRZewK0ivqbAUmXlR+kw7bWW9OB2y7SCOmS+5i13oQWdC667atGZJPpdw5t7
         aT1UnvSn/5c3JXGUHUbcHcc0Klw0r22iatAGoSYVrzXUdkpup42cz1AOrtwPWuKEBiNI
         gX5ehyaufbl4hW90oklJpaLvOv42iuu5ySQ7gvy9uTMD5o9P8lUZylKT3bRS+a/8QTZ+
         isDlKIFTRzDgt2upcaOTvR3EV7IFv6aWA2qbFaD6IMncJqVqxrja4fke0eUdpB4VKySZ
         SDOQ==
X-Forwarded-Encrypted: i=1; AL+hErHTsjCUipMLsLQZpUwQa4TDwZ2l03wWfsHJdbcpDgoT6lP+6fsNAhu/kHRlWpkETej8BoFt2MtAoIlgrCI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+hM7gMVaCRH+Yhfx5dQjDrO2boy1uCE+KwOVQdjIUkQn76Vz+h
	sv2XhOWHq2Fnnq4FRmFzqwi0qz7fwiCqUE4cD05CbjQDVdH7mZA8s1gxLPktCLmecW6fIuJ778+
	e5HJGeDH/ZwTb/q+2pHmr0U89gcvp3+/iJ2S5yKSUD77NKpRpVJhU7iEkLpO9mxCI0dKJhRBaj0
	i/fHBpEou44Y9VfnUe/xgLqA8QqcqmlBMZqb4GqYgqYhkqumP3mw==
X-Gm-Gg: AZFdTZertL8FSx9nLiqkR1nGW6tSYfcMDPHMGqPBxD2MHTA7gxO1KgJKs6E3z7KbV0I
	KQP5m/0eGJQhCn1rO7U+cEOgozpXjzYibGa1wa4XvRxLqFGXq4U26AScQwbFvDj68VVfoxx6OOn
	FJXUeZrE9HYGg5LzhbK8a/+EFitgzl7kkx0WzZDMCJDc6GWW4tjOF1Vk7j9cxwYh1w8491Phrio
	89BdXsNACCyA4GxeOWI9/WiRiWJb2XdnBJejxUL88yz7sY6covvxobYSjlWPqX+vnJc2IqxWXY+
	7iQZRSBZwUncUJOqCEpj1IZDRMcMqGGK/cgNorVAjRrt0YmBRgM7lv7ptZcZu3Mka4KOE4EANxq
	Cy6jGl2wSGYKDAbfeP0HWbM4kK9nzo5MgQJL25Z/2/S/CnjExnolQTuvB1FiuykhIwV/whlBuqW
	Sy4SRrFHXKsDJfrqNnaErGb6ByU1a1MlUJcw==
X-Received: by 2002:a05:600c:8b13:b0:4bb:d8f0:20a4 with SMTP id 5b1f17b1804b1-4bbeb8cde5dmr222689815e9.26.1796655509536;
        Mon, 07 Dec 2026 06:58:29 -0800 (PST)
X-Received: by 2002:a05:600c:8b13:b0:4bb:d8f0:20a4 with SMTP id 5b1f17b1804b1-4bbeb8cde5dmr222689475e9.26.1796655509120;
        Mon, 07 Dec 2026 06:58:29 -0800 (PST)
Received: from vschneid-thinkpadt14sgen2i.remote.csb (213-44-135-146.abo.bbox.fr. [213.44.135.146])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d22sm26380978f8f.39.2026.12.07.06.58.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:58:28 -0800 (PST)
From: Valentin Schneider <vschneid@redhat.com>
To: tip-bot2 for Peter Zijlstra <tip-bot2@linutronix.de>,
 linux-tip-commits@vger.kernel.org
Cc: "Peter Zijlstra (Intel)" <peterz@infradead.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [tip: sched/core] sched/fair: Don't let task_tick_fair() IPI
 isolated CPUs
In-Reply-To: <179663845669.2286038.13096121462168001157.tip-bot2@tip-bot2>
References: <20261125105313.3874773-1-vschneid@redhat.com>
 <179663845669.2286038.13096121462168001157.tip-bot2@tip-bot2>
Date: Mon, 07 Dec 2026 15:58:27 +0100
Message-ID: <xhsmha4mhrvcc.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On 07/12/26 10:14, tip-bot2 for Peter Zijlstra wrote:
> [Switched from RD to SD check]
> Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
> Not-signed-off-by: Peter Zijlstra <peterz@infradead.org>

You may want to strip that one :-)
