Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796332897;
	b=LtlBa6BkfA+u5ZHhMbWd4ylwQdLiwS7p2fbNcsNPa8/1LVGGkitTDY58BNuukn6/EGdi
	 RRD3QeSwaNHyHQwu0JMBVwg0fqcm+opXqMJ81oSY/Vn8tLM/tiFD5NfGOM3FFA2Nb/Htp
	 nDWtvx7Lx1dNJ/5mdX4FVG+2f4vWZ1w4D6guqoZo5Da+HHeab1e33ncexKND4rYcmVwd6
	 ikfVdPxMEs/MGb2HPhZTIZGuaTRvwmBtF9OEfzJMI6Zt0M/1qlhYw4bndGYzT8U4we/Y+
	 /X9gITeQn3sLdv77tN+9HtIqoj4gkIz5waLhFXUTn+rTKBKLDfnNjSVEoLiNzRk2gGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796332897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=24tDyp3iP7f+gBC26C3HwovODfZZRcZxoW/JUhrYvJk=;
	b=QibRda4uJhE4sdFrxlDGmP9AjReJZz33n7JebXjDWAIk6vwKMNdbZU+SUbkj0Tj/9w9R
	 AxHG030wAj2bbJvX0W2UlrlC08JSFz9c8CvFzBlE1LGEOynVirm6Pon139LKJ5hOFOc5D
	 nyy9PctOOCCnFI0EoJGVWAjSPDcijXfQN2xX8p1QiKsvpPT+mzifmNP+QMADNw9svqcIY
	 O81IOkL46kBxWUZMMXesw46jp7xm7xhLgfO7xnCk8KvJsMc9AskyMBYs1hxBOEUG5Ah7O
	 rxAVFLnqUG5NHqjxE3CJo7zmOXPBo8zR204w04VgtuBjZVE3giiWsAmhJE8s7e1h+Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=U05PIBr6;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BD52606A330
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 21:21:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BD52606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=U05PIBr6
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so1689525e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 13:21:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796332895; x=1796937695; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=24tDyp3iP7f+gBC26C3HwovODfZZRcZxoW/JUhrYvJk=;
        b=U05PIBr6ULKJQmcpcUjHYOgUBfA6WDlK5VV18x+n0eZdw3rfrfV2i+Gu9MKfYpzLNA
         wLwLF9P6i0WXF2OlOz2crmzn895HFUbZjXkZaD3dR6kQhXDf/6VUzwar/7Vy7H+J3R67
         vK7MWyRYkTowKDs+kwnNnpZ/gCaCBmx1yHHXVwewSRdkz6YocyiUIOE7O0zJKf8AaBc9
         2tXscZW1UfTI6MF1YbY5uo3Uy5LbpTWMoZ1k+omkpEvBSmKOfuPP5REyS0aq9rO7siuT
         KxrJwVzOUDFLRlI/BwxZo7XpX+TLelg/dDuw8H1JdxwVDZwgCs9bmT/e2LxbtT43daQS
         RvLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796332895; x=1796937695;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=24tDyp3iP7f+gBC26C3HwovODfZZRcZxoW/JUhrYvJk=;
        b=T60/UuhV/zCsFCvPAQRiObzdNVyYWgeBRvAwgO2RqAM9cRAx4RfYBjXI7SZOqn6MeR
         Uvg68SrWBXMR6xXKLli1bVPsRLiVQeljx7y8FK/W4KNpDwVxLHTQ2hsOFLleLZ6TrSZJ
         HEvaQ8s5igpMkEpDaGQwmR63Q9p9MitDWmhbSXqPci/fpB3IRBZ/WWSUxGaWk6O3q8tJ
         5Ijf0j0OM1fitcLMS5I0iIY2xBLr12iSQbDYalggRVcmXQFcL42mttsfc9nEiWxMtQwn
         LG2xAIDRMK47sPdKq8F6QC/aKIW0SFSfPwN5ypZlY8B0HfJCXrSl2nFWSXSfmofMSWmP
         Ovjg==
X-Forwarded-Encrypted: i=1; AL+hErFtTJRk4UTlPrr72BfT496LqhTPe57oJvGNuMv0iGWA9Ig3VTQ2n12EoLt18EDKU3DQrEABtvKaeJqu52U=@vger.kernel.org
X-Gm-Message-State: APuU4Z/iGDF/JhQt+Tr0q83XyUj/99yuZaQ9BtuHznuMMLJnvQ1Z2Q/K
	K0bWnMjLSnC88Bm/C9BEo1jm/0YnmotSUkEFiO3bIN/qN98UAEDeHCWNxl0nG+Drg7M=
X-Gm-Gg: AZFdTZc7l/VUQiDTAM0DyhmSKlBiigfRuEsCSPWbXTtdGNRAumvWb2ZdnWYvtiKMHc4
	31f4DYXOTG9PDMucBEwIhmmGkWbrU9N1NA0FF2luOjH6p6EZp0eaDAjPxN6FzQ848hWGxA90fsb
	TeULrOUoesdB8DQvUiF6/JESn2FdHZxk6CFPAPnLThcMqDLVaXaQ4ERGE1Z/SJ3LIwxotB17npj
	YPZzFgxg0+1Nd9ItYw4fuvRbhILyDJlnxLLQpl8ywp4VaTx09OPOeVwxdlk21guDKyRXrU6FerV
	NvygT+UAVWUxTMw/WJxyQefR6lGLkYVmA7VPGDWXoFx+/t4zeuUk54lT6sLBLS/E5hm1+a96nL9
	+veG7cJWIE8i8uEg1aMV6+86iwLyPbozSaY8c7zYmqMv4tM1rlJq95K0vvAZo+fSCo/Xe2xSyLf
	pF6bcqOK85PJnR8bJXU8YptMCKPddhPr2LoJAaPhtdD4qZPhtkK70PveJfgem97YN967LwWIsuG
	NosEBUgnGueW130rz9FTPz0MtNNrRhMAwP6dBnslimbZf59s4REROopc8rlx1PjyM+bAPOVQeQ0
	hFWFvNlZb1qH7KUpn0rDpZugIJz13Q0dDK912g==
X-Received: by 2002:a05:600c:638f:b0:4bb:7581:2bb9 with SMTP id 5b1f17b1804b1-4bb8892692dmr812185695e9.22.1796332894889;
        Thu, 03 Dec 2026 13:21:34 -0800 (PST)
Received: from [192.168.1.123] ([2001:8a0:d6cd:9000:86f4:4e71:9fc8:3183])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0d4sm1384466f8f.29.2026.12.03.13.21.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 13:21:34 -0800 (PST)
From: Daniel Drake <ddrake@baylibre.com>
Date: Thu, 03 Dec 2026 21:21:29 +0000
Subject: [PATCH] drm/etnaviv: Add HWDB entry for VIPPico v3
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
Message-Id: <20261203-vim3l-etnaviv-hwdb-v1-1-02a643521995@baylibre.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MWwqDMBAF0K0M99uBPERptlL6oWZaB2yURNKCu
 HfBs4BzoEhWKQh0IEvVomtCINsQpnlIH2GNCARnXGed8Vz16xeWPQ1VK8+/OHJsbWfG6B99O6E
 hbFne+r/T5+s8LxyNZGJkAAAA
X-Change-ID: 20261203-vim3l-etnaviv-hwdb-d4160bd3974c
To: Lucas Stach <l.stach@pengutronix.de>, 
 Russell King <linux+etnaviv@armlinux.org.uk>, 
 Christian Gmeiner <christian.gmeiner@gmail.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: etnaviv@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Daniel Drake <ddrake@baylibre.com>
X-Mailer: b4 0.14.3

This is the NPU found in the Amlogic S905D3 SoC.

Feature bits taken from the Khadas common_drivers vendor driver, branch
khadas-vims-5.15.y head 3a11a86a02e7.

Signed-off-by: Daniel Drake <ddrake@baylibre.com>
---
This NPU will be supported by Mesa after a few changes:
https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/47056
---
 drivers/gpu/drm/etnaviv/etnaviv_hwdb.c | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/drivers/gpu/drm/etnaviv/etnaviv_hwdb.c b/drivers/gpu/drm/etnaviv/etnaviv_hwdb.c
index 54e353d61be2..666040d48667 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_hwdb.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_hwdb.c
@@ -260,6 +260,38 @@ static const struct etnaviv_chip_identity etnaviv_chip_identities[] = {
 		.minor_features10 = 0x108048c0,
 		.minor_features11 = 0x00000010,
 	},
+	{
+		.model = 0x8000,
+		.revision = 0x7131,
+		.product_id = 0x8000001,
+		.customer_id = 0x99,
+		.eco_id = 0x2000000,
+		.stream_count = 8,
+		.register_max = 64,
+		.thread_count = 256,
+		.shader_core_count = 1,
+		.nn_core_count = 2,
+		.vertex_cache_size = 16,
+		.vertex_output_buffer_size = 1024,
+		.pixel_pipes = 1,
+		.instruction_count = 512,
+		.num_constants = 320,
+		.buffer_size = 0,
+		.varyings_count = 16,
+		.features = 0xe0287cac,
+		.minor_features0 = 0xc1799eff,
+		.minor_features1 = 0xfefbfadb,
+		.minor_features2 = 0xeb9d6fbf,
+		.minor_features3 = 0xedfffced,
+		.minor_features4 = 0xd30dafc7,
+		.minor_features5 = 0x7b5ac333,
+		.minor_features6 = 0xfc8ee200,
+		.minor_features7 = 0x03fffa6f,
+		.minor_features8 = 0x00fe0ef0,
+		.minor_features9 = 0x0088003c,
+		.minor_features10 = 0x108048c0,
+		.minor_features11 = 0x00000010,
+	},
 	{
 		.model = 0x8000,
 		.revision = 0x8002,

---
base-commit: a5646fb87c1c70c9da9f2f173029d5b6cd4773cf
change-id: 20261203-vim3l-etnaviv-hwdb-d4160bd3974c

Best regards,
-- 
Daniel Drake <ddrake@baylibre.com>

