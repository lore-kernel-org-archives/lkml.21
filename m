Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798309171;
	b=c2W/ejfu03esI1ZCsIhgNHBjfXQpPAINOwSAK2TwbXpeiZ7wLv7cbep4xpP4f5QdaPvl
	 JZkb7Pq1S6VOL7jN2ZO1h45sdYYxsZv7Q7d+h8SZr0XPstYCIJAncH/K7wiC99M12J3j3
	 in9CaVdwCLy4ndCTQZtwQvhahuf/hyBBRYiPa+KURirNAL0X2AwjuXbw02yMaRMVXTEBq
	 hcA1v2hnOU9+CPSRKod/WDwnm7PJFYHKiuQxFah4rBvBHTcrWURV5PKY4DJZ+L9La2JmI
	 fNOu1z3WXn2WwSUDSv6wbmwBputxnVD/eTnuY6NoqWZup1RGxkga+cfZM0/1sBtiNug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798309171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1EmuZaK27bH+KSTz4NTv5EV9MDSbcwFv4LdklnrjXr0=;
	b=IBullt6spB7oX08mkauKARGd/E5JYsFDhJlTT+7K5WOFVoJkoY/jhjuiKVZrXzBxQuWU
	 68sQyhbre4qujgoP2ErBdVRfUHbPQidUkLgQmYejj8pe+5icgM7838oETyx9Hw0vL18zx
	 PjiIj3K8fODwhvJCslWpHe9qsZzRmIUTtH6WhppbkZ77FgJCdYqHKEUmcOZmr8aJdbH94
	 I1O85BylKcrHd2Yl5KaPlWdMHJmZ/IEaClaRVfJmEQ2C6DAaHLywU5s2l3/YTTVULwaXo
	 V0ro8JaC20OHHoSBQN1Uiu6fD+0WTFY/PJeag1W/2PrAnNPDuR/bBfUq44Dda9pHW+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BmWHBTFg;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85EAD606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 18:19:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85EAD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BmWHBTFg
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-95460a4e78cso510677185a.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 10:19:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798309170; x=1798913970; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1EmuZaK27bH+KSTz4NTv5EV9MDSbcwFv4LdklnrjXr0=;
        b=BmWHBTFgAtCS8bICBLPHswbn7jBNpM92BlwNEmEFnxb3EJ3GnwTyj5segqvlsdz2Mm
         i0HprKbePHk0VO0YQV1SQk3JBz8IOdvERWgfy+vF/KOBHD+YRx2Jr4jT79Gxe7Y1n2cz
         yl/l7/M76OqugIl9kzq5VYnIWZ+RQ62HHj0NfXvJwle62v1Du3y3Evb0nt8prqjhnvk5
         PfTaVPP8XJNpZ8mcT8CUER29TamwnTIaD6JEj9UeuCERLn+6S8/7cmchkkQCf07k5n+2
         6SxTR3lLRLC01aAqtfjmlDHpCjHoKE9iPS0SuCaDdPPaXWcVbf6YKzIqB2cxIiPH58yA
         HPWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798309170; x=1798913970;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1EmuZaK27bH+KSTz4NTv5EV9MDSbcwFv4LdklnrjXr0=;
        b=uWNcum4AdqX/5HnaqiOeyJCp7TQEp0eUX1pjpgY3AHUip6lkl/Kooqpq8hw3SvCr8u
         JTe/eb+RzZ3fWOre+rzk9LBBZCBwqXBZrSYr29lGtzMFnjFCK5IuVWDGboEr0pQ8HxfG
         +GMEfxEvNbYP3S8hOJ1OjDZH5+Qq0K/+46pZme3Fwr31OI7oYMRIsWwznyyduh8n4yKA
         7Cdko4IVqdXco4V5wPzbHzAopiPc1JzO8CUB5rICJWhD1g+KIWonOz+9MlCRDNx/0llt
         IJ+jbUL4N/ox9Ts98L5F8Nt0pxVVOc0pnB1J7yMg/h7OTDKrIgJ868xi2a/sNicq2rpA
         LDOQ==
X-Forwarded-Encrypted: i=1; AL+hErGppn6eRuYJf9Xzl1me0T65Z9Afl10ZuEDuqAMxLJUFtoZoJRvf35rcRHYv7vVSxdLIi3W1om2oI819Nl8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGW4gHPHUrmuhJ6KjZ6BA4jn0nMms3x59xwdoENOiAkTSqOOxCh
	fom7h0MfbGo7aAaxbMiv0xULLbXRhrQZL2JMdYSxINAHk66WUvxYdrkl
X-Gm-Gg: AZFdTZcnxZljehwjkkX4xT+il4yFdzz9cPSKaF0LL18HWJIIYlHCat6Hoz6nql49z54
	nUj7U6DGtHDBQaim01w38rftXhCvpQ4vptw7u9/EMcZUcl4KhkF3WKt1Pithx3ZXmCreSU90SOr
	lnNQqNjaiflJ/YnkrVmZ0Mh4l/YFoh3W4IGeYnmzx5/MNv76k/X6ONtFORyk0D8UM9unpbGZj5b
	rsRtcZuiPbcs8LJ7V5+qJjTAgwHg6AzCzGwfU3dJfnvDw0OdlLgdxEE8db7RyEI5LLgg2sZ6kIq
	qFVzcJotuTW/KwePix4W+jNLXrNapFOOd3RcXYiKezx/owFiY2npuhbQV3cje+W8MUkDjND4xCD
	kucBDgEV/T0pOWbddOLAhkZi/XXTZE4WyU26bcEsCF6ksDWZBexu0StIuv0to7ziryXVtWfzEQs
	JkZ/W4Io+XWGx2in+Ku3N3ivQwyRYFee/bUlbOK9t5aTWqbdcqRj4A84yE54tnkEsPAxGWQwKUB
	My8j2G7TqXCrj+Mq9FJVEkvmlOldZhM977gZLynsDXDxvjiPmVEfKAR9iqBh6G8LD3LMMmzoamS
	QrwuCGvaRjDiV6Sah7jCY1MKB6GfUdv5BWbkD3dmMK1Q+heEuGB55ixPgrdCRQ7cSCXKFGN8oNi
	LCWNfQIK8FyRNv4JK
X-Received: by 2002:a05:620a:a705:b0:949:73f3:843 with SMTP id af79cd13be357-9562c4db86cmr2075585285a.74.1798309170491;
        Sat, 26 Dec 2026 10:19:30 -0800 (PST)
Received: from tofu.taila6b446.ts.net ([128.210.0.165])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-95323cac1a0sm1611406485a.37.2026.12.26.10.19.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 10:19:30 -0800 (PST)
From: Georgios Androutsopoulos <georgeandrout13@gmail.com>
To: kerem300yt@gmail.com
Cc: a.hindborg@kernel.org,
	acourbot@nvidia.com,
	aliceryhl@google.com,
	bjorn3_gh@protonmail.com,
	boqun@kernel.org,
	da.gomez@kernel.org,
	dakr@kernel.org,
	daniel.almeida@collabora.com,
	gary@garyguo.net,
	liam@infradead.org,
	linux-kernel@vger.kernel.org,
	lossin@kernel.org,
	ojeda@kernel.org,
	rust-for-linux@vger.kernel.org,
	tamird@kernel.org,
	tmgross@umich.edu,
	urezki@gmail.com,
	vbabka@kernel.org,
	willy@infradead.org,
	work@onurozkan.dev
Subject: Re: [PATCH 1/2] rust: alloc: preserve FOREIGN_ALIGN for boxed ZSTs
Date: Sat, 26 Dec 2026 13:18:30 -0500
Message-ID: <20261226181830.1238659-1-georgeandrout13@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261226143943.1806-1-kerem300yt@gmail.com>
References: <20261226143943.1806-1-kerem300yt@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Kerem,

Thanks for working on this!

Just a heads-up that Nicolas has already submitted a patch addressing
this issue [1]. It might be worth coordinating the two approaches.

[1] https://lore.kernel.org/r/6b26d062.fc9e4c51.348578.f035@mx.google.com

Georgios
