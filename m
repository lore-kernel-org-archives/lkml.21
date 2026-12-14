Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240669;
	b=dXN+yg+YE6Pvv2ntOut6heJfslnOU4NnSOGRmt2kLc/FzWVEi9ylKu0EViYratn22A0F
	 kyE/8wH50yto85ifhL6ZK/5e1jH7xIl6shzmBGZvrI19XuSbl8wUjB3yoqYIMssGWD/mG
	 zl88Oko9khYgnydx1z3Yi+lJfx7GtpjPsVyG/6ATXBTghB1HIg4nH/NsIHWjKJmsrYKHR
	 6T//MlGSzErNXn8onCggubLmZ17NpwZWuB6OZw820zn790BoHAHwDCHs5ZE/7tXkrvxcY
	 4k6SJ96bevQuCTLQOPCb/eBOD9EOGiB+lN7p4J9UtipCd3ThHns+Zdd8353uYaqmMJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240669;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=wNgtwIHawMLP1UCC7Ov3r5A4ZD3toCukmZhnQWJRX2M=;
	b=d6RVgBg//o2NI4UmQbqToCF85tgEyEsafaQja64ynPQxj5bRG4Ysjo2ilKYYHwPAPnJ1
	 eqzC8Rbw0EiaqOqkCpqKzTEyUYnOelMZIa/9IO7feo+x7/6rJxocJnbA6slOh93T8ToNS
	 QR8yA98iuOHZvR03BIIWxiArlWYQoJiM6XuRnqEkbzB8wlrsUXU2AsK1DQA7WhATKvkg9
	 O+2/khrYI8JqIrIosqbx2xNsC5+izdQmZSOprJOOSmbfD1oQK4oILJl3tcODwRnrlcy9l
	 Xj4gGAaGLtai7tbWyaVXwkCpJdxb3FrSOZl8XFPZHjWO+BRSz9avSBl4TUrvrH+BFPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sakamocchi.jp;
	spf=pass smtp.mailfrom=sakamocchi.jp;
	dkim=pass header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=b9EapJuP;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=1pBcv2N6;
	arc=none smtp.remote-ip=202.12.124.156
Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63868606A338
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:31:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63868606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=b9EapJuP;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=1pBcv2N6
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 94CE57A00B0
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:31:07 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-01.internal (MEProxy); Mon, 14 Dec 2026 04:31:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sakamocchi.jp;
	 h=cc:cc:content-transfer-encoding:content-type:date:date:from
	:from:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1797240667; x=
	1797327067; bh=wNgtwIHawMLP1UCC7Ov3r5A4ZD3toCukmZhnQWJRX2M=; b=b
	9EapJuPospuxJkpQ3iBazfLaCLwOCVb9Fu4N0tyk8gGPAmoVf/SIs0ewjW5w9Ekn
	852/ttjScCGlMjQwsi0h8CUT4iraCDjOKPX/3NDLZSs0SSuP5b0xR9N92B/1ohGP
	BXVtXcIr5aoryGCcCnhMfnsxdUM+PodD36JUfziDBnO+TgE4xRQE3yWZ8mvT91yq
	gMiXQ5CzWXFgDAoI6G8hNVw72fazBQjjbi8ySqn87SSuJA5pjaTvxCpbZ391dlPw
	UcNnKObAM0D0bSdclpwvvpP/sIkXCdJhBS6OWVvNlmpSny7qIL/XaC0+9ejSVCc8
	Ev0s14BgsWcJkFQ3eaV+Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797240667; x=1797327067; bh=w
	NgtwIHawMLP1UCC7Ov3r5A4ZD3toCukmZhnQWJRX2M=; b=1pBcv2N62C6ImdFGD
	aDNbuABAS+wzm9LMxd01L0mv0j+3eLML2W0tpZamlJNa9wtTxvQz3rXp9a/ON3Vh
	CuM+Ftsuf6NPpBuGNuVuAuwq7jeSc6l+31YwSv//fb+jQAeVIhpj+dOuuW5RHUxv
	EOimX/TRKJiLs9GhHuFri3mAd4UoRU5tQ4G6cA0nzPRGs4ZmbBDY2Ask9J0l66du
	9eUy4g0YSs3FMtrg8xT7HH9GXO096XW/2/lXSabfG8nJPvx2IneuQeR7jE6KfgLN
	/AeTl815cECQmisU4eodzH205afxNaWV3xxBEMzb8H7Agzo9ssGKd21b0QHmraep
	crYgQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=sakamocchi.jp a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797240667; d=sakamocchi.jp;
	mf=PG8tdGFrYXNoaUBzYWthbW9jY2hpLmpwPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:IV90sLU7LGVcK7+QQjmUESMSb40tSSRGFGgIGPwmhdwSnMd
	kBQ/aiHLQWx9J63t0UqYHVOFo45lx3wZIimxbyXjfpusssmNZCP+CnI/UPy4CSW/
	8IKTg7r3g5G0XTpzDVU0ZD+8T7bR8oRk7xIGgtoTzYiVwF/3TnlEVcPY3GSQDpM+
	KRtxm19/ag49oOb2KezlbcNTnvzfjmPu9579mnuJ/d6ja6n+vRD44+4VFHrWYnm4
	eku/ENKGmmcz+sFCYVGx9HsX20bYgHLzJDwsAwMqnlmFiTHxb2zEEP1VQooOzi3q
	ThhOBbUbLoVQKuoLEINyg/Zo+oDg4R39QcyAUBA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:MDvgmsR4qVhSVZM74cRZgqDBtpaXEJTf1OWkqsXfwsw=:E8mptk/hIwn7+57BPsH2Qj21SR4PrYaYoY9OBGFSijo=;
X-ME-Sender: <xms:W7cfa1vv3n-RkP9eApmRrafSQg4rmL0qZ0SXBAklx1WJfvP3k1W1aA>
    <xme:W7cfa-ksbVk0FEmeBbpvJpJk_SZXEP24Uco7XnVzfQ-NwS9ka6ztZ4QB9RaKZrRWa
    E439rVemj5euubIxPyadg5pz_RlGeGsEkqcxcZNfXU7-Rt0-oAy7rU>
X-ME-Received: <xmr:W7cfawt_dAwlJQMu1hOothRu-OxiaMwPbrO0Bs1wpu21Ed0ehrN_ILG6cQkn4j05178nt5YbPcWxMlU3men4_sesoVP83-UjernIooyrpPmB>
X-ME-Proxy-Cause: dmFkZTFKmPzLhnOcLFL1I5KUP0S34DDMJ8UawHFVwWL8VrDI6HcOOtDM4ieuCftV1JbLSh
    P3/EbJKV0CyXdX8SBFQyU3jR+HJB5Bu1CJwGNe8NrYECWaMe5whUHB3qhZu0sT5MjgKWiF
    uF4zPRy91bLmwbynTz7A7Ntq0QwHlqf5ek29cGhZJZyEkZRw9XdxIg2zBYsyjPnsadywEb
    IhnC0lSigbm0Xlo9zmGQerf/d+ckj6z0rCdAUwk/9RWL0VV/mEOVlPPPdXjpJzUHVSexnt
    1edXbA+ew78smMq3BAVYQDHl3OJqEWpCzQ7ahe1SxEqp0TNtaM8ZJfb1OxK4JPwH5pw+bS
    3G3xgHu9zV6eY4mqoRxAZuyafCNgbe6mYQBoOThVluOgeb8ci8DkAkh5m4c6vHJNNqWysD
    U+e+lolX6ZKacB5TjHVItDdrN4/44bIWJc2+rSl0ajsYQjsSV6iH4JDVqDCtNi5gh+xhyD
    xmxXqPpBRx5giBXMfB8jSvVvWlELHOcZT3TROE6YKLsxvL6TwvecGT+4OuAoc/LFdhQGb8
    T5SJb+fSQwntnR/ryb9TMRxl3zowfEXIohyDWcg0JT+Hx0QDZno4KLuUPGpHSe8ZV7A3n3
    nbbXNiR71uGJgPpnAKeW+bA8nh1vgi0M/Q3NIKsrsjSlI+ddLuAyA7+Pu3+A
X-ME-Proxy: <xmx:W7cfa0e6EAM3ZKkQPh8-rQy7MDcsxysawUFtvBDfJqi5uam5_5A83g>
    <xmx:W7cfawwo2Q677gRADi7R3tfvVrND_JPrGgcjgMSYo103w0MZmfsVSg>
    <xmx:W7cfayHjoJhP9ApmFfegpnrUSVr-T5FkhUQGAG0KQzZCkGbZtYdM0w>
    <xmx:W7cfa8yQPTZ_0id7dBrf1ZKsUKIWKXFEFPEG2L28LwCxqT7Pn5-rTg>
    <xmx:W7cfa5CAJHhiqmr88J94cLVS2JRRL31Jy_0tvnrUE0veaWYj8FWFQg6q>
Feedback-ID: ie8e14432:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 04:31:06 -0500 (EST)
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
To: linux1394@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	linux1394-devel@lists.sourceforge.net
Subject: [PATCH 1/3] Documentation: ABI: update linux1394 mailing list address
Date: Mon, 14 Dec 2026 18:30:58 +0900
Message-ID: <20261214093100.13389-2-o-takashi@sakamocchi.jp>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214093100.13389-1-o-takashi@sakamocchi.jp>
References: <20261214093100.13389-1-o-takashi@sakamocchi.jp>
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

The firewire subsystem mailing list has moved to lists.linux.dev. Update
the mailing list address in the relevant documentation to reflect this
change.

Signed-off-by: Takashi Sakamoto <o-takashi@sakamocchi.jp>
---
 Documentation/ABI/removed/dv1394            |  2 +-
 Documentation/ABI/removed/raw1394           |  2 +-
 Documentation/ABI/removed/video1394         |  2 +-
 Documentation/ABI/stable/firewire-cdev      |  2 +-
 Documentation/ABI/stable/sysfs-bus-firewire | 12 ++++++------
 5 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/Documentation/ABI/removed/dv1394 b/Documentation/ABI/removed/dv1394
index c2310b6676f4..5f2b6c82c61b 100644
--- a/Documentation/ABI/removed/dv1394
+++ b/Documentation/ABI/removed/dv1394
@@ -1,6 +1,6 @@
 What:		dv1394 (a.k.a. "OHCI-DV I/O support" for FireWire)
 Date:		May 2010 (scheduled), finally removed in kernel v2.6.37
-Contact:	linux1394-devel@lists.sourceforge.net
+Contact:	linux1394@lists.linux.dev
 Description:
 	/dev/dv1394/* were character device files, one for each FireWire
 	controller and for NTSC and PAL respectively, from which DV data
diff --git a/Documentation/ABI/removed/raw1394 b/Documentation/ABI/removed/raw1394
index 9ec7ec493920..b0057531e69b 100644
--- a/Documentation/ABI/removed/raw1394
+++ b/Documentation/ABI/removed/raw1394
@@ -1,6 +1,6 @@
 What:		raw1394 (a.k.a. "Raw IEEE1394 I/O support" for FireWire)
 Date:		May 2010 (scheduled), finally removed in kernel v2.6.37
-Contact:	linux1394-devel@lists.sourceforge.net
+Contact:	linux1394@lists.linux.dev
 Description:
 	/dev/raw1394 was a character device file that allowed low-level
 	access to FireWire buses.  Its major drawbacks were its inability
diff --git a/Documentation/ABI/removed/video1394 b/Documentation/ABI/removed/video1394
index 1905d35a6619..041e67ab817a 100644
--- a/Documentation/ABI/removed/video1394
+++ b/Documentation/ABI/removed/video1394
@@ -1,6 +1,6 @@
 What:		video1394 (a.k.a. "OHCI-1394 Video support" for FireWire)
 Date:		May 2010 (scheduled), finally removed in kernel v2.6.37
-Contact:	linux1394-devel@lists.sourceforge.net
+Contact:	linux1394@lists.linux.dev
 Description:
 	/dev/video1394/* were character device files, one for each FireWire
 	controller, which were used for isochronous I/O.  It was added as an
diff --git a/Documentation/ABI/stable/firewire-cdev b/Documentation/ABI/stable/firewire-cdev
index 261f85b13154..adf314d59b66 100644
--- a/Documentation/ABI/stable/firewire-cdev
+++ b/Documentation/ABI/stable/firewire-cdev
@@ -1,7 +1,7 @@
 What:		/dev/fw[0-9]+
 Date:		May 2007
 KernelVersion:	2.6.22
-Contact:	linux1394-devel@lists.sourceforge.net
+Contact:	linux1394@lists.linux.dev
 Description:
 		The character device files /dev/fw* are the interface between
 		firewire-core and IEEE 1394 device drivers implemented in
diff --git a/Documentation/ABI/stable/sysfs-bus-firewire b/Documentation/ABI/stable/sysfs-bus-firewire
index 9ac9eddb82ef..5e3555dfa26e 100644
--- a/Documentation/ABI/stable/sysfs-bus-firewire
+++ b/Documentation/ABI/stable/sysfs-bus-firewire
@@ -1,7 +1,7 @@
 What:		/sys/bus/firewire/devices/fw[0-9]+/
 Date:		May 2007
 KernelVersion:	2.6.22
-Contact:	linux1394-devel@lists.sourceforge.net
+Contact:	linux1394@lists.linux.dev
 Description:
 		IEEE 1394 node device attributes.
 		Read-only.  Mutable during the node device's lifetime.
@@ -20,7 +20,7 @@ Description:
 What:		/sys/bus/firewire/devices/fw[0-9]+/units
 Date:		June 2009
 KernelVersion:	2.6.31
-Contact:	linux1394-devel@lists.sourceforge.net
+Contact:	linux1394@lists.linux.dev
 Description:
 		IEEE 1394 node device attribute.
 		Read-only.  Mutable during the node device's lifetime.
@@ -42,7 +42,7 @@ Users:		udev rules to set ownership and access permissions or ACLs of
 What:		/sys/bus/firewire/devices/fw[0-9]+/is_local
 Date:		July 2012
 KernelVersion:	3.6
-Contact:	linux1394-devel@lists.sourceforge.net
+Contact:	linux1394@lists.linux.dev
 Description:
 		IEEE 1394 node device attribute.
 		Read-only and immutable.
@@ -54,7 +54,7 @@ Values:		1: The sysfs entry represents a local node (a controller card).
 What:		/sys/bus/firewire/devices/fw[0-9]+[.][0-9]+/
 Date:		May 2007
 KernelVersion:	2.6.22
-Contact:	linux1394-devel@lists.sourceforge.net
+Contact:	linux1394@lists.linux.dev
 Description:
 		IEEE 1394 unit device attributes.
 		Read-only.  Immutable during the unit device's lifetime.
@@ -72,7 +72,7 @@ Description:
 What:		/sys/bus/firewire/devices/*/
 Date:		May 2007
 KernelVersion:	2.6.22
-Contact:	linux1394-devel@lists.sourceforge.net
+Contact:	linux1394@lists.linux.dev
 Description:
 		Attributes common to IEEE 1394 node devices and unit devices.
 		Read-only.  Mutable during the node device's lifetime.
@@ -116,7 +116,7 @@ What:		/sys/bus/firewire/drivers/sbp2/fw*/host*/target*/*:*:*:*/ieee1394_id
 		/sys/bus/ieee1394/drivers/sbp2/fw*/host*/target*/*:*:*:*/ieee1394_id
 Date:		Feb 2004
 KernelVersion:	2.6.4
-Contact:	linux1394-devel@lists.sourceforge.net
+Contact:	linux1394@lists.linux.dev
 Description:
 		SCSI target port identifier and logical unit identifier of a
 		logical unit of an SBP-2 target.  The identifiers are specified
-- 
2.55.0

