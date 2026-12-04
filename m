Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427398;
	b=lIIVc5NvHzSS7+FmFGdoLZ0OX6Ts/eB+fqWXBf/koohSxj8XYHISM/w7etVfxvJo27d7
	 wxeRY/UKWio7ux+jvn1nlqwV+8UHC2Pc0MN+I3m9llnsbZxK2/ykv04wU6l0CNzjt7cnX
	 E9NFXtTLSRiJwqB4wABKb7t9yplIzjEx3QPLadazq+uohA1CwknselNFiM9MsMmwvW41d
	 0gKdFG2jqQffOsd5D+68XxodPk8+8/Ho3S5AYQSPqUV+mDgH24hHN7MdAfKO1sI8kk8Ur
	 9cqV+4MXHSuajCAHPoTCfM6kzVXYOJijeef4hXdSGBut37TKw3k70qI2X2LT3UllnbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HMe1VhE61uLPFVBi2gonRtMRLklYZGrpV0zUnVNe1tA=;
	b=BqE2eOnYp2wW2BRMg5PD1bgBj0HRiNwWQmqgRjCiV0kuRy+a8CHODvB8/o4etFnV83zI
	 VSqRbZAy/6Dbr8XPGa1jp7BDyqnlfRls+4eRn14iS0xOc5c3OuMef8s2zNtxjD0mbLuNF
	 UO8M7PAGm+TbbDPmniAVg+wl/whIU6619sNQiav3HFhSpQ8J7r9Z4Mw5OpxBeoPSEMTJm
	 gEUWMNtVQdl7XkWxGy7DrafhPgVnsprT3Uj8YB7FOAvuLJon27E46T01Ym/cqp1FcGKRm
	 fKs6NprW+/Dar6t6CW6NZrTIyZNJPs5IAdTE1xrf2koDvQUVLcbnDS5+r5Imvy46ZoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s3Ror8u3;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 300B0606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 23:36:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 300B0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s3Ror8u3
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38699cf08dfso1972591eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 15:36:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796427397; x=1797032197; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HMe1VhE61uLPFVBi2gonRtMRLklYZGrpV0zUnVNe1tA=;
        b=s3Ror8u3wXMpw3GUCR38r0AjgvcojKDhFq859Roa4Lv/6sYj9OmthstPBwrj/6mKgn
         w5DbyAgHw6xCctypbIHJDFKQf46WVYPk7DWFPISKYgTRwXC1Emb+QtXPSJrWwL5ZQeKh
         8ltcN+Gfqq/KMIK9yfhVrCyMbDVOVXGcb+vdCSsWe4qrqfVtUQ8ZbOkySDFbGRt0xiHR
         l5+JxsLT2VhQewt2x/tfmxGDvtOULVri/RvfpOBGxBcqsDqA1weP78nBzMJkMm7UENHp
         lZZULk+PVB3w7xhwLx8iLbSNhtnFYHR5tE/vsu9NaA4MPUQZhqccwGM1fXZNttQBx4hu
         KjHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796427397; x=1797032197;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HMe1VhE61uLPFVBi2gonRtMRLklYZGrpV0zUnVNe1tA=;
        b=QVNbsrkNQeefTDReuOYEqWf1sfqm+DXgh7zmSWjNrtNe07OjZdIzqQrY08FaP5k8/9
         QUprbpj42m4bEZPpGN7cPhjRkk3sR/FAh2uNTNlRcnjQE5rDQZfJuhz5BmryYS+5HaMc
         jGOY18YpF58+EZHKFfFaspjqwx865a7dns285khcJdDaH+l9nCr5hwtLT8oEDP+WDjuK
         k0pY9xKVFw4n1uYkDnlKqHanYsmt65KoyiTg0xNjY7ovAo3UCrc3QXDxHWx+WAPfcn3V
         1KSVeTDPL3GRGmBnhLZObRuyESXcpbo0q5cb+uexG1CTKxrcWu3Ve2aIxXvixUKZ86gA
         F5pw==
X-Forwarded-Encrypted: i=1; AL+hErEdMnN6Ge0hThLcGxf8CIiuAR3NKiQM/5SJRX7lcOUK9X3VxURTLCIxh4espOS2hs2rkYVzcqIzoPtG+dQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYmLak0nEhBTNBmKPnmn8R2rWgSrHvHSEnm9cYPXiONeOfkyyW
	UtyIqC9OFBDzg7VsFfWP5rAmyYZH8OgyZhr+PLYDLSIxIpnoNCKkEPaKLF9CtigQ
X-Gm-Gg: AZFdTZcxgRIvbEOPR1A0WKLRwD6v5bjZqjj6hiVsT09UD3sfqWRjquksfmtCvRgHlOZ
	rEUvTiyfhGCiQLzLSEitHqnhK2klEp0rrXSTsgxvW/HG3FzknDqdluxr9WKsATdIHLZCTdK8SJO
	llaeh3Hp1CKVNO1AekzhJRIPjIYnhb9f67jsJ2H5RzPeRrFZb/v9k6sIr+jCughma3WVdmVhP5L
	gq5F4c5RNG36KmiOXl796CnV6o7oToELJY0APs3DHpYeizAiVcvzDssmX+1KUNawY8B0GbK5mmT
	1NzoYzHI9ArBscTvpmIShdmNHo+V6kJQRK8hSfyyVPbSoGD4AUWmmMWbKXRVwN6DX6juxY1rF5G
	ES80lLSlt31wsqFnHTcNpOfmVpJBTnWiYavlXhpBD2kxv5XXcLuf9qr9WPxIzjzHMG4adtKK+tg
	I/J2CnE6MVA3p9zdMw1Wh7r3hvSpqxkQa9CsHvjhuZpO6o7J5d6bQB36PCqkPXGn0vQEcqlMwHQ
	375VIHOGzkbcPIqGPat22V/zyC6zAa0Aws5OIUCL7kcc+In5E4V825W2cOEkpACytDQBW+u1rVt
	fjA4EPyP2YJbVvdxHK4U0Q==
X-Received: by 2002:a05:7301:4309:b0:387:4952:474c with SMTP id 5a478bee46e88-38752142299mr3283474eec.21.1796427397013;
        Fri, 04 Dec 2026 15:36:37 -0800 (PST)
Received: from localhost.localdomain ([2804:7f0:bf02:eff9::31f])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5626sm10476150eec.17.2026.12.04.15.36.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 15:36:36 -0800 (PST)
From: Augusto Carneiro <gutoohk@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Augusto Carneiro <gutoohk@gmail.com>
Subject: [PATCH] wifi: rtw88: pci: add quirk for HP Laptop 17-by4xxx
Date: Fri,  4 Dec 2026 20:36:11 -0300
Message-ID: <20261204233611.3062683-1-gutoohk@gmail.com>
X-Mailer: git-send-email 2.56.0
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

On the HP Laptop 17-by4xxx with an RTL8821CE, the firmware repeatedly
fails to leave deep LPS, logging the following every 2-4 seconds:

  rtw88_8821ce 0000:01:00.0: firmware failed to leave lps state

Each failure briefly stalls traffic, which shows up as audible dropouts
in real-time audio such as video calls. On the affected machine about
19,000 of these messages were logged in 24 hours, with good signal
(-37 dBm on 5 GHz).

Setting rtw88_core.disable_lps_deep=y and rtw88_pci.disable_aspm=y
makes the errors stop, so add a DMI quirk that applies both
automatically, as is already done for other HP models.

Tested on an HP Laptop 17-by4xxx (SKU 568B7UA#ABA, RTL8821CE, firmware
24.11.0) running 7.2.11 with this change applied: with no module
options set, both parameters read Y after probe, and no "failed to
leave lps state" messages were logged in 45 minutes of use. Only the
combination of both quirks was tested, not each one alone.

The problem was diagnosed and this patch prepared with the help of an
AI coding assistant (Claude Code with Claude Opus 5.5); the submitter
reviewed and tested it.

Signed-off-by: Augusto Carneiro <gutoohk@gmail.com>
---
 drivers/net/wireless/realtek/rtw88/pci.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw88/pci.c b/drivers/net/wireless/realtek/rtw88/pci.c
index d612a6b3a..5e0ef0edf 100644
--- a/drivers/net/wireless/realtek/rtw88/pci.c
+++ b/drivers/net/wireless/realtek/rtw88/pci.c
@@ -1810,6 +1810,16 @@ static const struct dmi_system_id rtw_pci_quirks[] = {
 		.driver_data = (void *)(BIT(QUIRK_DIS_CAP_PCI_ASPM) |
 					BIT(QUIRK_DIS_CAP_LPS_DEEP)),
 	},
+	{
+		.callback = rtw_pci_disable_caps,
+		.ident = "HP Laptop 17-by4xxx",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "HP"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "HP Laptop 17-by4xxx"),
+		},
+		.driver_data = (void *)(BIT(QUIRK_DIS_CAP_PCI_ASPM) |
+					BIT(QUIRK_DIS_CAP_LPS_DEEP)),
+	},
 	{
 		.callback = rtw_pci_disable_caps,
 		.ident = "ASUS TUF Gaming A15 FA506II",
-- 
2.56.0

