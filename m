Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796435394;
	b=TczDSJ3Cu0bWhVyg9IycNBVDMGf7MjNgtsHWKML66QJhGW6b8lTupMa54GuZU+6Pg2cT
	 QO7n78HtQmPxCM3eiv6K7U/NJzWv7IUfucTOnm7M7II7wNPJLaG8oUYxn7zfpkAq4gzSo
	 kjU+Mjn8PEgCfpdJwrzeYfrxsk9qVG+XSN9wuXOVKFtYA1AEdcn/ne7T+HnwysDseKdzS
	 U4QD+7+iLIZWVKM0zXYSluPKoSMvA0fXqXxXhYYGBM4+T85Z11vEkqWJ2sbFlb0jqFJXz
	 BCauprR0Bf6KD/CmUNmrri3AoWgP1bRGUiSNsSJYI/+j/RnukhKGGIFNeU0/dvaT0xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796435394;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:Date:
	 X-Works-Smtp-Source:Received:From:To:Cc:Subject:In-Reply-To:
	 References:Message-ID:Content-Type:Content-Transfer-Encoding:
	 MIME-Version;
	bh=6w8uZdf56LRZny/YrXjK62ySjmFIT8XsBNRSJkP4RRY=;
	b=T6T+8lImtkgdzLQiZPgC3CeTNPa4CvVTxiahXv7UUe+HUEyX9zQD4k/umJ1GlGf0NYs2
	 VTJxP1z9pd3pdluBUriTcJEEfUSVBLqyHloqgKJ2NODbrUIuSn32y7EyYGr5t6vcqMbj4
	 L1+jy+bzMD2KRa+pVaykGFC6lvlTJUJWiYNZxEZX4vWPocplF0Twauw0C/2lHkmXVgLbA
	 dc8uhiupXEYShuuMEeW3K3kP6Bhsm4MERXom8aSBUedNzxi8P6wmZwRrU0yRZCTcrpTmW
	 6Zoj/E7K31fmYQg/ByFxnM9J1uLrCKnDIbO8jIQ3TXMC/EyI8S33FFkXKTkk/zfozKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=hg32mbmF;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=U2P0E8lL;
	arc=none smtp.remote-ip=125.209.209.39
Received: from cvsmtppost101.wmail.worksmobile.com (cvsmtppost101.wmail.worksmobile.com [125.209.209.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBBA4606A32C
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 01:49:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBBA4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=hg32mbmF;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=U2P0E8lL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796435392;
	bh=6w8uZdf56LRZny/YrXjK62ySjmFIT8XsBNRSJkP4RRY=;
	h=Date:From:To:Subject:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=hg32mbmFBXg5RMQDC6aLQJ4YEdbqc9Xw8r/rjFa3NFBxy20/PW9yx1kqPs0VXAkCI
	 iLRpjr8laWTqPBqBUdwyqPRXzAlRZPkwDGRXXLJN+91PhIS8tsC6aTTYIASl6BG/gD
	 WDjQ1DKYURkLjoV9Wlu6AvFn+JHWCcrAA28favbdXgUSZZ6zi5z5DJ2JDT5cElT0Da
	 LWkwqvNrMJ0/MHEPYzBtoeIfbfHej5nAzVPlCBbv3MBkusm6A80KA/e2B74XWLw8HL
	 gg7JkSXJ/bC3gyqnBo0v6Ny5TKPcwP8xwjlZxJvFm/6T4l+z9IqOLcAJeGt7gjmie8
	 u2QCXaeIkcaww==
Received: from kr1-hmac-real-2 ([10.174.201.129])
  by cvsmtppost101.wmail.worksmobile.com with ESMTP id hDzBC7jASDiH4hGA-j1bKw
  for <linux-kernel@vger.kernel.org>;
  Sat, 05 Dec 2026 01:49:52 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796435392; bh=6w8uZdf56LRZny/YrXjK62ySjmFIT8XsBNRSJkP4RRY=;
	h=Date:From:To:Subject:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=U2P0E8lL3QhK0Ezy13s8P56c4LUzUKaXO9nSSXyPkE5ReUmqAxsxXH621lqpPtLs1
	 fC/QCw5L3SowK+2ClZEXCo+wIeko8+gKQI9fYHpD+eJUX0H2oZBsW/Gm1ooEITd1V9
	 5j0Vwr4LJn9HGjG0MLAO7sz8meHeKAxdQK1DI5gQqwCWn2MMBQjfSSwQ5981pwZMzB
	 9EMWTkguax5lbolQPQtOXtRMeTsQSPbIvKfUN6WVb1aDzmuTtjyGwU5aUq3/IXRUjm
	 NufARg+rjaOlCoUKyAk49Egp5t68hAnoflktbSASQM5z/hYp+pVbJBi6ryPQKccRNg
	 egwRwiIJWebAg==
X-Session-ID: zcu-mgy4QX6yED0rr5lDmg
X-Works-Send-Opt: w/nXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAkYKxM/axKmKo2rFBwYjAg=
Date: Sat, 05 Dec 2026 10:49:51 +0900
X-Works-Smtp-Source: sdbmFAMlFqJZ+HmwaxvZ+6E=
Received: from [172.21.0.2] ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id zcu-mgy4QX6yED0rr5lDmg
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Sat, 05 Dec 2026 01:49:51 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Ryusuke Konishi <konishi.ryusuke@gmail.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>,
 Ryusuke Konishi <konishi.ryusuke@lab.ntt.co.jp>, linux-nilfs@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] nilfs2: validate segment summary sizes before recovery
In-Reply-To: <20261204.185520.402375389557099738.konishi.ryusuke@gmail.com>
References: <179621427629.2668950.8242567196312880856@skku.edu>
 <20261204.185520.402375389557099738.konishi.ryusuke@gmail.com>
Message-ID: <179643157802.1720721.3384841973123776085@skku.edu>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, Dec 04, 2026 at 06:55:20PM +0900, Ryusuke Konishi wrote:
> Since you are already updating this line, could you also fix the
> pre-existing typo in the kernel-doc comment ('NIFLS' -> 'NILFS')?
>
> could you insert the following comment right before the 'header_bytes'
> assignment?

I will fix the kernel-doc typo and add the suggested historical-format
comment immediately before the size validation in v2.
