Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583614;
	b=t+BStpLH5jFw6o+geAHGinuDv6RR3cDc04owhDB41j/2TDOBIKSUIXkS/9/7la42suKC
	 uXC5PDTgLpD/L9+qDJA5VnnuwGQFR40seP6dJHZCHkul1k3Qx48WORoS+TbrMsu34Jy1r
	 Ia5r2Uj+s9Zz/bAVnyIIUP8oKsyBKSvx6fOSi94hcixesVp/KG5swqnqd8GtXGtShPgXe
	 Hg1xjmiLwyuLlB+AyoJjxuLiPpjse/7Bac95RHHhzf4CpJH2FJeU8th69aRiiXj7lY2Tn
	 cTwU0KSbaWoPvhhOyzfXExdyS3kej8ZHtA3QoxYSQ5wjDNX3AGb54IJea5jDCELeYQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583614;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=U3nsEmnw3axdmrBwlpCJh/pvkN+qy8fj2gwe6VX09aI=;
	b=X4sSouCUsCP9pDQveEwlk8JdQR/Y6KUCYQsTlPqw35uN6unC5i3Bx0G9chuMa7xUAqoI
	 si64xjqqOQIf0KkYOuA8W+qNMEvk7WkdhK010T5eMsyo1cpsKl9H5QKS55nSZJVV0mfgC
	 9VBZytDqf3UPSIHOHDUGhD6oRxCzHMfwAi4lgXx+VrIOEeIrvzQFEBUG9lR0b8PTflkDP
	 Vgy+bD+IpVJympJ4YMXASUdUTR77yBY5GD3YqZ5/UkGBZKjSJxZMc1qqJDoBWC1v2xBS9
	 Q2jvlXDAaXdGw5C9QhkfaerlarYHTv5YHAdXuycEAuKW3tCqGjGcJf5hbMykpjB51Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=3epcCxZS;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=79DypqCP;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B10A606A682;
	Sun,  6 Dec 2026 19:00:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B10A606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=3epcCxZS;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=79DypqCP
Date: Sun, 06 Dec 2026 19:00:04 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796583605;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=U3nsEmnw3axdmrBwlpCJh/pvkN+qy8fj2gwe6VX09aI=;
	b=3epcCxZSd8wk8WZ3AoedmxfnN6ZsxbfDIRzjY9fRzvr2vxs+tuZfk6gjBMVXsjLkfLdgKg
	To0v8DRspawP9Bpqpl+EKIj4x4gen+16+SnRXfO6lR6YDPkgV8p92KDI1fGbhapo/N0io6
	vE81ai/hGEzVABkM862SC6qxM0t2UDACimQM0z1T2JywmBQTNGVZRpmW1qqZChuQ1BtfM/
	Bo4YwPE0hH8aqVYdi+NiRhFOp66jamLvSK+tvv3ySteVYUkLEBY0+ybO2vndNt7Idem13H
	mgVCSDRF1ZLxoXryAaOm3476TfPHfV18Pqz6moXzOTS45ijUw4voYIfjc081cg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796583605;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=U3nsEmnw3axdmrBwlpCJh/pvkN+qy8fj2gwe6VX09aI=;
	b=79DypqCP9KfuDjhK/Zd52m0FUeNln9zd6lISs3zAU2SyXSM/RRFZWz8I1FNBqLjsIuMG8N
	Az8F7bGG8OfDa1DA==
From: "tip-bot2 for David Woodhouse" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: timers/core] pps: Always use ktime_get_snapshot_id() for pps_get_ts()
Cc: David Woodhouse <dwmw@amazon.co.uk>, Thomas Gleixner <tglx@kernel.org>,
 Yuan Wang <yuan1.wang@intel.com>, Rodolfo Giometti <giometti@enneenne.com>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261106030856.2538039-6-dwmw2@infradead.org>
References: <20261106030856.2538039-6-dwmw2@infradead.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179658360413.2286038.3195722873138115046.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/core branch of tip:

Commit-ID:     cb4ed4a0eba2d616f41f2ec2e252ddb2527df1fc
Gitweb:        https://git.kernel.org/tip/cb4ed4a0eba2d616f41f2ec2e252ddb2527=
df1fc
Author:        David Woodhouse <dwmw@amazon.co.uk>
AuthorDate:    Thu, 05 Nov 2026 19:08:54 -08:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Sun, 06 Dec 2026 12:07:39 +01:00

pps: Always use ktime_get_snapshot_id() for pps_get_ts()

Without CONFIG_NTP_PPS, pps_get_ts() fills in ts_real with
ktime_get_real_ts64(). Use ktime_get_snapshot_id() unconditionally so
that PPS timestamps always come from the snapshot machinery; only the
raw timestamp remains conditional on CONFIG_NTP_PPS.

This is preparation for the next commit, which corrects the snapshot's
::systime for the accumulated ntp_error. That correction should reach
*all* PPS consumers, not only those on CONFIG_NTP_PPS kernels.

The cost of the snapshot on a small ARM board (Cortex-A53, 12.5MHz
arch counter) is 38.8ns from the pulse handler to the counter read,
against 23.4ns for ktime_get_real_ts64() =E2=80=94 both small against the
~2.8=C2=B5s measured from the pin edge to the handler.

Signed-off-by: David Woodhouse <dwmw@amazon.co.uk>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Tested-by: Yuan Wang <yuan1.wang@intel.com>
Acked-by: Rodolfo Giometti <giometti@enneenne.com>
Link: https://patch.msgid.link/20261106030856.2538039-6-dwmw2@infradead.org
---
 include/linux/pps_kernel.h | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/include/linux/pps_kernel.h b/include/linux/pps_kernel.h
index 00b8409..35d6ac0 100644
--- a/include/linux/pps_kernel.h
+++ b/include/linux/pps_kernel.h
@@ -100,14 +100,12 @@ static inline void timespec_to_pps_ktime(struct pps_kti=
me *kt,
=20
 static inline void pps_get_ts(struct pps_event_time *ts)
 {
-#ifdef CONFIG_NTP_PPS
 	struct system_time_snapshot snap;
=20
 	ktime_get_snapshot_id(CLOCK_REALTIME, &snap);
 	ts->ts_real =3D ktime_to_timespec64(snap.systime);
+#ifdef CONFIG_NTP_PPS
 	ts->ts_raw =3D ktime_to_timespec64(snap.monoraw);
-#else
-	ktime_get_real_ts64(&ts->ts_real);
 #endif
 }
=20
