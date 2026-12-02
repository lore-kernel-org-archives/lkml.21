Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796195948;
	b=HrDtfXfHuR4/PelxMTwnAoHB6Kl1ua4ZtctqhFbfKd1/V0D4fOcDiWO9CSy6KBEA2cpR
	 jzSGYR0h/eAYvNLcXy25E2Ild+NKVL0d5f2imWIAd4ArKNO0y9Y99qrO5lepCPQSLocVT
	 MUroQS6tGa32z9r4WXc1MXWUq85+cTZ2ebC0/oSzF4G9O1GYC12CQR+XCttljcDCcLvwg
	 Q5rwpgw3F6sbkTgG2GYYYP5UVzSTYN2HkkDMCCUE4fTn//dYcglUsDFbMOZsm0jKkxawz
	 WBYvVck7z4pCv6iH7gGjqFhxGnTXzBChiGqW+59CfB3fX+OrzAxJoxdG4E1y1/Pg1fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195948;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dJnhzqKeRbXBwDSWCBOINkGgtjl1ECSVUtfyfIkNDcQ=;
	b=vDQG3C/QhcTGfV7IS2msQkYcl1fBntJOaP97/88Ata8OEGOnCv/pYTE1v2ssu66agzGO
	 iMmEzG/uEUckj5G3NCT1ipB6lziW0LMe6ksnyTofpiF5T4AsWQMGfnD0rPpSregQo2LX2
	 fCDp0y7zdSvjgEl/jJ3RtT/WhHIhSTLl4i9PFDSvPUaew5tCYf0igGp8vCz/1b0UfvPJG
	 +oGvYop09IphfL6M46zR54lZoJYX5zvyn01/9Zecmf0ok4Oc0L/a6BNPjLHfGgmkEhO3Z
	 /TSgFb4wo0BSiO6tjkmWlo56MYp0AdJWEZW0RcVGRnZSEiMRnd4zKeGpTe7Gh0TOjfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huaqin.corp-partner.google.com;
	spf=pass smtp.mailfrom=huaqin.corp-partner.google.com;
	dkim=pass header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=dtrXboz5;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D4EA606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 07:19:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D4EA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=huaqin.corp-partner.google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaqin.corp-partner.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=huaqin-corp-partner-google-com.20260707.gappssmtp.com header.i=@huaqin-corp-partner-google-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=dtrXboz5
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8c5ebbc5150so8640793b3a.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 23:19:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=huaqin-corp-partner-google-com.20260707.gappssmtp.com; s=20260707; t=1796195948; x=1796800748; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dJnhzqKeRbXBwDSWCBOINkGgtjl1ECSVUtfyfIkNDcQ=;
        b=dtrXboz5w6OD8bsA+fEwc14c31oq3dD2gqTkTdw3Knp+RxAV2N9PYEbMgAl6ctfZet
         s18Skwv08B5yfqz16l8eDXLroOv+vYWR7YZXvZb1qcGe4QhK0YPS5j+rOcumvFJ6r0ZY
         ZexT6snvkWsNLIwrjNkGF/TE9WzatSxYkA3rlJMxjjVxNTIJFKfJwWaSXuM3i50aa+yj
         rtshsYolhK8kUKUQSWVPxgc6hU4JYlMm6eUyA9FpO36VdAkw3J9P9SJACAJDrDgCULlV
         I1f5/l01p9ULR+oFlhU22yUaZfV5oIIjfwgC+pMHKUTg3BO+eWMTHdKRraH/X+G1VGoL
         IQhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796195948; x=1796800748;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dJnhzqKeRbXBwDSWCBOINkGgtjl1ECSVUtfyfIkNDcQ=;
        b=oMHpwLs5009qgu/RwRYdrCGPo0ECkXOT7RqnoXVICug3hcVhhY28K2E1AcvhfRnOKE
         XGX6sAghO3XrsMcW/dyP8FzjKqYkFNQmN3E0nY7kHJ7NpjKUL8egoKOHceA4MvImZWrc
         Pae0mqaAJxzPzwVRnh/K/I9aB7H9uK7IdwDv7bo2CTNpjdVcRO3xB7uq0vhHpwo1oUED
         vnRr6+2eT8vGmt/Z3AYN/JZhh/JLwc73lY+Knwi25gkj4hs0nc+4xxk4z9B7VJP1Bj0S
         9Li2qAt6S9M3Q9fKEKfQnMO0SRZ2vkeHPIAVPcH8v8H9AIr97j9gYbTWL8NHdlcFreAM
         FXWw==
X-Forwarded-Encrypted: i=1; AL+hErFnsU1+Iy1JrDC0B2IA09YVBfguhC0s25kGyL/wqoIzMmqCZ5tSJn/Dap9BhtO8IDSUvE1oqJU81iFxbnQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+6voPGB+aHGj0ixAYZBdtruTY26jQ0TSGfskzkdm7vUn9twQBa
	Kj3b4KzseSezK+DDsNA8FFRFoJsP8p/7tPmk5lg/b1od/Q+01NY7Ktg+YYvFWFlAcZY=
X-Gm-Gg: AZFdTZcRSbcLXlacWB2EuewzJQprB/PjqXSPg9lIDPzF7Ehz9gIkp7r0aT2JW3gSFnf
	pjKfErTvHvxFszzkazsmSejJ9VAgoJ60ws5hxQMdCeKoLHWkkYgRlRAcsosPlBwdoPrM33TQp5F
	LQKnS6na56tR9ULmACvP70XZJQ3spqyXOXKnXIUKA2FgUWcGTwOfEBx/C+/frFkdcZAKxzflwyu
	E3e9AreUda77aOH9QTufRN5v+UvtV5GKBMstKxRn53w1DvQPoXLWbQo3wNv1z+nOZ2eC314beEw
	hqwvY5kJ1H5580wcIkGphwsJsJkry2AzfZZVJZOWnkVc2vT5NPWoVBtau/R/OTGBf4sf9aTA5Fq
	Jur8FDM2PvUsOr0V32eVCs3JgM8p/lytX4Kfmcne+8zK5BP1UgjFD7G4QchRYXt2z5dwcHbJaBk
	1MR5hntMfZ4C/SYqlkk5S2AE/pqt2NvTF14oS65MkS85UUyOUnQSl9rzwiTe++fvtuGVg4vJkfA
	6pBrnneGVL0jSpUmu/3+Mv70j7fFDHGV4rVm7FK5lUahKGYvbrVVEGwNZRPIYzIk2tt/tAiPQVG
	O42YeOJD/kLbnrJQHVNZsyQt7ics6m5oaDPYH8b2wlIwcd5q0CCVLp9pOs+xBF+plP+IKO5TT8+
	366Hf2w==
X-Received: by 2002:a05:6a00:1703:b0:898:664:446 with SMTP id d2e1a72fcca58-8c87d32460emr41342659b3a.54.1796195947679;
        Tue, 01 Dec 2026 23:19:07 -0800 (PST)
Received: from zhk-cbg100025892.huaqin.com ([103.117.77.128])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873c1cf5bsm21300663b3a.52.2026.12.01.23.19.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:19:07 -0800 (PST)
From: Haikun Zhou <zhouhaikun5@huaqin.corp-partner.google.com>
To: dianders@chromium.org,
	neil.armstrong@linaro.org,
	sam@ravnborg.org
Cc: dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	daniel@ffwll.ch,
	airlied@gmail.com,
	Haikun Zhou <zhouhaikun5@huaqin.corp-partner.google.com>
Subject: [PATCH v1 1/3] drm/panel-edp: Support NV122WU0-M40 edp panel
Date: Wed,  2 Dec 2026 15:18:12 +0800
Message-Id: <20261202071814.2318525-2-zhouhaikun5@huaqin.corp-partner.google.com>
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

BOE-NV122WU0-M40 the enable timing required 50ms and disable timing
required 100ms.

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

Signed-off-by: Haikun Zhou <zhouhaikun5@huaqin.corp-partner.google.com>
---
 drivers/gpu/drm/panel/panel-edp.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/panel/panel-edp.c b/drivers/gpu/drm/panel/panel-edp.c
index 95c56226cedd5..7c23f34dbe566 100644
--- a/drivers/gpu/drm/panel/panel-edp.c
+++ b/drivers/gpu/drm/panel/panel-edp.c
@@ -2181,6 +2181,7 @@ static const struct edp_panel_entry edp_panels[] = {
 	EDP_PANEL_ENTRY('B', 'O', 'E', 0x388c, &delay_200_500_e80, "NV116FH1-M30"),
 	EDP_PANEL_ENTRY('B', 'O', 'E', 0x38ae, &delay_200_500_e50, "NV140WU2-M70"),
 	EDP_PANEL_ENTRY('B', 'O', 'E', 0x38ea, &delay_200_500_e50, "NV140FHM-T0A"),
+	EDP_PANEL_ENTRY('B', 'O', 'E', 0x3902, &delay_200_500_e50_d100, "NV122WU0-M40"),
 	EDP_PANEL_ENTRY('B', 'O', 'E', 0x3910, &delay_200_500_e50, "NV116WH2-M32"),
 
 	EDP_PANEL_ENTRY('C', 'M', 'N', 0x1130, &delay_200_500_e50, "N116BGE-EB2"),
-- 
2.34.1

