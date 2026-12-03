Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269883;
	b=k9ec/fxzLeYqvQPQCSRnM+7DCPb7sUg5m752CPOKWOEVO9Cnn8moF+WyX2cirzM4VsZT
	 kApBCZ2sz+/z/8G/+cOAV4nOEqK6bm8yYOXREQreVPbvd7CoT264ye3HsVrLI/j7+B1y4
	 d6QAxNozUwbodTu2Bfb9zzh8pcqQy+tEfGKkBAdCJr7Y5TW56Jax5leGtiLIo0c383wC1
	 MyJrPVyR2UC5403aXVTJ/TlJUK4U6QgYbxG/0P+1Jum7EDooFKoaB3e27DZKwjjJSrEtZ
	 VHcPmYRXmzjm4KeLVJgVXd5DfEwTwgYIArxMN4PPlDL2+QHQqxl+D9cFL/hxNudtrLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269883;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:Reply-To:
	 MIME-Version:Content-Transfer-Encoding;
	bh=g7VRJ/E7hzsLnB5ZVuqyHceMngHu4jw7sJJ1Txhbf9g=;
	b=MjQroluIDNOo9wOqDKjqjZxCUDdU3D4NrH8Zz6Z+qqMZuUV/J7MuEKQYD3nnTGPjv7uJ
	 Nrb1jL9m96rWZlet73hIaExhWpYYTVko1aMZDb/D1DjDo+/af+JBKtluwFdOi3IvjdYh1
	 9yI2T8VqhAbqsJQN5GkxAtzWn7SNWVUcCT+5407b+NQQa4tFCe68prE1TX9OGluKhLg45
	 hdJ8h0PujNZbCDEhkr3HxGrn8fE6MopHAUhhvZVdUglSCEL6xlz7KcyMnqs83vERwENV3
	 /Y4kxTxCOlRvnxPJQTAlQugG14rMQAkQrf2byhEo47b9C8epdkytnZmfmJV6YThp+sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=VGPCoHRA;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=2nAdEjUg;
	arc=none smtp.remote-ip=202.12.124.147
Received: from fout-b4-smtp.messagingengine.com (fout-b4-smtp.messagingengine.com [202.12.124.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DC60606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 03:51:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DC60606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=VGPCoHRA;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=2nAdEjUg
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.stl.internal (Postfix) with ESMTP id EA6B41D0000C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 22:51:20 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-03.internal (MEProxy); Wed, 02 Dec 2026 22:51:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:reply-to:subject
	:subject:to:to; s=fm3; t=1796269880; x=1796356280; bh=g7VRJ/E7hz
	sLnB5ZVuqyHceMngHu4jw7sJJ1Txhbf9g=; b=VGPCoHRA286hOTFJJy3fUfZO3t
	BSzW/F3OeYqaxHy1xXoKzsr2kl+dgp99hlKcLL2P6NeEeiW3UY0wBJ31Tu9I+g28
	kzTJoIkWcRNI75tsJWeVpsi3sIVm98iZVjyRXb6KkOuYFT6NvJ4Xx7+qmF0SpNEa
	bTtziC0FQc8VjDSckusYFGVZpg326fINzxUDtibPVcBFKBcLcwghkAKPyR3GUcQR
	L/mVWeNOH5Qh0jNaZCGUBJDC5hXVenltGsfVvG/tIH/fuK5OQwxlsdrKBznP01Oq
	Ifp7kZm/Ynx6t2cmRQqsJcddbVQN4gpJBavvnPFm9QL8m3OhZfKY2I4A/l7w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm3; t=1796269880; x=1796356280; bh=g7VRJ/E7hzsLnB5ZVuqyHceMngHu
	4jw7sJJ1Txhbf9g=; b=2nAdEjUgfIvDQtMlYN+E/K7jExuNK3WlGK5QLc2Jmxr+
	1cDDuiZAAuJTl5azKS2RzFF5B6vEU019xailkqf8H5SQmRN/EE+ZzfGU2vJP4JCH
	5Hj35OWArKpHU24v3DyesBXXUjiHBjybQZmQ5j85MLzqR8zC6mP2SLMdZ+5afWFI
	fbef3cdyCdKkwRji6Yy1Gt4v7xFl3QyUILt5ECQ4VvYBRvIs/tECcDmx03+cA5w8
	cAYq/srQJSnrGmXF9+GLPrnuQdKSQXE/h1UoEXNl3ZnZJStPGWbDwOsDzQ0gixk0
	U8qltn6CK1KUGoICfzfD+4LjWyezOaUfCcMua7OJsA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796269880; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:tIY/CiQ3qdC1nKCbCzQ1SPC6/pf9c4vsJDlEkHPE9Du38nI
	rmUULcGvT329wC2X04qeixdKeuxYn5uvP5J2vOjOF7OIF4g5AtzQwzsL3YPUXj1m
	d+IG5CpU7dED++pJyi3Avh71ej07mMQ4Gl2XrTtnZlajVZcHEC9HEb9mqQOy1s7U
	m08jrj3fX5j/v+rYkm+rbt51Bfli0r0/AE+KwC1oJQkhDxt8QFj2CqEmQEBmcekx
	zPMnSbNEcLTrIZJV5QNljh92GnKbMT9Az65Dsij86kbCRly+iYnLyXXjGJsE81YD
	q/BpxUBf85PEfESj2kvubH3i38bIoJzLDCE99JQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,reply-to,subject,to;
Message-Instance: m=1; h=sha256:J7dIMyPHLgfvWoJP/D0m8kZKlccxIaz05EOy9wY0a+8=:qq6OiLTajPFQ9yvcIb+3NCPPn5/sHL5J76EPDsl3d1k=;
X-ME-Sender: <xms:N-cQa1_gf1aFbvSbc2h-V1LJoxKLEfpyNcR_fXDtzDs_WL6sbQy6Gw>
    <xme:N-cQa1hNza6w9zELPonRrZSav1MvoBESXl_QjFmt2AvQTLGRh0PlTIYVqZRZyoYaD
    sF6RvpX_QdwK8nEx-szCL_UEko1Q28nSQbylMcMuzQEfvoJTCk>
X-ME-Received: <xmr:N-cQa-Y3WEY9bi2mSCpe6-C7GwMCTTrxQG71Y8jntbxw_mOG_8R97I8USvbMMUtxwlgpuju-FDHIJA1WRJX9AEzJspDS6jQ>
X-ME-Proxy-Cause: dmFkZTGPpfqY9v/UCa1vSUv97d3V2+NE5I685axzF1w/7wKEbjIsjYSWx4F+TXfcx6Tqhb
    xrnrL8n1kuFI9miyZ9lcEz0lJdIfJpawS0gA+SD5TgLd9bb4tdF5KR1EKoBUWP7LUvj0dW
    hA/EcYqCqAmVAr+sjl8D2bMeCy+Ue3MLsv0uNv+/0W3bseJLcp45U5Jla68dJDrCiulepz
    HhoIOnxMslhWOa322yfyTb9T8XQQPTRMpGGteK412jLl5k38pWwOcK5Y7azFmnHFyBm8Bn
    P45ZjZxihfZs6ykj3qqbT2ygqJJaSn2mQpLqD29Kg7GBiPF5ehmHELe9SyafxsGyQDyNHK
    kVzbYt5FxK8y3634jg5c8Efw2eiuSdp0TlKF/hpzp86beXUWVxKqpYnKIxBZkKY9CUlIwY
    lfsJfPtndoqbbm1pCCT9m0EVox2bEkDCrQQcs6hY/S5w2QQtflObl48GXnlU2fylSA1QNl
    y600i85t57En0TYYO2Yjt4KQeHP83Dcj5HPZQtgPQfb6PXts4QpHU7pIRHtNiFvfMIJXch
    zap2Rmyneb5j0DPDnsrW+FdTXAVmWd03E2rEEt8Bge5DvAYaIRZmapOWT2w5U1nL8+TW7X
    5VnUyaWWol7QowO+Sk1wpNEn61laF5quVg1++XLIZqho/Nf3IoTDbTXr96Hg
X-ME-Proxy: <xmx:N-cQay-ufmQzzeDiYXG4mHrGiPE2mZK2LkKzjq2NpB8Ya0LnqZpOwg>
    <xmx:N-cQa4P6TDY2hcCOZKH7xcSjoyjUw6sb849U3G82vQOC38bc7Ez7XQ>
    <xmx:N-cQa3Etm_2bg9IW-jzHIseZoSnFIP8uW5JmI9ynphBppeWvD4Thag>
    <xmx:N-cQa-zsqhGMWIPnpwhw15KxP76uUa_-UgCBbRo7z3l6Ypv6hGUamA>
    <xmx:OOcQaxgRStZ1rdyJfm6JK18PVHul4u8wZH-VShmdszOF2j-gBudW6Yhh>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 22:51:15 -0500 (EST)
From: NeilBrown <neilb@ownmail.net>
To: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Jori Koolstra <jkoolstra@xs4all.nl>
Cc: Trond Myklebust <trondmy@kernel.org>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Amir Goldstein <amir73il@gmail.com>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/9] fixes for vfs_lookup_open and ->atomic_open and related code
Date: Thu,  3 Dec 2026 14:43:02 +1100
Message-ID: <20261203035012.3171433-1-neilb@ownmail.net>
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

This is a new version of
  Subject: [PATCH v2 01/14] fixes for vfs_lookup_open, and integration with nfsd
   https://lore.kernel.org/all/20260919022441.3305170-1-neilb@ownmail.net
 and is just the VFS bits - though there is a small change in overlayfs (in first patch)

 1/9 is new because I tried to use d_is_negative() in a later patch and
   sashiko.dev warned me that it isn't always safe.
 3/9 and 4/9 are new and follow a conversation with Trond about simplifying
   nfs_atomic_open().

 Other patches have assorted changes to address issues found by sashiko.dev.

 I hope that with this in place I can work with the nfsd team to get
 vfs_lookup_open() used by nfsd.

Thanks,
NeilBrown


 [PATCH v3 1/9] vfs: introduce d_is_negative_acquire()
 [PATCH v3 2/9] vfs: revise and expand documentation for atomic_open.
 [PATCH v3 3/9] vfs: only set op.mode when O_CREAT in
 [PATCH v3 4/9] vfs: don't call ->atomic_open with hashed negative in
 [PATCH v3 5/9] vfs: add some allowed open flags to vfs_lookup_open()
 [PATCH v3 6/9] vfs: O_NONBLOCK|O_CREAT open shouldn't wait for
 [PATCH v3 7/9] vfs: don't return -ENODEV from vfs_lookup_open()
 [PATCH v3 8/9] vfs: change vfs_lookup_open() to use do_open(), not
 [PATCH v3 9/9] vfs: add MAY_SERVE_FILE and FMODE_SERVE_FILE
