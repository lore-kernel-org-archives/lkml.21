Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798165965;
	b=Rrr6vQbcc7ejHeOpR4dJJzr06jNgYpK8J1TJzQ66AH3iE2RebIdSZbrVzmudYN6DhosB
	 P/vvdWMKwWuk/sK/8zP+rxucx3aG/EoNssDUESxME4zUAQHKVKmYC+9DiJUaJHy68+bxg
	 YlLHyDG8wAhhANguHw8i2ZNeENF85sNLdS6FGJbyeDd3Rx7QAPVH4cX5M0EJM6AReSrwS
	 ylqURS7xDcROb873i/mxj2oR2g0XzD9LMYgXE+BlXkUzv1Sh3lH6SN6oFywb90CmN0oGr
	 11ooG6IsUzrdesduLHRVnIREJspHqZfGEx2HQQN6bo1egNFYB0xfCIHk3p2/cpHl3WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798165965;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6BJPrg0P+3igMIN8i9ui+R/t7X0a9tUrCib2R8n5T58=;
	b=jlGDnzz0cNcYJ2VFjnz1wrwcuyjnLBRr/136qGs/1FarF0KkjFeAHc9nNVQ6rO+ULul+
	 8QuN/t8Lu9Clvplf+QcTdwBhceUlvdv/Pbmb/KD7FHAk4xs3RQai1zjm1xhF7NoLTnh0x
	 3pM8toVmPdINn8YtDtBwU30Hasamz8uBdJfnhB0ReM7xwfd71XpjcaHwCtmUq4wI4CWlL
	 QVhjQ3WT6hTw76MGhCmTp31UMmlwsIYFx2jC/A0saesyHCORRuDeYNy6nNRfXZgAPcFKc
	 8ipUEBMRQ4EVfwsFaUUUWEzNC/sKZGcGbzmSQ42jAhfoWe7HtCooVb0KWb4QNBrkUCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JA77ryDW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cBxhBtsQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58C16606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 02:32:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58C16606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JA77ryDW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cBxhBtsQ
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP0R4v73254977
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 02:32:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=6BJPrg0P+3igMIN8i9ui+R/t7X0a9tUrCib
	2R8n5T58=; b=JA77ryDWHTaxRZM6SvOXyxnCxp+Nk4nEYDr/mLmFvbecUDsxKlV
	djnvad9BXUAgbGi3xfFO5RAbdfiv+lKBJIagVTZd4pUHP4A2t+pZsHpWYl41rVhy
	L/szM3JHa/pJXQxGN2gtx1sBKjlu8wmIT8OzfYCwdJr9fJd0VfudSPwe37CKIup/
	jO+2Fqq5JNodQoQBkVQXL22gHgnCZb7fkPmbHrx6pPnZftNRTFyEXH8Um9cev3gE
	bkUMIO5tP1a14fXqwwLRa0L6lsgIUPF8OEu0fmnkK62FeF5PReXohRL86Y26Xukq
	UWzinIUVkPsXMJsDnJEgGROe7x+LEksxhxA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js278a37v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 02:32:44 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38aad61c18cso11048894eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 18:32:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798165963; x=1798770763; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6BJPrg0P+3igMIN8i9ui+R/t7X0a9tUrCib2R8n5T58=;
        b=cBxhBtsQap09jJW2getPoJyyuxvvQSdShqmemKBE67uvldvLSTqpdyrvNo5iPgXoVa
         BoVE5EjKRva8uqVsCdhYtRLGwAXwfVyk6/5gVCxZq0jXrtkXe+jUx+u1EwNyHZ2pbk0/
         BXItyV1VUMBXRI6alXeoTLSmS4lkJFRoWONqjEBJhlIR59PPp2Wc6e05agcQrT1o/5Yb
         F5YmMnthgrP1PQPju9mD3gnk0CzIrOSPBKbEWFxUS3pYHRgAaDI19Fkgr2sIAwSIKORO
         +5Tgo+k+gY3RGlWL6azitMHzwoISiBh1/oc7rOItMuE8bpi9QvePhG9VrucucYSwR5uY
         WElw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798165963; x=1798770763;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6BJPrg0P+3igMIN8i9ui+R/t7X0a9tUrCib2R8n5T58=;
        b=jrCHtrxWU8JZZMCtJMR6BvkZnVSeANLM95p/EMgW2TTqN56m7Rpudlt71MOG+e7AcP
         hedBT3bNcfijR8i7Qio7FUC05Cy/YHBHB4lkdnnQpGWd5LceF3N+bM0l/sxtWSZupBL7
         gH+WUBn3HOzlliWvbsdUdlMbid1aPaaMSyNPcdn0y64DpDWC3B6h8gZFzmyhm+k0GZqZ
         XBJLNc940BBUu+DQRB6wxUiK028SHVeqLI4cdPe+G8Uq+IzP8nHXOLZyTVmcXR71JYNi
         sx21z/0GGT5R+iEd7+rvjgMhExMOuwJ+vS+yCE4TU7HqWujsmtZq7ujjuYEZiCzeZKcY
         O1xw==
X-Forwarded-Encrypted: i=1; AL+hErHiDLVn507CFYte7aP5c8DdeFoBu40tpHmmH0V5/p0jLgs41iRfdN3VC3RAm+g96kz6NHjeCFqVr8Ognhk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEf3+hwfKYoz8rTatPpHx0T4RKRgZSfZUzv9L1dO2Fwrr+ziEtg
	kaee26VvCfUioQHB/VGjiracyS4e5SA1+l8NLsIo4sziOrebH+cc58JHBwF95h0k33ZotikdeRS
	eP+xgY7s/w50DYegnDkVoH3hFcl5QUqV/y/79wy82m6RYRLyt5Z6nZz+6JVQGdFPrYzE=
X-Gm-Gg: AZFdTZfNLhkBwQStcuU7airIvUyewftU/RDX0v2XhNRB6iXp9bZPM3ZPlT0pp8wXWXD
	eXpR1zab2IPoTeXMizXmhw0bsgWfpQ0YA0aUIc6PEnSC1+R4d04R3Lmt8rZLinTPvSbiraO2PLC
	IWXvxBFkHPR6VDsnaMGQEtZbjd6ZOsZH2LbuRdhwnv5xjmmba1rzfZnydyRJkGp/cW+LK0VCeZr
	JLgTIAZvKy5OxaONSl/Od/XphXcCT6wQqOshHH99CO+TbuLpTBwinyTQ4O231oYxviVmRKOM6l6
	4w2QYjy/sJ2/qH+8NY3lMW/tWbk0eiVsVL1a0xbDmCV8t/NHq6DfSKxpmHdy1ByKc5KmO8O2Ctc
	eiABzObewBc2CupdhhWOdpZ8At0Hy9fQclFiQiGjRlQXRlAwclq7ki4VVasNjxbSh9pmrnZho+c
	+e0gg4MS61MD29Vf68KSDhBSrWo6RchYzVEZgfXIQCwHs=
X-Received: by 2002:a05:7300:3241:b0:387:464a:9778 with SMTP id 5a478bee46e88-38b2790ab45mr16145178eec.13.1798165963071;
        Thu, 24 Dec 2026 18:32:43 -0800 (PST)
X-Received: by 2002:a05:7300:3241:b0:387:464a:9778 with SMTP id 5a478bee46e88-38b2790ab45mr16145153eec.13.1798165962582;
        Thu, 24 Dec 2026 18:32:42 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm59918240c88.8.2026.12.24.18.32.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:32:42 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Jakub Kicinski <kuba@kernel.org>
Cc: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        "David S . Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH net v2] net: phy: aquantia: read AQR113C abilities from the PMA
Date: Fri, 25 Dec 2026 10:32:30 +0800
Message-ID: <20261225023230.1236116-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAwOSBTYWx0ZWRfX9/CttMgEhBeM
 iULE+q8w7f00hAhGyl6xy//WmpQC6HoruxvNCyAQSsRRei+4rh6TXiPPXBWYgEcXvcg65OsGML+
 iDLBHYIRlV49dqLQEk4ARGJ0JZFdjZcGVc7Q/YYBrX2Y6ShzZOl2+BKl0AJVPvrxPpfVPGMPfjB
 KNzIP6OEuXfENmm1TC+YvTFbS3fBnawK7Kj2IV+KfmEtbDGehBVe9D3TrhwxVUpjPs6uFx2liBq
 Dpa+3z98yKnETeF/yyOi6NzdyV30RAli358dXLY4i2FFOITs+trGQjOLGpRwc2qjCf4u0yd5mkw
 4xkmvRHdrfIshc7mJxloZ4hhsiXHuUJbR8lNMvhE9aVTtjMgO1cKLUEJF4DEvXTk/ZhOgeqdVd3
 d8hcqgMI0XP+2h3WB07FnM77PB4ggymnbjpgsnIJtJ0DBDLV6b8mpR0CX1xNL4zy86BNLkbsilb
 wHh8+enN6zp9m1YD7eQ==
X-Authority-Analysis: v=2.4 cv=FP6OVOos c=1 sm=1 tr=0 ts=6b2dd5cc cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=hgzmBza8Oh7QtKqmOmcA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAwOSBTYWx0ZWRfX8wTS41pti/qr
 7jc6CCqrd2iep78flgNRv9Ycbwa5x3Tu596HyKc8GDPdNl4fz1pbSsLYwxNnCivnd4cKWS+nVcM
 7PhqT+vstxo71Zv1fSz6SYiIN3dHl44=
X-Proofpoint-ORIG-GUID: fVpgde229UDy3ohiAO_qqbywPn_Cjhxz
X-Proofpoint-GUID: fVpgde229UDy3ohiAO_qqbywPn_Cjhxz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 bulkscore=0 adultscore=0
 suspectscore=0 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250009

Commit 184ee52965c3 ("net: phy: aquantia: add get_features() for
AQR113C") gave AQR113C a fixed list of link modes, saying that the PHY
misreports its speeds in the PMA extended abilities registers. It
doesn't. The PHY in question was described in DT without
"ethernet-phy-ieee802.3-c45", so it was created as a Clause 22 PHY and
phy_probe() read its abilities from BMSR/ESTATUS, which only show 100M.
Read through the PMA, the AQR113C on Qualcomm Nord RRD reports
1.11 = 0x41fc and 1.21 = 0x0003, i.e. 10M, 100M, 1G, 2.5G, 5G and
10G.

The fixed list also includes 1000baseT_Half, which
genphy_c45_pma_read_abilities() doesn't set for any Clause 45 PHY, and
which aqr_config_aneg() would advertise through 7.C400 bit 14 behind a
MAC that supports half duplex.

Read the abilities with genphy_c45_pma_read_abilities() instead, which
also reads the EEE abilities. Set the PMA/PMD and AN MMDs in
mmds_present so that this works when the PHY was found via Clause 22,
where MDIO_DEVS1/2 aren't read; otherwise Autoneg isn't reported and
phy_probe() disables autonegotiation. Keep TP, which the fixed list
provided and the PMA read doesn't set.

Fixes: 184ee52965c3 ("net: phy: aquantia: add get_features() for AQR113C")
Suggested-by: Andrew Lunn <andrew@lunn.ch>
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
Changes in v2:
- Add tag of Suggested-by Andrew.
- Correct the 1.11 value to 0x41fc and add 10M to the speeds it
  reports.
- Describe 1000baseT_Half in the fixed list as a mismatch with the
  PMA read and with what aqr_config_aneg() advertises.

 drivers/net/phy/aquantia/aquantia_main.c | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/drivers/net/phy/aquantia/aquantia_main.c b/drivers/net/phy/aquantia/aquantia_main.c
index 312bae4927a8..a3c57350d0d7 100644
--- a/drivers/net/phy/aquantia/aquantia_main.c
+++ b/drivers/net/phy/aquantia/aquantia_main.c
@@ -1136,20 +1136,14 @@ static int aqr111_get_features(struct phy_device *phydev)
 
 static int aqr113c_get_features(struct phy_device *phydev)
 {
-	/* AQR113C does not correctly report 10G in PMA extended abilities.
-	 * Build on aqr111_get_features() for 5G/2.5G and add 10G explicitly.
+	/* The PHY can be found via Clause 22, in which case MDIO_DEVS1/2
+	 * haven't been read. Set the MMDs needed to read the abilities.
 	 */
-	int ret;
+	phydev->c45_ids.mmds_present |= MDIO_DEVS_PMAPMD | MDIO_DEVS_AN;
 
-	ret = aqr111_get_features(phydev);
-	if (ret)
-		return ret;
+	linkmode_set_bit(ETHTOOL_LINK_MODE_TP_BIT, phydev->supported);
 
-	linkmode_set_bit(ETHTOOL_LINK_MODE_10000baseT_Full_BIT,
-			 phydev->supported);
-
-	genphy_c45_read_eee_abilities(phydev);
-	return 0;
+	return genphy_c45_pma_read_abilities(phydev);
 }
 
 static int aqr_gen4_config_init(struct phy_device *phydev)
-- 
2.43.0

