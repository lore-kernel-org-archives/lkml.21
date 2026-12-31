Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798692442;
	b=UEFfskkYVD6rap0JvgxI0/SmKgzfEVixTrf+l1ro4gqFL1JFv9VQK2HMB8rf8nRdRgK2
	 Lmq6MlthAkU1VhKGOkg9u2TVXOkejlkTUtXGvCFNWVOPrjDI72kjd0sIrESqPVL4Dc/h0
	 sKyDuAtopWqsiPMXsX7JOIcu/Wa7xmi6D+AqXuA1K8GHpGlVzz85mbLIBuxyZ5+SWJpjA
	 QXKbsGNfSaTmU7aJ9a5anJ2c3WpxzFa5WPaDCRD5xWMQLkPWdItTwyTlDIymNVfgQWrEe
	 UsJB9Uq+owntk21dxER2WtW4O84y1QVbc7/ieh3VgUKSAj/sE8h/sx7IydDLZJS720A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798692442;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=e0Y0ouk/cLZgZ0f4T5Zv/a0siP1QjNXhK+rWVn4U91k=;
	b=l8CtxRT29BdMdQcZTsusqeDm2RyVkJq6jevCHhteqURjlSGLWJkun/AKnFH9F9aqrixP
	 kn/RWgS/tHwotP+7Pekp/PGc/69XoY3Imi+llPAVv2WkFowxCTT/QyVIXlqIO4ro39Gae
	 iBvPMu6+IB/NsCPC41cCC9NcacLMWgV5HpSdKK17KWkQB5gE38ri9Pri5LTFwiYOGqBnv
	 tJvGEtjQYPZzih2u2f4hTlc4cUpXwfODQdPsE8ig5IztVeSnoo1IcWsRn7NtyReJsTGhU
	 J7Wvuw4UIgiZMIZb1eOqxl6n4U8j7NDQ0lXpe96TA7u4f9DtFNkE6cs82qY9JHb4jTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=fXkboaXE;
	arc=none smtp.remote-ip=109.224.244.28
Received: from mail-24428.protonmail.ch (mail-24428.protonmail.ch [109.224.244.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 473DA606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 04:47:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 473DA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=fXkboaXE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798692439; x=1798951639;
	bh=e0Y0ouk/cLZgZ0f4T5Zv/a0siP1QjNXhK+rWVn4U91k=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=fXkboaXE13vhBtHFaH5oz1dpGOdOIpHTO2mOpaWn5yHGXQeRwBKgIkDxxMnr8B8Wj
	 hEcTyrp9geWc+wzxPPK4RcslHsNlU+ilDhDqlxm8NMekIuxsv51Q6PVJ87Ms5/rBgr
	 On5BVCpeiBCHMHmezMyN554s9+1/J1y5rDBkg3MKczH3LZzk2Ru+JAWe32liaMGhUK
	 Bu2J9zp76niEfEDYYjp3gDsY/0XpRupT3cWWayQtvdhI205KLq20K15rd+FtsT6xab
	 PGmB97jWUurQJ3deZMZn5696iZvyvdyyk1aahqmaIgqKZX2135NqM4IOP+tfKds3er
	 ClVj1RWIWvN9w==
Date: Thu, 31 Dec 2026 04:47:16 +0000
To: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
From: Turritopsis Dohrnii Teo En Ming <teo.en.ming@protonmail.com>
Cc: "ceo@teo-en-ming-corp.com" <ceo@teo-en-ming-corp.com>
Subject: New "BunkerBuster" Linux Kernel Flaw Lets Attackers Reach Services Blocked by IPv6 Firewall Rules
Message-ID: <xGpz-PpAYSQW74yb5EAPQwwUBiRnzDS6n__oPDaMUJiq6PkBdIOg8fGd4wff40rhh-r_0aB0i-6aqr9WwLaDhIPJXMMFBtfTx37_jh_qEAQ=@protonmail.com>
Feedback-ID: 39510961:user:proton
X-Pm-Message-ID: bb2d5e2615959a9fa664259e89757c44e821f624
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

Subject: New "BunkerBuster" Linux Kernel Flaw Lets Attackers Reach Services=
 Blocked by IPv6 Firewall Rules

Good day from Singapore,

Here is an article which I would like to share.

Article: New "BunkerBuster" Linux Kernel Flaw Lets Attackers Reach Services=
 Blocked by IPv6 Firewall Rules
Link: https://thehackernews.com/2026/12/new-bunkerbuster-linux-kernel-flaw-=
lets.html?m=3D1
Date of article: 29 Dec 2026

Thank you.

Regards,

Mr. Turritopsis Dohrnii Teo En Ming
Targeted Individuals Singapore
Government-Induced Schizophrenia, Government-Induced Health and Medical Pro=
blems (aka Slow Kill), and Government-Induced Extreme Poverty for the Past =
20 Years (Government Persecution)
Why is the Government SOOO ADAMANT, INSISTENT AND PERSISTENT about maintain=
ing Absolute and Total CONTROL over all of my Android (Linux) phones for th=
e past 20 years???
31st December 2026 Thursday 12.44 pm Singapore Time





