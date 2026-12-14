Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282048;
	b=rE68blnve3LEGd8CVthC/N8Ykj+ISaCWrr+EFWrzXXO+qgdFGV3HR3qCgjhZ69U20Tbk
	 CrwjgafzmDfEZsTmXzkDrJJm8ibNwVityqeuKAMvJfsJlHnretPdNZ9BhLC0i8UBDfKt8
	 31jUpE9s883Psw0Le34WFTz+Sridh4tcm1wHcqBXSMOLBtwnJK7E8uiutdD9V7276hgv+
	 eIn0Wf865WspGzHHWFOlI1vemC/XLwMBBsBls61kJ+GfLNU1smCVLgPzHlQggJQ36aEB9
	 K94AX/D8cv9eXvVWFv1jS8liRuCUE78wFUWLX9MIgzoMXwTV9XZhZlZJrCmS9o2rViA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282048;
	h=Received:From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=N5Mi5jNPwNIP7zdXCdT3BMPjnsb3mMAz8F5gIHEc1cw=;
	b=WFfNZ4R/idHDGGm/wyhoX08MHcFuXfL7f+kXbhEGTRoa+L6JP34SLpr/7Ibl1P36qcEK
	 pnYU8HmAUvBLX6MczklBlNSfRMUEJF50KQVUfFtbphBSEZy8O3GLgZ6FOzgvjHyYzpLTa
	 JsSPpqJNzIk5hto+AvmI+H1/Dv6TrSfWQ9lqGFUhrz9ENt4wj4w+I7vmC1XGsSgXTTqm9
	 xiS2yUf2exVoG4bF+k+T/8gec9K/KLGGM8SIVemQkksMRlFbg81C7G9+bmv5UYIRrq3yE
	 gN+SnTVGuF1zMsdbECtNqTGHbwTXiMKc/wt0y6IWdl1LtZCjHq66hLXtGIj5shyFzMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7389606A326;
	Mon, 14 Dec 2026 21:00:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32BB91F00936;
	Mon, 14 Dec 2026 21:00:45 +0000 (UTC)
From: Claudiu Beznea <claudiu.beznea@tuxon.dev>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Kendall Willis <k-willis@ti.com>
Cc: s-kochidanadu@ti.com, a-kaur@ti.com, s-tripathi1@ti.com, vishalm@ti.com, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20260928-gpio-dt-binding-fix-v1-1-552e4b324a36@ti.com>
References: <20260928-gpio-dt-binding-fix-v1-1-552e4b324a36@ti.com>
Subject: Re: [PATCH] ARM: dts: microchip: at91-kizbox3-hs: consolidate
 gpio-keys pinctrl
Message-Id: <179728204586.893413.1900311599047379156.b4-ty@tuxon.dev>
Date: Mon, 14 Dec 2026 23:00:45 +0200
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0


On Mon, 28 Sep 2026 15:33:03 -0500, Kendall Willis wrote:
> The gpio-keys node had five pinctrl entries (pinctrl-0 through pinctrl-4)
> all mapped to the same state name "default". Merge all phandles into a
> single pinctrl-0 property with one "default" state name. This causes no
> functional change, but is inline with the current kernel style of one
> pinctrl entry per state.
> 
> 
> [...]

Applied, thanks!

[1/1] ARM: dts: microchip: at91-kizbox3-hs: consolidate gpio-keys pinctrl
      https://git.kernel.org/at91/c/215ba6848b4d564da38460779db7d754090a2356

Best regards,
-- 
Claudiu Beznea <claudiu.beznea@tuxon.dev>

