Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043625;
	b=bDgwC/98qHWz4swiXHivhv0/VRr3Nzucpvra/GDrneIwTwtR1dKJ2aHGJHpKREhwSdpz
	 7qds1j6y9KSF3e3u29YLIigFksARcd+eziOsSw3+VmzDPDAFFLTQuk47HLoRyh7uZ3vdP
	 NF2umTLxujreA7CdjIHQJSBalRe7p6K+wigX2BKN0ygwtfR3bTubFdzbyzRdp9WBTFg/0
	 IcZdddpglPSO+G3etWbrbPzVPJXbKv7FO6aogL+5dC8jHSTdTXbd4kU4p++uVIR6Trqw6
	 7nGdmNx3KflhYYko4YREgT7dtt0lRzoZe86xY/eCy/vp3pid2xfk/zzI56L927FAtxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043625;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=X7OwJ9Dln5eZgqnEM/QUeRjbjqxnK2gs/hU95iMWpzk=;
	b=WtnbCxajId5Pn8Xebo8rkC3nTj1Z3khAr9CijM034Acllx5DOUrsFNA5molizDA5CQmF
	 Hdj/VZcPHEl2ek+NmA4Q1U2fIaX12lPMVtEuScOGD+lToh0pKL4OFGJxdgLLFQlBQjb0O
	 UGWqMvDkOmkMR5DF969h9ew6Ag8wP1dR8rHklQEHQ0uRs1BUDvTclJ9PPtvErEEfhFYhx
	 Vj5z3jQzABwXbjcUmhymTDCBUkczrfsWZQIoCKGETcY+ZTii00jLWh2eZqM3ka7/NeXXh
	 +OU48/ot5R55qCFbA3MxT+Mhl9FJ+m2fTdaP4wquTgSUejWahJmOvHMD29jGjrnlrmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=vZuorwTy;
	arc=none smtp.remote-ip=109.224.244.25
Received: from mail-24425.protonmail.ch (mail-24425.protonmail.ch [109.224.244.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD004606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:00:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD004606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=vZuorwTy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796043622; x=1796302822;
	bh=X7OwJ9Dln5eZgqnEM/QUeRjbjqxnK2gs/hU95iMWpzk=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=vZuorwTyXy2p2LD87NXXYtCGjhEbQiy8qCv5xB+o0gzlQ1EQbBj+7EyNrDHecp6Lc
	 3WYaXUFYp3VhtP5SSaOSzlWwVR9CPBMzQhm/HZt9/VPc/eD6L8QO1q/wj0xmlDsiqF
	 DCjOyKNG/GjXlsPdppRc8l0rBus0Sh0Awp1vc40bARcdJ9YzmECjBREg/Z+sHwe2aC
	 k/0/L2rtzP61jXygd42zX+DrxiOy08O5oKW0DEyKENU6vMG+fLrtFeJIhugt6Tv+/a
	 kIClLIGe6S4xDeHqUNDDe3R4nlrI2M+EMwcoziYI9goMBynAdtKzl8wnEZdMJpITN2
	 cwAMdyMEfYn5Q==
Date: Mon, 30 Nov 2026 13:00:18 +0000
To: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
From: Turritopsis Dohrnii Teo En Ming <teo.en.ming@protonmail.com>
Cc: "ceo@teo-en-ming-corp.com" <ceo@teo-en-ming-corp.com>
Subject: New NFS2ROOT Linux Kernel flaw can let attackers gain root privileges
Message-ID: <oKkgi6p8F4Gbj7hvHIrV27YWUj6AMySX1rpZkOPP6MR0mL4-xOb3I-2u1YnVbnhisDjK5R7597pApcBcqpELVlnZIvYWl5N483-vNB9y0jY=@protonmail.com>
Feedback-ID: 39510961:user:proton
X-Pm-Message-ID: 1b237e4373c8f3c2461cf693d3d56d4c7e7d2f77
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

Subject: New NFS2ROOT Linux Kernel flaw can let attackers gain root privile=
ges

Good day from Singapore,

Here is an article which I would like to share.

Article: New NFS2ROOT Linux Kernel flaw can let attackers gain root privile=
ges
Link: https://www.bleepingcomputer.com/news/security/new-nfs2root-linux-fla=
w-can-let-attackers-gain-root-privileges/
Date of article: 27 Nov 2026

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
30 Nov 2026 Monday 9.00 pm Singapore Time




