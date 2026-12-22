Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797914749;
	b=0qqqCIkgxpovE1kUahFKBdmzEyCuCXpm33hpEnM29+EMFgOvDlrHZsYPJN6rvOJsbtaR
	 7zOex69oiTDr+CwTgICv4e8yLuYItxb5ZycfZx0DP1uormdaLC3k6PbunPvJAm7Anv2ap
	 HQ1D7e7gIGcYo9R5MQm27gCVvsmn5Pcwyi2oHDV+wPWCz84vkppjxOoqt0bwtB/wm8QhV
	 osc71GeTKaZyUVXn1uw6hbW3PC4lIZPG72Ebk8QCOP30Vw1f/OdT2XrNzwTtL8EV6LrXS
	 7ZSpZ+zC7J8bd5LHW95Zx+eiQvXBjJmICTrNhj8jnYA/WLts5kxiyE25j+1Qv9O14Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797914749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=hmAwOZrFFIKj8NTYlgvQatk7DxYDpvt3MSZK20swwl4=;
	b=l2xWKTb9eMbXDW0YLudujR7XuG5rzoTkqCUq0G80KuRdnoj5HaQfeyvSsRbPd0PuY03b
	 wtxK5hXgRxfHHl3a0lBkdozMjdOBg4pMHFsTutzKD0lOuiZJ4o5xUTYScvfDG1j8oQxbH
	 LQxxhiQgAgli5ocYKnbb33wkKee/SPAsZKhqJrYKRpqbYjyYvtwGJ2urj9pTCO3eISAXU
	 KWchX+c41PqhTYeubLNF1ZnmovR/g2dG4AOZChn4bOuS3+spilNVm2YD04YNPBaH5xHuO
	 Digd8mIZuPI8A7Cxp47KQ/WAVEAq1L9GUiW8pgEOqtlzVxrU+DUhLo+e/b0E6bfzqWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GN5lV5TH;
	arc=none smtp.remote-ip=209.85.210.197
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 806FA606A692
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:45:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 806FA606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GN5lV5TH
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e119cacab1so377372b3a.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 20:45:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797914748; x=1798519548; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hmAwOZrFFIKj8NTYlgvQatk7DxYDpvt3MSZK20swwl4=;
        b=GN5lV5THC00PANzcaExvqumKfMy9RegUxNW4+jAgXJaDk9nKyxBAw16/u4rGEXhm2s
         e+APXYPbK2gvm9mm7PtUTEIt+ElBXp5r/g36+5otXNeDDkrvkK0Ax0v+jQN8+XcbdaUm
         Ze60XAvMa1dQUHf9bgOTI3uYue/XpaLAFquE5LVRdAsO6ecP4c+Q5FOtla/O5d8tJ/sh
         3VJwoRvKM4lL0Yw6UuM4On17PkcyALDW5lEZ6VQXgDj2R2WfBxB43mGBHmtKpdt0Ohtp
         q4q8T8yeTzfJvN0ERCX2WNnNw9N731NPbi3BRqCcKinEm0FYWDUOQZG9hHkNqDp7fc5H
         ZlAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797914748; x=1798519548;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hmAwOZrFFIKj8NTYlgvQatk7DxYDpvt3MSZK20swwl4=;
        b=bcJN3ENJBAsvYRJYo6DiOj6doXg6OISG8OQh3vMwUGkt34B3VdblPm3p8WXVaXvacH
         WbHBX+DBmSwEISvGIAp3RrshBnyeiHYdzl/alPzib6tmtdnRgZoStzSR8b/0N7USQpAb
         0xvAnv50U7vLCUfYdjSwLOF5jKmKaL6f8X04mz0SkDAKW/s3/cql2eVLBkrWxu45jBQ1
         ej808HtQDFVYXyv/h64SrlNSCREgaGzeM7724r+C2b6a74vMHf9Y839pWZOa3nI6Ndis
         yD+FcnkVahqh5N7SR/LUIun99UUbYzCAcs9RED2jda3TbYzlWbWpq4bTBkmwbc/bA0yG
         a64A==
X-Forwarded-Encrypted: i=1; AL+hErHZOAt7nOcUvaqlpKNyedTK3kIvVeQEKIWSREkPP2pSgpi5ur0n4XHNAIWD1zSJ1Cqd1eP15wx0OkyRX+Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdM+r1syVyCaNG3+GvnEVR6tPz7CHoidP6sG/0rhhZuRMhJRH5
	QONUwDZgftKgR3qytmUR0nCyyViCOqc4gHZ9v8lDPq8D8PwjoaXcFtPplEevYXgIZqyijXI4rOO
	Qw0k/Q7+Iw+X09H/FX7GRC6/vgWpNVOV8qg==
X-Received: from pfwp35.prod.google.com ([2002:a05:6a00:26e3:b0:8b6:9f1c:546])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:3d55:b0:8df:b7c9:8405 with SMTP id d2e1a72fcca58-8f274dd60c2mr777870b3a.26.1797914747439;
 Mon, 21 Dec 2026 20:45:47 -0800 (PST)
Date: Tue, 22 Dec 2026 04:45:44 +0000
In-Reply-To: <cover.1797914708.git.rathodpriyank@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1797914708.git.rathodpriyank@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <c4e7e949c9831003298c2d9e80f9e60ed26d94fd.1797914709.git.rathodpriyank@google.com>
Subject: [PATCH 3/6] PCI/VC: Check for saved VC state before searching capability
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: Mario Limonciello <mario.limonciello@amd.com>, Lukas Wunner <lukas@wunner.de>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

pci_restore_vc_state() walks extended configuration space three times
(MFVC, VC, VC9) before checking whether any VC state was saved. On
unresponsive devices without saved VC state, these unnecessary walks
can stall resume.

Check pci_find_saved_ext_cap() first and skip the capability search
when it returns NULL.

Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
 drivers/pci/vc.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/vc.c b/drivers/pci/vc.c
index a4ff7f5f66dd..d61e5c9a6b3b 100644
--- a/drivers/pci/vc.c
+++ b/drivers/pci/vc.c
@@ -395,9 +395,12 @@ void pci_restore_vc_state(struct pci_dev *dev)
 		int pos;
 		struct pci_cap_saved_state *save_state;
 
-		pos = pci_find_ext_capability(dev, vc_caps[i].id);
 		save_state = pci_find_saved_ext_cap(dev, vc_caps[i].id);
-		if (!save_state || !pos)
+		if (!save_state)
+			continue;
+
+		pos = pci_find_ext_capability(dev, vc_caps[i].id);
+		if (!pos)
 			continue;
 
 		pci_vc_do_save_buffer(dev, pos, save_state, false);
-- 
2.98.0.rc2.307.g244b56dba8-goog

