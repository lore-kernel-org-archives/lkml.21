Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796152674;
	b=SDx9yCtvMa5ZR7cIDguUwwi6KG8N4/96keFjhgcY5AxL0ETAHDM5B6Qv5Qq/4YO9sLFf
	 uOKatIMTitabetIre4WFDMOhQC8j7wAWAqi2U3pZM6m1UE+JsteSfsiYQ08DpERFd+5NW
	 WIg5BgqG11TGN2lBawzWhzfw9oFl9eCSlPxD9+wGG4cwoA9oTQtz77qQMuHJz2RLyJQfS
	 nTEOtwIqWEBAMBy1s77uAGFPmVk8UOAVhkDv3vcAtKHmFZNmtqvKn4ANXFyEEZ7pjvvTM
	 0Rjk4Bs/IidYydnEqTa3zMjhQZq7UvuMBnRdY/ARxC0h7HsbBWNfR2zHy1pHW8ILbiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152674;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Reply-To:From:To:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Feedback-ID:X-SES-Outgoing;
	bh=Py1L7hdrzxQR3cq4eqqDNMxJa8/En1jzWgZUz591GDI=;
	b=BGFB0HSZaYOJh+M0gmBGfHJlCkRTgFr0/5160N9XbkPj9pHyUd44DeSxlpNEEymZwUL8
	 3IgSg1rj4dySK3v5SHX5J1lv81epK4hcH1uQlta3jVBDcwFFDvS71SsNtSMM9JTcjFt+7
	 MlD83Au5teFHFWuwhq1pLONsnFX42OWlYnjbJi1FUzF2WcMjVdMFduGaiVjVF3P5ZMe3E
	 WTKtIAZG+uVoy/tIR48p3v8DVpg54XD50WiybCBXRWEA57dcJS1jwea5To1Z/bNRrUgtC
	 pQxrJ2hvIrDYeOb7SEEGR2mVYWA+4bMlrAZPtx3ATX9z0mnDqBhU/IN6afdFoh8hFUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ellebelle.com.au;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=ellebelle.com.au header.i=@ellebelle.com.au header.a=rsa-sha256 header.s=kt3co6kucy4gs3ltu5eavzfgscaknibp header.b="tw/a17lz";
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=TW9QQrku;
	arc=none smtp.remote-ip=54.240.8.81
Received: from a8-81.smtp-out.amazonses.com (a8-81.smtp-out.amazonses.com [54.240.8.81])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7C56606A322
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 19:17:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7C56606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ellebelle.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ellebelle.com.au header.i=@ellebelle.com.au header.a=rsa-sha256 header.s=kt3co6kucy4gs3ltu5eavzfgscaknibp header.b=tw/a17lz;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=TW9QQrku
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=kt3co6kucy4gs3ltu5eavzfgscaknibp; d=ellebelle.com.au;
	t=1796152673;
	h=Reply-To:From:To:Subject:Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Py1L7hdrzxQR3cq4eqqDNMxJa8/En1jzWgZUz591GDI=;
	b=tw/a17lzVyvag2DahKUa5lt9c4yd2+ybja2uwadDTKKBcE6tk21bt+S1L7VqUsRC
	z+Vbc7OCBR4x2fMvG98EhpFqanyVRkQof/OBZQWEP6932C2CWOJ+PZtjaPy2vT3sBIV
	vTffOqeFgHmWzZD9LOsSt1XZE56IeNlni0zI7FPN1cXsKThE7ued3p4f6FOegOVOuU7
	Ujjh+u9bLQab2ME4mb6GDYLI4uQAwT4O4rwiVSw3EVVKf0hScB/F0eQyk4iVYXcS0vQ
	eVpzn/2y/Vw0b1RMB57xZHET4Mq5C8XpnrmAPkk1UZvXRjD7JDTXYErdEr2teRNkmD9
	8L2vIWtdaA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796152673;
	h=Reply-To:From:To:Subject:Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:Feedback-ID;
	bh=Py1L7hdrzxQR3cq4eqqDNMxJa8/En1jzWgZUz591GDI=;
	b=TW9QQrkucgw+RLDPXVCyz+E2zbm2noz/AXk1+UvZsljeci4y9fH/ZW6Iw1KCtSjm
	J1iWXeuBXMJQKWH2hV32n8WGxwJS2chon44SRgDJcRmRiEbMjLJjcI+zGbVs/Pi8d0d
	weAZAzkmKoBVIL5aL/ZhlTjvFAPKtWypZQGsVZcg=
Reply-To: account@financelimited.co.uk
From: TW - Finance <linda@ellebelle.com.au>
To: linux-kernel@vger.kernel.org
Subject: Refund Update...
Date: Tue, 1 Dec 2026 19:17:52 +0000
Message-ID: <010001a2330ac2d6-fd85f94e-9054-4ef7-af04-fb6ae206b152-000000@email.amazonses.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
	charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Feedback-ID: ::1.us-east-1.irwIOCDiAcdB/X3yFhqxUMr+pKAOBuT5ojFT/KRr2Rk=:AmazonSES
X-SES-Outgoing: 2026.12.01-54.240.8.81

You are qualified for a refund of accumulated Trust Wallet gas fees. Contac=
t us for claims process. No claim or processing fees are required.
