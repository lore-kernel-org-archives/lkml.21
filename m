Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797475380;
	b=wdWnOd0jjuGvVQfv1txNGJbDgxK1QW8OOtUiS+BDyobz2ES7EMx10y8N4NZYUvXcTbaI
	 bYrLGVXn65qHvsQWebt251lPY3LWk2u6xvYXnciJVb2gmmnZxNPcLBGfasnYsU8gdXZmY
	 EKQDeLvBSUJ8phrRm5PPf2EjErFiDypAFkESNNc8lC1U7x+mtbfsLhyeSjJJv1saORoU+
	 ZRzUviMoq2rREBjUllw6dLoDoWzhFN9NPqJ+vkXO0KTnRa5ya4WvDLYRkeXuEDmMcToOT
	 HqQx4WyBD5q4Pw+iI8kQEMmM9CbXTwnHktS4pSgUtMOgBQQd0awedwPyWGa89rUSGjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797475380;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=ntsbsZpdYYjMvCoSb0WZLfjpMcTUO2w2/LaUL8EVFrg=;
	b=uxKLi28kfzyjWceRkXDwb/R1Ld8Rb9PTriE/mPh2aVgCI/M1mNvZQYVdLq9/6NJCyIsi
	 RMWmjqh1lccNkl4hdVQDopUVoBIyt7deh+7j4WfYEF8YIH/81A24hcfE0FRmpvuvwvHyS
	 zd9AUo1jrHjyeZIBx52MOHkeJ5lEbn6KBmE+jo8g9z7qrIN4NH+4XUvpfT7knjNvW7+/l
	 g8g9ZF3lDTJ0alP3n0bdQ3eQyxCOzULLo0FV2cZAvJKFXPOzlPQIcj5IBfeEYZss0Tw66
	 D67CeUNmUJ+Dhh1iPM52fNjDeVZHlnQAGc+Ke71fSol1OpGSWe2WW+ZELawNsb4JVOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gahingwoo.com;
	spf=pass smtp.mailfrom=gahingwoo.com;
	dkim=pass header.d=gahingwoo.com header.i=@gahingwoo.com header.a=rsa-sha256 header.s=fm2 header.b=W1qAKM2J;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="306WL/0K";
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B53D606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:42:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B53D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gahingwoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gahingwoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gahingwoo.com header.i=@gahingwoo.com header.a=rsa-sha256 header.s=fm2 header.b=W1qAKM2J;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=306WL/0K
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id 36844EC0236
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 21:42:59 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Wed, 16 Dec 2026 21:42:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gahingwoo.com;
	 h=cc:cc:content-transfer-encoding:content-type:date:date:from
	:from:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm2; t=1797475379; x=
	1797561779; bh=ntsbsZpdYYjMvCoSb0WZLfjpMcTUO2w2/LaUL8EVFrg=; b=W
	1qAKM2J259xCOOTjXBUPBEmrrAfvAwXTxHsxYatnKpzzFhxrX2y/eMDQT8V44ZDG
	10bcCkIkmtQ3YiIsFyraWAcEGBV69u9/iqfE+wNZXxpjYyDjo8zgV6YJy8QkICsF
	06QT14I+ArIjLMapiscTysy67q0+Lb0QSghGvuo9D0tug1z3LdBzJmZ59E5zmlzZ
	C/BANO6RFAZYzOfhv07x93YSUtgCR0YjunHA0tZDkvE9NSdNFtvWPy731OHc6nv7
	Tgi8GRdMe/MRORqbur4nIpEvzo/zSjWHcNKyuNsSJEV9YPJse4izG+22JmNddJMB
	SDhwrcseQlfg9xNoc0dUg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797475379; x=1797561779; bh=n
	tsbsZpdYYjMvCoSb0WZLfjpMcTUO2w2/LaUL8EVFrg=; b=306WL/0Kr6rJFh/po
	TfMWNzYZvLNNoo01Pby2rLxFvCQoPlmGvgUOJfXr8QTRiDUyqAk+LZbahgNvwCX7
	ScPSqEvwz8nRmQ9BLdOwntaQP4l9uGPRxxcDkBwCPctglhzihqPmnwri6L7k4WBy
	Bc2wwcdhWNYV3BfRuSY6IGEkTK38utJPSYrDT5QJYP1vB8hq5Lq5Mgvlh3/FGaAw
	cFITu++9RDu95REVte3h5zKSH9bb+NhP40quILWMoL2dXE6bnXzAr4W/OU+6rUF5
	AeL+/zjvzzmSCPRsBi0kRCovTRZqavYYtD3OCkDfpsI651IUc4N4OwoP+TYF77KI
	p+KyA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=gahingwoo.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797475379; d=gahingwoo.com;
	mf=PGdhaGluZ0BnYWhpbmd3b28uY29tPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:hS0O/RSKF75sTwnQ+ldtUg23n81QCV7AJ0v8vmB4p9TNuSG
	72ZctgpQedtJ/1VvcsdYf2RJtsGHBl6Txzd4ajhrXSRBsG09lBGR/CZNReXdPI8u
	p8bYpRhTIzODIQcuo6qipyLHA78X+PLkEyCUeNNN92YMBzyKMXFx8OM8dj36rsI4
	yqJfwr6EZ8s6JGz4mdb2C9sSdXmyPLML960EjpfU6LWRwcf8DjJnYU69V4ViK0uD
	w8NrJFp9jZ0BQH8zNwFgJZB94D9xOiTN17PzVcDksLCaMvmBbqi3eLjli3eUlFc0
	wD+MWHuu2X0C+Z/8iv9Qqg070jCAFB04Cy/X0xw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:KQHjNYNguDXczqKYGVygMAtOW3Gov4FsimhfRMbsWTc=:ntsbsZpdYYjMvCoSb0WZLfjpMcTUO2w2/LaUL8EVFrg=;
X-ME-Sender: <xms:MUwja_DjBSvIyp6k2ffAp_HJrP0scUy-bZlUfr4kRYbLAPesOrzmyg>
    <xme:MUwja-748a5MV8QHHLCI0ju16VpnO20al9Ef7ffeaVVauBDNm3QRTRbg2VH2mJPB_
    yRfPOZrbkwp7flvH_TnONKeCxW-5WnjDw2xP4CRTECNCP6gFmKvFt4>
X-ME-Received: <xmr:MUwjazEPFJKvA5M8A7D7rNFW-k6Ct52uTvTx9chDmVWlHpuKSdr4zBvpqacuTDO7Xx9KczT7KIWp0ZKlwKiYE_1uE057OE0YvJG6H2FGWQ>
X-ME-Proxy-Cause: dmFkZTFwBIBbTrXzj3xivXUhVMSdpliVCOnJFkNb6RnuTMBmCG6HowCIhuRkP/okTRtj7T
    xAizMa62nHXb6OSRqmzQ2dL9Uv0OkXU2hTMAiCZS/eUsW5WDCnn2UXqi5LJ9wEziBS+IDZ
    ZeW2PYNj6YYzaK6454jGEA54LB8PU1f4IQRrPHzBDPlqOptTNldd+a48+nbQ/A55raXgtU
    fVGaGrg0TaEavGqYQRgXpIWtPEdISTrHzm/LSZWFl4oPwNVXBac/Q4kNXBjKC5mhqv3Uql
    EHkPZkcDa6Hl2P5opLdEe7dgYKXZmn8eQ5X0TFQQ/d+Rzo9+xKsJA7K8edCLltMiMfMiQv
    WEO5zAAy4B0DL17IMBQkJVnHCpg27LIddiBXXkFV89o5m0RD/Pj/gu1XKFpguf7JS3OZwk
    szcidKRy9c1l9jrY+0JKmCRiXntnnCuCl9UNZrQR/80eOKbqfcwx1sjVUfc4VhjfZFKhLz
    ABWn7oSAv6fzm4B8zSyTd8EF4IP8Qykf0sCu1IGVr/JSzi+9HXqyqKh78UuwYzGtdnWbHG
    t8mAmdari4Mq+22yll9GUR30WArXd+Ind10TS1DHy0VFnefYscZ8srj4CMDJ0rmTJIsafI
    Mjntx7TgdvaCkJn0vNSABj971Yxx6OLzD7YBHNwxYBumBB8wtevJvDUwRtFw
X-ME-Proxy: <xmx:MUwjaxT8lPMClE6um71JZLKtaGQ25R1e-CR2dAuEA6djSAyEC1F2fA>
    <xmx:MUwja1dSBioVehDI8qbNn2VCIrTz4RkeX5hvyQ2hRc8zMGvRsM5bow>
    <xmx:MUwja_gCYZraZR0w-rALArg7nWVnRCOpdI9RnyAOxUQtdb2lNY8ckg>
    <xmx:MUwjawK2jmr13M8lojah-GgovkbrUN0ktnrYk3M5kd4ElUSxKVyn7Q>
    <xmx:M0wja6Jj0wZX2Rzrke2Jo3xLwyTiGdH0uo-m01kCqtbFqFn3cL4DiXIn>
Feedback-ID: i7a5e4b5f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 21:42:52 -0500 (EST)
From: Jiaxing Hu <gahing@gahingwoo.com>
To: Midgy BALON <midgy971@gmail.com>
Cc: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>
Subject: Re: [PATCH v8 12/13] accel: rocket: Return the error when a job of a submit fails
Date: Thu, 17 Dec 2026 15:42:30 +1300
Message-ID: <20261217.reply-v8-12-sob-2@gahingwoo.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217001735.3242899-13-midgy971@gmail.com>
References: <20261217001735.3242899-1-midgy971@gmail.com> <20261217001735.3242899-13-midgy971@gmail.com>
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

Hi Midgy,

12/13 in v8 went out with you as author and my Signed-off-by first,
over the new -EAGAIN hunk I didn't write. If you rework my patch,
please either keep me as author with a bracketed note before your SoB,
or take authorship and change mine to Co-developed-by once I've seen
the code. As is, I can't sign off on that hunk.

It also doesn't fix the issue: Mesa rocket (rkt_ml.c) uses drmIoctl(),
which loops on both EINTR and EAGAIN, so mapping -ERESTARTSYS to
-EAGAIN still replays queued jobs. (My v6 wording was wrong too, since
drm_gem_lock_reservations() can return -ERESTARTSYS.) The real fix is
the two-phase submit you mentioned.

For v9, I'd just send v6's patch 12 with the commit message fixed to
note the -ERESTARTSYS replay risk, and save the two-phase rework for a
follow-up. If you keep the -EAGAIN hunk, please drop my SoB.

13/13 looks good now, thanks.

Jiaxing
