Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343048;
	b=pVVO0PX2dlsEQT11bwlkEstwDWLgMNHSq8nCBhQimm4HI1krJ7B9QXvSRBkRgfJ1T12y
	 OjrxkIqtj8gOaLa5KacvSMD97U5UDzQipRDMYXMJvyee584zYdL+STZnCEZF1Ft2/zvlo
	 QrWMBKNAivVp0c5bcTZdI1ngP5pR9x3IVzACDgd9RDf9Fnw9SvhC0u6BgsaoDo1L6AE1Y
	 l4gUmqnHFRYQ9Cz1BLhO0VcgfbtyHgg+VFV3xsIoWM1CQgoCBRioSlcW+lVXHIA7/4wb3
	 o+bwgVLSNqwOgedHraHsGTb+Xqslnbg2B2HUtuaaPWLNfjXujDAKvQPKLDqI+pYfrJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kHaMQNN3NSsTcc6m/vdsw2p7VjMruxw32aR9Z/MyFCM=;
	b=y+PAGqab6vLJnwwkNtgh7n9bEMoIEVONEHw9sKVcXG3fADmxkfXnOsmlYN2/cJnqr4t0
	 /S7CqswKEKfRQyF36GuUxmkIkLj4/Jm9l0P336ZI8dfDvbBoW15xSSy9WejKC1e8UffGC
	 Outu0GR/PjvDc0Gw+1hFkqCf30v8Juhb/XNgmAx/x3JgoZ7prgE656VIiLXCAjhYkCF6w
	 iUv29nHxM3yjXc+iykx+1KzTAPEEEn2P14/ym/CKtRrlNowEuuiRhO674vq6dJF09Qd1g
	 CALIR9agxgM8cKKf83xa8ggLVQbJYgHzwWwn+XyEQPa0K6eo4d2CrlUmeiB2mOpFC7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uo5z9qg6;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF5B0606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:57:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF5B0606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uo5z9qg6
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f066274caeso5408645ad.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:57:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343047; x=1797947847; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kHaMQNN3NSsTcc6m/vdsw2p7VjMruxw32aR9Z/MyFCM=;
        b=uo5z9qg6+/PuFm+ZiEx+itq+lp+yErDcZ+ayAsjn5QKRcge/588v1CmwGvL6WRxAkp
         wCH57zJ0wQtiOcjFhoi49MqSvoMD6kwYYuFbsRXfmbGdQSKbskYQe29knLS0UpZ5JZed
         Q5bb0oPTUt9q2ejVtlZqCVQ1+sEO4m4YsU3aIIfD3phKYkcvKmswl0/KAQ7SRS1jvzWh
         DjYoYYeCYC/nT7Aq4+4EYW3dlU1ErETJnhcfALU1JbJkPTBhzmQyy9W63a4v5kpWxOe3
         FnwVBg2lRRAIj1fjsPZgITy6xyx4Z3wl0l1Jkxyd2x7nWw7juRXqkUyg6BY7zpg8t06d
         EtBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343047; x=1797947847;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kHaMQNN3NSsTcc6m/vdsw2p7VjMruxw32aR9Z/MyFCM=;
        b=H46OPMjHtV0l5K9Hq0dwqYbIsY5GPjVVVZ0eIFAwOsTKvVZeCs+vW4q5vShRMgHIgs
         vnq+ec0TRuYIZxGaFMKmT/pPSFBdMMAQGTL+KMA1t8BfD6e0xcwoepq0qpFH4sg8h2yH
         b8xFCun4KSW4RG6ajjo1v06+ZyOsxYhdsV8C4hCjAEF3u4a7mgoulJtqobOk3mkbq0ro
         wRZ+dWGDvD3QdDauba4zMq/Znr+bVJiISu+js2uj6PkA71eIImoZt3PbwwBdv/sX5MQC
         6n8zgg/sChB7W19UYd2kTY83loZcA+oeyrWy2vAa3KtcvWoyC5RssDxiLeQVb+Gbz2gf
         LijA==
X-Forwarded-Encrypted: i=1; AL+hErEy+0cRmia9XTdRxe1tKJMODyQtqh+y4gEYdnZ4m7pu+qJS241DbOEX7y0rI9vAs+s0TdlP7L3Dp2Hxsi0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZ/Qp11xkTfx3SKhzU08X7DqmaE5PVZ0IZkTPGgfTmx48qsLNJ
	3+g9ouXk/LDWAw0aAGEYGkJ2z0pspX/QM3Jjmp3/hJKX3dWDkry/ezUr
X-Gm-Gg: AZFdTZd1vfKxIhqEvAyIyzu7gEAYJcIj7yORdyyjv6DzmmPx/FH0JYwOA6rlaKnGRgF
	9wKliUozUJhSvWLvY8mTaauPjNPL6Xtmi4gbvXaqG5AhTzkYvFq/MRLgRdHav4i+HcLS3uagaTQ
	Ic1uROSLuDmEF0t7cb+3U43DnYSBB88qq/yuKIf6DYwBWJlfWSKrNuVH31Fwklu3NANgshNqPUo
	S9iKZIUPsSsT3HkdQYwQcK8gsCbzYUfZU5HOJJtf92tOF//hDKlBgOHE+KSMS817xTwJ8531Ye9
	V9WHhGLgw4zjsDmy1ab1JJIrY4woh12czcKdxOIiDn83LHko/EFHar3fsD9zuDr4urwVOZIZ8gC
	56NF3GeEqftq9L0HyWxmtXOA/za0nh0dGRIFAjP1yxOXkOTfhAzH52Acwk6WZEvYkXpzex8N7CU
	nh4d81j6FD3o4Qpur3LsdzicencyhiJMtRsrBp3KVPvdj5C/nA4nf0Pyb0HIC06UNP7UA9ffRi3
	sOlG4LUD5JK1PCCeqVgM5zIetXFaqckA9WwWozypTeZGC91Jw/O2vHqNKi2WXoZLRuuwM96iigQ
	W80l353IUlexgNYAwe4PGNy8TsAKMTtiRHtp/Q7yPnmgdApHYCwE0PR1uQPDqSPzY7Qn8nTKFeV
	aGxPT9g==
X-Received: by 2002:a17:902:da86:b0:2f0:943:118c with SMTP id d9443c01a7336-2f4a92cb9a6mr84066185ad.25.1797343047217;
        Tue, 15 Dec 2026 05:57:27 -0800 (PST)
Received: from machine ([182.69.180.72])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cf9fafsm20168165ad.70.2026.12.15.05.57.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:57:26 -0800 (PST)
From: Kartik Panesar <kartikpanesar@gmail.com>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: Logan Odell <loganodell@google.com>,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Kartik Panesar <kartikpanesar@gmail.com>
Subject: [PATCH] PCI: Fix unused variable warning in pci_class() with CONFIG_PCI_IOV=n
Date: Tue, 15 Dec 2026 19:26:26 +0530
Message-ID: <20261215135626.83592-1-kartikpanesar@gmail.com>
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

Commit <ae43799529c4> ("PCI/IOV: Read VF config values that need not
match PF") added a 'rev' variable in function scope in pci_class(), but
it is only used inside the CONFIG_PCI_IOV block. Witch CONFIG_PCI_IOV
disabled, this triggers -Wunused-variable, which fails the build when
CONFIG_WERROR=y.

Move the decleration into the block that uses it.

Fixes: ae43799529c4 ("PCI/IOV: Read VF config values that need not match PF")
Signed-off-by: Kartik Panesar <kartikpanesar@gmail.com>
---
 drivers/pci/probe.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
index 833ce364f880..ee35d83bba6f 100644
--- a/drivers/pci/probe.c
+++ b/drivers/pci/probe.c
@@ -1899,10 +1899,11 @@ int pci_cfg_space_size(struct pci_dev *dev)
 static u32 pci_class(struct pci_dev *dev)
 {
 	u32 class;
-	u8 rev;
 
 #ifdef CONFIG_PCI_IOV
 	if (dev->is_virtfn) {
+		u8 rev;
+
 		if (pci_read_config_byte(dev, PCI_REVISION_ID, &rev))
 			rev = 0;
 		return (dev->physfn->class << 8) | rev;
-- 
2.56.1

