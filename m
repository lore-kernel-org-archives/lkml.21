Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=139.150.92.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796478232;
	b=JyI8/iIZuQb4mFV5PLa/gkEJSdr0cOoeB3hDFePEw0DEv324Q7wowMyZx1Pj5Ku9bJVh
	 nwB/MsTI0Ti5E+koGA27HIDtfJJcgVq5WPxSx7/Z2aehXAQaIqxZHbe4mB2/qeUU0LD2o
	 IYKryaUtqPlL0Gw3V7tWla+Eomkl8ucEohmWpTFZPbDxSnlcG5nxX4JqBzjBfY4EEQI6l
	 jbjorWMXj+emnPob+65nEYsrN7LbjiyYqepZfA8XS2sgHb9osg0aKgXL5nO/GSEzGtKp6
	 7Sr0KSSALYOz476jFDDIgVAj/cXCnqwJqRi7UebvVpfGHDSZRLvCyGdsQ6ykvmbAzBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796478232;
	h=DMARC-Filter:Received:Received:Received:X-Authinfo:
	 X-Hiworks-Remote-IP:X-Hiworks-User:X-MailFrom-INFO:Received:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Aw2Nfbs+ntbeEMmDaafL8ehnzABOKGM77IezV3lfuQI=;
	b=Dt+T3CEQNl9Kw/WIi+1UuVbdLaRncL5mYsAd50HUgiFgfmrxI5kyLqkjoyQnBQdxk12t
	 HDZzkpEIbLknVwehQbMKACvraxMoDhkcsac2+mm1xpLhr9TYM0u0Met+sma1kW2iW0hUW
	 HNfs7ZI6aZu1ZcRaCuhCjxJJwawOZs64Dos2Aua6goDWDcW8RTruppl9TOVxa76Mq/Wtn
	 Y7Zt1HKggGrhxb+a+UkkzosOHZp7zUswSd/FTfI2tLdkN6QckmpQ/3s4B1p5W5XM1U1zm
	 nOE+F1wZ9YqRpG1cv9GWs8r2dl5KEWpUyKXxWvbj55mGZm77Kkhf8gMTUl42r3iXtGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=nirvanahyj.com;
	spf=pass smtp.mailfrom=nirvanahyj.com;
	arc=none smtp.remote-ip=139.150.92.17
Received: from smtp92-17.hiworks.co.kr (smtp92-17.hiworks.co.kr [139.150.92.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2A2C606A33A
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 13:43:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2A2C606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=nirvanahyj.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nirvanahyj.com
Received: from hi-smtp-node1 (unknown [172.18.0.2])
	by smtp92-17.hiworks.co.kr (Postfix) with ESMTPS id 4jhV266xCzzkTq1J
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 22:43:42 +0900 (KST)
Received: from hi-smtp-node1 (unknown [192.168.71.54])
	by hi-smtp-node1 (Postfix) with ESMTP id 4jhV266rHwzQJWlg
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 22:43:42 +0900 (KST)
Received: from hi-total-node2 (amphora-3294b420-308a-4b9e-8a1d-bf25580dae1f.openstack.gabia.io)
 	by hi-smtp-node1 with ESMTP id ngfvp4jbqyze4nav;
 	Sat, 05 Dec 2026 22:43:42 +0900 (KST)
X-Authinfo: HIWORKS SMTP authenticated <nirvanah@nirvanahyj.com|114.203.237.180|nirvanah@nirvanahyj.com|261205224342_6643571495>
X-Hiworks-Remote-IP: 114.203.237.180
X-Hiworks-User: (SASL_USER) nirvanah@nirvanahyj.com
X-MailFrom-INFO: <country_code:KR|rbl_level:0>
Received: from localhost.localdomain (unknown [114.203.237.180])
	(Authenticated sender: nirvanah@nirvanahyj.com)
	by hi-total-node2 (Postfix) with ESMTPSA id 4jhV2535WfzSqQry;
	Sat,  5 Dec 2026 22:43:41 +0900 (KST)
From: Young-Jun Hong <nirvanah@nirvanahyj.com>
To: Henrik Grimler <henrik@grimler.se>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Chanwoo Choi <cw00.choi@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: Re: [PATCH 2/4] clk: samsung: exynos5420: add VPLL rates for 650, 700 and 750 MHz
Date: Sat,  5 Dec 2026 22:43:40 +0900
Message-ID: <20261205134340.2439865-1-nirvanah@nirvanahyj.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201094226.GA817@localhost>
References: <20261201094226.GA817@localhost>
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

From: Young-Jun Hong <young.j.hong@kaist.ac.kr>

Hi Henrik,

Thanks for the feedback.

You asked for either a reference or a Samsung ACK for the divider and
multiplier choices.

I do not have access to an Exynos5420/5422 user manual that documents
the valid VPLL operating range, and I do not currently have a Samsung
ACK for these settings.

The values are not new numbers. Each M/P pair comes from an existing
Samsung PLL row already present in the same file, with only the divider
stage being adjusted where needed (the 700 MHz row is identical).

Specifically:

- 650 MHz uses the same M/P pair as the existing 1300 MHz PLL entry
  (325, 6, 0), changing only S from 0 to 1.
- 700 MHz uses the same values as the existing 700 MHz entry
  (175, 3, 1).
- 750 MHz uses the same M/P pair as the existing 1500 MHz PLL entry
  (250, 4, 0), again changing only S from 0 to 1.

Like the APLL and KPLL that use `exynos5420_pll2550x_24mhz_tbl`,
the VPLL is also registered as a `pll_2550` PLL, so the output rate
is derived from the same formula:

    Fout = 24 MHz * M / (P * 2^S)

The registers were also rechecked on my ARTIK 10 board. The VPLL
register values matched the table entries (325,6,1 / 175,3,1 /
250,4,1), all three configurations reported PLL lock, and 1200 GPU
OPP transitions under load completed without a lock loss or GPU fault.
I reviewed these results, but I agree that this is still evidence from
a single board.

For context, I previously worked on products based on the ARTIK 10
platform, although I was not involved in Exynos clock or PLL design
and I do not have access to internal documentation today. The
references above are therefore limited to the public kernel sources
and measurements from my board.

LinkedIn:
https://www.linkedin.com/in/young-jun-hong-09101922/

Given the lack of a public user manual, I would appreciate input from
the Samsung maintainers on whether VCO frequencies of 1300, 1400 and
1500 MHz with these settings are considered valid for VPLL on
Exynos5420/5422.

I will hold v2 until there is feedback from the Samsung side.

Best Regards,
YJ
