Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587786;
	b=nXHXlhOwp1hqMeY9TMs0F4EbsPns/J520UMBVsao7oiCPbfrZkmWVMta3IgyToH7KACs
	 D6IUXyklyOQkgCvfuFujcQC9vrIK7PqtbenQYbUYa7c/0jZxC16TIuwwL3Xix0aaXJdPi
	 DIbMkXK6vHNLqpVkfym/0kMrKR9w44LeI0CDEgARluFOBvWgKb7oC/YrRXB7R9wvr0DAK
	 6JU6TsKGoZlWGJFS3Yxd4wmvYbP7oQs8ktvSePakyq1vX2vl5oH+U84og/UF0rnYXcfyU
	 tD86r3lf4R8xbwSqDQpPUFoQf1g4ZAIy4iHl5ubAG6aPXyt2ZKtWL8PytyorE7Bv+zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587786;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=m9NRauwr13ELGd6nlo5+UWPqnCr39YzrR+otDi3zCsE=;
	b=KEbNTLoNcTglwhrNWmM/ccGN1Am+WAjBGuLwAWCkhgw+b5T72bnjqSl9QLbTloJlGngt
	 XE6+d9MuqOAGMevW8KwdmMeGcr/1dILLlo221uBfabCnFbuebTl9KVtextlN2//nFkj+5
	 uDMmFPa8xdz3oMM3Zdo6UenYmKGP02+uScfL1KwvxL/IkL7qoM+8RrULqKWn9HSbNKIos
	 nFCJi8eAApH/dT/VpKZVU+nxeBgbeKKDyKWkv7OMf82/+M06ijjIXADaH4p4b323d4mVp
	 pPhAx4tCTn6fnXtI/OEX2o3uZXZuHqEjv9/gITOmCMreVaVxBni6e36IIoSuaSVVxTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g8d28aJK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dwENIunf;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3527F606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:56:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3527F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g8d28aJK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dwENIunf
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QBWO1837227
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:56:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	m9NRauwr13ELGd6nlo5+UWPqnCr39YzrR+otDi3zCsE=; b=g8d28aJKOtr9FymG
	9ghLPDHrFgewHBlNbPOlSSvXuQHI2rjPO53sBs1LL3iMONcXpSp6vHR5D4yrymwb
	a/T5WDRZfA32XYYUXSr0dqZLKQw0eJcoYJ9mpAf9WNWsYsHArsoVxcVQYKDbHCqL
	jDsx8vk0NQ3bjH0ssz5OSJVGuHmOwGt8Cdewmkw4dNlcYBflKA0PkOyTP1ppgTnd
	Pe4YT3AUwlv6yxdqWlewCZ+QBMYEMVfucLkZHGdFcGE7+zAk2xXF52lW9NjGO/sT
	6BmTw2k2LWwd1qnTtB2Ktr1hbPp61q/i+GJBDLVo45W1gKOvn6ekeXp6lPI+/x2q
	xvaKqw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a20j8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:56:25 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f53b32627eso26921545ad.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 01:56:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587785; x=1798192585; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m9NRauwr13ELGd6nlo5+UWPqnCr39YzrR+otDi3zCsE=;
        b=dwENIunf2ab1MmKMkb8A9ZDAhqe3p4Q8WQDq05ftw6sIB91DfwpTYSXTy+5tE52xmG
         /zRpQH0y1VGnntoZVLgGIQ5i+qbkoyPbXljXDde4zEdjmL1N7K7dUHeMpa2JpddZ7Efj
         t1IlqOUxrIWSP4z2TWCsJISyHGA/EAfSVDzmH/o+jHaSFKi8r81oK1Z+Tr6Q3b1JsMh4
         893TRlRCqyLZ92rFEyeUElmHHaen5gv8n7tiW92SCfsF5hvQcJ2CAucuSH3l2Qn4ooQ5
         ZDoAqFq10PfRol3m6OAGV14Znx5bfL2im9hXREutIS3XyF49lwfTfLIDR7zbWLYNZllk
         pZ4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587785; x=1798192585;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m9NRauwr13ELGd6nlo5+UWPqnCr39YzrR+otDi3zCsE=;
        b=pQrUH13UuY/X0jrVTFyLSIyN4NjDxz/v8u9icBe+oLZ5BDdwGDySujgnqEFWhfzk9H
         dIX/G2uacNDhOOh/Oc0zGUkPRgNjmZBT36LFcyYMsZ7vg2XsrL+2GGSe4Tf/y8S0a3yh
         VuRLUqSQryUbOX8ipTHuZhbymljXqWtCVS+nj5IhJIKPNUAgkpXjK5PJEW2pC9lVmJy8
         iiBRPY6H1mVZjJypIptHgeo48RNtKZkq6EFe7AcOyf9RKelIypEmCxg/aX72MAaT1aJq
         WXZw4o+8/cAmYzCvqnZrmtorEVAwQxyOvL7AwlB4ZmI9167ylHND1wFsr+VAW8oinCiz
         cDKQ==
X-Forwarded-Encrypted: i=1; AL+hErEfhVEVRWOXsj4W4L5SBuzqanyWlCRV7ilpZxfblQKtJKL+9dkvDeRQOxIR0Ke4Fu5jLq3RzO9+khTcHSE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCDfKP2nuaEoO49DVaOmpU9kS2Q95fyQ0csHqew3yfCDU2oXed
	dR944aQjv9XuF2iNkdoiwJxF1xVkcwoswOjQ7yvvYtSyNMwXrNatbmcof8RSGRUohaHHbpybYz5
	x/4FWCjP0rNAeWWDottQlQzzJgeEgkW7XT+dzkh2Zt0IZXPNYnDB8q/gplBn/+D+eUPY=
X-Gm-Gg: AZFdTZeNi968efodIINBlEoL9RH4FVc1xRrGJ6WHyNQ/yMzl0rICBtMMl03teKu6G6K
	YaaLEceUXNgZ1P/7NnRPV/XRAG8O4I62nTaYzvtcGTUXyUX3z/LhR3f9jW2wstSWHFLXYfOVXRw
	q8CqpcCSXlpXcGh2UBMtdJ3b45Gv8I54B3lp1zw5UbIhDA6AZj9fYWGLlLKj+aTyeVPY0oXMUbB
	8aLY+NtkDshH2GOA9fexPvID86t3WkisUij6EletL3IGVE73tLUVkvXlNHE3NfmQtkxC3i99eRY
	Harjt+aIq/Exxif8A2FgXv+HQ6a3TiD7SKP/jMB4cV36oTjTlMBh6uRxXm4aCLLUdsD7/w6X7iA
	1jAeRY/o+CCL/VKresRA2RW5iLMawZCfC+LEuLwQy31E39NlzWs90YQ/gEeobnvyb7YCPsQgNb0
	1VAVEi4wgl9a1I
X-Received: by 2002:a17:903:240b:b0:2ed:118e:7faa with SMTP id d9443c01a7336-2f548cc549emr44709925ad.37.1797587784783;
        Fri, 18 Dec 2026 01:56:24 -0800 (PST)
X-Received: by 2002:a17:903:240b:b0:2ed:118e:7faa with SMTP id d9443c01a7336-2f548cc549emr44709565ad.37.1797587784245;
        Fri, 18 Dec 2026 01:56:24 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f52901d98fsm66469815ad.14.2026.12.18.01.56.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:56:23 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:25:45 +0530
Subject: [PATCH net-next v6 02/10] net: phy: dp83867: add regulator supply
 management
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
Message-Id: <20261218-shikra_ethernet-v6-2-c0f7e076b0b3@oss.qualcomm.com>
References: <20261218-shikra_ethernet-v6-0-c0f7e076b0b3@oss.qualcomm.com>
In-Reply-To: <20261218-shikra_ethernet-v6-0-c0f7e076b0b3@oss.qualcomm.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andrew Davis <afd@ti.com>,
        Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797587759; l=3213;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=jQNQlA9dq6kjGwrdhAwRCGfA6ud2KOs3osJw+oIMTK4=;
 b=Y8bJxlMFKoP8XDNDZu16ZuH1ArX2B/a3cMiifeN0dcJQwydeuRyR17IsJA3qRgdXEXdvXQ+VR
 CLMy7tTC3UUDkrTPejmpGD+IGTdm7itHb3WJNYYkmP4i4Cav5mNQNqF
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b250349 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=sozttTNsAAAA:8 a=y6wJ1eYo4dAahB2yVe8A:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX9s6W8ZPFYcK4
 mHKxy4u8T0ZyDrzBzmIknMxR2fIk5mHsToxbnK9bCEob5SHfLGRs1ImqOVTbnD6vaZFmlNJDE2R
 HJImFfhIrv1GpbkzMMiXFfo8rK/8jzpQoqtcsfRmOEUkhc8yOQ9coQwErRQJ7npZ+fuIMr0XhwP
 00sIGVr0ieSnVDHYUXp/HUZf79W9IxJ0b+QA+UhnaVyGinhDZP5YiCCxMaTYIDtgxkEaYdciDF+
 NeqFdiLhJjf73fISsRChO2UK1Fb/f6h1fxDHqf1xX79ljDvloUbdVvd8NKZSaTD3Xa1ohNHXAg+
 3zIADXw64Ja/pSlL0WJNUykNTjO+259wSSzKmEYbyVFtC3vNNKrL9qyKeyYFA64T6ArvQF4HI2l
 iAGqnO3Dm/7VdNe0nNHgnggQb36qDAMO1XS8vpVl7QQcm8hlJPZSWbIplBkIm+TTb6LGoY6ifSJ
 kUp8suC138/Soc5LGuw==
X-Proofpoint-ORIG-GUID: 10ReX3txj4EhpWL0pmSV5dHGkU5eKJpd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX8be8H8dJ9kBA
 OjON0KtOsrqHZGVNgf58hvOaL6k3iK7zQ71X29JMs14xKFBvxwd8QYpL3vX+/7j/JbsYM4AIbsq
 iNyhkUbn7cj7IeGSzzLr2L56jmta5YU=
X-Proofpoint-GUID: 10ReX3txj4EhpWL0pmSV5dHGkU5eKJpd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180039

Some embedded board designs use GPIO-controlled regulators for the
DP83867 power rails. Add dp83867_power_on() to enable all four supply
domains at probe time. Absent supplies are silently skipped, so boards
that do not describe them are unaffected.

When any supply is acquired and enabled the driver sleeps for 200 ms
before returning. The enable vote does not tell us whether the rail
was already on, so the delay covers both cases. This satisfies the
post power-up stabilisation requirement mentioned in section 6.6 of
the DP83867E/IS/CS datasheet. No delay is added when no supplies are
acquired or CONFIG_REGULATOR is disabled.

The PHY driver can only enable these supplies after PHY discovery.
Boards where the PHY cannot respond on MDIO until it is powered must
provide an explicit PHY-ID compatible so discovery does not depend on
reading the unpowered PHY.

Acked-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Acked-by: Andrew Davis <afd@ti.com>
Reviewed-by: Andrew Lunn <andrew@lunn.ch>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
v5: made the commit message more verbose to cover concerns around PHY
discovery and supply-enabled delay which were raised by AI review.
No code changes.

v4: Sashiko suggested adding a check to skip dp83867_power_on if
CONFIG_REGULATOR was not enabled, to avoid unintentional delay due to
its code stub.
I have kept the Acked- and Reviewed-by tags since it's a small if check
requested by the AI review. I can drop them if required, please let me
know.
---
 drivers/net/phy/dp83867.c | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/drivers/net/phy/dp83867.c b/drivers/net/phy/dp83867.c
index b4b4931c6f8c..ed8b3089e8e0 100644
--- a/drivers/net/phy/dp83867.c
+++ b/drivers/net/phy/dp83867.c
@@ -16,6 +16,7 @@
 #include <linux/etherdevice.h>
 #include <linux/bitfield.h>
 #include <linux/nvmem-consumer.h>
+#include <linux/regulator/consumer.h>
 
 #include <dt-bindings/net/ti-dp83867.h>
 
@@ -730,11 +731,45 @@ static int dp83867_resume(struct phy_device *phydev)
 	return 0;
 }
 
+static int dp83867_power_on(struct phy_device *phydev)
+{
+	static const char * const supply_names[] = {
+		"vdda-2p5", "vdd-1p0", "vdda-1p8", "vddio",
+	};
+	struct device *dev = &phydev->mdio.dev;
+	bool supplies_enabled = false;
+	int i, ret;
+
+	if (!IS_ENABLED(CONFIG_REGULATOR))
+		return 0;
+
+	for (i = 0; i < ARRAY_SIZE(supply_names); i++) {
+		ret = devm_regulator_get_enable_optional(dev, supply_names[i]);
+		if (ret == -ENODEV)
+			continue;
+		if (ret)
+			return dev_err_probe(dev, ret,
+					     "failed to enable %s supply\n",
+					     supply_names[i]);
+		supplies_enabled = true;
+	}
+
+	/* Datasheet section 6.6 suggests a 200ms post power-up stabilization */
+	if (supplies_enabled)
+		fsleep(200000);
+
+	return 0;
+}
+
 static int dp83867_probe(struct phy_device *phydev)
 {
 	struct dp83867_private *dp83867;
 	int ret;
 
+	ret = dp83867_power_on(phydev);
+	if (ret)
+		return ret;
+
 	dp83867 = devm_kzalloc_obj(&phydev->mdio.dev, *dp83867);
 	if (!dp83867)
 		return -ENOMEM;

-- 
2.34.1

