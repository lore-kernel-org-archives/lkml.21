Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798003595;
	b=xvrlz3yOASwbJKkWpUmPZXjpcJVJMdcwIQozbdvF+bGspcjGNiZRoJ3o1WL5OqOC+zpO
	 TVD96CUsF+KuU+Irp8f7NJfllUP0gHwhj5hGpmLpLMwiP/dB2IRpoUZeB6pESMzutXcTP
	 e5M6rQCcU3BJVmH6YSADYuJGBmor7FVkfzlKB2ha4+Q6qToz3uKZFRE/un9Fr32iPeoVa
	 sSyMl10e9yaX3S5NqhBiwH2QHnrVjE6CK+dFjjNI0YNkxHg9K7mjFbIqpfe5ExUAqhxR7
	 SrLHqR8a7eiozqkJk9KCxmsjwnvPbkDjMfyJ3WfPLYSfWC1CEjI/CZ+iK6EWBmzVrwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798003595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=2RL9Hf1tWsoEB+GzwDmdBJsgMHzSW5riUBw2Iw7VDRM=;
	b=mCkPvIwHwRkrWtfXTJbaqsZdopDk9zRYgyN0iQcqFGt05R+KtS03L9bVsCJfkFIH0AzH
	 FoPayTEzerG6jfkeh9TssHJQGiHGjHsV+xk0VKd2fmNpYyo7XNzORpftqW6HNqKSUa1Zc
	 DUh12wXcelHiahHuUe502RKBuvq9vqdBLJzaUP2bhRepFg7uDm3JPnM+dzIaGbwX91pBJ
	 D6d2quymAF/FhhEPz1l9qB142jmjUdCU3DqsWGD0u0Ds/86NpfYc4wgb/wUeqUoB97B3f
	 RMZYijIYhmv7wxj1/Q4l/HscGX+7fxvKtnMT//IGToyAfBCGudCm0yfY3L7ZiAaPKew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lvAEI6uO;
	arc=none smtp.remote-ip=209.85.215.197
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E49B6606A682
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 05:26:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E49B6606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lvAEI6uO
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce43b670e74so856691a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:26:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798003594; x=1798608394; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2RL9Hf1tWsoEB+GzwDmdBJsgMHzSW5riUBw2Iw7VDRM=;
        b=lvAEI6uOBiPTq+ZbIk4R0SKq5wzH5CLosR66lKdRHnrjxpq51uKcx/XenHjK7FlXZb
         oq8ebXPvGDSqcdrCKcy1HfEXmPiqVDO6ILVDdIpEJZixNZPEWSS4kQiyaD5FN6Q3+MXq
         5ObKGIQ9ftQYHUCSs39jw8Jxm1IgmdLbvhELRR1BV4BhBuyyLfodEirUN2ub5g+YcSKM
         eN5o/sHzsqCzXv4SEEGGYiOSLXq3XWejoLg5K5cjDuYBHctDbgBKHp4FUtfj6LfPjNjF
         e7HPrFmmSCPdZXx3fot07HtAPYBnd5vb9m/ClIS/Wy1U5AC9zzbUu6ms1G4rKv6Awn/q
         9hBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798003594; x=1798608394;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2RL9Hf1tWsoEB+GzwDmdBJsgMHzSW5riUBw2Iw7VDRM=;
        b=oE0szwTvlGrXr+DpL17knMFRa81MT8ZwKCzb/ANWDuZHHmeeWYs7gUDDXHZvbj+Xvd
         Z9egVoqAyrS6qRHEEJkN1p0410WkV9Ky1PQP91dyr9p30IOVIImVRpaIHJFdTHxoVggh
         uRHr55DRH+0GbKFVIipW0mQ63HxOoN0e4JRmzDwxxGiA69xFzOpIwGSTT+k+2I2pYC/s
         XnuJoTmKPWrGU7NTQUYpnp7v5Bc2PQNLvZ8lmGglOMGWyBOOc5tttfiR5VNJ/4HJ9PSd
         eOlPuftWKgM3OZ8V8rt4+JhIEJxkHXc4sF6beVjVIBMnBxxQu8ftrwyG8J3ZOJAVMPZZ
         aYlw==
X-Forwarded-Encrypted: i=1; AL+hErFNKRzD0NT5UMbcvMXRlVLCa0AsQs04bDgskVgiPrXddJygkF5yPHpGtUQAIamP4aly2l1Xoz8lUPJ4xbQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCl5kkhICa2/PvzyJ9WOXYNZoY0pdfE/wzquB/z4EYVl4eNBJW
	kRKdESCUMf2LOjnm4yUn2gM/X/TZHk+720Hy7mxy0jcVVb10uMYXh2u1R8AtgzP7iFEflpsrBBp
	2wzI3hKn/s0KhiMwf1DIcQ190XEuuuY1PtA==
X-Received: from pggo31-n1.prod.google.com ([2002:a05:6a02:829f:10b0:ce1:4a41:7737])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:e212:b0:3fa:c74c:7564 with SMTP id adf61e73a8af0-430dd41b1famr3991548637.44.1798003594171;
 Tue, 22 Dec 2026 21:26:34 -0800 (PST)
Date: Wed, 23 Dec 2026 05:26:30 +0000
In-Reply-To: <cover.1798003391.git.rathodpriyank@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1798003391.git.rathodpriyank@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <b9d229d250cece3545297c70748e1f3646a21ab2.1798003391.git.rathodpriyank@google.com>
Subject: [PATCH v2 2/7] PCI/ASPM: Check for saved LTR state before searching capability
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: Mario Limonciello <mario.limonciello@amd.com>, Lukas Wunner <lukas@wunner.de>, 
	"Rafael J . Wysocki" <rafael@kernel.org>, Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

pci_restore_ltr_state() walks extended configuration space before
checking whether LTR state was saved. On functions without saved LTR
state (non-zero functions, Root Ports, Switch Downstream Ports, VFs),
this wastes config reads and stalls if the device is unresponsive.

Return early when pci_find_saved_ext_cap() returns NULL, matching
pci_restore_pcie_state(), pci_restore_ptm_state(), and
pci_restore_aspm_l1ss_state().

Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
 drivers/pci/pcie/aspm.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/pcie/aspm.c b/drivers/pci/pcie/aspm.c
index b039b57f8466..60bed5248a59 100644
--- a/drivers/pci/pcie/aspm.c
+++ b/drivers/pci/pcie/aspm.c
@@ -58,8 +58,11 @@ void pci_restore_ltr_state(struct pci_dev *dev)
 	u32 *cap;
 
 	save_state = pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_LTR);
+	if (!save_state)
+		return;
+
 	ltr = pci_find_ext_capability(dev, PCI_EXT_CAP_ID_LTR);
-	if (!save_state || !ltr)
+	if (!ltr)
 		return;
 
 	/* Some broken devices only support dword access to LTR */
-- 
2.98.0.rc2.307.g244b56dba8-goog

