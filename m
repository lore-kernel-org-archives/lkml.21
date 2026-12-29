Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798574158;
	b=ZYhxAHyaYYna9HjvE/kYm95uI+09MRF3afVJ/WdyicwgM3AVyohoMDLCBx2o+/nx+vDW
	 smYUN8+4QnkpNGvDz76q75bYCEhLqyX4v6eDjgqQYjP1DMtuFey9pCdMdxqsuRJnwmslO
	 Dc46BiFMXd1NasMeZiyxvMzFRbeSEaqwwd0l2c8I4mgM7n9jLK7uA7IQdlZ5gqUTP61FT
	 gupV7jIMhW9wBdCiWQtzCIVW3GYEdN6sSZZv8w59UsBSQVO3RYj/R/6vOS2eJ4C1Iz+Mf
	 TjC+EUJ9TQVwoM753kihyB1yKm0Jc3yauXwaZkn5ZjGrMx45wcy3h/vMZKLWAFnWqPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798574158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=H/J8TvctLYqx/XKBPyBbTa1XYw7SwLJOIgDOG7phiXY=;
	b=VuoVthQrls2Onx4EwTcXKNEqyV/nXxvk9t48APzPkWSW4kjHZe3EOia1ZtkVjtYQcD0u
	 Mh5AzzHC9AU1BW1ZlT7+9NOJWttQR+uEDAkJMKRUvCHRiv33ggePMMBOr7D+782nVQvFI
	 Izlrv8M0GlIIdo8MazPTKbf1cMk5vGOwh+WwDPM84LjsyYaoTehT1/XZmek1kiM6Sb1rE
	 HjQIoeTI5op9K8wgt77xqDEV7k6z+TcrWD+n0+gfZsY1M6PeOIe/+jsBYoxpIf26sm5oW
	 nnvr6iNPW8SCcjv7r5CRhYWwFWdt+r8qXgWzZQSBTdbG6daQqrJiEiXMbLblf8HkhVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jljqvzuZ;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C19EA606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 19:55:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C19EA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jljqvzuZ
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bba327a527so8969500a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 11:55:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798574157; x=1799178957; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H/J8TvctLYqx/XKBPyBbTa1XYw7SwLJOIgDOG7phiXY=;
        b=jljqvzuZ5bSuIaQqelsD3zj7icrYynPQrz45fQlt9otmuoE5+SzlX5wNHmpTMfUsJ6
         QJxGvrGdvPkbzhTWgy29B4+2yOUK7pe2GacQIUmSYvoGLvPtR+YQ4sNXxCEzTKn0akdM
         JfeFIH0kpAL5uC0GHnTnAea/zDMFiqKfXRPmAJMHWQ++dEqFlN3doCdFjJ9TkpBDzwfQ
         +Q0WIDaICjAv483VGYNPOkIhrLjbViEvXi0q8RZ9Z1gywJwnTsMdVg5lXhKN3uTUFsQ5
         AuxSgoqbgC7B3ytF1p5Y0kdw864VAqRgkDvz46DVDwIPurMpJpzpmWYxZvCSDytaGaak
         6TCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798574157; x=1799178957;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H/J8TvctLYqx/XKBPyBbTa1XYw7SwLJOIgDOG7phiXY=;
        b=aO0jD+hfPAwspxLWaiuWFez9owHleu6p9dKhKFzwvY8YjuiMHAcAj5D06wu1ulLff7
         797is61kcQjEDHLHmYlvu3XUz8Ihc8U8foXM69bXJuEbz8rjnZPc3lnkuXb0sRq7fVD/
         4slHRUqhpgCTP7GAt5EDAquoPUEjup08YCU4qT5vUYCpw3YJxIIRx8j7cdiZ58DUN4Fk
         MCWCJ1tSd+u7eAOy7uChlfPzLJnfsVPPwNDo7A8z3UqpuBuvhsqRKvnvnbcpr3seEc6v
         byzNUGPVTm3A4Bq2N3ovEWxIOpLvRoX3aqHmz98P0HhJWlj392+HwdspB1sOPdqUxevN
         m9EQ==
X-Forwarded-Encrypted: i=1; AL+hErGc7NV7/j0vQuiHWR3cTzp0F9e2wWNwNs0pyrME8Tu10Sj8fe/OeV0bqrdBSTJH8y1SCjQoHC3YQvkA54Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uGELzXfjlfBqfunGOJubYQYAAlhmPlbXQDI0Ws/fvdRBj0BCtV+
	sutxIXKhoGkg+UAeptqEYY8VNyFAweInjckodxCoevWAtarKTzMWHrTWNc6pxU1HAQfR+wn8dYT
	6tCrYDHYQrf6EGYbXVtX3QKc7UpwPM41LHQ==
X-Received: from pgclo12-n1.prod.google.com ([2002:a05:6a02:8e8c:10b0:ce4:29e7:577a])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:48:b0:3b4:f457:9e5d with SMTP id 98e67ed59e1d1-3bbbaf8e514mr18766066a91.9.1798574156918;
 Tue, 29 Dec 2026 11:55:56 -0800 (PST)
Date: Tue, 29 Dec 2026 19:55:56 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261229195555.248686-2-rathodpriyank@google.com>
Subject: [PATCH rdma-next v2] RDMA/irdma: Make reset and vchnl_up flags plain bools
From: Priyank Rathod <rathodpriyank@google.com>
To: Tatyana Nikolova <tatyana.e.nikolova@intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Leon Romanovsky <leon@kernel.org>
Cc: Jacob Moroni <jmoroni@google.com>, Shiraz Saleem <shiraz.saleem@intel.com>, 
	Mustafa Ismail <mustafa.ismail@intel.com>, linux-rdma@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

rf->reset and sc_dev.vchnl_up are 1-bit bitfields written without a
lock from several contexts: CQP timeout handling, the IIDC event
handlers and the virtual channel timeout. A bitfield store is a
read-modify-write of the whole storage unit, so it can race with stores
to neighbouring flags:

- rf->reset shares its byte with rf->hwqp1_rsvd, which QP create and
  destroy update at runtime. A lost store can leave a reset unnoticed,
  so CQP commands keep being posted, or corrupt the QP1 reservation.
- sc_dev.vchnl_up shares its byte with sc_dev.ceq_valid, which CEQ 0
  setup and teardown update.

Make both flags standalone bools so their stores no longer touch other
flags.

Fixes: d6ed4b69b8ea ("RDMA/irdma: Add GEN3 virtual QP1 support")
Fixes: d5edd33364a5 ("RDMA/irdma: Add GEN3 core driver support")
Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
Changes in v2:
- Resent standalone against rdma/for-next after holding patch 2/2 per
  review feedback [1].
- No code changes from v1 [2].

Verified with an out-of-tree KUnit layout test in QEMU x86_64 (not
tested on bare-metal hardware): before, rf->reset and rf->hwqp1_rsvd
shared byte 0 and sc_dev.vchnl_up and sc_dev.ceq_valid shared byte
12762; after, all four reside in distinct bytes (0/1 and 12763/12762).
Build-tested with W=1 C=2 KCFLAGS="-Werror" across x86_64 (m/y) and
i386.

[1] https://lore.kernel.org/linux-rdma/CAHYDg1SYQ6kcXEF7hsd3Av4H0hUhT1YZGe_=JTcZ3Kf9bKB+aw@mail.gmail.com/
[2] https://lore.kernel.org/linux-rdma/20261217225428.2470806-2-rathodpriyank@google.com/

 drivers/infiniband/hw/irdma/main.h | 2 +-
 drivers/infiniband/hw/irdma/type.h | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/infiniband/hw/irdma/main.h b/drivers/infiniband/hw/irdma/main.h
index 813d0eb33ec8..349ca03b9b02 100644
--- a/drivers/infiniband/hw/irdma/main.h
+++ b/drivers/infiniband/hw/irdma/main.h
@@ -258,7 +258,7 @@ struct irdma_gen_ops {
 };
 
 struct irdma_pci_f {
-	bool reset:1;
+	bool reset;
 	bool rsrc_created:1;
 	bool msix_shared:1;
 	bool hwqp1_rsvd:1;
diff --git a/drivers/infiniband/hw/irdma/type.h b/drivers/infiniband/hw/irdma/type.h
index 8b4d2c0b283f..5342e3e446d2 100644
--- a/drivers/infiniband/hw/irdma/type.h
+++ b/drivers/infiniband/hw/irdma/type.h
@@ -722,9 +722,9 @@ struct irdma_sc_dev {
 	u16 hmc_fn_id;
 	u16 vf_id;
 	bool privileged:1;
-	bool vchnl_up:1;
 	bool ceq_valid:1;
 	bool is_pf:1;
+	bool vchnl_up;
 	u8 protocol_used;
 	struct mutex vchnl_mutex; /* mutex to synchronize RDMA virtual channel messages */
 	u8 pci_rev;

base-commit: 3e89eb91d933d52e6d160df46d26516103537b7d
-- 
2.98.0.rc2.307.g244b56dba8-goog

