Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.63.252.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950613;
	b=LuI+pa2Ec5aCpvWJqkbhPn81kMq0pYlfv0T5XGEfOdUqC6bay+5ExbR2jsiPqd9dBv0x
	 Qn3crRA5Cvah+NOrCP9LEYHbwpc2HrTcMM7ZLDdt1+98IJ4CdX6Yf1oR9xpN5x7td1428
	 oGYT9n/M0kVLd5W9ImI7WQ6QLdG9KHiQvVQj9H6rO1iPtWt1vQAbCxYDiV9ARcB7JtW9v
	 3MsND59pXRqXWOcz1o7pydenUfnoAM/jozghf40wKZ80YjpqT/LGM7b1c7l768Sdu2ciL
	 dEjfgG1Gm053A+8UGtRMNqXOGaXVUSSKJVXdkJ/FftM4PbdOjZM98Q8KcbC7rsi9yOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950613;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:To:From:Subject:Content-Type:Content-Transfer-Encoding;
	bh=h9fvA4BFYRuXsJ/GM1za1C/QkLM/JGTJTfoyjbw2SF4=;
	b=KIDbGKa2E6K/VcEWz63vGPO242ySHoNdmuN9Pls7jmZ9rcbQV6YswUYung8C2jY783YE
	 yTgcj7ZibgB/5CXRDu7sJOf1vcGcFXvWtn6xEiLcMD8rsUgVQ3ZFYuKFrLoPxb4kXvr52
	 Af3sXgSRFCpkSUKx+A8CLeEp0SEOQueQ2FsB4D6EZQeqY2eQWacPRVTt3/pm0vOo8y1CH
	 pd3nyUf9QBlRjZBaFWRW02D7030i8xuRrDejfx9+Wsc1gPDq5Z4n0Da/VaYhGry0QPCPP
	 xn3wRYfWD64QLQJclT7ZhS81aV8Rj2OThfCtgAxVcL1+2LccAa6FmW+0RTH0veb9Wig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bitvisir.nu;
	spf=pass smtp.mailfrom=bitvisir.nu;
	dkim=pass header.d=bitvisir.nu header.i=@bitvisir.nu header.a=rsa-sha256 header.s=ds202607 header.b=JHhX1VBK;
	arc=none smtp.remote-ip=194.63.252.55
Received: from smtp.domeneshop.no (smtp.domeneshop.no [194.63.252.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73A04606A6A9
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:43:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73A04606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bitvisir.nu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bitvisir.nu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bitvisir.nu header.i=@bitvisir.nu header.a=rsa-sha256 header.s=ds202607 header.b=JHhX1VBK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=bitvisir.nu
	; s=ds202607; h=Content-Transfer-Encoding:Content-Type:Subject:From:To:
	MIME-Version:Date:Message-ID:From:Sender:Reply-To:Subject:Date:Message-ID:To:
	Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=h9fvA4BFYRuXsJ/GM1za1C/QkLM/JGTJTfoyjbw2SF4=; b=JHhX1VBK4H4bLVFIuJMGgi5F9X
	60D5qWSgdziBnj+P8zljHwRsd7AAjgr9qUToOnrX7/Lyz6dJWbjTXqeWByHY9Ayll7L6e8qBiUX6f
	qpoN/hGW7DKPYM8Y4FS2reJntNi+BBkyTuY8w5hGVTKWDgbkmh6F8BT6WEKM6XWX3EGCKGbHkLLt8
	kFxL22RhIiBMTPnxm1Gzu8E4nniAkZhpxYPOXmSVGh1YGEsVT8mcU2HQ91jlh7DkXvCXKXcWvx2IH
	zZbw3uq/d3rKJ5rDGNbJbGqy4FZY+QQyAKE3zEe+cR1dDtwXZs/Unu3ke6EiGQVP7CVIvgn2KExU9
	Ftnt+Iyg==;
Received: from smtp
	by smtp.domeneshop.no with esmtpsa (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	id 1xg15I-00Cd7K-J0
	for linux-kernel@vger.kernel.org;
	Tue, 22 Dec 2026 15:43:24 +0100
Message-ID: <1ab8d2da-21aa-47c5-a001-007e729b0bd3@bitvisir.nu>
Date: Tue, 22 Dec 2026 15:43:32 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: linux-kernel@vger.kernel.org
From: =?UTF-8?Q?Ywe_C=C3=A6rlyn?= <yn@bitvisir.nu>
Subject: AVX2 / cache concludes my work with fair pay etc, for those
 interested.
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

AVX2 / cache concludes my work with fair pay etc, for those interested.

Greetings.
