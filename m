Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797721051;
	b=edviG9f6IWYsLv6ev+IOY+FmL8vfoCaKtlKfb90V3SSVJnjPalunugA7JWE6hMqSj0Xw
	 6AfqofqbkB3QJouZRFUAzhdUKwKoEcV6eMK0xfx2l9OZc0COgKpUnO6Nc9HrbL8E2GMnv
	 h1dutER+3Lp0z0tZEdmMpuBhajCML0WR0nT6bVtzNCtAltK6u2dXr2L7j3ZHqKBE9r9wR
	 1WZEsjFH+UWgvm61wki/E7O3Xtw8XielfIgwfGaNif4gU1tiYyCZm30k+bvd1BjmplVOZ
	 qsN0FfaaZNAxpZ+w1YxYaJzR2vAhRXvnsUspu91EuiIAxwrXPN3N94KSuQyvCnH7ptg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797721051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EbccJeD6cSuIOL4FUj8AZtXlXfDzVb6Zt56CE5lmgw0=;
	b=tePVnWVv92y4AzBBedphaLh77p4vlVrLz8wqJZs20Dyldf9hLZcyyQx7lyxGOx2JlH7h
	 gymZXJyy/LW/gpV7lH88SO8mZll8xnfRt1sIiDZdwunZvmdAx2WfTumVsdrrqX2J84koO
	 JKO8LkELcjDvMHt3igOzre1F9gRAhA1yODnpa2JqkzVmlP7DCCX5k/bRYSuE5i1emYzNi
	 hLAh1eIFyw8jFG+Z+1JoXA8IrgX6+aiVNEWogs+/YkyvViOnewas0H78LRXKX0NxWrd5b
	 ohjgTmYwvSy5ntmZRVAfg2NBN/0uCb17eY7zuTOZTb4D6cYFwXT5Kzqo7P7Cevda6Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MBqsi3cR;
	arc=none smtp.remote-ip=209.85.217.45
Received: from mail-vs1-f45.google.com (mail-vs1-f45.google.com [209.85.217.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CB26606A334
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 22:57:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CB26606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MBqsi3cR
Received: by mail-vs1-f45.google.com with SMTP id ada2fe7eead31-7db1bb9523aso1494258137.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 14:57:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797721049; x=1798325849; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EbccJeD6cSuIOL4FUj8AZtXlXfDzVb6Zt56CE5lmgw0=;
        b=MBqsi3cRLEwAKwEyacEonDkz/+60mBgjhG7UgPc9sbdtVapbuvbg9PTzrIwRgvo70T
         ge4xnQcl7HSuvtxQiE0XAeB7VResC6S97JMkb/v4ExSugrdTLpKgUfNF0uqPd6ZwqKCh
         Tk0v8FrXVEUyn4kk64FtLHuyoHl7gSJIl1xMlih/5IihNCyfG4tk13QD1jH9ie2+dNLJ
         5yzhtnqbbw/5aCmpMg4DX6G8MC1Hdfs0tRUMGZGzjStcs3okwMDb6jXiaUHlmYwQwNtZ
         lwuadA4SaHc77JZg1qjv0drzMwVtI5lE/gS2XKxfwGVd+cOYwZ1VbOSI8c2iCVKjjK/c
         C89w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797721049; x=1798325849;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EbccJeD6cSuIOL4FUj8AZtXlXfDzVb6Zt56CE5lmgw0=;
        b=aHShS7cVRWIuNHGTmMyZfUTdcRfrIyO/Sml4WEWsbzt9fA2aEGnws9Poj/T4t6I0KV
         XsUhOnGZ0G0ovOzsfI2oKDOncoW1Kl81hPw0CVz+XS5RpEPNV07cJOTcfBqFP5cco2/n
         tAAxRmvNf1MeoaOJvivjuE4D2TdHbTF4CkAzkQv4/lYm5MXolth1Zc4twqr1fmgqPxH7
         JSQmwsPWyQg0gJEqr4wwHKRgJJUmAIhPuQ8qlKGN/Dk6Ih7C0U6sKwHAPybuY3Kdh1Cp
         arE1axDg/p76MgfQp189X0PIdJ/6RpooZF0IDUEFrzbOTS0Ad4wWo8Sw5fs3rjlAaovG
         5sCg==
X-Forwarded-Encrypted: i=1; AL+hErGbB9YY+ut2YFGBGQCpxciECm/TLUycKQ0mx4iVPl1ntE4GjqJtkbXsUOq0M2zua5RifDNhjPzgZ/2gvP8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVPLYjLpTtDOCZPELLISlLJ//1Z/cfMGhpTT0fMkUYOSlYEXuc
	h6JVDxtyveWEbCWitIwb0YjrR6nimFUYg3wUTS+2ovpIkdUjycT7UDdf
X-Gm-Gg: AZFdTZeeMM9vMSJ9B2g2Dk4gAAgIAynd+TTWGPOe1dpHb7cXVUG610gYquWX/DnmNNX
	SPMs7NQLKEUf6C+076kc6639Tp2RJPGn12hoKXXaNv1UFpROev+74uvbTXzmE73nqbFmR2nbCe3
	SNAciTphXd+7fKHqNpq/E7To5r5gPE1n9P4qJxFar6xlrXg53lccEB9Y09J1ZPTeRbGKsR+phr/
	LL93kBjpOXxQOdvisu56IwxXRLi7pw72DzY8tIkap8+ACweZEZja5dTS12OcbYiyIGtBiPQZ50V
	lclq57wlRa7tTj5j7Rho4Wlf1LunX0ClJsQYvv4WsB8oaXUGvWbACfiKazO7a6k98j9qjWBvx5T
	Kq495xH67FSe82l0AWffB1G0vlezkFxYfzIFo+V0z9bX5QkRzZSp8ab42ruoupsATqXEE9us0d/
	PTEHZEXYFzlqawHTXqj3sk2iZl2/UkQpy4UIo0JM2xRv0iLdmmE7wgUKZKBi+H6g99stVF3EnkW
	dLs2qQoAazpFof9Ug12/DAd2oqWxKJdB/mWXVuDDRM0bVhEe7IWCKNl0ICythWLZXjfHKiI365A
	fj8Iooq1J3fW+5Hc3rAcb+IYm7yvozOZdgx9cU9pHRwWZGVF0iLcDhKY1XuFbLoqVqzjX3crLhS
	8Elug3oQaoUJGIe2JO2PBI6pfpdn8AzpwuT44OgMz0wTphMdiX/kHEy1IbBLCcP1BtvDW014ayn
	OoXws=
X-Received: by 2002:a05:6102:3f4f:b0:7db:2e75:9dae with SMTP id ada2fe7eead31-7dd8b11e346mr984763137.45.1797721049582;
        Sat, 19 Dec 2026 14:57:29 -0800 (PST)
Received: from instance-20261219-201330.us-east1-c.c.kerneles-bugger.internal (12.7.24.34.bc.googleusercontent.com. [34.24.7.12])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a359247423sm608168241.6.2026.12.19.14.57.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:57:29 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Cheng Xu <chengyou@linux.alibaba.com>,
	Kai Shen <kaishen@linux.alibaba.com>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Leon Romanovsky <leonro@nvidia.com>
Cc: linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH] RDMA/erdma: fix PCI region leak on BAR mask mismatch in erdma_probe_dev()
Date: Sat, 19 Dec 2026 22:57:25 +0000
Message-ID: <20261219225725.31568-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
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

In erdma_probe_dev(), pci_request_selected_regions() is called before
validating that bars == ERDMA_BAR_MASK. If pci_request_selected_regions()
succeeds (err == 0) while bars != ERDMA_BAR_MASK, the function jumps to
err_ib_device_release, bypassing pci_release_selected_regions() and
leaking the requested PCI memory regions.

Check bars != ERDMA_BAR_MASK before calling pci_request_selected_regions().

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 drivers/infiniband/hw/erdma/erdma_main.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/infiniband/hw/erdma/erdma_main.c b/drivers/infiniband/hw/erdma/erdma_main.c
--- a/drivers/infiniband/hw/erdma/erdma_main.c
+++ b/drivers/infiniband/hw/erdma/erdma_main.c
@@ -263,11 +263,14 @@
 	dev->pdev = pdev;
 
 	bars = pci_select_bars(pdev, IORESOURCE_MEM);
+	if (bars != ERDMA_BAR_MASK) {
+		err = -EINVAL;
+		goto err_ib_device_release;
+	}
+
 	err = pci_request_selected_regions(pdev, bars, DRV_MODULE_NAME);
-	if (bars != ERDMA_BAR_MASK || err) {
-		err = err ? err : -EINVAL;
+	if (err)
 		goto err_ib_device_release;
-	}
 
 	dev->func_bar_addr = pci_resource_start(pdev, ERDMA_FUNC_BAR);
 	dev->func_bar_len = pci_resource_len(pdev, ERDMA_FUNC_BAR);
-- 
2.43.0
