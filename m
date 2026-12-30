Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798655872;
	b=WWvWe27l42RZi80EwvXmgj0eB+uQUiHYfFvrmijPe+jQmyaAZaIDjGe7vJh374BEbGl6
	 eFuDEpircOtSFcdC06ah/kpqzfZArMggI6dQZZUEvYW1CBh7k7JRv8djRRzlMEUEPpLoj
	 shzMxo0ScEpxpe1mc6ipPUmrrC18Vf+wtePDLv9x1WxDH7kHXvETDeUS70QG2aT/NgbnU
	 FNvtkshy7RndJ1QeRtl/xgeYQyhhqySwOxpRAnwPVbssi90br2T//TKKrfjvwzLhXhL7s
	 gyNPavcbaswXZjsPsMh/thMo0rwV/Hj8H0IoLGKS6LbQCeJYQj72GtlV5tEdoOB4Y/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655872;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Ec7u0Xy/e8PLS+VuRqFzGTnNKpHsWfBQ4yJRHiVQ38I=;
	b=mn1V1oOnrP5JfKJHfpmGIjDfuOzUw9Cs87doRoai2FDBbVD3xK7daCkwwl3TS2Hj/axj
	 BiYAMcdfdUHVB6EzJTZ2Ej71fKjzeFLr9Ou43GmvA2pv11Q3zalTKDIXqKRqBamA5624X
	 xubaCOASptBXy+4ONa1lLJ9YahK9U5/R++6CIgnVV6JD5GXp1xVT2NVw1SPBX/18uS6Rl
	 jHZ0B0oXTKlzJ37LMQ27NdThq/KbJJwpRpaaWCv5/CjSqXj+tn+5vNr6cdWF6TkdS0LOY
	 Bf1ZYxaaLg1jjwljBP82ezfTrvLh+6KkNbNR0jZvwpb+FHZ9l1EEyvET2YOlcJa2S8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iG3tAjyA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB92C606A6A1;
	Wed, 30 Dec 2026 18:37:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iG3tAjyA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798655872;
	b=YlBxBWj3c1pGLD7zpCKDe+Grdv2Q53hEZzJZt/YdVrenUdfEP5D+DzFoIeG7d/s5ntkg
	 MWkMnoMzuwNS3X/U3G3CJ2m98sN9MScfLVVe5SDeaRMAeSnvBcYU0y/9Nzi/BBozge/Hx
	 z4fSEj1mG5nf8EV2TkeXneuYeIdqCUzBdGaU8HtEgRc1ePY30sOg0/myl53iNjf88nfbK
	 1qLws/2JQxGCe3S3GQtvQZ9px3jMrRaCplD/tRPk6HSiVb6tD9MJ4NziL8lB/uuvRqbNu
	 7j9GPB7JVYIvMhdvGYHLC45iFIWqtoBMxVEYeAiNDr8TCXPm2fXJhD3zQEYzFGKpn4w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798655872;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Ec7u0Xy/e8PLS+VuRqFzGTnNKpHsWfBQ4yJRHiVQ38I=;
	b=euxqWPMThHYCBHXwoGrZuJA3cEmFNmCeM+0d/dclHVANkDBrBA2Z6ax9i7uUlshzzY2u
	 WcqESTEgBKHvKoFLSFYRzvF0cvjH2CXAWamVJrdIV6ThmXmu6Gj2Jf5IzrZ+VxBkop2/l
	 n+CJiJAdgXcdXC+EOqz6Y06cuQM9TGMivWssSyhhPMYRGG59tVhw3eLizTa6/ihY9gtPm
	 P+XiOvOP+ucjGMdMh7PmYMhNNich6AxXwG50cfqEBmTwtds0lcuGUtj+CboTtg3+MxNrD
	 TlVvq8tguRs/vUzPcpo0LZCOC3vmyD8M7GvTmUqK1OBQTgNK1+wXSOwleMVjIx6r7JA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BADB61F00A08;
	Wed, 30 Dec 2026 18:37:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798655872;
	bh=Ec7u0Xy/e8PLS+VuRqFzGTnNKpHsWfBQ4yJRHiVQ38I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=iG3tAjyAyFEabLxSCqUDKzCqvOMMBNZwat6xATfKAA/Ax6AYUudF4MfmRDiD5wtpl
	 2XbtsR5lx0SZkxf1whRP7VtEM3mDt3gmqaqdJVEwtxv27NU62Yv1dgSHSU8MUfdkjs
	 Vlmj/5ohL0YUSZ3DU/STNjLRyLy98r4WoTytmGhsuWkBRdjKpyXv36/RNoDU+esheT
	 eYUd8fg404Lq4HUrdOkVsfuprSn8/ZbJD2juuLtwQiJP/fPXrjT1QoqExR4FjV6feu
	 fHcLUCmW88U+91IeRC621IRr8Y7CwkJpS6wtmI80IZdpNfvBfJCfqD01L6kJTckG5b
	 WHug6PJlRyFKA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3E32A58C1D;
	Wed, 30 Dec 2026 18:37:51 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Date: Wed, 30 Dec 2026 12:37:53 -0600
Subject: [PATCH net v2 4/4] net: ipa: Send the plain size of the statistics
 regions to the modem
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261230-ipa-four-fixes-v2-4-b62d77b7ea6a@gmail.com>
References: <20261230-ipa-four-fixes-v2-0-b62d77b7ea6a@gmail.com>
In-Reply-To: <20261230-ipa-four-fixes-v2-0-b62d77b7ea6a@gmail.com>
To: Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>, Philipp Weber <kernel@phwe.de>, 
 Amit Bashan <bsnmyt594@gmail.com>, netdev@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Christopher Griffin <christophergriffin05@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798655869; l=1589;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=GB0k2U/NIpMM03TKkkvbFgm7E5RULXyVa7fIWnw9aW4=;
 b=I0UN6CdAZShs9XBG3RhfJPFJlkY6rHcFm/Ed9r9Yi0g4oFZGDVpe2jm0iQAlkTE4XnO7GZOoF
 SMUd+v2BH1HBKFDl//7miTFFYStp/XKzpQZ7i/P2MIpbzqtLsjMyXtS
X-Developer-Key: i=christophergriffin05@gmail.com; a=ed25519;
 pk=oa9tkTNpiGoFWdGvpDHXLSobApmsh9BfrJRJrRJAvWA=
X-Endpoint-Received: by B4 Relay for
 christophergriffin05@gmail.com/20261024 with auth_id=1309
X-Original-From: Christopher Griffin <christophergriffin05@gmail.com>
Reply-To: christophergriffin05@gmail.com
Content-Transfer-Encoding: 7bit

From: Christopher Griffin <christophergriffin05@gmail.com>

The INIT_DRIVER request tells the modem where the quota and drop
statistics are in IPA-local memory, as an offset and a size each. The
offset of the shared memory within IPA-local memory belongs in the first
only, but it is added to the size as well, so the modem is given a
region that is too large by that offset. Nothing changes where that
offset is zero.

The vendor driver sends the plain size.

This changes the message for IPA v4.0 and later. It was found by reading
the code; no failure is known to come from it.

Fixes: 530f9216a953 ("soc: qcom: ipa: AP/modem communications")
Signed-off-by: Christopher Griffin <christophergriffin05@gmail.com>
---
 drivers/net/ipa/ipa_qmi.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ipa/ipa_qmi.c b/drivers/net/ipa/ipa_qmi.c
index d771f3a71..bf358771a 100644
--- a/drivers/net/ipa/ipa_qmi.c
+++ b/drivers/net/ipa/ipa_qmi.c
@@ -380,7 +380,7 @@ init_modem_driver_req(struct ipa_qmi *ipa_qmi)
 			req.hw_stats_quota_base_addr =
 				ipa->mem_offset + mem->offset;
 			req.hw_stats_quota_size_valid = 1;
-			req.hw_stats_quota_size = ipa->mem_offset + mem->size;
+			req.hw_stats_quota_size = mem->size;
 		}
 
 		/* If the DROP stats region is defined, include it */
@@ -390,7 +390,7 @@ init_modem_driver_req(struct ipa_qmi *ipa_qmi)
 			req.hw_stats_drop_base_addr =
 				ipa->mem_offset + mem->offset;
 			req.hw_stats_drop_size_valid = 1;
-			req.hw_stats_drop_size = ipa->mem_offset + mem->size;
+			req.hw_stats_drop_size = mem->size;
 		}
 	}
 

-- 
2.43.0


