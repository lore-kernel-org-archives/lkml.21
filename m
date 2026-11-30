Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028033;
	b=ZgGhDIQfUhIKysqxl+OrqBgjEL/jEqMz5mE9GPtQLNLk8xbBqCdgKcZ/qZfBOCSQQPtF
	 QnFQfUu81Ks7+G3NJq5+sQvqSGmryeyklbPPyEnuLa2+etaZlsrhn7Tsl6EgW9YFa3jzX
	 bJpD+ZIJdCLKi/36rfKNJti4uf+Jfpqh01UhFZltfeiWPvkG9CTdi017W7aTIx234EkTD
	 uxmRR4m2jF3Ok0S0Elc9M8vp6VWwHJ14YW4rYBSHFtDwVuhuTGkvoTdiQCYKAa8AGccRk
	 TZHpFRxELZ3Sr3N5j1/YeAsbHGKFcxhCQ5KkPsRdW9ak6t2DhhkEWRWiso38ujkW5lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WGdN+e7EPJ6d6AV7GGuPyBR+FrNOxTTRpCC/UT92PAk=;
	b=nc6Dk5WTbKeRvb+2silWY1aIpm/76AxX+/f6mXB2DLsj1wdIUdc3pcZTH9WjajbloBvl
	 PC1FGisegRaC0iNbsQ5fyOf9l+VSyw7cflB2ICGmUCOXr89jL+rJisvEh9K6/MOKlLcTz
	 dHF8dEkMyKEvLw3RwUva/CwBz3a2XzNAYLd5HDPTfstvTOM6PaNtEutGoDFpbc4cklFRh
	 gR80F4pV1jR/2tdN01a4mDN4LKnii97FZjx+F8wOKndJVKU1xzkSfSDiUphvt3D/ldrze
	 14ytqvo1cfw0rEtZNf32B0og0dPcE/0btIHmPvfz6zt+J0/e4emDKsYufCB6YUkDSKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huaqin.corp-partner.google.com;
	spf=pass smtp.mailfrom=huaqin.corp-partner.google.com;
	dkim=pass header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mu5IrMBf;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F5BF606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:40:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F5BF606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=huaqin.corp-partner.google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaqin.corp-partner.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mu5IrMBf
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3ac78f4c10bso4460919a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 00:40:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707; t=1796028032; x=1796632832; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WGdN+e7EPJ6d6AV7GGuPyBR+FrNOxTTRpCC/UT92PAk=;
        b=mu5IrMBfdM3jI5PR1hQIqCx/5ZJKlWM/sGk08tUUtm8q/4sJgoOd6W3OszdITLLtOC
         qi/RGSJc8QopVivQZHtHAgxB8Po4YZqyKcJidjtiXHxYhYVJI/tAw5ltEMPNmaZ91AST
         C+abRnv8LMy0qthzJW+0DhC2MjFpUjBvKWLNMzt5bgdtOBewX5xxhLj38dhyUwNGQcxa
         jN3bkTp+vcW885t+TMp1NzXiy8C8JAIiOGLV80lQF3qiTaJfcU8b+/Sk+3blJpxjcI14
         DAVrcIqEnGjEmZhizDK6f5UyyjlEMNDmcb0KobY0/TU/6wNJqtC/ZPNYTllvPiyw7ZDq
         s2EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028032; x=1796632832;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WGdN+e7EPJ6d6AV7GGuPyBR+FrNOxTTRpCC/UT92PAk=;
        b=SKhHpUPUNAUlIO+em9+1OlCJeQLBiuHBV8pPCURQze14q2LNS+V/q/tv7d5dqL+1Oi
         eecypLJDMyGV6W8jRCMvIdddCydOY9Snnd2G0hNuHtV06IrBFkIwx6dK/Xqp8a1ZYpNS
         VxztIgRnn/SOK7hNCIywn8SjQg6qm1UZDsk9868OBfgXgbPuV2eTi4tD2rO59jez+mgc
         tHGB8R3ygnoVi+V4xGGLdh08XQMDj/XOld1FlsXdoqsI9ES7JEkVPRcQhPNjADWGMhmX
         3s+r31Ui2hPg2Z7H0n76LeQMB0VjY0RIVE3xMt77IRTrrWpKma9QzHoJuykPW1wlVdus
         73WA==
X-Forwarded-Encrypted: i=1; AL+hErFLjtcNPq3x8J9KtCUI2mkyoHfBVPwoVicabA8hZyF/GbqxjlBhMuhSnp/O+TxxBygRnj77nZYTfxGPrpU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/fGnHG2eQmiQrqlXhuAD5xtsUOItrAXA7clzzkTCinKnTXYywD
	mAQmnw5mT7QCT4vsueH4acfbEI6t2yxk1btMStysgaJWknpDkf5Jyyh/CLcTJvenems=
X-Gm-Gg: AZFdTZcgCJlGJXcO4VDgMp865q9mhWtov10YhjvEHlbJk/a9CI19ujrc1ltNJraYg+r
	fU9DlSUyLdUt2I5Ct3l5NLabd2qO6pL8ouOXbYBISYo980CttgVFdXXrWyV/6Fv2XExFAXbXzAg
	hk1hTgI7KXSMgCZs8t4Nlkb0ZG1qswkpUQsRUpeYxFHBKG/UUZ4mtbXZyv06yvll4BE1JtWswFY
	jQ+bxKcp1DbMWix2me69L9nim1i+B/tbqbj+idlwcadIY/U2GGKnZ4IKk5HTC4bvEQpkeLVIc/T
	0RveQe2uBhLxkGjvgYS9+r51VZEgjnMs0ic1DH7NjfoykTd2LcvLMQmlmlmeeAyCsnrTg/3T5Ju
	wySI4ceVlqaBRiZZUFa3GFfouSQT+yGz6ixjg+5UG4Qh06rLLlXWYVPES34xDASzCprKxux/fYE
	u5udf9BPV8qH3JbVfTRUM0cDU/Xhov8vcd4mJw2Gkg7Z+O0Ry+5j/mFX9trXBwWp1WtkllG7znW
	8lP2BnCmmI+VKqWDTA9Qh8wWhAsAmHUWuCHZ/5iQc9+6JR4cLz/oC2Nq16ppiiXWdY8EENHn0S7
	ydqK8TfpryI88OGnttPS7+0H5YxaLMIHe4IRzcWEI6NHZE4i/evM9kGQlAy7IqOQ5BD2hf5/vH6
	3yFa/
X-Received: by 2002:a17:90b:5109:b0:39e:6a7e:ee18 with SMTP id 98e67ed59e1d1-3b41c9157acmr32101101a91.36.1796028031871;
        Mon, 30 Nov 2026 00:40:31 -0800 (PST)
Received: from zhk-cbg100025892.huaqin.com ([103.117.77.128])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d0332bfsm17706190a12.22.2026.11.30.00.40.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:40:31 -0800 (PST)
From: Haikun Zhou <zhouhaikun5@huaqin.corp-partner.google.com>
To: dianders@chromium.org,
	neil.armstrong@linaro.org,
	sam@ravnborg.org
Cc: dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	daniel@ffwll.ch,
	airlied@gmail.com,
	Haikun Zhou <zhouhaikun5@huaqin.corp-partner.google.com>
Subject: [PATCH] drm/panel-edp: Add edp panels used by mt8189 Chromebooks
Date: Mon, 30 Nov 2026 16:39:13 +0800
Message-Id: <20261130083913.3428723-1-zhouhaikun5@huaqin.corp-partner.google.com>
X-Mailer: git-send-email 2.34.1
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

Add a few generic edp panels used by mt8189 chromebooks, For
BOE-NV122WU0-M40 the enable timing required 50ms and disable timing
required 100ms. For CMN-N122JCA-ENLC1 the enable timing required 80ms
and pre_unprepare timing 100ms. For CSW-MNC207QS3-2 the enable timing
required 50ms. For HKC-MB122DS01-1 the enable timing required 80ms.
For TMA-TM122VDXP01 the enable timing required 80ms and pre_unprepare
timing 100ms.

BOE NV122WU0-M40:
edid-decode (hex):
00 ff ff ff ff ff ff 00 09 e5 02 39 00 00 00 00
29 24 01 04 a5 1a 10 78 03 04 83 9b 5e 57 94 25
1e 4f 54 00 00 00 01 01 01 01 01 01 01 01 01 01
01 01 01 01 01 01 9c 3e 80 c8 70 b0 3c 40 30 20
36 00 07 a4 10 00 00 1a 00 00 00 fd 00 28 3c 4c
4c 10 01 0a 20 20 20 20 20 20 00 00 00 fe 00 42
4f 45 20 43 51 0a 20 20 20 20 20 20 00 00 00 fc
00 4e 56 31 32 32 57 55 30 2d 4d 34 30 0a 01 a7

70 20 79 02 00 20 00 0c 9a 0e 00 02 39 00 00 00
00 29 1a 00 21 01 1d 44 0a 6a 06 80 07 b0 04 80
ae 79 5d 85 e5 91 5a e2 1b 02 35 54 00 80 00 80
00 80 12 78 26 00 09 02 00 00 00 00 00 00 00 00
22 00 14 0f 72 02 85 7f 07 c7 00 2f 00 1f 00 af
04 3b 00 02 00 05 00 81 00 15 74 1a 00 00 03 01
28 3c 00 00 00 00 00 00 3c 00 00 00 00 ad 00 00
00 00 00 00 00 00 00 00 00 00 00 00 00 00 7c 90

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

HKC MB122DS01-1:
edid-decode (hex):
00 ff ff ff ff ff ff 00 21 63 01 36 00 00 00 00
00 24 01 04 a5 1b 11 78 03 20 85 9f 5c 59 93 26
22 50 54 00 00 00 01 01 01 01 01 01 01 01 01 01
01 01 01 01 01 01 42 3c 80 a0 70 b0 24 40 30 20
46 00 0d ae 10 00 00 18 00 00 00 fd 00 28 3c 4a
4a 0f 01 0a 20 20 20 20 20 20 00 00 00 fe 00 48
4b 43 20 4d 59 0a 20 20 20 20 20 20 00 00 00 fc
00 4d 42 31 32 32 44 53 30 31 2d 31 0a 20 01 df

70 20 79 02 00 20 00 0c a1 37 f0 01 36 00 00 00
00 00 1a 00 21 00 1d 82 0a cc 06 80 07 b0 04 00
f0 79 5c 91 f5 92 66 12 22 02 45 54 00 80 00 80
00 80 12 78 26 00 09 02 00 00 00 00 00 00 00 00
22 00 14 8b 5a 02 e5 7f 07 9f 00 2f 00 1f 00 af
04 23 00 03 00 05 00 81 00 15 74 1a 00 00 03 01
28 3c 00 00 00 00 00 00 3c 00 00 00 00 ad 00 00
00 00 00 00 00 00 00 00 00 00 00 00 00 00 34 90

TMA TM122VDXP01:
edid-decode (hex):
00 ff ff ff ff ff ff 00 51 a1 61 21 00 00 00 00
1b 24 01 04 a5 1a 10 78 03 cd 4a 99 5b 55 94 27
1f 50 55 00 00 00 01 01 01 01 01 01 01 01 01 01
01 01 01 01 01 01 6d 3d 80 a0 70 b0 3c 40 30 20
36 00 07 a4 10 00 00 1a 00 00 00 fd 00 28 3c 4c
4c 10 01 0a 20 20 20 20 20 20 00 00 00 10 00 00
00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 fc
00 54 4d 31 32 32 56 44 58 50 30 31 0a 20 01 70

70 20 79 02 00 20 00 0c dc 36 43 61 21 00 00 00
00 00 1a 00 21 00 1d 44 0a 6a 06 80 07 b0 04 00
9e e9 5a 5c 45 94 73 02 1f 06 85 55 00 80 00 80
00 80 12 78 26 00 09 02 00 00 00 00 00 00 00 00
22 00 14 41 66 02 85 7f 07 9f 00 2f 00 1f 00 af
04 3b 00 02 00 05 00 2b 00 06 27 00 28 3b 00 00
81 00 15 74 1a 00 00 03 01 28 3c 00 00 00 00 00
00 3c 00 00 00 00 8d 00 00 00 00 00 00 00 70 90

Signed-off-by: Haikun Zhou <zhouhaikun5@huaqin.corp-partner.google.com>
---
 drivers/gpu/drm/panel/panel-edp.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/panel/panel-edp.c b/drivers/gpu/drm/panel/panel-edp.c
index cb2707cd98790..6d95574f8a018 100644
--- a/drivers/gpu/drm/panel/panel-edp.c
+++ b/drivers/gpu/drm/panel/panel-edp.c
@@ -2181,6 +2181,7 @@ static const struct edp_panel_entry edp_panels[] = {
 	EDP_PANEL_ENTRY('B', 'O', 'E', 0x388c, &delay_200_500_e80, "NV116FH1-M30"),
 	EDP_PANEL_ENTRY('B', 'O', 'E', 0x38ae, &delay_200_500_e50, "NV140WU2-M70"),
 	EDP_PANEL_ENTRY('B', 'O', 'E', 0x38ea, &delay_200_500_e50, "NV140FHM-T0A"),
+	EDP_PANEL_ENTRY('B', 'O', 'E', 0x3902, &delay_200_500_e50_d100, "NV122WU0-M40"),
 
 	EDP_PANEL_ENTRY('C', 'M', 'N', 0x1130, &delay_200_500_e50, "N116BGE-EB2"),
 	EDP_PANEL_ENTRY('C', 'M', 'N', 0x1132, &delay_200_500_e80_d50, "N116BGE-EA2"),
@@ -2206,6 +2207,7 @@ static const struct edp_panel_entry edp_panels[] = {
 	EDP_PANEL_ENTRY('C', 'M', 'N', 0x117a, &delay_200_500_e80_d50, "N116BCL-EAK"),
 	EDP_PANEL_ENTRY('C', 'M', 'N', 0x1247, &delay_200_500_e80_d50, "N120ACA-EA1"),
 	EDP_PANEL_ENTRY('C', 'M', 'N', 0x124c, &delay_200_500_e80_d50, "N122JCA-ENK"),
+	EDP_PANEL_ENTRY('C', 'M', 'N', 0x124d, &delay_200_500_e80_pu100, "N122JCA-ENLC1"),
 	EDP_PANEL_ENTRY('C', 'M', 'N', 0x142b, &delay_200_500_e80_d50, "N140HCA-EAC"),
 	EDP_PANEL_ENTRY('C', 'M', 'N', 0x142e, &delay_200_500_e80_d50, "N140BGA-EA4"),
 	EDP_PANEL_ENTRY('C', 'M', 'N', 0x1441, &delay_200_500_e80_d50, "N140JCA-ELK"),
@@ -2229,6 +2231,7 @@ static const struct edp_panel_entry edp_panels[] = {
 	EDP_PANEL_ENTRY('C', 'S', 'W', 0x1104, &delay_200_500_e50_d100, "MNB601LS1-4"),
 	EDP_PANEL_ENTRY('C', 'S', 'W', 0x110a, &delay_200_500_e50, "PNB601LS1-2"),
 	EDP_PANEL_ENTRY('C', 'S', 'W', 0x110d, &delay_200_500_e50, "MNB601LS1-8"),
+	EDP_PANEL_ENTRY('C', 'S', 'W', 0x1206, &delay_200_500_e50, "MNC207QS3-2"),
 	EDP_PANEL_ENTRY('C', 'S', 'W', 0x143f, &delay_200_500_e50, "MNE007QS3-6"),
 	EDP_PANEL_ENTRY('C', 'S', 'W', 0x1448, &delay_200_500_e50, "MNE007QS3-7"),
 	EDP_PANEL_ENTRY('C', 'S', 'W', 0x144b, &delay_200_500_e80, "MNE001BS1-4"),
@@ -2249,6 +2252,7 @@ static const struct edp_panel_entry edp_panels[] = {
 	EDP_PANEL_ENTRY('H', 'K', 'C', 0x2d51, &delay_200_500_e200, "Unknown"),
 	EDP_PANEL_ENTRY('H', 'K', 'C', 0x2d5b, &delay_200_500_e200, "MB116AN01"),
 	EDP_PANEL_ENTRY('H', 'K', 'C', 0x2d5c, &delay_200_500_e200, "MB116AN01-2"),
+	EDP_PANEL_ENTRY('H', 'K', 'C', 0x3601, &delay_200_500_e80, "MB122DS01-1"),
 
 	EDP_PANEL_ENTRY('I', 'V', 'O', 0x048e, &delay_200_500_e200_d10, "M116NWR6 R5"),
 	EDP_PANEL_ENTRY('I', 'V', 'O', 0x057d, &delay_200_500_e200, "R140NWF5 RH"),
@@ -2293,6 +2297,7 @@ static const struct edp_panel_entry edp_panels[] = {
 	EDP_PANEL_ENTRY('T', 'M', 'A', 0x2094, &delay_200_500_e50_d100, "TL140VDMS03-01"),
 	EDP_PANEL_ENTRY('T', 'M', 'A', 0x2137, &delay_200_500_e50, "TM140VDXP15"),
 	EDP_PANEL_ENTRY('T', 'M', 'A', 0x2139, &delay_200_500_e80_pu100, "TM156VDXP25"),
+	EDP_PANEL_ENTRY('T', 'M', 'A', 0x2161, &delay_200_500_e80_pu100, "TM122VDXP01"),
 
 	{ /* sentinal */ }
 };
-- 
2.34.1

