Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882329;
	b=eS+ZHiLtEs2DRoUE63QrKVDUJd5qQl1W9ETudMgG9HK+Om9BALOC6uSG6YzlEzWhEG9F
	 B8RCaRvjGeXO0qXQkwj8dtItNThGeJIS74ZscHCJ115LNR0pBIDqdkblF4lMO9xHnx+OT
	 Ooi+pUOJCZvxvYl0eXDPfZ27RyynF70DR2omRd1lq5MZH3i2MgpSyeqc0UvTgui/JYO1B
	 W87oJPkc9sHPfacnM39a+IEFxx0Spa9xXVAguFIIIi1kBwSiW7bMvpko+m22M2Cq7E59Z
	 FtFgQzbtr0CjaMYF46wojvMLYqBkqPPb7mpJ4IAhiWhlI4ewKaC6rvwSAHSx/T2gamQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Tpi14TdzH4OdcQY+3qdIvKPLrSbkVoLqAWJqlfpMvKQ=;
	b=5V+C66ftyBSE0OzC3eDu0FlQ7FmPW9ApgeRp0NyPUv7fI1M89jR4Zfj/xPRgQoeLDcBV
	 an6H67f8d2dZCVysWwKoK27RREVmvlO+iX9f9X5ufODLl3ZBpf1r100Q20y8eDtvdEPRv
	 E3aitZD3QH4S7B3X0t8cgJjXpEIGfgc8z88w9sAA6HG9vN/f9VHb+B0fueNj+IQ+RtN+j
	 8F7wcz0pdsC1hkJQDCLgeYFIeBGnJRIYQR+JrWwvISu2AvuihvfUKb9HOXO/veuO8v62y
	 +GnQUMlM/9i3mynhQ5mxEDpRpDLkCj5rJYr2KBovGerbDnGDrGvh4LBc7q+IplUMfGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--brianvv.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DTA20J1l;
	arc=none smtp.remote-ip=209.85.160.72
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 163DB606A330
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 19:45:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 163DB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--brianvv.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DTA20J1l
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-49dd26d6f07so22058fac.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:45:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797882328; x=1798487128; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Tpi14TdzH4OdcQY+3qdIvKPLrSbkVoLqAWJqlfpMvKQ=;
        b=DTA20J1l0NaAcC6lbpQkhEPJ6qTHcr34evcNNyyAbKZa/PokaZxNB0AhFAXF5hbqB2
         nGcf//ob2Ofz+VWQKGoXU+aWhaeM73RmWPUntZjdlCWNZewdYwAVLbbDZpeQMWv/ZinC
         l4nG2QAc5kYIjsdKTzOEfuOsTP0usHUYz1Bg9tZ6ZUceSRfhC5ewfEXKpZHpb7DsMn2Y
         f+KDbFfhiD+GfVFozqkH3EjVKSg4xnqbbqqof4iSapvx9ZQblqHWwkpO98WMkC9+iYz/
         O41PsONq/FmF0IfmbUv4PNqPjZx7nvvfhmx8pi6mSX+u5bGsZ59g4NRFCik1olfuVR0p
         nsVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882328; x=1798487128;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tpi14TdzH4OdcQY+3qdIvKPLrSbkVoLqAWJqlfpMvKQ=;
        b=uO6cwWhXrKtyrL+Y/i5FYXBeLUNP3W3m2oSegk1hOa8m1aaW+MA/KVspdqDS2y20gB
         5YWihqeh4KtFKvaDAn9hGYB49Y5rrDTyLXtkFMi6wsoHW1OIswa7kSFKfV4cCdVzraK8
         uIWk4aF83lbgmmIzRGjOKVVXJm1n0Tno9FaLQ83kl1/9i7r1aR2ZipkhmMn+vf+Z5jdJ
         FR2JO21NFCb1Tv1PALCr9en6zOYyUeKEa+Jboo202evo+S5YSIeWXE5jalXgZz0tsVZ/
         gEN7q17k+27QCYbaxfsnuYEkd2jaErxHYJ5+yayIHE7Z9tIvRFDCfZxkA/PfDuAtBg8K
         gc+g==
X-Forwarded-Encrypted: i=1; AL+hErEi38zVXNs3CcFA6VXWXEzKHoFqFpwyPvBXVBahRNnItDYSJUJ0IUtl9tGOLQQnw0epQWF0iDIGL1jYKlo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzCbjExq36P2sSg5GJiW9K20siF0fyO84kvdR8/JmRcXoeRA9s
	LswRdRDYAWbT6QSlb4JawNadfH2OfGVyu0snPrk+fGcNImLYF7SoZi+d5SAIjXxZm5BHYT6pznf
	VU2LDw/XuGg==
X-Received: from oatk28-n1.prod.google.com ([2002:a05:687c:439c:10b0:50f:d119:ebad])
 (user=brianvv job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6870:e386:b0:494:a88e:3edd
 with SMTP id 586e51a60fabf-5121cf2fa56mr7358879fac.49.1797882325250; Mon, 21
 Dec 2026 11:45:25 -0800 (PST)
Date: Mon, 21 Dec 2026 19:45:22 +0000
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
Message-ID: <20261221194522.946791-1-brianvv@google.com>
Subject: [PATCH net v2] idpf: add read memory barrier when checking Tx
 completion descriptor
From: Brian Vazquez <brianvv@google.com>
To: Brian Vazquez <brianvv.kernel@gmail.com>, Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, intel-wired-lan@lists.osuosl.org, 
	netdev@vger.kernel.org
Cc: Madhu Chittim <madhu.chittim@intel.com>, Joshua Hay <joshua.a.hay@intel.com>, 
	linux-kernel@vger.kernel.org, David Decotigny <decot@google.com>, Li Li <boolli@google.com>, 
	Emil Tantilov <emil.s.tantilov@intel.com>, Brian Vazquez <brianvv@google.com>
Content-Type: text/plain; charset="UTF-8"

In idpf_tx_clean_complq(), the driver checks the generation (GEN) bit in
qid_comptype_gen to determine whether hardware has written back the Tx
completion descriptor, and then reads the remaining fields (qid,
compl_type, and q_head_compl_tag).

Without a read memory barrier between the GEN bit check and the
subsequent descriptor reads, weakly-ordered architectures can reorder
loads such as q_head or compl_tag ahead of the GEN bit check and observe
stale values from a previous ring wrap.

Add dma_rmb() after the GEN bit check, matching the Rx completion paths.

Found by manual code inspection while debugging an unrelated issue. It
has not been observed in practice and is hard to reproduce, but it is
possible on weakly-ordered platforms. Built and booted on Intel IPU
E2100 (8086:1452).

Fixes: c2d548cad150 ("idpf: add TX splitq napi poll support")
Reviewed-by: Emil Tantilov <emil.s.tantilov@intel.com>
Acked-by: Tony Nguyen <anthony.l.nguyen@intel.com>
Signed-off-by: Brian Vazquez <brianvv@google.com>
---
v2: retarget to net (was iwl-net); add how it was found and test HW to the
    commit message (netdev bot); collect Reviewed-by/Acked-by. No code change.
v1: https://lore.kernel.org/intel-wired-lan/20261209164955.540174-1-brianvv@google.com/

 drivers/net/ethernet/intel/idpf/idpf_txrx.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_txrx.c b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
index aaa3ed3b744b..5d43c68e866b 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_txrx.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
@@ -2247,6 +2247,9 @@ static bool idpf_tx_clean_complq(struct idpf_compl_queue *complq, int budget,
 		if (idpf_queue_has(GEN_CHK, complq) != gen)
 			break;
 
+		/* Ensure no other fields are read until GEN bit is checked */
+		dma_rmb();
+
 		/* Find necessary info of TX queue to clean buffers */
 		rel_tx_qid = le16_get_bits(tx_desc->common.qid_comptype_gen,
 					   IDPF_TXD_COMPLQ_QID_M);
-- 
2.98.0.rc2.307.g244b56dba8-goog

