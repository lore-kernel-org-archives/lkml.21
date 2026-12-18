Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578952;
	b=YZNW1nqRHihJfDViePmVe/umarYM35mXyHyKfeSkLyix+Ve1vNfj/HsCbGm1HlHhFJ93
	 dlr8shaI8I7x6JJBud0x71giSzYCTWrUPHnOUosR2N/wXI6DYfE34VRPT0tLrouvHcjLA
	 5ah1oEfJshB65KGgT3blkAB3+mSlbPqIUOzC4n+BlnQztw4O2ohkoKKzifYACZBHCQfL6
	 HEZWyYmCmZoQdjxvEEwnl1xZPBCDLnGC2d24+aMOXptsal67p6/hxtqrS5xHslgVjX9qr
	 T2Fu6BvCgEQ1YwiLf8cOqm5JrlPG+xHvZKUXBtfpIufXwPzeQMtZdtZJ42lguZkiYTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=fVwstlX4TqV4t08aM7huvenxx2mf4JH8qCSkGi+4og0=;
	b=ZzqjXZi8MxP8lLCWyLiRP+/gUMgXe3vjD7aXJsJ07teQixR+sjpNwjd7LydP13FTTNWt
	 GEB5VvnMaErTanLXRX4FdHbLvTEkOFb7BrNT09sdreoS4LqCMX9QHKgKA4K1XN40KbvQO
	 PIXCoJhKeo3//F2LfadZv5lvV8e1Ic+petiJuZbwyvjOEdTVWQMiH6mcvaUl8gYtATQwH
	 7gZfdNkcQIPu67O0yaAAr1HsMnwVaOEESUxek1J98FJLElLHZvYKW1Uvw9fDCW3qIkDIP
	 0Tdr8USYP+GMsI8256IlIaBK3v/QsrlJq5XANJuzaMy6Tg7rn42f8fmSS+cEwdyX62g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--cchihchien.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i3QYmTVP;
	arc=none smtp.remote-ip=209.85.215.200
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 044A7606A6B7
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:29:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 044A7606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--cchihchien.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i3QYmTVP
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cc73895c7d5so2016473a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:29:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797578950; x=1798183750; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fVwstlX4TqV4t08aM7huvenxx2mf4JH8qCSkGi+4og0=;
        b=i3QYmTVPcxMGIjc2qMr7YSh0K/3UO9l4BC+SCIh3h+8mvOQLnSPWGilhzVZLvtgqAk
         yH1A5AVZwBYmCDQ84wxdRbQhsHv1lJQWpJX8ChtfA0EqTDN3w+yMPH67FBkVEucyU65m
         k7+53pdIkVpIQXioBLMvBJCxamqGr3RG/iOa0jZie+abj6fxedtjJxXKjNmSgcxpjFNe
         XJ5PIwct4d87TjF5ok/ChfOeQ8OUQtP4N946tCxbi74mWHHuirJeDG4s4IOpsbBnufJt
         kJPpsIuSEB8dDQ49B+IXl2ZvlALIqk3auQYbbd9LqYEgjspsnYSm4IHFqBpuoIuFxzMZ
         3S4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797578950; x=1798183750;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fVwstlX4TqV4t08aM7huvenxx2mf4JH8qCSkGi+4og0=;
        b=vocSo+5sJHupk0Nt/V5EEEP+NO5hPf0UAHOvaeKtXeWDpsOu+QhYeW1d/qc0SWnlIC
         9wjSgVjNz/1ixS5n9bgTuaK4q0HAc0cfuskb+R3MiH1sNpUBPB6qe686ktj/r4Ylf6rk
         xUzLwdW0BDMWuecnThx1XpKYqWtleDSKaaW8rmyNvEd5iOkjhBtvTkVHfyr4WcAqzw4l
         4nPRsjkSnugJk+1uE9/wG+jrjHCgOxb7RM58QuYXdtEwG4RYf2wr4He/A9XmIV46PZFM
         pWnfSMtG1j8w5XVZxaaOi6BXJtnZHauMKz6EzLF2WN2BLkA6kxoKcHU5b0ATR7XgSJfq
         w89A==
X-Forwarded-Encrypted: i=1; AL+hErF1sxfaLgty7ZtIXbGS3fAZbtOzc+poddeuqr0jrI/6H4KID6pSN+t0O/XoJLmUa1VMByzHbmvAZsa/ihk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGeD6meHRdXx/wvByjHYZVhEv11nkS7sbQU9yYYMTVeE2HxxCMx
	CU2N3uSbJgLkoaPvv7rnIgKQn/QkE6rcA7iwbRPHPMlxXyrNMUie1ffM987+51vk3Zl7+0l6ndm
	AtRYU6DM5KRMWsqYISLHj7A==
X-Received: from pgcle14-n1.prod.google.com ([2002:a05:6a02:8b8e:10b0:ce1:47f7:7b69])
 (user=cchihchien job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:ed12:b0:41d:30b8:7261 with SMTP id adf61e73a8af0-429e9faba95mr5133675637.48.1797578950139;
 Thu, 17 Dec 2026 23:29:10 -0800 (PST)
Date: Fri, 18 Dec 2026 07:28:34 +0000
In-Reply-To: <20261218072840.122022-1-cchihchien@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261218072840.122022-1-cchihchien@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218072840.122022-8-cchihchien@google.com>
Subject: [PATCH 7/9] PCI/IOV: Enable 10-Bit Tag support for PCIe VFs
From: "Chih-Chien(CC) Chien" <cchihchien@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: Lukas Wunner <lukas@wunner.de>, Logan Gunthorpe <logang@deltatee.com>, 
	Dongdong Liu <liudongdong3@huawei.com>, Vidya Sagar <vidyas@nvidia.com>, 
	Smita Koralahalli <Smita.KoralahalliChannabasappa@amd.com>, Jacob Moroni <jmoroni@google.com>, 
	Logan Odell <loganodell@google.com>, linux-kernel@vger.kernel.org, 
	"Chih-Chien(CC) Chien" <cchihchien@google.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

When "pci=pcie_tag_bits=10" is set, enable VF 10-Bit Tag Requester in the
same PCI_SRIOV_CTRL write as VFE/MSE (PCIe r7.0, sec 9.3.3.2) when the PF
is a PCIe Endpoint advertising PCI_SRIOV_CAP_VF_10BIT_TAG_REQ below a
10-Bit Tag Completer Root Port and a host bridge without no_ext_tags.

Re-read PCI_SRIOV_CTRL after writing when 10-bit Tags were requested so
iov->ctrl stays in sync with hardware (keeping pcie_req_tag_enabled() and
sriov_restore_state() accurate). Clear PCI_SRIOV_CTRL_VF_10BIT_TAG_REQ_EN
on err_pcibios and sriov_disable(). Per-VF tag widths are logged uniformly
by pci_configure_tags() during sriov_add_vfs().

Measured benefit on an ARM64 host with an Intel IPU E2000-class NIC VF
performing cross-Root-Port P2PDMA reads of accelerator memory: throughput
increased from 337.5 to 372.4 Gbps (+10.3%) with zero PCIe AER errors.

Based-on-patch-by: Dongdong Liu <liudongdong3@huawei.com>
Based-on: https://lore.kernel.org/linux-pci/20211030135348.61364-9-liudongdong3@huawei.com/
Signed-off-by: Chih-Chien(CC) Chien <cchihchien@google.com>
---
 .../admin-guide/kernel-parameters.txt         | 13 ++++----
 drivers/pci/iov.c                             | 30 +++++++++++++++++--
 2 files changed, 35 insertions(+), 8 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 7b8b01510ef5..0120840e1266 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -5186,12 +5186,13 @@ Kernel parameters
 		pcie_tag_bits=N	Tag size the kernel sets on PCIe
 				Requesters (8 or 10; default 8).  Explicitly
 				setting 8 clears 10-Bit Tag Requester Enable
-				on all devices, so peer-to-peer DMA works
-				between any pair of devices.  10 sets it on
-				Endpoints that support it, below a Root Port
-				that supports 10-Bit Tag Completer.  Without
-				this option, the kernel does not enable 10-Bit
-				Tags and leaves firmware settings as they are.
+				on all devices and VFs, so peer-to-peer DMA
+				works between any pair of devices.  10 sets it
+				on Endpoints and VFs that support it, below a
+				Root Port that supports 10-Bit Tag Completer.
+				Without this option, the kernel does not enable
+				10-Bit Tags and leaves firmware settings as
+				they are.
 		cbiosize=nn[KMG]	The fixed amount of bus space which is
 				reserved for the CardBus bridge's IO window.
 				The default value is 256 bytes.
diff --git a/drivers/pci/iov.c b/drivers/pci/iov.c
index 9185934a900f..2c506b55c8df 100644
--- a/drivers/pci/iov.c
+++ b/drivers/pci/iov.c
@@ -628,7 +628,9 @@ static int sriov_enable(struct pci_dev *dev, int nr_virtfn)
 	int nres;
 	u16 initial;
 	struct resource *res;
+	struct pci_host_bridge *host;
 	struct pci_dev *pdev;
+	struct pci_dev *rp;
 	struct pci_sriov *iov = dev->sriov;
 	int bars = 0;
 	int bus;
@@ -706,11 +708,33 @@ static int sriov_enable(struct pci_dev *dev, int nr_virtfn)
 
 	pci_iov_set_numvfs(dev, nr_virtfn);
 	iov->ctrl |= PCI_SRIOV_CTRL_VFE | PCI_SRIOV_CTRL_MSE;
+	iov->ctrl &= ~PCI_SRIOV_CTRL_VF_10BIT_TAG_REQ_EN;
+
+	host = pci_find_host_bridge(dev->bus);
+	if (host && !host->no_ext_tags &&
+	    pcie_tag_bits == 10 &&
+	    pci_pcie_type(dev) == PCI_EXP_TYPE_ENDPOINT &&
+	    (iov->cap & PCI_SRIOV_CAP_VF_10BIT_TAG_REQ)) {
+		rp = pcie_find_root_port(dev);
+		if (rp && pcie_cmpl_tag_cap(rp) >= 10)
+			iov->ctrl |= PCI_SRIOV_CTRL_VF_10BIT_TAG_REQ_EN;
+	}
+
 	pci_cfg_access_lock(dev);
 	pci_write_config_word(dev, iov->pos + PCI_SRIOV_CTRL, iov->ctrl);
 	msleep(100);
 	pci_cfg_access_unlock(dev);
 
+	if (iov->ctrl & PCI_SRIOV_CTRL_VF_10BIT_TAG_REQ_EN) {
+		u16 ctrl;
+
+		if (pci_read_config_word(dev, iov->pos + PCI_SRIOV_CTRL,
+					 &ctrl) ||
+		    PCI_POSSIBLE_ERROR(ctrl) ||
+		    !(ctrl & PCI_SRIOV_CTRL_VF_10BIT_TAG_REQ_EN))
+			iov->ctrl &= ~PCI_SRIOV_CTRL_VF_10BIT_TAG_REQ_EN;
+	}
+
 	rc = sriov_add_vfs(dev, initial);
 	if (rc)
 		goto err_pcibios;
@@ -721,7 +745,8 @@ static int sriov_enable(struct pci_dev *dev, int nr_virtfn)
 	return 0;
 
 err_pcibios:
-	iov->ctrl &= ~(PCI_SRIOV_CTRL_VFE | PCI_SRIOV_CTRL_MSE);
+	iov->ctrl &= ~(PCI_SRIOV_CTRL_VFE | PCI_SRIOV_CTRL_MSE |
+		       PCI_SRIOV_CTRL_VF_10BIT_TAG_REQ_EN);
 	pci_cfg_access_lock(dev);
 	pci_write_config_word(dev, iov->pos + PCI_SRIOV_CTRL, iov->ctrl);
 	ssleep(1);
@@ -753,7 +778,8 @@ static void sriov_disable(struct pci_dev *dev)
 		return;
 
 	sriov_del_vfs(dev);
-	iov->ctrl &= ~(PCI_SRIOV_CTRL_VFE | PCI_SRIOV_CTRL_MSE);
+	iov->ctrl &= ~(PCI_SRIOV_CTRL_VFE | PCI_SRIOV_CTRL_MSE |
+		       PCI_SRIOV_CTRL_VF_10BIT_TAG_REQ_EN);
 	pci_cfg_access_lock(dev);
 	pci_write_config_word(dev, iov->pos + PCI_SRIOV_CTRL, iov->ctrl);
 	ssleep(1);
-- 
2.98.0.rc1.299.g237ac43ce3-goog

