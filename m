Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817096;
	b=adLVwNeYcgjuC/v/ynHSXM4QFoCCQ0G750GQc/NEhpfFVEj4exUNbYxj2iNxxynNKPhv
	 7EQXQat3hghB3LazJm6fzWy3GJA1OYQoZlTRmnfQ2cYLYvWXjr5xj9HUBCACDqcGWere0
	 e8g/5CDE6P69ORHhPsPadmXJN2StCKXZwD/LFbRqSa42Z5lOvWoJVw2XbKEgpW1Z56rTS
	 3PE03vjJfVklIsh94jepBZ65bcObLoC54Fqbi6c++8Op0BjDZHk7HOVr0euf9MK/myRw4
	 ldRp8DEkpTOZzlyIrOYB1ecFkNxIuUDTQ8+1w2dMdkbxFTZo+uD3zgRO7/h6xLVXJoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817096;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0FtkPmwHFb5AvT2mXoAxwxP7ZCLY3e7/Ii9gzRt6NS4=;
	b=F+EjTOC/f0EjVL/RBjFhp6Gw1vfQf3kqt8uTg1fVnC5LC1eTFtjrBcQtqvja34YepEaE
	 GScehMcNKHiWJf7cX9JrI0lVAenfJGQxS7KQOdhcNoTXTbW8ufmnWrs5mePYsqgzMtnec
	 tPTKMoflo4qQvU9b5lI9mhzIf7cE8FI8O9xV0qEWZ6UXYpazAulerWxX/eWMoh+0LW/as
	 0FogRbQVMCjk9vO8lQhmFUBoXsL+SEP+hol30L/wO9dyd+XCOhgxbm6Iabx7URfmSwqpt
	 GbKj7oOPSZSh0DZnUToUj1tlEsG9bAca5dl1ROlAI0xVnYuT9sICYvr/P2tBVbm5xwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=RGrJdNeQ;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=cvJXLBQg;
	arc=none smtp.remote-ip=104.30.16.76
Received: from bg-hg.cloudflare-smtp.net (bg-hg.cloudflare-smtp.net [104.30.16.76])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9949606A33B
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:51:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9949606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=RGrJdNeQ;
	dkim=pass (2048-bit key) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=cvJXLBQg
DKIM2-Signature: i=1; m=1; t=1796817094; d=talkjune.com; mf=PGIxYXVqNGJz
	dGVzdHZuamR6Mm9nenFsaWVmbWk3ZDJxZmsycWppZXd6M3gzdnY1cGxwamFAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+; s=
	cf-bounce:rsa-sha256:WkZNJdy9+RURqsxdNfl0V8AmOqybbsgGBF3AyA+vYEjJwpc+F0Oe
	BRYZ2S63dY33qemyUqjkxSS8N+LqUvCvFIHgReb9nmNmxtUwoSoNH5uNv14ZGMWq4I77eV0R
	W79yCS+WIXG3JebaJt67s0+fEVkDOS7LKBX62T3Dq0R+nve2ZLjjoAXRsVATHEHCoVL+27KN
	tAy5dbw4Xli+hAaJltB003CoHek2Omib6ziJnqqTd8Nv+AA/f8yp53tjw/nmADD8LBitwtZo
	R5yoqKC9r9S5ZFG2AkXtpXI3Zi7FExnAywFFeKPfGPrpww8keI+BzXO5RkpIlIXeXMLXuxCK
	QQ==;
Message-Instance: m=1; h=sha256:Rl+beYHv9d//RoSSsneXnXMdXEVzTwARsd4V+ZC/
	nk8=:AaoJccWSpJ9xFsMkzCLVqhwyVWyTQ+bYVSGumhTKTTY=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796817094; x=1797421894; bh=
	0FtkPmwHFb5AvT2mXoAxwxP7ZCLY3e7/Ii9gzRt6NS4=; b=RGrJdNeQ6KJHZ0GXXhuI9F6c6lq
	jJoxun3jfOYCFG2E9TVEUMuE6uoMPyGKQ00VefFR2yVRwo1KxAgU/JRoxku5YU5b0pXGwIGjwGt
	JpwW0l6c2D8gBDL0DgFZKT2dWU0C2CU66EebOlwLSRud1D4eOgavsRehorAouuwSGf+z0x9+K43
	0CVZSH4n6OC8XGI+OsvNbOjRuHB1OMv7unXf3A/ZnHGUbCg18+uVV3m638Z8rw5QNrM2eZ+1MAK
	NevvAB7uim8gkhT4E+YmXgelLcSxpy5RHkLPXKT9j9fr+L10Ck9IrYWJDZhS9HtzKMsFb4IbJUQ
	/qgF0u8K/3TpIJg==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796817094; x=1797421894; bh=
	0FtkPmwHFb5AvT2mXoAxwxP7ZCLY3e7/Ii9gzRt6NS4=; b=cvJXLBQgYqbj5ZpjlkXEt2TyL/0
	7gAT4F9IAZSl4PT4m+v88k2zG20KeSLfKTcPdj3viL9iA9J02k6Nre6iUB1Cy+AcZHmjprBL9Se
	e5s2f1c6wWfX6LdtkYA2NOpd125Tt0AYXjBrtKYrLwZJ6uxHhmHFruQIPV2HyN6S1NC8rEqp07U
	dmOtzkEnQAWbE7gIpZFVdXuCmqHLWHDck0aQs9qek5GXRBSQNODuH820BhqBZ2MPIo/enwhoDjD
	0dzOa2ffBnucYqcJ81jy6g6ox2g1IrWR+aPv7n+ahyrvNVtb3soJNFqy4Wots0k902wmuS3y5U0
	xIVA9N/kan1t4RQ==;
Feedback-ID: talkjune.com:5:5:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <V2yVUVemvtahptwAkEJnIKSuRF39AkGjdwfl@talkjune.com>
Date: Wed, 09 Dec 2026 11:51:31 +0000
Subject: [PATCH v2 2/2] dlm: check the length of a status request before
 reading its flags
To: "Alexander Aring" <aahringo@redhat.com>, "David Teigland" <teigland@redhat.com>, gfs2@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <DxEeQKDWrzNCkaCZiHwuriIndO4KvFQlKqnb@talkjune.com>
References: <DxEeQKDWrzNCkaCZiHwuriIndO4KvFQlKqnb@talkjune.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

receive_rcom_status() reads rs_flags from the struct rcom_status that
follows the struct dlm_rcom of a DLM_RCOM_STATUS request from a node
with slot support, without checking that the request carries it.  The
midcomms receive path only checks that a message holds a struct
dlm_header, so a 48-byte request makes it read four bytes past the
message.  They come from whatever follows the message in the receive
buffer, or from past the buffer when the message ends it, and decide
whether the reply carries slots.

dlm_rcom_status() always sends a struct rcom_status, so drop shorter
requests from nodes with slot support.  Requests from nodes without it
carry none and are answered as before.

Found and written with an LLM coding assistant.  Tested with KUnit
tests on UML with KASAN that pass crafted status requests to
dlm_receive_rcom(): on the unpatched tree a 48-byte request from a node
with slot support, in a buffer of exactly 48 bytes, triggers a
slab-out-of-bounds read of size 4 in dlm_receive_rcom() (where
receive_rcom_status() is inlined), 0 bytes to the right of the 48-byte
region; with this patch it is dropped, while a full request and a
48-byte request from a node without slot support still go on to build a
reply.  Not tested on a running cluster.

Fixes: 757a42719635 ("dlm: add node slots and generation")
Cc: stable@vger.kernel.org
Signed-off-by: Mar Dominguez <mar@talkjune.com>
---
Changes in v2:
- None.

Link to v1: https://lore.kernel.org/gfs2/4TcqVBIFvtkoT7pbh7mFx0Gi2D0mprxH23=
Ek@talkjune.com
 fs/dlm/rcom.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/dlm/rcom.c b/fs/dlm/rcom.c
index be1a71a63..f9e63dd58 100644
--- a/fs/dlm/rcom.c
+++ b/fs/dlm/rcom.c
@@ -238,6 +238,12 @@ static void receive_rcom_status(struct dlm_ls *ls,
 		goto do_create;
 	}
=20
+	if (le16_to_cpu(rc_in->rc_header.h_length) <
+	    sizeof(struct dlm_rcom) + sizeof(struct rcom_status)) {
+		log_error(ls, "%s short message from %d", __func__, nodeid);
+		return;
+	}
+
 	rs =3D (struct rcom_status *)rc_in->rc_buf;
=20
 	if (!(le32_to_cpu(rs->rs_flags) & DLM_RSF_NEED_SLOTS)) {
--=20
2.53.0


