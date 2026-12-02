Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206675;
	b=sAWNp98gBQnaiVHnHRvaSav0glRxux3h7JbMByyhFRL6vTn2Wb9B1bBhdcO9fFnp5Vue
	 JjDWhjLp22qnwJAg3T6gqMh6pnyDTlqpNLHZKgDE+PufbtlaSaghYkyKSW7hQk1IDyj6W
	 ThxpxTEAYgloQ1Uw57jLjXAnh5OEDJxq8DwEs70f/KtUHNyxvLMykEiFawSmfaA4+i/PQ
	 Pd2H8PB71/ik/9uIFVsfQsmv6GWchxulh9tJt9n0n4qG9ZalqM6HisrdVvLUIbUmGI4kJ
	 W1XCz993EJssjRSEsJcSxcsfdBj8FLRxtYZbaz/z/VA7FudAMtYf026Xa4nY58fpDLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206675;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:Reply-To:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q1uw0m6T8bSA5OOvEpXnrEjDBNgEfEzx/u23u8ucjhM=;
	b=xEWnkX22L68E38Mj/KzqKOJpNE4MfxdkThRg4f0pFe/fobBFaqYPtA/JmmnGHZR4vtzy
	 o+ZkQ5fiZl3V3DCe/sGixm/NwL3TNndlT0j2bLIByLMkm+uxcx5swlq4IPzyF46pVhl+M
	 q0KkHbfSEA1hqyczUP57JmY8BjXHdqsfsM0s3wLiOP0mYjcKpcm3D16Amq+cylAgJ0fX1
	 SnM1rRzT3HB+015POtA0af+yb7kXhw+sujoZKP2kiiLwAYzzXqM3eFTWKo4QHOEn9CvoC
	 JdX2RF9RwOOQSOBnObauw0cBqKRUwhA9H0WeUerdfWW6reW9Rfw+sCTUPsBDJ+3NG7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=pu4u8UjX;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=qFaMvpCg;
	arc=none smtp.remote-ip=103.168.172.159
Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07783606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:17:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07783606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=pu4u8UjX;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=qFaMvpCg
Received: from phl-compute-12.internal (phl-compute-12.internal [10.202.2.52])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 9756F1400165
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 05:17:53 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-12.internal (MEProxy); Wed, 02 Dec 2026 05:17:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:reply-to:subject
	:subject:to:to; s=fm3; t=1796206673; x=1796293073; bh=q1uw0m6T8b
	SA5OOvEpXnrEjDBNgEfEzx/u23u8ucjhM=; b=pu4u8UjXH/bCVymIrG+KW6apNb
	eZhm03Jk0NzbVnHkbCIzR7NDA4F9hjlb4E7qY7/GxlcBDAWK04cF5OXzsthWlP8n
	lKebRDQ1jo2iU5gmC1J+SA2KZEWwJBhzzCCa0MWKhZN2wTWKCXYZnj/jpffLmyuL
	GgBeFdhqXFcWYEAKswwwoXpQ8wxwQw1JU0Vw79YYAC4RRkTrcrQbeElmgbmwXb4J
	N7hZov63o/Z+b0QXIy00qNUXAofnxKcz2FwTuMDoBm16Rb8VjSs8E9QCVb6lWQ8/
	4kWJIZyJqn4FvmUik1s2goas+kzPIp8gF9NsHq0EskbIAE4JWG/iOzjvfqZA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:date:date:feedback-id:feedback-id:from:from:in-reply-to
	:message-id:mime-version:reply-to:reply-to:subject:subject:to:to
	:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796206673; x=1796293073; bh=q1uw0m6T8bSA5OOvEpXnrEjDBNgEfEzx/u2
	3u8ucjhM=; b=qFaMvpCgNd8oJR/FPDs8RVaw7mcoAtzwwdVOLqAQCm1pcXsbs71
	Srq6BnDJOJgG9ZmS/h1OXIK07+zo75ZLLmSUZQu/drBk72gCWn7zUp6vLIvyRqxy
	LkMI3wznfOV0gyxNeTeVgo+mnhAzpkrrxX9xK7a6LEZrlLYQgIojudxvFa0zSwai
	+dIXAHqJBFQItIJY3S/G1adyWODgd9EXsllrCx+UaL8/d/PxdmMTCHMNZ/IJFaM9
	+nXhFtVBRLDnl/iA5buiVvUnXRsX8zNwRkOc/29ondjZH+r9v0WjOorfelBis88N
	f9L3zvPesqfk6asQyIeoe4r4VyDWpC7/tPg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796206673; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:EU3PgcKIMavqc7rCnM1eav/28VUCdytpgKiGT79GjPxBYz+
	uJH9kF0/1cK4g33vzYBbg9eES/zjPxpTZ0DLYbsha9uPUJVVT5hznxw8i4PYAp1G
	ObtJ9CQe2bxR0B4sEYcvQf8ZYvO5ht5jJPnjJhRkJem+HfzWPsGQQCp9tp9ck03H
	U2WU8cyR5hw5Gv09B4YqvPsEpyPGEjsI35xq3nW3a1RLl8ONnX8NFE2duJvX+L1W
	0nJbYhvnkSfsf/5z7csX0Z8cjw0/j88YAl0C6H5BQE7E5rf6bAJglnmGFjq1L3za
	wno/Ss7lO2xHFZGpxHeOdIv8bXe3Bd7kE+GJnmQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=content-transfer-encoding,date,feedback-id,from,message-id,
	mime-version,reply-to,subject,to;
Message-Instance: m=1; h=sha256:ysw1ihps1eyyouaWLF1wNgk6cdptN4qwGKXrSGn+O9U=:q1uw0m6T8bSA5OOvEpXnrEjDBNgEfEzx/u23u8ucjhM=;
X-ME-Sender: <xms:UfAPa1v3HIOKHEmVgv_UE0uiqqmH2W5fv_v7D71LmQu6H-WAZLivfw>
    <xme:UfAPa1YoFXLYioSzLNrJKol60ujbjlT9ar6Kkfc90dHPNC9d2H7Gm_IMxzvCTLLLJ
    2dgN_a7KW7_A0s7dm6ZPiklMcKnxphCczBFEVoJzEa_4HATMxU>
X-ME-Received: <xmr:UfAPa-bbqdR3XDUWxR0nWwfOVGJ2lE5Kknn3TmqlqO9XUXMcui2kKpe1hrXOFsrQawRSdZbP10MaHx53uHLdcMqrTsCrsns>
X-ME-Proxy-Cause: dmFkZTFIyls4lR/MYshwWrsYGDNBoCASw3tnFamp7LcIrpBR+V6OcKgfFI4UCUw5Rcpkt8
    wg/vyFQSRgl5tqFFH1uQjsgL38F2ZLwMeGCgOa3FwpUgoOYSYgoev+FAqOPUpw0IvY0o83
    c+csjSeeyqHeD2G57LTXqacHlmK94SbTv+xaXmaCaaY6HdmKHvyHYhZuX6l1nPXFI66TxB
    OIYkMUfEiC3e592W/GR12UUqKoCe6lFaez7JPFV/xAuzhr/YRsgYjplCEz7V5by3x803oD
    mqjMUsBbIWFwqyHQQdhBPvj/YqWzQpf91cmFCAwlZ29WLSOcUWVTnx5tPToc4cJ66WWcK0
    7KA4CL/jaak61veT+nBW07zmXlMbdlGL+/JgR0OpuRw7lQtW6X0r+kw8ytbah2MibHcJHI
    NtQ+kOERE42HoJW2XyC2lv9V1RBzsqge3tRjfj4ByGInhXIi5WGUeoikM99ma58mTjlysr
    PH5KgOa/R+QUGvBGZ9hJzf96/2B+t3gXWPYyT5D5yl1oBJPjeZtvnaWerbmraejjA8FpZP
    q1ZMWqD3YFa5jvds3JeqpPDYTBEztL9Bj5Ezfdha8rhauMXsD99t8ZW05Zw4waow3rN2ts
    5f9VGzys7q8/o1Q8EvW3eYdyajro+Vvl6TpmaWLRfyDdnpeY+5mfItievMCg
X-ME-Proxy: <xmx:UfAPaxXGYLz8Lbbx4mYv7gyvogxjNhv_hXnqFtmL04SVUKDwbAttsQ>
    <xmx:UfAPa10qrJmhkSQRK-fhzq1xbAKwqM3UaVUMqoZNptAxOa_JlJDO0w>
    <xmx:UfAPa4aExJGZZknDbp-HNiOcITODloTvaS4sXqw6mYgi5SGfE85yLw>
    <xmx:UfAPa4raQw78jswPSjLps8cfJMg6b1zv6hltyR3cmq_B30KgjIQ7lQ>
    <xmx:UfAPa8fElpk9z_STSqqA4rtlVjr1p7AE1XBNT1AO34u4k06uGEkZc2K1>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 05:17:52 -0500 (EST)
From: NeilBrown <neilb@ownmail.net>
To: linux-kernel@vger.kernel.org
Subject: [PATCH 0/8 v2] vfs: improvements for atomic_open and vfs_lookup_open
Date: Wed,  2 Dec 2026 21:16:33 +1100
Message-ID: <20261202101735.2750150-1-neilb@ownmail.net>
X-Mailer: git-send-email 2.50.0.107.gf914562f5916.dirty
Reply-To: NeilBrown <neil@brown.name>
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

This is a preview to get sashiko review before posting to reviewers
(Or is there a better way to do that?)

 [PATCH 1/8] vfs: revise and expand documentation for atomic_open.
 [PATCH 2/8] vfs: only set op.mode when O_CREAT in vfs_lookup_open()
 [PATCH 3/8] vfs: don't call ->atomic_open with hashed negative in
 [PATCH 4/8] vfs: add some allowed open flags to vfs_lookup_open()
 [PATCH 5/8] vfs: O_NONBLOCK|O_CREAT open shouldn't wait for directory
 [PATCH 6/8] vfs: don't return -ENODEV from vfs_lookup_open()
 [PATCH 7/8] vfs: change vfs_lookup_open() to use do_open(), not
 [PATCH 8/8] vfs: add MAY_SERVE_FILE and FMODE_SERVE_FILE
