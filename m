Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796191576;
	b=vqLdhGsrTtEwzl1ilzCZ9rvD/RRvebguAzhJhWDxjlPpC4DtVmZIkln/szoE8rrJXb5m
	 V6vpfv8pTHEC8/YCclJarkD3qvT4JsK5th8cUNDuOBjBEtMdItfiFS1satv7LB9vVfHlm
	 5a0NP11PaGMPRoJzZLa8EFjlBds6Q+9Z3ogbWr5KkvgFqHEKNak+fu6PRzClojeSsybv1
	 aB0gxx4uSVbq9uphGABnuDmHYOjnDhqtjQCXVjsah6R8Ip2aT9L175CzTEGUZ/8d6YmEt
	 e/g94l8re3IiiBMZ71qPVTaonIpfTWoM1FVAds+hfSSIyH4BLEx8Je0rMR6RHwaV1KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796191576;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:Reply-To:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q1uw0m6T8bSA5OOvEpXnrEjDBNgEfEzx/u23u8ucjhM=;
	b=mRNlFB6BLy0UphmHDniexaDJppWHv9XIvkj4ENwmcHAPxuHtWHVEb3AQ8Gkvh9T1yEBQ
	 L0BMVKYHkNeb8FVhSqzOLsBTu67PtMBUFtWUEsqUvRdwh53TcTryqobCGPjWAYR9DrxCP
	 ek2Oy4SlPkhLo1BAySQPRbktyxuKXJwRPqSLB4NnV/ACFETRlSvx807x7moeCnbgqkEQS
	 kjR5znqCfDSmAByUHX9Xf5JaYvZnTQv6G7tCLCE9CR5tqYD2sWhhZFLXVbRVsPDuPX+sP
	 8r30LrqPmNr7vlRPwCDCdhsR9p7M22igJC78bIzV40JnKwF11YrOygXW6rn1qGVYM9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=Y1qG4paQ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=NuImovYl;
	arc=none smtp.remote-ip=103.168.172.157
Received: from fhigh-a6-smtp.messagingengine.com (fhigh-a6-smtp.messagingengine.com [103.168.172.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B44B606A329
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 06:06:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B44B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=Y1qG4paQ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=NuImovYl
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 3AE26140019A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 01:06:14 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-10.internal (MEProxy); Wed, 02 Dec 2026 01:06:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:reply-to:subject
	:subject:to:to; s=fm3; t=1796191574; x=1796277974; bh=q1uw0m6T8b
	SA5OOvEpXnrEjDBNgEfEzx/u23u8ucjhM=; b=Y1qG4paQHp30Q6Gn1q14MB0kPM
	FtSaNKSUWv9JMu7p09RutAq6KrnFSCL5cfqDnmS35BHtI+wxn5Q1qr4epcZcoqoj
	4yXpdV0vqv6Zk26hVHG1tjkkPVPGuI+HQP9QSrLathzUC6WEoA41q9AGxO8PwsPi
	0EIf/Y/0PiBw1SjSuAnDmuwkoELHIVDERQKibnpcBKaV4R9cUhvR94lP/0ul4Q97
	JAmvhHom7uO9l9ss838HFbdP5fiq+ISxdWP4a7WSR0JzEsCHM3XbMdVFzAGEKZ8o
	NSd9yoG2zkLmOuesLO8wLT6cac9iNytH4Zm4luBFaXRIKszVIzm3rgLtb8nw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:date:date:feedback-id:feedback-id:from:from:in-reply-to
	:message-id:mime-version:reply-to:reply-to:subject:subject:to:to
	:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796191574; x=1796277974; bh=q1uw0m6T8bSA5OOvEpXnrEjDBNgEfEzx/u2
	3u8ucjhM=; b=NuImovYlEqE8ZShmIKXmjorRemtvkSqp7g5yo1Qhmpv3eAKg1Vm
	UfoC/jHiwPEBuNSd2d/HVxqqDCVnpor3sVx6WpSHj8XZR5TK3sKrWGWKHOJSSeO1
	wVaD4uq/67dQmWnSQ2O6e19bqwUxmJiPI36hi6CXqeI1o03fs/tMMCFvH+vMqPZ+
	097xZI9/+cxH8ckUBZ/3HYORgg3cDpRCCFZa39kdVBW0ewwn/ue5XCbRUY2ftdsi
	m/RJ5hf5sF5PGguhMSsQ2xSNxFQKrQu0OvBN70Q2RJRmPZxoMQyiqgaRqjRxwiCV
	A2UnTAJ0IZI8jaIhd044aGwnWMx3MCeJgBw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796191574; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:UKHqDdK1rqBWOwvPfxjAuOTip8t3XRwK/pSqkkXYgCY8tMB
	y++phMaSmI7JWZtEoW3r4mM+tL1Lg9AjMHTEclPuxzmnCBS0yWF3Zk+2O9Z+9+5+
	kWNfeT2YWPpg0KMcXY7TVJyqZJJKshSsJPDmjpWwSbQf2b3in4Pnb8uhWE8f6ErD
	wiozosIoEVopmq8tL4MUfF0v6wwJjIREjTAiC+KGshvN0hLVx9bgX5Bdli8zMftO
	6hP2sYF8G6NC1MZrw1HV+uqcOkHqZOoMgZSEPhMhF2IoQWWlLBQBp1DyP5fCwzgU
	PQT2ThNpqRnxHmP26OKfAhOg6Ps0vXEpR3uq+0A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=content-transfer-encoding,date,feedback-id,from,message-id,
	mime-version,reply-to,subject,to;
Message-Instance: m=1; h=sha256:CnmpqB0+8+6hNqaDM9K/Uiokw7mTyYxM+1YNSrcOxfQ=:q1uw0m6T8bSA5OOvEpXnrEjDBNgEfEzx/u23u8ucjhM=;
X-ME-Sender: <xms:VrUPa7bJAHruj7VK_zxFZIvaSL10fJ0tVjqOew85Sg0APWhihpbvBg>
    <xme:VrUPaxV79xUUfrQXsiwbawrPhZkzfNEb-ufkwAjq2kdrPPuozkh14KRastyfW5skm
    CINrKfAg51WGlJC-YN2pGaRf9sPhWdbQv1lP8ojW2HtHLsbAg>
X-ME-Received: <xmr:VrUPazmxctzNrFecrcelNWs20y4QWHjyruhZD1GVn8MeyK9Ja-itVZRzMxoH8tcd6xOkovvwaVdEb5EMfbxphUdTCW6caZ8>
X-ME-Proxy-Cause: dmFkZTFJoH0fW5M+BpxaW6p14k4bMRA8C1OynF76ydUEzafL1/VeaFb2ajqojcHOd5ICop
    6g5faerIjQ019tG+xoocMq44Kskzr+DOlLE4c97nP6eQj6FThRXfFDrgkqSfhxr+0GgCd6
    cTTTY2y3Jn1t+T0pV215NhfQN/rrXT+GduPS5V3mJ1KAKBk4AKghLqAJV97QeKvnLiIsxb
    lYOr4yAnhGZA0f5C3Zn9Xqa14CSr2ksR012KWtiGLRjNJjub4rvdEJLwz5ix3ecU9bm7g6
    VUlmf+bFRCF6GouuXADpogzNhEjh13sL3MrxJKalD3HpEbNvoATtz9XnRORSO6jq2JZzGE
    agTW81cVuuNlPvEVXH27ELkF30JvhmieZzN6yaFHQSkZuPcyvLwNxmQxmMOtOnI6PlkfQt
    MulgOcNpdwJFOfBiaTDFMkBnYYt+SNeVNKGA0995/kYWZyRoK1I8GdPdOETZqJaTHRe6iD
    2TzkYt+qjoAeM0S0OTi27AXSMFUw+Cjz1Vo3P0Mxoz9483+bNIysifNc868aqKevMuXStO
    wfEpaQGnsAQF5za1/2gTIlhq8Mjs+QWHYT49erYSP7oVo4FXSe7cVy59wqDnwXyUhwjyOk
    ZpVGo0DgMwUjgCee9KeL8AAmnl3wytnvmd5t6DUvrsxN05sPaJpxJ3Kk9A/w
X-ME-Proxy: <xmx:VrUPa2wsEB-OOxI9rUOtcpo_MdOhs1553nTTcEcyJuZyuDCu5h1aWg>
    <xmx:VrUPa2jngP5mTdtX4LeoTaM9vn8lXWyB-sXgw5kN8cEDhI4mTGEvng>
    <xmx:VrUPazXkVHI89SS9BTr9dKFOxrzFcF2aI43wqIFXVbH8YJgfuE12BA>
    <xmx:VrUPaw3SB1mmKPSn7YKtw_MRvZjnXKGEMXPUHgEYEKXSwJ6GtpXqUQ>
    <xmx:VrUPa95uWAY8kM5rGgomz6lLLgclHk7Iu1_KKlKT-KZOTcvlm2OiOaQm>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 01:06:13 -0500 (EST)
From: NeilBrown <neilb@ownmail.net>
To: linux-kernel@vger.kernel.org
Subject: [PATCH 0/8] vfs: improvements for atomic_open and vfs_lookup_open
Date: Wed,  2 Dec 2026 17:05:00 +1100
Message-ID: <20261202060607.2627366-1-neilb@ownmail.net>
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
