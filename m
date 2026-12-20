Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797755648;
	b=wBfUm+O95xGKO4S9obNAwmWYf4VeQn48lhHC2lBvQByUzf6OMO4W7+3HaB9YISKftN5j
	 NosoUn0ePS719evOzvQBv/hPawnawqau0zBNRswRZ8pOVrGpyBjegRUthHUiW3MDpzfm6
	 g5aQ7rRwwCk/3tTsdoLMgCb1IrBuF8GuXtiuw2id6/vWJcoB93KAPQB74z+/rHMEadYRV
	 cBOH3eCiQ6brglQPE/0zbkFbRfx7ni1j5MN3SHfGyK60jjCfNFVi5SVETo7URihNYl9gj
	 xZ/lcYdH9qckDTE0jYzj+98Kjsy2aEeBbO1jKOQDIbPaiXQC9DI48RB9qdhSYLAaECg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UoO14sel3ONy3poMnc0tVaL4dKQSL38wScSJ4wl/45Y=;
	b=5JIycTbGTat+HaFMadOQLdQtp4s3d9GLl4OSrXI6FR+h1ZRZ2JrO+H1GZgXWPetWE0AD
	 GVs7pZvdP1AY5a6Xzm5UDM5J82Bt92fR64e0t3p/cedVApqkZWBPwZjmEEXFQmHUfkWVU
	 FAhjg/nA1XTqGK+yxPOYpEfkv1d7kCECMnhDk3KCIo6IReDy7mci6u38xYTO8DGKwAP9U
	 O9M1ZSKnJ3LlpQYPZg68NGM8zF3tK48bvUOB7Qgqv2XWoH+AXl4TVQAYA3xD3tM+Q0k2f
	 nqV4g2sPJlyiZgyc1KLAE7ngrp72r4LY9pEjLAkxTDUJBhQvwJCmYJ4Nj5C3UqXT0qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=l+WRozra;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE2EA606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 08:34:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE2EA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=l+WRozra
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so2209291b3a.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 00:34:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797755647; x=1798360447; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UoO14sel3ONy3poMnc0tVaL4dKQSL38wScSJ4wl/45Y=;
        b=l+WRozraY1bGByuFeCBFkCLCC9/x5fqH5QghRHd40NZLEGGHcoiw5Uilft2rkYj59m
         nTkH5fBJkHnPujCopjKBSo5VM7rAld4KrpcsvZVmmHNdCJ4UGKnB/1T+m+hrMXuriPCR
         65x2tbsyAjMZGkUinqia/UJi8E2zVVGStSWPXOxAIh1q1+I8PL0QTk8o1rXg6fKlM93S
         nlfke7vRtzYZKr/C9I4SkJCB+BoDMoDFHlqYjxfSIBb2dmx6GfO8kwtHahySWMpzPb4U
         DKJxgrU73LzO+62AD0uWmtm4bMDpvpShW77SaZnTVaDoWSjfDYobBRPDbCOFLqkx52XV
         3QSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755647; x=1798360447;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UoO14sel3ONy3poMnc0tVaL4dKQSL38wScSJ4wl/45Y=;
        b=KwPMEdky8A62WPf2h9ol63W2jiwttSHORBi1Hpvttixh6z6Ndcc4E93ht2oqKG77Q/
         zyz0KhSDC0mMhcO/ZB+o1cbN0111DxHo00bSDUlO0f49wzFbiXLnD6j/weXtKLWK37ID
         TQWBr8fz5J/QAJ7QzQ8SfnKFEF3xAACP7RYoLpC59iLnE0FXat4m3C1O+2CPfekMYQ30
         mIjsXj9mvb0He0jazp55iCDVQBHNv5M60CWTmnETl1VUvdtC06K4bDuUXauKATE+7Jm6
         rI/NRLFCTlRBK8FYKKPNiHAMXDze3LqTaMsgXwYAd74LoWdu6daTqhJHl/E10VIOZoCH
         zuUQ==
X-Forwarded-Encrypted: i=1; AL+hErHTec8jpQwrjjIiPwXgIbCLD9RqJyOlMbnvZw1/X34+du0lA2zOV3QNkmOamf+O8eMapN+I3BTkhIEhCgY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVy+joGaPB9grlS3lDzSSRaq9fhSbpPQuG385ADwhRZ0tfxKj8
	e4pwpWJGKHvwvkqP1Po0hL7WIXcojiP15A7jrZKYVKUH2HNkJTnYN761pEHl3qlJeTY=
X-Gm-Gg: AZFdTZdy76N88ihp+p2YEIO/PMDeMiUWU7tsozs6pyZYvkYFykmACvVkb4mGWzIOJIt
	GoOVDbjee/vFAjiDyEGCjABKNItNAGxKpyvdpiNnY8iEaEl6YDymzV065eo0R++RhA2x45Yv3PX
	qG50eUsrsWvj9FZlCrNRkAEuD5kMCDO123NYJ3PpsqSWU9Zl5sfMXolW22QPAZm/c8nH5XOnW5H
	fZwjln5IZhfvXpGsKa+Umad2sD+gHX78uSti0VG10nbamHnLyFGTgo1uzu9XSjLgTfO+wTn8oUH
	7cy6KJ7qjrJ6UaYOEyIfGTvB5WEBnDp4faeLPU4IPkYkQ+2myeC1eqiO1kLRwv88NteHYX+KTGH
	kIPKLiiD2/5PMBEQfhLQydJLNKEp9U6rZWW87Q0ZPGAY7QP1vzA2jgq0M/+YLqbfI0ryDrBtvs8
	Jd0fQCYuEkjH/JhjFDKQxzW33gBgrnNJwJPAST2kw2lRb9JVZ/rAHUpOe4ABdJLgSZ2JWA2KtHb
	7O7qOPrnwDCoxWifdvJ6wmc2NBBdju2GTlsP+CHaMDXrugXW63JQ8fdTHRJ/RpdtPEfin3IJxFV
	30yzZNPENfZly1+Z6UuwJYkFJByPvr1/e0UEGTqMHxUhKqZu+9qg2zhzTJC71x1xca71eFJGFqg
	2d5iTXi3pdo7nCX6+zakPv0F2H+w5MsmA0Jo=
X-Received: by 2002:a05:6a00:4b0f:b0:8e1:5e28:e062 with SMTP id d2e1a72fcca58-8f246de9971mr2819792b3a.56.1797755646978;
        Sun, 20 Dec 2026 00:34:06 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm2674379b3a.10.2026.12.20.00.34.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:34:06 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: "William A. Kennington III" <william@wkennington.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 11/13] net: ftgmac100: Preserve pause frames on NC-SI fixed PHY
Date: Sun, 20 Dec 2026 08:34:05 +0000
Message-ID: <20261220083405.3011830-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <a4d6cf6c-5aea-46e9-9670-252529b6593e@lunn.ch>
References: <20261218085656.3904602-1-william@wkennington.com> <20261218085656.3904602-12-william@wkennington.com> <8425e305-fbce-405f-98ee-9e3b1d1e3f76@lunn.ch> <20261219070145.2228505-1-william@wkennington.com> <a4d6cf6c-5aea-46e9-9670-252529b6593e@lunn.ch>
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

On Sat, Dec 19, 2026 at 12:02:48PM +0100, Andrew Lunn wrote:
> Which i'm not sure is correct. You say in your reply the hardware can
> do asym pause. You might never get it via 'negotiation', but if it can
> be forced, then you should declare the MAC capability via
> phy_support_asym_pause().

Makes sense. I switched patch 9 back to phy_support_asym_pause() for
v3 so it declares the MAC's capability consistently with the other
probe paths, while fixed-link still resolves symmetric pause on
startup.

In the net-next phylink RFC stacked on top, use-ncsi drops the dummy
fixed PHY altogether and handles its 100Mbps/Full RMII link and
ethtool -A pause settings directly in FCR.

Thanks,
William
