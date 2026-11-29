Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795992350;
	b=2R5x6hMMy1kl1XaGUYB+AOjhQBiaT4aJBXjeHh3JkbNlJo5/mIDFsByVc3on3Eec0ff8
	 7zaSPC9NcdH62et6LjGA79ssLo+EaKgmgoUg7KoM+G5ieGxRcUIoMCnst3Su+4Xm/p8/9
	 brBjnJJOB/sl0XKRXzHbtnDLUD2rlzAED6UI55jB2GfJdEHi1L3XhLK9Ypvn7up9ELP3A
	 veG0nk1qj4gZzSWhIESBtgUyvmqjHNXLYF6bDcPVt/Dlme0gLLcrh4lTk0EwY6iHcHHes
	 kFS7pmv1nDU0B1tbKaixteIr4O9DPQ9081LmbSepRCOFSzlOEFrhfelSEIs8D2kZdNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795992350;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hxvzPAy/TjRc2N0XtGX2yrgmdime5n+Z6nZxN/iCamY=;
	b=vFTLCUD5pCxmMgNZaqm7vWYMRTQ8xOxppLcUH5hCxWRwOg4rXMKntFrmwwfQ4NqpU0C9
	 8Iyi1FGX5y9vqx+9vSGSPky+NVGkDBdhK23q5gzsOQJEWAobwnPumbX6HAsbPV2NJPa+j
	 jpfdXUbOOm9/AIZXfTXR34P5tfRmHqUc71uZ/Qbs4e1w8Qr45Iv9FYJDlqGcp7yqrRTnJ
	 WTigsSGpsTegrG2yMBAeea9srWtrF1pWk+nLv7TgAAWP5Gz7hJahzcrj3CPz8BgYBGMBI
	 DLouxHMH5IQxuWOzXx1881DsfZ4UbIQ1K49E5CgAPplxHTl4FbQSyfanyVSLy/f0bNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cbannister.uk;
	spf=pass smtp.mailfrom=cbannister.uk;
	dkim=pass header.d=cbannister.uk header.i=@cbannister.uk header.a=rsa-sha256 header.s=fm3 header.b=PVxNTEGh;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=vtPsnaf5;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18D14606A32C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 22:45:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18D14606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cbannister.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cbannister.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cbannister.uk header.i=@cbannister.uk header.a=rsa-sha256 header.s=fm3 header.b=PVxNTEGh;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=vtPsnaf5
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id 48471EC09E0
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 17:45:49 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Sun, 29 Nov 2026 17:45:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cbannister.uk;
	 h=cc:cc:content-transfer-encoding:content-type:content-type
	:date:date:from:from:in-reply-to:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=fm3;
	 t=1795992348; x=1796078748; bh=hxvzPAy/TjRc2N0XtGX2yrgmdime5n+Z
	6nZxN/iCamY=; b=PVxNTEGhS0KP1ZxMuVV2r9ffiaH2ubZ5ArzvZ4y4asAEReRh
	tueep4+xjUzX5/sED5Vo3oIF1POohG+gaZNMu4bzdXVHoJ/xbZGwFQsxb4PRN14F
	/5wo9t3XwwloW428PCUSQRPNzk69KQlGNMFoVUxSVIrQzYSr6ivgd6eBU6+K6pyk
	WsJ8ZMVRTVDBGwe3K8eAmhmIfe+Vvk6YCbTCV84ySP9uUswj8yeEG++FNW5CAqgf
	1XB8eaGXHe20wTlktRJf9yky2IOoLyMsl/GrK9pWQ6khUjQ4pcIVMOX/bW/eRWgY
	98N9WnsAM95raSW+X8wOPi1J3dgmyxljUF9HrA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1795992348; x=
	1796078748; bh=hxvzPAy/TjRc2N0XtGX2yrgmdime5n+Z6nZxN/iCamY=; b=v
	tPsnaf5CcRDYz87Z0qPDpP7f6gzd2V1KM+wu4SyM22uGK5h/cHS3P+PAqHHq3Fl1
	su161Z3cGdA6H2i02ogv0RfYvI9du0glR7KkGfd0viqy5AJ4WjqeKjyNOp6JQZ5g
	+sT72xW7H1DEqISKSdDCXHvYLFTg87mWrU7HNiEEgC1Cci+sn0cqp6frwQwuL7U7
	tt34hBhDkx4Eqifhfg74evB6e0dftY2Q1S5lisrQJ0OxvSVrxGWuQTTDPLCFdvjD
	RB2hEt+coXcAKFEGCViimIlPfcAExbdoZEWijuOkigZTLbLL11gHCtB1fnFCug5M
	sH25LTdMMuXuvo+U6mPfg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=cbannister.uk a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1795992348; d=cbannister.uk;
	mf=PGtlcm5lbEBjYmFubmlzdGVyLnVrPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:j+Vc4Eq3sqKGE2/SiwipSPYURBP4IK13xUWk7kET6KCbZKR
	cZvxo6FFnTCba7k9jle22vGieT2hFMDjipFszeSsSEP0P1sHO0CxQDOAfbEs0DHm
	q5NnjnMKpMsw419a1fr74b0nhIvPIf7V94vfZyDlY09POmFZKEd2Vdd4k6kobn3C
	Mkc+zCgBsD5YkQId9dWctvwAl32NGGiJdUwN8qhp/hFT7bZZZnHj+ImZVyisqSN4
	ifaNTAW4czgXkvwsg+QNGYc+ia0Yqw6QOxsq9ZdquKLjCgcvw8uKiJV0UD8765/x
	qVib7ph176vzO6SSOi1OxUxf7xGacSKl+vogFSg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:FRE99Wo6C+UA70jHakRvlzk1DMXxGpnLmUuY0WYqg24=:hxvzPAy/TjRc2N0XtGX2yrgmdime5n+Z6nZxN/iCamY=;
X-ME-Sender: <xms:HKsMaxcLjsgYCEAhVgQDhwL0kX-3SR6tHqowG8JhLGOflManCGw7fw>
    <xme:HKsMa1PapwYX_5jWoDoW21NA9F49l0PHsw2Hy6q8cRqYpWfcm74thDOQagmoT7Mhh
    S1__SY7TTmrcDY8KrM-RMZPqWp-6ygmVsEffPNYZ2p8tpsR-7nQ0eI>
X-ME-Received: <xmr:HKsMa1Xw4nVdwM7-MOmzq9iYWY4kewpvxK4_ow_OhXKCBRmGemNzmRAJ8gU6F-l7K63RnkgxvRJ6I625LvqJpA9zASz39v3VWf6M>
X-ME-Proxy-Cause: dmFkZTFs6OEPUt66G5W6Wrdi9x+HnKhXmNgcDQ3z/Yv9cwj4jqgILH8qygRvtK3Zqvhyz+
    L93eJt9NpellJ93jA84wCT1zrEoIAjsxe0mwMOOtnbyzEGcgMGe/eBHPL35uVSx1AyCQ8t
    FzDEe1vAi53Xr5FkbnI92z7FwmxM5Pkqa8BFXdLpi4/CHYcNEpvmYf21UdqmdjVJuxYcmw
    2tPlMynAq+S3MUBrlbnnM9hdfXQPWWUDNkHFN/zyd+44KvVgNoUFw76haIJ34ugbqfuLSi
    ayCPaDSIEHkm7+cegs+y12zpnvoz1RIlG6IgrQv3DMrD03h5uY9OPpeuTcoa5tnUy+ckIu
    46uZLb6fx8B/n/qFQqRhnQfK7+4u5uAIx0T5s4LCcZDKFdAlEdIeP8h4p4spJhgobto/z1
    rX1HU1mKOJYmq+ZvxvAKQB0iiZ5hZ5l2A5C/48AU6rhlRuoOH5VXxQj9Q8XsEhdIFuoZzO
    i3ap+cCUIH6lv/x+Me1V0/E7KzobmvUSbsGnDKgUhRpZO3i2X64hJt0vcyMKFLkAB+n3vL
    Amz1Y1Wy+OrCOLQZWBKLCyn25v3VvqfR0rbloEpu82Dq5PI8mRiCsL1o7NWFApnvaMz8c+
    kUe3YlQhHW1e+QmT7JlopKn1078vtvxeELLFUlBH4Fs1jOFW4DcLpG+qSMtA
X-ME-Proxy: <xmx:HKsMa9zCWhx5mKpArHSLYCtqDvsAv_7atqnNtH8mr-2zJPVvZvgMSA>
    <xmx:HKsMa89hAZJtTTDNcv5XSBEu9NGLZknjo5Gjyf2rhT9PivchrnxBoQ>
    <xmx:HKsMay8lw3c3a0fuheTMvIwaO2Fc0X90NnEu1GdTThD_juYbG4zCBQ>
    <xmx:HKsMa7VSIVLLgUwgzGCxHHCYUqn5esQJy-PgDCbJ4iueZFxX6XPc4A>
    <xmx:HKsMa2gfrn_4xarvP-r-sWfqEByS-9uRtlDM12oWxLCCRD5tvqcshi-C>
Feedback-ID: ic4a04a9c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 29 Nov 2026 17:45:47 -0500 (EST)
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
Subject: Re: [REGRESSION] rtnetlink: a full RTM_GETLINK racing a netns move can return the device's data from its new netns since v7.2
Date: Sun, 29 Nov 2026 22:45:33 +0000
Message-ID: <20261129224534.2755122-1-kernel@cbannister.uk>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129215752.251291-1-kernel@cbannister.uk>
References: <20261129215752.251291-1-kernel@cbannister.uk>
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
