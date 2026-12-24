Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097489;
	b=HQcQsPi1JlEItnnmLiPptS/peCpYWoItEJN3aNKCSfVU06f6Xjocnesoe9gZ6R40K2ZE
	 KvDH8Y4xImU00SjwJqAomNqQzB/SJyaIEozIjf6E7Q6eD1tOaS6zsrwfpn4O3x0Hs2seF
	 GD04radeWb0uxwj8JOybGcX9EsLElIdJ42sw76PcZfWwmK1as4TK5xdGNwOcAcWiBq3XO
	 Fodz1O/IofqmSMQsCHjQHQ7AQv5aT1SJH5FHUTs6yefVxFbvRCl1kOJO/ikOp6/1xTQlg
	 iy0mbKApHsmZsJLnTLprO1rr0wBwUCgjKDjvjx0AB4nEklFjM3x+t8VCLZNa5ZLJ58A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=HRtk1rap4jTCwMG9gY9j4KXVpz4M68DjPAt6E5IttPo=;
	b=oI+1h1/MNePM4ABu3C1IUMk/GCUQ7a29UTR8uLjaP7udhBnAwbokRdajunjYVYyt1/vu
	 UYjiFtZHwA5oWB2nt0+tK4sk/1yxiAzYrJivxFYKenW6nYY85LEdM2G67JisSD1O7aSux
	 P3aJU3c47eNKNFHB7XFSEIvOZFAKGMAYahOkUkMLwaqHVwEm+aRA2NNiBjabajSLha7/F
	 4RzzAh5OI08HNU4GyeYYD1jdkB05XdGYhEDlAWgab4xT2vqCt4qG3ta58MFZWKmQqInT+
	 Aw+pm2YnUOgaJ3S3Wc0s8z/iivm07tJvQZX1gY2uSh/U90w/RGbO5OZL8qV/gm9jNMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--cchihchien.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PcOah2t1;
	arc=none smtp.remote-ip=209.85.210.197
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E28A7606A337
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:31:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E28A7606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--cchihchien.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PcOah2t1
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8f2304e2653so2475671b3a.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:31:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798097488; x=1798702288; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HRtk1rap4jTCwMG9gY9j4KXVpz4M68DjPAt6E5IttPo=;
        b=PcOah2t15SNVEm2qGT3RVPt+Mpz2EbUYoJOZJzCoFd7g4L7lBZYhYnLFkqCeEwmO9l
         KILbktWZBHcs0mz1Iex0G7gQ0paHJA3bpXADCEMuDrdMPrMb38O5qTx/yDbC7LMvE7sB
         iTbQjBE80IRj4hFKztGTSm27HQtB32iIfUbCPHBenzrCSk2ZnM+Xnofg/vAc8xMZ14aF
         gLioab5abqzBlkjUR1YOI+uzXrto8yk4cr6/HqbdkhfgBBKfigsNAZ2J4jTjCO/uIkFS
         juXCwYYfFmlaYplt3UaHy72Lc8O9rzrXwxOYsHLSKFwdM21hWpVYW3APJFkSzn7P2AEk
         hoLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097488; x=1798702288;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HRtk1rap4jTCwMG9gY9j4KXVpz4M68DjPAt6E5IttPo=;
        b=JkHHoE1qaWIpbauVQm17hapZ1ylMh/pbahCMm6NHDD0tjPU03lUT9ibq+DNFbQ4DlQ
         ufRdqq7ZUXMsXfDJFesAoCEl31X9YpZlAQjO92tlHW+KAiviWmf/2wsbTqJznrU17Edt
         9ClaDVRyZG93BnBwsskLuzmzGuh7VLG6EyhuyWtrjXlFwd9Zl3T89WG2RFJMwb9wzF/2
         et0BEtRfLZeIU6x4GLPWrRhk+T7CKWcCZ8RtcL1s0DWie3RJaINVHLjnAoGxbWrvEONC
         jGaZeTkgQUFVUcd5G8pDo+Tf8I37bmAZ540Scc7wwW3kD7FB6jG5RwaEpkCz3yVmrQpX
         eanA==
X-Forwarded-Encrypted: i=1; AL+hErFqhXTjogpWCcLw/cEJWxMGIyoEsgIVfo3j/6crh9pVZst4kx5miiOG4ZKtOA4Q4vFs5xDjptyfr9pM3Ww=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1N3BR5AMt2CgcmnOmEy1yQAnmIgx3yElQdsLAq1rkeNekUrtI
	hrzqvZRDMivRwMsNZ5yuDk4swrRFWTyHm4dT6PwzBE5QMJT/29/iuijq/wxagxyYTnW22HkxCuM
	xr8HacnqA3rGKcrwcCtVSSA==
X-Received: from pgc4.prod.google.com ([2002:a05:6a02:2f84:b0:ce1:69f9:cfae])
 (user=cchihchien job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2547:b0:3bb:8582:d37 with SMTP id 98e67ed59e1d1-3bbbb44de22mr6470747a91.19.1798097487975;
 Wed, 23 Dec 2026 23:31:27 -0800 (PST)
Date: Thu, 24 Dec 2026 07:30:55 +0000
In-Reply-To: <20261224073101.757570-1-cchihchien@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261224073101.757570-1-cchihchien@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261224073101.757570-9-cchihchien@google.com>
Subject: [PATCH v2 8/9] PCI: Protect Device Control 2 Register with RMW locking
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
2.98.0.rc2.307.g244b56dba8-goog

