Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322040;
	b=p5grQA4tdoGVLpAtodpdVpWl2LLbrDE9Zy4koZ5gNmFn0PaG6Qrp2CM7R2JA4hfXYkm/
	 +A2LEnI1/2dsZ2o3syuoeIC9m+4liegnY/R4zXyenwlVuDo0hBMsNIKHSEnemS15ksowo
	 vVLJEtQuMmnHqMf+zrZELLgloLQ9lmm3UxSoBw4VNm7cb77TifypGPDKcewFvaDwYGGMQ
	 0MBEQYGLm2ds3m5iSlzgg0/Gu0uvVr957ncjxEOV3NV0s6QURZQI7c1KMzRyHRkQKx61p
	 NS6whssdPkHgvPl6lriN8MaVZi7oo7LxaX9hrRjF1Mh5HFCiMrdSB8iaF9/QToG40IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322040;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=ONdO12I33iEcDBcFU6upy58HR2NpnjJ4hsF5E8mm7DE=;
	b=MzKFTQuF8stGD0IfaCyKNJnr9K8oxe2OV4iV1+SiOKnvX2tAteIqBI72LSD6T7+thITz
	 /PyTabQbln33yOP3rJmXeFaFNVFOAUud4L6mMbCXoD8twBOmuQXLKmF9lEGizOLuZ1Q3X
	 98P4EQF207LSP7Hoplc3+QZgxQjkfaC0IOC/2QBEU5jkWSoqr1EM3AFlL/puewXnzV/Kw
	 0sl6CYq562mDVlUqeCA/my1nGER6kVwGfd79RLeisHyfsi54wL2pIEKU5l5sFubUuWyZd
	 WEzPA3UvK9Ap9t2EGOfZmVXM3MiuPqCTBTpR2YpinrLjFVrmAu0CO+FOxNrMJSDCQzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=R92elPod;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=vf+exyNh;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DEF4606A31D;
	Tue, 15 Dec 2026 08:07:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DEF4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=R92elPod;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=vf+exyNh
Date: Tue, 15 Dec 2026 08:07:17 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797322037;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ONdO12I33iEcDBcFU6upy58HR2NpnjJ4hsF5E8mm7DE=;
	b=R92elPodDsRXZ5yXLtqSekXK52Gj4CkaK2SYTe9+HDzmrMA0ZQ2ubVLbDjY/ZJZeyLdwVT
	hL+WIwPy35kBMfV0B4k/58lnKhIe5tIMtWXiJy6mjT89f62uS9SsxD+XYwiTyKeN/Cr38g
	WqN/de8SmBgWEWpyBh4y9X70sKgCOa/RqRbbGiiOxgbwBp+4Qf14MLEsPJO3vC2oux7BjA
	rn+L0V6G9qYiNNTVcf079qrT32iZSiRu6mEUbzX0kALJzJvZX960I2OkD1d9fGJ/0ZJoIq
	S9HV3DY8z4J3uRNsOa+Mc61RHLjzhjUfAdcWoga4O22BYigDPJvif3aDVWtT5Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797322037;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ONdO12I33iEcDBcFU6upy58HR2NpnjJ4hsF5E8mm7DE=;
	b=vf+exyNhS0a3UjPlGPS7Ibkdd+1JWlLa3ykLvOPco/Sl8kFHnDO7Ng9AlnCHzZB+4vGjfr
	tW/Xq7utySRwcpBQ==
From: "tip-bot2 for Boqun Feng" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: locking/core] selftests/bpf: Use the new NMI_BITS definition
Cc: Shrikanth Hegde <sshegde@linux.ibm.com>, Leon Hwang <leon.hwang@linux.dev>,
 Alexei Starovoitov <ast@kernel.org>, Boqun Feng <boqun@kernel.org>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261002102923.45846-1-boqun@kernel.org>
References: <20261002102923.45846-1-boqun@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179732203710.3375513.3538616805645036468.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the locking/core branch of tip:

Commit-ID:     806ec4adb028cdce6a1ca41a23f3087d0a7ed6bd
Gitweb:        https://git.kernel.org/tip/806ec4adb028cdce6a1ca41a23f3087d0a7=
ed6bd
Author:        Boqun Feng <boqun@kernel.org>
AuthorDate:    Fri, 02 Oct 2026 12:29:23 +02:00
Committer:     Boqun Feng <boqun@kernel.org>
CommitterDate: Tue, 08 Dec 2026 13:49:31 -08:00

selftests/bpf: Use the new NMI_BITS definition

The definition of NMI_BITS was out of sync after the introduction of
HAS_SEPARATE_PREEMPT_RESCHED_BITS, hence adjust it.

Reported-by: Shrikanth Hegde <sshegde@linux.ibm.com>
Fixes: 3b0e2a22d408 ("preempt: Introduce HAS_SEPARATE_PREEMPT_RESCHED_BITS")
Reviewed-by: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: Leon Hwang <leon.hwang@linux.dev>
Cc: Alexei Starovoitov <ast@kernel.org>
Acked-by: Leon Hwang <leon.hwang@linux.dev>
Signed-off-by: Boqun Feng <boqun@kernel.org>
Link: https://patch.msgid.link/20261002102923.45846-1-boqun@kernel.org
---
 tools/testing/selftests/bpf/bpf_experimental.h | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/bpf/bpf_experimental.h b/tools/testing/s=
elftests/bpf/bpf_experimental.h
index 2893bf0..f8303c6 100644
--- a/tools/testing/selftests/bpf/bpf_experimental.h
+++ b/tools/testing/selftests/bpf/bpf_experimental.h
@@ -367,11 +367,16 @@ extern int bpf_cgroup_read_xattr(struct cgroup *cgroup,=
 const char *name__str,
 extern int bpf_sock_read_xattr(struct socket *sock, const char *name__str,
 			       struct bpf_dynptr *value_p) __weak __ksym;
=20
+extern bool CONFIG_HAS_SEPARATE_PREEMPT_RESCHED_BITS __kconfig __weak;
+
+/* A trivial macro to make NMI_BITS exactly the same as in <linux/preempt.h>=
 */
+#define IS_ENABLED(cfg)	((cfg) ? 1 : 0)
+
 #define PREEMPT_BITS	8
 #define SOFTIRQ_BITS	8
 #define HARDIRQ_DISABLE_BITS	8
 #define HARDIRQ_BITS	4
-#define NMI_BITS	1
+#define NMI_BITS	(1 + 3*IS_ENABLED(CONFIG_HAS_SEPARATE_PREEMPT_RESCHED_BITS))
=20
 #define PREEMPT_SHIFT	0
 #define SOFTIRQ_SHIFT	(PREEMPT_SHIFT + PREEMPT_BITS)
