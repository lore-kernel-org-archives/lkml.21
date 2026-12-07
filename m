Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676591;
	b=5N2SiZrOgRqGpFJlslhEsdjr3IDzhSwXZujzauWUqtufHtfJXcLFF7EC3vrJkBJLW+x6
	 gLjsGv0RdKosoDKXMtXhTX78WJ76DS6hCdDWpnxANZPuVOdpQfswrfUonRm+eV6D/jTRf
	 eFZJpDb0NdfJ43+7l9E9B0KgSg/HCDCayHZ4Brh5jYLitsk/2GSpKB1jsaUMEQ0KoKP9S
	 Z7cR/n3LitqfZiifz7TbhM0+tCtNat/Pp2FbxbtRstb8jr+ZXU2Yys7N2i1ZVyZIt/4+m
	 2QV5/VII00cZghYwOeMKRVGHIIZXSsb4sfafiWTi33rtYvzbCOKpnrKrn5aQeNOVFww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676591;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=m8WJXl/BrijZtLda6TsvG9tJ91U2/+kCPHaS3XJAz5Y=;
	b=RUcu+ZuuY7mqAkuAbxahklIcbDABofQ4ZuMyiAMJlSIgDPmnX45HhXgjFjIscmdBjlyk
	 vIKnrclaakRk7NCWinZS2yl1JMDUisUgvhUEEw61L6SfW2HJOx1PIBdTMxPEYG8OIojG5
	 ZPfnNa/jRKTzcOcjJqoW/kV/0U34q8HiaoF7QlY8ujBUMQEya4hVvt1kYMZH6fJtnXlOf
	 9RuEfCqM0h81cXVm0/3fogBX7HdPnkwFyRrVAaX3+K+DzCmIV1+2jzvvftoDsHlsHkPfM
	 SQyzFA7GbPqHXN445NGmv+EmupAaokgk3SiQYM1hXiQEqfjOatnkx3H+pTM540bjtUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=hhk9HCd7;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=KC+zKfhy;
	arc=none smtp.remote-ip=125.209.209.19
Received: from cvsmtppost103.wmail.worksmobile.com (cvsmtppost103.wmail.worksmobile.com [125.209.209.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6FEC606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:49:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6FEC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=hhk9HCd7;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=KC+zKfhy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796676589;
	bh=cJ8AvjEM7hitcRTqeBELnvxeJ1KVlCeTeOoBg/h4kTk=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=hhk9HCd7GJIj6+pi2d5rGW446bg6JPsYu8c8EWUQcfa9U0dUUp0MqJZxOjONKS9WU
	 vwIv/ipGoUzOOd6CMHtCu9MiXTBRXtYufN1/tyKV+u7e29Njr4sYkfY7/K5P+8on28
	 SBfRdWCPhDDZ2wpDjHzNrH4+HpdNqm4vUQIm1IoGx/GLKghNSRkxbVl5GOAWxqr43+
	 5Cdu9UqUJaEyiD5GGPurDrAAzvmvsI/IcVyn2rwX/JE8K6YaJIW0m32oLbBSMvc514
	 zBYaSPmARFHEY8iwoRA6tKMUnVJPtjdqbStYy1W+pZzWgZBJfFmIwKLVQwnbds1bbj
	 wZ+9x1QohOUHg==
Received: from kr1-hmac-real-8 ([10.174.201.129])
  by cvsmtppost103.wmail.worksmobile.com with ESMTP id 0SlsEQYUT6+5ntWyyMd1OQ
  for <linux-kernel@vger.kernel.org>;
  Mon, 07 Dec 2026 20:49:49 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796676589; bh=cJ8AvjEM7hitcRTqeBELnvxeJ1KVlCeTeOoBg/h4kTk=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=KC+zKfhyJpvC6yP/04W63gEgEqm5C5allwzk6WyKU6X8q0dD0GKCb+yGQ0vC/o3wa
	 abcv2nQ3dW4f/U8LI/gPLJn3mEUkQ16LKkC6BiVTf1d5k9DHoCUZKNzEO5lS3M9A71
	 cwZUkvEEtFOR8g2E1Ir1iI9zLQudGyOCAG+lMJT74eXpK5jQ2POGAbrQyxme/zNVBW
	 CBUcb0FO9c7aiOlBPmU5CeA7v5ZTcQKabUPY3gDDnmr9452yhG4zJ01pVlvC2SxJVF
	 d9l7wiFgwMGs49+QXJUBrR8jkTWLot6BelbeSJNqOBQDjI3nz0JIE3r5vzbN+MJ7UZ
	 Iav4gP3mrSo1A==
X-Session-ID: hhqAMb7ZSmuKXdcluTcnSw
X-Works-Send-Opt: wXYXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAiYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: IdbdFoMlFqJZ+Hm/aAud+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id hhqAMb7ZSmuKXdcluTcnSw
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Mon, 07 Dec 2026 20:49:48 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Jan Kara <jack@suse.cz>
Cc: linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] udf: fix extent insertion error handling
Date: Tue,  8 Dec 2026 05:49:46 +0900
Message-ID: <179667007695.285824.9843629107973857081@skku.edu>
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

Split the inode_getblk() rollback from extent insertion, then simplify the
insertion so it reserves one slot before changing the existing extent list.

Changes in v2:
- Split the inode_getblk() error handling into a separate patch.
- Free a newly allocated block on every extent update error.
- Reserve space by appending the last extent, then walk from the insertion
  point and shift each extent once.

v1: https://lore.kernel.org/all/179614474316.1073625.8098996749392452258@skku.edu/

This issue was found by an LLM-guided test generator used in our research prototype.

Kyuwon Cho (2):
  udf: free allocated block on extent update failure
  udf: reserve an extent slot before insertion

 fs/udf/inode.c | 51 +++++++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 44 insertions(+), 7 deletions(-)

-- 
2.43.0

