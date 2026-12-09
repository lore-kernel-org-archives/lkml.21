Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.0.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800101;
	b=JMcLtZjzEkoVQZFhsD9gu9JCb2J5e6ut/3DKIIQbINRQTrb1o0OI5cXV+aRumXiWg8JD
	 eRhBIXl7//ROIUHsFsKuLduYXeezkrhwdSjK7LyNh5R8hEURtEoZubmxOKkR0Uh5x5B5P
	 6mpGtJTTUisZnHABckBVISKJEDREDZ4wjrG/QRZ7D/mmTb3k9EeiDce+JtZKsg4N5iQZf
	 yaM2Wc7f3SuQKN8Gq3LLKR/b+wa+AJfJHDdK03KM5++rrxHzYObnZ74PwGQ91A1/Ozt/u
	 RXxl+x1jnmzgY0nZhp4CcI4ipHvzAj4DVwvmPdD4o0l/0qOV2gTgSGKiVWwaQMnFaCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800101;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=IpLtB5NSddy21aD8FhrQ2XOc2e2u0Zh5f1wq3pT0ioI=;
	b=YYHPO7sQXWcyQVosdRUxz9crE3ipcqcTCLDTB2TlOsjilHx155DrhaFw5cnYkSR9v7HF
	 DCA1PC9+vzPN1/Ayzr+zEyYw+Ms/3ljbmhbaWsI8PQwu6M4lAI3eCjGmFJxxF0DJ3O1i1
	 51rvbdVZMdzeYgEcEvV/FVQgHztzCyKIlwTocJHMWTlOwemPBg63Z4EXr7C0YxFioVOu8
	 1mbOUnsHU+yagcc0AzTYyfSjlg5scfnSuHhs4OvVlP+IAPf0ClTicHbEjdypMTfTrgovh
	 Dm9+RqTtsMrvUuCmNxNWXDmXzOvV6Tz//r8Q5jc9w2JUyW9x2lCtEW/cbOICEIDRn3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=c4mTLJXI;
	dkim=pass header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=SPGakTHB;
	arc=none smtp.remote-ip=104.30.0.203
Received: from a-cad.cloudflare-email.net (a-cad.cloudflare-email.net [104.30.0.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48F4D606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:08:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48F4D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=c4mTLJXI;
	dkim=pass (2048-bit key, unprotected) header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=SPGakTHB
DKIM2-Signature: i=1; m=1; t=1796800100; d=talkjune.com; mf=PGIxYXVqNHVi
	cm5qcHc2eWpmY3A1c3NmbW9jNmUyYWl5eDJqcGxraDcyNmlvcTcybjNrdXFAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+; s=
	cf-bounce:rsa-sha256:fFEPXpvp8qLkrEUhcTFRcBKWz/qvCLWKx8lxFFgTVdEeRi9NuUSt
	/Xl2u5C9zZhTGitQES3jCMOdSFIwRSP5udNkrXsvHh2TNVg9oUYIkQHRzFGAaQHNdGPalzsW
	jxqX9bMoUCb/m3tU0ftOmc+VNu0VnQRJ8tCKtipY15BfhOLqj1u/iQMMpQALA79aKWw/tXuT
	RYBHaMmya/v3l3HichyNeiPIAguVa3qnmBT20J3mJE6tjdpMmZKZucj9ylf2Z7HuB4zFgvL+
	xLDmlLMGWVjsu3UhnvAc87RbZ0P28mK9ezftAajEJM8dPYQ8e523CzW12YgXex211b0RQGTc
	tA==;
Message-Instance: m=1; h=sha256:XtFXDO93UJ2LZ1EytnukB98GqXIDObkZxScB7co6
	p24=:O2CufKTpJoKM2nEXrApfgBQe6gCbQnaPy0/5BvPH5xw=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796800100; x=1797404900; bh=
	IpLtB5NSddy21aD8FhrQ2XOc2e2u0Zh5f1wq3pT0ioI=; b=c4mTLJXIaK0M+yzvlj7q8+9SeNA
	zEiwwtiM2fhWzdp9K5KZIPKuR20FQY49pIgbUOSzuAU/xkg2Apl41rjtYoyL+Elku4KS96GX9zc
	9AETwRj9Oh0Yg+9U3WKp5Iu/8fTnIATr05ajK1GCU3nU2VZLCAmvinkVicZzOp+BA034e1xRaqP
	YXQTi69HS5r9rJE2lwYcyvrqPdOC9AyDpEJPlnQ7ENJPpZEAgzrs68fc4PeZ7oXFmjkUVcEM8jX
	+5kVGeYVsyhu5/n0ayJ0GavSTZsa8fvFGR0iljg3Ww35DLxPyjl/XWixWsbicuUCaLUY6LGSG9A
	OTAZ4peZJZacJiA==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-email.net; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796800100; x=1797404900; bh=
	IpLtB5NSddy21aD8FhrQ2XOc2e2u0Zh5f1wq3pT0ioI=; b=SPGakTHBoo6DwKRwkWR09GfVTfw
	t5iXZC0FEMcIiLEz6Mk3QDWu7pz7yaj+Eb5NTVGty74+5zQJeU3vihpmr8FPXuKpj05iRLR6Ku2
	9d/Df+1n+3fQQYqQ0eEDm54N/SRJdYuSOW7m+GhqqNCydNWpxJWIE2lFR7V26iya+RvvAsS8dc6
	f23UUK6txgzAVwtfJBzYZIcvV2FWjQPrfzWUabTqp2FqUHQSFhwqGO/7LcrDgxsH3UAAz+ihwPh
	BusQDJAqciz0vCKI/0GaihG5n57WFT4ZpPLw2VQEM6djvtJrv8rHDpS36FFnIDXhDKOF+ZxkmlH
	WiUkVHsmqLS4WcA==;
Feedback-ID: talkjune.com:5:3:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <4TcqVBIFvtkoT7pbh7mFx0Gi2D0mprxH23Ek@talkjune.com>
Date: Wed, 09 Dec 2026 07:08:18 +0000
Subject: [PATCH 2/2] dlm: check the length of a status request before
 reading its flags
To: "Alexander Aring" <aahringo@redhat.com>, "David Teigland" <teigland@redhat.com>, gfs2@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <Alq1u0x0JkKRdSo2A6gzNMd0RPQozVJCBL3X@talkjune.com>
References: <Alq1u0x0JkKRdSo2A6gzNMd0RPQozVJCBL3X@talkjune.com>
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
Content-Transfer-Encoding: 7bit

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
 fs/dlm/rcom.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/dlm/rcom.c b/fs/dlm/rcom.c
index be1a71a630..f9e63dd58b 100644
--- a/fs/dlm/rcom.c
+++ b/fs/dlm/rcom.c
@@ -238,6 +238,12 @@ static void receive_rcom_status(struct dlm_ls *ls,
 		goto do_create;
 	}
 
+	if (le16_to_cpu(rc_in->rc_header.h_length) <
+	    sizeof(struct dlm_rcom) + sizeof(struct rcom_status)) {
+		log_error(ls, "%s short message from %d", __func__, nodeid);
+		return;
+	}
+
 	rs = (struct rcom_status *)rc_in->rc_buf;
 
 	if (!(le32_to_cpu(rs->rs_flags) & DLM_RSF_NEED_SLOTS)) {
-- 
2.53.0


