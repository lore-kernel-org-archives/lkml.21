Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796191581;
	b=JVsZ+s9Lr9bl5vRZ1nxISRtf8oOzkXnhl1Ln24BQyL1J2VpRmbq5s1fmzuiHZ8DehYvL
	 d0+C8sPd/+zAnzs3K0YNkB36NtwcYkaynZePfaZZznCZAb0Cliv7/12onJectmJOZOjQL
	 w97zALWvvbnkulTpjXpi7mJfxx612JSw6An6NV9UYA6Qrsl7I8HCLxVPH8COXI/h+x4tY
	 LDHQ23t8rX6B+ix3dcwmWADyCuUuYhG50zXho9fumZ8K3DQDeAI9CLk+JH0Al/XFf7RPs
	 BsyF4D6P78pjOobJfPx1DnvyyGRTTn/0fAAggOf8jm4Cw/uboqTV37v2i2LHuUcHwLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796191581;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Reply-To:MIME-Version:Content-Transfer-Encoding;
	bh=BLER5iZTuPPx1rSAyMPPhbZIXJNLrzTFBZvK/q8AVKc=;
	b=m2XcR4HgzWfOY17wmJZYaWC1gIjBwBmjKZNUBNuDAEQkiWTCFjRNEVTmwGJOgzLp8Pp1
	 QeRntzmuW5nDXk9wGtTo7Ju0JC3aeUyBQcooGKrmNZejJ5UEDRADr7gxPERNiQSF8jKti
	 ZlQ9DXSayC8bue/RDrO260xPeTaXD+D8FrsZ4C0bR3BrjHM4dejnF2k4V2A52S9vTe3HH
	 PQtOWEg464oo3a235SliHEEcXSLCpgJMwBS7OlsqQBTyP+e5PvOLa7HYn3CfnZA0ASLNj
	 K2v0ghBunQ79aUNAoRsCt3w39y+VTJTbKJQ0GR94ZuJ5eR0+5cgEu95ecb00KafDo/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=mVpnThH4;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=hBDBUNRH;
	arc=none smtp.remote-ip=103.168.172.157
Received: from fhigh-a6-smtp.messagingengine.com (fhigh-a6-smtp.messagingengine.com [103.168.172.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CC2A606A32E
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 06:06:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CC2A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=mVpnThH4;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=hBDBUNRH
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 90294140019B
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 01:06:20 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Wed, 02 Dec 2026 01:06:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to; s=fm3; t=1796191580;
	 x=1796277980; bh=BLER5iZTuPPx1rSAyMPPhbZIXJNLrzTFBZvK/q8AVKc=; b=
	mVpnThH4wIzK+kjjINbQ8znwh21JU1ch+JaWlm9F/dNBl2zODiRrfgTzBz2nHMb1
	bTONMG5QcTBCXKkJRI1AoZBYKM60c9eWzDkPk8K1u/IsS18AcemgUlUp09Sc1FmV
	acwZ5R9wJp91VoeNFOaVw5eWmaTguz1JDT5dTijDD/iUnZ2Ap1jJSpyLnjYCVU/3
	m95sHkZMj+HQdZJuCfW9Nq1EqJ2Fw+T5ITfeBp+wmmKB8D+fycghB3146ekE6Q/C
	8TtDajVIinJWNHGZJnGUDSW/zC28u08rE4g/8XeLHvfFgnN13wBKTYi+P21FPxZ8
	NdeOTc7JkwN4Z8JiVJ8jvA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:date:date:feedback-id:feedback-id:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796191580; x=1796277980; bh=B
	LER5iZTuPPx1rSAyMPPhbZIXJNLrzTFBZvK/q8AVKc=; b=hBDBUNRH6iIVAGEpA
	xXDXHOopgTiYJrtKZviMKJQKxonntKbyQUMRyCwXeyAxxs0OmB7m83L7cCpz7/UV
	jhJogoemKaCGDekeAcLAnY6wyCsoW7pkz7bA4mShE6fjtpFT3+8nZqAstQ5cKxRi
	9jNr8nh5EKfnxQUIIK01VNUHaxSUYbLY4MiIr824dxewU2rlxYkUC0JLsrxD9ok6
	1fssuMtOSZlTtUwRh5JrpyGBRCa2xj3glz/tVRCOzPHhTW0XgF2dFMa5e+5hXJw1
	xNC2mKoA7XR7TdPzAwlh1REOQ+bHYlwwScRGVu9/SnqCewfh6gW7PxQovWpU9ba/
	LuvIA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796191580; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:yVUd7x42Fc6L2tKaeakcT9XfacoNeY2+nd/b6w94ONt/oBf
	Vwm8cMSSXxpvamNGY0sgqkybm0h49LYg84MGp0rrGXPKVz7vgCjmzaeEs3HeqVo5
	gmy3pNTGNM5o1JgDDWuoH1cMMSC8s8qpOcnJC2V8ut7FQSyXDoIf4d/enCf3kxA8
	9vhM8Lmx+uP5rse+tW4NCxEAwFnqUkZu6kUDo37qHsOAIh3gsj7P9yNTainB7Y7s
	z7ZVAmEcp4XZOOIu1ZyreJQJCpjnF4vIKhFp4WMZ4K+MgLp/6T+8S4Y4No8qyrVS
	xqtGu2n4hObXaoYUnq461rXq9phM1bIclPxjehg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=content-transfer-encoding,date,feedback-id,from,in-reply-to,
	message-id,mime-version,references,reply-to,subject,to;
Message-Instance: m=1; h=sha256:qA8n42Skie8wS5IXs6ixQzsPEGj1w4fzDnzquFEvdPk=:4PYG4mTIUeMMv3RwsfwJJJicUTQTgBZ07LKOAAVsJeU=;
X-ME-Sender: <xms:XLUPa5JgqJCbTG8tAPaSfiTnDMs9taM1lqJLDweNOqNYRjbkRrffZw>
    <xme:XLUPa8FerCcMoKqhIY2IyC9O4gzZz7ZtGtB3mVKPE6YV2Wg_FTrglKDwrYE9VpMtc
    2-CzrtEBaIjEKRLQpD38_-yZUIKSnWD2SY6h5QGAV7uzpyONkE>
X-ME-Received: <xmr:XLUPa3UplPXCRwGsLibtJoylGl_dJusf9XJqFcFdkiF_-BrVQdIsUsmEyW-Ipb4LAmLudFIaVnD9Qsf2E3ZW9SyqGIjNVOk>
X-ME-Proxy-Cause: dmFkZTGZ3lt220K/B4n2r84XqZOqOjVfjC/YTKUm3PBvRK7lHae6tL5fhHPHqOXOYZPhMx
    /CyrBlhnirgDB1v+8DG8+3MZ6HToRvryBePyE8sd/h2caSjeMd5Bj0vfE6I2UA395yhbDK
    K5Ex3mPebPF2KDGBdM8VRomyEs6i0wTgPFUZf3awS4z2M9FBhvblJaG2+PhphO8Id8vJVU
    epSEfSqKRfLtbmjL+gxk74WgAFdZ88349h6hNwQxbncbnqAPMCQR9BGOIPPKlBZk9qltW4
    usHRAZJbigydiaeRVMl2yvguN3n2FDoec3/xoXbJZzPvXi36hcro39EdD1ESqLLzLmjBtD
    Ree1/YBO4VhV8ulvqvxkK9dzu6M+qdQKDeTuto81gb1Ly9SetIbQgMwMvXfptWr4QQ6A6Z
    s52tHN5OYcrZ/01VD6Ln0lEd2WyW5EMtWNEXOA3qDdi7ERk1WYGBfMzTBn9P+w1G/N+3tE
    lmt26WnAq9ccu5BjRjw58MJ9rtNbdamD+xR0EnPcO1xA5LYz6hgzloAm+wbeLrzzNr1OU+
    CRWCR+obLNoJtBlC+Va3Tw6zbzgnjPzpAxzXDnB06pKJXwpFYgTbJWRCuKPOE18YxcTxZT
    2dMVZLhpKoECrFzlluvogezPOnOeSPaYU2dGdCYW8w55L1ueMxoRToH+2k/Q
X-ME-Proxy: <xmx:XLUPa_hFpsO6iGKslTjf0550b861epcdh8AsmDyo0s7GIVrzjumOsg>
    <xmx:XLUPawSQbeLWFXM-f7u9cmm2chKmOuqZJWMHSpOmxprvsSMHXrl9Lw>
    <xmx:XLUPa6HWZNWM-32zylq_vaQfafdlHne2F0s_vuO4uqoLd006WawLkw>
    <xmx:XLUPawkSL_4yZ3UKyOJ6G1xLwFDNvhiJip0G6RKH3ZXSfgVLB2Js9g>
    <xmx:XLUPa2oDGBD0pRccGRt2hS_p7QQu1JNtHXzE2K9NKARGG4ndUvkeY0o3>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 01:06:19 -0500 (EST)
From: NeilBrown <neilb@ownmail.net>
To: linux-kernel@vger.kernel.org
Subject: [PATCH 2/8] vfs: only set op.mode when O_CREAT in vfs_lookup_open()
Date: Wed,  2 Dec 2026 17:05:02 +1100
Message-ID: <20261202060607.2627366-3-neilb@ownmail.net>
X-Mailer: git-send-email 2.50.0.107.gf914562f5916.dirty
In-Reply-To: <20261202060607.2627366-1-neilb@ownmail.net>
References: <20261202060607.2627366-1-neilb@ownmail.net>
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
index 64ee0f7ef421..bff4dfaf6721 100644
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

