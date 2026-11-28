Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795890172;
	b=ruSuP2a7nSRBafXqA1ffMU/C+y7ikNLe8PA4H7aIT3UnRv6BG8BtCR3/3eAgzYRM8j/N
	 qfCyXoMw0P2qHs89CZPos5dv1MbCO0pdTfJzSoAcHoctZ+b1qRmZKHXOOwy9sxSMUBB9C
	 IP2GrUg7L1lYecYVY7aybIiGEzVAwugBoe04M31Smlz9J/xAibpmTzb+MIeMcAsC8+uqO
	 k7OqKpgkYrY1Y5kX2uGAb5tdZzaA8Iu3cqTh/FYoMl1yBLYkhLxixJfKnChoSp992eJQ9
	 cYPbGQAFpaLGZWoIH6Rn7WhRXYrOxk69dohXPWNBiLCw5jV55YWLUa3kNgKfVKZVr6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795890172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=GewxSseQFxX2ua2oMn+xv7RIH0WTAoO3BcD1a5gffko=;
	b=InjUxgOOOeqEBrWNntwr7RlFi90+7w6r90FjIlPOuykeYsK4N3UGBVHonsp4AdtNOldh
	 Xn+vRM9BUgyHbl2VIE74r7aUDZXNhpItVNrCqkJTX1xp8yqeJBbYt1VRn8Q3Oe/dOn03n
	 PkOTx4OJUpAnnWQYhNnRLnCPYerwrPQQVPEazRsK54oYDfor4cvziBXJ0p4idrj0bXag/
	 ad7OBL+4VbN30yiK15Vwv6SkZF3JacDTZ4I+pINB90ZElAPZanNJMe0VBBA4Y1/JQwSZk
	 19GW//jcaaeOKYnpkGOOEWClZq5Y9mqk02cyGyFMx2k1zxiao9QwL69Lc2lucTEDhAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=p6JJu+kj;
	arc=none smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1071606A324
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 18:22:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1071606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=p6JJu+kj
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-675617e81f9so10395709d50.3
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 10:22:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795890171; x=1796494971; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GewxSseQFxX2ua2oMn+xv7RIH0WTAoO3BcD1a5gffko=;
        b=p6JJu+kjasLp7oK173u5ZC9ejwvcE9EM9ciUiHzj8r1GRBOwEND7xOXdmkiXc38sgA
         9vCXyLbyNSdWfH8xGbAWhqStfu436IRCw2tDasGnObWtTy5WUYtPBJ9ebSQtqNyG4Kzn
         0wmQzZhMdmxEBAowAWj3LBnUBi52aIFvI22ts=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795890171; x=1796494971;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GewxSseQFxX2ua2oMn+xv7RIH0WTAoO3BcD1a5gffko=;
        b=Kjj2rMfe9pqC9RuDYp9ew4BfmcJkQKJMyZyIII1CVgNK1H4Uq0Js92E+fPz6a4gNXl
         LRyOaXWyfXEbeoKrbEKmejrV2depHvX6BsHnpK+EVi8omsUJmyiSpKRDIH+EgXdSBe/g
         lnAjQRb4ZC05LjNKndYBNKKoVZSV4PjNBZn1GafORePgT8l+8aUTbqgenNuGJK6wj65h
         RzrBzvcRavhZcbCCmE8cpT89xlDybY+0Z5fStBL54dwYysQmGjYqv+0H/AXgm4nrZtgN
         sLa7zztfxsid6lVvE8K3z6BxCUiXthcBJ2lgOZbpPeXiVVcnSdR9EhtxGT0WkVdHn1dQ
         PdWA==
X-Forwarded-Encrypted: i=1; AL+hErHGJkPj3dd6Xrv97mkb4Dh6R6/zhH5yK8drnKsozV3M5t0k1WD5FBtlzTcv06ZVLopjnu08s8KMWtZrn1I=@vger.kernel.org
X-Gm-Message-State: APuU4Z9T+5gs4QLqW5WCTbBANbrdjBxJ8YNSvxbAqcQ0294eJ+H708D4
	iUVtWkikEtEjjqM1631oYoM1j4c//WM68I+ZCOFYNFhzqtNEZuCA5c14OpxvEAiNfkY=
X-Gm-Gg: AZFdTZdRs5FxmGQD1qoHr1a78yXLUe+cpwCszHXVHi8GBvZ513sfNATKxdwETYR05Ec
	3qKrKhByUMLN6ttPJmFMHYZzzrpspX9Tf+GvJ4Ifs17H81abzsXzHqJ71CWTo3xwHDZHchXlpLv
	Jo3n5ddjfwKBswVMwqdBIwbTz79X4aYllZUQWC4Pj52CsWHz5UbKq1vKjboE8oYZqqpdbnxefy5
	EWPxIkmUTIuMKJxl3BZoqFFzzdIDFBYNoSh4jwaz23p3aHl3DKZmP3APUbyk3KvW1XgwDyYu2p6
	tGijI4p5K8E5U2Ol6zhNNTaa4rRPmjFN9OJT9qyVz3QmVZrgd6Hqul6M1Dn5pUJVO0/dGiYkOFj
	F6ShjhFO6X8C5Ygixfqrd4iVR0isEPbysjeKhyc9RFIC6G8U6RbgBDQpvGxfs5uZAJ83yAXO2Wl
	69wxm4lLhdJCDe+8RjiSd8208IY7UIWTLTijtGJoueqv6iw3Gfd1Wco1udH1oOyrGZYuDH9F6Yj
	wiGCQcoZTXt7mgnbLLcxY3mgYo2VqfeSgB7j15LpZ6PnAPh0VL3K5dd8YO0u1CHmoBQnkWijPQb
	ws2x6W6bu9BCmPxkptW0bgOFJsd6MeSfIV7p7JFvGMl/dOaC8rrYtfAivkG71W5S5EK6vQX1rxy
	f0K/jShdt19JIogyrJ6/iLj24JL+/7Giq4OOo7N1RTb5iD9uO4tBzgw1zK3AAgLAEJ0xXIprEF8
	obwzYzb/a6gQT1NDVPQbhvpBNv4Lh+6jtIBDUJBccQgsvVyOTOCEv/Vz1ShmI4Bulyt7dlh8FLn
	+518CPxU71kqukADTSq4HM=
X-Received: by 2002:a05:690e:d5b:b0:67d:be3c:959b with SMTP id 956f58d0204a3-67df44405b4mr9993593d50.70.1795890170939;
        Sat, 28 Nov 2026 10:22:50 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df33a1cddsm13017612d50.18.2026.11.28.10.22.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:22:49 -0800 (PST)
Date: Sat, 28 Nov 2026 10:22:48 -0800
From: Chris Down <chris@chrisdown.name>
To: Marco Elver <elver@google.com>
Cc: Alexander Potapenko <glider@google.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Andrew Morton <akpm@linux-foundation.org>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
	kasan-dev@googlegroups.com, linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH] kfence: Allow selecting static keys mode at boot
In-Reply-To: <CANpmjNNwaeFmVxfPsvdVSc33_DoF_Gcz9DpjGWf6PLD_GZwAyw@mail.gmail.com>
References: <auA7FdubFEDVPB7v@chrisdown.name>
	<CANpmjNMunLgXHRqXgW3LnniCX50CLbLYsE3DpY7h=cuvu2vSkA@mail.gmail.com>
	<20261114150201.d428c3847d573be1@chrisdown.name>
	<CANpmjNNwaeFmVxfPsvdVSc33_DoF_Gcz9DpjGWf6PLD_GZwAyw@mail.gmail.com>
Message-ID: <awsb-F0cUJ5fIP2V@chrisdown.name>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Marco,

Marco Elver writes:
>While eventual deletion would be my preference, what you say here
>doesn't make sense. "One kernel across the fleet" does not necessitate
>deleting this Kconfig option from the upstream kernel. You control
>your .config, and the Kconfig option is default-off nor is anyone
>forced to enable it.

Sorry, I think I wasn't clear, I wasn't suggesting that we delete it
upstream :-) My point was that we want one kernel across the fleet, and
turning the option off in our own config gets us there.

>An intermediate step would be to e.g. not make
>CONFIG_KFENCE_STATIC_KEYS selectable on certain architectures where we
>are sure it causes more problems (global IPIs on systems with 100s of
>CPUs) than performance improvements. We could do that for x86, and I'd
>Ack that right away.

Sounds good to me. I'll send a v2 which does that for x86 and leaves the
other architectures alone.

Thanks!

Chris
