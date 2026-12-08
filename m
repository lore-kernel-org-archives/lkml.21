Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749906;
	b=5YNJcdOddtTCZIXAXbqVff1SdKExmbkDvSD6rehRkJW8+iG+Q4Ziei1JToPJ8C4kTeR2
	 FoBZ+5h19H4Nb5sTep9MmFs4iBMALT1OYJc+1OMqH/xJ3HgWeZ0bldvKw2HaNOwdejfB9
	 Qa2dR8jyXnvMr+GXOkSBZ6xmLDDCaC27F6WEh8dfGcQBfhDVOvzPHonRmyCs139QTzoZA
	 TfiAde7oETfdbHGLHq/TtftvjhuibhABV8h0U9//DtvFZdX6g/H8q78zSgaPnJKWFpMQD
	 wJhe6Ttu+7w6Jq4YKCd2vDQdt0jq/1C4PiS5l6XmLwOCXGDsCh1Ek5Uh2HeDyk1hyYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749906;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=FqV3UiUSwHkifxloUcuN51FDJ/dvTf7TFo/EH6oH9wk=;
	b=ApW39dBbWzf9b8u1NeSCSJk1+7JLa70OXZpsAQzPA2Sm5z2mOF5L9EumxEE05Rt7sOdJ
	 +Y1YkDVwu4Aiv7zkaj4AZyCoOO+VbSDNCVvwIELjtt/djinC7mQmItaOskILuWdBS+70g
	 IPJzRd/beGNU8D0k03YZBHV9AYKYa7QqvE9TXMwWMGKwE5Az/f2XHQKBmVY2vTnu8VXR8
	 DvzXzD4kEXZXHcvhpJjbngDbS6l649ph5DFGX8S8Be8DeKxBGVfvwxDn1OHNoRZ+WjsP2
	 ix6xDrl4O1WdR6NA0OURRZ1AJVZ/dTIt6fqFiv7tBW7yRABJ0OktyJMeWa6APq8TvHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.ch;
	spf=pass smtp.mailfrom=protonmail.ch;
	dkim=pass header.d=protonmail.ch header.i=@protonmail.ch header.a=rsa-sha256 header.s=protonmail3 header.b=TRIaPBN3;
	arc=none smtp.remote-ip=185.70.43.25
Received: from mail-4325.protonmail.ch (mail-4325.protonmail.ch [185.70.43.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D651D606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 17:11:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D651D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.ch header.i=@protonmail.ch header.a=rsa-sha256 header.s=protonmail3 header.b=TRIaPBN3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.ch;
	s=protonmail3; t=1796749903; x=1797009103;
	bh=FqV3UiUSwHkifxloUcuN51FDJ/dvTf7TFo/EH6oH9wk=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=TRIaPBN3gBdfZDGh7XY7p5lXbic9b6bcdph9ZqFvWWM0KSuCTQZl33pYJQqLYITQA
	 oLy60hH6vc7gi0I3J8n4FHSSBjnG0X6LLQEbMVmwnDjFAql/GO2KSG1oG54QBq76o1
	 n2IdIe0wVo1uv87QuickD3ha+gCZ/maHlTqIYSdV/+o3Ex7+8rPjP6AHGhoh4Pa7Nk
	 oJ+V+gTuF9EwqZbUU8VbovOMATf42x/Y/q8BZluALyHs5BKnnRVP+/xQUddAH+hPvj
	 K08gFSaWu62aYzugxSzGn5/++Ar0s4yNMrAGEwG9OfhcvhEE/pCH7aczO8qaqMnL3I
	 58BBcusg14j6w==
Date: Tue, 08 Dec 2026 17:11:40 +0000
To: Daniel Bozeman <daniel@orb.net>
From: Vant0m <vantom@protonmail.ch>
Cc: Jonas Karlman <jonas@kwiboo.se>, Shawn Lin <shawn.lin@rock-chips.com>, "finley.xiao@rock-chips.com" <finley.xiao@rock-chips.com>, Ulf Hansson <ulfh@kernel.org>, Heiko Stuebner <heiko@sntech.de>, =?utf-8?Q?Alexis_Lothor=C3=A9?= <alexis.lothore@bootlin.com>, "linux-pm@vger.kernel.org" <linux-pm@vger.kernel.org>, "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>, "linux-rockchip@lists.infradead.org" <linux-rockchip@lists.infradead.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 1/2] pmdomain/rockchip: skip QoS operations for idle-only domains
Message-ID: <G8-TLDaldDaTO-Pj_cGftoKbL9bUhh-e__rNgwAlmWy84F9ns8v3MogyunVsnY5_wiv1O-9SuMzX8dUjJbZM6fuvhrNhClKBcxgygxM0w9o=@protonmail.ch>
Feedback-ID: 92171:user:proton
X-Pm-Message-ID: be967720b4b01458d08ebd791b142424e77222b3
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Daniel, all,

On Tue, 28 Apr 2026 01:32:17 +0000, Daniel Bozeman wrote:
> I can confirm the EPROBE_DEFER teardown crash is still
> reproducible on your next-20260403-rk3528 branch (7.0-rc6)
> with your conditional NO_STAY_ON fix applied. If you'd like
> me to test a different approach or gather additional debug
> output, just let me know.

Since v7.2-rc1, the mainline NanoPi Zero2 device tree enables the USB
2.0 host with the GPIO4_B5 regulator as its PHY supply (ff660109f4,
"arm64: dts: rockchip: Enable USB 2.0 ports on NanoPi Zero2"), the
setup this series is for. v7.3.7 with the upstream DT dies at boot on
my Zero2, also with clk_ignore_unused and pd_ignore_unused:

  Internal error: synchronous external abort: 0000000096000010 [#1] SMP
  Workqueue: pm genpd_power_off_work_fn
  pc : regmap_mmio_read32le+0xc/0xa4
   rockchip_pmu_set_idle_request+0xac/0x194
   rockchip_pd_power+0x140/0x5ec
   rockchip_pd_power_off+0x1c/0x64
   _genpd_power_off+0x98/0x154

Alexis Lothor=C3=A9 (Cc'ed) reported the same fault on v7.3.5 in November:
https://lore.kernel.org/linux-rockchip/DN1SU0VCVFX6.IMNIIA3I6N4E@bootlin.co=
m/

I carry the equivalent of your two patches, rebased on v7.3.7. Two
Zero2 boards have booted reliably with them since, and a USB stick on
the Type-A port is detected. On one board I also tried Jonas's
conditional GENPD_FLAG_NO_STAY_ON instead of patch 1, still with
patch 2: it reached userspace as well, in four boots. In both cases
PD_GPU, skipped by patch 2, is never registered afterwards and the GPU
driver fails to probe: harmless on this board, which has no display
output, but maybe not on others.

I don't know which of patch 1 and Jonas's change is the better fix;
that is for you to judge. I mostly wanted to say that a Zero2 with
the mainline DT now needs one of them, and that both work here. If a
new version comes, I'll gladly test it on both boards: after the last
few weeks, they are used to it.

For both patches, as rebased on v7.3.7:
Tested-by: Sylvain LE FLOCH <vantom@protonmail.ch>

Thanks,
Sylvain
