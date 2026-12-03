Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796256539;
	b=an9tMLO6VSQwDlCeg+TB2aVeCQCf5ygngKGY0R7TKyHPapDt/K4kwLerSQIGAf7LvGG6
	 MqvzAVbr8/UP/uZN4ruYfNwYL3BQ2fFNkpJMr2WRCo07wY2GQUrcVyHQrOrqDj44tpd3t
	 Qqve2FIkF9UKlaBhuCmhfGH0tqydYoJd6jRxXbar9IbwjinFtEzfXj0hFNpU2JkTJx5yF
	 OPaF8lOEYOO4+4d2opoS0n9d4HpDlOwVQVxjwZhytb7r8yoHsnnPPHKRdE2cyhuVDJA5s
	 AEvRpFwsdVPW8j6jPTSJGMEmI5JNEkyfZYBeZjasonUyuVuheI55SVgnh1PkZvC/uJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796256539;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:Reply-To:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MAEIWjHvlS/UA9DDyki9EqOmJpeMhbEJO38VatFIJOI=;
	b=BQ8F6P/uT/fQXlLskGErb2Oxv8fQxyz7oXrsiwpEs5hoBQEWjCiVH+bjWtUmyB3ls/gw
	 ED+LWK8QkZqULNl+5Ue+TYnvRghNFXkHxrQeo/3zfJky8Ughc5ymmjx3JCQ+jf+gteMl+
	 9EEchJ/kYY3ZP+/7SSQB2sjaN+HFQNQ08/MepmScv2GbA2xE5xCQ2qVYl6vqZNQIt8EFx
	 jKv/yPNF03dl4gRPCL155sYW6a/G/gZ13qlNoKcNerSM2df5NfdgshvMZKQdrucihoe2T
	 yeXkOtrirw/bZ1B5IAgMIDRX8kOmDB7TGTxj8DfGdscj2nyhj8/msFjcMbOKBOyah/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=tcedcVWz;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=Myos45e3;
	arc=none smtp.remote-ip=202.12.124.150
Received: from fout-b7-smtp.messagingengine.com (fout-b7-smtp.messagingengine.com [202.12.124.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 086CC606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 00:08:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 086CC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=tcedcVWz;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=Myos45e3
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id 46CD81D001BE
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 19:08:58 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Wed, 02 Dec 2026 19:08:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:reply-to:subject
	:subject:to:to; s=fm3; t=1796256538; x=1796342938; bh=MAEIWjHvlS
	/UA9DDyki9EqOmJpeMhbEJO38VatFIJOI=; b=tcedcVWzxTxz4oW3YTl8hEyK4m
	+ZIcHAgdI/P1Sdk3OkZue5JpHIYN4tl0oOnVtA5QefZ2dDf/dJGl8fs+B444r8WF
	lt3dxQigL2ax64mEo+YYDcVx5FRo7AkVDRGwm0GKk1EKovGdFADNJljrdpGvhQHg
	8lYSmIvBEoRXfKRCuN2mOhWwdDOOShpMFlaKWN67h8O/NFPTdEEO4/lZFSG5vJtO
	iXi0ux4gV5mv49/9WH3DjGPJDXo6E/aaoEUPHNFpNIZIVn3G++KprLZru2nTxa+d
	MnNjd10mJltanvWbJbFP2b7rHYZeFvSlE7uDXEzJl291b/VDGgK52ZLgplhA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:date:date:feedback-id:feedback-id:from:from:in-reply-to
	:message-id:mime-version:reply-to:reply-to:subject:subject:to:to
	:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796256538; x=1796342938; bh=MAEIWjHvlS/UA9DDyki9EqOmJpeMhbEJO38
	VatFIJOI=; b=Myos45e3ZYqLrlYw2i3AGn/I2sb5AcBEp1jTEK+k2no75GfL9qG
	Ul0RkJFzy/TNuWOU7jzwnKSqtCGNCpMWOzO3wf9MN6+ueCwloyL8DomJ1J4D3pP5
	q/9503jBWA4JitMOIcE32uinyL2MfqaT4ijqd8Q/f7iBZyrqpW7SVrmoEOblSvSj
	aZoXF2+1c7I+NURCYW66ZcfEjPgvppUONsAoUhn+6xFuix4gM8THExa3ZfodUfz5
	7qTrubsWyqXJp6tKtEGYIKgwJiaH9HFKFH7Z8NTcfQkEj+2nssByG9SLBKt1WEAh
	eCf4kL+QScBlzPv93icFnNgpR/Ew8ouoipg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796256538; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:D9q/KLA4a41mhcIxc+nJwJMlfezzczD4jtJMoiIB+d6JmzT
	D0JFIBx+KJR39USGwYwIWKPQr4r6MZK6BbV9xV2rMOQZldzlQfosEOWt3n97viw5
	v/j6ZIMx1JNf63OxVR9xCcYJhIFaJgz1M121hhbRFDOsp1mGDxjoBYXn3KIMbjHW
	VVAt/UQCVuVWylWWk5ihprVLEsMF9aj2E4l6F6N1qgusygNIGoctwp3nrPBE9vUu
	Y9Imn7t4zapccUmegNh8MD7Y17xy+5tzm7lzokuWT9KQE5YfVhHgxtuPRiN8yWha
	z30w03nmPUkJPV7Pb04k45hZ19oIVXFJ1W6zb2A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=content-transfer-encoding,date,feedback-id,from,message-id,
	mime-version,reply-to,subject,to;
Message-Instance: m=1; h=sha256:PK4h2u2q8ogjeFOdxXtDLMJXpXwBe8Dny1PFPK5RHNc=:MAEIWjHvlS/UA9DDyki9EqOmJpeMhbEJO38VatFIJOI=;
X-ME-Sender: <xms:GrMQa9cwj0h7MZ2zOKvWy5_ggzyUe6y8L2EPhc4Eq4uD4qU4O2fDLw>
    <xme:GrMQayIKrakN55OxWJHTWmCeXmucfBD7ZWFdkdWYqeiEPCBMcXdzr9wYGDwEXWOIh
    ASKThjQQmcrwJchqvhE0WwKKGlfcAuXN2gwF2nfL33nJ5sOvkw>
X-ME-Received: <xmr:GrMQa8JHQgUfz731I1XkDCjm3Ic_XlbgrDnNMjHajJqkr_2yovi6Ih2LewSy1IDvDg>
X-ME-Proxy-Cause: dmFkZTFAiLHQQTiDlBHWmduIXdIPxzaRbieWhF6NqH4aYK39NJ7X2QM3/U+hDfuDP8R/JM
    Vk/k3i6gznzcEOJvYvIvaJxcV8ww0XHEUqyeETEzK5ypYiWA9E+DM1Bez10aR6VZ1FPz8m
    5OJdOTJF24j9/v04w4ZMhq+toUuNz0r7DLl0Oh+gZNxZvM/Q6EQ+xF/hR4fBnNIhb70AnW
    JumFH3HL1nT/vKlZyxqejbsurLusuEkdv4m1Khhw8qoqSLs123a5/3A95s2tf+/MCI1Yww
    gB4K9gP0UpcAorYppWES8xh9VOtQvhHZv8eZ9rdU5QNxHMN5/2u7p6CuprPYnDrGn1ilJp
    qfZTweYlUalCWOO46oVJKwJ9QPLxlkwpHxxOPnOdJCXh1j0YXYAQknzIxs4h9Mute7xqqm
    FzitjzXKS+9VxJUu7ij5NGP6WlzdjgJt6kvSholqvXQ2KmU//C63Bp/KGrxZ01IZVgf0kd
    CTJriXfUxGr3s+aHZ4NaykPrHacAqO5wfkBUf2D8Tfyt3CxqpI2gY09VkNWiibMhD4kwYr
    IF7mWLVdm4V41A7Dg02zxhm1k7x4Jq7jm8EU96R3jgu9U5VxDyj8lDTPH3h/ktOvzuV+H0
    7yz2bOJSYKwz/3kSWcDRqCN4IjmyCYettLkwSeX1tS9c44CbKiy3oRJN+mcA
X-ME-Proxy: <xmx:GrMQa8Fa_pSrH3KeHk4fgxu379yoXEZ58zUuhnlq_6SIdKjNxJlYAQ>
    <xmx:GrMQa5n_5p5Yi2TewhD_T4gBbSXT8q73HaafSXRuD4avCJ08FXiHwg>
    <xmx:GrMQaxI3tUKKSSpt3bm2WYQCiXf5wMbT5p8D0AG1BhehD7FjFPQPow>
    <xmx:GrMQayaoOabH-zAOa0FmppDlMEdeylbme_ir6F5pKCHQJKTW0p6-aw>
    <xmx:GrMQa3PcsrKSrJtsItMHaDs3yCcT6LBvGSiua-3JuaUgwQoc17f_rPa1>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 19:08:57 -0500 (EST)
From: NeilBrown <neilb@ownmail.net>
To: linux-kernel@vger.kernel.org
Subject: [PATCH 0/9 v3] vfs: improvements for atomic_open and vfs_lookup_open
Date: Thu,  3 Dec 2026 11:07:55 +1100
Message-ID: <20261203000848.2986775-1-neilb@ownmail.net>
X-Mailer: git-send-email 2.50.0.107.gf914562f5916.dirty
Reply-To: NeilBrown <neil@brown.name>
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

This is a preview to get sashiko review before posting to reviewers
(Or is there a better way to do that?)

 [PATCH 1/9] VFS: introduce d_is_negative_acquire()
 [PATCH 2/9] vfs: revise and expand documentation for atomic_open.
 [PATCH 3/9] vfs: only set op.mode when O_CREAT in vfs_lookup_open()
 [PATCH 4/9] vfs: don't call ->atomic_open with hashed negative in
 [PATCH 5/9] vfs: add some allowed open flags to vfs_lookup_open()
 [PATCH 6/9] vfs: O_NONBLOCK|O_CREAT open shouldn't wait for directory
 [PATCH 7/9] vfs: don't return -ENODEV from vfs_lookup_open()
 [PATCH 8/9] vfs: change vfs_lookup_open() to use do_open(), not
 [PATCH 9/9] vfs: add MAY_SERVE_FILE and FMODE_SERVE_FILE
