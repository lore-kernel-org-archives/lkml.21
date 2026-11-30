Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796015658;
	b=WGHwWVgbqAgVlQmj4rbDKHPV2g9u2xLdyuv/ebW7ydIwfzb/BU9/40K+Br+tytSPV8J1
	 lPEQBLWecc3BLmUXtzlAxPCbNiN4CQaSijDodI9ijUkcsT9QSyT2IQwpkSCEMcdKDlIY4
	 KOZHl0Oc9cVRD+xSPvjVJsjyrUX1O3jzh9kWUVXbOAv94HhKAE08evUuWCi252bF7zONK
	 BL7MKgm0KKr+L8h7k5aHs9p5VikRz6gCP89RgnNXTMC2idabVsLmmi54WTHRlgYD077Su
	 wFjWuATXKpCGubkGhM4t1Iye1i3PE7aFbCDsIH3MjEEgmYu3oL3oCKntK6EjBCddCqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796015658;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=f3jZDHGbzd/QOlcCcaXJ/F7QCuGEt5Wy2n+eJxLu3XA=;
	b=q6PTgCqH9Rs0bTZQa6ux4w9T6Qebj7+8jrXBLpkuVJjzTMM9c6S9usNW+Chh7uO/cKWf
	 EMRUfwXq4GzKbLBspaFBAQcjWIZ7axteTRIxOgCJd/UQqsso9jB280aZqK9D4Q7Vi9gTt
	 Jfx7rh9FH2oO4wwOnvR89B69/qVGn9+W6GDfvo7mY9KvFe4hga/tTnYiPv512iUZckQyX
	 YxtaB7p/pnZfsfmzRIzGTJjetNvLAhdOpotiFHpdVEjO5nBnz52gSqchwh+8XI4Yw2aI8
	 nPirq23g/hA+91WHOQYVzbDU+Yc462EZUtRYFZhltdmpaZXkvMnnmNiW8VVDVlSe5Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b=JRsCoKd+;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=fPIdMlC3;
	arc=none smtp.remote-ip=103.168.172.154
Received: from fhigh-a3-smtp.messagingengine.com (fhigh-a3-smtp.messagingengine.com [103.168.172.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DD1F606A337
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:14:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DD1F606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b=JRsCoKd+;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=fPIdMlC3
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.phl.internal (Postfix) with ESMTP id E59031400225
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 00:14:16 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-03.internal (MEProxy); Mon, 30 Nov 2026 00:14:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1796015656; x=
	1796102056; bh=f3jZDHGbzd/QOlcCcaXJ/F7QCuGEt5Wy2n+eJxLu3XA=; b=J
	RsCoKd+yGNABtxP0o2DdwPfdq6QUt7kjo39NbRE9bCvYMAsVkiKeZajBVgmkatP5
	9Yo0ltf0I+hq8awbSRGc9YWHqMLxEeABTUy1GQwbIDJCjYX1AwpZ/Se05h/rmkbt
	cLOmLGfhyZ/apYxKfHQ0Tl/N/g5Q3uke1gHvLCsZzL8ev2u+UzPwzLtb1q/kLLye
	20ej4MCXBJ4HKodC+qILoMIC1cNabdSpU8bFgt1Dft9kGPDbUboyHyA3E+LitZef
	zQiX8pPjftMoTxnocgXBH3CMBg0Q2XR/teds0pDlZGYnMGIIsf64HI+RY4rEjRDH
	raBp+Yiq2V7bqWjY59tew==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796015656; x=1796102056; bh=f
	3jZDHGbzd/QOlcCcaXJ/F7QCuGEt5Wy2n+eJxLu3XA=; b=fPIdMlC3KH5oSh1Q5
	iG7XlKczuaApWbAbBHUn//E3/EH9+nKAAM8Hmy+wXdlmFLC5JrUBtdwcfUuVCd22
	vG16NorohkORqiQPuz/tkuEEjCpV52wMwtWF7L65uRB9S/7+Y5qVI4RntvkNqG3x
	Os0hdKdT8uFrb2C87lyHr3YhO9Ah7o8WhU6tpY4aFU0bowtlMBQkKEHjPpOgI7FC
	l0s8sAb1ZySl4xwJbfaolvFEv5KTpNnIkd+uQDUHuB6TVs6gfDL/4P46sG173tND
	KvK0hTL0fNszCHYw6fQzCMq/HOSuJ9IQVOd3ulIOII/eZRTypUDCN+/Hub//bFzp
	hGNCg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796015656; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:S4mu/afZCazAXkgiI0hLF4HD2APsH+toIOWya82TAAk20x/
	x9dUx6T8ISSXUEAQWK7uCTy32KABEpSX0YxFQNCVOXPG9fnzxbnCZOJxV4g7hyJS
	WgGPG5op+JEiny809sWKM2ylH+BKJJa8MkDNRpp/D3iKAPpAfjPNrR0+yHziNYZo
	zC1OVm3t8XfEwThUrSbIF9HQNllc4Q7EeXER1mjugHiInkSBvcdeBt9obhCr7e1U
	23GDArG8LRJLkRojZ/vM8/H9mhsXaU30VWvxx8jdzjmAGyYxDRz/HtMD1Q5x/26F
	9kB+P8hCG72dehqeh2m99fq37aD+qxHfeKGhdjQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:DrPiOjNKcNKV5jZTFM8K9t7dGHV4KikqTe7w14gOnys=:omMVnyN/5Q5MLqOaxUli4rLUviWmRemIZT/u5Zsl6DQ=;
X-ME-Sender: <xms:KAYNa3uOmb-rk42eOJSlom43_CA67UIcplYO7dI4SFQ2AQrtJjThVw>
    <xme:KAYNa5KadxyrfyXy_zFEZNO8rVmK6JVEJZ49AF4ebl_teFmyEVKl31-NT8O8IBlLG
    ABrjMqm2nY-Xu2JkWbqUz3sZFiKhBionGT7SlxrADaWrwhd0IP68RGv>
X-ME-Received: <xmr:KAYNa4_QGParCv5nqk1jrzD8NCu2XxeRWWVa5rHNdCHs6JohABGSZrCUSQ3Wub5c>
X-ME-Proxy-Cause: dmFkZTFnvEwJcLNFL3v+XxtNo06Kn9V1oRT37IXYiiqIQs8Usw8a8SL6Nc4y/bsRsHzat7
    Q94nV3DLxy7pRW8ELkydRcx22lwYJucUYGODdCTtXF8oG8IassMeekScTZ1FCXL6+KfXe6
    98hnsnQ6lUuhxq3gu8p2ya4fgcZV7pftbbP7pqBAgXQGRsCg7y+4nzxW3nC+4vUfJ+2r4t
    +uWeMEzgs5RxSzTKfWPEGsI90aSD8PG6q+cNvxeN7uMllgeYiThQhoD1vdeElVWos8HRj8
    T6NbiWaBuTXexGnkkRrru6z8d/PLVjASakIWGvJvSR7OUlvxJkW1Hxp7FoRxAAznDyt2Kx
    loI5ZViYh/Hp7VvUm1+yJ/vxLZdrL6vXRxHlSRMyKC1jGt6V1+R5+fpy7H1kfKAsHgpq4l
    fYPEh9CzCwNrc+oCyj8zAMhksnYD6RG+RbhQktnTVSsHcsJZYIiNFSwiZFPKmMDmF87RJ6
    KYppRLjppJ8peVCB2bH08geFWTEXGDk0AcHI0HzJ6Uhgh1I2nBBZHG7uhTWNWZ37zX1Iyw
    cCRPwnhq/U1NiGEEjo8SK7wp4yDekhos8kTovxDo5KT77JJTtr4flkH5Nbi0XVRpUxRzWO
    8mQlQXcNpvnHlXyNz3IjokeCb4E2ijpKknZuHe4JXmT/cjqnKEcbcCIWj2bA
X-ME-Proxy: <xmx:KAYNa6ymEqyG3bGxsoYhB_womSbGoLgazEt6H-1A-VGwcnYm1VZb6A>
    <xmx:KAYNa97aGUgOze5YJ4IgMZv3q0bCJgd-pCRjK4PZvoMo0qnQhId7hQ>
    <xmx:KAYNa5-ftsSbqTuHgAmQlSGOhNMtm-REFI1XeiP5LfPPIXTwSpinnQ>
    <xmx:KAYNa6qOS3Ff8H6-KYrfFUopjILg0m6MNStTzr2dNh7xN3YUsYKVyQ>
    <xmx:KAYNazBgATNHpXuife0jNbR8gAAEUngy39m5Sh-LPCPN6P4oXH7800ai>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 00:14:16 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: [PATCH 3/4] ksmbd: fail an overwrite that would clear the hidden or system attribute
Date: Sun, 29 Nov 2026 23:13:48 -0600
Message-ID: <1e9d0d310e99c409b50f25d2ae005bc69eb69d0b.1796015315.git.icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796015315.git.icb@fastmail.org>
References: <cover.1796015315.git.icb@fastmail.org>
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

ksmbd accepts an overwrite or supersede of a file with
FILE_ATTRIBUTE_HIDDEN or FILE_ATTRIBUTE_SYSTEM when the request leaves
that attribute out. The open can empty the file and clear the
attribute. Such a request should fail with STATUS_ACCESS_DENIED, so
that a client does not overwrite a hidden or system file by accident.

Fail the request. Extend the existing attribute read to cover
overwrites and supersedes. Keep the existing behavior for POSIX opens.

Signed-off-by: Ian Bridges <icb@fastmail.org>
---
 fs/smb/server/smb2pdu.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index e500653084ee..2312765cad8f 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -5044,10 +5044,24 @@ int smb2_open(struct ksmbd_work *work)
 	 * for a named stream or a POSIX open, read only the stored attributes,
 	 * as before.
 	 */
-	if (file_present && req->CreateOptions & FILE_DELETE_ON_CLOSE_LE)
+	if (file_present &&
+	    (req->CreateOptions & FILE_DELETE_ON_CLOSE_LE ||
+	     (!stream_name && !posix_ctxt && overwrite)))
 		file_attrs = smb2_file_attributes(tcon, &path,
 						  !stream_name && !posix_ctxt);
 
+	/*
+	 * An overwrite of a file's unnamed stream keeps its hidden and system
+	 * attributes. A POSIX open does not use them.
+	 */
+	if (!stream_name && !posix_ctxt && file_present && overwrite &&
+	    file_attrs & ~req->FileAttributes &
+	    (FILE_ATTRIBUTE_HIDDEN_LE | FILE_ATTRIBUTE_SYSTEM_LE)) {
+		rsp->hdr.Status = STATUS_ACCESS_DENIED;
+		rc = -EACCES;
+		goto err_out;
+	}
+
 	/* A read-only file is not deleted on close */
 	if (file_present && req->CreateOptions & FILE_DELETE_ON_CLOSE_LE &&
 	    file_attrs & FILE_ATTRIBUTE_READONLY_LE) {
-- 
2.47.3

