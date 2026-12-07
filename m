Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796683737;
	b=Iyyr0/++vU5ub3aM4GZjIT7a8bVb0cbqHn7MxC0P4DVYtdNe7mZgnmXG4daqZDcKpVoe
	 V7J76idIYA2+U+ztfNo2QZMEcf0OJIl6z4S99MOBMDJ85EH/9h6m9OJ8Z4C6oD682p3xn
	 ezGjbi5t19zE3SkpE2yaWkzDjgj9BHK0HTJvs/1yPX6F21B+qDpz9ucgfdZe/E19zAnYa
	 X51AlAoPsin0aU4ifX5MrMxlPu2slAQVqs+NL/u0s9W8nfI6C1u+aYzyoNj5HTFARqj2Y
	 KASd8Zv67ZIWfhml2KRo3M9d0wVWlYagSmtABi9BQsp7IpADcaqKxtejzCbk+P3FnnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796683737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=m6Hr+uCK1NfGsHHF5yBorOaPU39I+z8v64S2L5bxuCE=;
	b=qoFnU636P/PC7AOymuy4Lo0JzOBUAa13hhbHxst88uXin17jl+qmmr+FmjpaIbQqJ01y
	 cJehbsH3ReoBMegt+3ru3GAxMFsyLY/g++Ko6iX7fcnkQ9lAMMmD7lTrSRFk07468PIMU
	 k6aZi0Dl4f4P9KIhXLPQFV7JFMgvkmP/SyNn7UOSw4GmtKHMPBFVFa0dukLxoTH6WYIqr
	 D+P2cQ8blamiiRFMUfezdWhGi2XOBquvg0UCN/FLZsefc1lzpA7/mIF6v6wGiR+AGa1wc
	 2NrWFetkH6sqa41HvWclJhf8fSnr98Bm84S10cbrGeX7s2XZoWRbY1KQ+mylwesH+oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k4Ur2LLo;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FDB4606A682
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:48:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FDB4606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k4Ur2LLo
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b589050416so4091402c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:48:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796683737; x=1797288537; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=m6Hr+uCK1NfGsHHF5yBorOaPU39I+z8v64S2L5bxuCE=;
        b=k4Ur2LLoAVETd4hnj8Z+14UeNGcuWBoU5tMhkx9MqTYc+gPUtP+paAayVFibxZR1Y8
         pQenIUL/UyW8GZnTz25S6MFKh0ph37zwOgoMoah6YWN0z995rkdfLDLOg1rfClSd0KZv
         GxCTyJhxWk/EacSvem0ZK+EoA9d1wkxrRUCkI2jIeabIkqeKIONmm9vaNlKXD2VwoANy
         jX5gZgK1yu4Xba113QLvXLBcoeZMhopNnsx6QAmnJ6KtYz9bmjbKVbGQzgcBL3+rUKoP
         GiiLtBGOgNrlwGiNEbk50Dd6GmvuwMmY9uWclZdUs2kIqTbnPkykjbir+LMMolFatWe6
         dmMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796683737; x=1797288537;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m6Hr+uCK1NfGsHHF5yBorOaPU39I+z8v64S2L5bxuCE=;
        b=oCaS5iO6HTbY0jgWhvg525tE9x3mpVOYnMfyViwZDqka2bkuEZkbB+5438DbCnrvsq
         /RJ0ikDwNCo44F1YXMxdr8Ja6NfEe3q5MrxWEjGPV3zp6hCiOQXR8Ct+yZCXi9wLFidO
         ohDcOfRa1W/OWWWNI18qvtGJV4GjiY9pmPV6b/qpPru9voZ/YD/q7jz3a+qpQlMQsizI
         QhazQerf2VCbSzYzYnxQGBjLv0+eUg+d1Ezmq6+b74QV0HBQPd3OAs6sOSaxdpM3Zdk8
         x9usqhq01ZZv8T5VdhwV5Ta8prKUyRbD/QRC42lvz4qkqHUKiAMyD13wNZNgYPgeBITB
         onow==
X-Forwarded-Encrypted: i=1; AL+hErFUoZzu68NveYw79cigmSEGNnHh1tsGk57lSV74vkN5vg5HHBsMdpjpx973JcoMzXlK/rZ/rBodT1Tio78=@vger.kernel.org
X-Gm-Message-State: APuU4Z8XMKMmlOIjHAc63WANNSB4XaWXEivLQcbc6eAbpaa4kpgsKY8o
	PBfSdWD7Gum3qqRTiRccMm3CpHBcIfjpogOULRWGks24Yyi/6MsgW0arNSWOjJuh
X-Gm-Gg: AZFdTZcTOBOzASepUnJYCGjxFfT6DvKgjSUJc0nzWE+TmtqH17citIC5efmJ7ZVAtP0
	xnn5CFYZ8ezr1nUVtNijVSQyD/9YNhaCh++SLlCa4pvQHuNPOB1krDnkNfMYxxUdnqgzMr3Msxr
	EDbG67uSqsHQa3XT1tJrJUnQPgdQkAlVPcN8BLQ6zChB3Ltm/gfUQgQ9naXIUzI7HLS09ao1q+H
	/Cns/1mw9iNCLEi7AME7YynuTJ+pD1oVjF0no2exu3yEdhmy39uWm7i6q+eETudppPq0dmouxBa
	uuyf6gv0dHukxxjlgkt2pE5JpHG3pplsmnhcgA2L5fFXzY4borE5iUdEuCc+iRSLp+WyfFEtqW6
	GQFun6vwYDc6mqtDzYBUoDFnL2yKqxUBJWxQ1oWozL/aFkg7zxre+/5aM2t3EhJvVN79pg48VIb
	AkKdYpqHIjwRx585Gng6BxXsurQnMRYt4QizVewkNgEiT/lAeLgSr3R+MCgwtRDSOwfztB4Swey
	Xif3wfVkMUnWENXrWaoPhYscBNpwktM9Ws2JRXOUeMltiT08T3ESnsU1sGqTDkDaH23Sqt61jpc
	ivGNT1a+fi9Dql2SfYg2Tg==
X-Received: by 2002:a05:7022:6ba0:b0:143:297c:276c with SMTP id a92af1059eb24-1b5d7112baamr17453467c88.33.1796683736485;
        Mon, 07 Dec 2026 14:48:56 -0800 (PST)
Received: from localhost.localdomain ([2804:7f0:bf03:902d::31f])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d64706d3sm37904033c88.13.2026.12.07.14.48.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:48:55 -0800 (PST)
From: Augusto Carneiro <gutoohk@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Luka Gejak <luka.gejak@linux.dev>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Augusto Carneiro <gutoohk@gmail.com>
Subject: [PATCH v2] wifi: rtw88: pci: add quirk for HP Laptop 17-by4xxx
Date: Mon,  7 Dec 2026 19:47:55 -0300
Message-ID: <20261207224755.76296-1-gutoohk@gmail.com>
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

On the HP Laptop 17-by4xxx (board 881B) with an RTL8821CE, the firmware
repeatedly fails to leave deep LPS, logging the following every 2-4
seconds:

  rtw88_8821ce 0000:01:00.0: firmware failed to leave lps state

Each failure can briefly stall traffic, which hurts real-time traffic
such as video calls. On the affected machine about 19,000 of these
messages were logged in 24 hours, with good signal (-37 dBm on 5 GHz).

Setting rtw88_core.disable_lps_deep=y alone makes the errors stop;
disabling ASPM is not needed. Add a DMI quirk that disables deep LPS on
this model, matching on the board name as well so that other SKUs on
the same board are covered.

Tested on an HP Laptop 17-by4xxx (SKU 568B7UA#ABA, board 881B,
RTL8821CE, firmware 24.11.0) running 7.2.11:
 - default settings: about 288 messages per hour
 - stock driver with rtw88_core.disable_lps_deep=y: no messages in
   60 minutes of active use
 - this patch with no module options: disable_lps_deep reads Y and
   disable_aspm reads N after probe, and no messages in 20 minutes

The problem was diagnosed and this patch prepared with the help of an
AI coding assistant (Claude Code with Claude Opus 5.5); the submitter
reviewed and tested it.

Signed-off-by: Augusto Carneiro <gutoohk@gmail.com>
---

Notes:
    v2:
     - Disable only deep LPS; drop the ASPM quirk, which testing showed is
       not needed (Luka Gejak)
     - Also match DMI_BOARD_NAME "881B" (Luka Gejak, Ping-Ke Shih)
    
    v1: https://lore.kernel.org/linux-wireless/20261204233611.3062683-1-gutoohk@gmail.com/

 drivers/net/wireless/realtek/rtw88/pci.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw88/pci.c b/drivers/net/wireless/realtek/rtw88/pci.c
index d612a6b3a..4eba5f5fb 100644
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
+			DMI_MATCH(DMI_BOARD_NAME, "881B"),
+		},
+		.driver_data = (void *)BIT(QUIRK_DIS_CAP_LPS_DEEP),
+	},
 	{
 		.callback = rtw_pci_disable_caps,
 		.ident = "ASUS TUF Gaming A15 FA506II",
-- 
2.56.0

