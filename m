Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206681;
	b=WFyqBvL46bxhtfVjNInHUeNETaPq1YaWpGgbU/ajcxTvcmSALd9r9+IV2KWsA495GqO3
	 XYwmbVlOg/00DkDYkkuQ+d5rcK4w+Tf+/q3IABQRHLcuLA1igTNFCCMPRQ6XJMnnjmYb4
	 goAyK6gTv7seR41ZTBDkhUkYRa9cJ3Zg7Id+c1G8uUnGz3b9bttxgQxk6h1SptCUwdZHn
	 GGuz24bNQcuBHMhk3OVyLs5e95AlsAvAt6LGFcwqvoxEr9Twn5Rc1o65ZIuD51erGNnOV
	 P9PXaJblESxHZfjXcLofvJSgBcCbbXdK7f2YUdnessuje8Qmb7TC4r4xJBn3RGHGm/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206681;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Reply-To:MIME-Version:Content-Transfer-Encoding;
	bh=ZCLa1A3LeBbzPbWJZwBAekvA1ne+/WJPHcmesfBzp4w=;
	b=LqcduktBhtD0F4Sv3FjeKdKEmEpjRkd9z5vbKIBiEadeSwGwrm1zFmfNY4XlXo1v34dH
	 Q0fQ+DihOjMBEGAVHSOrP1Oykrd2DQSJWKn1v8HHv3hRpbLyMuQMBxcSRLAI+8UUqTlDK
	 z95SRscb6gfE6erbJhyNvAZ6ZTbGclKUt/Oh2V+Bj0q4a2PHa3+iO+I45AYg2Y8KsYFKj
	 Dw6eRenAKiN2YqIev3A1LmDzD93e3hUvR4PRnmtvgZRGHc9JHfkbBpi/ji4UyG6hhrzaa
	 xOpQc4ZnnKMTR0JsVGfKXodIabF2/mxUp2/TtEeYUr1ZpKvF1Tt/FinKORKlJyDMzug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=tm8meC8V;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=yBy25qGy;
	arc=none smtp.remote-ip=103.168.172.159
Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78760606A327
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:18:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78760606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=tm8meC8V;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=yBy25qGy
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 997D71400165
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 05:18:00 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Wed, 02 Dec 2026 05:18:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to; s=fm3; t=1796206680;
	 x=1796293080; bh=ZCLa1A3LeBbzPbWJZwBAekvA1ne+/WJPHcmesfBzp4w=; b=
	tm8meC8VPCJGlPrKC9rUagK+tNycbgRfUt+Dx9BPxKcZONDLgNDMlpev9pURMSPG
	9df4o0e8DcAbeKCVvJaHKy1I7LY7BdNiLU0ces+dAcjIdfj7T4AcPgVDK/9tnvvY
	TIrZ6V9gPxyxaTRvMGE1eKEqqyPV0vDKp4R6SWHTBhOgjlavRw2ZZFGfIf3Rh/kS
	t3dhQ2RHC8NxY29ABVy7ocr7FPEhHLDLx/+FxHRfrNHCYND9WEudCon2t7Pu+B+0
	hxkZ9rRX13k6jzgYHY/Sfql/UTB0VUbN2cfbAzSDhqVKdc1hoJqLIdxxVU5UQzwy
	2q/eM06Ur8Vr6DU0iNNBOg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:date:date:feedback-id:feedback-id:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796206680; x=1796293080; bh=Z
	CLa1A3LeBbzPbWJZwBAekvA1ne+/WJPHcmesfBzp4w=; b=yBy25qGy9fHZefYxw
	IvkBbx/Z8yr5E8VZ9oXJdzbCkc7IDYYIKYYvs1oHsuhHj9NMCySbsExlIkufaYIo
	OunRxVHqmUP/iA423WrraHa6owEJ8UR5qgF2HezoTA10Ok6MWh9A0y7WFwKjB4oV
	YaJAzufK8FzCZPxVRvISAlqXuFXTQnut2+R8u2bcVFf1VyAsn44PHhTmIt2Lou/+
	LQjAxGhRKWwx4HCx38xCilowhX3t8GEJWs3gzhNoGz1j4CKr/7QMgVO+z51mqKn2
	ySnqqZO3Qj9GBx8C5MKcqOKKPq3UVqoNjX3vX5WfSyHzhyG3ASOUFvQH0acFdren
	OaYEw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796206680; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:m8Ym97XlAMtJjdA5GO9UaDNp8iQPpwLpLTazVvbtWCoXAjb
	0Erc/ePUtbFJwGIgXMicpM07cZHYE+rNPiyzUe4/JHqd1tPit2krHiMxf8Ds2MwD
	k0Kbr4PB07Mr8FGPpX/jlYXSwKZoI9zQ8rT7XB9omPKP/HKhb/Q8PSjzzDIzeGLs
	k0goMoJPgTxY/2HDBJONXBGjk/dvvmGaYOwMNYLX2BBb39Rs8G+DbSFpr5vcHyw0
	Ek6hEASP4un68aCgrHJSpogDEe0VqkliIHsKaoZUPEvL4t52Zi3Cj5C9gqhBg85Q
	gPWRSJrvsqy/42rxmTmQSDPLjneGwSqI/om/DDg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=content-transfer-encoding,date,feedback-id,from,in-reply-to,
	message-id,mime-version,references,reply-to,subject,to;
Message-Instance: m=1; h=sha256:bDN+JrKV4I1M1cjrtUgmE/EHkaM39mf1+nKXpMyWwg0=:qc6p0KgzMhlbEF1kk1NAS/igj+33Dg71RTSZQisfWv4=;
X-ME-Sender: <xms:WPAPayNEWisQrocHQ7NLqpydsdhODKiDxSaK_9rtthp91xbTgFsMmA>
    <xme:WPAPa36Jil-RYiSTYCjpTxxeVZoOWKCmeNpua9h0zUSBTRNZFCgXDnaNXY-Z6CDqM
    VRD8WumbrNINm2djkv9djQ6sH9abyB9dDQNsGc5kdJb_BVNuQ>
X-ME-Received: <xmr:WPAPa-4pzqXtX1rHgGUo5PdrmTau337dtZgZ9RfUUUZL986E2tj7iOApowEwrS06rP-rbsCsDxJpgjpojpznV5ErOvhY240>
X-ME-Proxy-Cause: dmFkZTFqZ7OXutGOmbGmLEXa0AfsHOFsGnlz6Mo4NFh7R2WleNJp2CmO0mwmTG/13Sw4xz
    Ks5km9mX773/W0D7BOEISOxtQpEFPxMBErc+2tX8Yko7qrUeA1nHfkrkOeJRiKRM+3K2pv
    Jfi0OiLLPzWa04oIGrbUDsmkz1ygYozIh/qQFzIOXzyeKTcrsNwT4PvTehOuFX2LN79HXF
    +fcyu9VhWh0Ehm01ihAewME27+dWPhmq59f1B6FlwSaKftXkmNYIkLznxTo5rLGDKIOmTH
    ELV8SGPv6i50IOVl/M6BggXHU2kd0GUM/s3nuggflo4vB5vpOUsLNzZvp9jVupMLY6ypl5
    VJg+j1rj/5F3c3NvnbMsyf7IU5Pq8E2kPZDvkW/CywJqxzj/gDYrhp/k6wQFUJFRnX4Nta
    fMqxzKqT088CH5RbDyzkRH9GHQWMWORt0g0R2LRzwCGpR7l9zYc9Zcxu+tlCYPU4C8ddTz
    3dHYpnHBtSJK9x+jVeAKHzbbJQ4bzRGw5SB9vuwa5dmQsuLrST87VaAEBkfUU9b6MDjzKX
    wi7Ega5IRuOZTwHA6xYqtOTW66yRZGrsjAygvlJgl/5yr1RCq3Yi130me8u6+lE/V86yh3
    c0RuQLh1qujxaKFZr4VzZGtHYnCMKePNecdgZWT85Soti5A0QSGna02vrqwQ
X-ME-Proxy: <xmx:WPAPa30vUUbHxyGzd2E-ob9y9sWZ75i3Pe-KOv-97PPIqqz4Ir61qw>
    <xmx:WPAPa6V7nK_uSxqYECy2FJn3YKpk5z2_fbE_2Ce2UzUphpimhk8yuA>
    <xmx:WPAPay7QfTBIi-CiSivXHG2fKJcu77rmWItbge9qRhGPL8dSOo2Wxw>
    <xmx:WPAPaxIBAozAXaRH9cO_QLgV19jgADnaKXjq1DwsRhGQDfEblqN1pA>
    <xmx:WPAPay9YlEM8GOe_R-UoXwtdoUaJNXntttF3FNqVtubp6eWUnMc2Dxl4>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 05:17:59 -0500 (EST)
From: NeilBrown <neilb@ownmail.net>
To: linux-kernel@vger.kernel.org
Subject: [PATCH 2/8] vfs: only set op.mode when O_CREAT in vfs_lookup_open()
Date: Wed,  2 Dec 2026 21:16:35 +1100
Message-ID: <20261202101735.2750150-3-neilb@ownmail.net>
X-Mailer: git-send-email 2.50.0.107.gf914562f5916.dirty
In-Reply-To: <20261202101735.2750150-1-neilb@ownmail.net>
References: <20261202101735.2750150-1-neilb@ownmail.net>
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

From: NeilBrown <neil@brown.name>

build_open_flags() only sets op.mode when O_CREAT (or __O_TMPFILE).
Change vfs_lookup_open() to follow the same pattern for consistency.

Signed-off-by: NeilBrown <neil@brown.name>
---
 fs/namei.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/namei.c b/fs/namei.c
index 8bb0af984d19..cd0ae03b7673 100644
--- a/fs/namei.c
+++ b/fs/namei.c
@@ -4767,9 +4767,9 @@ struct file *vfs_lookup_open(struct path *parent, struct qstr *last,
 		nd.flags |= LOOKUP_CREATE;
 		if (open_flag & O_EXCL)
 			nd.flags |= LOOKUP_EXCL;
+		op.mode = mode;
 	}
 	op.open_flag = open_flag;
-	op.mode = mode;
 	dentry = lookup_open(&nd, file, &op);
 
 	if (IS_ERR(dentry))
-- 
2.50.0.107.gf914562f5916.dirty

