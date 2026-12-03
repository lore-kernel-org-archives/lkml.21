Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291257;
	b=gstT6Uk1jahzLUtra+9lX7Pyn3avajDmeYUjJW4/gWDbB2T1jKq6FKhkuPGC0DqMqeji
	 /WggCI+sgawn4Y2Z5wvX5pJ8uUVxNd0mhPWZ/xMlqbD4bhEjvb+5dm5AE7LJYzMh0xNde
	 2xx79jw9R1hG/g8axBAcNF3a7TuhZL80slmwgynKeo41aN8+4CbhvXnxGInUJ2fQ7miCT
	 g0+2wzQmO0wxve97e5/qD6kmaUR4H0wxGQiF6INVAE5uKG+rx5xH7sAlRpUDsZf0t02Po
	 v6J6CDO9c8sqGyuqtXMf3JV0wfjJAHnpzLwaAubTTFHICIHIV3CeSr9S40PBqxWuS1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291257;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=yowCuLeHKhvQgqwiE56n8btjKTj8To6cTqEpwMaYTVk=;
	b=Yo7jzr7bbxzC1eUxHbOqOtVJ/Vj7CzltRcedMx5yWgM44NEXtz9G7jlHWoD5kijG6DRy
	 O4hWjQO0VUkQS8gSSxZSN79JkOy8vpNxCT57r8EahFGaXlvpPapUP6SwOtHc8aq3fsyBt
	 ae9t6mS2UFNzcdkaovHjaLPthe8q8ONStRsuTnepXosHTq4kYW+d9l0M8hpPRop+JpYzD
	 1Z7mPZFWEx/SYr7KKd/IHQ2i2btMH/Z0wD+p1paK2iIMhC5UGfNR6mZzfRV8Ng0GeVpzs
	 j56r7mCs0C4RmXD7ns3Y2CGYUM5BSlYHgjBs3f3RQFJgIJYbUw3EutrD/L9B76Y6uKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=h+QGEdCw;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b="ZqN/MYgI";
	arc=none smtp.remote-ip=103.168.172.141
Received: from flow-a6-smtp.messagingengine.com (flow-a6-smtp.messagingengine.com [103.168.172.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7586B606A336
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 09:47:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7586B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=h+QGEdCw;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=ZqN/MYgI
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 7184F1380373
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 04:47:36 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Thu, 03 Dec 2026 04:47:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796291252;
	 x=1796294852; bh=yowCuLeHKhvQgqwiE56n8btjKTj8To6cTqEpwMaYTVk=; b=
	h+QGEdCwvC7lEoZ3A2I3WIseOLxbBHDLOKS3GpTkF1xBA3LRVZ8nM0Hxbb1eSTBr
	xMcMFelsE9X0THRuEtKmLS/mlDfa+N8u4fRoopfuGAreuYh8gnUJKrJRFIuMZT2v
	rKGVmbwUhXojsWgYzFCaMtpYnWgITALqJ0qHIbZw/Ol8I/RTYsL7SyO71tkEJ/nl
	WJWUr+OXiUfeBYzNHI94iyHIg3gqnFTYpHmv22wlYlmwgXCrK+ZfNeRAQUsaiUUg
	p0U7eoLoXE9+w3xgCwWuvb8OFMif9C3f3ii0sMQ1g9ci4ohcElxfDZlCph1+Buw+
	e6yKp45lMwnpibRBzo36VQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796291252; x=
	1796294852; bh=yowCuLeHKhvQgqwiE56n8btjKTj8To6cTqEpwMaYTVk=; b=Z
	qN/MYgIIKLtiDX7OLzB31+6WDHHdizavasUwyjXvsTSqosHBPirOOXLjIyX+DmI1
	p4GZzmf8yGk7hcgJA/bKsAp8cirCYPo1rXEf14kRwregHvla1NipndPNBLGACOQj
	b1YWXGM4r4JX9BIMdCPsJ5WkeuEy19/jZKKmcY74nY8wA8DL6+yeCdXaA75rUzi5
	f8sJ9Y7Sc9BbKKGI/JH6tvRT2yELm/M94PoLFc4sDXa251L4YCO5fSE7Fot4Nuf6
	cr4ctZQ+7z7ZcDKERbPOyV95F8NqbINliU8V6ElSia+2rR53uxq3O8C1FfbTSAC9
	f3lGlWtR4znc/CCShscsA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796291252; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:bO+TtwkPWK8txEugtsKvXQtqzXylcpeCc5HlGU7xBfSy7FJ
	jlC15wQ3Vewj4xhQSftwh/2ocB1/DeWc8Bt35AYmdyfz+8mPYB9DDi3n7ictmUN8
	NMI+stPnFysFkirvkcmEJ4YvTTsPq8/sXlX0i/sTgJR69h4ALmY7vJb0kSAsEVSv
	Re3fYnUelFB7z0Y+7B1z+HThsaAjwZ3WFoDx8QR2bt5AtTLFiigdTe3KTFvV/PCl
	ukgxv2i9yaWQRLuaLN/lB24c7JDQy8Fw0E8BgkzgkzPS4Pg4YuFmAwqRz54tDFCO
	Deuvh3nllmT8t7HgbchHQ5BA/wCnCPaADNI4jRg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:T4CpNuJj16qL59LimORexm0bDkPx8iupu2W+zakGTDE=:L1MNbqy3Bsx5TLdvPzR4Ed3aEgtNZ8lruYBBYHlbMLQ=;
X-ME-Sender: <xms:sToRa5kuAAKG98J0oaSIWmQueUjw9EApkP_l6DMx1-lGBesES6mWmA>
    <xme:sToRa_ogjILkcUJj_lQjpRaEaj0WrJqcYbMBDbuxhO3NO16KJ7DGpb8tMD6i9hvn8
    ox_hBuOcAOW8HqUQEMYNRUlvqN7GBkpV6gIjXsuHIE_uaK6bNhSIIQ>
X-ME-Proxy-Cause: dmFkZTFTdyLdsSgqV63GL5G7AfT98vOU91RpiJpifrNxFhG14RwJyKpnAnBwLfsQI7rK0Z
    GMQtXeWgZ8g6nvBOXZS6+vIhDf3GX36OJIMGI5OffMZeIOu67Q6hnDK63VH2rhjowI9uIx
    RUjGRhLdczvQcWMtSWSYu20qO0Y3FNQ/IRy0XoV2PRSuW1Ng6k9yq2c/F0gQI/wNslOGty
    uHhYX4dle4k9edUxYzzvh4WIXGNhOJJWPTNf/GhQFPFJhEtaowx7ZHD/Y1XPoQCjdF+gvo
    0/vLq5Ur95UaaeJC1Op25lZKk/hkVkxNhev2qZ5RXzHZz0S+yHsrC0wEac352Z4YM2n1VR
    36w5mRc2PN8Y3Ziy6vNHU7NcsNv4Qy2Fsc3HtfHhutXwQboLuf49lrw82sXWZfJQUA2v+4
    8EXM3k9t3IbbImTVH7yvhn8YLxSM5x42lsZ4yqm2OpsPV0WEJZj0WCGK2r4sOuu7K2YQ/z
    Qx+gBysX29RGLod3U5teMunA3sGsU3t/E1/5rErTHD94KjyejmValv56xW5X2YVBygiSFL
    qlbHKVnmHm6kFbb1tZCoIe+o6Uq/9OBucMXoLPKLqgxgE76ts0887is0vuthiGZCwNauif
    w1qoIkoMgwjuMZkWkhjZH8q8WqnsedK66O9M9vI+4sVv7mBhcyyfaoaCY2iQ
X-ME-Proxy: <xmx:sjoRayRpz9Htg_7t-FRuTWRnvcVusXOOWxsnS0WEB3-S6QyMOYeqfQ>
    <xmx:sjoRa2CibjW3llz-ZDGnCsUViwOgptj5hRVaGUHXUArCYBG3-S6YDQ>
    <xmx:sjoRa5Kmyw0QoGUGZBZEsAGWnWZDF3sNRMIWbOEbMYzz9giUHKlQ7w>
    <xmx:sjoRaxDr2fjlhUgVyUB1mI6qFWTAy7UJKNPm5v-bICnBA29YK-yhyQ>
    <xmx:tDoRa56fP6EVdRg1zOnUD2gkkqES81PlgHNZAq0xZUG52U327Vm5YWS5>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 7137BF800A1; Thu,  3 Dec 2026 04:47:29 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AhqaN7-KgxZg
Date: Thu, 03 Dec 2026 10:47:08 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Biju Das" <biju.das.au@gmail.com>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, "Biju Das" <biju.das.jz@bp.renesas.com>,
 "Magnus Damm" <magnus.damm@gmail.com>,
 "Wolfram Sang" <wsa+renesas@sang-engineering.com>,
 "Rob Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>
Message-Id: <fa572704-69ab-4cf0-9234-fb2e622cf46f@app.fastmail.com>
In-Reply-To: <20261124-sdhi_rzg3l-v3-2-67cdc83b7e48@bp.renesas.com>
References: <20261124-sdhi_rzg3l-v3-0-67cdc83b7e48@bp.renesas.com>
 <20261124-sdhi_rzg3l-v3-2-67cdc83b7e48@bp.renesas.com>
Subject: Re: [PATCH v3 2/3] arm64: dts: renesas: rzg3l-smarc-som: Enable SD/eMMC on
 SDHI0
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Tue, Nov 24, 2026, at 17:57, Biju Das wrote:
> From: Biju Das <biju.das.jz@bp.renesas.com>
>
> Add support for enabling SD card or eMMC on SDHI0 on the RZ/G3L SMARC
> SoM. The selection between SD and eMMC is controlled by the
> SW_SD0_DEV_SEL macro in the board DTS, which must match the position
> of switch SYS.1 on the SoM. By default, eMMC is enabled.
>
> Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
> Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
> ---
> v3
> - Added generic node name vqmmc-sd0-pvdd for GPIO regulator
> - Retained the tag as the change is trivial.

Thanks, will queue in renesas-devel for v7.5.

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
