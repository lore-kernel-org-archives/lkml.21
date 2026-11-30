Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796070491;
	b=I6bMw0UDqN97ZW6n2Tn3UEh96j6ABgukh1c5TbPZenMDcmvXzeHh42RfFO3+N6TqM7Lv
	 uxEKb8bay13Up0PuaqpwGeYozVKhDVV+V//xcUxlxL4hTVckoBIj/24vAfUbSwbZmQP4x
	 YbfQuBdBXjZ57fuYilnP5KArDxeYNIPckvxMnIO8SIs6OP1UhFeIGeAHc/mY6BmBxGg1C
	 65joJfds9Yd5WIadl3X3cjhI+I+Zfah3/RUKjhwtvuSwur67vizx7v2cq0UFVj6inZQ28
	 AWupP2Tngm0lezJCYjnqCR1JK8u+envziKBFHLOWmL6gA08SlNpf4SdmwhvCkNTox3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796070491;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=l9PaIkfAnTomljqOK+EJjCrPE7E9hhw0l9Nc08cJQ0o=;
	b=bYxCQD7hDvPxRKMJrFcmacA/T9A/nB5QozOIJyw1rH/+SUXXpcvRaKShgWOGeNGXq9LH
	 wXAAzwF29q1xXkTSa4WS7l8ltAMXkiu9UZzY9rAOcczgtS+PL0sm8VovJJqI4xxkGncWu
	 Cz5pYWSLBy2WV1D61JCzDUsqN+Ok15QtcJ+rDDpM5YQW/DxJUNYdwXWswxEu80JDJezDY
	 0g307BYJ2fOYUrAKl8F+vT44RTzsHthh1IQ5CKIWqZEHaYf73T38Z/+BbDjbnxaqlg/R2
	 b1iOcuLdctJIyNmTfo+7sttfSCqU12B/Cafuh4KQZsYqy4/Hj0drOG4OQOi22xhUWuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="2XA+VTt/";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=kRx5YbhM;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD0FC606A320;
	Mon, 30 Nov 2026 20:28:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD0FC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=2XA+VTt/;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=kRx5YbhM
Date: Mon, 30 Nov 2026 20:28:07 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796070489;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=l9PaIkfAnTomljqOK+EJjCrPE7E9hhw0l9Nc08cJQ0o=;
	b=2XA+VTt/PPh3INkuNmQuEihV67Da4uOXRXprJ+RVgI/Z0BEfgmUQUGOnKI204gEFDTD7qX
	X3LpEAoBgCGox2KoKn31NXDSwOLeQx2fzGryMr/0epVA12E/7rHovWqNWjEKOKHuIYnOJL
	k2ngl49IJ2hGfc53VMvx0pphhhlvOc3a7rhuChj1mbepqClkTgD6NHrw1/hMzojtYXTbXA
	28ZpB9lQaKdXPs/WFSoSH4XxKe2Wo7Fes8MeLsPnpxuLr12MzJGkmVJba+zJVaSMZwFaxS
	dudfzXkS3u7CxOtNahNJetMh4MIgrKBH5tSLXAUclEYYjBlxHZX49tOIFgjjtQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796070489;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=l9PaIkfAnTomljqOK+EJjCrPE7E9hhw0l9Nc08cJQ0o=;
	b=kRx5YbhMzIptqJKYVfY+AeuZKCAjvo9LfVjkEaT37Zx3TBm6R3PcKQH8vrH/pH0iNrgWgn
	xeZ/5puePaiJeeBA==
From: tip-bot2 for Thomas =?utf-8?q?Wei=C3=9Fschuh?= <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: timers/vdso] vdso/gettimeofday: Add support for CLOCK_BOOTTIME_ALARM
Cc: linux@weissschuh.net, Thomas Gleixner <tglx@kernel.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261110-vdso-alarm-clocks-v3-3-8f3c0c5b5a11@weissschuh.net>
References: <20261110-vdso-alarm-clocks-v3-3-8f3c0c5b5a11@weissschuh.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179607048794.1190409.2943589756732413277.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/vdso branch of tip:

Commit-ID:     4a01fe378e1aa596dbda7073ecb28f47acbb2b9f
Gitweb:        https://git.kernel.org/tip/4a01fe378e1aa596dbda7073ecb28f47acb=
b2b9f
Author:        Thomas Wei=C3=9Fschuh <linux@weissschuh.net>
AuthorDate:    Tue, 10 Nov 2026 13:19:34=20
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Mon, 30 Nov 2026 18:05:19 +01:00

vdso/gettimeofday: Add support for CLOCK_BOOTTIME_ALARM

CLOCK_BOOTTIME_ALARM behaves exactly as CLOCK_BOOTTIME as far as the
vDSO is concerned. The vDSO library can handle it automatically
correctly. Only the basetime needs to be maintained during the tick.

The namespace offset is already set correctly, although it was not
used before.

Reuse the CLOCK_BOOTTIME basetime for CLOCK_BOOTTIME_ALARM and update
the userspace hres clock mask to include CLOCK_BOOTTIME_ALARM.

Signed-off-by: Thomas Wei=C3=9Fschuh <linux@weissschuh.net>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Link: https://patch.msgid.link/20261110-vdso-alarm-clocks-v3-3-8f3c0c5b5a11@w=
eissschuh.net
---
 include/vdso/datapage.h | 2 +-
 kernel/time/vsyscall.c  | 3 +++
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/include/vdso/datapage.h b/include/vdso/datapage.h
index ac4172a..98084b4 100644
--- a/include/vdso/datapage.h
+++ b/include/vdso/datapage.h
@@ -40,7 +40,7 @@ struct vdso_arch_data {
 			 BIT(CLOCK_MONOTONIC_COARSE))
 #define VDSO_RAW	(BIT(CLOCK_MONOTONIC_RAW))
 #define VDSO_AUX	__GENMASK(CLOCK_AUX_LAST, CLOCK_AUX)
-#define VDSO_ALARM	0
+#define VDSO_ALARM	BIT(CLOCK_BOOTTIME_ALARM)
=20
 /**
  * struct vdso_timestamp - basetime per clock_id
diff --git a/kernel/time/vsyscall.c b/kernel/time/vsyscall.c
index fc3313d..4231b04 100644
--- a/kernel/time/vsyscall.c
+++ b/kernel/time/vsyscall.c
@@ -69,6 +69,9 @@ static inline void update_vdso_time_data(struct vdso_time_d=
ata *vdata, struct ti
 	vdso_ts->sec	+=3D __iter_div64_u64_rem(nsec, (u64)NSEC_PER_SEC << tk->tkr_m=
ono.shift,
 						&vdso_ts->nsec);
=20
+	/* CLOCK_BOOTTIME_ALARM, copy of CLOCK_BOOTIME */
+	vdata->hres_coarse.basetime[CLOCK_BOOTTIME_ALARM] =3D *vdso_ts;
+
 	/* CLOCK_MONOTONIC_RAW */
 	vdso_ts		=3D &vdata->raw.basetime[CLOCK_MONOTONIC_RAW];
 	vdso_ts->sec	=3D tk->raw_sec;
