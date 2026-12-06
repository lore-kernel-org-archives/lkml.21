Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796601109;
	b=K5ryK2Obu3kVPnxSLmLG15XeVHz8C1w+2P4XVKSZwvDbYWmjOQ8gd8ZDMSv8lrH+8PO8
	 UzYw+yedaArH9szr2adOED5KyBITqQIAkpjUjt5zZ45FwYgNuGSIvTUmMySs5lPc7+Z5x
	 +2o1S7wuApmejMKOG93RBNohMcwT7oRTOROJbD9wttEci/Usl5KBsRb2c3BFuh4JbQok0
	 JAzmKItmRsVjOYfPRYc+i51HnYEQJ52yglMv0QZrW1ZHD0Qk9XliaQBPRB+RF572nSXWJ
	 66KySRrdgsVIN+GYdKnUPrlAXBl4kVXAEWDBUSa1HIKi1IybfXXJtIq3VxorNPta9Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796601109;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=ERE1n/ckoxcCrGiNu3KV6fs3kwQjh7dxb5guRAhVieU=;
	b=lOW1RI0ZlvdFGB99SV7UiTPIEx7NwdIL4h5ytIJsvMZ8cw6VOZKTRImIFokCciLnZO2g
	 bavOUnbpFceGRvpfU37APkwqecG1+x5Ze/BcY12MTz8zNLWhR035ZpOMfY1qKmCFuazqv
	 XnCq2+fdSkgIj3JzqPXP9wLN8jorX5bjqN8APkHDWJc+3j50n11/NYv5eqQrkfv7wwZVR
	 1a4OtvJSKKZgrO8v7wUv5jfgKjeBb16N562b3IVQ7nEJHTc7vJr+CkvdwUVzYT8+aFY1p
	 UJ6+5CtbAaMqZEsDus2WwCTZYgUt99h4LkxU4lRjqnFRtdJhuDRGKsVaOlZKQosJKFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=itkIBafX;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=b5RLIKfD;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAC94606A321;
	Sun,  6 Dec 2026 23:51:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAC94606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=itkIBafX;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=b5RLIKfD
Date: Sun, 06 Dec 2026 23:51:45 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796601106;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ERE1n/ckoxcCrGiNu3KV6fs3kwQjh7dxb5guRAhVieU=;
	b=itkIBafXxs3LBDDwPSEX2WpJTXGeBDIkUAO0OxHfmlB0lnS+ZrjJS6PIU+Yopprx2CFZDD
	IIbG3MaLHWuYqQk5GhOoJ8yvJJdIfsmoqnjcVNj4n+HguB5K5/dXXj6h2AnrBED8m4AEFQ
	hnRH/gdl1iMQlKx62+0IiuFtBFjYnyiDC9T2qRf+wNw4kOMKDXOngoNjyeV+bTSvtdzk7G
	GEXVVr+I+orrRZtQ+lP1xL1KAdjFtxMhZXT/mBkocosNTrQiEwvvWbMrybkNMFHh5gcYMb
	M3WHORnud50gjZ+OFh39N4ROs9dQwMoWzK0IFYvp+uNAWCVZUbVT86DwMCaxog==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796601106;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ERE1n/ckoxcCrGiNu3KV6fs3kwQjh7dxb5guRAhVieU=;
	b=b5RLIKfDXgU0MSXKwU4s0sCC6HPfNm6F+4XQVy9uakBc4VSaFpZJzAG+l5FogU8QsKyRuX
	Ey9raBGv/kv91/Dw==
From: tip-bot2 for Thomas =?utf-8?q?Wei=C3=9Fschuh_=28Schneider_Electric=29?=
 <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: timers/core] timekeeping: Drop the clockid_is_aux_clock() check
 in aux_get_res()
Cc: thomas.weissschuh@linutronix.de, Thomas Gleixner <tglx@kernel.org>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To:
 <20261203-timekeeping-aux-conditionals-v1-1-e691a3889a80@linutronix.de>
References:
 <20261203-timekeeping-aux-conditionals-v1-1-e691a3889a80@linutronix.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179660110508.2286038.9430017577145682514.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/core branch of tip:

Commit-ID:     75f6e7f596308bfacc3ccbac89c6e9c06756d8a9
Gitweb:        https://git.kernel.org/tip/75f6e7f596308bfacc3ccbac89c6e9c0675=
6d8a9
Author:        Thomas Wei=C3=9Fschuh (Schneider Electric) <thomas.weissschuh@=
linutronix.de>
AuthorDate:    Thu, 03 Dec 2026 16:12:51 +01:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Mon, 07 Dec 2026 00:48:42 +01:00

timekeeping: Drop the clockid_is_aux_clock() check in aux_get_res()

This function can only ever be called for an auxiliary clock.
The additional check is dead code. The original intention was probably
to check for a disabled auxiliary clock. Changing this now would break
the ABI however.

Remove the pointless check.

Signed-off-by: Thomas Wei=C3=9Fschuh (Schneider Electric) <thomas.weissschuh@=
linutronix.de>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Link: https://patch.msgid.link/20261203-timekeeping-aux-conditionals-v1-1-e69=
1a3889a80@linutronix.de
---
 kernel/time/timekeeping.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
index 905b9dd..668ebb2 100644
--- a/kernel/time/timekeeping.c
+++ b/kernel/time/timekeeping.c
@@ -3416,9 +3416,6 @@ EXPORT_SYMBOL_GPL(ktime_get_aux_ts64);
=20
 static int aux_get_res(clockid_t id, struct timespec64 *tp)
 {
-	if (!clockid_is_aux_clock(id))
-		return -ENODEV;
-
 	tp->tv_sec =3D aux_clock_resolution_ns() / NSEC_PER_SEC;
 	tp->tv_nsec =3D aux_clock_resolution_ns() % NSEC_PER_SEC;
 	return 0;
