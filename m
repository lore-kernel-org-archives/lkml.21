Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796097984;
	b=mL0IhINMI8LpvG5BFnBiuVCWoBaAdfJTZB7WXo0fjuC+rmJYAiBSTWW2imZCrT0qbkfm
	 7BGfyX8BaEFT8+SEkm+ov/UjGnwm1mKb6MT0QRzu+KIuH8t7zQYHrftQZULvfRyBuf2Dm
	 6tKJMlKM6kdkDijRJkwzBDKihk6mvoy2xsRCB9FFWjMFre3Mx7KLjWWx2E6WP7/15Alb8
	 6lkS5ys0siCmICGN5gfHNEFA1PG5H4dGhYjxlVUdWZrkPkrwRfJ3nuMsJQxH12HkudHka
	 ZCEyN0Q8+Vmw00n09wCrPWud+ZbEJfaU6VV8tAYncyDG4PAQMVOHUkuMAPGFeJhRZnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796097984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=t1Q+trVXjkDAoFert0TsYSYpUNsWsbWfHoKxlFqUn10=;
	b=zr90d8As7UNakj9uhdS1laBi/V7QevIr5oY1QZ7TjKKonL2Dr3ZdQ9ns9JISIJWgrLJt
	 gk7GvZYbBEcM+4+EhmyEQx90c55wbbM9AiEBi8KF1lr6OU9pECw0ZQUVruN3pqFn71tLt
	 ce1LSlL24tIu2Vh3DlbylEc0yJoZTmMog9qsV08XHx7OakBP57Pe6/fx6lTGlzOMCj1oI
	 NNHTt/bAhsvR5BHhmAjipGNwRVJxBucseZ+7Eh2aExrsPao5dyQzMk2OYc9UhRMMcfzOh
	 wqcWYaMBPMolXvJkxKN6lRLW/LYxAiPV2OfAsZSq/U/kkChXfU04GjN4wkAzcLxXW4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huaqin.corp-partner.google.com;
	spf=pass smtp.mailfrom=huaqin.corp-partner.google.com;
	dkim=pass header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=O2bBX+lL;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76BA4606A32A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 04:06:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76BA4606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=huaqin.corp-partner.google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaqin.corp-partner.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=O2bBX+lL
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f046b0adc0so65149395ad.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:06:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707; t=1796097984; x=1796702784; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=t1Q+trVXjkDAoFert0TsYSYpUNsWsbWfHoKxlFqUn10=;
        b=O2bBX+lLk5hkCWIblAgg/mOaRME1hUj1vv8+8jsruGIsyKKXzxT7O9rbnQY1bvEO6i
         uTog7qZoZAmCu6YEqpJYk4KA/dWkKVHpdIUSsuA8JQpaVqhsUOYrzZ/+8IqU0ajAd0JN
         I/ZjBI/KtJoSb33nMBaCMVgxoYiLqgdAvQujojcI6qhDTO8/xu/nb5DBE54QrbD/s/Vq
         BDS4JqcnQDfOuWHzcRLCl+0LArUMcu/8ZJKOMPxJLHo6RV+t2TdvMdgQ58AP09DyzeHT
         fXMnDQj30fjtktMU4KA0WRrETgnuu8OiAqACtBl688PyGAr7QSTjzStf++cGwGR6gOD6
         +Ziw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796097984; x=1796702784;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t1Q+trVXjkDAoFert0TsYSYpUNsWsbWfHoKxlFqUn10=;
        b=q7hxQ3Fq63vVXZO5Ubit83dTYza6VcwUrHU/QUAGwbkyZpgxT9v1oGXUnm+f1c8ouP
         eGQPc6+zpR83elJpXSH8jeF3VX3r6AEQNEauYqTzKntyWS+WjEJoCXc2ItXe5Oz5ijqz
         1DmEdeMWZn9YuFFK2TH+6k1sE3wD/MIE8pf4WyLG+v2l8IW2pF/cg+LphEo4leVOjBfH
         tPwo7a4/E1/zxtqKheUPleXpw5fmNSdblRmIH7r/umP7HODC58CitPaPjfy3SoCzMghw
         DcJJ7G7rnEMNEpmmPiC05R3/XEBnyqcdrbbNvlLkDYoa0EjoZ0XKM7DonmCSJHh3MJLh
         MorA==
X-Forwarded-Encrypted: i=1; AL+hErGJ6hjFuSlZ0uTg14oWHv+cOm3mm15K6F3ympg6H6veGfLMzE08dCEuw/XSh5ut0nXWYOz+LG9ebQaqTtY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+7XDh/cTfR2ZauKTAJ38K7iYsyydYWnfEe+xoyTdU/sLceGVL5
	LOJbimmJhtdb6qQfzbg+5D8j/QbioxWUUVtcukV9RIbK3s3Zg2JzW94SPNTr4ob4Dqw=
X-Gm-Gg: AZFdTZfe2FKRsUmWWPFGMRG3MmsRbzHKotS7shh21u3KImfvilrT1UvGhXFFL7ECJEt
	HTDYCgTsm3e1IVKkKhAiecpHYH2ENsbYQdXcf9L5XSABpqP58miS7YhsztiAcj7IJMuiF+jWjIy
	5YGve5p1tEgvJZ0NErUtLdysmPXOGQVYx+Qx4uIqgVeRsCrPtNil2rDyNIoVlUC87x2Jo2Wi1q4
	YtjNA4atGzDAinH0najzw1fc0+RmvPJLwdQddJ+YA397yNxlauVDSW3mhTCZhHe8dsH2bj3xW7q
	Beu+1pTTy1gsUkL5x/Txh0sVA/ZJK/ZAKzkG8mcZt92SPHQiMvtGcWlVJCFLB+jtETvh4cbAUNi
	SUSpKhW7O9DRpvFcTgFr22FvzTKIC3iJDYAAuYlnHr+TXVfwNUvwYPThbDXxXVE+d3GLrLpl0cD
	f8hj/LMjlMSoX1tqNmwOzTpP9xO+OZ0+aZ5VTj634lIIMgqKwqxtVvk5xMF1I9fu6UuNWDmx4cF
	MNogkn1lhyJiM60143E4Y/yybJOG+1N3uRhIWnMYiKfVHWSaNzH81IvYNmzsUSdnlbw9oijjP0J
	GUjQJvGCe+vcSM7KhtReU2W/cPjJyQJ2n+x5tAUSdU5Mbu28Mi7SJRF5x3giSdA9OD0zFl+R6oH
	sc9Tl0X2cobRXM4yxC4w8AxSYBg==
X-Received: by 2002:a17:903:4586:b0:2df:9655:fe24 with SMTP id d9443c01a7336-2f03f14540emr329123875ad.30.1796097983657;
        Mon, 30 Nov 2026 20:06:23 -0800 (PST)
Received: from zhk-cbg100025892.huaqin.com ([103.117.77.128])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0dc0f8sm174246255ad.27.2026.11.30.20.06.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:06:23 -0800 (PST)
From: Haikun Zhou <zhouhaikun5@huaqin.corp-partner.google.com>
To: dianders@chromium.org,
	neil.armstrong@linaro.org,
	sam@ravnborg.org
Cc: dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	daniel@ffwll.ch,
	airlied@gmail.com,
	Haikun Zhou <zhouhaikun5@huaqin.corp-partner.google.com>
Subject: [V2] drm/panel-edp: Add edp panels used by mt8189 Chromebooks
Date: Tue,  1 Dec 2026 12:06:14 +0800
Message-Id: <20261201040614.570131-1-zhouhaikun5@huaqin.corp-partner.google.com>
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
index 95c56226cedd5..432c5754e4740 100644
--- a/drivers/gpu/drm/panel/panel-edp.c
+++ b/drivers/gpu/drm/panel/panel-edp.c
@@ -2181,6 +2181,7 @@ static const struct edp_panel_entry edp_panels[] = {
 	EDP_PANEL_ENTRY('B', 'O', 'E', 0x388c, &delay_200_500_e80, "NV116FH1-M30"),
 	EDP_PANEL_ENTRY('B', 'O', 'E', 0x38ae, &delay_200_500_e50, "NV140WU2-M70"),
 	EDP_PANEL_ENTRY('B', 'O', 'E', 0x38ea, &delay_200_500_e50, "NV140FHM-T0A"),
+	EDP_PANEL_ENTRY('B', 'O', 'E', 0x3902, &delay_200_500_e50_d100, "NV122WU0-M40"),
 	EDP_PANEL_ENTRY('B', 'O', 'E', 0x3910, &delay_200_500_e50, "NV116WH2-M32"),
 
 	EDP_PANEL_ENTRY('C', 'M', 'N', 0x1130, &delay_200_500_e50, "N116BGE-EB2"),
@@ -2207,6 +2208,7 @@ static const struct edp_panel_entry edp_panels[] = {
 	EDP_PANEL_ENTRY('C', 'M', 'N', 0x117a, &delay_200_500_e80_d50, "N116BCL-EAK"),
 	EDP_PANEL_ENTRY('C', 'M', 'N', 0x1247, &delay_200_500_e80_d50, "N120ACA-EA1"),
 	EDP_PANEL_ENTRY('C', 'M', 'N', 0x124c, &delay_200_500_e80_d50, "N122JCA-ENK"),
+	EDP_PANEL_ENTRY('C', 'M', 'N', 0x124d, &delay_200_500_e80_pu100, "N122JCA-ENLC1"),
 	EDP_PANEL_ENTRY('C', 'M', 'N', 0x142b, &delay_200_500_e80_d50, "N140HCA-EAC"),
 	EDP_PANEL_ENTRY('C', 'M', 'N', 0x142e, &delay_200_500_e80_d50, "N140BGA-EA4"),
 	EDP_PANEL_ENTRY('C', 'M', 'N', 0x1441, &delay_200_500_e80_d50, "N140JCA-ELK"),
@@ -2231,6 +2233,7 @@ static const struct edp_panel_entry edp_panels[] = {
 	EDP_PANEL_ENTRY('C', 'S', 'W', 0x110a, &delay_200_500_e50, "PNB601LS1-2"),
 	EDP_PANEL_ENTRY('C', 'S', 'W', 0x110d, &delay_200_500_e50, "MNB601LS1-8"),
 	EDP_PANEL_ENTRY('C', 'S', 'W', 0x1110, &delay_200_500_e50, "PNB601LS1-3"),
+	EDP_PANEL_ENTRY('C', 'S', 'W', 0x1206, &delay_200_500_e50, "MNC207QS3-2"),
 	EDP_PANEL_ENTRY('C', 'S', 'W', 0x143f, &delay_200_500_e50, "MNE007QS3-6"),
 	EDP_PANEL_ENTRY('C', 'S', 'W', 0x1448, &delay_200_500_e50, "MNE007QS3-7"),
 	EDP_PANEL_ENTRY('C', 'S', 'W', 0x144b, &delay_200_500_e80, "MNE001BS1-4"),
@@ -2251,6 +2254,7 @@ static const struct edp_panel_entry edp_panels[] = {
 	EDP_PANEL_ENTRY('H', 'K', 'C', 0x2d51, &delay_200_500_e200, "Unknown"),
 	EDP_PANEL_ENTRY('H', 'K', 'C', 0x2d5b, &delay_200_500_e200, "MB116AN01"),
 	EDP_PANEL_ENTRY('H', 'K', 'C', 0x2d5c, &delay_200_500_e200, "MB116AN01-2"),
+	EDP_PANEL_ENTRY('H', 'K', 'C', 0x3601, &delay_200_500_e80, "MB122DS01-1"),
 
 	EDP_PANEL_ENTRY('I', 'V', 'O', 0x048e, &delay_200_500_e200_d10, "M116NWR6 R5"),
 	EDP_PANEL_ENTRY('I', 'V', 'O', 0x057d, &delay_200_500_e200, "R140NWF5 RH"),
@@ -2295,6 +2299,7 @@ static const struct edp_panel_entry edp_panels[] = {
 	EDP_PANEL_ENTRY('T', 'M', 'A', 0x2094, &delay_200_500_e50_d100, "TL140VDMS03-01"),
 	EDP_PANEL_ENTRY('T', 'M', 'A', 0x2137, &delay_200_500_e50, "TM140VDXP15"),
 	EDP_PANEL_ENTRY('T', 'M', 'A', 0x2139, &delay_200_500_e80_pu100, "TM156VDXP25"),
+	EDP_PANEL_ENTRY('T', 'M', 'A', 0x2161, &delay_200_500_e80_pu100, "TM122VDXP01"),
 
 	{ /* sentinal */ }
 };
-- 
2.34.1

