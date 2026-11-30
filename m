Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796072818;
	b=u6wpcRY6bQRyiwHiSy086j2I59Zjs+znG2r8V9OxZz+2DTektp0Imcqo0MasrprwZdk0
	 Eqyi2F/k/kA9DI/0YVoQQiZOg5+xuetiPtDl3GgxWUKcwG5+WcKRj0/UvFHKfqxGr6gx0
	 FPUSszLB01q+AhV+nt8V9jtKmIZkBrCOaPCq3cxHaVPJG7G+UEXMlAJn7vq+MdhvT2PXG
	 j6GAiNhXND9KjX/6RUB1765STH0PwcAlWc3YTmxWGuUHzHSwUoa0xBKo0Gxb0I3GQVUMT
	 nLlTNtv/zYFGB3iK/AjeJ3K9bnJaieNujwzhhW76XZamFhkO9lU9CrAit6pD1wBDH+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796072818;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=FBlUdvPLPCzPfQTO6ykhWNGIdq87WEQek607iHAsu+8=;
	b=wgNEe8wfvIompPJwkBD2HejpXj0g7Rca/0xhOOOFuQpD04jOeKi+7lpQjY2rZ2914UlQ
	 Ys6FksJerm3kTusM7NRgXmjEoeTE0t+Cs7pyKcdJKwCn4yf6fNixZkpSEeJblmr3D1l1d
	 ruMbWIM5RQ6gkbrxAcvoz2OTARqDKyxyhA4wH3GAZg4R/UP3dGSuPTDtEbItOlfx++edY
	 NlOCRn6/O9ofjDK1SgBTSmSICHja4mPlS2dwSluA/AodY4hqx77Yxg7vHf+6KvNyerdIp
	 1Faqucvt1IX0Y26WotFiQB/5AsU0wTOFdFxy77A+zQdQ82Qyx09rKzlimtsubtjqywA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=nv0oWLSV;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=UR1sEOoE;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F816606A31A;
	Mon, 30 Nov 2026 21:06:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F816606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=nv0oWLSV;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=UR1sEOoE
Date: Mon, 30 Nov 2026 21:06:53 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796072816;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FBlUdvPLPCzPfQTO6ykhWNGIdq87WEQek607iHAsu+8=;
	b=nv0oWLSV9cGKtGWuoz5XaiY7QaZ9BWX6W8z4lgTGeP87g2f47RQlHOUpdbN6xonvs7uQdM
	QISBouSTazYhkXxzbm6bacVBKJ/ujCpYYUSgySquaPb7FJlDdPxH1AUwXqmU+3FScQGTIq
	6fJX4PjgxhoG3G3F7KoFit+ZLJFyLVYoZnJcZgHISPM9AgYV33pFk7Aw5jD0qp78kh+eX1
	VVsLd+g/IqcQIAT7CRVR3prCa74KyEkNhykuF00D4Vf94+Xz2WKEeXfR1SnR/bpGcLpLSs
	6wqNd/zoAicf3O73QAu1DRTtd3NeFEXoOCJkg6up633l3mlQ+HeEV5yFjtMSNw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796072816;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FBlUdvPLPCzPfQTO6ykhWNGIdq87WEQek607iHAsu+8=;
	b=UR1sEOoEtS3pUgE7IJOkAKgk7OI4rgMggFgeS3EwsFfg/53fIXR3SR1I9YFbAEVmlagiu2
	Vd+9B+bWvLGksdAg==
From: tip-bot2 for =?utf-8?q?Andr=C3=A9?= Almeida <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: locking/futex] futex: Skip test_futex_robust_unlock() if not supported
Cc: andrealmeid@igalia.com, Thomas Gleixner <tglx@kernel.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261115-tonyk-robust_futex-v8-1-a4fe47333a28@igalia.com>
References: <20261115-tonyk-robust_futex-v8-1-a4fe47333a28@igalia.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179607281326.1190409.7012612890920571546.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the locking/futex branch of tip:

Commit-ID:     39cc4e512ebcd2a6d106d710285040a4e43c2dd9
Gitweb:        https://git.kernel.org/tip/39cc4e512ebcd2a6d106d710285040a4e43=
c2dd9
Author:        Andr=C3=A9 Almeida <andrealmeid@igalia.com>
AuthorDate:    Sun, 15 Nov 2026 14:31:10 -03:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Mon, 30 Nov 2026 22:03:35 +01:00

futex: Skip test_futex_robust_unlock() if not supported

Skip test_futex_robust_unlock() if FUTEX_ROBUST_UNLOCK operation is not
supported.

Signed-off-by: Andr=C3=A9 Almeida <andrealmeid@igalia.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Link: https://patch.msgid.link/20261115-tonyk-robust_futex-v8-1-a4fe47333a28@=
igalia.com
---
 tools/testing/selftests/futex/functional/robust_list.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/tools/testing/selftests/futex/functional/robust_list.c b/tools/t=
esting/selftests/futex/functional/robust_list.c
index 895e6cf..5076a68 100644
--- a/tools/testing/selftests/futex/functional/robust_list.c
+++ b/tools/testing/selftests/futex/functional/robust_list.c
@@ -792,6 +792,9 @@ TEST_F(futex_op, test_futex_robust_unlock)
 	ret =3D sys_futex_robust_unlock(futex, FUTEX_ROBUST_UNLOCK | variant->op, t=
id,
 				      &head.list_op_pending, variant->val3);
=20
+	if (ret =3D=3D -1 && errno =3D=3D ENOSYS)
+		SKIP(return, "No support for FUTEX_ROBUST_UNLOCK");
+
 	ASSERT_EQ(ret, 0);
 	ASSERT_EQ(atomic_load(futex), 0);
=20
