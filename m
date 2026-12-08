Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796703690;
	b=i+2lTvVr7fcwgP2yAa3CklJO3+sKx4J1y9TmqkXI2jxmdvMVQzbgGuhEZwqTfzKeBzCm
	 uVkW4cIicvIVErhWAq2r2jtPvisRTpl/UiGGBfb0WXMvPxN42hei50Mx6OXJaD4ugG9ju
	 fOWulFK1636YUHPv8gPiu0I1hAodfLmF0m3IXR04FYncec2uZtvHNeFsbk+tSIGze+gkU
	 yqgRIqlGSVuG8hwuEabrYaWMi/rR9wSyzTWvGGhUfv9dCFMrs52wkT87QoV3TofL/7LJo
	 oWQo2tjmzQoU3itsM4oVNZhfB8xT6peJgV1/42ZpGHpNFMERw0c3z1WK8Ip1fDR1yVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703690;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=RkESIbARzqtCqoUprKLWUsZSMyMrkCEAuabAwZSMSIQ=;
	b=gXAUR5LiL19q9yGEbBANOIAkVS8/8nc4WSHtRYypwhu2ISG2JxL5q2VgC25m9swil0OO
	 EYrn/aXBGvnNV7BE+Ad/DYwnkGkX7EZiStCahHde5W0gGIRDDlpZ9JQzkxG4RyKyE7viW
	 pG2LViOk/wwPLOrM/Y5lvmjln2Zk6Rv97M3JUoQJ67qmIfiQ7Ippk6vmYO04GjMVi3CvC
	 saolVrEKbg4BgRrAsjPKvSFHy22qRa9AoC0NpbovCTLkEfxaTyHmJy843wpUdUS28MqXG
	 zIk6Pl8Xr3rjlgviM7p3kjfPuMPIx+LH4fkVBS6hT7+Xi7JvZjZP22lnUG6jR8PVntw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m54IUAFC;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 713FE606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 04:21:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 713FE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m54IUAFC
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so1073032b3a.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 20:21:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796703690; x=1797308490; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RkESIbARzqtCqoUprKLWUsZSMyMrkCEAuabAwZSMSIQ=;
        b=m54IUAFC9Is9RImf1CuSd+DORv1kt5v8LxdRbE/rs/bxtWRD9VK2nRf3l0IDC1C8yb
         pP1JhRv78Wb3oKQ2eoa8MTj59JFdRApsTWbXS5Kjqf6i2XS2O35ApX8avnYj+p7enOxk
         DqcInbN5FQmQBWMr4s50W/JOe++Rny5hu3Q9Umlj/zuzkICeHkDZ8hy3f4vLwW8ADRoK
         8PdQgg1WcHVl19NxNwhYoaH9+FRBOfzW6DBUFSE2RRj8UkjMcNE9TnJay2/diovzjlcX
         qOPSSkzxM2AEzz4V+/sjSx9oH+pfsVPnrntkqDvaI8yr4B0NGOj9mRlF0ffP83RVoyGU
         H3Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796703690; x=1797308490;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RkESIbARzqtCqoUprKLWUsZSMyMrkCEAuabAwZSMSIQ=;
        b=MYrtpQgcHPTwruGbScOHwQCVb8vBegzMVhzFKFCDcQWfxKgPCEkjqCKhvZa6AalkPr
         KhOJJPgGhIK6vcbNCpyffS9xuKzAtmA8ERlDHGqJO8Db6gGAUPlO1RN2fYzOstViSGbq
         psqnyp29Zr73qZHpIHUhpADorAIMmmD5F5qcDPsOebk7mqWf8QlTDu7zm0UWd09qrwW0
         +MRBJ4ygr3Wu8q5esgesm6RIYMHj38o0wosjeYvQXhzL2g0so66AcMp5zSsUw7CIYkuO
         cSu7KPyxVJQCMsHkCO/Fxy0XDDiZGQCFOiOxlsyWvYeP4PdPPIF33xNyF0sGLTvgC8/d
         Ms0g==
X-Forwarded-Encrypted: i=1; AL+hErG6NQlNj6FQLCU0sBoaAV1YknORZesgCwWRs6YYhOp5FxPPKjwS2Nc0GIl5jXqjLLkXUFrtGFTbK/q2qMw=@vger.kernel.org
X-Gm-Message-State: AB4q+uELWVxa70x7OzlutxL7eeCKeCwr8DmbubzmP3PSnFsaDp/82Sz1
	fymVQ4caXQiLCzQamBbznw3KBERfl2J3E38rAIp6hlaHcD1Avq9eFaRu
X-Gm-Gg: AZFdTZc+CMYCEuRkIvIYTHnhno8UNqqTst1hi+AArl+7VTYffdidSaY4lcggtDjHiAf
	4gk5BTwNfwNn/jLWhLz59NzHJJEhCbbxvRkDVQT4G6QBaKXTOI4671KP7YRykl7tKCHAGiESHAp
	nY4sNunozkA/Ysz5VABtWuDpdnttpaMccxrwJwt0QM34YYrRYOGUtuEaDSX7P+3lyTjptqccjc9
	bgj/1crHudo1FBqkzUhCybzwQUAkIRABAmIzzLvkTevy7Wqkmu+EaTHm/CQZa3AFpvtZPJeB4MB
	Q2vIFutQGqoAvU0Dx/n6Zrq/e9ut9wLRkeWrUT4H5L5AD2xbXfUjrmQAcbGvgWkMFZEFo6RtD2x
	bGoG5jBTgJD2wxZ+OuywAS/y4ewB1Zl2dGozAioj+9KHBR/tfROX+dXGG0L9Kitz+oLOmYy71mI
	TbjnOM2L7SBPAn3FFM0jTRf65pPMIQ8nyGPIZmQiKh2o9D/Qn7TQYptXbit1tf/L/YNyUkUoe5o
	QC0XcIzHFtF64l88w0usAfY8PK0MPEIg4rRV2uDaUuUPXZ2/oNgqg5uDinf5teZiHBfuMJ1eaZf
	fhkplppTP9kBMqkNiyfy0nZlluX2Jqz13Hya8A2w
X-Received: by 2002:a17:90b:35c1:b0:3b5:a3:4425 with SMTP id 98e67ed59e1d1-3b5e067eb26mr10582075a91.42.1796703689701;
        Mon, 07 Dec 2026 20:21:29 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f26daf8sm746608a91.0.2026.12.07.20.21.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 20:21:29 -0800 (PST)
Subject: [PATCH v2] wifi: rtw89: coex: map DB_MCC to 25G_MCC when BT is bound
 to 2.4GHz
From: Alex Guo <alexguo1023@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: DeanKu <ku920601@realtek.com>, linux-wireless@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Tue, 08 Dec 2026 04:21:23 +0000
Message-ID: <179670368396.1336138.9806700343789773348@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

_run_coex() translates the Wi-Fi link mode (btc_wl_link_mode_v1) into
the old v0 link mode that selects the coex action. The branch taken when
the BT RF band binding (dm.tdd_bind.rf_band) is BIT(RTW89_BAND_2G)
handles STA, AP, GO, GC, SCC and SB_MCC, but not BTC_WLINK_DB_MCC, which
falls through to BTC_WLINK_V0_OTHER.

The binding is decided by the bands BT is active on, so it can be
2.4GHz only while Wi-Fi does dual-band MCC:

- With two non-MLD roles on one HW band whose channels are on 2.4GHz and
  5GHz (RTW89_MR_CTX2_2GHZ_5GHZ), _update_wl_link_mode() sets
  link_mode[hw_band] to BTC_WLINK_DB_MCC.

- If BT only has 2.4GHz links, _set_bind_info() gets b5g_score == 0, so
  it sets rf_band to BIT(BTC_BT_B2G) and takes wl_link_mode from
  link_mode[RTW89_MAC_0], which is BTC_WLINK_DB_MCC.

Map BTC_WLINK_DB_MCC to BTC_WLINK_V0_25G_MCC, as the no-binding branch
of the same function and _sync_wl_link_mode_v0() already do.

Fixes: af7f59e8e876 ("wifi: rtw89: coex: Add Wi-Fi role info version 10")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Changes in v2:
    - Explain how a 2.4GHz-only BT binding meets BTC_WLINK_DB_MCC
      (Ping-Ke Shih).
    - Send with a proper mail tool; v1 had its whitespace damaged by my mail
      client.
    - v1: https://lore.kernel.org/r/CAAi4Z-fnUn4d-XgiRNw7r1V-pz9k6t6n4_LwhH2CewLaPUHf4A@mail.gmail.com
    
    If BTC_WLINK_V0_OTHER is the intended policy for this combination,
    please drop the patch.

 drivers/net/wireless/realtek/rtw89/coex.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw89/coex.c b/drivers/net/wireless/realtek/rtw89/coex.c
index 61e8b601ca34..f41476686199 100644
--- a/drivers/net/wireless/realtek/rtw89/coex.c
+++ b/drivers/net/wireless/realtek/rtw89/coex.c
@@ -9277,6 +9277,9 @@ void _run_coex(struct rtw89_dev *rtwdev, enum btc_reason_and_action reason)
 		case BTC_WLINK_SB_MCC:
 			mode_v0 = BTC_WLINK_V0_2G_MCC;
 			break;
+		case BTC_WLINK_DB_MCC:
+			mode_v0 = BTC_WLINK_V0_25G_MCC;
+			break;
 		default:
 			mode_v0 = BTC_WLINK_V0_OTHER;
 			break;
-- 
2.43.0

