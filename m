Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453114;
	b=3KRgTcg4kadOgStxNroffp+Yo9REuXC1bESADbqj8P7pnC055Vs2L157G1RGQhePvAnM
	 /0BsYGa+Fjx/0dP6us9Yxn7feBlsnxnZfLiX5s9941ve/rxjEVHVGVe953VnRRn+i6LFw
	 jbpHCkJJ5fRaOgehptevOR4Ook377snJ77iLs+z7Q5o/26ojYbCjxXWm0/3y6UEVTJCIF
	 lQmBioUVc0IQVa+M4PCBGMYZsRCSDwqlPBGzcD9/48jpd/kdn7NJF89529NeDegmMKSqe
	 0QL4cp9XQ8wsQFNvE6samc2QMiGovxFnhrJ0muibh2rGFetjElYGDscT9UFLlEOEjaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ov9Xr8Xyk0wW80qXB/rRY8YO2Yqrf6W+RM5xo0hnohc=;
	b=Lv4lyB3r7/ivbr7HuamxUJAz7ZTvANqRe0CZKzhHljpMwrcU/NsMhRuJbMRpqomsuREU
	 I1BQ6dDLw6oPtI1kW4B4qlhCcpzfx/F39mda2PZ5XIbhl+19mGEP4pJc9ILbpdhWLGsah
	 fivDrqRQk6AoIiesOEjuQdiANtdyhOD4qYMQgbwvU4rv44nGEVnzMAhSJtjF2iipM5ael
	 eONy6ZRgsVJZq87jLtTmczDp2iZGnGya9M1R24HGieFPgP7VZpN6xoQzaH+OCy7FESbo0
	 QLZUUAgkudCIpR0HFtqDfRjo5Jt1ku2aQ5ri933jzIceWjxYuANEzCzFwOvmP54St3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="LNpJ/wKR";
	arc=none smtp.remote-ip=74.125.225.75
Received: from mail-wr2-f11.google.com (mail-wr2-f11.google.com [74.125.225.75])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 737F3606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 10:18:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 737F3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LNpJ/wKR
Received: by mail-wr2-f11.google.com with SMTP id ffacd0b85a97d-4a4afca056bso2183691f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 02:18:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798453113; x=1799057913; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ov9Xr8Xyk0wW80qXB/rRY8YO2Yqrf6W+RM5xo0hnohc=;
        b=LNpJ/wKRYG/HrzVxW4JG2bqVRVNSAp/oxwUBqiMxNcFRSg6hdt9Y8BDIppOS1tycZ5
         dLvNW/oIrMQSb4M0MBcqGzE4mUZpfWU6lshoAtY49xcMHvzuA7XKAVH9dZe45UtDcK1o
         sC9r9tYucYOcbER8tHKYPeMDy3eXaApsvJ4u2x4SnMZ+S/885XQI6Hg4jHLN3D2GsOZH
         BstkcFGJLVMlDPQt8u5/p6+FIn2mvXcGZnI2ZXo+zmGTRY95xYCfVVdtWVSg6QfE18Dv
         UBFBrHdMz48vXenb2y3E5yBy6+KtRqs0Y2UsccEE1q2YGGicZAFoLvXPdlTIr9wgTY4+
         od+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798453113; x=1799057913;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ov9Xr8Xyk0wW80qXB/rRY8YO2Yqrf6W+RM5xo0hnohc=;
        b=rKmfOsinM0LqhclC53uiV7VCVEbcL9kG9fCauOO7NZeGg4WCqlstmxsW8vNykUTQw1
         p764CDv2wRD76pG2mu4yhbnveFuNDi/0SB9KyDZv5zuQSLNNdBBswQqwkUwuHSexrBh8
         MGfjPNqsSnxf7qJJWxy0HGroFAiX5G1OECJS00Ob3Ja0AGAXsPJCCFzV35t1s/zoER6I
         palP9B+ptFhyYylX+gKBQhdnqO54NShZp5DMIxbeUXqclagoMhH54YUf73R+JFQnKY0h
         8jfMDGbubpD8eGQzuDW/t92A5FNGZIvNMLk42K0TZTE4ANZrAQQtyUTYoRgm8TvFkOHZ
         NnXg==
X-Forwarded-Encrypted: i=1; AL+hErEXuCAuNOSLdCczTFfGjD5kqwW3uxCSY4YawCwg0Hs7ixszfLXX4GX03KLWeX6+o0xYc2Bvac7zG7W6HHQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFvJhe0OXsY/Lkha0M1B8GLObg7Uwr2XGp+sP0A4rC6R3omAs9
	qCeQjHfg8sHOBtQQQu/1tgYV+1DucgWWYxQHg0gZaZt2zYUOpfcURByV
X-Gm-Gg: AZFdTZfEOSKgSiaQZAKcsFAHr3F/zQ8eRIteWm+QlqGarftasaKi7xc4bufwMmFDYVf
	3kOjJHla/6agOBP+WRDUPAV2x8DswUwXCx7u2HbhDbnZbCfvttWdvpW/t+0jrbNf1ybtdcsIIjM
	tNsStZ2VezG6STDrrTL4kEO9H9VLY62oHqS95mZOXSUuVQuK3qDRmRkFriN/QEO5+fOhqGNJKtn
	0tm34KuVzuRINZBl3cIZqhlToITgEb+VH8RzjwLvaqtvAPVYUG4Doi7dR/c8a7l/svNwkUKtAaO
	WfvykftDXvMuUNQmODWWDBaRLX56Ci8qtdzL6ubTdumsfjVKVAt8dVmMWf57XMd8hAk77eCWtDP
	dLqnX0Vt0HeZD2ahIk6xTUSAEOGS1ALH9Kju4Pfp9JctY5U5tBXzAoo8djF0JXg21PL9gx0kU9N
	MvESaiOEuxthKSpmpjZBn7CX7+gztoyb9o7MyZrxfz5Dx7ahJtHM/j22ajxID+SIT35JFafc8j0
	2IH3gtjc2HhpxBrUqZzKEd750UeAH0/OhuZD0Gh11lAnWWLG2ws12iRJQfm3IAnlEkVgnjgEHiN
	a22Wwcs2d67wT6mOf22MAgOcSgJ7KWvXMg/0+QYpQoP5pHsjWBQQf7B7SWiTdh7VzzZ9zkIwSYx
	HteFKP2GxozcC9OvFCJ7lznIMqH+0cQxqgE4Y1g81UFBI/7UaOsqlLQ==
X-Received: by 2002:a05:600c:8715:b0:4bd:84ee:f6c7 with SMTP id 5b1f17b1804b1-4bdcf8be67fmr290658555e9.29.1798453112785;
        Mon, 28 Dec 2026 02:18:32 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdadf61d5esm720097205e9.0.2026.12.28.02.18.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:18:31 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: zhangyi@everest-semi.com,
	broonie@kernel.org
Cc: lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] ASoC: codecs: ES8389: keep the pin pulls on power-down
Date: Mon, 28 Dec 2026 12:18:29 +0200
Message-ID: <20261228101829.3795559-1-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <03df01dd96b0$ff868780$fe939680$@everest-semi.com>
References: <03df01dd96b0$ff868780$fe939680$@everest-semi.com>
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

On Mon, 28 Dec 2026, zhangyi wrote:
> I checked with the designer, and you can change the ES8389_PULL_DOWN setting
> to 0x10.
> This won't cause any other issues.

That works, thanks for checking!

With 0x10 instead of 0x00 on power-down the codec stays at its address
here, also after a reboot. With 0x00 it still moves every time.

I'll send a v3 with that.

Alexander
