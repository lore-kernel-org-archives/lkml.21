Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796195952;
	b=DLyrC+5xMrqxoQULJ7dmrDJTlMZhVg/983s30cbT36vhHci8bAhqUP8R1Z1K2za9yKIX
	 nu9rIt3rQwrqa8ILTRxZcwjoy+sacPdPCFELpukl3rTemBo/mZ6tXjTdnPzk3R2nvDDXb
	 WarFeJHBxRsIk2Jo6wPhbM5ct1jSzuhYnyd4DvI3Vbx6jKqkWqOvQkkmp1HGf3ERcvbIQ
	 6DJsX3o038LmA28GaPV0z9s+AlbGCYWHF1wAD802Do5aNw6FrNHdKtTYtzFHiSHJlMFbm
	 7Y34S3YBE+moIBvvNo7lrAo0FrIp3XaF/vUKZhaP5mnZRnoCym10ccr0w87IDSwd8tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SdBbl7r28xpb+hGMjAeA6rP8V27pdWmSy/q1qurRONk=;
	b=WxmHXlT/vTsE0prCDnCt5lroQDTYnCp5hnWBL/Ynlt1pzGLPM1tS4vTZVV5rtEjo3qMS
	 idrCtKoIZjI37Rjh65ID6fUX8xmtl82cHIqlkRKEvpieDDwDw8jEI/sk96NTVMgl6/qTF
	 wtpbTNG9O5nQUV6xoG0fiGSQCr6kNEe4KmibuiNAc/yp+FrebOha1sWMXXX8HiR6urxm7
	 26ezJQ4xQPhnbMMmSn7AXL0oOzyDg7AXqIULgegVG42ZVE3W3iM2Ln7qCF94cwieZU+Hp
	 8wW5SUJQIvF5a56R9xwKh8MogYYR5YEdPNxVmQldDijKndUe48oPO05Ka71P8KObxqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huaqin.corp-partner.google.com;
	spf=pass smtp.mailfrom=huaqin.corp-partner.google.com;
	dkim=pass header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ot9phGiC;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BC2F606A336
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 07:19:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BC2F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=huaqin.corp-partner.google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaqin.corp-partner.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ot9phGiC
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-89d6bd67045so5966396b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 23:19:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707; t=1796195951; x=1796800751; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SdBbl7r28xpb+hGMjAeA6rP8V27pdWmSy/q1qurRONk=;
        b=ot9phGiCrn1sA/QwJX878rfMsijGDc8FyEo5LYjX9bgLCK6Jq0Qppq3o1W31kAr8he
         dpaKpziExaQ2uY6L6CB5MUdvGPe5jgmqCp4jVXSnXoNYI5ThuJFRPIIdm/kWlqHwe21P
         Y8QJQ3zAXZsfjsxyEwcD1CFCXJiQOV1BUC1EV0QGXnDuP8bNhF/Br1pCBV8P44AbgubX
         EcO+PPmp4ejGdwlCPVtHK+8/UcwBfwfJoNWe7xnKRGgC7QMAiyMWwFZY4OttKwXhP2lX
         jWOJDLW2rzZ8lmbNhAnEed5TqDX7Mdi+SFLjDO7hq1jhOshAf7RlcTVyYtGcpUCVJzvY
         QmJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796195951; x=1796800751;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SdBbl7r28xpb+hGMjAeA6rP8V27pdWmSy/q1qurRONk=;
        b=trviCBDCtP8jJhAVm1Y2yMh9SZTQd+qfJyuiXH6DvWEx1VIW7k3SXdqXyGWlnms3r+
         ksyIvcMo+d3LYnMfoUpWQ2Xw5y8OXXKD++geVbOpDZCBCxAIiytT1vH+nmF2ksZFrF9A
         Zgxhd817kyClvMQiAqbEZtm/mUa38yBJr4QQEqxws14LlzoHsxne4BddsiBSQIHRuvRG
         q9Gop/+epjpn+/LGEVuTLCkMmCW2Z4pjWW+P1zI7sV7a+Z/8stok915QfoVY9nt3xqhh
         ZNkVR+75ThM45HESBf00dKrmV9kVjFxyIiZ/JFa4I5sUaYQryUHq8bRdlePORQNtbBcw
         Mzww==
X-Forwarded-Encrypted: i=1; AL+hErEpNYb7AkWKbIu/eqfPFTHYAbNVgaLNyBZ4qeYecRK38294TC+n2zSgJhwu0G4/+z2gsVTeXGNnhftqaT8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8rj34ybTH7b9sg83tAFc1ASfHjx59v/iy0PF0VyFx0eZi3X22k
	5NDlS+LyUQLWECc0YU5EgBpNjAqM4KWgNjEAbPF0CdRd5qUP5ebOB65UL5m7WJ4NV8E=
X-Gm-Gg: AZFdTZegbxB0WXqBUr5sEFSQ1waxplDvKBP3oRe9A+uF6AGFfg8er/8x+MCuwD6CEOu
	QTJaN4XN0qADI2qv/bQIe/FTZzs/wHvVbyIAq3pk3y/cYCk7iakIVVDnpmrnzF9FUgKQPgE0A8s
	C2+dnO5Pr2FgnSLS1RRjiS35AXGj5ZZNL00bYo0OZYMXSrPPLLklyNvnwBeWXhoQkSvaCBMerjC
	nQkq8qSwIRHZdhZmwYrmBp6H2e/axaOKUKGofJ/AQxu2q4e64uJSsWiRsNyYZmjgXDVbExL155a
	CEB4uhFsJbyeqJ2YflG5pYO5+Ew+OyfyEe/NxCb1KnINIvXZB7sje0vGiHssiq+GalH3O+hDbWp
	k8UL63fybB5xmyrI2QDATeYkckkfoZ3CfpV1jQPs6p9DahMvvXjhg92HTxtOub4qTCLVYp0e6Vh
	bWFj3CXUNzeSTKIX+StVzQNPA7Y5BQ4a3DTVhq6cg1B2TdcTPpYSh+5s7TDAXkXj6zHUb3gATAz
	a+bDFvIxrdgi92rrf64/f5LCkr2tPV5OPTgvOXnPORzdK6De5wiWmbApmqb/C+36eHBvW1Q3R57
	iEvlB883ITrYxxCqvUvQMfvuM7zN9O5dVlh+koTR1oYSRnsY2mCxRivs0unnITZ3xKapVjxkWd7
	84hyY
X-Received: by 2002:a05:6a00:ac8:b0:899:529e:dc9d with SMTP id d2e1a72fcca58-8c8792bf45amr27368821b3a.1.1796195950656;
        Tue, 01 Dec 2026 23:19:10 -0800 (PST)
Received: from zhk-cbg100025892.huaqin.com ([103.117.77.128])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873c1cf5bsm21300663b3a.52.2026.12.01.23.19.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:19:10 -0800 (PST)
From: Haikun Zhou <zhouhaikun5@huaqin.corp-partner.google.com>
To: dianders@chromium.org,
	neil.armstrong@linaro.org,
	sam@ravnborg.org
Cc: dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	daniel@ffwll.ch,
	airlied@gmail.com,
	Haikun Zhou <zhouhaikun5@huaqin.corp-partner.google.com>
Subject: [PATCH v1 2/3] drm/panel-edp: Support N122JCA-ENLC1 and MNC207QS3-2 edp panel
Date: Wed,  2 Dec 2026 15:18:13 +0800
Message-Id: <20261202071814.2318525-3-zhouhaikun5@huaqin.corp-partner.google.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202071814.2318525-1-zhouhaikun5@huaqin.corp-partner.google.com>
References: <20261202071814.2318525-1-zhouhaikun5@huaqin.corp-partner.google.com>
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

For CMN-N122JCA-ENLC1 the enable timing required 80ms and pre_unprepare
timing 100ms. For CSW-MNC207QS3-2 the enable timing required 50ms.

CMN N122JCA-ENLC1:
edid-decode (hex):
00 ff ff ff ff ff ff 00 0d ae 4d 12 00 00 00 00
1a 24 01 04 a5 1a 10 78 03 0a f5 9e 5c 52 8b 24
1e 50 54 00 00 00 01 01 01 01 01 01 01 01 01 01
01 01 01 01 01 01 42 3c 80 a0 70 b0 24 40 30 20
a6 00 06 a4 10 00 00 18 00 00 00 fd 00 28 3c 4b
4b 10 01 0a 20 20 20 20 20 20 00 00 00 00 00 00
00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 fc
00 4e 31 32 32 4a 43 41 2d 45 4e 4c 43 31 01 a9

70 20 79 02 00 20 00 0c 44 93 8d 4d 12 00 00 00
00 1a 1a 00 21 00 1d 44 0a 6a 06 80 07 b0 04 80
df e9 5b 26 85 8b 4d b2 1e 02 35 54 00 80 00 80
00 80 12 78 26 00 09 02 00 00 00 00 00 00 00 00
22 00 14 94 5a 02 05 7f 07 9f 00 2f 00 1f 00 af
04 23 00 09 00 05 00 81 00 15 74 1a 00 00 03 01
28 3c 00 00 00 00 00 00 3c 00 00 00 00 8d 00 00
00 00 00 00 00 00 00 00 00 00 00 00 00 00 78 90

CSW MNC207QS3-2:
edid-decode (hex):
00 ff ff ff ff ff ff 00 0e 77 06 12 00 00 00 00
10 24 01 04 a5 1a 10 78 03 8a d5 9c 5e 59 90 25
1b 50 54 00 00 00 01 01 01 01 01 01 01 01 01 01
01 01 01 01 01 01 ae 3f 80 18 71 b0 23 40 30 20
36 00 07 a4 10 00 00 1a 00 00 00 fd 00 28 3c 4b
4b 11 01 0a 20 20 20 20 20 20 00 00 00 fe 00 43
53 4f 54 20 54 39 0a 20 20 20 20 20 00 00 00 fc
00 4d 4e 43 32 30 37 51 53 33 2d 32 0a 20 01 17

70 20 79 02 00 20 00 0c 40 8b f6 06 12 00 00 00
00 10 1a 00 21 00 1d 44 0a 6a 06 80 07 b0 04 80
c7 f9 5d 9a 65 90 5a 22 1b 02 45 54 00 80 00 80
00 80 12 78 26 00 09 02 00 00 00 00 00 00 00 00
22 00 14 cc 7c 02 05 7f 07 17 01 2f 80 1f 00 af
04 22 00 02 00 05 00 81 00 15 74 1a 00 00 03 01
28 3c 00 00 00 00 00 00 3c 00 00 00 00 80 00 00
00 00 00 00 00 00 00 00 00 00 00 00 00 00 51 90

Signed-off-by: Haikun Zhou <zhouhaikun5@huaqin.corp-partner.google.com>
---
 drivers/gpu/drm/panel/panel-edp.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/panel/panel-edp.c b/drivers/gpu/drm/panel/panel-edp.c
index 7c23f34dbe566..8b91cb56f7d37 100644
--- a/drivers/gpu/drm/panel/panel-edp.c
+++ b/drivers/gpu/drm/panel/panel-edp.c
@@ -2208,6 +2208,7 @@ static const struct edp_panel_entry edp_panels[] = {
 	EDP_PANEL_ENTRY('C', 'M', 'N', 0x117a, &delay_200_500_e80_d50, "N116BCL-EAK"),
 	EDP_PANEL_ENTRY('C', 'M', 'N', 0x1247, &delay_200_500_e80_d50, "N120ACA-EA1"),
 	EDP_PANEL_ENTRY('C', 'M', 'N', 0x124c, &delay_200_500_e80_d50, "N122JCA-ENK"),
+	EDP_PANEL_ENTRY('C', 'M', 'N', 0x124d, &delay_200_500_e80_pu100, "N122JCA-ENLC1"),
 	EDP_PANEL_ENTRY('C', 'M', 'N', 0x142b, &delay_200_500_e80_d50, "N140HCA-EAC"),
 	EDP_PANEL_ENTRY('C', 'M', 'N', 0x142e, &delay_200_500_e80_d50, "N140BGA-EA4"),
 	EDP_PANEL_ENTRY('C', 'M', 'N', 0x1441, &delay_200_500_e80_d50, "N140JCA-ELK"),
@@ -2232,6 +2233,7 @@ static const struct edp_panel_entry edp_panels[] = {
 	EDP_PANEL_ENTRY('C', 'S', 'W', 0x110a, &delay_200_500_e50, "PNB601LS1-2"),
 	EDP_PANEL_ENTRY('C', 'S', 'W', 0x110d, &delay_200_500_e50, "MNB601LS1-8"),
 	EDP_PANEL_ENTRY('C', 'S', 'W', 0x1110, &delay_200_500_e50, "PNB601LS1-3"),
+	EDP_PANEL_ENTRY('C', 'S', 'W', 0x1206, &delay_200_500_e50, "MNC207QS3-2"),
 	EDP_PANEL_ENTRY('C', 'S', 'W', 0x143f, &delay_200_500_e50, "MNE007QS3-6"),
 	EDP_PANEL_ENTRY('C', 'S', 'W', 0x1448, &delay_200_500_e50, "MNE007QS3-7"),
 	EDP_PANEL_ENTRY('C', 'S', 'W', 0x144b, &delay_200_500_e80, "MNE001BS1-4"),
-- 
2.34.1

