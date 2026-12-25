Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798242355;
	b=5LLnHPWwGa5RlyBaxzZfsLhHIoWcdyvLgxmtMtIMR2ykwMppmiYmCxhAkDh74aTl1oPr
	 M0O2cO8o61tXCXWgzxCXvXAnaJ2RcZ+X2UDBb5tER1XcmlznXqNCjra/4/sHL6ZOwL8J9
	 qGNZ6sXqPBTH5bKG06lvjUTi/xfw2v0Mj0iP76EPvpOTMSOh/wMT1iD0CP8ibjwcM4BGs
	 elNaqEE29SMFlNXl87xtgYfX6detjc2NnZP8NSknL1B3SttEuguN1CQrIWiv1j7Xhe601
	 maeOMQirT8z6V6mFmjFriTiW0QxREL0UJe4CdRJaRWXsCOfReCbHigjsvbBgtTkLKig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798242355;
	h=DMARC-Filter:DKIM-Signature:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:From:
	 To:Cc:X-Mailer:References:In-Reply-To:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=Qn/tJH4cYc/nFPCPxHEuJiH2D9Rx79a2nDNZaTBtr1Y=;
	b=W4REJcUvWHytflXIOV4gocYS8t2VJNum348+C/sx2NPAuABJZ79WOs1F0gHkUinHeNgY
	 PsOwzqlrAXr0OfiORukTIJKW8UtVhZqOGuM/GlBXfAhACg0yf41Il11oWZH0os0IJrcEc
	 SUO04yEiJeMwfTDpbPpQyqC5/jAeIP/mfNrExFhYxX5DS0tcuQV7v7eA2zYJtp7xAGVGW
	 75uk2qecjc2BT00ktFeV76Sacc62qyAxOvCOxsH0U5MsHo6C9aqlmHgKIFB/lkYjrK5RC
	 s7COVhcJKHjYinjxmc4eYfnBB50vggjt8l7EBz4zIuqXe9jzxFJLs5msMkWH6dq6Fiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schn.dev;
	spf=pass smtp.mailfrom=em1293540.schn.dev;
	dkim=pass header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=Zpga2Fg8;
	arc=none smtp.remote-ip=158.120.83.102
Received: from a4i870.smtp2go.com (a4i870.smtp2go.com [158.120.83.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DA1A606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 23:45:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DA1A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=schn.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1293540.schn.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=Zpga2Fg8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=schn.dev;
 i=@schn.dev; q=dns/txt; s=s1293540; t=1798242352; h=from : subject :
 to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=Qn/tJH4cYc/nFPCPxHEuJiH2D9Rx79a2nDNZaTBtr1Y=;
 b=Zpga2Fg8o/H/IlcR2RfHJE6gQsI9KpZd1TJqRmVzwA10rNomy5hPRek1Q2ZFESpJuOeYV
 KB6ZBrZcDNFkGiMxr5RVUXkk+EKzmcmr+68MHm1LlPW03iqdf8+6rWbQmMB+m8yDhW8FrBo
 qAjscDqJfmFXxl70i/dq6+ulmtsffKR2R1NLrFFkcdLG4T+WPHV29otQ7I2IkoYCdBklEgK
 jaP2FOQjapjlcYRMS4MFM5AZDUHRXhX2aK/oZIahYcE35Qd7zpc+k1oq7wsLMleuYYRvkaR
 dkhpm3OZ0MSP9TNJiHTGqXBjUBG1LPgbl/7p4eghhtk9gQEqKsi1kVfa0QSA==
Received: from [10.47.251.38] (helo=localhost)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128:X25519)
	(Exim 4.100.3)
	(envelope-from <sofia@schn.dev>)
	id 1xhEyq-AIkwcC8iMPd-oFJA;
	Fri, 25 Dec 2026 23:45:49 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 25 Dec 2026 20:45:46 -0300
Message-Id: <DNU7PLN13G21.3HNNDVCN9TEGN@schn.dev>
Subject: Re: [PATCH] MAINTAINERS: Add myself as reviewer of the hid-hp
 driver
From: "Sofia Schneider" <sofia@schn.dev>
To: "Brian Mak" <brian@bmak.me>, "Jiri Kosina" <jikos@kernel.org>, "Benjamin
 Tissoires" <bentiss@kernel.org>
Cc: <linux-input@vger.kernel.org>, <linux-kernel@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <20261225225748.264704-1-brian@bmak.me>
In-Reply-To: <20261225225748.264704-1-brian@bmak.me>
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 1293540m:1293540aeMqBQq:1293540sLDzAfLNYS
X-smtpcorp-track: xrlXqCyicwRJ.gDbTVw79u7QH.obPUnw5Ke1p

Acked-by: Sofia Schneider <sofia@schn.dev>
