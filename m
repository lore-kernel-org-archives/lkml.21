Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796457769;
	b=htWughwyNutRHrY/Is8fGPyLxmOyYGYHPxpogYFSHEA5KOWwgPP4fLic1PwyTBQ0FJhJ
	 Cm5Y0aWY9I+PShx5R27WbFQpglbkCx+9DIVpU8Rn6lkGtaqGwZcPUpfuSbF8FrPh66Iqh
	 0eSBFdywAij5lz+t+ZY6MU+AKyND2rrI1Fx9QMEdFLgbgdovpVy3QSci5l4E/Umr5RemQ
	 +neFK3tluG3ju9UifQQA0TX5cx/cKf/+vMV+mLdH/oFNbJMyHqAe94iwQ9x8VK9O+BlsS
	 /Chu4NjgP7tNacWGGGjSdvK5dECzGbPuPtQ0elDAtayc1UYQNC86kRfrxaz0ZR7urPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796457769;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VzxGbHjj8VYDw3wYvrQ3SkvNC80IqOayUEK6KJ9Lh3I=;
	b=UFPG2Y04FYXYLrRm4u+Jxq3gLHaP+A2RcCDqGjserQP0sXIeI5GHrDk5B1x+x1yfQ+Om
	 172tOCyAcMtGy6dG7BkhFeUR98cVTjtDfsJMLyACXRzS0WZiuFYc/2gBsyYU+7UwVHBas
	 sj6oCKLidcyVf3sEDMF+levXSSkReO2gRub1SgwxPK+KZwaqu0PHK2YvmviAFp3NEGadY
	 eYpMobGbvzKMVOU9ghIizyTFMQyOQxYTJlMyXCMQ6siLO5bO/O2rx8s8VXJLgSxccuY6u
	 Rr13zZSs/Hfi5w+t1MzQqPiek2R9uhl44kF2MrntHksfTAsC2Cd5dUYcTmbU6LdCx4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sakamocchi.jp;
	spf=pass smtp.mailfrom=sakamocchi.jp;
	dkim=pass header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=idQGRbzh;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=osClFucF;
	arc=none smtp.remote-ip=202.12.124.156
Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1F27606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 08:02:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1F27606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=idQGRbzh;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=osClFucF
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfhigh.stl.internal (Postfix) with ESMTP id F06A37A00DD
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 03:02:46 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-09.internal (MEProxy); Sat, 05 Dec 2026 03:02:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sakamocchi.jp;
	 h=cc:cc:content-transfer-encoding:content-type:date:date:from
	:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to; s=fm1; t=1796457766; x=1796544166; bh=VzxGbHjj8V
	YDw3wYvrQ3SkvNC80IqOayUEK6KJ9Lh3I=; b=idQGRbzhziWVKxx5HQw1gcF7jo
	yLFI0tIEF3Rncm3QxIipmUeWiE4wMAUh2mYVekxZp4vd9weTUqgy5GQFqgQQU+KB
	picmBuc4MY2FkkT2J7c00QOrjUWnShtvdERuJOHcZNupNNztFqpEkJWzl86rCNDY
	G5oU8g022yOmGdFErj/bFoT4v17F1ERlprn3MJ9BB2eW0jrs3ZhNzd8R/eMoZlhH
	GkRzl+CbmmqDIf2f2QzgoCpigOEqeLwxUyz0QHqJvQHkBmHICeykudfwqxdJa473
	UyNBYxvfz7zzu4p/2kgZFnYCXw2vY4KX5HgGRoBev5xjJTzUGxuWSiSP8/ZA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796457766; x=1796544166; bh=VzxGbHjj8VYDw3wYvrQ3SkvNC80IqOayUEK
	6KJ9Lh3I=; b=osClFucFXEqDhS0kTnyPLprxENO3ut4zfZjkVAor40Ii0rsjeYU
	0A8y/ybVIu0ukwhLsfOsgc8oX5rUr3bPBEwpGTV7Ct91LbqgTqL2OUm/LBj2U55c
	LEo9d9AUtqvf0y4h10sWr9yPUX/uz2QvQ2Uw1v2x6ZD2j8sVsv+7XEBEIo0frD1m
	yYpnN5pVOYBuEGgrujTqQB1Z6QHCta/FTmc5t92h1ELYORAOVOSLn1TDq86qQ7i8
	afOHA8VjKxvWG2zfjzmEF/tjuxbh21rocBkeFvUs2YKjDPiVzVHB4zF59/Kj9o2L
	EFcSg2WKG1X3a7IY70AXsW17xxrSUGE2GWg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=sakamocchi.jp a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796457766; d=sakamocchi.jp;
	mf=PG8tdGFrYXNoaUBzYWthbW9jY2hpLmpwPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:EI70bFWUj8k1r3ERyRLFNBpyeBAzOVasJe4wwz8KY818B0d
	JrtbFo80EB9UdC4yRRBbhIa/XMPqlqkf4yrq8MVqTC5fk3j04EM2jlpOV/4gQjCA
	8XBBRm+WQ2yVaJXPp+C4VbH2rUiEUdoFxdCkyjsU3AosiY2DSOydTKW3UHLWyu+g
	j1QI9wWisHrYA8ABpV6tGaUzNVBbB8Mv4Ifwh2Y+8pQbF903DpwjUihiehwDQBQF
	6Qbk4OBf6fPD6WDIJYPXx3dvVXU2cAUdL1+lGJ6Jw+0NwlEQxlLAEv1+Ry9hAnzD
	Wev8V1m03tc5ifGEa2F4eN3SYmE+SYhP9M/Wc+Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:qgcOEcI+W3H6q5eMwODbCq3ydYDCtkH/6xL3ePwCW/U=:bJZZIqq1GTDH4GfaSAjmWuRIF/cSWW2EG+XaDglL32A=;
X-ME-Sender: <xms:JsUTa5ZgkT5tYCkeQaA3unn-1Uc3vlOVE99cGu3UiSK0YkxZUaPKoQ>
    <xme:JsUTa-Usz4akkyDi_HdIex89VzXJ9kf_BJcHpehcVlvqpR9pIn_DNFj6O56Ju7fkG
    Tmzd7JUMUSjnWMA8totJs09lOvWnqi2CsP6iwjjsOPmeYe3wFkU1T-k>
X-ME-Received: <xmr:JsUTazhZbmthX9FTqyVND4kpa5YSucwuhiakVhGPfPpCORvIiXNCfJ8yKBShiPyXGst3xyzniEBB1j2P_W5nL_LF6RdMc6zqFEFYDA3teCADZA>
X-ME-Proxy-Cause: dmFkZTGX3oMAzw5zAFm4ucwTO5IR+sB0Dq6qk13q+XcmNS44uti5VqC0xK089dBo1V3MdK
    JPePte/P/CrfsNOoaGNgt93sWgtWwkIfcNPTLt49eoD12QdfcSPoyeeL9xCb3Ox+hVe/ed
    /PeY540K1VARF8cKUnPjRSSgWCuEjlg0LeTfjprZuhzkPw2E9dmKJpC2T/7lZeBp32mLb/
    KVGaq32yi/aO5F+Gbcu1on24xRgtSYHjPqGKpyWCWPrcQq7o1e5cc/IFbjVidKMxLHXel7
    diOthgJZUX7e69tfJa5gHQC4gQh5lz9NSF80egwcNHhXwTQjOYkuBmFYm36P6OwGLnUJb0
    T1MdL22OUNLl/thX0Vt36O6Gw/3Fx3Vi7WD1DTQR9ZwX0P8ppik1hO7VaZGVpaFjHJHUi7
    1geuf1J0b/j1wh9ZCrZbxN53D9ePj/hvm/TTN09QarsyvTIOuU353A6Th15KmequPUBW1B
    VlsvQX3fTzWj+m79gbSkU7ulCozxTlLd/q9Kfi55LmJkBxn+U0GBO0WSywBbjEBJ/CSoRJ
    5z02HChmuMKxjjw0HPIWXQ4PQhCxwyKvJthrZ1rGUW9OVX/zovsWpshqQkog+884qVsCX8
    0ywsm/m3xlXAMD3fZHtcXLza83Ti0HZ4soXFhLGVgwbo7X3xyqyFAwz8Cq3A
X-ME-Proxy: <xmx:JsUTa0U4XE_PhTya1biXYgjeB00DS_BcURAtB9yTGn9okbmFXxKjqQ>
    <xmx:JsUTayOmAjZqv3nH1_s16uiauOHRhqtiOC8iJ9eruVZietDZEDe0-A>
    <xmx:JsUTa4YmepRdOZdfc3wyBoCJ5_4Povus4p8TOS50-aLzEvC7-Aex1A>
    <xmx:JsUTa2rTpOJ2UPf54qTB9u2OSj3wpN1YcnYQrlQ8oP9rPrGIkSHyQg>
    <xmx:JsUTa2N6eXPXinExkp2lbvJGHdTLLyC0C-jc7eE_25yGGiH_dOu8LnnA>
Feedback-ID: ie8e14432:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 5 Dec 2026 03:02:45 -0500 (EST)
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org
Subject: [PATCH] firewire: core: use macro instead of magic number for mismatched gap count
Date: Sat,  5 Dec 2026 17:02:42 +0900
Message-ID: <20261205080243.73769-1-o-takashi@sakamocchi.jp>
X-Mailer: git-send-email 2.55.0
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

GAP_COUNT_MISMATCHED represents a gap count of 0. Use it instead of the
magic number.

Signed-off-by: Takashi Sakamoto <o-takashi@sakamocchi.jp>
---
 drivers/firewire/core-card.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/firewire/core-card.c b/drivers/firewire/core-card.c
index df1e25548a5f..9b0a3e71a2af 100644
--- a/drivers/firewire/core-card.c
+++ b/drivers/firewire/core-card.c
@@ -548,7 +548,7 @@ static void bm_work(struct work_struct *work)
 		 * may treat it as two, causing a gap count inconsistency
 		 * again. Using a long bus reset prevents this.
 		 */
-		reset_bus(card, card_gap_count != 0);
+		reset_bus(card, card_gap_count != GAP_COUNT_MISMATCHED);
 		/* Will allocate broadcast channel after the reset. */
 	} else {
 		struct fw_device *root_device = fw_node_get_device(root_node);

base-commit: 33fc113b2ccb4e34a504f59d0af017ac313ddc8a
-- 
2.55.0

