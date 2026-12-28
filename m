Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798472819;
	b=BUzRuT2jYb6AmhQkBpFELn2Jn0WWs8JAXvBnyfJDvS0DyEZGaC7O+l3bKNioBBO+ol/Z
	 +jpm6vrqWWZ4T7JMOvPULSWaKiCOfX1ME+KUdPhzc7sfi+OCbng6O9SypERcSs6xPvX7V
	 F6h4IHd8CAXJ9ROWCTztJyhQ973vrEZbeiu+NYXE3lt+MSEdF9GJHnaVb7Q0rcOZe1uZh
	 0FLVN6S+DCF7hZr6+g7/RkxzV342ErtkiOZM8XNLUoYFRoL+Yvb7WFD9PLh7qXkSk7Hjy
	 gJwrhaeJwUWgpAcmq1Ec4pL/mkutW/Ami6GdeTI6jNd/pGvm+ZjT3TQ+B6wDw9g/unA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798472819;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Ec7u0Xy/e8PLS+VuRqFzGTnNKpHsWfBQ4yJRHiVQ38I=;
	b=ilmYYQxKk/v/tH0OwOSYW7pqxC1SQ++GnrM4FHDtgd5V+Se2W8QgbR07+h8D5CDtFY48
	 B00e+0WCzFG1Nle3EC6GpOfEatcjOJNy7xdnV1fVY4Ql6iYR25ykYYGQeqUuzSpKTqd3y
	 XmBsU8ecv76GLcU6SeMsY+ebPrMTTye1XoezxTLANSPEvGkJeZxGThFnGWfykbnEuzGUW
	 mOckd25gpUr2lQfLTsIIeCU4QnrwG9ptihkbETHJIP18Bjt76xqv8f2njqcIZ+BBEhAnR
	 mZsM4nH8EhMQReNeEStBwTeRjoUg41vDPtBrgx5muYe/ynWTFBEs0cSlCAGsaZlTqzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cgtsv3Pk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E01F6606A6A3;
	Mon, 28 Dec 2026 15:46:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cgtsv3Pk
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798472818;
	b=ERpSWmLNhEU5sbIFuDw1NJiB+e6KYDA4YczggOHLVO295RXRzVPaSw3sNVdLPWGAgUQG
	 DRAdBeJocTp6JZOGTCyjnxOxiFJP7AzE/1AF834maOY7N4p+Q29rqc6BAd82CYfi3roEP
	 4uB/tRys8/bYyVr0K8R/XFdL5/hzS3C51fe71yK4z1xCoWaO8X4LDpPbSWCtdoMM9s6Bn
	 euz1FrZ6E35wslRho35S04zY9IPYX3RUeev7AwIuRC9z8x197tUEJDF0r0JLcoU7bNzED
	 Gm9e/Nv5JjL667Q7JcfIPPtTyJ379m/Os4n2rQF8Mh4AVx2b/4JhaL5BEBDaiDGky1g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798472818;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Ec7u0Xy/e8PLS+VuRqFzGTnNKpHsWfBQ4yJRHiVQ38I=;
	b=20P4HFHSQP6Z3GNX8Fofvd2U/fIhb1VzB0IRQS8B7YgdVgFh92nNpneiZTANR025rq6g
	 j/C7FS1CJMy/qZpxitaKnidlwzNvXWsZ2vSm1pAZNpV0y6yyQIx7ylNnyHyUSndNjrr6l
	 JWPkoOsEcIuUNDXac1qVgNLWVatTAdD/+aOlb5eCY0TFQJZQ9Asl2Tz3drPpvOmY5LAIX
	 bVSUpE4DLR4NUFnXS8dHTu3zVyqGrcSanf7xfDi7bCbwzGOHW3rHL3FgRpW2wdyS9UgeK
	 ReiTMyALaMNXW+Qds98FQTy6hPMawwvo64UErVdxxMlLvO9QjAJT68eCjyYWrs/ST1Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3B3E01F000DE;
	Mon, 28 Dec 2026 15:46:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798472818;
	bh=Ec7u0Xy/e8PLS+VuRqFzGTnNKpHsWfBQ4yJRHiVQ38I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Cgtsv3Pk5qx/Jjole9ixOq7lMB/5wpf3A2r5jKHEu0sc8SNpK6JCafZTUCQ0UgVlP
	 MKCavq9gQMCJv5+3T9A2JjWV71iOuzP8MmEY4qJNvbN2pBM/K4J38dtW3MY/2DohbI
	 76CAo90WqTmgIawMUQhPLJ4q3NjAEg6QpIP9QgjAYaNhYg/FxZYTGGyQXgriKSE6kq
	 VisBi3kpbazWvdeUFavuF1hQEM1kL2YqoMxvgKl0Bvj+vSIDb2S48eQ+BTc7j3Qieb
	 VtObQxP/ppYJSsF+kG/sV9SBnBVift4EZMKwn/lG85/cDBu51lDYa7BqJ86zgEpTS8
	 38ID/47U4CBbA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BDC25583B9;
	Mon, 28 Dec 2026 15:46:57 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Date: Mon, 28 Dec 2026 09:46:59 -0600
Subject: [PATCH net 4/4] net: ipa: Send the plain size of the statistics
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
Message-Id: <20261228-ipa-four-fixes-v1-4-644f89377e7d@gmail.com>
References: <20261228-ipa-four-fixes-v1-0-644f89377e7d@gmail.com>
In-Reply-To: <20261228-ipa-four-fixes-v1-0-644f89377e7d@gmail.com>
To: Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Christopher Griffin <christophergriffin05@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798472816; l=1589;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=GB0k2U/NIpMM03TKkkvbFgm7E5RULXyVa7fIWnw9aW4=;
 b=mGNUgGSGsLvKdTxiK/gk/6vFsyUcjdgxJ9MwxL0Q+DUB0zxx+gunGK1AjOqQQf4yU/5EOmb52
 HUKRaJa/M1sCtMmB3daRD15yggkZ0yEgoUeYF0pMlBaGWeHx0IG4FhI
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


