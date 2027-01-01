Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798813122;
	b=YIeWTPzUu/T1UwMol7Qq7+ju4jQxlwTTJcSXwW5uMGi0WoBmGHuHqwhhXi/qq8YMGspn
	 Bw/sW8VrdcfPeF5j1b5Djuw0xFWffRHKOqCT+rA+fBmdcaDwXGfTl93knE4f6/Uy9FxEP
	 digL3Upg+VYxkTm2YgACIpwyN1GFYlazLtVWIdNnyDasH6H+KzWsFOs7GyEKDjsQ8wPuW
	 9EWGvWP0pD4nAvVs0Ex3QqmkPc6AROIhfHKF5l0NddYrjIigpWOUJMDg+zMfiQeJNtM/O
	 6CwDaGLFvtcT2D72mjN/cHs/P7K9ziZ17GunCD4wB38fZIls5Y2Ar9pcaRPKsj9BtUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798813122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+7vyw/mSvEUPULfETfaGJQOxsoJaislHRjLds4WjiNM=;
	b=SHIiuTMJz6j20j+OV1tLY5kM7fKTvh76SBqge6VuVg0RimaftdWLuU7Y4r9wdQYAi0eW
	 t41+OsJmhW9u0mObhMPWfFq0Ku6l8miUCw/9zAsbsd1iGem+hqG4/gAEZvYIOmiPc0hcr
	 JEGn/aCo2Nw2DsuC77RiRcDa7o0pVd2yq8oRW62NRLWyjd25fQhQKmAOBMAamxvFDpqgZ
	 W4QZvwU4ZlIa62y5tNV0uHB2wrR6pamOaBUmgVTVkV01Cu0jKHE/7IvfOWAt6ARMMwnOU
	 Pjds9qbUT5OVOIe8X/4nSDjg0LBoUxe7SeMaO+8d8ENhUQAGZr78LRisiZouE6s58sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NwM5T7XP;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B79AD606A687
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 14:18:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B79AD606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NwM5T7XP
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f59f770a06so49703645ad.1
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 06:18:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798813121; x=1799417921; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+7vyw/mSvEUPULfETfaGJQOxsoJaislHRjLds4WjiNM=;
        b=NwM5T7XPVvVbg5cQUQi35WBAj3k2KRArJOltk/YLt3WTkpU/ImefHlARBwpHnMQ09T
         h/eazQYzoWE2+uG1OLeh955tHzZXL9TD+KNNKSn8wBq8hMGDDw+1qDVcZesayLGRFkdq
         de7oYNcKlwVDVKuszTPyEzSiaJqV5FctrDt9ila3oszAdL3Q9uEsjERy4CPOhC6oeL+1
         BrFpEb4DdRdAoRN3viaZm9dC+Fk73BbaEiOLhdXOTlJIP1VeZ3ZCvpDwPX9NY69APiV5
         e0Tsp1nw+5CBIXfy6nPsbS/iSnrPxdIiqI+79HYlj4WvzVDn1SNfZqzVhkUne8TVbq6X
         DoEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798813121; x=1799417921;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+7vyw/mSvEUPULfETfaGJQOxsoJaislHRjLds4WjiNM=;
        b=jikWyzGzkZw1SMoYTkzO/W2qmPjEN3rKzDlxxtqn3NMsk56DQcxBzRLEtAYXo+kfTI
         fjIW/NjusVYV666cf0rPHyDxC+gM6PF0IDderXzcCNu3efIZSuy3KMfTN3uyfGRt8zB3
         5a1CxLUGypzP3DKxD8tOuHTxUR9TT1FF58mNkT0I6ygjk+ENolYqoIh8kbLwa5nLmuB6
         82C0lEQ2WRCgtL4IaRQXxyQwgiaAmyOLI7Ry23kFjDALhCKsmSRfu2i2c4GlWJnmRnnM
         Yrqx1WcO4M4P4r6LOTQbJpW4koTxWIun5TB1KFag/CU2KkRNM+RYENzKFo+L1Mzqdj8U
         J3Jw==
X-Forwarded-Encrypted: i=1; AL+hErGqOVqxhti66PSGfvHJnZG7whTfNPmMR0h7WoIMD79GFFk/gZ2TxPAZ9OSAVKpwKxr77DWGn6MmAdT3AvU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/kr0vSfrrwD5J9dBNGGEq3vLjfaUgzoGcv2q/htGJrDdkSnWk
	LjALzWrWqUV7BrJsEinYIaPoH+9/cterFIeCgHGmm4OZHqNeNeMuGl3N
X-Gm-Gg: AZFdTZfD+fapPoQVzxrW1BR0qwgsSQpgd1VeiaD7qNmGIwfygE7BH8AkW2gCV2/58Bz
	vjLvvh3NoSJLY8iEnpDfjqsSgi0bqoNAhdgtqdDKiZts9Lse5tqWSwvP4ykwLdS+nB9S6+FHebK
	uDUgFo3fKmM3+lqbLwTQpomhDcrvcQT4VSvzV/cNdZnXJjMUUOuRqabkriU2u4trwWj//9klHMP
	AJW+LwjX9PFH3caydB2sCG3V8F/zVj6ItopFCB32JGL2ys1bYGrYEjdFK5FCkzQcesoEcDO9AEz
	xLALltkPrabbyP0h9yRhM1IuLDSQKA1fGUDvnDwR4MFAjp/N/SgJouvaWGf08QT8KqPslr30LkS
	VXbP+XiqbTtPxDVNSF8qLw+km328ZlOfSHdT3BQFwpi4UDPdPRxiSL1z1L/gHBOCBPF4Vb38OZG
	f5k+sIsQ6MapDo4iZTa0h+JlfDlDGapoGAvcoakFW8pCTwI4As9UdCAqn7eeJkDygiXR6i2dR5X
	gvqvPi0HzZwxaVPJstkqj2nuwne0crB/LA1NXOXMVXmHQeZQ6rPcGo6pcQS1dqiM/vXOSO2xV52
	FPHsz11TjNjKhtCw9NdpQRqF9vv9Ic3wX4b/onWj6f0/NQ==
X-Received: by 2002:a17:903:41c5:b0:2ed:83f9:bba7 with SMTP id d9443c01a7336-2f7722705e8mr250597665ad.68.1798813121075;
        Fri, 01 Jan 2027 06:18:41 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad179sm270260345ad.67.2027.01.01.06.18.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 06:18:40 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: David Heidelberg <david@ixit.cz>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	oe-linux-nfc@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 2/2] nfc: llcp: free the SDRES TLV list if the SNL skb allocation fails
Date: Fri,  1 Jan 2027 21:18:26 +0700
Message-Id: <20270101141826.1960754-3-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20270101141826.1960754-1-congnt264@gmail.com>
References: <20270101141826.1960754-1-congnt264@gmail.com>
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

nfc_llcp_send_snl_sdres() consumes the TLV list it is given: it copies
each entry into the SNL PDU, unlinks it and frees it. The exception is
the nfc_llcp_allocate_snl() failure path, which returns the error with
the list untouched.

Its only caller, nfc_llcp_recv_snl(), ignores the return value and
passes an on-stack list, so every entry built while parsing the received
SNL PDU is leaked, together with its ->tlv buffer.

Free the list on that path as well, matching nfc_genl_llc_send_sdres().
nfc_llcp_send_snl_sdreq() is left alone: on success it moves its entries
to local->pending_sdreqs, so the list stays owned by its caller. Found
by code inspection and compile-tested.

Fixes: e0ae7bac06cc ("NFC: llcp: Service Name Lookup SDRES aggregation")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
v1 -> v2:
  - No code changes (resent as part of the v2 series).

 net/nfc/llcp_commands.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/nfc/llcp_commands.c b/net/nfc/llcp_commands.c
index 80a00938c869..972deef4515b 100644
--- a/net/nfc/llcp_commands.c
+++ b/net/nfc/llcp_commands.c
@@ -574,8 +574,10 @@ int nfc_llcp_send_snl_sdres(struct nfc_llcp_local *local,
 	struct sk_buff *skb;
 
 	skb = nfc_llcp_allocate_snl(local, tlvs_len);
-	if (IS_ERR(skb))
+	if (IS_ERR(skb)) {
+		nfc_llcp_free_sdp_tlv_list(tlv_list);
 		return PTR_ERR(skb);
+	}
 
 	hlist_for_each_entry_safe(sdp, n, tlv_list, node) {
 		skb_put_data(skb, sdp->tlv, sdp->tlv_len);
-- 
2.25.1

