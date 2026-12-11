Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002761;
	b=L7wbYrhonwYLNd7mAHPqPl1qJqmGyjlWWPNyi4bPufvJaO+fzZXlj34Hh1Z5ccWelvqa
	 Ndbc/VdKmXpbe3qQDtNDPGqpAbOy5wFKLI3HwoZ8RiEcf+LhbsZuaMirCy4GRc98paOTD
	 Qr5MG9CM7IEwS3meQ76Duj37O0EaoPjFsqLl+oMsc9fIFVeoPhW4ro/MSwGoEZWiMTwB4
	 GC63HHwi6yI7oCSYN/+TByj2bz8g8TrbpeZ1P7n0Yb6lMZ9+L1YOr7e5Z8vh1NTTVUAXC
	 e8k4tQWrUg7Cw1gYsq3kQlST/YRiKWjjKRcxu3ebdHOgPthVtdffLhBxkafX2gET3Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002761;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=vg9gLkms053SatusnqegExmR239McMyMUFi3jPJxtfU=;
	b=EhbgKDZXW4GnTB2lwsMoJCe9AnjI3WzN3AyAeb1WkEEeiG2YGUg+4kWQ3vp7T7wIchMx
	 tNRaDPQPdvWQ1xZ04sVvY2miBn7kL4RK39S1Bhu4YUR88V+QoPdvJYWFHH7MaV884JXFV
	 tqCbF3TBktdUQ1u6xPGvhh7dEuRYHkXzgEwuytVhYig+EQoqUMnM0TFRVXJkbDGZ/flNy
	 HM4tPoKxAkk4WNt202hZM7LJJsmunSC9bEumsI9jlPVlDUWOjIW2IhrFPkxf9WML5YXpL
	 QATFxoB7IYmWVQSGJprX5HDvTT3fyzUcJi++xtUtGwI/xhWajPUBFDYf/V0iH2z5+DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=QXo0GBR8;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ZoShmohE;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77E7F606A339;
	Fri, 11 Dec 2026 15:26:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77E7F606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=QXo0GBR8;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ZoShmohE
Date: Fri, 11 Dec 2026 15:25:58 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797002758;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vg9gLkms053SatusnqegExmR239McMyMUFi3jPJxtfU=;
	b=QXo0GBR8pkjCFFp5MXJkSpJLHVSmQkwuDQ1RMXPXyWVF5gU0VdHGiiNXSnKm1Sh2gLsqwI
	mZaIbu/yb9t9AJBGRwGdwM8c3Yexrec3KdMAjOVoMBBUA0pxdWWgUnuUG9AL8Mq+7GtfP1
	XIAgRVFvJw2Poay/ZR2dLnsxy+B9NeiwpQ14Oa8kqfqo+jl7T7YvXPGAkZE+Db4ZztAAar
	0MVffM/yb/0C1MXWPVcSRE70el5/fwbKq9LdUg30Kf9oEsTlXMZ9JVl60m1a6vTSl6131M
	88UZ52JYdOhc5OhhoDmxpnbEFIt9WPivsQImX1tzobuCVIqS3LLS3KBc5R6rMg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797002758;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vg9gLkms053SatusnqegExmR239McMyMUFi3jPJxtfU=;
	b=ZoShmohE0uNQY+nXEu+7q0b9DKV+1WN3vN0yh9NI8leBnFitYxkxlOj9JNVWisKhPsLNEn
	lpVDePTPs4gYvdAA==
From: "tip-bot2 for Chao Gao" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: x86/tdx] x86/tdx/seamldr: Add helper for module limit
Cc: Chao Gao <chao.gao@intel.com>, Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261210135704.43196-3-chao.gao@intel.com>
References: <20261210135704.43196-3-chao.gao@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179700275823.3159326.9687156920020719086.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the x86/tdx branch of tip:

Commit-ID:     544cf4ef4a0c3911e1709ae54057fd79c0af8c05
Gitweb:        https://git.kernel.org/tip/544cf4ef4a0c3911e1709ae54057fd79c0a=
f8c05
Author:        Chao Gao <chao.gao@intel.com>
AuthorDate:    Thu, 10 Dec 2026 05:56:47 -08:00
Committer:     Dave Hansen <dave.hansen@linux.intel.com>
CommitterDate: Fri, 11 Dec 2026 07:02:00 -08:00

x86/tdx/seamldr: Add helper for module limit

Right now, the module loading size limit is constant and fixed in the
P-SEAMLDR ABI.  It will soon be more dynamic and not defined by the
ABI directly.

Create a helper function for the limit. It is dirt simple for now but
will be more complicated later.

Signed-off-by: Chao Gao <chao.gao@intel.com>
Signed-off-by: Dave Hansen <dave.hansen@linux.intel.com>
Link: https://patch.msgid.link/20261210135704.43196-3-chao.gao@intel.com
---
 arch/x86/virt/vmx/tdx/seamldr.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/arch/x86/virt/vmx/tdx/seamldr.c b/arch/x86/virt/vmx/tdx/seamldr.c
index 9c04f1b..a7cfdc8 100644
--- a/arch/x86/virt/vmx/tdx/seamldr.c
+++ b/arch/x86/virt/vmx/tdx/seamldr.c
@@ -63,6 +63,16 @@ struct seamldr_alloc {
 } __packed;
=20
 /*
+ * How many pages can a single 'struct seamldr_alloc' reference?
+ * This limits the largest loadable TDX module. It is a hard limit
+ * inherent in the P-SEAMLDR ABI.
+ */
+static int seamldr_module_pages_limit(void)
+{
+	return SEAMLDR_MAX_NR_MODULE_PAGES;
+}
+
+/*
  * Serialize P-SEAMLDR calls since the hardware only allows a single CPU to
  * interact with P-SEAMLDR simultaneously. Use raw version as the calls can
  * be made with interrupts disabled, where plain spinlocks are prohibited in
@@ -197,7 +207,7 @@ static int init_seamldr_params(struct seamldr_alloc *sl_a=
lloc,
 		return -EINVAL;
=20
 	if (header->sigstruct_nr_pages > SEAMLDR_MAX_NR_SIG_PAGES ||
-	    header->module_nr_pages    > SEAMLDR_MAX_NR_MODULE_PAGES)
+	    header->module_nr_pages    > seamldr_module_pages_limit())
 		return -EINVAL;
=20
 	if (memcmp(header->signature, "TDX-BLOB", sizeof(header->signature)))
