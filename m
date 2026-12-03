Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796256553;
	b=dl1BYX7bxXbfb6CfWsk0oLbk5rDOQ2j7ZjLAVp31fdDsK9GyDZnJfaVZYKpGny95SZmO
	 sTkSV9Z9Cz/nDuuMX2nRJDa47M+lcpth3SagZEpWMUUv83KgU3cZDkgxkVRCk6KywR3Qy
	 c4PnTEj0PqVZVav9fmd8l+traFkZclA+gPoySzju8RIGIHai9BNYvUi9jkvao+mov61Z+
	 QM6aB/9T9e6vMkdSrH6h8m15v2CK3/RJNBrNHEAQCMlLhxW4V3hrZBCc8+Vm1A01gbzz6
	 yGeZYsf+vO96RuDRKD0PJQ7uIcP5p21uENRUKubkqqoB0k4C/FKl/o7BRr2Mf7Kz3NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796256553;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Reply-To:MIME-Version:Content-Transfer-Encoding;
	bh=NV1gAm0PjT3RwiFgDNqfI/Gm0q6Ga/wsacfNKh/SrZw=;
	b=FiFvOWedK332Sil98wSFBhlwc+DVleows7FfE2dfYMXpT2d1WxA3xj75FETbQPvzWWcp
	 qpoqJJ/UJK1fU0rLDRSwuLyXLXPgnIWpo57Fo7jpdbpJH6IeDY+Ebb4ODjD9rfhOUh9bK
	 jv6EwhmK+VgwkYzX3AJ48OQKHIX+cg75AWkNs14NK3DR/f3caTXBhkIHbIaxHtPZ09nt2
	 LE9iwXEF4m85rPUdv0ViWoDR5lEl8r3ccX9Cv2sHEodIkQSVDat9RgfPJ+KHlSg8tL5XJ
	 RxqD4tBGxvEFyV4f055AjJwSysP5xHhsrD6u94C7rQ4SUU4SkU17ZNqUAqvH2w8VgQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=Dh4MwCEf;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b="niT/8+qJ";
	arc=none smtp.remote-ip=202.12.124.152
Received: from fhigh-b1-smtp.messagingengine.com (fhigh-b1-smtp.messagingengine.com [202.12.124.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB1D3606A682
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 00:09:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB1D3606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=Dh4MwCEf;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=niT/8+qJ
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 67C437A01FC
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 19:09:12 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Wed, 02 Dec 2026 19:09:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to; s=fm3; t=1796256552;
	 x=1796342952; bh=NV1gAm0PjT3RwiFgDNqfI/Gm0q6Ga/wsacfNKh/SrZw=; b=
	Dh4MwCEfp7ViIZZ/Jq3HxG/7bfbD2Zo8Pa2RgsS4TygM0yPMRw4oXIDD4rHteyBM
	vVJmxB1O/t2XLbOSuBt5wZkJG1Z0qlaaKh0MmQYcsrV7/zF0rsHOQBTk2Djjk0RH
	7Y8H/toP4b9Z+1WYFIqLWS9cmhqg+24Ne1bG2HuIHTQfudYxGy+gOSNjxyKAZNBS
	qTs0WN7emD2jBjnBR6wb7bhOr6gWD0xXr+MgCvn1J/K1cCmphX54QrcmyEEqnfLL
	YjFXyx4j2DkOgh4V9bLPFC35pLR9/fXEWIdP/0SrvRvAjaPmcIr9bEMY3mbYKU8+
	tEiPZ3nrhwspNa4MhFRgJQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:date:date:feedback-id:feedback-id:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796256552; x=1796342952; bh=N
	V1gAm0PjT3RwiFgDNqfI/Gm0q6Ga/wsacfNKh/SrZw=; b=niT/8+qJwfIYwu2j6
	WHcJoCbKxvwaQUtrHcFlI9XJuFhv4gAUwQQY7HeVskLfb5x1iEc8KiiGRnoHXcnI
	qiUtaq9TZ23YphKmRkOPN80jsHcTNEKm2NI4ZwnT+8FI8vasZRYeVlOJNFTfJTF3
	C1zFwuCIsCUCDQHPxsg50u2UrHT+Bdmv3dJE5f0c3lXHmL+ow62DE2FRWDb15gU2
	KQakpHtonob2mtqBc7g6P2P43LquwCEQ97gxv0m81S9cEKYwS0qT79lSqCEKluhe
	8WGZqbgR+zXGSZ6TEpcLHi7BEaX0lE6024Ure3VAPXnB1LDj4A1ZD3qhAqWO10JR
	trb8A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796256552; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:1mpP4Rgc2m4o1rld5xNPBQlwarfY7HZAESNqwpuvqdmi7Hs
	l1ATEEmtZFVnP4qkAiwBYX1+UfI+A46KWzdHmqSxyeGynw4q9/0VHTyJtGAAQYqN
	wwAyinxKl928mUUyVbH+UNpWJDDXQiqbTXbwKEhL/bxOE62Lyf/n08RdyKtrv9ak
	q4bEa8mPwfx+stIENS1i6TQeCLq20EUu25MVdz3EeYrOSWq/frj9OnDaqbwPiD4a
	IHAzdfZP3dYxu7z7SH0QdZYu82Iguc0Sk1M16mJiwYRCCIoAfKSrJZtoDEsvsnAG
	faEHp12nhJ41Aol8pYTK80KS/1dV3bZ4FXEDL+g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=content-transfer-encoding,date,feedback-id,from,in-reply-to,
	message-id,mime-version,references,reply-to,subject,to;
Message-Instance: m=1; h=sha256:7xrcn8dT1Q1IXvIvb2nAZ1sUw51xnNTcVfknzEYZ6Kg=:zAcMOia3jdBJ2JpnzDxY6bndjSqvbczPQzVv7Hw5mZw=;
X-ME-Sender: <xms:KLMQa1QQwdyJtVdlXitAA7HVRViRde_yykMALmACnPLGny7L4jVsGQ>
    <xme:KLMQa1uA7_5WhFN87WQih_7C5-zjlv-iIBqy2xHb74wlTw12-MDRUEiMbBEg90u_s
    Jh6noBZZO0kn-W2B7QM-iotQeqopeYHeh9dr-sDdW-38FzwAQ>
X-ME-Received: <xmr:KLMQawfUUXO6gfAvWvcyiiQr46flr2TRzwHS3Hl3Tqogo8ZRRf5F5fBqOigmcPopUSyWqWdNVFIq8C5kn720hz_swZAf2BE>
X-ME-Proxy-Cause: dmFkZTEAMq/5p/1WRmgOKmvkn7mcgudFjeEHvswPZfgi6AXMh+wWmWTIdxxH+JzmwTwo3/
    6KA+TEGH6RA+lkue5WJAtNmGvX3qpUBuj7NA8HC8ydlgi0uX0ISyMcaPSVwl90acrx1cC4
    aoyDrTt1OJWVYX7NSWf5j8blANog/53f9N8M0wKZ/0O8mZHaEClAF93gMZ/Xn3t8F5Rq9g
    INX+/rJBUHlmzOppiBdet0DPdQ//hZTCSsJl53I8WR4wOA2zeGnP+NQZahZRv+vWW1fVqT
    gSH2xLeNt4KNKFeDgzfQTdqYI365VGQBiLfTyNS6emZ1maRzBL/sxspXn5McsRzxHExZWL
    6yNeXUC7dN0J80W4O/VQop0gIMp1lhbHWvuVZDdf0H9bKfZbLhnzPD5NMitA7WagyABYXm
    e3FzXRioahiFgCGuhpkYxbNtoQ33Y/h6VnvHI2qiWx6iFsIBNwC603fE0eZYNPGs0Nunbq
    H2nqQz5w+ppRakvjepxVXpO0AHKEP2DlICD4weagcHSMT5JHZ017Ul30Z/XapoVUDtsDd4
    x4kyuA2tNHIt3uODYhKxZZzL3rxnP+K+fhHfjesTet4A43bYqk/uTlFv3ZwBBvMSVAPZPQ
    0iemuBJ+FwD0ZpqbVDK5KjeYh+PEJ7NXd9PnFZ9EvyUsUkDLqa7wFxOfn+Iw
X-ME-Proxy: <xmx:KLMQayISP4-ug2o5iq6WAD-2gaV3YoyrWSiEv8GebHs7AAM3vuZBTQ>
    <xmx:KLMQa-Y5onyG-2AVMmRSJShMxUCZaAI3TviIYGujo5DSyC_5V6E-xQ>
    <xmx:KLMQa9s3ymY2e48YYGEQVIHUpPFEL-t1W7A1bf0PglsrqNXsIPLDQw>
    <xmx:KLMQa7uTK-kdq1a43sCuHw8sgtKd6cyRBDjheT86R_NyQrrfaI44xw>
    <xmx:KLMQaxQuhDZBhdSs33sIjgv5lDFlpgoTGqIutd1TpAyui2IrKkkwwTUQ>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 19:09:11 -0500 (EST)
From: NeilBrown <neilb@ownmail.net>
To: linux-kernel@vger.kernel.org
Subject: [PATCH 3/9] vfs: only set op.mode when O_CREAT in vfs_lookup_open()
Date: Thu,  3 Dec 2026 11:07:58 +1100
Message-ID: <20261203000848.2986775-4-neilb@ownmail.net>
X-Mailer: git-send-email 2.50.0.107.gf914562f5916.dirty
In-Reply-To: <20261203000848.2986775-1-neilb@ownmail.net>
References: <20261203000848.2986775-1-neilb@ownmail.net>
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
index b1abed93d17d..f292d140c31f 100644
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

