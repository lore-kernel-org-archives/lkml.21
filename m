Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796125023;
	b=UUEZTCZ7Jmid+GMXrphcCDl9SqccO1SCB+tiOYBvH+vhN33suM2SFM2+4OtcoGBOGek1
	 y2mA7Vf8hm/GZBNDgWDt+OKk0+oVALdnCl6kVqbyOeVakOZ+bpoZxm/vl1meRIoenNwq4
	 H2NZSVYDUau6U6EKrOmUZwgyDPvqLxlRZc2iSplJOm84jAycTtYnBGZU9CRQHD7PO9Hmj
	 0k/RSrYbpxV+lc6Dsv/IUXNzD47I89Oz7V73F+vwMn3Az/w3PPLN89UiBVz9fb1IFNsup
	 tsXMqKXxlGMZC2rqCTJ0En6/Igyn4DQ3QCw1Awp6iKt6PbZT5Ecy/scy2Vsq2ZwHVwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796125023;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2WlXmEIkQZjDSf6s0Iolfz6QT4Q+jfG3XyefmYd1RLU=;
	b=WFOblIhvWVBzFtZef3tdjP2LhEufASslmdyWKD1q3ULs+mDs1N05dpjgDNuXP4BBMTeR
	 vD2PRMjAYWcZW1YuDSunmNi1WHhQ0JtKG7c+clmojg7uI6nDsdndaMFog5j9g3e7IqVZ1
	 niYRW+Ny0H4Xjjnyt022nd5jeVx9UTrW+YWPMEobdCHlG1Sb7PvFr4NRZjbHGDiDWaRNU
	 Y1SuxkNk1TuvA/6cB4U+bmFM5gH47yiUdX2Qn9RSJAnDpYeUpmIem7UL1bPRFGrq26TZp
	 p7BI8Su6FVZckmgXGAlVC20Ny+YUbT23FNJIaGjrU5E3zaCuDOAd5v+b0TAUgs2gXeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="J58/YGPh";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C23A0606A332;
	Tue,  1 Dec 2026 11:37:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J58/YGPh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796125023;
	b=SXGAiLpWYRwzPEz6DS0tQzsqCr7PBg9alcaQe2S00NrNyotpJSFJ+pHBwBc3KhymPr/C
	 vmpZQNll+I3SgwOIFkVNZwLqZMOL8ripenFcwNNse4Vci1TBK1JruguMci7PVXT2JWlDw
	 fcx1RlafXbZQSUKyEw5RzukR/ciitR9/SW4Ww+wikX32/CRbk7MturgMrS4E6adyFNk7n
	 aU/6J5zx3xXgLbhti9hppfwlz6LxCdktMkTRTD/EEIyGJmFlPuwbjpNS9m7VXDTJsIYnC
	 UyPu8Mu0GM4fTUxofn6dN0uBYKj3TVEz7DD1TyosDJIUXUj38w6/oe+aUwktnN8yuIw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796125023;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2WlXmEIkQZjDSf6s0Iolfz6QT4Q+jfG3XyefmYd1RLU=;
	b=eXrKlIW/HwDam+HfH02Df1mzK1idW74TpxZth9oNZiUA2t2KIl3nDL4HH//zmJDlguCo
	 EvpgXRgyVyTXWWuvyANupWUJzRNOvJ2rpFIqYmL49GG6mJ/fR40z1x9Ac+41NO+l17RMN
	 vfiu/iR+mCHTXJDslaMXTYRo0mKxoBNObaH961i33wiJqypxBGOC3lURb+lFS7juqyS/7
	 Bc5X2ZrSRTK3OMhE6kcNyUdYiAthe7ynJEaCdsjJoCXbDxvtPIoaxj1wF9psRxwKHo9ec
	 Wvna7O3q652eiVH2kG3MAgmv6Qa0wGXEfneTRSHUmqf72PbcFenptRof3mY1YQdAuaQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4CA751F00929;
	Tue,  1 Dec 2026 11:36:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796125023;
	bh=2WlXmEIkQZjDSf6s0Iolfz6QT4Q+jfG3XyefmYd1RLU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=J58/YGPh/bLs/jg8tqzWstbolQz7lGi1fDuWdG9PLArBUTWB5GFKFRPJUtOQeZdQr
	 opMjdPO5to4OE1gdE1pJ2XsSuaLlnbpEbry3tw5uGfbhg7O6k0TgqsFiUsa6fnY/6Z
	 YgtRrX34UJW8wSUXNpkNRGZ/c3hq+7BIztCoPt5ofJRREkb+jSD2RIWBmABe8WFXcd
	 hOyr3HdSAFqZ3dwIvg17frRL9oNEQlCulVmDe3+laJBN7k9OVsi5SZbjr0AjThW8id
	 pMXMBx1nthfhcQMykg/ibzNEQA1IS7isdzEH/hSO75cnK13ZT6hCjxOsWilDsDoEAD
	 1nNuuNOZXHt4g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C73334ED7C;
	Tue,  1 Dec 2026 11:36:41 +0000 (UTC)
From: Birk Skyum via B4 Relay <devnull+birk.skyum.pm.me@kernel.org>
Date: Tue, 01 Dec 2026 12:36:42 +0100
Subject: [PATCH 2/3] firmware: qcom: scm: Allow QSEECOM on the Acer Aspire
 14 AI and 16 AI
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
Message-Id: <20261201-qcom-acer-aspire-ai-v1-2-384ff2fe30fe@pm.me>
References: <20261201-qcom-acer-aspire-ai-v1-0-384ff2fe30fe@pm.me>
In-Reply-To: <20261201-qcom-acer-aspire-ai-v1-0-384ff2fe30fe@pm.me>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Birk Skyum <birk.skyum@pm.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796125000; l=1037;
 i=birk.skyum@pm.me; s=20261201; h=from:subject:message-id;
 bh=f/yfu8z3r0HO7GfgEPEHQJhlJOD5utjaeFCpC7RMOkM=;
 b=DHgJVUOZ1VoedEl/BITm5EZOQlnYxWdqu0KdSpUSo1YgGlcA65sJtEP/BxjckAiKlgOluuhJg
 7AbszEd67GpA2I9QE62WsTz99w4SjHAYR3POh/S/LFmIgLxTNO2HvYk
X-Developer-Key: i=birk.skyum@pm.me; a=ed25519;
 pk=larBsKApouuUWo4r/sm8B5rrJR9lnlpxuR0Cc29nYu8=
X-Endpoint-Received: by B4 Relay for birk.skyum@pm.me/20261201 with
 auth_id=1710
X-Original-From: Birk Skyum <birk.skyum@pm.me>
Reply-To: birk.skyum@pm.me
Content-Transfer-Encoding: 7bit

From: Birk Skyum <birk.skyum@pm.me>

The Acer Aspire 14 AI (A14-11M) and Aspire 16 AI (A16-11M) ship with
UEFI firmware that exposes UEFI variable storage through Qualcomm's
QSEECOM interface.

Add both compatibles to the QSEECOM allowlist so efivars works out of
the box.

Signed-off-by: Birk Skyum <birk.skyum@pm.me>
---
 drivers/firmware/qcom/qcom_scm.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/firmware/qcom/qcom_scm.c b/drivers/firmware/qcom/qcom_scm.c
index fcb04441d..3e78b4c8b 100644
--- a/drivers/firmware/qcom/qcom_scm.c
+++ b/drivers/firmware/qcom/qcom_scm.c
@@ -2225,6 +2225,8 @@ EXPORT_SYMBOL_GPL(qcom_scm_qseecom_app_send);
  + any potential issues with this, only allow validated machines for now.
  */
 static const struct of_device_id qcom_scm_qseecom_allowlist[] __maybe_unused = {
+	{ .compatible = "acer,aspire-a14-11m" },
+	{ .compatible = "acer,aspire-a16-11m" },
 	{ .compatible = "acer,swift-go-sfa14-11" },
 	{ .compatible = "asus,ascent-qn10" },
 	{ .compatible = "asus,vivobook-s15" },

-- 
2.56.0


