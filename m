Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796402786;
	b=MG4QScm7bMw0c7WHxeBvCtZ5IxC7+z9GgTmYXhSx8L2FFqigsZeDie/2eEVOM1b+dM/o
	 e7zx5ocI7W9mZdACvcPO8lWRcVJFDFbON1Lba0fFTRob4STanck7C2C6oO9iSZEFSdojb
	 oQcTBWUd2fO3PzptB9wWplKo892TZAskrIKpDy3+LZo9Of63SC+f1iEhqx2mnYrzph8a+
	 RFM7J1Ud7wNg2VXo57iQ2wi8GAao0Y3D/u8WkL+HhL4H9xBNNmNVYeIdSCu5gconFPwpI
	 SzI7gqjY6c2VwTUDJdnGM2DDUWA/pT0jt1UTyZCvfgkTYqZPCWEUD98hq0gL2EtzB1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402786;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=YmoQmswqTZARNc6mWusSabw2PYstdBiB1OQNGmQIqLY=;
	b=GuTezvTil5tzIvn0or2pKe/r7Shz6XXLMDrahgsDB7FTWHaxpkhhyl3iWrreZ+ytsjzh
	 ItA4NdPxUNOtSnWW0l3RofsnyIlw8AKZR6IqweVewpOX9IZBz9x8hp1nMZYFUvOMbYMgN
	 VLhdzXFv8szb7TN9pkGrfbS8N1pwp3gguPwKY8hTeuBpCmlb+X+0LoIoTfNWP0LBRH7YN
	 nvpbvMgUAApzjV3Ar4tU016fygkgI50/781MMoxYYt83PytJcmhmoWtxL9J4WepmoBqk8
	 4Z9ks/ummUONDuNs+Q4rz9tZV6e6myya+dnETj6E9H5KSTXoKEBDYsQnAIYpdmCPKbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=glCcfvbg;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=3XhaqISA;
	arc=none smtp.remote-ip=202.12.124.151
Received: from fout-b8-smtp.messagingengine.com (fout-b8-smtp.messagingengine.com [202.12.124.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D08A7606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 16:46:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D08A7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=glCcfvbg;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=3XhaqISA
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.stl.internal (Postfix) with ESMTP id 1D3051D00137
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:46:25 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Fri, 04 Dec 2026 11:46:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796402774;
	 x=1796489174; bh=YmoQmswqTZARNc6mWusSabw2PYstdBiB1OQNGmQIqLY=; b=
	glCcfvbgWK9pkZpfQGZmd8qBm0K0WiGtwlYnvsnI2ruTCZdONJI+9WECepJGviEh
	XpBW26B6pYqMxqw+U1sSz1acOPM90+EaJ0IT49RCLNLg71eroW4dfRacpjXVI4dj
	EFesARel025yvmMVsLxOZUIufPEtp9zzHAn18l9ns4QoXs7BacCCji3ixJa48SEY
	qpRT5OuA/wYn96N37NwEZ9Lugp2HgpGsrlqDVfAW2L/WWqT7WRdX1zd/VmZ60KsU
	M2XUXEdP3ycgmZ6B2/kVYekTe7ZSScXv5stqHDa/gHjG4Nz3KiIpDSW7DstIV5LU
	Q00WYRKEgVjS55hRMINSbQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796402774; x=
	1796489174; bh=YmoQmswqTZARNc6mWusSabw2PYstdBiB1OQNGmQIqLY=; b=3
	XhaqISAhhOa5+Zbe0/pQujm+DuBacuwsfies3HmjKeGg2gydgjAizppBNUcS77SN
	MwvRhVV7GvnuhJMpMcGMh3/cvFNh5ZDfI9HSDuy4nNEj21g/J3AcEGkfzXAXUThJ
	uWAltdMCysPzlgIwuuQL1O740qs963ruQ1MbjKD53zGfsc7OLh6chZdzeXpKARaR
	vwMxYywotswpAX6Oj2IeqNBzTpkdkoRQ4of6AfbFX/4ii013mNqrJQ7cIOKeXwu0
	ZSWgPJLJkOSpZlOP7vVnYG/7HXuacbQePOf2vzEbi+HefvD/MKTdZSHVkTIFsasV
	my3AVg8BnGjZgGnNU6q/A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796402774; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:dPMIGE8tYMrBOBoLzDvtEp9z/dlHbYAmnb/4KKn0miOfcOS
	uPOKWUU5VEY2mm+uYg5SycHJKDLsPkvsUbxk7EOf3yms8MSgH9vanuOk4Ns43QEE
	QGxef1EKV4pUW9oY40TfCQD0hf+u7Y3nmGr0yycylpduC+iwzw4vP7b35hz3h8q5
	vk5SLzNzW4bAZ7rquKW1Rh5ho42UpjAyRhhJQzAENcSn0I82Y996C0o6MeNl1ZHU
	p+xJVuQLU+oR6ryj0LA9Au/hXWkWMirvAfotYJuQSGGESlCXq77CaZK6m5w1tD+a
	pzW6Wv/EhDM0OlbxZ2HerZkvbfpflAwUmo8S6Ig==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:IqxMVMmlGCbhyK5fjvZM3AhXTKQHnbctSuUbdUwr9R0=:MIYNDC4l80rJS75nM9d/UB/3nh7kly8ql95mNmn3oao=;
X-ME-Sender: <xms:UO4Sa01IF3IQYWYR3l8sYiymLPeQ8Ca1RZBhIMUmAdwGdNgZ9qCZAg>
    <xme:UO4Sa57Kacc1SKA6W825nNyX35Tw1mWO0TO3UuQaQaLk1z-8RZZL-uwUhD2th7U-b
    -6zqSVdCxiNGSD9Cr-UJMgCTdYdPoCBEoHgRkSXzdWfuGeOOSPMQOc7>
X-ME-Proxy-Cause: dmFkZTGqJZ8H/l4w2xjGoub6aQlcGTkhj/cxi0KriJlJBGkRY58DtMbl1giFlhRS14EeJZ
    vD0VTUIiYM5At7JltHjzCwO+vqdN/VGRV+qDnhEuMuJ9O7drQYCDk/kDMdybe058n1XTb6
    VXn/yThkeLNKNiyzdmIquKQC1oaz+0bZUHP9XgCONloS4+MrACWzVe2o23SGp09mhNwmQl
    Qfu1c68Q+CPx/o+KgozHL1UzaNW6+ySdwj8wafI+N+hdeHhB4o3WlhTyHmbhK6U6fZ7CRo
    +hPiqQoGID9O10kzS7RzvU06dKu4NdbatNFrJB4WOkWCuaiuOBqxLuxsiduiFbqiWxZ2ou
    cUbKDfEAJ9xirIrcWEDTJWmjNNer3rOfVlXug8RgLZV58LJ7O/erIZIk9fwshy0qTxomZx
    7uWHZ1pHQ3DyoZk9UXc2v2wAOXRXLazj6LIC3glUbO4O981YbdTMdwLRgfX5FyDIYTDlm5
    Cu5OBkk9lutKuqf1ifvfz5tveQw1/JRWDjZgTet5c8oVRfgUPKjGZ7O7LjTQRtciUUtZtf
    wCYbjNureFwWt76keGV/O6fqpZwRL2709qqrLd6rFrxet2gLV8Da//N3EumombndgYbOhL
    fabAvU9Hi3/wGVJidMkvk30lOCHQROt9JXFz24TBsolRl3J2YqyRFvE6ACiw
X-ME-Proxy: <xmx:Uu4Sa4YJOrsjNTuYXjzUAQfCByyy98gDqVuixnDh1CSjXLfYa8oOaw>
    <xmx:Uu4Sa8IN9XTEAT_NuZbsfvZO00N8OulhNQ_FabcNPQpKFmzo8Z0chQ>
    <xmx:Uu4SaxpHKizqWJQJofKMeVg73SCA9-lVHBcndhR1CwDlJ2X94dB8Kg>
    <xmx:Uu4Sa1A59EMEbq5A3LCK4RODnmsqF14rwMuShyieNgZIpl8lMTWmjQ>
    <xmx:Vu4Sa-gdHsdsSJUGE_U0VipJK-AYcq_a_jHLl2p3oZa9pUe1ygOVyQnN>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 1362932A0099; Fri,  4 Dec 2026 11:46:08 -0500 (EST)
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
X-ThreadId: ASOO244DLyLR
Date: Fri, 04 Dec 2026 17:45:47 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Harry Bit" <idleassetsd@gmail.com>
Cc: "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Will Deacon" <will@kernel.org>,
 "Mark Rutland" <mark.rutland@arm.com>,
 "Catalin Marinas" <catalin.marinas@arm.com>,
 "Alexandre Belloni" <alexandre.belloni@bootlin.com>,
 "Linus Walleij" <linusw@kernel.org>, "Drew Fustini" <fustini@kernel.org>,
 "Lorenzo Pieralisi" <lpieralisi@kernel.org>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org,
 soc@lists.linux.dev, linux-kernel@vger.kernel.org,
 "Tao Tang" <tangtao1634@phytium.com.cn>
Message-Id: <ad074052-c482-4dab-9fa8-fcbec73de1a5@app.fastmail.com>
In-Reply-To: <20261204155938.29156-1-idleassetsd@gmail.com>
References: <20261204005905.29740-1-idleassetsd@gmail.com>
 <0791f7d3-67d7-4146-8f05-b70a7ece1a7f@app.fastmail.com>
 <20261204155938.29156-1-idleassetsd@gmail.com>
Subject: Re: [PATCH v3 0/9] arm64: phytium: add minimal PE2204 SoC and Phytium Pi V2.1
 support
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Fri, Dec 4, 2026, at 16:59, Harry Bit wrote:
>
> On Fri, 04 Dec 2026 14:09:29 +0100, Arnd Bergmann wrote:
>> Can you tell us a bit about yourself, what your interest in this
>> platform is and what you plan to do for the remaining device drivers?
>
> I am an independent developer working on hardware tools, embedded Linux,
> and application software. My GitHub account is:
> https://github.com/LHX369963
>
> My email address was previously kept private on GitHub (and some older
> repositories were committed under a different address), which is why my
> name and email did not show up in web searches. My public repositories
> include STM32 firmware and PCB design (custom-psu-firmware), Linux
> USBTMC lab instrument CLIs (such as sds824-cli), PCB review tooling, and
> application software (BIT101-dev/BIT101-iOS).
>
> I am expanding into upstream Linux kernel development. I started working
> with the Phytium Pi V2.1 (PE2204) for a performance-oriented embedded
> development competition, forward-ported the vendor BSP to mainline Linux
> (v7.4-rc5), and test directly on my own V2.1 board with serial console
> and cold power-cycle boots. I also recently had my first upstream kernel
> fix applied to broonie/sound.git for-7.5 (commit e09a197917f5, "ASoC:
> es8316: fix MCLK_DIV clearing and 20dB mic boost routing").

Ok, thanks for the background! I'm mainly checking since this does
have legal consequences if you use a 'Signed-off-by' on a significant
contribution but end up being untraceable in case there are legal
concerns about your work later. While we can take patches from
developers with established pseudonyms, the DCO doesn't work if
use an untraceable alias.

> I intend to keep maintaining this platform long-term and submit the
> remaining device support incrementally by subsystem:
> 1. Minimal bootable SoC and board support (this v3 series)
> 2. Core platform infrastructure (pinctrl, GPIO, reset, I2C/MIO)
> 3. Storage and connectivity (MMC/SDIO, Ethernet/MACB, USB)
> 4. Audio, display, and multimedia drivers once cleaned up to upstream
>    standards

Good, I agree that this is the right order to do these in.

>> Are you coordinating this with the maintainers of the
>> https://gitee.com/phytium_embedded/phytium-linux-kernel tree?
>
> Not yet. This has been an independent community effort based on their
> public GPL-2.0 tree (linux-6.6 branch). I would be glad to reach out to
> the Phytium kernel maintainers and CC them on future series if that
> helps coordinate upstreaming.

Yes, that is probably a good idea. I see that they have been contributing
to the kernel in various places, but those patches seem to be mainly
for the server chips and I don't know what their plans are for embedded.

     Arnd
