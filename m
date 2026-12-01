Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796137509;
	b=JcujRfB0L9hdZEIdmMpW7vXxNwK9ftGST2815Kc88AldNk83ATKJQbeWqPrePoGFA1UM
	 QPm1dK1NxSqef88JfFxzAbWXAOUBKR3cbiVVtUxPDQwXAzRhYrLdbbcS2BSd3+NSIZZvL
	 fJLvI5dtc2CzWqPxZQM8AXwzw9L5hDFvO3gZIYnKICGD1vtFRArShrQSvDBpc307bk5eC
	 6oQXaS4EDe3h8KJ8Rx5Me4Jx+DBxAYX32/ht9LoSuRr9Lm1n5kQIn9nSUNfEGdabtpouM
	 EatUYzrA7ybMVtWJuuOUc0BOY7yoPZ8Dv3y25eiTLaj0ZmejslvG14Wv63kTLU1uyQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137509;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=jJpGhq7tMXjJQDbG7LmJe3RwGUl0kVnk7PGhYk4VtCc=;
	b=LzjzpqS1sfWHPf+7toRJ45TkkTAG6e3XrAV2rYpczM7HNNC9XXrI0ILJYyNqn/73Nc0A
	 0Du8CKm84gCopgvY8F9Re2PViDzVmr39RvbHmMDzJaizqm5FeA9aySdQ2KNSk97+PApKH
	 HNDFIo3fPc34+ll3KNy8gvWVCIa1+BtmcXaELpR3HmLylMe389OWoLyaHNX26oxZCgXto
	 DSYSLahvpWEI+8xggFIQE31uHqX8IXJfUs/lL3J4oPnSYZdZERX0FMiP+fn7D9d1O08Gn
	 75uLbXHgO80n1nLnIQAlyZ5lfZG2JLVMRlW/1EvvDQhA2vXprSjyf7IAKv+dHszlaLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b="tlIr//V5";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b="5aPgsR/1";
	arc=none smtp.remote-ip=103.168.172.148
Received: from fout-a5-smtp.messagingengine.com (fout-a5-smtp.messagingengine.com [103.168.172.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C9DA606A32C
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:05:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C9DA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b=tlIr//V5;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=5aPgsR/1
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.phl.internal (Postfix) with ESMTP id 7E755EC1324
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 10:05:08 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Tue, 01 Dec 2026 10:05:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1796137508; x=
	1796223908; bh=jJpGhq7tMXjJQDbG7LmJe3RwGUl0kVnk7PGhYk4VtCc=; b=t
	lIr//V5GwLMHj0ZQyRIKEfSLuhjmpbVv+BLF0TGUUE7r9iFuii6v5A7ctcyYf6TB
	Z9gksH5zTsW5cTzj4hGheTeTvqAc1vP6jV/P/0xYDwriOjPk+vbI86+y7XJT+ljZ
	I7efJXKHFwnjRrd0aRHyrW1CR2pAUXXd2CwP1zzWH+YCdI4mYIdsJlMNQz3CHCTi
	gtoFa8DHDKW3noypph2ID0gwyjC6RHSulgIUQ6jRP+y5qA8ERFQjTtnjhVVEDnkN
	xELO7BsAuH9slNQrSz8FXzrP4fI8I/c+CBtUvpkdwz5XywJzEQwK00MsE6mHgJXd
	Sz5a2FembZfAb9QKs5LJw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796137508; x=1796223908; bh=j
	JpGhq7tMXjJQDbG7LmJe3RwGUl0kVnk7PGhYk4VtCc=; b=5aPgsR/1zdrK9quH6
	dPLxJjZc5heuF5Rj1cGMuUW4HYtGEfBVKwI3XRdCRLzIKW230GLJzDrbYXu71xhD
	LGT67oUyeNtTgPBT+zeVmf6y9dLVEOlU3skbawmcYIuLJ/H+tuYHm35PM3ro9ja8
	uJxCv8riVGuX1GdhiKSQK+GZV2X1/c7iQXPtKPzQN+TrO7mdcGUeNH+hvgZloDtH
	G2ATcX8z3ipMU9Hd875hLtOnNk5EaxlIeDgUuDbyGrc59AmibD8YYfdtj84EwwP+
	6Aik4JQylkAzo+uMSV7WOHzfoIdio5CozSVDN/iqonjqu5KOBoUy2c7ZDdgVbO16
	pBauw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796137508; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:wS9E/mfCLY7vnzwWTL0aWHM/HPsVsBdKGqQW+7XJAmTdefM
	ZPZ4WupJ52jnxNq0I5VQnI7jHz47SJ+0ygBGWwk2Rl5vXEkKHD2/OG3kovGo7sQa
	fBl79CiU28Pc/OC0kcWt0xnYDM9tXYP6TYIu6Z7b0LMYGJ4BgMQ0363UPfiglO9D
	IGH60QVE0XxUC2xlgUACFNtK5zMJrqyQggjwgsNKJEuUviEseVjXyUvrI3djFr3o
	BP/dtdkzMfCy9/6a3nrTM6JbImxq2/apMpo32er2pRrma9U5VFF6+Pvft76vZKFY
	Uz7sFcSjS2/AUlnLnBlXYAm6y0Hxh0tury005+g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:K1TlgdcfROXE+gDctQhwW/afoI4syqdUoaRD4oHFPCQ=:jJpGhq7tMXjJQDbG7LmJe3RwGUl0kVnk7PGhYk4VtCc=;
X-ME-Sender: <xms:JOIOaw2R4-dtc_OgZN5A_b_odymOGTKth34AxMA0cgNgTWMxq63tew>
    <xme:JOIOa1GOG6Pui38kRRuvmtQ_PeRg2ij7_AIFos4REIQlYSmkU3P7qKAaNrJNqlRVo
    yTuHoLOuDruQBLF2lTi6UArxGXuL9XocCXk1a6XZIw1JCDMf0uhA_A>
X-ME-Received: <xmr:JOIOa_jsgs3ER-0oFGeSoSFD5uP5M5SkYpDxorv2Bv6wNpAdXRyq_ScRe_s6e5nq>
X-ME-Proxy-Cause: dmFkZTEoFPUodl5OyYajkGBM1AUE9ppD+4OrYVNUP11+0IxwYZps9tRKPoi//MXXvDsp5I
    fB+Uh29pKTA3O17aOqEu6xhkshNsCRmyY6RFj5NyZkj6IeDbXyvLMIRjKi9AmCB4AuC40l
    TBTs/soKNlk/kOd0WQOruyXmoyZGSR9KQUCvSgurCNXbZLbUnbXPCvn7XyZLBJcDqUshun
    3IzmaLZraBhDR07kdaV20vtQWHh8TFrVKHU2RnRNfE5u0yniW1Q1iiNsgE9NE2i+Xy4P95
    TibD4yQ5cEUGBSARz8yX/Q+bvxCIzt+Tj9UHw+hYSQTj5nGH+cHcY/J0UyDawIvHMWfJA0
    CXAu25ZF3AlFezDyZRbRA94pkfnL7ADgZ+f4okdY+tAaK+M2Uh8mk0vea1AmB9qhWeudD2
    QMvvG6IOzP7YRs4VbE1XXXgMHFmb57OBK9uGrdFhrFEkaol/uWBtT0VQIvJz1ECbxyfQKy
    BC5y6l2GOOx41yBHDRfTT2iIbO4/PHLCwhHOuET1RIVB1zXVNXFDbxcxQ5PNBzXKvO5iW7
    SFLMd0V34WsSjNVCkMuLLzr34whgwxLxLX6LhDQnofjuG/9wZH0C0i+ddqf25eGRPnG6pN
    vcVqm0RXLcY/CIJrB9+7YYf3XYdINDcRo/cIGRFHNGKSZfkncmtEO2W5agSw
X-ME-Proxy: <xmx:JOIOa4Cz_YatAlO7rikeZ4E8ZxeO7hAv_aEoKSKILypzb7tUPlBQnA>
    <xmx:JOIOaxS-DWbPPfEorEfDetj8a6wbHEm0Gu1XCyAeVtqo_UvXeOF-8A>
    <xmx:JOIOa9XGw5HjVBFCDUmV-seBbDo4JZwfanwk0rqI1wzHFzpJyonV4w>
    <xmx:JOIOa6fbeH5ljzKqpv8dM0amijV9NENSU0A3G8E5umL2iSiKr6Fv_Q>
    <xmx:JOIOa3EpSZOdCccWLzJrZLpDvAMVa4otwMdcWGE_-ZhFqAZQ7N9oSR9N>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 1 Dec 2026 10:05:05 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: andreas@aclaesson.com
Cc: linkinjeon@kernel.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [PATCH] ksmbd: build a response when the connection state stops a request
Date: Tue,  1 Dec 2026 09:04:56 -0600
Message-ID: <20261201150456.2224335-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201-ksmbd-conn-state-rsp-v1-1-9a38d57ab0d5@aclaesson.com>
References: <20261201-ksmbd-conn-state-rsp-v1-1-9a38d57ab0d5@aclaesson.com>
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

I can confirm both problems that Sashiko reported for this patch.

The tests ran on ksmbd-for-next 87ff512becd4 on x86_64 with KASAN. A
client logged in as a normal user over SMB 3.1.1 with AES-CMAC
signing. The session did not require signing. The client held an
exclusive byte-range lock on one handle of a file. On a second handle
of the file it sent a signed compound of a LOCK that blocks on that
range and a NEGOTIATE. A second connection then sent a SESSION_SETUP
as the same user with the PreviousSessionId of the first session.

In the first test the NEGOTIATE had the SIGNED flag and a random
signature. With the patch the NEGOTIATE got a
STATUS_CONNECTION_DISCONNECTED response that verified under the
signing key of the session. Without the patch no response was signed
for it.

In the second test the NEGOTIATE had a CreditCharge of 65535. With the
patch the compound response ended with the 73-byte error response of
the NEGOTIATE twice. Without the patch that error response appeared
once.
