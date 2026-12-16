Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452298;
	b=4nNK0tebncM1B+d+DAFTFfB70/7e7aQcSC1w5DcIH/rOmG57IBys/ZA4f3TnwKxERIZu
	 IiUW0E6B3Fl1ugP1vULRX3d+qIBneKyfL74PIx/zfhJN6kALrhWUtfWCc5ywZbACaTaFE
	 P46djsq3ooIas+yj2NeE6/TxSzJ1UI94apafwMATCOPtJhik9thXSsYcfqWMex6hzO2TB
	 +c5gNiekMe8mFsegGc9YHHHKMq2Q5HlZQTYW1FSEIjQ4g4zjK58C2Sh4rKex6+sIpT6TB
	 2CrciY5iahOdf8xh5AtdO3uVp4ZuSSIBAK73W/vwmKomMrwd/79be5Jm6GDi810ehIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452298;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=PsCHNl6p1iFPgJujP4FAS5+UL4BRGDQyC/5C9FRM9UE=;
	b=Y7cjjcRAiyIny7dFPQSslXEJ+fvF6yfP3ZbB3PgVCo+MxJ/1BS4me8J9y3Us1wCWgyPo
	 bqm+INcqJ++LKC7UdMOrXRHGYbjtLGji594uRIeV0KqdzDkYbSj118X/gw7fVGLoKrq91
	 dWB3409U6kCQEgIUO33tr8A9FxIgFmA+qnQUbh5zZRwAD+ItXsmGHmdvhJFzyIwpLV6MW
	 Kfjyq69hjZprbpW0XCISX70pT6eW5IqeZWp/Bmzdtc++bWbKgaZSq3utq5E4xIoTrART0
	 fyCGAPdMLIcEAvQ/asGC6XCruDuByvz/buDr47kck1RIV6XNY9QY2znAIuVuweiHdOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=AtfPzVTo;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="AKPXwg/8";
	arc=none smtp.remote-ip=202.12.124.143
Received: from flow-b8-smtp.messagingengine.com (flow-b8-smtp.messagingengine.com [202.12.124.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FFC3606A688
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:18:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FFC3606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=AtfPzVTo;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=AKPXwg/8
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 9E28E1300188
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:18:15 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Wed, 16 Dec 2026 15:18:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1797452294; x=1797455894; bh=Ps
	CHNl6p1iFPgJujP4FAS5+UL4BRGDQyC/5C9FRM9UE=; b=AtfPzVTo5311U26MBw
	GgkaFNlneirtsLd3iWlRO2ZJSd9h1bj/0GyMvjf7MGaPvpknHK0zeFVeU/KRUK2j
	6nGGCiNcvkINhUjc91GxCv//ZszWDMNPsZ/9W4fbinekgR3vChL1UGYxtTRK8XQU
	M8j2PjIB5ouzNcISxq47CDA+u6D+4EZVuIZ8vM/+OnlnR4lAzM3KzL0VYOyq3u9O
	Zh6eL08zprLNLWO1I6Dxc3nt58RtEiP0kYO9edB2iu7zj+xOF1tsmN/WEyBjffzB
	T9xLimbuvVoCX/49mrmC7U3+EEr0knb8JVVx4gmjAoAyMU8fxv7cJeZSX3rVGXkf
	AAUw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797452294; x=1797455894; bh=PsCHNl6p1iFPgJujP4FAS5+UL4BR
	GDQyC/5C9FRM9UE=; b=AKPXwg/8CbzBKKSLVe4yQsf+W3zpBEhuRBOwdLhUOHAu
	0CQxRLWLFI4mL6CA7NqlclUX3SwiMU7oCMkzKuBvXLQJmVBfAeBG6bAj9pox4sjr
	cV1Sa+QX2YFNdI+SqoQFtOGXnCOC2VP5LATO40v0aiKpcxZLCocZFZgirBMM34/Z
	ZZmTgqGnJe6dhKvUekz/xW2d8NXOxwdLcnXmktMlqDlVARJGDpPT6RtDJwLezzFh
	lwyeVLNMw5Y5765kJRo7kLR7APfWQozmZWcGtuRU5yWFr3jtarllhM5BJADulgH1
	pdZZ245d+osRDdvh+4napAB9sYg5QaN3Fe5jYSEyuA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797452294; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:X0cnxmrag9RJzIk3ChjQhfXWnlC5yw93aQsN1XJqOaIDBEi
	u3qqBcI1NgiCHNPFDOlGLO4p18Db1xf/VdqkskxAvdp781w/epf4O7yiHijpziNM
	B1+xxO9Wzrs4BPJSiHpoHhqwijcgBQEysZl9r00euK6KY+yWD2TJu6PNqUgDZSGr
	PwO66oIIFX+DHR0eRI+bongqktVJ6kwZXD8Fi1c/1yIdMoNSAgou1qwp5wiRyHwr
	jvqb86SaCn9eyhgJvjCFZSGyPEByvjoh/6fxaC1ndfnQOvoYmL0GVDP6TRpccpoa
	93kHBQoaBNVxkv1ERhLp9ScSZnyiePI17FsrXKQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:651QeRkyJHQaLdE//8eWHXiWRuw1kCnHO+oN9HTL6mM=:rMK7lntAU4pgmU7NivkRl+TzHurXRfD3j3KF8fivq5A=;
X-ME-Sender: <xms:BvIia_2hVS6Af4tO2HXhbdgTap-L2SjV8jm2ICuVjo0E4P046Eugmw>
    <xme:BvIia44aykDJAxp9R5gk8wvUID376e886LlBuXZrgpBWtDJoJEwH-lZzBMUl0oLS_
    wY4XCd_VtTYCB_sSyQtol0qBUqHYmfaCWFVqOFDRBfo1TRZGla6Aq8>
X-ME-Proxy-Cause: dmFkZTExQOI8v/oa1Y+pRlz/xhpMPgx5h5v8Yk6Ca6QwJLCHcAcBsyDFTR/9xtc6h1r++i
    aGAnOy2dSa4KbRUHSZ13G3qLs2dvfd0Q4m5iOdVf+mLFgU75TMrn4QuR2nKIv2Cxs5zunj
    6NlRm5YctzutBOPyALwx4wjDb9MxEOgazv4OHrK//ogzY+C9j76fjnlqGlBhSQOJ3h4g7X
    2kcNXeOB6knltgkPR6N+gIt9Z7BfKdtBUgCreMNTtOnmu8xe/BU7MJyN10VQCCEfZTs9Oz
    e4bHaUwMoMxvOk7uq+qFoAfUeyMTR3x+he1fRXd9mlXfFVw6EpTsnJAARfITgC/vpQz8nf
    4sM1Z6RZ0ldd/IzqSs6hEaQk5HljC87yozRbA3KC1Pc/5liFxnXXB8FIYDOlTlU64b2GzD
    X2wtcEii1nvdI+q2UFfUDQC1OntBMfDCJPPfUhvTNL8RnBEvW3e8Sd9ex7V2OBLcyk45cQ
    ztMhItAEHQh+2oU83CGe1r4NTFJP9GBZNGPviAGfZ3wwP4i+iuQDPiTPm+sq7W69EWIuQm
    5OuVPrmHJOsaA3KnvivnsAzRNT147odW++WgjT/6DRSy0kjNYhp2F+6rmzBLR5aUNmZnoN
    3+1DMjhfstNueGHgF4Kzg03+qQAThcicnit3wEAXgtGl+EW4JFF+RxMePLRQ
X-ME-Proxy: <xmx:BvIia8PAPvnubPlggoFUkM7AMSSWSr38BTCb3ksQn0xFPdZveA9_FA>
    <xmx:BvIiazqzWt0JBsKOIksEq2Qk0msUIUg1Nq8h_Hzq3iP5JRjZNZjJvg>
    <xmx:BvIiaxdA0YnaMAc1KuzVdtsyqVm8A5CgRr8lhVVzCAmSSHRT01cJrQ>
    <xmx:BvIia5RTLge1VOPFQqD4tODfvrL-L0W6FywFCa7Vdbtn4dyjo8_NqA>
    <xmx:BvIia4S86fki9Vjr7kceKHV47F9liEzOo5xRHJr_LZvVLKCfcHmhpjQw>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 381B1B6006F; Wed, 16 Dec 2026 15:18:14 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AJST1b0Z9ldR
Date: Wed, 16 Dec 2026 15:17:53 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Andrew Morton" <akpm@linux-foundation.org>,
 "Michal Hocko" <mhocko@suse.com>
Cc: "David Rientjes" <rientjes@google.com>,
 "Shakeel Butt" <shakeel.butt@linux.dev>,
 "Alexander Mikhalitsyn" <alex@amutable.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
Message-Id: <20261215-b4-oom-trace-uid-v1-1-848fe92db73e@bacik.io>
Subject: [PATCH] mm/oom_kill: don't trace the raw value of a kuid_t
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

The mark_victim tracepoint has the raw value of a kuid_t, which only
happens to be the uid in the initial user namespace.

Use from_kuid() instead, like the rest of the file.  No functional change.

Signed-off-by: Josef Bacik <josef@bacik.io>
---
 mm/oom_kill.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/oom_kill.c b/mm/oom_kill.c
index 5d48bd862c27b..55804b3aa2d2e 100644
--- a/mm/oom_kill.c
+++ b/mm/oom_kill.c
@@ -764,7 +764,7 @@ static void mark_oom_victim(struct task_struct *tsk)
 	thaw_process(tsk);
 	atomic_inc(&oom_victims);
 	cred = get_task_cred(tsk);
-	trace_mark_victim(tsk, cred->uid.val);
+	trace_mark_victim(tsk, from_kuid(&init_user_ns, cred->uid));
 	put_cred(cred);
 }
 
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261215-b4-oom-trace-uid-f7d694a2038e
