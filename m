Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798217391;
	b=3zpHl8AiyfNr5BxysT4vIW5bd9MvRyTNjeJL7drlbGfmkMP06QYsOwoBLOKwqyvY+28a
	 eAMQ1nyAE+rMDK4pwGOka+wUz4/3gQ8vSwZis2/1aLbwPY/6jRry6qdMUS7ML94um1YrI
	 o6Rjg4yK1gsxi8fEwvDgc85RApvpvgkWVFY34kDgKP+Qz0z1mKlYvUIBEbxVmMQMlRAOz
	 sPYpwA8ugIwX85XTzFh6XRHOtn3wU3akw2QA6NClgpg1dOi0W95tU9kHOeVcF8o9kTEtR
	 40yNkYTpcMIYd50uuO/D65Q+KAut9WS9bhT9sElb5uDRCeG/Z9e9n5QNDtYh4G99Sog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798217391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hJYGQa+/KnvHd4u4OvoODxenOETUbrk/gedeJTijuoQ=;
	b=FVKNHk+hBr/HO+iNSY/qOhHvYVgVlNmyfMIoPomWKTOEOhRj9kZ32JdS4MJ23rl2vYm+
	 MTkH9lD5cLyWpYS5mqt5/nVaLHZV9gWFPZoUdRl9Zo+0/wMDVHRKMNnu/fgFpWF1XG4S2
	 0Ce5eV7vFU36YK3Ri15sComBsCc1kj+okzgkACOpVnIXm2cv4TZFikQ8Dx44E7TTPCojI
	 6Z19FM+KpH/BURTAD+kCKHwZL2ZtPnyhR91LLs0fmZUvcgS9bTgUEcM0EhVh6+Qbz1gxd
	 h+9qHRyG/J+cOsX4K+hstZbAQTLsYmLdhNND3Xq/cjFCcqCFMFscVo+EFUUa6sSiqyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oMHEQsgG;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51CD3606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 16:49:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51CD3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oMHEQsgG
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f71330bc20so32720365ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 08:49:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798217391; x=1798822191; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hJYGQa+/KnvHd4u4OvoODxenOETUbrk/gedeJTijuoQ=;
        b=oMHEQsgGCL67J/Y9TPIw/gqiowW/R2Wn8l1EKAlDLryD1QIsRojQkvZdT8fjXI9mVN
         nooeCRyAoPbz0ZraBo5Zy22VaI8WyQb5ei9Tcw6edYONXLaa2yllcUU9+ffbO4Tnkx0a
         4aKuAYapOVYcXCOdyJ/VjW/ubrMndQhZWRsf4hPORSAHFbZ8RguRhXuvF1R7qASjUIXl
         S54/yf1d513qKxnOAg4CMBZXql8KuXPaIbAN4BO57NDkPbDo1o48o1lRcOS6QIv0mtIv
         tM7PfrDvjbd5aMU4rglJqe1Ie/WfASspA0ocgVmPqZodbIn8kMmEkMuJb3t8FAXD04hR
         9oZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798217391; x=1798822191;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hJYGQa+/KnvHd4u4OvoODxenOETUbrk/gedeJTijuoQ=;
        b=0aA5EMWKsGZntWyMvFXYRbFrtdPEOhhYlFivO6WeCDvJf+Svqfc1aUdr/xA/cAshku
         mQjL8wfFR73BJ0UBHCpNQPoXXs/QgOKhVuki4h7SIWFa9H7KFhwmLg+TiOUO2o3ltKc2
         IuxRwyqj2clYFtLvPCjDBy+aknVqd2hOV6pKB8BVqpXJ6PjOIDI0FVfOzxOpG3+pbF82
         EBoytVaqArr7hmh6IT64HIrBwxaTymoZU3k148+4ew9HRhmfqGiWRLBgSnBprF/Y/d+H
         ucwJK9iqXEMKG0CJld/B7n5qaOcemplbFC0TQjNYtFfM1BMO9aJTAFITmTdymK99j/B+
         I+Qw==
X-Forwarded-Encrypted: i=1; AL+hErFQgHKgdWWKZ1/0QAwzpInawUxkKETFC8uud5PR4CSZKAv8U14VSDM5ZuNe5/Twdi0q0x+JX3l3y9mQbSg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMcY/ylZcO05VJN653gHUVviQo/CsUksYkA+2x0+A3GRq6LfS5
	q9KKYV0auOC0tNnDsEBWv633XJjx/APkpWXfGZsysiTdrmc8odsQB8CZ
X-Gm-Gg: AZFdTZeRE08+w6T+FPkXc8jgZ8QwbRIu/0/9oCh2AfJBgmcdaOrIV7I0SoDrXtHLVo1
	cB2Hx1C+4zuIahJYEG77wahrQqa6TKQnLpIMXdTEZZs9eVfpXFVxmpGVDGMovoQrNNInCsjnPu6
	MObT2ILggPFcHG9tC/So6Kfyla2WUO2lNbYDs1af+gQt07wLdQcBmvMrWN3EysiuvA1RZhifZVF
	Yhh7houk583TPpCsO6vCa+O6U2uaGdNdj3HLWqyEZmocUWqfNXjm/K66oQQvki5eQfQPkah+Exr
	eUBEMX+yWv06GDm3Jbldhwxab3H8OtY2ae48F68p5gKwwQARLG3Twba6OLFjBT3xSD4VriBxLsO
	p/R8VcJrOlo3BV8hg09aXw9yEBCbRCF2kFOleYorwdofnpk2RXzdO0+nL8wb2R+3OEqMgfhGX8c
	P59Wm/WDm3WyN1WpEJTP+YQXwvC1Fy4PBift8GEteh9wbPLQIGxhWFFRMctu/HAG5CE+h5uq6MB
	8NruNRlByJK8W5fBXsx18TzmGCu+vtxNBekX8DAjW/wfIh/b8uSPDLnLaq13z1Y/9I0O5DrGnJC
	46L0ZiP1UyBACYI2WZlXABffoxynUvTabjx+VZ6LmjYFjUvaNDszYv7OOIEDeFAanBlqrdt5qKe
	NkoNcmaAOHcwkUTUvYHuzqz26DsQXwk6kKrI9MXbe7860cC9++7hcHjO63yc3+9SGT7Xgl3zO4K
	lfy/WkZnGmbNs9cl4n1o2fS0TFOpB3UoxcmR1LjKpftG/zD5ykykk2nKZrbAh4OV6euhR8
X-Received: by 2002:a17:903:943:b0:2f5:317:6712 with SMTP id d9443c01a7336-2f77210dabemr113377155ad.7.1798217390586;
        Fri, 25 Dec 2026 08:49:50 -0800 (PST)
Received: from chuang-Aspire-AL15-72P.tail34016f.ts.net (2001-b011-e00d-d45a-d6f1-3f54-eb44-6fee.dynamic-ip6.hinet.net. [2001:b011:e00d:d45a:d6f1:3f54:eb44:6fee])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a0644bf3sm128151565ad.70.2026.12.25.08.49.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 08:49:49 -0800 (PST)
From: Pin-Chien Chuang <1a2b3c4d5e17@gmail.com>
To: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Rice Lee <ot_riceyj.lee@mediatek.com>,
	Macpaul Lin <macpaul.lin@mediatek.com>,
	Eric Lin <ht.lin@mediatek.com>,
	Peter Wang <peter.wang@mediatek.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Koichiro Den <den@valinux.co.jp>
Subject: [PATCH] arm64: dts: mediatek: mt8195: Set UFS lane count
Date: Sat, 26 Dec 2026 00:49:38 +0800
Message-Id: <20261225164938.890426-1-1a2b3c4d5e17@gmail.com>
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

Since commit e72323f3b09f ("scsi: ufs: core: Configure only active lanes
during link"), the UFS host controller fails to probe, so an ADLINK
LEC-MTK-I1200 (MT8195) can no longer mount its root file system:

    ufshcd-mtk 11270000.ufshci: Tx lane mismatch [config,reported] [2,1]
    ufshcd-mtk 11270000.ufshci: link startup failed -67
    ufshcd-mtk 11270000.ufshci: error -ENOLINK: Initialization failed with error -67
    ufshcd-mtk 11270000.ufshci: probe failed -67

The SoC has one UFS lane per direction. MediaTek's factsheet for the
MT8395 (Genio 1200) lists the storage interface as "UFS 2.1, 1-lane" [1].
Without lanes-per-direction, the UFS platform driver defaults to two
lanes. That had no effect until the core started to compare the
configured with the connected lanes.

Set lanes-per-direction to 1. R-Car S4 had the same problem [2] and got
the same fix in commit 8dc2615d5702 ("arm64: dts: renesas: r8a779f0: Set
UFS lane count").

Fixes: a28f98103890 ("scsi: arm64: dts: mediatek: mt8195: Add UFSHCI node")
Link: https://www.mediatek.com/hubfs/Factsheet-Genio-1200.pdf [1]
Link: https://lore.kernel.org/20260911073058.253000-1-den@valinux.co.jp [2]
Cc: stable@vger.kernel.org # 7.2+
Signed-off-by: Pin-Chien Chuang <1a2b3c4d5e17@gmail.com>
---
- Tested on an ADLINK LEC-MTK-I1200 with v7.4. Without the property the
  root disk is missing, with it the board boots. For the test the property
  was set in the board file, which gives the same device tree.
- mt8395-genio-1200-evk-ufs and mt8395-radxa-nio-12l enable the same
  controller without the property. I could not test them.
- The thread in [2] asks whether other platforms are affected. MT8195 is.
- I used an AI coding assistant (Claude Code). It found the cause from the
  boot log of my board, ran the tests and wrote the patch and this text.

 arch/arm64/boot/dts/mediatek/mt8195.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/mediatek/mt8195.dtsi b/arch/arm64/boot/dts/mediatek/mt8195.dtsi
index 9aaf8b6edcb5..6f96f89eab5d 100644
--- a/arch/arm64/boot/dts/mediatek/mt8195.dtsi
+++ b/arch/arm64/boot/dts/mediatek/mt8195.dtsi
@@ -1489,6 +1489,7 @@ ufshci: ufshci@11270000 {
 			freq-table-hz = <0 0>, <0 0>, <0 0>,
 					<0 0>, <0 0>, <0 0>,
 					<0 0>, <0 0>;
+			lanes-per-direction = <1>;
 
 			mediatek,ufs-disable-mcq;
 			status = "disabled";

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.34.1

