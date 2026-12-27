Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798379070;
	b=TsxzmRq6aQPOgqBXpwvKZTsddx2S2dkdI6Jd3Ouzzqp/J5ISWPMVgE1GEmZxifj4qnut
	 DU6J1zFI/FCJxC9VAJRWHBM0tETcYvKu8nxNeHFYSG1jFXyd0kuxBfr3FLiASQ8GUp1qz
	 pl0+PRa4a7SfDm6dhr8mHmhSl7QtyqxYXnR9Z5Yn6aEj06YmMihUrhMZlbPnm9LAWIsPT
	 /poVA3SmKpQTkWYrqM/2qdV6PPRaYW4aCn65YMfshJIp4RpbSsewxCcr3KyKI6zgRst37
	 9EETDtSqonYEEoASkMn5L+DzjZocsX+f4nmVbwL4wLuHSoMnRfn9Ndv9xJz+wwr4Naw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798379070;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FlqCZxZE0J1r7t/2kOVI6HIdPbPcQz7vjxIVVwuNnl8=;
	b=DRKKEdNHMvb4+7L6xRBaySAXcSvuEd8lUdHOvngHplIIdph29MeeFqGPeqbRy8FOOAJD
	 gQPFn20+NW8q/qeUBf9uZnLi+huT136KntXeVGTh8Af7fa6hiAq8Ted6HDT0sXLhelGrO
	 c87JZNAESD/wfFFVCW0PxaOrwjts8LGpipJnZ8msjyFjZ7W0kImKUGApVagBCs0lFCF2j
	 ZBLznwbw1phCQDRDm8wAnog/3x5/nHBvar7skIJAygp2mbU+lj1NeROezmtQMxnHEWQ6+
	 6uzjUglkXSVk5f2JLPaINlO5XQMy7Hb+Sudi1AMc5TVEivtkmnIVPpXWSyDE5+ZkN6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rMXSs/HQ";
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 473AC606A320
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 13:44:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 473AC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rMXSs/HQ
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3bbf7ca2ef8so1519133a91.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 05:44:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798379069; x=1798983869; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FlqCZxZE0J1r7t/2kOVI6HIdPbPcQz7vjxIVVwuNnl8=;
        b=rMXSs/HQdBYIlbQvNBNU/rVVcjJLctfkHvqRkWjv+VVumVJW5pp2kWWFWluv1f6U55
         5Wwe8d36G4MTIf5BGVthNYkjesebFNEIDnH994+WupQ4ihKBJ8gIOFfd/KDSXLAvxZkJ
         ItMpX5HHO23nR7wqrtITuUerpt36J9GVDxVYolzD57xalmL3cKRiqc+N3jGtjwYoy8zb
         35K4Tw3AsfH22rSw4Q3UGQ7X1bU6mi8kokkeiZv8nbyrjX5CS6ZgJ5shYwNG9tSzCA0q
         zQvBjVRTyMpwJnxTnd7lUCozHM6DaZALK+9lQ0JylsVpzqRlFFAvz9UaSzFgAOZLqWyR
         AXgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798379069; x=1798983869;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FlqCZxZE0J1r7t/2kOVI6HIdPbPcQz7vjxIVVwuNnl8=;
        b=R7yvLQfceK5P+n5v6OKOq918a+kenq+TRNipQ0GYlSf5oRfgJRuw63S089Sk6JkNpA
         +tXIjAekV9qlJ4l670A7+VASiMGovTwu1p/zZYpeaipBQSnjc3Oi6G+pjzcs/+N0tqVf
         ZmK12KurzKpx2Qhj0HJBwkPjCWk/qPokQkudZ7iOJjG8dCDrsJKHwDD6hUfd+24n93c4
         +8sDSFoUnxW80lS8QA0utldKY9gj+Wf19DOgmpahChR33kdmBHyj0Pet+xCwjJSMPBFJ
         N3TZWkDF2VyqiJOwIdW1UQDRUbYRHmKyGyY3eGiMN6+O+8A+RzGr7To/Ubw2UUjMSDms
         8y2g==
X-Forwarded-Encrypted: i=1; AL+hErE77GhMC/4+lTaOqv4VjGVDn6OEEjYZwdwHRLYHzQZLmmOoewo2pvH4nQjTI5ZZQFn7TU08L5hTsoKXrvY=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6KTdBO9PJHevjeerjUNoXJGe+uP4I98KJGzzQ4GyYFUKuJL2g
	355b/EOYLPcfdGx1W0Dp6Qj/nC6nuNWXU3Apwrdbkamxa4fbzOKkDMbK
X-Gm-Gg: AZFdTZeTOqGLiACwOdrIyVt6jVxp4SB/hq9kjkYBqQPABl6VZIDOmmfmi+TnFcxc30p
	M+OnWLaBzQ18QvYu4vPuAqy3lt1q+X8qL9AY3Na91y0RySi4bX9rnOKuu5KU6mVPrvpOyPQB6qW
	e8tsPPo6THFGpwzZMuLvwqBeX5TjkacVf24cmhl/MSpY0T6j9nN27rg8NilvVkVVNyeRBw63O7G
	6D8g78P1x2pbwM/Bv5tVYlTZn82aPpymflxdg9zDu6sVbid7yj0xHaKRSbZ4t7EvSWfjoC0U6vS
	b8XNl2nCxzaqbUVeu8fDM59yUvK7i4LdZLRZSzAb4/w6lsedszDg0thMJlciB6xCVqeWdOFaddG
	fv6We8PQ1r5PavOf3G/khx0JP5NhkqMpmmeJTQp5Bjx13eEoBMUP03pPWy9G25XyO7rS2qdY2Gr
	PG9krUc8T+MC9ZJwjLJ/uLWGhP+3P7uWR9oSoOQeRUmnptOkzSLmdP0lQEhGxk/5Fp7eRtIRuXg
	IPvcLieIlkVkkkRJZd83hw6uquL/dNcmLkMobZMyvIbdc8XyMo545nGmZwoCbNtxO9mSchbZb37
	rNrsZj0K5LdWLbGIY/WDx/T/hCOoohUcv/VchoXezvOuEA==
X-Received: by 2002:a17:90b:4d84:b0:3bb:c3bb:ce02 with SMTP id 98e67ed59e1d1-3bbc3bbd4famr13473157a91.8.1798379069559;
        Sun, 27 Dec 2026 05:44:29 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb75416c47sm37954747a91.13.2026.12.27.05.44.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 05:44:29 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: David Heidelberg <david@ixit.cz>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	oe-linux-nfc@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 2/3] nfc: nci: purge rx_hcp_frags on reassembly allocation failure
Date: Sun, 27 Dec 2026 20:44:17 +0700
Message-Id: <20261227134418.612271-2-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261227134418.612271-1-congnt264@gmail.com>
References: <20261227134418.612271-1-congnt264@gmail.com>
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

In nci_hci_data_received_cb(), when the final HCP fragment arrives it is
appended to ndev->hci_dev->rx_hcp_frags before nfc_alloc_recv_skb()
allocates the reassembled message buffer. If nfc_alloc_recv_skb() fails,
the function returns without purging rx_hcp_frags, leaking the queued
fragments and leaving them to be prepended to the next HCP message.

Purge ndev->hci_dev->rx_hcp_frags before returning on allocation failure.

Fixes: 11f54f228643 ("NFC: nci: Add HCI over NCI protocol support")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 net/nfc/nci/hci.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/nfc/nci/hci.c b/net/nfc/nci/hci.c
index 98fcb4b91910..57fac07c6d9a 100644
--- a/net/nfc/nci/hci.c
+++ b/net/nfc/nci/hci.c
@@ -464,6 +464,7 @@ void nci_hci_data_received_cb(void *context,
 		hcp_skb = nfc_alloc_recv_skb(NCI_HCI_HCP_PACKET_HEADER_LEN +
 					     msg_len, GFP_KERNEL);
 		if (!hcp_skb) {
+			skb_queue_purge(&ndev->hci_dev->rx_hcp_frags);
 			nci_req_complete(ndev, -ENOMEM);
 			return;
 		}
-- 
2.25.1

