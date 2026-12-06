Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796522322;
	b=yaQahbGLfAFc0zMAyMP0zj++jL5PEBjYKRV8vUvfpp+rVpG/P2YZxuco4JEon9cGWJCz
	 ZIxyIfX/t5ZoL+CT6UzKwWfhR2Cn4sOJ55HMbSsHN2wAdZ0OasjKNOINt2GHUHZOHtekz
	 YEhEc7M33i0RPx7Qz5Uqakrb/vvmDZpyguuzD/TeYCCqRAh24GyZNKagB0xQ1Az3fDCpj
	 hvXxkgdhlG5gRMEhWGVqm4E4s35SSDjHwA4oqdr9CgJcNTZKYRV4WzbWex4wAc/RY41AV
	 k/BUpdyHfGPQvlu+Zu0crTYCCnCJK23t4v/QSqBUmpwSCCeidWqEOCm305WXT+4Zopw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796522322;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=fTWR0BWWasBwLTBjZcWAnVAkOsqRZ5WGPnJxiMTmBHA=;
	b=UraLTNci+GF2uIuaPM49usSMVR0pq8gOMHQmdjOXf4tMBq5bJRf49rI3Ex3gbkrkpbkK
	 MTQu4TZrZw/12hElv3cf1k5rAouQaVMSMu77FucKwImpB9Q6gLVDrbaNmGxLCIh4fjdf2
	 ElKVKz8wgaJrPnAUR6EZInl4VEaDy0h+mZyt84XtJQBmbeDqDuznXJh6HKzEgypODVaoK
	 3qpyhDkBBW9oeHHDBu+L4sv6YDHkix3ptZxub5QTDgnwPPPUgBLseb/JH5cbAIUAnuohN
	 bm1oqbd+ioGuL0qVyMkojDTgDU/L+6QpOv/VhGxT0IjlLojiLwtJZS/HWTVqJLNErvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sakamocchi.jp;
	spf=pass smtp.mailfrom=sakamocchi.jp;
	dkim=pass header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=MRKCF1Iz;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=z0CAbHgY;
	arc=none smtp.remote-ip=103.168.172.158
Received: from fhigh-a7-smtp.messagingengine.com (fhigh-a7-smtp.messagingengine.com [103.168.172.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C2AD606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 01:58:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C2AD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=MRKCF1Iz;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=z0CAbHgY
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 1BC6D14000B1
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 20:58:41 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Sat, 05 Dec 2026 20:58:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sakamocchi.jp;
	 h=cc:cc:content-type:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm1; t=1796522321; x=1796608721; bh=fTWR0BWWasBwLTBjZcWAn
	VAkOsqRZ5WGPnJxiMTmBHA=; b=MRKCF1IzGNb/rF8xdhIp9KjFwbPO/HCZGyh8r
	lf+Mf0aZF3YWOAt+X9FdAOpSaV/QvNdfSd2nw8Rlw1qN13TjO/h/Mli1q7s83Zqt
	EBdzVs4eEwTgWFPCdQpGfXCCCCYXsOUqN3EyL/kWTlw5Gfgkx727+i84C4970HjZ
	OUWTGS4/NELH96cLP1eTNjMDkrU87ugE8z1S+B65JDjUo3Lyt2XUUKug8ofB+9wW
	pxYzjz/vC1moj5vPQwXDr0a9Qomw1EzH471gKsxiDiV7/VoxoIjRuZ+uYqUXGi2h
	pgTcoAOfZBjuLxHDHIT0FFCaOyqtUmEsvx1lx2GjyaEAmuWFw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:message-id
	:mime-version:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796522321; x=
	1796608721; bh=fTWR0BWWasBwLTBjZcWAnVAkOsqRZ5WGPnJxiMTmBHA=; b=z
	0CAbHgYn0ZCOcFdUSuVTZ18VZjZj0N4+XWUDWGxZ7hJTuv9dpfPIJDnDx0MjmdOR
	8rbqRPSUuYaevsfDgoGvoOrlwhwQqm3jCh2O3SKESaNUltbfFCYC6dB4u4jBHMAD
	mYHItUBdfRjeSPw2dBsqXmR43ocf5Fua42UBFLj9+KI2NW7a2pJk9jZQ304PtMUN
	0me6cgYCWKFaCeK/2e6a0vEhjb4jYSHPvhCUS3379V4NgVBt1LwdCxVPJ8dRELRL
	HdBDTzuZMKRaSNUoUGNVaeRI0f2kfY1PSxiBnOVyB2PB2D7XjLYVXG1aZ/zZJG4V
	VpwwFCiDm+4XPiC4por1A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=sakamocchi.jp a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796522321; d=sakamocchi.jp;
	mf=PG8tdGFrYXNoaUBzYWthbW9jY2hpLmpwPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:gJQfw8Tp/SPYO03SxLUEz7fQjKqmG648i36ohk86bAL6ZMK
	7Yzdj4q3dIMmt2d8MfC4773g1nwi3G6mxuoU6CxD+5cfPb3TgVay/bs57NSPrU8B
	zUByr8u7HoafwmyyeoZoz00EVKowFBRylEnFT3xD2rGJrKa6jzFNcVjQ4P4AIiF+
	hXGFHjwHw5nll5LU2vv4aNdUp40ooNMZ5GwO7WCopL2mlqEGvkWU/3ilQ7CuC5S+
	tYWShC9cphXfAtgTPvV0fL4Zduj3RqsjEaSgJSswkuRXFKN0LpEQGgCPPCiqRbSq
	aJdXaAsiLYv5F6Wq12Rayd/BEiSc6ngZa3StcxA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	mail-followup-to,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:6uOOwx0hbCfHfRO5TshXJEgQhQVEMOcz4WpFZMbqc5s=:STu/CoxNiZfA865UAPkT8IuO3+YCKBwhQwqZvhu3Qz8=;
X-ME-Sender: <xms:UMEUawA93_VUzxPcpGL0AKeDVzJzRI1_BKNU2LBmcFIiSlovqQV_Jg>
    <xme:UMEUa71oyGBrmMiDa-9GX-5CTuoGsk72TXLTDBjeh0x7lphM8J_JL-gr6HL3SWxt9
    BJup3WE0gUeQyXn8COmEc8jvEQ8imHeMACQ8HkYp3-FeR7gqq58q7s>
X-ME-Received: <xmr:UMEUa601IB5QVbXYbS_Dn4jX-18P1m0RM6KC0ba4t3A4N_gGIaalmspoUxFcK1rSr01JOAWpaSRz6YUg86jDnFABfswq3hE>
X-ME-Proxy-Cause: dmFkZTGO85m2Wvch/a1utlRS14hIGj+52TXlACrZKKFFWOULa21AaP898RyLy1KTK+MWh3
    cGCkoe2NxxDRszpDEskjQ301ocP3v56PVQd7O1wUZ24lSSeM0P3WQkNoVG0/WUuYTsI3mp
    Bs1h+MdXE3gAKD5Qzuv74R6MtFoUq9lX1ejnUDZxUSmrTkDRTco4qquBTXbmPcVbiFBf/q
    fh1wUX9bAerKJrwBI4GIi312sdmbLtjvDchz8jf9Fh1zZlk48Bt08E3EgE1op2AGwGNI+W
    4y1IaxigZHlAZlHBYgYYZKLlTAcxUELxpfoXLtS08SzvuYX+Ryu3m7o2xAIkjqn+emOriL
    19/KxkOg6s64kVdUd/YT5lAdQ+Zx/JLneymBsyZ/K4PQ1ERFXUyrgKhHwPQsQ2pHn33rO8
    re2nnYGBSFtvv6vl6b+2IxRgpT3rneD7kU1jx7yQzq0q4O/j15TecbcA9WHB8Aqnki7SAo
    LM/Bh7b91OEmhrHWi4E1Qy24muy2EYcmswAzQjWZKTJ8hf51ZDKP5mUGEEGNRMrRIu2jEO
    tJegpmekhrgVHezj0PNWmrXtjhysl4ltiryBT4dpqkJ/n+36a/d/cmMfCv/DSq3irbqA9m
    L5nMHuf3Y4MC8apmjAk5hC5bdR2pptozoFUM9z/ix+GR6PF6Ae3HmCYNqGag
X-ME-Proxy: <xmx:UMEUa4BnnNSZwnptElm7mCPc2tvcWJDiUV4FsneGS3CQh7d2sIrEmA>
    <xmx:UMEUax6InYOOqMifaZWpGsPhkw2UW5lKWZ6Zlvo6EAguJNucN7upjQ>
    <xmx:UMEUaxLt0xBg43hIC1toJhqZ_HJs9GZqzmReEn8jGnE2W2T6eS-1aQ>
    <xmx:UMEUa6v4FaWKH51AbSpW0QI1BRvuY300kTV1mR_YJn7uBVfd4fIK4g>
    <xmx:UcEUa4NFFiHH_DZW8_u3ZM1CFNlPWmKdwwvFVJOpD2ekYrd2jJqSnx63>
Feedback-ID: ie8e14432:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 5 Dec 2026 20:58:39 -0500 (EST)
Date: Sun, 6 Dec 2026 10:58:37 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
To: torvalds@linux-foundation.org
Cc: linux-kernel@vger.kernel.org, linux1394-devel@lists.sourceforge.net,
	zihengw03@163.com, kaloz@kernel.org, sprystaiko@gmail.com
Subject: [GIT PULL] firewire fixes for v7.4-rc6
Message-ID: <20261206015837.GA122439@sakamocchi.jp>
Mail-Followup-To: torvalds@linux-foundation.org,
	linux-kernel@vger.kernel.org, linux1394-devel@lists.sourceforge.net,
	zihengw03@163.com, kaloz@kernel.org, sprystaiko@gmail.com
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi Linus,

Please consider pulling the following changes for firewire subsystem:

The following changes since commit fe6ff8d5d675c01793b9f051d16055dd4aa75244:

  Linux 7.4-rc5 (2026-11-29 14:20:14 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394.git tags/firewire-fixes-7.4-rc6

for you to fetch changes up to dc6e8c0b700a8ffc7b1fd5731c8fe8e6727ebc0e:

  firewire: core: fix use-after-free in build_tree() error path (2026-12-05 16:09:00 +0900)

----------------------------------------------------------------
firewire fixes for v7.4-rc6

- Retry page batch allocation on failure
A single call to alloc_pages_bulk() can fall under a specific
configuration with CONFIG_SMP=n. Retry the page batch allocation in a loop
to mitigate such failure.
- Fix some error paths

----------------------------------------------------------------
Imre Kaloz (2):
      firewire: core: retry page batch allocation in fw_iso_buffer_alloc()
      firewire: ohci: retry page batch allocation in ar_context_init()

Takashi Sakamoto (1):
      firewire: core: fix use-after-free in build_tree() error path

Ziheng Wei (1):
      firewire: core: defer old_rom assignment until kmemdup() succeeds

 drivers/firewire/core-device.c   |  2 +-
 drivers/firewire/core-iso.c      | 13 +++++++++++--
 drivers/firewire/core-topology.c |  2 +-
 drivers/firewire/ohci.c          | 10 +++++++++-
 4 files changed, 22 insertions(+), 5 deletions(-)


Regards

Takashi Sakamoto
