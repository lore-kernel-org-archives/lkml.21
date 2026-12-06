Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796517661;
	b=MT+Mm25mDnhMYCzmVyDFUb1UCPOfTrd+Q5zScVxUWl+c3t4zGKhCSk+5ctp0tI7ncYUU
	 6MGlKi4/G9S9ALXHY1k+Q8s8fHcXCDXs9edq8b9lZVGjqeiOK77n+An8eaziggz3gNx3V
	 WnURFvsELaT9mtYdR00VbZONCPV8r9piujpxOXO7/4m7kM1sQU/pbQbtZy8Y4jsKw9wBx
	 9Ve2kCa7+xWKo60AtP/d+Ann0H81E/jn0PfoOmVymx6OOrVz2jup9fBUenqxGVikWh2TC
	 c/k0vc7SWo6VOxtThw1Y/RM4FdTVD2Nhu5PQo3K23nOU6WL7HbEdDYkWDDz4D72KjSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796517661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9FkOyA9Tei3lm8FVhq6stKBkpmDev2Dy7zRlfJIoGg4=;
	b=DCJAXikVl9jhuzKOWhOl3pPU4LKjp7/hBWhNHW0XPxXec8XdZBRekWutbC7P0VYZntQM
	 YYYIP/2xeW8qF7PBWrgSfw6wtokR+nAr/iBNadCBrdLAvtm5mCupGFRp2UBeYTxKoSPdj
	 aA4KdjiXqbNb8j4422inMoDYIObWJsttLEueUktZkPnyN920CeUh8MBQWLb+gCkp4jwwy
	 VukwevKjqKsFopE9CgSA9jOSF1iro+PTSTgV/3hlbUXW69Rlt3tc3fJ8DUL86ULxvqjO2
	 kWrDP2FHIHUnHzDkkwK/Rc7owWf52PI5Edi9AtDtJW0uNNdTc04b+wVRWopdxa+b0Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Oie5lrLI;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE454606A322
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 00:41:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE454606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Oie5lrLI
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c523a954b36so313488266b.3
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 16:41:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796517659; x=1797122459; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9FkOyA9Tei3lm8FVhq6stKBkpmDev2Dy7zRlfJIoGg4=;
        b=Oie5lrLIcuXavGdjaaGpLwa6RJoMZetwsIUmviekjKbBMgCEEbCIe7S4TZU5Kw0Dpb
         RkbKU1TgF+DI3O6RcVd3C+TaRGCVvMm31jeDVi9lRg73YUeNnUhc8DYtoWyPvoKz7wxG
         5UsxldDnr11yq+rwERPKP+ZlotjhXu6KZlJOMyokpTD7adib1cnNRra3DDYywD+C48o6
         OoNSnH9LrAHkYbXzmA4WLZfRK6HPAZEnBQr6ZNj6ZfiYQD4l4BL8vDJTrP6nDB8kPMf4
         f8Yu1R5BXtkn9t+VLN4390TOcozqlirKBf8NzVLpyfeWG6XGKPClL+T+d8A+Q2Ssd28+
         wtqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796517659; x=1797122459;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9FkOyA9Tei3lm8FVhq6stKBkpmDev2Dy7zRlfJIoGg4=;
        b=wAmRZ2W+OaL3RkNBe1272mSrsb3nWDKgFp7xahiQkKnChls4X6BSXQhOmMMUhtM4l4
         z44T45c39cfCdRvhUPVqBCk4su0t6yeFFDVH6OcC7DWKxMeM9VmPCUm3ebGHi7pSKB/g
         tzWJXvKdqOv84lM85GJPNyACzzzXZZiyfEmh2FXbtmwfTZwq4ibkSx9P8vkBiROxMdWi
         3J7ie73DeNsB5Dv4ajVKZ3q6kQqcHIlmbnUH+7Bz/Ow/ZM/nv6Lb/HOMeW4hawTUavkR
         CFG/whTkzECWNQbC+zGCo/OvaLd41BHRUIa8N7wEpiT8/YtUkcegq+X9sIlOm+0dqBUz
         /tSQ==
X-Forwarded-Encrypted: i=1; AL+hErHJoyrPjXr3b93KDsl69zHTjDW2U55kAz5x6rfdN5mq0jIk6NPw7t+iHfozKI1tZDfTnRKCj8rlYRZjGUo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+PdBywoAhDj5JqZfHvVK+UCkce/pPA55IZ0KDs+7OjYlGLvh5K
	5LyYrVTrE2hy9tY2RJ1IfqWEMreLdjhPthOUk4bRqc7DXK2EmTi6H1afwsitqm6c7KnexpW95wa
	PuyeYW7gW
X-Gm-Gg: AZFdTZc8MouU10J2jl+G2mIdc7u8w9r6jduLnhKseKDOwROViunz+Wxy82M6SLwjw6H
	DicwPQjPfOFOTkMW8qwhR6CJizwMm5wDjh29y9XyuIgWzz4utdykr5kBKhWsfy2GQbAQBh5hBhE
	ggscyxH5yNDZ+UgbnbS5KZ7Pk6lcMxGFefg+2gT5SCnf6RjQUH1NdhZnCSGCS6AKcee+UrQX1Tw
	NPhl3hRmLPJZTJyqO6rusPJyxwSnyN8E1Kmp3/xTJ/l0UcBIDe6PvfjEDv2iynJQgEqGVI72umA
	pxGNx88RKqFQ9hMUTIhFB0oZRFGsJInvGsS17Ce4NKvYJW+eRb8P8zqBAgIx/SQvF6tu32wfgw3
	xs2+CErDFqWKjtbPuU4i7d4bkxdFgQNOZ0UU3NXWNOyIhyz3SBaNvls4JOwdPfT5/eAjUZ5HA12
	Hwj9mCROv4r/cAklMsbhuszkA96Trjus2R/TJEOc8/VpZo73g8P8D/MWDb6qb9mrPIw6k+wnDx6
	KEASZsMZtbEPN/UtjN/MFBLjRDqpqDN//93WmOhw9QFnze/SA0odieD7ohf+Dw1MS4MfcpS4IP1
	3QTblSOtlymuNrNmcTZVujbLXFiwTYDFGcH4BvN6wziXxMcpUYU8kzn1MYJAU2X4zTmG/UE5gy6
	CQSwubcq/pdgZSbWk1lVkB6CPIa6ulzdKNzf0dh2/tJEih63QjvE6O2hJS/aX0jKFor/UcMso9k
	aSIbRmckzo/cYAxhlSLWjX/qqA5N6OHHrE0SAynaH7GLkoRiFXvUxoLv8myM9CwQkgSf3+kzPSs
	ucFdDuwDiGzo1BFwT4emKsfzn6aQsqhZtGdHEJlDewTWNiPRmI7zr587b0lqJrBJoQ/xeNdE4Wg
	xVp+hnG7I6Lcb8zwKCtjczP/h8pwcz8=
X-Received: by 2002:a17:907:1b21:b0:c50:5545:b66f with SMTP id a640c23a62f3a-c52624b80b2mr452635866b.23.1796517658381;
        Sat, 05 Dec 2026 16:40:58 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.60.78])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b381e91sm292371366b.18.2026.12.05.16.40.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 16:40:57 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: jjohnson@kernel.org
Cc: ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next v2 0/2] wifi: ath11k, ath12k: request firmware-2.bin directly
Date: Sun,  6 Dec 2026 01:40:52 +0100
Message-ID: <20261206004052.427431-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261114222058.184034-1-julius@bairaktaris.de>
References: <20261114222058.184034-1-julius@bairaktaris.de>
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

On Sat, Nov 14, 2026, Julius Bairaktaris wrote:
> ath11k and ath12k request the optional firmware-2.bin with
> firmware_request_nowarn(), which silences the kernel's warning but still
> lets a missing file fall back to sysfs when
> CONFIG_FW_LOADER_USER_HELPER_FALLBACK=y.

Jeff, the series still applies to ath-next 68963d5cbe90. Is anything
missing before it can be taken?

Julius
