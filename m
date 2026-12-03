Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.74.67.63
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796285729;
	b=kCfs3Dh2IYGdI8vjP+BtjSda/5Yl8LTW6KbWQ8aPyNjq+MlOD1jM4GY9JV9jA61QQCSd
	 8y09wR8c2Hlrvsj+CQyLtkdxKZ/t+ksszbzDQBEwp9ek9RrGjVttiubcfvtelbcLvBrWw
	 5aLlc/wAmoWHEDDh+TNE7rJR4SlUmI7XO6K5vN1q5Ap1dMBtPk16gvsOHMfWtKC1BHIaI
	 czt6EiGm8Xuv5HWZhyclD8+G9S1/imlJGe6z9cDHtsgez66Iy4o5gk+lO4A/SjhlMKI66
	 G6HJzi0z3btl+1y2KO00DDDkRI3hSiVjA6C0FhDOUBNaiiAFwI3JL359s8Rn4+BVFQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796285729;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:DKIM-Signature;
	bh=7uvrHt2o+UAeE6t71wy29YGdWXR0dfVdY44naa5vjn4=;
	b=a64aYRTmD95KKT1Cr9zPcKE4haBTyPlPyXPusbHaW93AIij/H78VDLHTFAEvM9NZ+Edu
	 Vfeu5cp6LWRI+p9bcw696xgY9vllhXwrjArQu28BQEIipF674U1whmiZk03jNFyzFnNzI
	 8Yp2F67ijRib9kVHJF9OkjwXAS0HmVFTf2I91U3qfUZna1rKW9a7Z7uIXrk80rU1O1FCr
	 OATR8jcmMYN2wH2h9+eiGKiDegGtI/443tSjSFLSABAUgxTOn/7YD/c5yTxrw0B6mDUn1
	 ZJcba3WNwN2lrxFw2/KvxSTcHaZpLvI7YRbApt059GfLOxi7XAdJvcmSln+a935mgHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=poczta.fm;
	spf=pass smtp.mailfrom=poczta.fm;
	dkim=pass header.d=poczta.fm header.i=@poczta.fm header.a=rsa-sha256 header.s=dk header.b=QSIAfVX0;
	arc=none smtp.remote-ip=217.74.67.63
Received: from smtpo63.interia.pl (smtpo63.interia.pl [217.74.67.63])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84299606A333
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 08:15:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84299606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=poczta.fm
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=poczta.fm
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=poczta.fm header.i=@poczta.fm header.a=rsa-sha256 header.s=dk header.b=QSIAfVX0
Received: from localhost (unknown [80.68.231.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by poczta.interia.pl (INTERIA.PL) with ESMTPSA;
	Thu,  3 Dec 2026 09:15:18 +0100 (CET)
From: Slawomir Stepien <sst@poczta.fm>
To: gregkh@linuxfoundation.org,
	bigeasy@linutronix.de,
	nab@linux-iscsi.org
Cc: Slawomir Stepien <sst@poczta.fm>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] usb: gadget: remove legacy g_target and its f_tcm hooks
Date: Thu,  3 Dec 2026 09:15:02 +0100
Message-ID: <20261203081505.1336691-1-sst@poczta.fm>
X-Mailer: git-send-email 2.56.1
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
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=poczta.fm; s=dk;
	t=1796285720; bh=7uvrHt2o+UAeE6t71wy29YGdWXR0dfVdY44naa5vjn4=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=QSIAfVX0xrBcDVCg0Hx02u3jcB86IAp7+cMBf5VSfoGfj11/sl9BxC4l7cjVVC+Ij
	 R+NfhmicPBFr5a4/rvIMg/zTrc9vxyDrB72OGAftbzzqAsblNzzwNO/sNw9g4lblJt
	 Qt/1/QZwPBJ+B5VjYi6YEP+XWixQMuKnRZ9xb69Y=

This series removes the legacy g_target gadget driver (tcm_usb_gadget)
and the f_tcm code that existed only to support it, as discussed on v1
of the f_tcm TPG fixes:

  https://lore.kernel.org/all/2026112324-trailside-hanky-1986@gregkh/

g_target is the only user of the dependent-module handling in f_tcm,
which pins the module with try_module_get()/module_put() while a TPG
exists, and of the tcm_register_callback/tcm_unregister_callback hooks.
The same gadget can be built with the configfs TCM function, which has
been available since v4.5. Patch 1 shows the equivalent configfs setup.
No defconfig enables CONFIG_USB_GADGET_TARGET.

1. Remove the g_target driver.
2. Drop the dependent-module support (has_dep, dependent,
   try_module_get()/module_put()).
3. Call usbg_attach()/usbg_detach() directly instead of through the
   callbacks, and remove them from struct f_tcm_opts.

This applies on top of the f_tcm TPG lifetime fixes (v2), which have not
been merged yet:

  https://lore.kernel.org/all/20261123142513.204652-1-sst@poczta.fm/

The base-commit and prerequisite-patch-id lines below identify that v2
series. The two series together apply cleanly to usb-next.

Tested on top of v2 with dummy_hcd, KASAN and lockdep:
- link the function before the TPG exists;
- rmdir of an enabled, bound TPG;
- recreate the TPG and rebind;
- rmdir of functions/tcm.0 while a TPG exists (-EBUSY).
No new warnings.

AI assistance: these patches, the changelogs and this cover letter were
written with Claude (claude-opus-5-5), which also ran the tests above.

Slawomir Stepien (3):
  usb: gadget: legacy: remove the tcm_usb_gadget (g_target) driver
  usb: gadget: f_tcm: drop dependent-module support
  usb: gadget: f_tcm: call attach/detach directly instead of through
    callbacks

 drivers/usb/gadget/function/f_tcm.c        |  81 +++-------
 drivers/usb/gadget/function/u_tcm.h        |  20 +--
 drivers/usb/gadget/legacy/Kconfig          |  12 --
 drivers/usb/gadget/legacy/Makefile         |   2 -
 drivers/usb/gadget/legacy/tcm_usb_gadget.c | 173 ---------------------
 5 files changed, 22 insertions(+), 266 deletions(-)
 delete mode 100644 drivers/usb/gadget/legacy/tcm_usb_gadget.c


base-commit: c03c1a14507dfaf8b856c2608f9ac216021fc222
prerequisite-patch-id: 19bf9bc67cbbdcbaa7414733bb961f376fe0e847
prerequisite-patch-id: 7f7d6361238d694c8229831d2e123e38d56c6f29
prerequisite-patch-id: 607e018c2241a10807fcc29ac4152bce400f2170
-- 
2.56.1

