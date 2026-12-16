Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453075;
	b=hIVhi4Gc/80inbLxjm9MEgtHI7M16L7a7OJe/T3/jkzJAYZqaF7azTig1n98xb9uAhr2
	 hCbPRBx1oX1g/MTCkagh1J2+p31Y7Co5ipwvNv7RahZNDHJTgCRRR8wfIWhrJN+Ok426N
	 xt4gWUc2eH+dK/Z5ME4Khoh12B8MOTBAY+w8ngCbcq7rhe7sWu3CRMPoFmLvWD24h94b7
	 XJ2gJBOcKAzmxgM6OTTQCe62w9yevWO+UU82zqX58Urj7oDhgWq3GTjsDphHae3ievjBK
	 rgr3SigO9bUU6Tge1Eo36GypU+PBxKC+pekRAcBC7wxYqpHMY8sj/2l6l6J1uNGdxWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453075;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+y+rWj/T1MHwbByYopJLPWN/sYVdML/1Oj6Cgp0xAjY=;
	b=UJA7seHUxltwWdGg9IFlx4ARPOvqrwWNUkeBI+F6KVu1Dxbc2pfQDfZqpEeuquwfHglT
	 K1p51k+lUzWLGC6TksgGXNyMydzVW84w/YjdbElAOWbemn6mYJtIg3086ADxXb7+wK22v
	 /0IV7re1yejQrhZcanCJUrF9aQcFtWzM0gxgdRXZVySRnZw4v6mfGVqIVQWp3nT56xFr3
	 5bT5ZeJSfryRQRZJcPI7YdOE+9OZM4MeOWOb7XB0v6pr1UBxFgSnx2QayzW5J9kMf4MQ1
	 44ipsMrWrfDHoWOzlNF2bMXhvQcRFcfxwzCfj4+p0iN/WzHVApAFrP3py68VVeSCHSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ur+UiE+H;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BA62606A697
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:31:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BA62606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ur+UiE+H
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5690bc00e9so10022366b.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:31:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797453074; x=1798057874; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+y+rWj/T1MHwbByYopJLPWN/sYVdML/1Oj6Cgp0xAjY=;
        b=Ur+UiE+HfRtxEt9X55GW+Az6aXJUlaKSNmHl/I9RIcGh6c/l1R3y/uo/6twVEzkxeD
         +0Nd3lDdZHmH43YWD65l6wh/J/Hc/vK22Px4z8iG2oiMt6gOBWLHjIRkO7SzCjwN1Cds
         7zeF3fqSixwh/Xm0r3KSNCHJLIKkt/avpmVpvRF8b6Xa1rdA7P69e3L4GQqIVQ0N/Rnh
         wd6U8urhl08BosPZnmP5NR76O4stV9ugxUBOELo6wmEXcPhWdoOjeXh7EQyQ2rhhfqFM
         Q2rrOCOU9waFFjLNp3sT0RLvrINFYNUZQShwVW50pUT+rgD+KbRfXB7mIs0j/u+2djlh
         uZWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797453074; x=1798057874;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+y+rWj/T1MHwbByYopJLPWN/sYVdML/1Oj6Cgp0xAjY=;
        b=cphgZlQJrv0GEeKFM7eJTkmUYvH7UAJfW9eMSJndtFNliiF7z8lpS08ffZpaWPUYjs
         gU+SmFHrd6pUUF3eNl2gRMqQn/UqCa4Gm1g4pAybkYnDRa3CtlV31C6hX9R6a9zuN+I1
         o8xZRYSECPradQEb5PhZmto/h+ZMt+SpjSwldyfmZWkL9Z8ZGF9zVkBtK2HJQEJboev6
         lKPcnhWi8JFGGGJVvmF3IkF3gw8g5RVJMhoPGkxjUM/hZ8bSBGL6kYlleFTQ9W9fn46a
         cJ0vsluJphkmh5e/l/Imh00Qj7uh3T7PtcRvtCUjgG1rE4gIvOFql31DxzO0PvMiIiN6
         jQ4g==
X-Forwarded-Encrypted: i=1; AL+hErFzOZrd4BrTzBDQXUyi5A3LOh3QZ7UVRVIgXl9RiBlIE7D8OGXfx5gjIkHsc1SlAo/esBJcS+RszrNH2Vw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3WDVwhASt20HDsU5O3SBawv+SgTz3nYcnpGPLp/kHuMvPxyui
	GqGKuoBWFXVvPXGPtzn9l5XzamezDMC68f3kKRgQZWmrSM/rqh1dzegO
X-Gm-Gg: AZFdTZeTt6rqi45eytC5hfOp76Zni6NfLQdqRoao5x+k+3kmeoLg0le7L2F6uS2vRfe
	4rVpM0St1h6/WvjjVM2SmkxL53mimQnhwv6oCaRzTqYcOyIG+paNoxPtzrkj5zFzbBPPJUqqVET
	VApKPfsOrb91yG2Tipm1SJyeRfqLumhIi7XEllSkgTYkUjsSb7uVTTCWFTuN0kr1W1tQpyKApeT
	VgSOiizNWpdDOqZ96reLDN5rI9nTEp4ZcL0uFETZllHHvb3OyL4XkimXsq6Yu2J89rCoYE1UcR3
	rAiGbSIqUy/GO9I4dxAeQjwfJ9VPPebRqXm1dhNyokczSwIS1wsIopbrwLbyVdtwSHxb1cigXyS
	A0QNRzCTXtEPVtKKoMV3gYm7bx/fPqi6x3KEXWSttr2tSkV/Un9ROAyMv+Kbf6DMMnXkjqTzZfn
	4RIIsLvy1Sz5QS1GiZylKhhzJnHLq77a1NxrDNhJD73uby9dTCWjpMWs+Q2Tqx2dcidawxMz9aC
	Lu7T5NsBvvfIhBmAY2kASW4GADB1P+ex4bJrWLYyKYysG0SdiXrH7IUMW6lloHVKPXPch4QYPCb
	U2brkNGZCzZQpvRWnStjDBaP6ru6ccQkgysOFB8AZO2kXHmV
X-Received: by 2002:a17:907:86a1:b0:c52:bdbc:5860 with SMTP id a640c23a62f3a-c566e3f225amr374913266b.12.1797453073625;
        Wed, 16 Dec 2026 12:31:13 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb1201sm107836466b.31.2026.12.16.12.31.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:31:13 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Linus Walleij <linusw@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 3/3] ARM: dts: broadcom: Add ASUS RT-AX56U
Date: Wed, 16 Dec 2026 21:31:05 +0100
Message-ID: <20261216203107.123295-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAD++jLnQe=juJ+FBxLTEuPuVuth0wgBqpsqC5tNJ8Vh6Q8Sgkw@mail.gmail.com>
References: <20261215224738.191955-1-wafgo01@gmail.com> <20261215224738.191955-4-wafgo01@gmail.com> <CAD++jLnQe=juJ+FBxLTEuPuVuth0wgBqpsqC5tNJ8Vh6Q8Sgkw@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Linus,

On Wed, Dec 16, 2026 at 10:24:19AM +0100, Linus Walleij wrote:
> Have you looked into extending my patches for the MFD PMC/PMB
> controller to also cover the BCM6755? No hurries but it might be the
> next natural step.

Thanks for the review!

Not yet, and I should have looked earlier. Yesterday I sent a series
that adds the BCM47622 WLAN power domains to the old bcm-pmb driver,
with its own PMC3 keyhole access [1]. Your bcmbca-pmb already does
this, so I withdraw that series and add the BCM47622 to your driver
instead. First the two WLAN domains, the WLAN driver needs them. I
will send it after the merge window, on top of Lee's branch.

[1] https://lore.kernel.org/r/20261215223856.177803-1-wafgo01@gmail.com

Wadim
