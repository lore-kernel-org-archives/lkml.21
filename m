Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796216151;
	b=XN3n8W8WmGYbxFlSjJJwCKUkZYT6brXBKuUTJlCD26i2fQ5yaITMeIvA1pki5hM9tmu+
	 CyWdSdWe8/elkeXjj3481umm6E8Gt9utXkAYW03BooVlBQPw8scQ+W++YpGa6gfjaaqdj
	 SFz9jIOn0XXXtjTbg12yZmwYEcnL7d1EsMhLNQCSetIINoPHwXfG3BK7IBfv6EJLfTZV8
	 rbg6XaXfV1D0JXhRVs8W7UMwk7rkc0LMgdDKVR6IC9ggVD8LhPs3UHKBU8YhLeDyNQiiO
	 DYxjBCDAtJ8OqA6CVgPS/+Jq97NEAVYIN6BDDjiKILjqv+E6PsvNPBiJopT8Iavm9WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796216151;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=I2jA4TzyMV7NC2zojb1MjSfkEgs1LRbjWneU4vkZnfo=;
	b=DCyXLprwU0kJawSX/CQV1mAQn+jHuPMiVFiGi3QNexAPbQ6DIf65UMdxyczQPlQbYCuS
	 8/zMp7y10wuPJIDi9yM4Jo3zK2hwfD3SRZbeuLX4FtdnXU9yvE4EuAmYgajixGOl4zS3f
	 r0KtdP5ia/mTnW0YrgQyJNZk+8Ah1VO/dKqapuJjhI2cC1a/fVzDB9bKtmNnpzPfHQoAG
	 /gvKsFptTggp/h4pD0L90rdLEOK1bz6yxFdv1QByXFLZVUJ42jgyQ2nhjF62g3/V23rxn
	 SUqp34LOuBVyuKzHl3KotN6FdY+F/xu1OIGSdXkKerxuxGfHaJrmuaqRW/utlYh/4NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=A1lvbiMA;
	arc=none smtp.remote-ip=79.135.106.102
Received: from mail-106102.protonmail.ch (mail-106102.protonmail.ch [79.135.106.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10B8F606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 12:55:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10B8F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=A1lvbiMA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796216148; x=1796475348;
	bh=I2jA4TzyMV7NC2zojb1MjSfkEgs1LRbjWneU4vkZnfo=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=A1lvbiMA26R8vA/IbQDTWFkoGjsncjCluJdIy3OC3X6jnrg1Qmcxeb7TEKa9AvM+y
	 LfuOZNC5+ouzS04KWgvnFn8HYbgt/7CidEZv6bm7frgZL/QeeQBN5mAMn2OyizOjue
	 aFzxiHqz+t6l0x0gpYJg5hUAJWik+SR8F7d841ICVZmdU+QHuRYSUEShnuKowaLLKC
	 fsSjD39Hcy5OIfAjVLUO6Ql7UJF53OD1+wn69ZczMNNH4j+nqbLAY23RA8jYW+RVcB
	 FFZR+khTC/KC0Q9+Oyz4nisUYW4ixwX1kG/6BfcxycMZxvI+UOpT4YpiNFos+R34Cj
	 An5LgXSpzBfWA==
Date: Wed, 02 Dec 2026 12:55:44 +0000
To: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
From: Turritopsis Dohrnii Teo En Ming <teo.en.ming@protonmail.com>
Cc: "ceo@teo-en-ming-corp.com" <ceo@teo-en-ming-corp.com>
Subject: USB2Shell Linux Kernel Flaw Lets Malicious USB Devices Gain Root Access Without Login
Message-ID: <mQl36hl2hbIZ3cmkN9Tkr6oYF9fpv4RKO2y0qF6zmeKJWIXsojQ-KH1422h5Rsn97NLWABMiwH5YG4vOK9LyzNKAoEyTFIq4Axs6LahKyUg=@protonmail.com>
Feedback-ID: 39510961:user:proton
X-Pm-Message-ID: ae59731428648a0fd9174e365527434537ca8476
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

Subject: USB2Shell Linux Kernel Flaw Lets Malicious USB Devices Gain Root A=
ccess Without Login

Good day from Singapore,

Here is an article which I would like to share.

Article: USB2Shell Linux Kernel Flaw Lets Malicious USB Devices Gain Root A=
ccess Without Login
Link: https://thehackernews.com/2026/12/usb2shell-linux-kernel-flaw-lets.ht=
ml?m=3D1
Date of article: 1 Dec 2026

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
2 Dec 2026 Wednesday 8.51 pm Singapore Time





