Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796096720;
	b=qhOTBDh2ZNZO0Enow6QUprzYVME07THpO7psJSYjGkmHBsJSYR8Om+cRLbxuVf0d1Na5
	 csLpQeqzNfzzMjJaXEJlrn2flzaP3kN3MbVrCVxVQ451Xgr0X5Kf0Dfle5l++/I6e7MmK
	 S34KtFvh9trRFZ8xwEG805jVq8PBOnHk+DpDZB5U0ZlS2UpabNP+wDOFFVkkkiLtkEEPL
	 qS+9FkMs/ghQVRnN6Q7dkuFRQPSPw4Wzc9X/PlGrFCXVthwljEuNfjQZHSZazEId//ddg
	 Vc6WdFXHacamo6nphvtMpCRw/X+MoXqpLcuYa+aE+pzJf5v7IEKllWy0ufB8MUsnlXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796096720;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=x0Zk2X1LzwEU6II8J3vzWEvDHBPS5ReVacU1zt8lJVU=;
	b=BV7aeiOlE2l0Tw453bDMnW4PTP5fzHIWhKzqJ4HMD0XFKVh1v+M+KQfzx+zNvefxaEpg
	 /0OwGMRO4P5LuLJ5NHiGptTEGa5/en9z/M9R847J39WJDPYLkO7aowow/YThdnvt9zGUz
	 WEFHhgbsO4YjF3KDo25LgqHGo0+8z6nuiXMtBxYAcj7Sm8viRC9b284C7OO1WpeRWd+CY
	 VVANXYR1RhcvbfNgWYcnc5zFdktNIusqw2EdZ8iKCYCK9Gs2Gd3+rSGJVYk8hmLmlebvr
	 oWD/eQY/z1Ve79fH6HX6XZ8cktW6gpWsuQz9b2vVp/sXJgHedYRN8N60X1clwrddSZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b=vj6EQRNd;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=CsLwQMgf;
	arc=none smtp.remote-ip=103.168.172.157
Received: from fhigh-a6-smtp.messagingengine.com (fhigh-a6-smtp.messagingengine.com [103.168.172.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7AF5606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 03:45:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7AF5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b=vj6EQRNd;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=CsLwQMgf
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 21B351400900
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:45:14 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Mon, 30 Nov 2026 22:45:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1796096714; x=
	1796183114; bh=x0Zk2X1LzwEU6II8J3vzWEvDHBPS5ReVacU1zt8lJVU=; b=v
	j6EQRNdY+lY54VughHkcxCMGiI8x2NCXNRKA6MafPsIFOAWK5QXrA0FkKEfG4bQE
	2QhJ6ABGwzIBnaPL9Hl6mKouxyIW+IUr1XUyCcwBG5kYxJESxeaV/j35t2tFxL4g
	fyteveiNZjqJl4mUiR8MBOnJT3pWj5sWtBBQcJpTnwVatFuthqX6ebdD8fBO1lgK
	Qi5mP8Kpa8V5ldreW7vrKgrkwbf6+yI1sb1tr8LBTu5qj+db88bTznQW+sPPR+nw
	bMeVHQ4Slovc0cbOyjhDFJOHVhyKKod2Y8R82m23ryyPdPiAZYYb1D85L62PEfWY
	vduiTBN5GOJ3wusy1yODw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796096714; x=1796183114; bh=x
	0Zk2X1LzwEU6II8J3vzWEvDHBPS5ReVacU1zt8lJVU=; b=CsLwQMgfmH5CfnkRZ
	abQXfUjiBn962q8CfGcc9JID7pQUDouHw0l9lumLmIP2usSMd410E6QQkF8lIreq
	1jUqXG3L/RvUItUTvpKaljF0nbncSvdzmLZTpcY1MnEL2UlQz5MBX4jX9nk6kMzr
	1018kUlKcanFGQaeKtSmIgx4l+R8jebgjLdbNVBsL3uhjMzyBNRwkGLfn/L8+L1F
	C04z/bpVvqfJ2wFc/wphkUe9cLdP9uvmT70ktMNlQ0cRXe4gqXtbnhT7/ErbNaQL
	arPbD94u9Eh9TSze0FWae8QicW0uUJFA9D9yAXCylxDvMX+fg9IT/1wIaSD50znl
	sdm7Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796096714; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:fNI9sGsEtk+ELyFQP+g8TdCcElEbStuOS+aAy9kmdl8Pksy
	VNBevii01aNGWUh/kTxZzXSjA//lWSTENkccm6flvGz1PfmkNqV1tKWpC0IuG3xb
	GUX1JKgeBn9xrYdBI6EZma25EP1PSsF9FqfdP6BnO4Fj233HlKJDovslRxolzylx
	pFUckHWSulXEdpUB3bcpCAaz7wADIDsbqdyP/+aphGTLqIz/EulqVt9CAqjh4rUw
	t/RYGA0bqfaFsIrgOJ+bq42FkFnp2EHDLFJoTPQ1szNR60365Z2IOY2snTgtkFCW
	fnidrZESi6PZ2sf46JBeRDIvbYOtIaqUTm4Cq6g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:R0Rw6+uuaD4vceXurFdopaYxvUbyawR2kQsezi26DmU=:x0Zk2X1LzwEU6II8J3vzWEvDHBPS5ReVacU1zt8lJVU=;
X-ME-Sender: <xms:yUIOa5u8oP5aqNWZTBoHyqt6YJ9sA55ZpshnTcnUAM2s11UxGJsXOQ>
    <xme:yUIOazL-dqsUyigR07pTxI4HyXe5O9kukEMg7va-vHSObJ06YUKDSp4RGPh9v1x57
    wP-y-GfHlSS0-LDmz00xv0wBsb6iPZILODBXx_ic0iyBb7zaVNaBzIC>
X-ME-Received: <xmr:yUIOa6_71-MLrOSoXhnvI9VYdm82D6-jehXPnBHzZCV8EgeE2gx-diX3fLgksB_x>
X-ME-Proxy-Cause: dmFkZTFLE4SugA9UmUPWyENbrJp3lVMfVACuGYYQVtXyoCncI7lxNPK2xIee6rm0elP/xL
    zAcXFawtwXiYHh9HObBJYzmb4ALI3M2EVPcKhvre0av61nm+A5Dn5OmKjvr8coyICLldfw
    VdbatuadgXm5W81B0ksOZJMpnBqbXtrATPAyBHu39D5zEYXLatT4y6eMaN+vD6YSW8gjeq
    VzjSOZP+/BomzPk7BCPxSVaAz8ItBnqieRJug9aPfoOnIzlaoqWGOqXUSP0KR2c8XQqVxN
    dQ9W2Babj5wfOGZXuAbUqqc2eWlQQNeMicQMGmO2NBnUcb4ZKw1ZiIEabxPFaWRLiKRpN+
    UcHiBUCZSu+if3QNkdsbG2gbjIX/zO3FUsGi3mYzkz46mZAuouCksYUJs6JsS8xTImSQL6
    bE1PyDv7tKhxcr2i90LmP6JDIbea90B1Fih4DZDEscZ59JxWcPb/jVhLq9zxhkDOcP6ZqS
    zXn/boEH+4AkdeA0GQm5ayiZfbTK3DEETfW7BS++E2G/lVaWPT/1fBE9RZXarbEVCCCSFT
    AJwuh6XkeOFgdMwlV+Oa4USIDKgr81OFKjWPaxMeFkPnMRZqGBiY2LYIgdJjDHDCTCciFz
    T9IEkrokX3VOcRaY1H+4ViMA/fbKblw4g3FrEcjfNEO4Lid1RxIlNUQM4d8A
X-ME-Proxy: <xmx:yUIOa0zDtiisz-5qPpGk6gLbnOO0TRqBKIJBaEHxqJy2tCAH2q4vAQ>
    <xmx:yUIOa_7KMe_uJgqaMfC4zLZNaZo_u2p7ZyMaI-o7v5-1AmG8681m_g>
    <xmx:yUIOaz-dJIkb82aVNqeQ7_AsI8O6RmR3h_3XYnLGrTC0D_ST37chhw>
    <xmx:yUIOa8pLfnXewTnWQge8s7LBsV5v4xR9U8wxOgJmScmt3H6bLsdWNQ>
    <xmx:ykIOa9AD2lA-ia6oJNDq8bkJ9W7EINlbqtuqUK8JQXHtupmTZq-oARtJ>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 22:45:13 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [PATCH] ksmbd: fail FILE_CREATE of a named stream that exists
Date: Mon, 30 Nov 2026 21:45:05 -0600
Message-ID: <20261201034505.2178594-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201022248.2167102-1-icb@fastmail.org>
References: <20261201022248.2167102-1-icb@fastmail.org>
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

Sorry, I sent the v2 of this patch as a reply to this thread by
mistake. I am sending the same v2 again as a new thread. Please ignore
the v2 in this thread.
