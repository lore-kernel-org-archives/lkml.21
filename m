Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797548073;
	b=cS+K6EiFH10nUsSUfo4bh1pgi4oydE27JqGcT8c4Xa1+9w7fyvyf42Z1fceeVxc5TdlL
	 iB1+89mVqJ+InuBL/JZM/mQ8/GHgSx2maZnEQ4HQQ3G7sn9ptw/TlCEe5iDf/X+qabxuv
	 iVuPftSnkrWGFLHbXitElaZsAAMOyOXEyV8LNVl+1qtk+XPSt1hijh9tCs2euE9NugUCT
	 +iBcMxzoX2YrTNm5XwelYhgTl+WPcfRDgBC0uCVeA2bkLN/YyusX7lFZoG+FvHO0qKVTe
	 SUsrU8j+ikvLcSadXcHTknjagMnDLsLsECrdat9N06/vjoqAwAWT5hkYd23Kbc9iOCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548073;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=j6kfgilt1BM68/F6UuMuTec1UPNVGp3fsFYdK1pMnzw=;
	b=tQvpVArj589pSGzWPesis50YCwSj1JLnh3GNnzdPi5eyseQqg2WRVoj1QdMMbR+HX2GV
	 m5SDwzZ+LNLnVx5T7CzzisX1sU7KoesMaAgABioTkiLxQ+CiTmfhFZMcAm/OIQ3tWDGm6
	 qje/uiiy4XYNDvBQV08cIpR+r4jdblU+EOPAo/nWnoomas4DHPQqFtV3h+tH5KvQA/04u
	 ANK5AIa+mEiBRJ2rISKZSubyrCzCCKb3zJ7zkVD2+Z/3DCbhHAscorKZbeggOKKoWAAjt
	 Da6PBh/SSQAYklYumNcsAyd9K/iRdqBD8tRlePxM1eOIcRJ2NhV8/dt0YuTBzzBNj6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lMsRfDrs;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 468F0606A682
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:54:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 468F0606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lMsRfDrs
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-85d630e451aso1398847a34.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:54:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797548072; x=1798152872; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j6kfgilt1BM68/F6UuMuTec1UPNVGp3fsFYdK1pMnzw=;
        b=lMsRfDrs/MQV0vCmFJryPgAgIW35o1/CWvCyA7w+rdud28E2XfM/9ajJU2Ff2LjCSZ
         v1Tkmv2TnUXq1Pr1StGvsLuSBHwGP/DaU/Km96cS1etvCOgtz8Zv+7YS6UVEmZlCBgqF
         AJbqscGd3VTKE75qvm5ylEusmNNvkKa/pLo0h41v6y5+bK9ve6KpTqmfbxIdfIyHCgVH
         T2rCtLKX4J76aOsjxh4HwSKPo2/WYfX8nNHUsrjouB/Nv6sRG4diM7viuClVDz6LLwBa
         jEFBpgMsO5T3yRjd2XaxQv2pWA+VDo1DEJ/OBBA0bXgqaKa5mWM5QUN4lrZJR5PZZPEP
         8JPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548072; x=1798152872;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j6kfgilt1BM68/F6UuMuTec1UPNVGp3fsFYdK1pMnzw=;
        b=BpHJ36q0Ws21A4MxFGTwFWFUCaOAOzuvlk2gUUXv9D15pddo0BfVz0OF2HTCZQkVn7
         eNv8mSqyMsoWVn8DfROwr+2ZYGzR0pSO6JfHVkJO1xsDKY4LIlbN7/GZ25/BuskdgueX
         PDkik/pxKDo4n9pJccm+8ulobsXXRiBOFk0kLeAGoKghv6iIpyMITCvLj6pApMIpClcn
         fnSlUJ1FDUud42BkDFTn24Qf/HViTb/MwEg4PSkq8jBuc07GkbwLVglcI3ZTJ1veRUmn
         Rms9U0T3SnrvIX/v3tNL9F7mdxzjPvEXD1KIS4IvGIiRNODE9iUTzwT5uYPt87nxAYmJ
         Gz1g==
X-Forwarded-Encrypted: i=1; AL+hErF+mvQmId3nTBLljj+ihgXizzGYMbtDKTj2NBFaeZdsxMX6EDGz59Ghl68iY11A9IHACTr/TrWTP9WsO1c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOjE7zbQO95nU61T8JUo6LGn1oxp4snfRG1S2edam2NIX6Dn4T
	0IAP6RHFfVpGI053R7dFDUPnhzGkt1/Gz4ERjD39T/59IvGpQzvd/wH90PzZ9S1kKA2KbNUlxwG
	5el4TfqFjJiUsVFWmDb6Khhq+ljNlSCEvgA==
X-Received: from jaic19.prod.google.com ([2002:a05:6638:e0d3:b0:624:4795:b055])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:15a4:b0:582:3f78:8def with SMTP id 5614622812f47-5827266c0cfmr2675460b6e.18.1797548071908;
 Thu, 17 Dec 2026 14:54:31 -0800 (PST)
Date: Thu, 17 Dec 2026 22:54:27 +0000
In-Reply-To: <20261217225428.2470806-1-rathodpriyank@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217225428.2470806-1-rathodpriyank@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217225428.2470806-2-rathodpriyank@google.com>
Subject: [PATCH 1/2] RDMA/irdma: Make reset and vchnl_up flags plain bools
From: Priyank Rathod <rathodpriyank@google.com>
To: Tatyana Nikolova <tatyana.e.nikolova@intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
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
 drivers/infiniband/hw/irdma/main.h | 2 +-
 drivers/infiniband/hw/irdma/type.h | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/infiniband/hw/irdma/main.h b/drivers/infiniband/hw/irdma/main.h
index 8c17a201c1fd..0254cd925ab9 100644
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
