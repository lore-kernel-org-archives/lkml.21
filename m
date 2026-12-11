Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993539;
	b=wSjhBjtGJyqUFTvhKBFzWvEJxhK0K68QY4EADdsz0bHVsv2c0KWCD67LHIvQgpEGpWKP
	 p6Ag/twTeIcPQydBwg041s9QTPPwTNruxB22TatMlu5kUpZWqRGtQ1uFWgg0uWY8PSpb4
	 ZsLN0De34hVEEDFCCHstgqLS0rauUFGlQUGe4xJZ+PQxQwzPMDqhWO5GYyuFTqpfd1YQB
	 bw4aPza8BbtadtIJazNWh6A4UVk3sMgrxoAfR4vH4UIsS8H3V1Z2fcpfB4olvKBWvOwJf
	 QgmXNevYa7mGXuktCWj6De86btmzchKlH9DLfyJ/pUg34FumImfntJ1ibtpg0xblfRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aA0T9bFvkpYP8FnjBVFuhMcc0HBFjt4Uv09ysxltu/U=;
	b=xXnmObJK8HZSRYNnQSV30oFI2Ere/0Vhop6WsSIXjmUSfptgbVfKceoTrNH566/HocT2
	 YbXyyC4tu99maN9ucfunacgj4GNmq8vpeelRXGppQduIgjfZRyG+NOJFWzo0S7ikAQ4Cy
	 zzgPw6tVEB3gdeJ79L1iqOaGavEinTyGb4ewf7mxeZLmrkrT9Hry3hSGpTTEQxDpEnabq
	 Xd61b1fk7xAhxE8xTr9mvgsHHHKIsNuM292aHdDxsz+KHnL10A0sda9SejRuSyzVvT/L/
	 jibhJIuJ5SRRXA7i0GsjQVtx5MU2YgNy/T6a9NJv9USi2rotdrjpzgak7vUF2DLImfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CKAEOJN5;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64FD0606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:52:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64FD0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CKAEOJN5
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38747f42472so1276521eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:52:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796993538; x=1797598338; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aA0T9bFvkpYP8FnjBVFuhMcc0HBFjt4Uv09ysxltu/U=;
        b=CKAEOJN5GwHrQ9c2zcUsMDLPAJ2N8H0HtpYlv/1ciPGhX6vUvxLl7Z89K6l+Wx1pYa
         m50O5k+7wh1RNeLfVgHHYn2/tqdp+8re8X8FUlI1y+Q3bsLXivuh70P5P6X01HeD100K
         71Txkogq9qeXb1ch6lfCPWum94//koPZ79o86L37VjhLr418XjGiGWSAtN3gQF0VNjDc
         P1sZbcCfV4n/zi3QOXiUKestbqNYve0KPIetWnuP4LewPbCzbv0jnxvhUNfwO4FDEA0G
         2POYiEBguN6ErenpqBSQI0nHYt2D1F5B7ylMKda65sVEnR6UuOaLsaJmZf4e8YqgYxEn
         gAMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993538; x=1797598338;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aA0T9bFvkpYP8FnjBVFuhMcc0HBFjt4Uv09ysxltu/U=;
        b=XVxCW429BSIzZxmk5LkZBvjLs+/3x7XhqFX1V5N2vdx29HDih6ELK06//9mSVWj76W
         avVF+6VxmW1mmtY70eWvAdan/mkNRlsZTETlnfi3dX0cVr3aEz6aNi0nocA+U37acajw
         uUYGqWzxoITo5Jk44Wf/rjp/HLY2i/H1RaFjWqi/bNN+z6CqMtepzYjZx1MrhokGT9Rh
         0mQW8SD09R2+lRSVcYq2bNdio+xLv+7jpPGLIFvvLM2TFo/QtPWMLz+zBONBLKY6BYQg
         5fBTwRLR3nwZZoxIxtFAr4cOezYN2F6ElWSVBLAUVvrO7FPYrPrDo78WtDd6O6sILRTY
         yumQ==
X-Forwarded-Encrypted: i=1; AL+hErFOpsqhlwePPMdPTbQ1DgyckZYtgj2U1H6d/bSh2jZqDsaTKLzNBBY1IW9GOjKmFNOdbTk+SqZ6PCPBmLY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0Ikm5iwpqSabHcLH729HKqbgSr9E6ke5KichbKtoFIJEcC5rN
	qt2Z/aWFbksAx9LK6IPNHMfZhEXHp+4+UKWvtOAq2my7FBiklFQCvYyJ
X-Gm-Gg: AZFdTZeP8W29SsQE1eAugj160hAWaeG9XO8kg8IztLSmXeI34GEUSYPyK8uN3sF5yDg
	mXCqrw6c3JBV8LHrK+o40EH3p7QrMwnkVoydHI795eB1NHC5j3m+F8UVGMTh/Kmv5izewJqVzs+
	0Hn0NbwM5aFTDIGgVBnNUqWuv7xTpTe7kGzy8bGRSSFKjUqYP/hPnA7BcrATRQau5zBxBUgfQUV
	hEuxiiB1/dhX/FPCXwroVEtMeegf4DeBbt9/03B1hltVctp4JdgdgaWQDIzno3k4Xdfz1SHbH9K
	upH0NTyL+OuSSao20G0ytdReDbV1XMBSyNS0lDnSnIz+sopzkg+zh0cUU3EDQ2slQUtlOFfeXek
	tcdjPTsJn0LTl1f45rB7WHLoI76MwHhEun1ybC5JwgQe9oIexbVPNWysrXSv8vEy14Ait7/hk7z
	wyzdWwkjh3tbcEhH+AQZNHcFNIEOqoIzM+1mNoDVyXW3qPjP6n2t9gs5Yjq1XnwkqQ71qsefp6p
	I950H6w0WFnih3JGCoiefRMcJzpJcr5TcqpDM2eIg3ib+Gjoj+kaCNSKx6P7lEk0bQUXYM3P6a0
	fuQL9H2NeTQ5Oc7M6VNPs0Wm3/lZzBiQxjMLr/CgY8TxdGO8gh/9VVh8oLi4ENp4VML50p8+FX+
	dGGSPIdZiQLWYIKpRQhuimNxSJOkB7yWOhalazNmviWTQ
X-Received: by 2002:a05:693c:41c1:10b0:389:eacf:dc26 with SMTP id 5a478bee46e88-389eacfdd57mr769981eec.36.1796993537336;
        Fri, 11 Dec 2026 04:52:17 -0800 (PST)
Received: from localhost.localdomain ([2804:7f0:b101:e75a:68b3:965b:6ae8:f2fd])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77bd117sm7794739eec.26.2026.12.11.04.52.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 04:52:17 -0800 (PST)
From: Joas Antonio dos Santos <joasantonio108@gmail.com>
To: chunkeey@googlemail.com
Cc: Joas Antonio dos Santos <joasantonio108@gmail.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] wifi: p54: bound Longbow calibration copies in p54_scan()
Date: Fri, 11 Dec 2026 09:52:13 -0300
Message-Id: <20261211125213.14026-1-joasantonio108@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

On Longbow front ends p54_scan() copies one power-limit entry and one
calibration curve entry into the scan command body with

	memcpy(&body->longbow.power_limits, ..., output_limit->entry_size);
	memcpy(&body->longbow.curve_data, ..., curve_data->entry_size);

Both sizes come from the device EEPROM. A PDR_PRISM_PA_CAL_CURVE_DATA
record sets curve_data->entry_size from points_per_channel (up to
2 + 255 * 8 bytes), and the _CUSTOM variants of both records take
entry_size directly from the record through p54_convert_db(). Neither
size is checked against the scan body, which is only 260 bytes for
Longbow (224 bytes from curve_data onward plus 12 trailing). The skb is
allocated for that body, so a crafted EEPROM read back from a malicious
or broken p54 device makes the copy run past the end of the skb data and
corrupt the slab, as soon as the interface is brought up and the first
channel is set.

Reject entries that do not fit in the Longbow scan body, the same way a
missing calibration entry for the channel is handled. The check keeps
the existing copy length, so valid EEPROMs (226-byte curve entries,
small power-limit entries) are not affected.

Fixes: 6917f506a03b ("p54: longbow frontend support")
Cc: stable@vger.kernel.org
Signed-off-by: Joas Antonio dos Santos <joasantonio108@gmail.com>
---
 drivers/net/wireless/intersil/p54/fwio.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/net/wireless/intersil/p54/fwio.c b/drivers/net/wireless/intersil/p54/fwio.c
index f028a7bfa7345..43b3f7e0be3bb 100644
--- a/drivers/net/wireless/intersil/p54/fwio.c
+++ b/drivers/net/wireless/intersil/p54/fwio.c
@@ -475,6 +475,10 @@ int p54_scan(struct p54_common *priv, u16 mode, u16 dwell)
 			continue;
 
 		if (priv->rxhw == PDR_SYNTH_FRONTEND_LONGBOW) {
+			if (priv->output_limit->entry_size >
+			    sizeof(body->longbow))
+				goto err;
+
 			memcpy(&body->longbow.power_limits,
 			       (void *) entry_freq + sizeof(__le16),
 			       priv->output_limit->entry_size);
@@ -505,6 +509,11 @@ int p54_scan(struct p54_common *priv, u16 mode, u16 dwell)
 		}
 
 		if (priv->rxhw == PDR_SYNTH_FRONTEND_LONGBOW) {
+			if (priv->curve_data->entry_size >
+			    sizeof(body->longbow) -
+			    offsetof(struct p54_scan_body_longbow, curve_data))
+				goto err;
+
 			memcpy(&body->longbow.curve_data,
 				entry + sizeof(__le16),
 				priv->curve_data->entry_size);
-- 
2.39.5 (Apple Git-154)

