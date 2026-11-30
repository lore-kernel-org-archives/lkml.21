Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796030430;
	b=N0qEkz7UShuJIBND0V9X9C2iRh0qFC0V9wK52gTdtLjjXfGSATKJdBoHu0TFKwjVnd8y
	 Jfv8L7VtmTuPacpU0xkz0BusjwUfIGyxxfYI97g1jLqBfn8WoNUeFFP+dRvw/R93ZK4ZG
	 fCwABuy72YqrHB/TRmqg5ZLfxZlUR2f0JAUvLcuheq7bXHw6q1xaXRkAlixfVGzWGpxjP
	 xqsCEXw3eLVsbSX/PLnQMbcjZC96Ozjzbf6iYmXucMYx0vUE4hSGDS1Fusxg9PWi4vGgW
	 EJPkhhHlNjh9b6stEmCHtag7e++PM2QLuXt3eXIZ8raioz7WlAZob+6X5VThjZuEgqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030430;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=gcUxStM4FSsU64UdZKglWzXJBwo1udnhzNCXIY0hQXE=;
	b=BLUH5DkVp1RAaj5FJi7mi4LyCf/Gbhm6Cdq0JbckyM0sc7Jh2d3rlh4J/geCoUGLfY7T
	 vJlWOKDCHn+wgqMIUp7HdS5wilhqpasRoZKJMvbl3svAml+LklCocbxjeSkk03Jr3YuZj
	 Jf79Tq4oMi1Fz+brSwwcCsih/pHPKHtMg3XG100+XclcWdJMNRAppHpairX7OUKH1Uhqt
	 HiGcda0HfsuQTytBchRGHIezuNsjROf0gE9AfW81JfdAlw5biMkWcmt/jWecQ0j84r9c0
	 6UqOk2zzXvsAqnXTGyKugo69qnOQ3BjuFuHfgLvZjv2TH4q/Kx9SDxCdXimKSEfu1TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pm.me;
	spf=pass smtp.mailfrom=pm.me;
	dkim=pass header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=KWQz84iZ;
	arc=none smtp.remote-ip=185.70.43.22
Received: from mail-4322.protonmail.ch (mail-4322.protonmail.ch [185.70.43.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52E63606A32E
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:20:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52E63606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pm.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pm.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=KWQz84iZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pm.me;
	s=protonmail3; t=1796030427; x=1796289627;
	bh=gcUxStM4FSsU64UdZKglWzXJBwo1udnhzNCXIY0hQXE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=KWQz84iZNbnf/9yJxcfks3kInGwC0PyXd36B2U+oGxmW08TeRi8DqMK57H367XF22
	 KiQ9Hu4Akb9HGYd+qRRpz49Dsu99d2CVScclwlREhpqVgBnqEvTN6CZGgRbWArldfY
	 gPG++A9XCHxaua3PCz5pjSEQBzGJY9Jjskxp2HlSD0EGjyXvMPG1wP65AzoNrtSFTR
	 q6Hrt7Xc3fu69MbCmwkcvaNbQpW8/hzb1K52+lYarM1md2+bDsmmrhyPP0T5b4PmXq
	 DHs8tTDNEDBQG/dL8PZ+5qC3nyU+T4j7ssyNhGNhKWRO385kXm/ITggZ3BXk9J0Ns8
	 2IcauwEZTkb8g==
Date: Mon, 30 Nov 2026 09:20:23 +0000
To: Benjamin Mugnier <benjamin.mugnier@foss.st.com>, Sylvain Petinot <sylvain.petinot@foss.st.com>
From: Sergey Lebedev <lsa.uz@pm.me>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: i2c: vd55g1: Bound the number of st,leds entries
Message-ID: <20261130092017.92095-1-lsa.uz@pm.me>
In-Reply-To: <20261109180732.84703-1-lsa.uz@pm.me>
References: <20261109180732.84703-1-lsa.uz@pm.me>
Feedback-ID: 113843758:user:proton
X-Pm-Message-ID: a3155aa2466a0fb6ea02c0c1bb540b9d2a429052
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

Hi Benjamin, Sylvain,

A gentle ping on this one. It still applies to media-committers next
(fb8b2c10a588); vd55g1.c has not changed there since v7.4-rc1.

Sergey

