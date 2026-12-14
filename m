Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264321;
	b=00Tv4NxfvPTSP+Cstn2VIRmF2AMtbkTolo6/JPEkTI7SsdEFMZfH3MzwJ20KeXWwoDbe
	 hBfn80tRRksAaGB7K6h3nEJo2kP70j8CI1/rvQTZtS8cxISC6/Oi2MSRcHg3lKfdDePjz
	 WWgvLNWUke8Y45VKkV2RVfogr7YkbskjXB7ZyFaO58RGd6vMETogfSaOA85A8dWbUfbd6
	 L9SLyKuNupCEPUt51jbCTQU0/5tnge3D4x5mDMqmYLjdWdUEJqNuf8k1Pk2tdgdMKTZdd
	 MNYN0yD98KtkHyO952iKyAgS37DKJD8uHrGLp2FU2pqJFUjRsBR9N5zskHIXR7/K5LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264321;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=2FORMY1s7g87e3RHuqcF/NG16UJinitxs5b3rJz7wNs=;
	b=qxrC7d/S8A6UWnty3icnnmXTm6SkIQp5t0z9RiTstex5N8hlWgMq9+6E76nMopz2hCxC
	 9m5QR2RqfTex6kjtm25DPU/5DmKuckxikJGR0iJR+jWY29OwBjAvt1WoyBdvwfLgN2akH
	 Ar3IC0qeU7AFywUF5r7OzSQSHVYQTGDV1IG3GrNsIfqYDL2MnYTw0eHIvxFrvOBwhiYGv
	 eE1RdDnnumjN5R5/mXoMMAaJ6G0PHPz1OoFGkz4BElziceNMFg32nL0VeXXp0J5ZMtq5J
	 LdNduKUJ6Usxdf2AjKnfbLzncu0Vg9y356JJZsslVeG5AEj+ve+4BbcBwW/ody52g2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=sEJy0cmX;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82F79606A687;
	Mon, 14 Dec 2026 16:05:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82F79606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=sEJy0cmX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
	Reply-To:Content-ID:Content-Description;
	bh=2FORMY1s7g87e3RHuqcF/NG16UJinitxs5b3rJz7wNs=; t=1797264321; x=1798473921; 
	b=sEJy0cmXAe8cWA5te6EmG8zWX0w6oy9yTKrzrp0DTVGBqjHdEw6W891KXvTVKQEkoWR2g/VQEgN
	7UvQPSMJQiQ1u0RtvtAhCkL36ClxDcBBPRqJvkSsuxOOfBtQZpfeJ18qHikelSnm4VBz8S/qERVFR
	jdSg7Gvv4dzmmks8KgYFPIYD35CnVtEdCUwpRXyUrXwhATyqx/rm/jcIjh/PNU92kGduMaV/wON3+
	zXSL/1Xvq5Z9G6tCqKkKZ99XJ8vbMVmLXjmCPC5HajS/z1+SP+7xuGXsjHItY5c3+IaOhOxn74Q9R
	C1WNvCynvoZRBphzDctrsqisEjgUwDhsk6wQ==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Mon, 14 Dec 2026 17:04:07 +0100
Subject: [PATCH RFC 4/7] wifi: rtl8xxxu: limit some USB only quirks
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-rtl8xxxu-sdio-v1-4-d3c2f1705eb1@kemnade.info>
References: <20261214-rtl8xxxu-sdio-v1-0-d3c2f1705eb1@kemnade.info>
In-Reply-To: <20261214-rtl8xxxu-sdio-v1-0-d3c2f1705eb1@kemnade.info>
To: Jes Sorensen <Jes.Sorensen@gmail.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
 hns@goldelico.com, Andreas Kemnade <andreas@kemnade.info>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=1069; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=xhQCCEMas+DqETMJVCvCS4UdqHqfaYLViKMp1oFTIMA=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrIBObU/EcpPwx/XU0V3Qo3b0o6lFYxlm4ckqvF
 5fqhcpSnE2JAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCayATmwAKCRCEYUX6QCjc
 8QMVD/9uhcOjpwt8RYkk/cs1FURs4yBjrD5uzIeCNxD6Iuo+fjgbG90xj/FSvqTBHeLOsU/g1PD
 tzAZsGF+iueUu5mcZK0V2bxzCERqU8+CAKLgI94E6qTnxJAADSqb+nbQX9qNP4F/qQ1hZyyzZm7
 NGKbgPtPOJKg838BPDPb2IHQRtDCxklQyhV4dHBPlFC10YAMMVvScKsclabLEQlNzPpLzkcWaVO
 tzFeqQ5ESfZQ1TXtvuJzRiyQ+GXPLPkPwHUjaenzGELh0UXuQh9ImcJDstlyABh05m8pipx3tFJ
 4N5bM62gbvggSTxdpQ2lTPascTEV+kGEi+vASXvhOSZkeFn+jS9szicKTh0tt17xfKd0rHN2MgA
 riKHBM4ph9WZismVabrkM60RTWDIQcvORb2lnLerp8TtKJLUaqJ6tPpyDrTp1oD3FeNmsRvD5Fx
 mpW68uQer5ONZvcE8D1TEU24PIyPiwsJXRjsb2nP9SpdpXZ1my9BTRNnKicxCW1o3jwVb2Z1SVD
 A5K6FCg07Slc6qKD2hXjs+D+DuBqdXISB4XIBIXmbcYg63/Yc4YMJV1ztS7KyYwzivtloNtFJfG
 YYg5TFxr/Dgx7O2hqBvvkGS4iIuNSupEwnxrwB8xLiflmqnFpbSHZH/iSRMIayj+v0suhJ0utwa
 4di+Q4GPlN3ao1A==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324

EP configuration is only needed for USB. Do not move this to usb.c to avoid
circular dependencies.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 drivers/net/wireless/realtek/rtl8xxxu/core.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtl8xxxu/core.c b/drivers/net/wireless/realtek/rtl8xxxu/core.c
index ae91338a07d0c..c6404bedc4552 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/core.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/core.c
@@ -1552,6 +1552,10 @@ void rtl8xxxu_config_endpoints_sie(struct rtl8xxxu_priv *priv)
 {
 	u16 val16;
 
+	/* no need for non-usb devices */
+	if (!priv->udev)
+		return;
+
 	val16 = rtl8xxxu_read16(priv, REG_NORMAL_SIE_EP_TX);
 
 	if (val16 & NORMAL_SIE_EP_TX_HIGH_MASK) {
@@ -1574,6 +1578,10 @@ int rtl8xxxu_config_endpoints_no_sie(struct rtl8xxxu_priv *priv)
 {
 	struct device *dev = priv->dev;
 
+	/* no need for non-usb devices */
+	if (!priv->udev)
+		return 0;
+
 	switch (priv->nr_out_eps) {
 	case 6:
 	case 5:

-- 
2.47.3

