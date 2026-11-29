Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795992217;
	b=jlhdrSe5ketPo8ahpNrDSXdfSEZwTVLlvmstsei2Cgck4i2wJOwHZtogmoAczYzhNJaJ
	 s2YdBO58hKLNJj2FNBO6EFhjspJCPEkO9xo59hS6g/0Yh4PcECRWH1EbQIr+gIpc6usoq
	 iUMg8rqmMqRBDlPhJKYAYC/8IGQaHP5chIo6NyqII1FJJInPCL3Ntmn9jbi6hTKntQ5qh
	 9MKD5Bc2FxCOjL6Nj33T2ewL6jsOExDWr03+49kewif1lWPTQNBy9mav5ZQZ5kxtMsafs
	 C0bYaZZU2RoTApmaO1S9HKh8jCN1XT4NV1/3OvFUCnmmhrtmiAWlBp36SoryGbcVnNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795992217;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hxvzPAy/TjRc2N0XtGX2yrgmdime5n+Z6nZxN/iCamY=;
	b=hJZKcWCtDaBlUv3gnZpzNkVUZ+5BjCW4rKFn+F6jWns2m9fdINJ4lTOlrf908WNvxXlD
	 94UhXAN7UdQ3SuJglonyC+zoL81b3HUOC01qkPEf+X2urcJq0IOsznY/ApQ7B4cJIZDb1
	 3EgpFzJaWQseLdlS37b5MgsRVbvMIdRT7U0lrxeHi9RG3ba1qU0WlDRgE3WzvMgvPvb05
	 /4BKMQJMrhqGNtdzz3FO5Eh/eIJBHi+46eG9z1jf1lCEvy8/UnDoWLrvDw6qNptqMxzbt
	 AU/kz1fxYYDhxgQ0ZDoHZK5a/OgGuM82ufMF/WhOx0eJ19iZKDNe9flbjPRD2eqptRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cbannister.uk;
	spf=pass smtp.mailfrom=cbannister.uk;
	dkim=pass header.d=cbannister.uk header.i=@cbannister.uk header.a=rsa-sha256 header.s=fm3 header.b=XISPoCjJ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=i1N8XCTH;
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EDDC606A331
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 22:43:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EDDC606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cbannister.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cbannister.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cbannister.uk header.i=@cbannister.uk header.a=rsa-sha256 header.s=fm3 header.b=XISPoCjJ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=i1N8XCTH
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 5D24414001B9
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 17:43:36 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-09.internal (MEProxy); Sun, 29 Nov 2026 17:43:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cbannister.uk;
	 h=cc:cc:content-transfer-encoding:content-type:content-type
	:date:date:from:from:in-reply-to:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=fm3;
	 t=1795992216; x=1796078616; bh=hxvzPAy/TjRc2N0XtGX2yrgmdime5n+Z
	6nZxN/iCamY=; b=XISPoCjJzPxu8/3XYZAWWYHbxfbpeNYX4wB74TOgpTMOGDvK
	YISWR5ke9GIQUzO1WY/fRYrj5FP3K4lN9KyA8/+ZQd58j1VtTakE3N09ZyY2p9TA
	JY8YLSUV1RFT/nPLMIWuimPJ9YBdVOuxfXEAelP2RKW96UayuEMIX70lM2rkabkJ
	SfFNFdQV8vebHhzZefivIdjJqltJ/rTaiFRJ/izzqBJUmM95C1UCkQETJFyqlNSI
	Bz3zv7tk/R0KjdkewFNLl1XF1NgRBOu9pKVtz/3GYf+GX5UV8Cih5VVIa9lhmpOX
	+vn8v1L05z+hjHwjxocwxweEAHD5rN0oki6W2A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1795992216; x=
	1796078616; bh=hxvzPAy/TjRc2N0XtGX2yrgmdime5n+Z6nZxN/iCamY=; b=i
	1N8XCTH9kjt/IV3u7DZRM0Mf3E+SY2YaW0T2i+v5+NRMQ1bjZ5bHL25S0uo+ebv6
	9sQyqmybjTOynE6sooAy+V8m47u0dXI6qK+tFlHoRT3rSqZgyBiyqbu743QoVtwX
	8wqQrPTLkiJu7yzz/3HDm2oeFb6vEH3MymNXldqEdNrB45jRZsXNOGPzCyqotwYM
	h/IEMT9tGNGzsfBjc7kqcbsKiH+jQdzIWyvcFnzLuLJKAnVTD8H8KkB/Z301tNvn
	3Y+Q+KwgcCO2GfsThWxteSvPBfUsY/3t9H5FmGLEwXpkhM65fREJ/97l/7z6VmZB
	SdHk1nKn/3TsdNQjuTSlg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=cbannister.uk a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1795992216; d=cbannister.uk;
	mf=PGtlcm5lbEBjYmFubmlzdGVyLnVrPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:JmZ2klTRB++C09281pvEt+jsCiueodCTZyBXy/KyIn1aXA6
	p8sXMd1I/q4lO2XScpMI32xQCzpmbe1UYhU5FON27mumarslo5YyyP6pvHTvAInZ
	dehUwxeD8uvNEemPCleppi7HYm4RmPHfHqfFBv2Y+XCevctGphk45oJNWiAdWePj
	nfvG8IaZjLDREBSp/bpUYUwlmzRoNrhLb5hbujMTefcjtC6wDIKb3YzUnirISIXJ
	MpliCMIMD98m1e31bxQ0l6GvSLka8sV2gj/9singSDu5tEm5NNQ3FGAUxCMvMdhE
	GLo2Dl+o0iKECsalGH4yCVlGjAmPS7P2C3BcrgA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:iibTA74i2ZI4ePFBIyzEj3JELjGkpoVIa+KfQaGTLpA=:hxvzPAy/TjRc2N0XtGX2yrgmdime5n+Z6nZxN/iCamY=;
X-ME-Sender: <xms:l6oMa8IytAzAP93e4Xs4opY1dMUTuqQ6fpNzR2OfmaWoP5BZxe3k2w>
    <xme:l6oMayJgLi45dEXs0_ac1lrjqhhIg5Ph-iueEiBvCBnB5EgsvsoUUiSIwoh0DKkGj
    n9NhZmM2ndXPJeW8ftC8v8E3Iaz4stvxkenMA9wIjU2Y14-XyD4m8c>
X-ME-Received: <xmr:l6oMa3jjNQMh2-DajZC_jw3DLFgveP6oCYzXR7NUw9k04ggo6S8sgH62RNvv8jKbPC3HLfz2uy166hhbgaeshY_ufOvbu_StUaTW>
X-ME-Proxy-Cause: dmFkZTGUCGWajzTo4kGbqWYEJeDx1WxlDus1eTCyF3Gy47XbFW6CX7r9YUyO6DoEk0v+fz
    Rdd/3hpM9M3lw39EJVV0Hyc6TqR+ZhANfAqtwI6s12wfnm9q+O/sSh7S4BmsWtDsI/c3ox
    OW9/lanKEN2JByk7tHQqIivScNpDbs1umfZVgMDKq6+UE1WtGx4sMojOGfYfuFdd77lamp
    eDzHwGwLIT5y5W6EQuX+3NsSVdeqOYwhzhSNW2QriUY+xk84untPMI5wKmfqVoCTf8Codv
    y4O6BS6AU+wsFNk4VJK9s8Er1R41xfndmPrCW05ogRu9cMLugU4xVnFTUczNdEE7yItBZQ
    6kcQQElZkShmcUMHMKy5XxGo+VyKpYAgRtZtXKSLKl7WhUeeUCr4DZqqk/p7LphoSVR30N
    sQUyHzTFacHhagn6i3ngK/QmuIhLT1F/EyAggfYJFtWdslC5acCOYIBUBQ8hR8gmmNwBj4
    yx+5T6qlqr9lmTLwgeMSBFZiYHzknZVFCoyb3FlMsvaHBL0k2BkhkQZz9hUjAPDqze1Pey
    Gb1jvKLecaI9PGLI6ji7FkGJRCCTdZ6vGs6Wc1lpe5TqTWfmRNQZoiBm/mcGBQY6nNQPBx
    mc0hhrkw3SNPdwrHx4hk2BQWrJDxNdkeJjomyF+ePX7o6nZhmVHLSYLiLwyQ
X-ME-Proxy: <xmx:l6oMa8O6YU1pKWwBXx4RCy4PBtijKDEIa1Io71xZkTiYE27-D7v28Q>
    <xmx:l6oMayp5po9_7cEhLb_XTOJIzmeXkVMcD5J66z6GeE7coDlgSX-whQ>
    <xmx:l6oMa-7Y7TuB6ZGMi-Qm_YHlyfzyHUgvG6Miej07bbdQMio_hsJXGA>
    <xmx:l6oMawh14YsSVZPfRsfz3YS1rfAIponopTgSp_V7YCriKw4T0LlGcw>
    <xmx:mKoMa-IpYsdCgJJCl10v3WECHyr4A2XbM3_97zoeHjJhlb2Bps5L55rK>
Feedback-ID: ic4a04a9c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 29 Nov 2026 17:43:34 -0500 (EST)
From: Chris Bannister <kernel@cbannister.uk>
To: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	"David S. Miller" <davem@davemloft.net>,
	netdev@vger.kernel.org
Cc: regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Simon Horman <horms@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>
Subject: Re: [REGRESSION] rtnetlink: RTM_GETLINK reply can be queued after a newer RTM_NEWLINK since v7.2
Date: Sun, 29 Nov 2026 22:43:19 +0000
Message-ID: <20261129224320.2666418-1-kernel@cbannister.uk>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129214529.4059732-1-kernel@cbannister.uk>
References: <20261129214529.4059732-1-kernel@cbannister.uk>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit

A fix series for this has been posted:
https://lore.kernel.org/all/20261129223628.2167924-1-kernel@cbannister.uk/

#regzbot monitor: https://lore.kernel.org/all/20261129223628.2167924-1-kernel@cbannister.uk/
