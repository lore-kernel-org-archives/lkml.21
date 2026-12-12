Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797049172;
	b=gMGpoMFx1AbSx6l3EDElizgZfieXiuxTdZo+lGXQsuhovVEOqW+0rb8yh0JwLjmqreyt
	 51Hkcaz2shZh719tw19ADZkX15jkZcdMyZxpjahEHjNikS2+g1Xb/6EegaCHBkmRVUXw0
	 MH5ktgVyVv9zRANdZkYpqudEc4ZMsR8CvNfkEnnfRio8YYOF1K5d/YsjjwnWo5QjLr/vP
	 51Xbg+yjiQBYxKARaYTFA1z8ynGpWKRWjqzPZfvmo6QLEvalH8vLL2fHqYZHw2lx+J9De
	 VmoUrheG0Fwclrj8mEwFVOBV/WgyPNTI9WHxB4pG2ukKaV9MLagMqV8+Oa6c+6xq+/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797049172;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=4SapVBESqnU2ltfZMZT6rzB3SCSeXI+DbLX5whb8tjo=;
	b=Q09D45fpSbtGbZJx6Bh5pYUwncQd3WNC3cBMUPGm2g/b7r5vH1RKFwp/sjL5/2aeJxFx
	 zUkb6g5w3i8LkG06QmuzJSGYUttdnObnqXq2YwUVFTyOzO1zZ/IweZd2y1MXn/cYJWVtv
	 hQbc3n3hB71DIvItWP4MLVcP7ukrTPSw1Q3ZshgCTS1PaWOJeZm5nYhsH3SLJLn8e7NwL
	 Ym9bA3sxgctU3qaEW4JDdBUQb6zaYn2XQVCT1zyqM1FJO73afIf4fVFUth3WKnixxdlTm
	 5uOipjEk0wbKGYUwzrbymUmIjT8MoXsnIFg6H2ndEBmAy+J08SbxrDrNqK2PEh6PZgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=yrlUcWFy;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=tVxpKy3u;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5876D606A32D;
	Sat, 12 Dec 2026 04:19:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5876D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=yrlUcWFy;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=tVxpKy3u
Date: Sat, 12 Dec 2026 04:19:30 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797049170;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4SapVBESqnU2ltfZMZT6rzB3SCSeXI+DbLX5whb8tjo=;
	b=yrlUcWFy91C8LZ47/ouaIpkMTGkwOl39wtLyFAl7yhfTF5yCfU6raj/gZQC1EAW4zsMbdg
	AhEqM/CsOvt2Ww7tRbEGEpNnu3ZAfbgKcz8CfzDUmAiq/Zfli8P4NVa0Sg9T/XIm+tqYd2
	JhxWdDwN9nCQ9LiZgFGyCa1qgopNl/RoG8Nw9WuGTO/i0KfBz+QRGWQDlXp0lou9ZxbsJj
	u6wuwEwc3+oUJe+4DDHtMw8UVvwPaWj2iXSQpHzrgcxOQdpv0vjwXBXZ1e7ffoIE4EeiQH
	00zyidQZZ+OBxnruGGUNneWHHN1+ETg2+ngSnboceCiI8ae4VDiB5vQbes0jIQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797049170;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4SapVBESqnU2ltfZMZT6rzB3SCSeXI+DbLX5whb8tjo=;
	b=tVxpKy3u7/i8SCMs/ffPdL8Sx1806w7E+P4yOYfYpAaOHOWW4HJ5p6iWd9aTJV0KmIc8Y/
	Z9MsbcnuaZv8iHAA==
From: "tip-bot2 for Tony Luck" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: x86/cache] x86/resctrl: Check if monitoring features are supported
Cc: Tony Luck <tony.luck@intel.com>, "Borislav Petkov (AMD)" <bp@alien8.de>,
 Reinette Chatre <reinette.chatre@intel.com>, Chen Yu <yu.c.chen@intel.com>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261019205031.16977-3-tony.luck@intel.com>
References: <20261019205031.16977-3-tony.luck@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179704917021.3375513.10204080328190439409.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the x86/cache branch of tip:

Commit-ID:     dca84c06aebb3fa06234153a0020b108cf58944e
Gitweb:        https://git.kernel.org/tip/dca84c06aebb3fa06234153a0020b108cf5=
8944e
Author:        Tony Luck <tony.luck@intel.com>
AuthorDate:    Mon, 19 Oct 2026 13:50:09 -07:00
Committer:     Borislav Petkov (AMD) <bp@alien8.de>
CommitterDate: Fri, 11 Dec 2026 18:54:21 -08:00

x86/resctrl: Check if monitoring features are supported

Both Intel and AMD manuals say that software must first check
CPUID(0x7,0x0).EBX[12] (X86_FEATURE_CQM) to see if any resource monitoring
features are supported before checking for resource specific features
supported in subleaves. The L3 resource monitoring features are further gated
by CPUID(0xF,0x0).EDX[1] (X86_FEATURE_CQM_LLC).

resctrl enables L3 monitoring based only on the individual monitoring
features. It can thus enable L3 monitoring on a system that does not report
support for resource monitoring.

Do not enable L3 monitoring unless both X86_FEATURE_CQM and X86_FEATURE_CQM_L=
LC
are supported. This also applies to assignable counters, which rely on the
RMID count and scale enumerated in CPUID leaf 0xF.

Fixes: 6a445edce657 ("x86/intel_rdt/cqm: Add RDT monitoring initialization")
Signed-off-by: Tony Luck <tony.luck@intel.com>
Signed-off-by: Borislav Petkov (AMD) <bp@alien8.de>
Reviewed-by: Reinette Chatre <reinette.chatre@intel.com>
Tested-by: Chen Yu <yu.c.chen@intel.com>
Link: https://patch.msgid.link/20261019205031.16977-3-tony.luck@intel.com
---
 arch/x86/kernel/cpu/resctrl/core.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/x86/kernel/cpu/resctrl/core.c b/arch/x86/kernel/cpu/resctrl=
/core.c
index 8019348..b4da197 100644
--- a/arch/x86/kernel/cpu/resctrl/core.c
+++ b/arch/x86/kernel/cpu/resctrl/core.c
@@ -938,6 +938,14 @@ static __init bool get_rdt_mon_resources(void)
 	struct rdt_resource *r =3D &rdt_resources_all[RDT_RESOURCE_L3].r_resctrl;
 	bool ret =3D false;
=20
+	/* Any monitoring at all? */
+	if (!cpu_feature_enabled(X86_FEATURE_CQM))
+		return false;
+
+	/* Any of the L3 monitoring features? */
+	if (!cpu_feature_enabled(X86_FEATURE_CQM_LLC))
+		return false;
+
 	if (rdt_cpu_has(X86_FEATURE_CQM_OCCUP_LLC)) {
 		resctrl_enable_mon_event(QOS_L3_OCCUP_EVENT_ID, false, 0, NULL);
 		ret =3D true;
