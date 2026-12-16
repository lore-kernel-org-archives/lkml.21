Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442651;
	b=i9cv6v84a1aN+TAQDG26iMuKCCDpOYt6W5P/Sa34sAgLUfn08c/p8RDfZz0KdMQoL/Im
	 OziPAFbckPw1RhJtYdjuBN7TTGFWbOBViJqRLURA4wvRPgjOjgIPwxzHQrH7D+WBWvJs+
	 pzCm6p9qvZXQJIP2sqAggRL04ZI02YQm1jSKOmDjKVV50jLGrG9FKw6gTcO0K0hRORDly
	 HBjFvUlKZZm22sCqYxTxaws4EQHyrKB1TVTN63Ws5m76HkRc89lg8TJbcrZ34vpQNP4aK
	 tAA97ZavW/eY/2StqGNO4PLOvIMEqld0MuPE+XmoTvF+/2s7zQ+Kno7b0gnTODYzdTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=chLzHKaWjixdiJitCS0j/5K4sZyVgtD5rTC90615lA0=;
	b=K12Zi3C07ppUcRqevAlttp0/TFsb9i2vjHZ8z7I9a3JwrCVK4whR6VOwPU5QKwIweugD
	 QClY8A2YlUc1ryTZ2Sct9+Yq2pPYXKTkC4rwBqjtI7UWixMIrLzAHGkjsYDspwFxtO9Yn
	 18jeWRdRO+tc9XiYJ7rEMWl4zReVH7fN8/S5IFKwXK7EHZrM1dipbxVs+pPfC4x7PZNDz
	 Ubv42IIYWsXtBavc/m6hf6+au28nPl36EWbAyUkUpkekc7TX4bju5qfyDHHTDz/C9JMjV
	 X3gTlGdWQxEribvtbeOFCdHqhIIDlriGnsiY8o7lG5VFMaIkJoz4piSx5SB5u4lYDHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cXpEIaaZ;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E75C0606A326
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:37:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E75C0606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cXpEIaaZ
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d5df1f13so1843854c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:37:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797442650; x=1798047450; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=chLzHKaWjixdiJitCS0j/5K4sZyVgtD5rTC90615lA0=;
        b=cXpEIaaZaBFutldVCZw4m6Xu6aLvEDH0c4YmY9+Hxvdt3++Y/nwUYlQIVXrEiUTXb3
         fBrdauLlRdX1L/f8bvl4nf17hbISnP+NI3bje1MSXL32R0Utv+Y0sIi2cEHpJ0J+Y1fN
         e7oTRudO/m6vYijeBUNEwwyG09OL4BBz4B6e/b5HgLf2TZKWPAFpS9mmCLT1TVSG1AgC
         t3IfuF3mw7T768VPPtR5xQd/qsuwNjxPXhwnZMPC2Ly2zl1s3g0gqTHIH5o6WdouDOoO
         VFLdTfcSf2xq/tAwasTfC7AzC/WDiJdO9ojlmg1CiBo0ida7gKb54j1ZUzSvT3/FtBND
         htWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442650; x=1798047450;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=chLzHKaWjixdiJitCS0j/5K4sZyVgtD5rTC90615lA0=;
        b=NSlwNcvABdiXa+QTPOR7YSPiavtb5FgW0xM8PKT/O7mqejS4hQmsIYgLfPLijXDULn
         JO8ot8N39DvURjkv2ktsb0MvKb7sDTjn4YF47QC85WO/fpwLtWdq2NBoTYkkQxq0yxNJ
         BMv1b9ymgzZH2lu5DR/E8QltqUrE+GftOWlLdhJNgwt5+wwtrNNvbZU6/NY20sKHqNWh
         g/QsP5nImiBoqXj8wVr+fCIsSNQ/6Bmv1z/9hrnyDPO4StCyqEF+ZhbyXms6uWR3WgJE
         IzWjlJwptD/qmbDdaL0IE6r50wzR2WkNZ2ZzjTgELGKkDjz5QVfflhThIOPo9CDQ/CNG
         MrkQ==
X-Forwarded-Encrypted: i=1; AL+hErFNWEAABptvXFgN50o5fOpDUEMJXPVHuqlNO7YdPVoT46M4HDeVtCbBggjVeZLT7dsOcCCSj1wiccx6sBU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHu5gO73JIMgBjtkS+1Vu1dC65dgE65HsgYttYJowpMsHYmDDmV
	4OFRR1/bqmicYYBWeUmcERTv4V/qgRYc6VRadYsrZZEMwsjgt5n3vFurMu8LNFwk
X-Gm-Gg: AZFdTZcwSNEcWaMzJ/hNqRn+6Q3ph2dg7WVls2JpD0FIJOUYnRPbnAI6S09NZSE0SJj
	SyfY71iwUa+jXgC2uysFczGTSS2ZZTtFJMKSOi34zRWDYHA0b+JP9JoQ6XSfiXact4QXO65yeNF
	Sfu4o+JsgBGZaaFnmtOz/iGgB3lCqh2Ki4i4nlij0UHsHVI/fL7OT+pokxHU1EqxG22wCoToIV9
	hRPkLpenf6I3NWMJbvVKdMJakxvQFrcgLJS+0lTYv4f6hzoP4RIzf7wFAHGekCvb7DzAQQp3sPH
	AdNK06C+Kn3f4Vae1ZbmKpHzyrXu+IFT0xcYMFsDnEQAq7uMG+aLW7kc0mVFypUyhcFpOf8ZvWt
	4gVtj4Hr7iy73sk73RroslT9EMENarWnYifCuwuzS+Vkm5qFUJ+tVklnGJFo+xaaJtUI9hg6k82
	mdNPRiNskuJ6iA1BWQY7wDwJntKyvxLS5falmGPGhDyJjl/fLeIFgqmRZTUFAXTN0s2MOFr/L1o
	2KZJas5HI2SvNvx0Lw2NklC5ef3p02ASzg/zI4Eg/jyGm00Ev2YtcOukuyTrwG8gXOzPMX66UBB
	+n0OYwuJrp0GeWTn2swrIrLTthCNLonNidZ8IF/FfFurKqfHJncgbA9i6/y/of/Jf5K0sCaROHD
	wVMbD4FiU4kfaUiHvRKeBs4UDepZIdw==
X-Received: by 2002:a05:7022:b154:20b0:1b5:5a87:5862 with SMTP id a92af1059eb24-1b85922e485mr3141982c88.21.1797442650026;
        Wed, 16 Dec 2026 09:37:30 -0800 (PST)
Received: from LAPTOP-7QFHI5BH.localdomain (p1188144-ipoe.ipoe.ocn.ne.jp. [122.26.33.143])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm12239515c88.1.2026.12.16.09.37.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:37:29 -0800 (PST)
From: Minase Ray <nemu1.2500.o.o@gmail.com>
Date: Thu, 17 Dec 2026 02:37:20 +0900
Subject: [PATCH 2/3] pinctrl: mediatek: mt7981: Fix names of wm_aice groups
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
Message-Id: <20261217-mt7981-wm-aice-v1-2-f98ec6b99943@gmail.com>
References: <20261217-mt7981-wm-aice-v1-0-f98ec6b99943@gmail.com>
In-Reply-To: <20261217-mt7981-wm-aice-v1-0-f98ec6b99943@gmail.com>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Daniel Golle <daniel@makrotopia.org>, Sean Wang <sean.wang@kernel.org>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Minase Ray <nemu1.2500.o.o@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797442639; l=1669;
 i=nemu1.2500.o.o@gmail.com; s=20261215; h=from:subject:message-id;
 bh=gTCjk2lxPyhXuvSG8Ep+ckb42t8mSp0FuGuQsFO8YhI=;
 b=/mz39SZb/7xRpzvk9/sgu93rGdfcdCvOGh2SalyRr9/idWHrsBoc2aqbq1jfk1Wxu5MgKtTkl
 h9OSGtWd5qRBV5kna3CPS0/WGUSlO0VWOikTDbGqiEB3b8WmZVF8Gmc
X-Developer-Key: i=nemu1.2500.o.o@gmail.com; a=ed25519;
 pk=9wd0CUTSeF6wZ8XfZxKudI3ko8o+Fe2XFmlv3pc3Q4M=

The groups are registered as wm_aice1 and wm_aice2, but the wa_aice
function lists them as wm_aice1_1 and wm_aice1_2. The pinctrl core needs
the name in both places, so neither spelling works and these pins cannot
be switched to the function.

Use the registered names in the function.

No in-kernel devicetree uses these groups.

Found by code inspection with the help of Claude Code, which also
drafted the fix and this message. Compile tested only.

Fixes: 6c83b2d94fcc ("pinctrl: add mt7981 pinctrl driver")
Cc: stable@vger.kernel.org
Signed-off-by: Minase Ray <nemu1.2500.o.o@gmail.com>
---
 drivers/pinctrl/mediatek/pinctrl-mt7981.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pinctrl/mediatek/pinctrl-mt7981.c b/drivers/pinctrl/mediatek/pinctrl-mt7981.c
index 62fec9094..4d82c7848 100644
--- a/drivers/pinctrl/mediatek/pinctrl-mt7981.c
+++ b/drivers/pinctrl/mediatek/pinctrl-mt7981.c
@@ -950,8 +950,8 @@ static const struct group_desc mt7981_groups[] = {
 /* Joint those groups owning the same capability in user point of view which
  * allows that people tend to use through the device tree.
  */
-static const char *mt7981_wa_aice_groups[] = { "wa_aice1", "wa_aice2", "wm_aice1_1",
-	"wa_aice3", "wm_aice1_2", };
+static const char *mt7981_wa_aice_groups[] = { "wa_aice1", "wa_aice2", "wm_aice1",
+	"wa_aice3", "wm_aice2", };
 static const char *mt7981_uart_groups[] = { "net_wo0_uart_txd_0", "net_wo0_uart_txd_1",
 	"net_wo0_uart_txd_2", "uart0", "uart1_0", "uart1_1", "uart1_2", "uart1_3", "uart2_0",
 	"uart2_0_tx_rx", "uart2_1", "wm_uart_0", "wm_aurt_1", "wm_aurt_2", };

-- 
2.53.0

