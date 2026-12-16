Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452475;
	b=ElmkgbWBjJeA9Y5q4bJFlUlht+0UcXf1vttkoyA2T0ZhI8LQ1gztyBBy0jeZ3pDesvmH
	 5RPhXWRU0xkLMqAD1V8fNiVUs7NFUYv/Fx9C9SkMk2iQs5qaLxMBJELk87WwSLJoVuWvH
	 pC351ZNDxxhXHmiAWyyDYdJ8YfiF5stTMehIJTskz+qEoA/gkmLF7bA8tMjTjecThfpXt
	 upD1xoaxDKabli8ASUwabq2b4ax/DDIP5MbfF9U5Pewfm+3uznXd6W69IqitMO1xFxN2R
	 GraJW91qUmhkYvOzMc3tRTEJTC79vb1vPUuX3fKWQsTrOS9nZQT49DOmzqf55F8NnbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452475;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=5MJVqRk0O30AxD35P2OlSUEHyX1Y52Z+pyx4JML+hlA=;
	b=TZRSmuhiLikrs5WOPhZ3rKMrJGNdSIiidKT1ZqeXZKGR91Zl1qe/iP25hklJo13xaKg8
	 UYeVShtr7GB5WtCiRGX2MEGv59ZMezft5OnAlZg7xIQNTbWTHmBlPVqTTaisUuCY5azKx
	 Mnds0cO856LhypsZD+5iNzaXwALdY9WjtUZRUCG/xFsZfRdzx03MPo70U8hxBANAqyWED
	 6gskbJ0iq9zIWpLnRA9zHEp5B1sq//YDkIxQjrcabndRW6v11TLA0AO+DPFIQzDSiUrR+
	 edNog/i29iaDqRT2DwSjQ9xU3JS05Xq/g05QidQ6Cg068g4laKysdBjGfI35b5nJTBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=H+o9Sr0N;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=XzkXqFCa;
	arc=none smtp.remote-ip=202.12.124.143
Received: from flow-b8-smtp.messagingengine.com (flow-b8-smtp.messagingengine.com [202.12.124.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8101160A263D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:21:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8101160A263D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=H+o9Sr0N;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=XzkXqFCa
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 0C72B130070A
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:21:13 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Wed, 16 Dec 2026 15:21:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797452467;
	 x=1797456067; bh=5MJVqRk0O30AxD35P2OlSUEHyX1Y52Z+pyx4JML+hlA=; b=
	H+o9Sr0NYiH+q+2EMOOe7U3RxG2nhSQfi5eiDm7O8hRhl493CgAviItL8bxjuh6l
	lKrhLowcoCEkjSvO/drcpdE3aDD92QcmzbIqUgAOas8itMdnilfNjS6Dfn+p9NxN
	Df+gCVOmRNfGkG2wuxZNCSqSEFJenIucviiucIzu81P30+6LesqhW3wNhC+RES0p
	STW6WtI0ezVUj3tZKWlXlv/XqwLybElvsTPrLyNTfFnlErhQfx9JAxDSGlYwozfK
	zxT+r7emrrTQTjpaCMuf3iMopbkPpbYlsHzkrRuz5ByG/7qxfwFi08mejjEk5VNx
	YIOeV8nEF0KpQGd2R3NHNQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797452467; x=
	1797456067; bh=5MJVqRk0O30AxD35P2OlSUEHyX1Y52Z+pyx4JML+hlA=; b=X
	zkXqFCaEsgwwU/G9fyNNIH+CCKJjWEy5J4zsEPD3pOVYbFNqM9q2HQ5admTRYa/E
	K656xj/5eTXYfoKDv94nO90PxgUOc4rfGR/pyKbwiOkWQraYs9sz+RBDVtXV4Ptv
	A9Xo0hmeWGTWh0rFi8kb+tmBvGOSxU7gDXmRK3N/St+gSKhaxkVA3AV/GQCk/7De
	om4sr0dRfpVkvKDBT6CvSRFJcSjiyeiN43lKYRzSNwE/DrVDBJlNq743pcPMX6Ew
	MOyobS7vuR6qmTBAJVtvwL3kt4mLMbbJPh79GOvd/zkDM8hyKIGieF72CcawLR1U
	mDd9iPimImUvtvg1b+G2Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797452467; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:AgtcNw95rwENL5gz8ifCRNXZzHVr1KPbbwyGbcyvkKpjAGQ
	jtUlSvhzNkBM2l24V/uvlsVG0ayfEU/bA1nuweczHPhjutKmusLCNX0HfVR2DZAt
	WpMO1WWy0AH67fROOR2z/j4sj5TRAcZH7S1RuaWoem2KTeE7DfpTTl6hpfv6UNxB
	i3Y3fzKC2qv5vr5uXtJzE4RU7eTqWHmjI2klCd8h4dXkZXOb4NBIZudYSUd8ROZp
	IBhqZhANEORNt5anqYzwNFBP2MF3OmCxcqPE3px7aRk0EkF7jalkp5YX0vORJL6w
	BWZB4R5yKFsytxmY/1VXNFSXeRQrpIf8QOuLUzw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:4rF7NcU7pqy7QTsWLd2ahgZpGPVBa9+U8Rpuxe26jMU=:xPO/BDFt42Kbqe3FycrCKTV30LtSoTVhZcWN6lHw+fc=;
X-ME-Sender: <xms:s_Iiayizk4DNKi2doPYUNQEtixebxo1T57BjTyGRHUftko_T_sGwtQ>
    <xme:s_Iia90LSCbgv9eYrGNuglLQA7qGdCDu89XUOT9tfEAKo26FvVc8l8ZnH9_NLtqx7
    jmbcThpRM3NM7yWxGuw-2KcGboRw_fv5iBq2efuWtSmqUK8pt7Hpj8>
X-ME-Proxy-Cause: dmFkZTEVUUW8HrXIZcWYQ5LIx4u5EqFx4BhzCao3hG9nvDG/5iaa66BpAt5EoygOFvl/16
    /UyplExYb26lrYpoIJc4D8g/AJzA7p+yqAGRl5o9Jf4hDBaGxt8F+Vh3ROtmxI2ZzlRtFm
    pTk5jtKaLSKiPUpzc/EfhXikvcAn0CTxoGF5VlmjANZad734Eh0nZYy0mubWutrax8qznb
    XUtGBrassdhIrJXH2Giy30rva56t+gA7V/6zuoKPJ/Ad2lTAa1RZig3TglthWgNJFuigRs
    MqlTqgLpbUrlZAaifrPXbt7r5L5W3t/ha/v4BaHmUv1zzml6TCzjDLCIcsJLS3ZDjLeIBH
    XBjs0PL3WxnNBm7aNlxpDLxRc7ZcunBVTs8/uQ3Z+CfigjsXNIPUVfvYQTuD9bgvJmNUtt
    Ebbds56Q8g/ddCCuOpY94ou8E1X0TGk48szHMUoGhkzH50kJwLFmRzR5QVJT8dP939SZfq
    SbICIWIMh6HyTcH1RDzdyMbkHh3ofI2dIgFm3LNci5cxUZBc0ceEOqds6zqs5R6GDAa0Zh
    eZQHamWNyLB83KodraNYvryEqTxaBlpU8yCPb+jB4f8SrG/7txNbBuitRZTSDyUUUgZhvp
    zjirOtXqZ2Rk1QrkWodUnfV4yrJo6CNMQWJnquJclxj+ov8T58ioHDJGOG2Q
X-ME-Proxy: <xmx:s_IiawsriqOnF6GYF1rzX25l4CuGmetF_YBoGKVBqDwfytWIROOY7A>
    <xmx:s_Iia41U4xqUn4tLzGPH4SAxhqQjxQwTMS1dWkgn0f0TWfijllhf0g>
    <xmx:s_Iia1K0bhU3ygBSNbxNcpvO6R6vLh9xJ93sRB-GmIqzwXPtOflSLg>
    <xmx:s_Iia6-6J2HgWP8YZZ3ykZHGbWNeKaG1o8CdPK0RUPRfIoG8IwjMSQ>
    <xmx:s_Iia0w3NAxwKd0xn77hQE7wTNGyC2SD8QihBQjx9iETMbE8Jfc0Fpwc>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id B0CA9B6006F; Wed, 16 Dec 2026 15:21:07 -0500 (EST)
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
X-ThreadId: Ag91wvT7BWfZ
Date: Wed, 16 Dec 2026 15:20:43 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Christian Brauner" <brauner@kernel.org>,
 "Alexander Viro" <viro@zeniv.linux.org.uk>
Cc: "Jan Kara" <jack@suse.cz>, "Jeff Layton" <jlayton@kernel.org>,
 "Chuck Lever" <cel@kernel.org>, "Amir Goldstein" <amir73il@gmail.com>,
 "Miklos Szeredi" <miklos@szeredi.hu>, "Aleksa Sarai" <aleksa@amutable.com>,
 "Alexander Mikhalitsyn" <alexander@mihalicyn.com>,
 "Jann Horn" <jannh@google.com>, "Kees Cook" <kees@kernel.org>,
 "Andy Lutomirski" <luto@kernel.org>,
 =?UTF-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>,
 =?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>,
 "Colin Walters" <walters@verbum.org>, "Paul Moore" <paul@paul-moore.com>,
 "Serge Hallyn" <sergeh@kernel.org>, "David Howells" <dhowells@redhat.com>,
 "Jarkko Sakkinen" <jarkko@kernel.org>, "Jens Axboe" <axboe@kernel.dk>,
 "Eric Dumazet" <eric.dumazet@gmail.com>,
 "Kuniyuki Iwashima" <kuniyu@google.com>, "Paolo Abeni" <pabeni@redhat.com>,
 "Willem de Bruijn" <willemb@google.com>,
 "David S. Miller" <davem@davemloft.net>, "Jakub Kicinski" <kuba@kernel.org>,
 "Simon Horman" <horms@kernel.org>,
 "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 "Jiri Slaby" <jirislaby@gmail.com>, linux-fsdevel@vger.kernel.org,
 linux-api@vger.kernel.org, linux-security-module@vger.kernel.org,
 keyrings@vger.kernel.org, netdev@vger.kernel.org, io-uring@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <20261216-b4-ofd-seals-v2-7-96cfcda62dbf@bacik.io>
In-Reply-To: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io>
References: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io>
Subject: [PATCH RFC v2 07/15] fs: take mount_lock in path_is_under() only if needed
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

path_is_under() takes mount_lock so that it can walk up from the mount of
the first path to the one of the second.  If they're the same, there's
nothing to walk, and is_subdir() doesn't need the lock.

This is for F_OFD_SEAL_BENEATH, which makes every lookup that starts at a
sealed directory call path_is_under(), like RESOLVE_BENEATH does.

Signed-off-by: Josef Bacik <josef@bacik.io>
---
 fs/namespace.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/namespace.c b/fs/namespace.c
index 07a5e47ff1675..aa51ee0e68618 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -5015,6 +5015,10 @@ bool is_path_reachable(struct mount *mnt, struct dentry *dentry,
 
 bool path_is_under(const struct path *path1, const struct path *path2)
 {
+	/* mount_lock is only for going up to the parent mounts */
+	if (path1->mnt == path2->mnt)
+		return is_subdir(path1->dentry, path2->dentry);
+
 	guard(mount_locked_reader)();
 	return is_path_reachable(real_mount(path1->mnt), path1->dentry, path2);
 }

