Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452321;
	b=dSUJVP42jQMmNXeuy1+Q6H0AJtDFMe0qOF5q1PfvEQJY50l7IWApfDeOocq6cJmzMewn
	 TU+A7Gib+gH0v5KgybzyXE+KtU+or8ilAL1nJGhKTQGHwzabefFVAlaq3aU6QcNVuwepQ
	 ZwmM7aV7RZ90BV4GMqedlzQHnL/3cgBE9jmXmHZA/RwGQNN08aB+5CVhXcHJ8BcyQYPv4
	 YWFarXBOOp2SoY70P9d1DqmX65lEhXXpeMsmWAiOU//mKv39fygHdGxshXmFEmmKP0wSD
	 f3U/10DccH9+wdMH8lvr65KHeTy7zve3o+vZHLXn0w1yENwCEZ0Zm33q+897ts6MZZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452321;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=Xre3XSGP2jcwsuZ5yQuyDJSVSLPobqXREjBKvlHhPtE=;
	b=q7wkr+K+KNU+2xlPHwBbQvYv2vofKI//J1RyNzWVWiR5Y2Wr75adBGBRbGs7uSE1vZAb
	 rYuJTg+m7ApTlYBu0RwZc2iHGKwQe7cVtEk3TjtxsnE8Z9pRX3IJ0uVoLQuLXQPJsmNoU
	 AU3nbANLS6ifs7TLQv0v2ttbtvHS8/03t8naktSRBcO1/HLggKq6EWBprx7K+fCbtdM1y
	 Pk+M7lmR4H/gsRojUZGFjvDx1oasGy/wDe82mRksenDi73WnR+UBOdjALQ9+Z87vi+uBI
	 UGZx1EYrhu/8lXToF7f+VndfKZ1P2PijxDMOq8gh6q5U7MA3VLxkGJNF6BXo1eVkTxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=l8rq7+st;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=am6dwyUn;
	arc=none smtp.remote-ip=202.12.124.143
Received: from flow-b8-smtp.messagingengine.com (flow-b8-smtp.messagingengine.com [202.12.124.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B42FB606A69B
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:18:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B42FB606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=l8rq7+st;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=am6dwyUn
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 11DA31300182
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:18:38 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Wed, 16 Dec 2026 15:18:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1797452316; x=1797455916; bh=Xr
	e3XSGP2jcwsuZ5yQuyDJSVSLPobqXREjBKvlHhPtE=; b=l8rq7+stGrFeezvoAt
	8gd5OZyftnT7lPmCd3EcoFG0kIFpwE8RicFuc8zj5gpwasymBBDARh7bq32Jfohz
	1JJBzMbzSTSNmldeb1eF3zKpOKwGA9EXrcIzyxYa4mj1pYn2Gc4tTg3L0u46YLZJ
	gYDm/cTEzlvp9ctv2H1ORsOaeK+HWIFbrD3o69wJqAHXXPPLF+mMUU6Ejp3eBXMx
	XaK8FtuWOzH+cK8dJ/xaHzIL5fCr5ro7n0ZZQbuiEez2C02lK9mPDCxvgKJV5OYU
	AzGwU8CyO4Tmfy1S0clh2Nk+ynj1UECK2zY01TCAmZhxIYwg5Ie06kpDqFnCoZoy
	19dA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797452316; x=1797455916; bh=Xre3XSGP2jcwsuZ5yQuyDJSVSLPo
	bqXREjBKvlHhPtE=; b=am6dwyUn1yA3AtOaqamLhwf52JV2Mk78O+CNneIEVaFZ
	YKOrdyD1xSRqGhWdX4WbVInuYcOID6iuSkp/1swdgB1tEaP4yigTRjaEMAdtLMdB
	bTbE0ynijfnUbbTPKDB3Usw+H59T3DnPae13kOTmqZJ6GgQaiaMjC8S7a7ukXUCe
	LjeKW9fUlFrNIl4QtRJEdSX2DnOmM7oz+CKTZiJi64eYWgco3dnSYanKx2U2Aim1
	BMFYMfGEcmtv/IClCSZgX5yV0b7hj1oDkuxhSr1JP6cfXt3Hdr1DMzCproD39SIN
	xfez8ypTL7zud4JsF+vXKqJvIwLJ+4l5fc6Kv6dnmg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797452316; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:Epbpy0RRfUWNVGHMOOlSYbRSGVCL4EqxA8dymZezjtHucse
	V/7T/25PD7sUNXqbvKRG+PBZeNQwVEHt/cvagDqR/Zhh+0+kArn+lP7F+r6pvfI+
	Xnu/BYteq1Z+xZZMFcc/X0H+2Zk4MqDVMaOKW36Ww1zfJQ7Z9rCq3wxyMRa/lCcG
	CY5V2Zo98Q34WYGb9+WVq74BVoycjkaxiS6TveOlD1oX3EnXPOoIyTa7EakmOLnh
	0rF4PrA58GbZ0S9KqMtmx+SZlEoGzlUyMryCypZgjys6CXm5/Uy4oZAoiEQEWk1x
	7LpNT36H9AH1ZxLLqxKyLBRoTil/VAvntTnJSIw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:LGWLfrfm2xZxpDGIf5fpKsl9TIhpK70oWCE/hwTxjAE=:bTpqfXHsdlOr1fYtsh3B2stpeOsQyHu5kg+w1lE3qvA=;
X-ME-Sender: <xms:HPIia8uAbxBpSnvFNEV6Ux3_AOk717t3WnLnHPkhHdDDP1BPyvljRw>
    <xme:HPIia0QM482SSI71wKiE7xEC3zBqohqs9Aqi_r6MuYMXvyD_3VLt8pXk9nUPbhIbk
    KAaGj2izOyvN8-k0aF1m0JPheo5nnylFC2Uj4W9NbCRTWY-2mMvBwY>
X-ME-Proxy-Cause: dmFkZTEqoNhzQyQ8gNqmeKrMO/1OeEMIr/FDqGgBPmRIgLmydF7bqVwm0ILGdTD43N7yob
    ViKimWctMVJRV1MGBSps1u4H8lIONZ9znUTZPvZM/MV/SXcQMzuT0fX7YDlmFngFobNx7o
    KxX/eSPybFD48UIlNKbcINwxCTZpMPz/5Nh2kUPcyK0s5GtccY3Sr3ku2u+7eImj0axzAL
    mB8cce3kKmkP9DzaNuRo2dm9Ilo37/qjPEilsQfKwgC3rsPSMONCoMCOkV7eEvMvJGpmO/
    3GYsO14hNOH4uQIYKzhdQQs1hMJC8CRm4vHNOVIt5bGSY+Mlg1e7+HgTqCKIXWLrtv2/k0
    rhdbjEFUs+e3TQwtH083D2DGzgHBiVvRKRVKcItdNSgUmEDg7Oohn0RuhpQVrVMqfhLrnI
    zekNcC7+d2j6urKlQr04LjY83d1epB8yEZ7nmkZ/LexU2iU/RmrIqxM/9SgG+NYk4rXcNg
    eQx0CGDcmjc0YKROWgiv5FiQt75pteCBhkV3015zlTj/16tmFPygW7zCuembeVSP5QxYcT
    RbCjMRvwLk2D25NeaEbo+tmTAIUuO/dNSdrHbf0JNyz7vHv5lwKrTC87hbzlHAzL/F5T9g
    f75bY1yWpnvE9TNJNWl1ruRjVoC00iVfvkXaHLQZUPZ0AHCZUEgHQ1EToxqw
X-ME-Proxy: <xmx:HPIiay9UnDJgV6ETFsgdOzC_B9cSsVrb1-6fuo1dTs4or29nvx_VoA>
    <xmx:HPIiazLIJ2_b5yVsp3HKa3klp8_CKmy7XTytZKXyaYA0JUcwhYhiqg>
    <xmx:HPIia4sl7MREXQ-C85GH0xacGjGJ5_084Z0tTm3bbcSBNRc68RUDwA>
    <xmx:HPIiayDFNqBuhTNdAAWr5_yxepVjKoz1uFaqSv08Yq1817vaMAtkhg>
    <xmx:HPIia_ZSB6Dtr8Lg-F7urK4UzF-z6vg5zYV8MleeOOSAFaa9OWkCjJoU>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 8FB03B6006F; Wed, 16 Dec 2026 15:18:36 -0500 (EST)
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
X-ThreadId: AboRKyAqtsLo
Date: Wed, 16 Dec 2026 15:18:11 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Chuck Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>
Cc: NeilBrown <neil@brown.name>, "Olga Kornievskaia" <okorniev@redhat.com>,
 "Dai Ngo" <Dai.Ngo@oracle.com>, "Tom Talpey" <tom@talpey.com>,
 "Alexander Mikhalitsyn" <alex@amutable.com>, linux-nfs@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <20261215-b4-nfsd-trace-ids-v1-1-d70bcd5d3ceb@bacik.io>
Subject: [PATCH] nfsd: don't trace the raw value of a kuid_t
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

The nfsd_vfs_setattr tracepoint has the raw values of a kuid_t and a
kgid_t, which only happen to be the ids in the initial user namespace.

Use from_kuid() and from_kgid() instead.  No functional change.

Signed-off-by: Josef Bacik <josef@bacik.io>
---
 fs/nfsd/trace.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/nfsd/trace.h b/fs/nfsd/trace.h
index 45a5db9def39d..f5493b6c3df47 100644
--- a/fs/nfsd/trace.h
+++ b/fs/nfsd/trace.h
@@ -2691,8 +2691,8 @@ TRACE_EVENT(nfsd_vfs_setattr,
 		__entry->gtime_tv_nsec = guardtime ? guardtime->tv_nsec : 0;
 		__entry->ia_valid = iap->ia_valid;
 		__entry->ia_size = iap->ia_size;
-		__entry->ia_uid = __kuid_val(iap->ia_uid);
-		__entry->ia_gid = __kgid_val(iap->ia_gid);
+		__entry->ia_uid = from_kuid(&init_user_ns, iap->ia_uid);
+		__entry->ia_gid = from_kgid(&init_user_ns, iap->ia_gid);
 		__entry->ia_mode = iap->ia_mode;
 	),
 	TP_printk(
---
base-commit: 6753463c9840447944b42fc0415c085e9093db3a
change-id: 20261215-b4-nfsd-trace-ids-225b9111155b
