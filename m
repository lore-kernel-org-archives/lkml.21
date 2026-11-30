Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796010796;
	b=Ef17kvMHrnmh8rUY+JQPKenNCtVvgdIgtqyw8h3Cm9dK/rh4gJiuZFIEjx9W8lWAwLjQ
	 AIlRVjHWKm7wI4IaewX+OsTSvhbol4V2K2mZ8EPKSIyDfoh1XqgTrkCGd7+NXvqSKBihC
	 dDb23kgoajHzhe5D3sgVJk1qF3q+CZCUStyYCwJ/GrTgX4gmILibBLgjc2a3MQ+Dfa/yJ
	 bRHOcgfdjg5nA/ez8cUOK2r4PIBIudXYxPIMGIXAakQni0KgAS/RHyDBg9Fik0WuJyScS
	 YR1Zf93KTs3EQX9k57vztGXUOeOG0yxGv/K3y3JZF6oX3cl/AIaKSy2d0atxnKtrsQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010796;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=s4nelhX2u1T/F25ppdhMaQ/Ejopit1XJVC5wLwRqXtk=;
	b=jWl26wnkYUzQwB0vlP9XfD2r7U/en1CAr50j+fVH982L89i33RgrI79JQrz2vbWhIlxN
	 aIzC7TRlDKYGoGC7b6p72izhPH0R6AeZDYjaHIDh/rkyL0VQLSRBsmvD4yPatb/tWs4qK
	 FiVM+SR6DsnX+Xhyk8p9w96ynHgRhqXsGN493d/AZ4b8cpkJq59zeHlqQPZVxMBwEIx7I
	 cBQHvGmO3lqbALlF0kiEP1Vo17vjmK9MSlZkZI1wk9E8+Wb1g0xTVvySBZ+lpZJxpNlFO
	 ZoWOS5p6DtnO1ew8Q6YX7HqQg9icJJKwwD2Yxo9elfHZfUeznePX4F9lOAZWfIOF4pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ekkH3Edg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jDRNUO4M;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE57A606A329
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:53:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE57A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ekkH3Edg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jDRNUO4M
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU2QGie3631484
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:53:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=s4nelhX2u1T/F25ppdhMaQ/Ejopit1XJVC5
	wLwRqXtk=; b=ekkH3EdgV8jy4rd6VekMLKsq4Jt02Gu8nvRi9l6MUnrBcS8Ce+S
	TswQ7O1b8OTW5rywxLZYZLLdgi6hDiXCgBYTXRSFMLBtQ1HTEoc8T7H4DeuKnmUV
	CrwTPoySjiZLI3ZrRfNAAL5cZe3c8XKj5684U7WuWhcb8wH36S3Hryiqm4vDxE1k
	Y3IxwuUPOXDs69cyuh+JS7qExsJKwezL9+wXs6sEr00hU2fB6Yk2gERC/ZoDYtZP
	93JJyEUYm848hX/35NaXQsaCHrJTzWMmISnkGo6XZ0ThM3VGlC42ngrS1dXeYSVi
	jP8yCeTP3wq72/6ndp0NJwDhvUcEvwwYHwQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j90c1r7ga-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:53:14 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4092b645aso8501632a91.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 19:53:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796010794; x=1796615594; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=s4nelhX2u1T/F25ppdhMaQ/Ejopit1XJVC5wLwRqXtk=;
        b=jDRNUO4MJVlkuBuLHV2qBQY6dJ4pz1mPLt1rIoz5f+fOUKK466ld7Tf8nMsQmA7ZGV
         qC5BAZ8aDybpvr7GCxwEbaJi8IP6Nin/UvqNHC8CYVq+54qoHOhFJIf3ZR2G1lBNWLdj
         wQtd+8AhlmJqbM+VF1kktuf51GoHtgW93vwyzBDzWchFc/XaEIzbRgMuQj3EvEfKs0Vj
         0qWxUR3fPyS1mE5d2e1OFg/u7ejZTpUaD+6EaQ6PyIFLNiUS5VhJyVXRSBgV3uwtv6DN
         Ilm+JDFDhgm38bSXGbX5iXBiPpkYONUY4AmhsOpXQdfxXoxaMvtgQtEy/gG+B23MdQvd
         89Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796010794; x=1796615594;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s4nelhX2u1T/F25ppdhMaQ/Ejopit1XJVC5wLwRqXtk=;
        b=qX0M/+Lb1oBKyKdsF/6oIdSaat9KW9mItD2AR608oGNpP2XQW7E9FKtgi6tVvNY8v/
         fTTIMUjmB0rTUbxPkr4PJYvlnHdCsuRq4ZlyJyik1WxNOzqPOksvLL6CvAMIpcPKsh9N
         c2a7I9T0onI/chvTObkBRCVuM3PA9BHxAWRvrO6b/ZzPN+OZS6igo49OhdYxYYRihOIV
         /v3nnsgRiS2PU6du1PLSeTBDCfMleo5pVEIEg5342LNhfu1ZuIimBE6dJk8xpY44FFzK
         Pw9pmc/INH77QpFJHPrqDbFbsiUQLmGTAi0vjOFtjB4ZyC1i29Y102XUTkS5QyveQJhm
         ApgQ==
X-Forwarded-Encrypted: i=1; AL+hErE79YbSGHvr3a378An+qungMCcSSDMhtfpjIfSq4tYnHmhjHXmQwIa/2+MxYG9+oSpPaGuScUk+E+WGksE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9dQUDkTxFBvJpdBTJcHx/RHWJCtu1NwmHfU4zfVjjCfBBl8Bop
	wgWyJ1/NGQu57AZ44IFyM9Qq/nBjpUUqhdHFYwlRujGL1tY3Erbi80lxu1i8ibbU4UfRwNTsfbv
	Yt9/nnAmxX6E5Oz9JTKnQvGrfKfpbVlb8jDhWdlAlZc149hYhqcJMvc6BSzg4O6YOXyI=
X-Gm-Gg: AZFdTZePNxqsl82Swr06wS/15pt8IamiCmb2WrijkpvfDt7yRjebOzpNrlReN16dvK3
	793Wtdm/hT56KAl8y8muRk66/tuF8Z9QS7ixYfkPJuJjrjfZjhy0xgcPZnUedSwofghhqF8JGJD
	o1e7vLtO74rMptErffVLdrxk2OuNVr54Ql2tvtEhyIgYXQXFNEKEXG/pXAoHS2ZgJVpuzStKbj3
	41/9AqTvceQ82IAtROCpMerWPGPNFvKY+9Mk1pL+XSOoNHqH9ZY+JgYshtIGh+Q32ujnjPlwmMs
	11ZXSjubHUTR2nG0KiTDY7CSupZo6TnTq8/7P1lnEClPp1tRwavgNDu8Vi9aqCVSCKXgrDyNrNr
	9luL25MyWmN0psfx38F06/S+tlChqBKexyw5LneElASw9YxCFB9vBr47zgtCm1nG/72TP8/iRsh
	YI6CdxxYmT+lrK5xgXpSIQtT4rq/zJGshH9IB/
X-Received: by 2002:a17:90b:2701:b0:3b4:1bf1:9873 with SMTP id 98e67ed59e1d1-3b41c8dd1b8mr30709122a91.19.1796010793573;
        Sun, 29 Nov 2026 19:53:13 -0800 (PST)
X-Received: by 2002:a17:90b:2701:b0:3b4:1bf1:9873 with SMTP id 98e67ed59e1d1-3b41c8dd1b8mr30709104a91.19.1796010793099;
        Sun, 29 Nov 2026 19:53:13 -0800 (PST)
Received: from ap-kernel-sh04-lnx.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b776a14sm23430972a91.2.2026.11.29.19.53.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 19:53:12 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>, stable@vger.kernel.org
Subject: [PATCH] misc: fastrpc: fix self-deadlock in fastrpc_notify_users()
Date: Mon, 30 Nov 2026 11:52:46 +0800
Message-ID: <20261130035246.4119744-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Authority-Analysis: v=2.4 cv=R7+WitRX c=1 sm=1 tr=0 ts=6b0cf32a cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=NKB5VaQWgBQ8oi6KwrwA:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: SgXcLd63PwX3HxcwyZ8cYwPK9Asc5oJK
X-Proofpoint-GUID: SgXcLd63PwX3HxcwyZ8cYwPK9Asc5oJK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAxNSBTYWx0ZWRfX+YqwQwTaxno/
 2EO96Iv60ZC7EZucjoy0azvgt4oOn265lMP7a8SZnqGO6D0mdYvq4Lz3F/F/ZyO9xr/92EhhKvs
 475OwIVRp6U6XwUHl26vTP6skLsoBJ2jhPuB3NoG3SNvaqfc2dJ3F/k6qleH/vaRBMZZm5Qmd1c
 1uLG+WeKB/boY0uDzQmWVonqCxNhgidHwCWVk21nLJtDK03rxFWBlbiKmSet8g6Ueyu5xRyYevk
 1MXpNxaIq5Z99bd7TlblZm2J/LzzDQFq2Tfn8v8rt/NRhZ7u+8ipBKzU6n86cxwEdDrNjwvuvh/
 D0GZpiXCxcIXooigCrsmo5jQpcwsjKToZpYOhpvtsP1FNmkZkWTRVydL/gm+q/SoFrKql1khb5H
 Oy46EY9f2j+vE1uq//xfyMirNkdBGIFStb7WQZgIDl5yvyXUy3n0jOyDdZMF8E4Pp0CrWeCMRsl
 X6FgnsKb503eS9iPiNw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAxNSBTYWx0ZWRfX2dVChTIOmdP2
 74VVopUV4uKtssZ7i0DLB7dH8NV1VSEgrLPndYba0v5gi8Q+kbcSbFfy7ZgwO0kHFZGkglAWVtS
 H8bNIljUNA3VNkD+KxZHQNqwPScbF/s=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_01,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300015

fastrpc_notify_users() holds user->lock while it walks the pending and
interrupted lists, and calls fastrpc_context_schedule_put_work() for
each context. That helper takes ctx->fl->lock, which is the same lock,
so the CPU spins on a lock it already holds. Since the caller,
fastrpc_rpmsg_remove(), also holds cctx->lock with interrupts disabled,
the CPU is stuck with IRQs off. Any invoker woken by the preceding
complete() then spins on fl->lock as well.

This is hit on every remoteproc stop of a DSP with an active fastrpc
user, e.g. on Nord Ride:

  echo stop > /sys/class/remoteproc/remoteproc1/state
  rcu: INFO: rcu_preempt detected stalls on CPUs/tasks:
  ...
  Call trace:
   queued_spin_lock_slowpath+0x248/0x340 (P)
   fastrpc_internal_invoke+0xa8c/0x13e0 [fastrpc]
   fastrpc_device_ioctl+0x6e8/0x10c0 [fastrpc]

Add __fastrpc_context_schedule_put_work() for callers that already
hold fl->lock, and use it in fastrpc_notify_users().

Fixes: 3f645f6884b5 ("misc: fastrpc: fix context leak and hang on signal-interrupted invoke")
Cc: stable@vger.kernel.org
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/misc/fastrpc.c | 24 +++++++++++++++---------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index 5375847d8c9a..be183e55faa1 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -661,18 +661,24 @@ static void fastrpc_context_put_wq(struct work_struct *work)
 	fastrpc_context_put(ctx);
 }
 
+/* Caller must hold ctx->fl->lock. */
+static void __fastrpc_context_schedule_put_work(struct fastrpc_invoke_ctx *ctx)
+{
+	lockdep_assert_held(&ctx->fl->lock);
+
+	if (ctx->put_work_scheduled)
+		return;
+
+	ctx->put_work_scheduled = true;
+	schedule_work(&ctx->put_work);
+}
+
 /* Schedules put_work at most once per ctx; racing callers may both try. */
 static void fastrpc_context_schedule_put_work(struct fastrpc_invoke_ctx *ctx)
 {
-	bool do_schedule;
-
 	spin_lock(&ctx->fl->lock);
-	do_schedule = !ctx->put_work_scheduled;
-	ctx->put_work_scheduled = true;
+	__fastrpc_context_schedule_put_work(ctx);
 	spin_unlock(&ctx->fl->lock);
-
-	if (do_schedule)
-		schedule_work(&ctx->put_work);
 }
 
 /* References held by ctx are left intact; only list membership changes. */
@@ -2808,7 +2814,7 @@ static void fastrpc_notify_users(struct fastrpc_user *user)
 	list_for_each_entry(ctx, &user->pending, node) {
 		ctx->retval = -EPIPE;
 		complete(&ctx->work);
-		fastrpc_context_schedule_put_work(ctx);
+		__fastrpc_context_schedule_put_work(ctx);
 	}
 	/*
 	 * Invoker ref for a parked context is released by fastrpc_user_free()
@@ -2817,7 +2823,7 @@ static void fastrpc_notify_users(struct fastrpc_user *user)
 	list_for_each_entry(ctx, &user->interrupted, node) {
 		ctx->retval = -EPIPE;
 		complete(&ctx->work);
-		fastrpc_context_schedule_put_work(ctx);
+		__fastrpc_context_schedule_put_work(ctx);
 	}
 	spin_unlock(&user->lock);
 }
-- 
2.43.0

