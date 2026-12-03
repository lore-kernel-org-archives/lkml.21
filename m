Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796280932;
	b=t5R1EaNTHLr883A7gO1GSS5LQfJcRYRWPiU9c5kRJJqqU61Few+TEp7LduC0+FBkHFiH
	 xT0PzcAHjx5m1vP/mSlVektLRR/nhbnlTfQXcuP7yExQEf9CAXsk7/9V7NZ3j9PM2VWGe
	 owyMmwAedK7sAtkr+y9Zb7Pf7iHIkqOz3iTT44WdP98vOQ0R6b+UCTv33J2b28popU1Rx
	 GcLZs/ykkxIgfUtCeoqDlAfbZPttRc2roQqZ0RY1J0f0R+x8Jv8jLk5c6slM9l7+axOEl
	 3uWB+WQAli5O947aGH2UN2SiRV6RfZdbz/cd0TgK8EH0MBaiGUSC2TsNiEW4gyx/N/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280932;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=rG0+r0M9KtGM3XcBZ5duoZ8s+kFzrglAvnJJGkgOGD8=;
	b=xT+SbfbGgoagra9UKwU2ioL3ZErRaD2XzdYQLxWbcGQ6LvLHFzDfx/0I9mLQT7N9Zro2
	 fZnCAmVEuymkQl8azmMq4zTMxld9jrbfsjZinl8Y8b0x9kD8N9H7tET+dOiOYl2z40cKF
	 6W9ipVkpwR/kOIuqWzU+DATI8hAdcHGfITrMxKAu0akmboOsTpMLNGjP8FhOTwtshUmw4
	 XP0oJwLr1gTL/WW8MXuHwyeq32zujmRAhLdbdT/M4xOqPrCveY7RgJ6tci67iBBAc23BJ
	 3kEaM5RTLNu5SQPV3gPDKDxb1s6glnMqtv/3o6TkBXskV5Y74YjVH6IvtRwOWz5Ufug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=odJ68Lhb;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=2rC4R1Bi;
	arc=none smtp.remote-ip=103.168.172.150
Received: from fout-a7-smtp.messagingengine.com (fout-a7-smtp.messagingengine.com [103.168.172.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88F8E606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 06:55:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88F8E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=odJ68Lhb;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=2rC4R1Bi
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.phl.internal (Postfix) with ESMTP id 6E25FEC0174
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 01:55:30 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Thu, 03 Dec 2026 01:55:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796280927;
	 x=1796367327; bh=rG0+r0M9KtGM3XcBZ5duoZ8s+kFzrglAvnJJGkgOGD8=; b=
	odJ68LhbUgWbVnPhA5GbI3CtECGTcIXYI9V1BfJXrmijKhrNurImQltd1T/89psI
	xaAx/MFZF/oiMgPTC7HBdBHmZBG61fvcY7A6KrDkIJFdjZKxyUzjfCpKMX8f8l2a
	4Y6pLKArat8tXXN+nN+48xpiDPJ5/6Pps9C1jLXdk+UbZTkuwixiRqRs4He/syiS
	RvvsEBo9Unca+86XOOPxsR4TGXmV8LQKQ2Qz0uslLfles+qSXJueSMPkV6L5OLy+
	mG/4ebYNkSJgA3lt+rmNP/yzXkOA5edDXJEra7aigHYEeSEYM3q87wI6m6bGRT86
	qo1ISMJvt+690OCUztUR8g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796280927; x=
	1796367327; bh=rG0+r0M9KtGM3XcBZ5duoZ8s+kFzrglAvnJJGkgOGD8=; b=2
	rC4R1BibxRu5bXJbPXP/wUPU6YcGlD9LjYvgJ2sey4rZF8NUKNgcPWvneUx/9Lv+
	jxBYPC6qiMNhHd+yI3Z44qHuKea0X5ec0/RfHOjrA4mww/YJE6M51SAb7eDlT8V7
	QRQ5argso00RtVEwUMoC1rH2551Pub+0CkgCWUzmKPh1Cl9mPhd9LrLzz/FQQZeJ
	m97EkUiN6rGP5E90AzTejXU9z+EAwjLgc5XhLZZ/c8Nkny4aVvCkA3XQj+nCzxGR
	67K4ZIZOLiVc81lsDgE7BTOmcg/IZrbW4wW+fSjQxRFbF4geu8DjkHYDeu/dBnP4
	lThyfWZnDpgPm7oheXHAQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796280927; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:YM9hZON8GcC02r2sYOc/JGZC4d9FvW1VA4AwLBKwFMXYmh1
	xGikcmLyehjwOx8Lzo1DWWZwO564K/9aTxF6NCQloNB2TXrxAXccixIAksTuxHnQ
	iD0Bdw+NKKG1PVzDv1SmCU5F51uqr6JehbLiPzikq6nWiNbNDSdGJfBK6C8uZzx7
	fsho/JCgodYJtCijg7XAia1o7RwhFysdPA8Xys+W+9eHrAsOIa6ANtGM89DmdgRd
	Tu57eSe7yVSOZnnnerAXNX+LsRLZVTu5U13cjoTKyKQd03r0Vmai5cpgdTuYWmCt
	iaVs1HnPCtxjNF5iwk3b/+KHPqmaTD4ZP2N2Sog==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:KuE4iuDVUIEg5y0wSrC3yJP7lhHLnLXcuCwoaRSoIC0=:xwYkFWEUJNLKdUVrxYR9K/QE3wFVUkIxqsQqB4F6+mo=;
X-ME-Sender: <xms:XRIRa-leX7anAk231gX3ciaZX3uFg_pv2Vpt--jbPgFPQ66i5C94CA>
    <xme:XRIRawqTO77Xk8GuC2LfXjXF8rT2kOspXNiZvHoKJ4ZS27GKxwNuAYLKlFvL3Mt4B
    FxK2kINE9AawYs4tgolFTLw0LnQNcO1xeLzcqsRAexI1fkOGX0Tmt4>
X-ME-Proxy-Cause: dmFkZTFnSF400pKhGuw5OoCESxypIhCsx47M/dU8XTKZ5xu4v0ReRNWTq5De7n/EYUo9KF
    txaSYNUjQ6TAC2Zogj600t/fd7ZRxGo4iBvK//QU08uAvFZcWNQO2eRRTEkZiN1OjuDzvo
    Qyn7Pk16qSyGdo+YlMrwwq0z54dR/+zSRFAXckRTC3Lk0AYcpq88uRVUKuQXYi0oGIYtmI
    zGMDmUvIBQZPoVp8LUFVVokCZult6NCD4pqS7ynvTzWNRRODJYp5tuQROsBvs2/38hmarL
    liamN2DxHfh4FjmxYP5Er7oUUbEEIrEWRr6gdObtyqw1YLs5VvsnVYJbO2ZU4RrGnh3qJ9
    HfulHA5eJSoieAQW1YMvbbDWgBYUJFekwKXWIYRMuhsxhVjYswKJk1hc5eZQLysKlqv1uH
    Ca6Gg4kXR9eEVB73Htx0heF6SqWKF661Rm5ZS5ux8Xb7aLlhfZf5rYN9PAViZVXCZ+LEfq
    NfqnVzh5uwI+ZPpjdykCVfVbcRt68/SsX6f9rsoWX3h7DkBPgQ3Zt5u8PU6MLZJ5oZu+D9
    ThOQWrKDIbR/E50vH2PbSdwTj7yQ3tQyTV0iapmSpPrbgwfzPKzZjGdHD1woTigJEQ/yXK
    m6BvYIE/S3tb70LEJKNemLmuALl2pyLmKDPmSltrhY0xD/kCr1SgcvgogAFw
X-ME-Proxy: <xmx:XhIRa0TQ0UYXop6utOT534ZzZlESuoAQqQDEhF9pUo7iF-BrsBunlA>
    <xmx:XhIRa7E0EIMeLMgHYcAeyi1o_Vnw3oRYzOlgLLpjwuzpoKOK_qGdUg>
    <xmx:XhIRa5FE39SwlMBbWRiFDavL8r8O-NZd5KNhiMnPRvBe5gUEBn9S4g>
    <xmx:XhIRa5SWhr37YN1vBQ1_RKyEzzbGFDQohCu09f_rqOR-tVmy1pP0qg>
    <xmx:XxIRawTPTNDyWK5pC7JINXu31MOBas-G7mxNaQB4tRh4itAaUmvY5LNv>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 210D332A0099; Thu,  3 Dec 2026 01:55:25 -0500 (EST)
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
X-ThreadId: Aq75c4mnC_RV
Date: Thu, 03 Dec 2026 07:55:04 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Jerrin Shaji George" <jerrin.shaji-george@broadcom.com>,
 "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>
Cc: "Cyprien Laplace" <cyprien.laplace@broadcom.com>,
 "Keerthana K" <keerthana.kalyanasundaram@broadcom.com>,
 "Broadcom internal kernel review list" <bcm-kernel-feedback-list@broadcom.com>,
 linux-kernel@vger.kernel.org
Message-Id: <cb36d040-e98b-4496-9843-6fc813ac76cf@app.fastmail.com>
In-Reply-To: <20261202213821.22333-3-jerrin.shaji-george@broadcom.com>
References: <20261202213821.22333-1-jerrin.shaji-george@broadcom.com>
 <20261202213821.22333-3-jerrin.shaji-george@broadcom.com>
Subject: Re: [PATCH v1 2/2] vmw_balloon: Add arm64 support
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Wed, Dec 2, 2026, at 22:38, Jerrin Shaji George wrote:
> This patch adds arm64 support for the VMware balloon driver. On
> arm64 the hypervisor handles the balloon's x86 I/O port protocol
> through HVC #0x86.
>
> The hypervisor assumes 4 KiB pages, so depend on ARM64_4K_PAGES, and
> keep big-endian excluded.

CPU_BIG_ENDIAN is no longer available on arm64, so no need for that.

Can you clarify the requirement for 4KiB pages? Is that not just
a bug in the hypervisor that will eventually get fixed?

> Return -ENODEV unless the guest is VMware. On arm64 that means the SMCCC
> conduit is HVC and the DMI system vendor is "VMware, Inc.", which
> VMware's arm64 firmware reports in SMBIOS.

This looks like a layering violation to me, I feel the device driver
should not directly look at top-level DMI data or the conduit, as both
could change in future versions of the hypervisor, or may be the same
for other hypervisors versions that don't have the same interface.

There is probably an ACPI device that you could probe for by
changing the module into a normal platform_driver.

> +	/* x1 carries the full target when 64-bit targets are negotiated. */
> +	asm volatile ("hvc %[magic]"
> +		: "+r" (x0), "+r" (x1), "+r" (w2), "+r" (w3), "+r" (x4)
> +		: "r" (w7), [magic] "i" (X86_IO_MAGIC)
> +		: "cc", "memory");
> +

Please change this to the regular smccc interfaces instead of
duplicating the low-level details.

     Arnd
