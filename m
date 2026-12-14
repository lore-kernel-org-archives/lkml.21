Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264318;
	b=5sb7bvuo0ELHnOaYOC1V+4gi7ESHFYoT7Yq2QdHflVkUqt8s0E3t6ZfFPPKybsMOSj/d
	 SudgrV/jT2LYeVkerqIMPf2Ml+GvKjenP2n5KEARMDXfOuTSlJiDxpPfLFJryWCQLkfvo
	 Jba/oASRkYX0ogaXoH2qcaSKI1YcFnwYI+37fOmM8Jh1p7BjVIkfA7YrRkSrVG0GiDGeA
	 fP/uFNnCRjZ86dqHCs5fwofDZoSrW818U00aCWhEi2i1aJFtjdu7nWr1z9/vBVw7PhxJ2
	 SELT+EZ6YRIGvCWVHK6F0CYSchbYxxZgc+/OROswoLExLHHlRp+KtP3+KCDfU65W2kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264318;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=6/u12aebZqQPkElP3Pi3OJCVXA9ACZi6dfMRB91v+Gg=;
	b=M3DOeFzz4VBTju1OwmKLICasXixhZ10EP6kMomfYiX0CTj3sJ1xv48uWeS+uh+LPKqo0
	 W2uMMP8pVf+w2qsCHx2h3dO3H34nNfKta2MJoVT7cdpWpPvCItNvrwFmrf0KW6SEpcbl3
	 Qyqp3yBSRCMfuQOECXYegqGFsCYuAoAt3oqhMTTAR4udqzPOzq7529VrvshAeTQw7XoR9
	 KyykrafaagjdoZkvWDV00ZRVGb/Ef8NGNMIw0RigTAPTB9x8XrVTxlX7Bfb/c3cuTBENz
	 HvOkF4QPOjddYo43v9AoyuPxVE8TFzrAvED43OrTQqUZoDf4BKXTlCx2/v04fTdbkwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=BCNbtlxQ;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21031606A329;
	Mon, 14 Dec 2026 16:05:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21031606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=BCNbtlxQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
	Reply-To:Content-ID:Content-Description;
	bh=6/u12aebZqQPkElP3Pi3OJCVXA9ACZi6dfMRB91v+Gg=; t=1797264317; x=1798473917; 
	b=BCNbtlxQ7/LHoJOFwCv+OqSZQeGl0hwZNUR8+0kVdUV5Ac7BypekRbeCxwX/x7tFJF2240jofzU
	X2Rj/JY1SiNuRQ5zWcS+lvgWQLRKjVQ5G3Ik2is/tWCEPDf/FzehRIy8gPawIt1LQ2FjzMRA82IKq
	HFy9XvtYUMyGvaUZf5pE/Pp79WXTZtwVJcSqnYjRVyA3g2L4X+qkonJX/JsB6b1Nc92bIzfCESrXx
	nDImqQBxdXW4xBsioiQK+OE8gbGh1SMhNI9T5x+7pS2YvYDgxcrLHSkZy8g9E0AOA9KovFX2QyUrx
	qYPkJg1ITGFa3ycNrDhIZloXzPUEhkkm6ilA==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Mon, 14 Dec 2026 17:04:10 +0100
Subject: [PATCH RFC 7/7] wifi: rtl8xxxu: add untested SDIO cards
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
Message-Id: <20261214-rtl8xxxu-sdio-v1-7-d3c2f1705eb1@kemnade.info>
References: <20261214-rtl8xxxu-sdio-v1-0-d3c2f1705eb1@kemnade.info>
In-Reply-To: <20261214-rtl8xxxu-sdio-v1-0-d3c2f1705eb1@kemnade.info>
To: Jes Sorensen <Jes.Sorensen@gmail.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
 hns@goldelico.com, Andreas Kemnade <andreas@kemnade.info>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=2236; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=Ywf1rJSZxsgqaiUnyP3xaIXXqGDEKp4mi4thixAEytE=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrIBOlpH7am5w2ySgduk75XB1kW1twyTLTF2BVj
 boSJ4rxVT6JAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCayATpQAKCRCEYUX6QCjc
 8QAqD/wNhPtjRt7iXG7MCyB/ySxNeJfTR9nMyWB2j/DK5c8TGjQ0Ph1R7etlcz5M2oP3/lEoPcg
 72Z/4rHobGZ/RjckAH0SSQme+iksH0zW2c76IIxnj+w4m7MR1hbfKuHpIyJ7d63cOpP3hd47skG
 +0K/TiKmX6XwlcSlwdaoUbRN5P+fiae8l/Xq6wZwIOyN77fB2O3zq+8gwx3tx8YPnJTGAYHw3UP
 AMt8f3+1KogSlEH1tTfu69OQwYO15Gjr1etM07bBKKCXcfc80BAaxrYtxe9W4vd6ETRQt+TuaX6
 U2RMin4r9axxznKVX7iveyTCj5/R18Q1RYwsC7WmVg3hKprxze+xdKLbvF7bHwTaz5eMDAQf+/i
 XChWarjOz88goq2BcakmKtnefLV8uq1+2fcmJY66zPw12GmEFGppJ7nLOgD2KsDiGqfzSdG9MyM
 MfrOfe9JpOtMhYGeLT4DH1SybkRZboNI8rjKXoUO53fWbjeqDlTakzTneeY9PAMgNu1Mb5FmiRW
 kS8FjZuhz+NFsz+KxLbVkIoYpHD9wgHtMhnr/d6T4Y2dm6dHdOQBlnmaeQGRs+yB7wT1w9qryl9
 BPjwwCp4GLURyijIKf06I+cz+DmAocBmraRoj3ymYRtkZ4RD9bLjAAUZX9KKx1X5dEE1GvauOXH
 F0BAn6EERmtbdFw==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324

There are some cards which might work as well but are not tested.
Give users a chance to test and report back. IDs taken from
vendor driver.
SDIO related quirks might be missing in the driver.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 drivers/net/wireless/realtek/rtl8xxxu/Kconfig | 10 ++++++++++
 drivers/net/wireless/realtek/rtl8xxxu/sdio.c  | 12 ++++++++++++
 2 files changed, 22 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtl8xxxu/Kconfig b/drivers/net/wireless/realtek/rtl8xxxu/Kconfig
index f75fcfd67cfa8..769f52fb85081 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/Kconfig
+++ b/drivers/net/wireless/realtek/rtl8xxxu/Kconfig
@@ -56,3 +56,13 @@ config RTL8XXXU_UNTESTED
 	  author or reported to be working by third parties.
 
 	  Please report your results!
+
+config RTL8XXXS_UNTESTED
+	bool "Include support for untested Realtek 8xxx SDIO devices (EXPERIMENTAL)"
+	depends on RTL8XXXS
+	help
+	  This option enables detection of Realtek 8723/8188/8191/8192 SDIO
+	  USB devices which have not been tested directly by the driver
+	  author or reported to be working by third parties.
+
+	  Please report your results!
diff --git a/drivers/net/wireless/realtek/rtl8xxxu/sdio.c b/drivers/net/wireless/realtek/rtl8xxxu/sdio.c
index c64531639c49e..0787299fb85cc 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/sdio.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/sdio.c
@@ -1004,6 +1004,18 @@ static void rtl8xxxu_sdio_remove(struct sdio_func *func)
 static const struct sdio_device_id rtl8xxxu_sdio_ids[] = {
 	{ SDIO_DEVICE(0x024c, 0xf179),
 	  .driver_data = (kernel_ulong_t)&rtl8188fu_fops },
+#ifdef CONFIG_RTL8XXXS_UNTESTED
+	{ SDIO_DEVICE(0x024c, 0xb723),
+	  .driver_data = (kernel_ulong_t)&rtl8723bu_fops },
+	{ SDIO_DEVICE(0x024c, 0x8179),
+	  .driver_data = (kernel_ulong_t)&rtl8188eu_fops },
+	{ SDIO_DEVICE(0x024c, 0x818B),
+	  .driver_data = (kernel_ulong_t)&rtl8192eu_fops},
+	{ SDIO_DEVICE(0x024c, 0x818C),
+	  .driver_data = (kernel_ulong_t)&rtl8192fu_fops},
+	{ SDIO_DEVICE(0x024c, 0xF192),
+	  .driver_data = (kernel_ulong_t)&rtl8192fu_fops},
+#endif
 	{ }
 };
 MODULE_DEVICE_TABLE(sdio, rtl8xxxu_sdio_ids);

-- 
2.47.3

