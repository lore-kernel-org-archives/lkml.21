Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445593;
	b=K/7kV5fD81Vg3oWO3Vd5odfVIY2yxOfBf/mpwg9FN6JMzYLWGzlcD/mqQJ3YhN0qqQ1o
	 9xwHU7dvvmrTLjJafvwvFMrrAb1LPNcfpjsHiuxvNybVXOXSLhZCr1FXsFTHjdMLDrhIr
	 i2pri0N0Oj6XoQ/wlcZAnYAb+QyxO/4AK/oXiyeK5hO8IM7BXPVujGxD+OPuAVO83xJQ8
	 GCBgKQsQ9ortpE+ht5Ufr0WplSYUNnRa6VFykqNKqdKLmHcpHOmlIS/dHY3mRIZ0YsRdE
	 7QLnQM+OKICJm/a+52All+F6xhHfatudm9RK0TC0c/TjeVPK44QAOIqNNsuAQGpA5Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=cSxsRt39uKtzSi+k9vinwE7kY9cZLn5k08F0r42NbMk=;
	b=H3v8ffNzmVa29q1TXBh4oMp5SVsVTwV0fFzDL83VZkZsp+djRTz2m5wjyYTenJ8Ar440
	 dE+V36yZ++c9beS9/NKaxkOgEtgJCag4cxHH5AdUohxKRC+6o7Izb/27zkjwlaavzkInz
	 1MWYDiuaKBWjENEZ5yvt7PQI7jQwFsBXcNgvdN10egigXJ7JO+62b6cpdf6hjb8IlD0hY
	 Us54saQv+MYdiKLr3zhEho1Yb9JIiWr+mkjrAJtRlDxI9TocGREGSF4ty07VyzNjSYmbI
	 jTI7sqroc8Sw67ACvMPOq0s+NaaZkdyk/0I33yXk8/GIvUrsHyjH9D4EqrCYpu9+yMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gApGMU8P;
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1339606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 18:26:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1339606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gApGMU8P
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdb8c46e240so1447930a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:26:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797445592; x=1798050392; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cSxsRt39uKtzSi+k9vinwE7kY9cZLn5k08F0r42NbMk=;
        b=gApGMU8P22UqPr4sbs7RlyBUj59SW4oWE4Uf/osDzzSOk9U1YGnpblbRnyQFAbh/Nd
         EnenYY2s2SWTS86ZmwXLdGKYsGV0G8SnZwYmXhPNg2Q6cKl4NbzkIJqRrjsQ/Rf/9JIH
         /2ZXwwKEnQSD6v/QFf/2UIt+7LyM4Qtftlvm6PgFnejLdOkWxRtdNtTbI4/t77s3DRf2
         R4X1oTCOJOI0fc5QMaNyKXBpkwB92Jo01QKz/XpL1SCXq7TtW/Bf3foDQ3Z+2zfSSr/M
         dWa2m2rfjPhEa0wlzX4Hpql/pXsmMuoIkDb290Gc6axI8c+eLsk0plozi2Ekm2r32gs8
         zy5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797445592; x=1798050392;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cSxsRt39uKtzSi+k9vinwE7kY9cZLn5k08F0r42NbMk=;
        b=UvbLEMEZWuAp2rmJtv0exsvwLx+1uRlbpZ47yIJz68BKbhZCzddAEnLPsRWSXE+BEM
         ZSE5ZS4r7+CCAlYkjwssmlJKO3xHbyEIwBcqoBj0DGTqkd95EgN7D7GrLAtNJnH9pgk2
         0pkid5VS+PlctrvK5ij3wFzhzWnGfro9nNOqscRyiRdMik5Lv3F/adyNmWcDvupMhqsc
         0tuHqmJvo+kU7xq0jA+Y3EaLvvWBQNENW/VOemgFJspPpwYOmD0aVn53Lqmn8R6qsioE
         Q4/oC/IAyVp6D77vgeXSLuX/MiaW2+r1pIDkj89qi5QnWpDl0HhWdQRao6aR3P8UdkKo
         Wexg==
X-Forwarded-Encrypted: i=1; AL+hErFww68Zs9TjNidJxITrr2PBbgo8xvN68xRvfYDmjwGqy4fSbZmgV8SJiSrwgrtmodqOsXMNo3/hnMbEYm0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqAeO7SKcIrkWkyjf9qCy/zPnXEfWB5JMW+xa/RnyHqESWbcLA
	zvfJpbtx5cPncGpgB8mUTTvyqwScOtjw3td6X3YhRknKP90HROuTiayvJFb8B+x0Tw4FYf+viyf
	5Y+aH5ClPpDXynZQfQVXxcecgrlvOJtdwWg==
X-Received: from pgbm20-n2.prod.google.com ([2002:a05:6a02:6194:20b0:ce1:be20:ccb4])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:8b08:b0:423:52d:9e9e with SMTP id adf61e73a8af0-4282db25a91mr3735664637.9.1797445592154;
 Wed, 16 Dec 2026 10:26:32 -0800 (PST)
Date: Wed, 16 Dec 2026 18:26:31 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261216182630.3258667-2-rathodpriyank@google.com>
Subject: [PATCH v2] PCI/DPC: Avoid NULL pointer dereference if Root Port has
 no subordinate bus
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, Lukas Wunner <lukas@wunner.de>, 
	Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>
Cc: Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

dpc_process_rp_pio_error() dereferences pdev->subordinate to determine
whether the TLP log was captured in Flit mode.  A Root Port may have no
subordinate bus, e.g. when bus number allocation failed during
enumeration, in which case an RP PIO error dereferences a NULL pointer.

- Skip reading and printing the RP PIO TLP log when pdev->subordinate is
  NULL and jump to clear_status so PCI_EXP_DPC_RP_PIO_STATUS is still
  cleared.

Fixes: 7e077e6707b3 ("PCI/ERR: Handle TLP Log in Flit mode")
Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
Changes in v2:
- Skip reading and printing the RP PIO TLP log silently when
  pdev->subordinate is NULL instead of assuming non-Flit mode, per
  Lukas Wunner and Ilpo Jarvinen.
- Link to v1: https://lore.kernel.org/linux-pci/20261216040921.1060098-2-rathodpriyank@google.com/

 drivers/pci/pcie/dpc.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/pcie/dpc.c b/drivers/pci/pcie/dpc.c
index e030811a43c7..6fe4ba6d8ade 100644
--- a/drivers/pci/pcie/dpc.c
+++ b/drivers/pci/pcie/dpc.c
@@ -205,7 +205,8 @@ static void dpc_process_rp_pio_error(struct pci_dev *pdev)
 				first_error == i ? " (First)" : "");
 	}
 
-	if (pdev->dpc_rp_log_size < PCIE_STD_NUM_TLP_HEADERLOG)
+	if (pdev->dpc_rp_log_size < PCIE_STD_NUM_TLP_HEADERLOG ||
+	    !pdev->subordinate)
 		goto clear_status;
 	pcie_read_tlp_log(pdev, cap + PCI_EXP_DPC_RP_PIO_HEADER_LOG,
 			  cap + PCI_EXP_DPC_RP_PIO_TLPPREFIX_LOG,

base-commit: 403f34154288a368cfbf97fc654ecfdb1894b60e
