Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796291691;
	b=adqzcwOkT+ytw3CkLg5Bmy5mkaC1rewERIBaGoa4m4YRRJfiFPlgAfAHGUcmWVP2Thod
	 US8ytO5/UB7tJQhixpXzr6ZPlFJZstIIW44pexgZUTsn5tfeNN8vp65aCfnrB/7PdmuJZ
	 /iZypVOYsq/tUI2Ika056d4xNVnZRmfQfuozSZWc/0K7HdQiJDsO+Yzeq+e4mi0rmBWg/
	 PlBS4fWoPYXYcngmC/KHstlAQMHgZijeWSTa1k92375+joEC2/beIKPw7udFZLKLeR2Kr
	 B7X+5GFaTvw80zFNsXPX0QTbizuljSDI/YvFnHHhrmnsOXfEpsPomRMP1r4myXSuS1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291691;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=a/ouanLBPejpiiDOSQJj7lROx21Um9Yivn+w07bhCNM=;
	b=JhIVWqvJtDDn/efXAp7SwiMz8KR4zcDVwCvANEMAVxuFM8zvGWp5oDyxqzDkP1Qn/Qq6
	 wtZDDbh8WDuXtYM72botEJLTGjPb2tIpLK2G498yWltbJFhssLlfQQXD6r572CQfB8osw
	 tnny/zy4cbbwiwvTCU+9QQCQJp8kXAV58yvupjsUGfB/AJxezl6XqBDFU4n0B0QAjp5N/
	 ZrCm062ZCEmWLITWirzp1ApfhW8VziAJa0QVvYqrdLg/NBct9+9N4gQnrbAI7mqghbHdO
	 HxMry8Q1HE37ij/Gg0bAzKx1L5ZGN7X5/YvLEOHzb3BYp3PTePjt0RQbJjQpwqcGOrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mi+RdH4t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6E57606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 09:54:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6E57606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mi+RdH4t
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c511c0e2826so1656803666b.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 01:54:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796291689; cv=none;
        d=google.com; s=arc-20260327;
        b=QGAsW4cw8PiX+MkexXPS1cTwON1keCxLUOI77OX/QMAsJRMncCJ3X+ZTHWy/n2zNk5
         /WQJ2jviiRpRmc+H1ZyBlci5D06Z/up4TSQmoFft8ioDnukwBs8zE8xRucVTxDkpR0GS
         wZNWB6RjKyQdfnxyG3vQY5RAr2Nsun+BPuRjtElESJRUo56PGNKHCACSnu308AbSJpEA
         MZ2hvPQ+N6eJ9LatzhABhx8zvjjP2J36ki6iK4dELXlPGVkADZc1Hnu+yoGgFJXhagiE
         TmdCtcYqmVYJwMjSdpUuufpmr1jc01P051caRosxUEQoX6V4hxSttq7N4OgoQbeC8c9T
         iw9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=a/ouanLBPejpiiDOSQJj7lROx21Um9Yivn+w07bhCNM=;
        fh=FgC0o6QhRqwyFziTrIOeQD0Eolg6PlfGasFtcJPyuBQ=;
        b=l3vDauvI6FgFzGwtL/zli15VD8/FbiTbt26v+dQg+sI08jwQ4tLaUfQqie6zCO+2R7
         PTiWt21Vn+VrnHbvmmfVhxy2n4GcL3fkJHcgLbobsySG3D1TUjvOqTwnLAg5o/5wa1Q6
         GfznR0eAjo1mUGQVD8SjxiKtEUvgaY1Xxh1qydGYF4mePy2f0xJ7y9jqLOZ1pXBLGMQx
         fkhezLnnWyMZzyLVynhyeftODvrKBQig4Ie8fNq5rNKQAmIbm/2ZfHdxrNCZYWvm65da
         14HhnTJYqj18j4sZEiJ5SpL+ftnzHjNnXGPm3CyutphpJaX4UH7vsV8i+qvdoXf0Nt6S
         sv+w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796291689; x=1796896489; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a/ouanLBPejpiiDOSQJj7lROx21Um9Yivn+w07bhCNM=;
        b=mi+RdH4thEdFnWKRPVGRxZwi2j4qMbTMr0q8RkTdQu8D15QhdEXurJsXKxKtGutpEg
         c9qjmG+W1feNE7Lqy++pNDKmW5kZrWt6TWnXkyStKgKsJkuwseHiFn+WeSA/tFwWTQmJ
         uHhIURANPEHTV7uVPdVHCZ6/0nOJWqraH9001mEkDw5S+fztarVUIU1PkhVadCTSyrfP
         Zp8tiXO0C4kuPfdSbA1Zf0x0/K1grZedHLdngPCI23YNKNk702Cet3QyPVyJadTgCdy1
         hDOSZaE1EqLA/EtrFVYGOnJ+8uSqFDrFuAqXMZLzyiSpHQOocM5y9qOpG1JbRF1eMa33
         7J1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796291689; x=1796896489;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=a/ouanLBPejpiiDOSQJj7lROx21Um9Yivn+w07bhCNM=;
        b=Uucmvpfa7Jezt+JUWm8w0c0Xw0+bI1JAyEehgoEyr92IvZc6fZTH9OmjFuoxX0pbww
         13avl7PS41L4DAL4CPzqLgrEDVj3Ojaz/bYBF38P7dCB/e+Ch9pdBM6tUc0EWSn5FKKE
         sjcRAqg2YBHvWo1xPeqzPnLmPZn7WM9Tcf5/G6Myz0YRcplL2CkxPvsRJ12h9mj6o4Al
         WAMefT2FWRwAV1/NFEQGLVjWkuREa+gqCXxBTMklXVpFniD3prJW6+PjEMneh8AiSogx
         B7FpltoqX2unwWR9htGCHKGyMXcEvI+UXB1BpJRWUz6FVyGr0jW7pAV9S7j2LENDvplY
         OB2Q==
X-Forwarded-Encrypted: i=1; AL+hErEIye9ECCeHhiigQ97mFYrQ+1jmFhXoJ0Kq81aUESYMMizGaCeQ/DVurIOoVQ+sVJ0FG2SVjtGCSSCgvNs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8fd9tnHjNMVOlmLtcmxARzM7/UH20rb5Dbs4top60M+UgHmhQ+
	1/hMWpXTidVyNJnyVNYxuPLevMaFIzjj9qm7oAQUD8YKB1hIL/JceoA7dhyA2BSeJdMzU9wneQw
	nl4kYhB+ngh7An2MYMEAtOifu15QfRwg=
X-Gm-Gg: AZFdTZef4zXPxip/gm0ClI0U8AA87tZHvptNOwCzrjr69SNQHtE55ShucN/t0YpngyZ
	NGnOipxvIqGq9FCRSBTUoTtDJY9ncWPkF2zoZCfg+t76n0SmyT4IEmsb7sfZRxOWBZl7gCE9MVD
	hRrYq/Q1QQLZDLvkm0QGf3rOcmmhFh7KAa+PBrE4d4YYkipbHp0sgZmy5dOYT7jErBGSbzXOvXr
	kWgAMmhImHZMnK67UgISfhRYpf40JNWGeo00Zrq2xRvy6igDhqWXucBnxmCyK5/bWUg5lVjHA2C
	i6l9aBUUEPp61m1TJ7dyVAVUYkWtJpjcFr2asdceKtMnwJhgfm78Z9hAFAlApH0X3pc4SR1yWMA
	FfwXlADC+X1nz5d3k1/ubNSY+J5g2TJkxyEyNgf3c0n7zEho7X0vkbIBiEtY=
X-Received: by 2002:a17:906:7d4d:b0:c40:80eb:c54e with SMTP id
 a640c23a62f3a-c513a47e0c1mr2731358266b.4.1796291688966; Thu, 03 Dec 2026
 01:54:48 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130090802.714600-1-william@wkennington.com>
 <179603344431.3767986.8615044740354238245.b4-reply@b4> <20261130214633.4152707-1-william@wkennington.com>
In-Reply-To: <20261130214633.4152707-1-william@wkennington.com>
From: Tomer Maimon <tmaimon77@gmail.com>
Date: Thu, 3 Dec 2026 11:54:37 +0200
X-Gm-Features: Aa3M54oyadDObp8UqO7d8IR_a2c3WQy_Z-iT7XkEm79T6vYGl27M4dABH8XUUlk
Message-ID: <CAP6Zq1iMg4H6+dWg2OXZ-8XXxOT9V_2tpsu089yPpouVeFqWwA@mail.gmail.com>
Subject: Re: [PATCH] clk: npcm7xx: Mark the dividers read-only
To: "William A. Kennington III" <william@wkennington.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Andrew Jeffery <andrew@codeconstruct.com.au>, Avi Fishman <avifishman70@gmail.com>, 
	Tali Perry <tali.perry1@gmail.com>, Patrick Venture <venture@google.com>, 
	Nancy Yuen <yuenn@google.com>, Benjamin Fair <benjaminfair@google.com>, linux-clk@vger.kernel.org, 
	openbmc@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Jerome and William.


On Mon, 30 Nov 2026 at 23:46, William A. Kennington III
<william@wkennington.com> wrote:
>
> On Mon, Nov 30, 2026 at 11:10:44AM +0100, Jerome Brunet wrote:
> > You are explaining what you are doing, not really why you are doing it.
> > You've got a boot firmware that gives an initial state. This is fairly
> > usual and we don't lock all the clock controllers down based ont that.
> >
> > Why should the kernel be unable to to touch these clocks now ?
>
> My bad, we have been carrying this a while and when I first glanced at it
> I thought it would be a good idea to just send as-is. You are right, I
> don't see a good reason to keep it.
>
> Unless Tomer knows of a hardware constraint I missed, let's drop this
> patch. Thanks for the review.
>
> William

This is a platform design decision, not a hardware limitation.
On NPCM7xx, BootBlock is intended to own clock configuration,
including the SPI clocks that feed the FIU.
BootBlock selects rates that meet the board and flash requirements,
and Linux reads and uses those rates without reprogramming the
dividers.

Thanks,

Tomer
