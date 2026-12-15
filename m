Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378651;
	b=g5oihRLEWjoP87Vo9YxT/RqU++mDrws9Ez9eeSNM+Vg29e544+rP34IyBuPEVN2R0Wb7
	 gaJnNu43z2MvFHP0bQSNvOvjtedz0+hQT8tfz0MLlNKHpCd5XLYgvKeSbopY7SxKSfUjB
	 tCzrmaIkMoRmT9ukHOuicEO3dnOu7PLKpRILwBiuFvPMK+LmPAHW/hTr/9vimpZP8aTJg
	 iHh35BAWe24hgXFknpMfjrsRIEpK+l2gsNvCA5uOwBxqmCmIHTVAfVVfbbPj4Olx3rOAq
	 n7yPeO7y9tF/kQQxS1VW5GBjORNl2yx52l0XzM0NqKK3C7c8Kjb/0mMuyNJJil5hmXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=bayGcAu5WaLVhCLKdRTE+JWgsVk760Y37+xav8XnGf8=;
	b=BDwJqiwB9sbeOo7eaAjHzvq67eQpb3KSrbPIwEy1o612T2J9s7nLx2KnkoptbDl20uCd
	 0iEw9YS/qTEdRR5Lua6pQ9EplY5SkHJx5u6T950GQ0/85RBXx9WwSfnkdHdADHxXGePWK
	 WKPueUkzFz5Eext+Sx9RSOcTj/ZRVY2VhelC3r5F41MOO0f3pmk634Q6q5S9cpgoGRuMP
	 /L2d3cF+OBdVdMYrYNRptLS45twE9wSLESa3FugkqgyjfTmKW1TJMprxoAaqLFre0LzQV
	 XEvmrIJl6sWiFVE3YzUNXh6PxheC5Tv4zk71ZMwlP4Y5Q5bqj7+rXrvyDL7oWVx601Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elbadrym.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=P0dtpX2J;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD3A2606A327
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:50:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD3A2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elbadrym.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=P0dtpX2J
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b608b74904so1223603c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:50:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797378650; x=1797983450; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bayGcAu5WaLVhCLKdRTE+JWgsVk760Y37+xav8XnGf8=;
        b=P0dtpX2JAdLk/rshtJ6k9FWSshj3PkLqoY/8tFpvaG0JFoGvW7/Y+CQAjLO40kdgzS
         srJYZnLBHCsLFQ0l08NCRX5bsOBxXJsbC8kVHS2Q9wIfiPTNh6Cl399Poy55EYzA7DpX
         VyaaWLXdDoWwqntjWqMUdwqrcwNnB5rHo3U6Fl+LbV3x996pb6KbPLGqPbLo8OeYO1QC
         TMdkwcmYai5RoV3VoO6ei1S7nzEm/lZRYa0ZfeiMHX2Zjy1scRXKz49Z/TcTliHyTWRP
         bR47oP1uyddTd9lZsU75PuHYsVweyPNW5qIlAVq/794zOUEg1Mi07smj5ZPyP+DCIw/v
         LJuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378650; x=1797983450;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bayGcAu5WaLVhCLKdRTE+JWgsVk760Y37+xav8XnGf8=;
        b=azuLc7FPD/KHuI4/zuBvUdZJpE1Bbb2ptoyf5SCvQ5h/03Jbb9CN1hAWi/I50bJYlP
         wuABnm9ttIcJjdSdJ/rwLrmgMbkhXec+wJTzegux1bKH/KtjtepUVH5gR6/5S3O7Flzs
         dRpJo6pe0Zb2F1CBSUp7GDLS2QfcEH6zIuN6x1l/Uj3WRB5bWpt8xu6z3RtTNCE/PDhH
         32o/FBmi0s8r7I8P9xqBV3WPGekcrTY9TXxcIrt+RignO2lcBMbu+WiqGU+PPSZf7++s
         +mfOjWUojUos+ob8GGM/885ZGkUquRFcKLc7+DQh6KBfFm+1DgHqYwRlzbj4v6Bjyp9e
         igdg==
X-Forwarded-Encrypted: i=1; AL+hErFPJrnoTQPW1Hl+DXHBjfXOk9+PAeJSM7FoXmxt09LoIVEBwipnq1xlOCGJytlz7JX2Wrg96kAdzE2nA5c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHyOWs1RyPk1yF04fedU/m6xXs8lEIcyAgZN0AK2D3MHysAg4QQ
	DyaX9PP/KXgTpoJIPIdkWZsRIE5dEX3766TolteUzQ1nYjxeg7ZFX6s5XHN/8IhT63It1AB8bPm
	n7+753B54dr0WYw==
X-Received: from dlbdm31.prod.google.com ([2002:a05:7022:6b9f:b0:1b7:761b:f89a])
 (user=elbadrym job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701a:ccd4:20b0:1b2:42db:8a1d with SMTP id a92af1059eb24-1b8ee5b7f8cmr329695c88.29.1797378649537;
 Tue, 15 Dec 2026 15:50:49 -0800 (PST)
Date: Tue, 15 Dec 2026 23:50:48 GMT
In-Reply-To: <1797374303.series_2_clk_ast2700.v2.elbadrym@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <1797372954.series_2_clk_ast2700.00.elbadrym@google.com> <1797374303.series_2_clk_ast2700.v2.elbadrym@google.com>
Message-ID: <1797378648.series_2_clk_ast2700.withdraw.elbadrym@google.com>
Subject: Re: [PATCH v2] clk: aspeed: ast2700: Fix orphaned BCLK and MAC clock
 gate parents
From: Mo Elbadry <elbadrym@google.com>
To: Ryan Chen <ryan_chen@aspeedtech.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Billy Tsai <billy_tsai@aspeedtech.com>, Yongbing Chen <yongbingchen@google.com>, 
	linux-clk@vger.kernel.org, linux-aspeed@lists.ozlabs.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi all,

Please disregard v1 and v2 of this patch; I am withdrawing it. Sorry
for the noise, and for sending v2 so quickly after v1.

Problems I found after sending:

- The changelog says PCIe and MAC drivers see a 0 Hz rate. I could not
  find an in-tree consumer that reads the rate of bclk-gate or the
  mac*clk gates, so that impact statement is not supported and the
  Fixes: tag is not justified as written.
- I have not verified the SCU0_CLK_SEL1[22:20] divider (parent and
  divider table) against the AST2700 datasheet.
- The devm action added in v2 unregisters the bclk divider while its
  non-devm child gate is still registered, so v2 is worse than v1 on
  the unwind path.

I will only resend if I can confirm the register description with
Aspeed and show a real consumer. Ryan, if you can confirm what
SCU0 0x280[22:20] selects on AST2700, that would help.

Thanks,
Mo
