Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578954;
	b=c3qCWDdynm+3gE6Is+apdz6wtWQipAlqpmqrFy0C6kbI9qWpaFL5JoZNsZSZn+e8Lz4L
	 sRg36PUXAhEsLTzE304GAovADI9xjiQGAa6RIvwsYG2Z2H3YmEf7ldXXFpmpudIgRzY5r
	 hfLKQvcZ7AeHWwp273724wn9Mo6TQnttLuaSfzEW2q3l1kE1ISqhLND5q4brdtJYeanaP
	 qfSCWDsZ0b66hFcy6LHoOQAgvxDXv1iXigm/U1m46DT8oBRV60aPz/mEdS55q2fGpOnBb
	 RN7sX5N7BmR0GHqUeq3EuRWqLqowSp/L62ueFzNgjFyWbKyzve2m9935nMm2Cv3axgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=fSpdFjc7VvWagL/3i8kelJ7GlamXJ1UkHyzH3TgYzsU=;
	b=NN9TeXZXlksJC/OvoPWm1GtxyrMWY4vRjIO286U9R++Q+QEKMy06a+sI/40BYjjiPdyx
	 MeXUQvEWGjEI5H+hlFOZFw0SqshTEzJza8pmgQW0GCASSqkk7yHMtvk3mKiYLUKDMiwjG
	 5UMs4e2WzM9qpA+FkMBhMVbONzkfFzP+4VYBGnxvE3mUEHJvbX2BCR0N8H2Bi5yEfgUnk
	 CgLwZAg383Ul7z7K6xbnIpLOhKAXjMt9ItuW6x0RbtbFBkdlsFKebRL6653TqM1KgCOAP
	 nkG3PFYyIBJr/k0OiIRU3b1/rLEOC1T8osq7Ad31ZjPXxn5siY4eBJm+CzGj98dieBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--cchihchien.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XLnIGGEJ;
	arc=none smtp.remote-ip=209.85.210.200
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24FCE606A6AD
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:29:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24FCE606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--cchihchien.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XLnIGGEJ
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e2baaf7599so1961385b3a.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:29:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797578954; x=1798183754; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fSpdFjc7VvWagL/3i8kelJ7GlamXJ1UkHyzH3TgYzsU=;
        b=XLnIGGEJ5CgTZgAwD/tr52kKDWNX0pAOqTxU2ey6nGxmX10j9FyH5IBSW/BPHQgY6p
         Q+620Qtqhq9FcLVhrYt9PIFhcG3ygpITfz90b8B9lcMuTB9f9p7Pr0UltE88NlmVIzS1
         QT8P2S6Hi9wsGcyfi3UzAo047F7L9ZsA9wzBd39qAsmQ5elB55CDSmBCQOaO9v8cNqoq
         zpvZFRaqeRv+nZ037dgrEGDES5jZGgc1t+M/MJiWAuRLYki47qIwzYCNIzN64lthJWPx
         IwrZsDHuBS9M6EjrKK4tg/yVunogbgMXmLBDB6pB5PORSt5PlhILLMCRApCv5Iw1FmuJ
         OMRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797578954; x=1798183754;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fSpdFjc7VvWagL/3i8kelJ7GlamXJ1UkHyzH3TgYzsU=;
        b=pUUiCi4Sp5EnrngpP+MN+g7+YieFIvP2ifEgMXER/M3E66OL4J7IMJ2TAIFgQDaitZ
         NLIrEAriTW3++0Nz+ho8buxVQ1cpzjstEcEaBlH9xCvplM/ij1fs10X3q1bpDGIhK7L2
         tjeP+5rCVkq6fJHtOIUjrIrVkOhC4178IijEpG/sOwQPMp3r4NvwUWn3wtAdTTI5HV/S
         j09sGBi5ck6YYAQLyE3DFHB+lrv3TNbPjuXcvehAmVs+lnwJ0B4iZGXwOAr7DRVDnCgf
         ygM+4YqWDaKIlUvzmgLGJ/ZHM+V0doJSlBGZovzCnU/LeUsGxKm9r9Do6LhahGnGHfUm
         MuuA==
X-Forwarded-Encrypted: i=1; AL+hErE4L/UpCwavtTyYbVRAYH2+i4wuQz49NxbRPMQJN3f0Lgfw7uMNySHPkTBpVAnIB04gQN6NOe+B3u0+mB8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUR6jVNZUh/6i6vepd6cHSznehz4/r+2fZmou0SjstmckemyZ+
	mNQE1x9328ALjqMQUmUvPdzuD5gx+gwsg3sBxGtAQdD9w6Fm4z8seDWaIk+nkGkP87tn4q9+g+5
	PfGnuLV294+N4n9t7yN88Nw==
X-Received: from pfbmy26-n2.prod.google.com ([2002:a05:6a00:6d5a:20b0:8e1:650:7daf])
 (user=cchihchien job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:929e:b0:8ef:2a3a:cfaf with SMTP id d2e1a72fcca58-8f22c5d3bb0mr1060595b3a.44.1797578953152;
 Thu, 17 Dec 2026 23:29:13 -0800 (PST)
Date: Fri, 18 Dec 2026 07:28:35 +0000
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
Message-ID: <20261218072840.122022-9-cchihchien@google.com>
Subject: [PATCH 8/9] PCI: Protect Device Control 2 Register with RMW locking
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

PCI_EXP_DEVCTL2 holds independent controls on a Root Port, including
PCI_EXP_DEVCTL2_LTR_EN and PCI_EXP_DEVCTL2_10BIT_TAG_REQ_EN, that can be
updated concurrently via read-modify-write accessors.  For example,
clearing PCI_EXP_DEVCTL2_10BIT_TAG_REQ_EN on a Root Port during hot-remove
below a Switch Downstream Port can race with pci_bridge_reconfigure_ltr()
setting PCI_EXP_DEVCTL2_LTR_EN on the same Root Port during a sibling
function reset (which does not hold pci_rescan_remove_lock).

Add PCI_EXP_DEVCTL2 to the locked cases in
pcie_capability_clear_and_set_word() so RMW updates to Device Control 2
are serialized under dev->pcie_cap_lock, matching commit 04af8a399fa4
("PCI: Protect Link Control 2 Register with RMW locking").

Signed-off-by: Chih-Chien(CC) Chien <cchihchien@google.com>
---
 Documentation/PCI/pciebus-howto.rst | 1 +
 include/linux/pci.h                 | 1 +
 2 files changed, 2 insertions(+)

diff --git a/Documentation/PCI/pciebus-howto.rst b/Documentation/PCI/pciebus-howto.rst
index 9cc133ccdeec..a25fae05623f 100644
--- a/Documentation/PCI/pciebus-howto.rst
+++ b/Documentation/PCI/pciebus-howto.rst
@@ -219,6 +219,7 @@ RMW Capability accessors (pcie_capability_clear_and_set_word(),
 pcie_capability_set_word(), and pcie_capability_clear_word()) protect
 a selected set of PCI Express Capability Registers:
 
+* Device Control 2 Register
 * Link Control Register
 * Root Control Register
 * Link Control 2 Register
diff --git a/include/linux/pci.h b/include/linux/pci.h
index 8b0c6d0d7efc..353221062493 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -1413,6 +1413,7 @@ static inline int pcie_capability_clear_and_set_word(struct pci_dev *dev,
 						     u16 clear, u16 set)
 {
 	switch (pos) {
+	case PCI_EXP_DEVCTL2:
 	case PCI_EXP_LNKCTL:
 	case PCI_EXP_LNKCTL2:
 	case PCI_EXP_RTCTL:
-- 
2.98.0.rc1.299.g237ac43ce3-goog

