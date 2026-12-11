Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796964351;
	b=czPrNyJeX8AbgsLR+5mgkAacydMpBU4C4M+qYoYPEd8JU4YzJNwiiQPfA8xHCVRefGjm
	 TDdN+A11rpHC582kYT96O9tpSqOY+0EvX/UEbg77ApkBXdEXxR19zAVDz2VEjk3/Ojply
	 gnstA7fChDQ0GajmZcdCiwTgiuOV2mYMh9P1R2021Cvf817E7/tUb8NQb3cmVNCWpW3LL
	 /u/HtulT+x/y8t77ibuyMabFMVyraCsRwtq1jsASCTLfuXOL3hS8v5TjPmyNoSXrH/pYn
	 tYfrHJLe00cfWnhWlqkrYjZTEIUsi6kUlZz16BugkRtga6ImK7I60r0SmQnnkZrOPkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796964351;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0730EFmBb1TNNkmUuHooK3NiEe8swfj6oiAXyI6e5cw=;
	b=ljVRFChJGP1wObcz7zs0a+srEkYrP3fuTBj1Pe8yB1rAkdDgzue4jyhMVEIuFBiGWbYj
	 xtGX34PG+oFSdhxRhLGYCsnVV0showubhmxD84SPVS/oSIEikrBqgZok6VMpeDuM3pqlt
	 50zHLS1HqY/5bYHDoEX+SiRknVgT2MGc17GmZnhQ5aLfQbGNbxu99N8vgoV2gWplNaHh7
	 e7iQ4KRAe6pyyZmQjNYqbnshAAgLWGZ0x8bjCGkiVjTP8Xsss7RQj3XOeQPUch38YmCt7
	 Ywaor9fxET7tPwpjduVNbvQLZ6AImEmRFeaW9cUWs4vZQ4jZao3RMF8nQciyEevQkhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dkVoOqSs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=McdXOOG8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8343606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:45:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8343606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dkVoOqSs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=McdXOOG8
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB2x7W8691268
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:45:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=0730EFmBb1TNNkmUuHooK3NiEe8swfj6oiA
	XyI6e5cw=; b=dkVoOqSs2pnzSPqr/nS6Au4N6khBrivhBdgKFcc7f/j8q/k8cC/
	FjZw9b1YHiRcjNP71wWoeNQjnsDKj40UzHbuH/ERK2HUQysK4oA1CVq4NC1AmNgJ
	h6fxNMhcJoSMS7Xac8BgMYKgBw9U6jABkFxasQtY9HVVmzgQ/0EcpGzgySdYmfhq
	6QeyKvg2+3BnAp6HTOR3Fjao4uBxFz7+qKvafwNqEc1fEtQFsC8nklUCxjHez2zA
	xJ9klYNJ7IpQxOa4LB6NjqDILzh+PpAAwTlGIPGRZZiw7fTdimyrPoVnI+59tWvX
	fPOtpGh9vKya9n8f268Sphe/gixy+ZaFGrg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwxgbdt2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:45:49 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b55745994eso233392a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:45:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796964348; x=1797569148; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0730EFmBb1TNNkmUuHooK3NiEe8swfj6oiAXyI6e5cw=;
        b=McdXOOG8YNFyuuCseb5Cn/PYuVhe2en+WdOXyMTW1auuGPxtJD09fGRv5oqCHn/hXK
         9Wp5fnScsxOgHlhnQKjJssGTBw+IwZRT8w1VTOLXbWyjobBxjL2GkkFnQnU7nZIw2t7m
         2oPY8Pg0dNFlqtXV9n+viQ4WTkFfqkZoclCpn8fscSf9n5g3klmmj8U0zjG+sFNdYEaC
         XpjLv2hh60UW9NlVcdgCEj1epwVVN2VO8Cq0Yu1k5RPX8W2JxcElB2sTt5g94HgR/eCY
         aUPI3j0aQI6/c6c8Mt0S1DsGmhuvfEY0DLfSbpdY4cNjydZyZ5RgzVjdPeXJzUDjgG0g
         gO9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796964348; x=1797569148;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0730EFmBb1TNNkmUuHooK3NiEe8swfj6oiAXyI6e5cw=;
        b=GmEsRoa1ULaRJhrQsuFV8E+9QgXK/8vdbgZ9vPNFRLppNqVpAeZSnHfN9WOhUlWQRh
         3nMg96Z3ipom3Pz7v2nnx+4mkynvcPdDJGlm0JFqaRdUxdSpDvLjkvw/psHqpweGu54b
         QXqGJ0NQWKh9YAgQrBHmkuCZDKYYX9OGSAV6k7rPWHMNhKXUcmzXlx3+3U7t9bJn2zBJ
         ugTp8jcOlZNU1l2fWlOnJGkj+pxyIm5lx2WlXLIks9t+d/CyovvS1EXrs32QEltnEKlg
         X8gM3rblSHhHQWDGc2Te1x8f1vC5G0B4YtGR4lkVcgeNuHvrzMJnUkpt+r+6OtWwDnhT
         gLaA==
X-Forwarded-Encrypted: i=1; AL+hErG/RPUtuF2VGQQH6YHkhMsdfdqpQcVDEpjzU1GwadhhpQQVCFs9mFKLF9I/ihBuwbddJ0q5oxVpxykccWg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHphxCN00OOlmBSFIfev74y9QCjfiPxlaFtxZFx7zzLI7C22MS1
	zuxqwm2PRPDF5HRiUG3DJwo2EB+GS43RH5Vxfv3ibwMjK/asjCfqeLQ+W0Jw8zlW+3n6+i7CbKS
	GxfEXvR93zGvRF7tkiWykwnjMOZiAP4oo5XTnILtmmC3kekcIvNIP+xav+JPIHjGvD0I=
X-Gm-Gg: AZFdTZcThmSm6x9lV/JOubRt84zGOSt9CQ8+Wb+QehD1DZrv0Uuif0FWu9BlbwTr5Zr
	/9r8RPdKmZ26yrxQoRX4Ynr5gu+qGtF+pTZxtHB11igyFo/J/0RU9XoyGthuVp/Rov5JShR9iLi
	ti7cI97X7m/6A63Cmhe+udspyYUv1JzJKuZLRAfx3tyQ5vwV8ftKvkbU8Y63rF2SviLhw5eHm9N
	xzJ8xuf0JPJZQKHqa8c9UkGFUAhifcFIeP10Ms8yMhCK+x2S2qGLoIoBcbWIL+2ybYTPlPJyJzm
	+Z7HXfw30N5GopSGYrvAfDAFLTYDYIEl0tyXt1jTp2YLm3eBkHMnjy6kq0tekCddOjhhrDicG/o
	1n50UIiCQn1uwlXsq8rQg3M7zysQfdtPkQufJMLScnWJEuHHtWWO5rUGyBXbb8kbLbMmUQ433oR
	u9oag=
X-Received: by 2002:a17:90b:1b05:b0:3b4:1d3e:3d5b with SMTP id 98e67ed59e1d1-3b8c2869b90mr336741a91.28.1796964348083;
        Thu, 10 Dec 2026 20:45:48 -0800 (PST)
X-Received: by 2002:a17:90b:1b05:b0:3b4:1d3e:3d5b with SMTP id 98e67ed59e1d1-3b8c2869b90mr336716a91.28.1796964347497;
        Thu, 10 Dec 2026 20:45:47 -0800 (PST)
Received: from hu-taparana-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f24576b2sm702369b3a.37.2026.12.10.20.45.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 20:45:47 -0800 (PST)
From: Tapas Rana <tapas.rana@oss.qualcomm.com>
To: vkoul@kernel.org, neil.armstrong@linaro.org, mani@kernel.org
Cc: abelvesa@kernel.org, krishna.kurapati@oss.qualcomm.com,
        andriy.shevchenko@intel.com, sboyd@kernel.org,
        angelogioacchino.delregno@collabora.com, wesley.cheng@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org, Tapas Rana <tapas.rana@oss.qualcomm.com>,
        Siva Rebbagondla <svr@qti.qualcomm.com>
Subject: [PATCH] phy: qcom: eusb2-repeater: Enable babble timer on SMB2370 Barrington V2
Date: Fri, 11 Dec 2026 10:15:41 +0530
Message-ID: <20261211044541.473776-1-tapas.rana@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAxOCBTYWx0ZWRfX2xWZp6OkflW3
 B4D2UXqEPHlgP7/4+MUb4W/438lSz5t+5G3yJN/4vQ3H5BI+VvzjJmLdqEW+Np7QCS5sU4TPuwl
 jOaeyjV/Mvt7wxslpHt84d7Ims8suM0kpF1Xi1jUgAqHiz5PCinvQNqNnqIAzQ8Y6ZjYWC9b3a6
 WuDv+bbTRrF4Fm0YdJL12n0+4IRxrpDaD0UdyhHmEcuuaCfX6UVnuQVHrY/TJD652UX3ZzEw55z
 hdf7xsHGWmhuDokiEiG4Qnf0GUPBHIWh8ev3TkAbMoDS+U8ftbVFZtLurz8nI/lcoI/9HfgqtiK
 GA/6d1B47on7vtw0EOSN02xyQMekHULGXQEqCBRKTDhJSmXvWrEVerEGIORrJy/vLmWWhlQyaK9
 WNO4jmXcS5QxKOBi/K7HH/mLB5V/tiXsw05RW+LACtYHyp9CyVCTorf2mfZjobZsmcOKbw+9ahq
 WFY6g9JDqHA0fIdevfQ==
X-Authority-Analysis: v=2.4 cv=RaYFmFtv c=1 sm=1 tr=0 ts=6b1b7ffd cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=IGQeFVadYnsg9O3em-YA:9 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: emNKOJadHwBFb12u76hmAvMrYsedhbCW
X-Proofpoint-GUID: emNKOJadHwBFb12u76hmAvMrYsedhbCW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAxOCBTYWx0ZWRfX+6P8Rvpc8Viv
 aMDDgiDn23RG4YL2WMRSERJHHDSIPPX2FMUDQ1aULhoO5GrszaV7h+UM6CdaFoVGkdQCfNnKF2+
 9XajEShrDg4PH/mFIzqxcPDMYwBx3YM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110018

When an SMB2370 eUSB2 repeater runs in host mode, transient glitches on
the USB 2.0 DP/DM lines - for example from ground bounce or supply
disturbances when a charger is attached - can drive the bus into an
invalid line state. Without any protection the repeater keeps forwarding
this abnormal activity downstream, so an attached low-speed or
full-speed device loses its connection and the port never recovers: the
device is not re-enumerated and the link stays dead until the cable is
re-plugged.

The repeater provides a babble timer to contain this. When LS/FS babble
detection is enabled, the repeater stops repeating LS/FS bus activity
that persists beyond the configured timeout instead of propagating it
indefinitely, which lets the stalled port recover and the device
re-enumerate. Enable it with an 800us timeout so that genuine LS/FS
traffic is unaffected while a stuck line state is still caught quickly.

The babble timer must only be enabled in host mode. On Barrington V2 the
hardware does not force the timer off in HS mode, so if LS/FS babble
detection is left enabled while the port acts as an HS peripheral the
host starts the HS chirp handshake but the link instead drops into
suspend and enumeration fails. This breaks peripheral-mode use such as
USB download and flashing, so BABBLE_TMR_LSFS_EN must never be set in HS
peripheral mode. Later Barrington revisions gate the timer off in HS
mode in hardware and need no such programming.

Read EUSB2_REVISION1 to detect Barrington V2, and only on V2 program the
babble timer by USB role: enable it with an 800us timeout and LS/FS
detection (0x0b) in host mode, and disable it (0x00) in any other mode.
Leave the register untouched on other revisions and on other repeaters.

Suggested-by: Siva Rebbagondla <svr@qti.qualcomm.com>
Signed-off-by: Tapas Rana <tapas.rana@oss.qualcomm.com>
---
 .../phy/qualcomm/phy-qcom-eusb2-repeater.c    | 76 +++++++++++++++++++
 1 file changed, 76 insertions(+)

diff --git a/drivers/phy/qualcomm/phy-qcom-eusb2-repeater.c b/drivers/phy/qualcomm/phy-qcom-eusb2-repeater.c
index ae00854..e337ade 100644
--- a/drivers/phy/qualcomm/phy-qcom-eusb2-repeater.c
+++ b/drivers/phy/qualcomm/phy-qcom-eusb2-repeater.c
@@ -12,9 +12,13 @@
 #include <linux/spmi.h>
 
 /* eUSB2 status registers */
+#define EUSB2_REVISION1			0x00
 #define EUSB2_RPTR_STATUS		0x08
 #define	RPTR_OK				BIT(7)
 
+/* Barrington (SMB2370) silicon revision that implements the babble timer */
+#define EUSB2_REV_BARRINGTON_V2		0x04
+
 /* eUSB2 control registers */
 #define EUSB2_EN_CTL1			0x46
 #define EUSB2_RPTR_EN			BIT(7)
@@ -25,6 +29,14 @@
 #define EUSB2_FORCE_VAL_5		0xeD
 #define V_CLK_19P2M_EN			BIT(6)
 
+#define EUSB2_BABBLE_TMR		0x43
+#define BABBLE_TMR_EN			BIT(0)
+#define BABBLE_TMR_SEL_800US		BIT(1)
+#define BABBLE_TMR_LSFS_EN		BIT(3)
+#define BABBLE_TMR_MASK			GENMASK(6, 0)
+#define BABBLE_TMR_HOST_VAL		(BABBLE_TMR_EN | BABBLE_TMR_SEL_800US | \
+					 BABBLE_TMR_LSFS_EN)
+
 #define EUSB2_TUNE_USB2_CROSSOVER	0x50
 #define EUSB2_TUNE_IUSB2		0x51
 #define EUSB2_TUNE_RES_FSDIF		0x52
@@ -59,6 +71,7 @@ struct eusb2_repeater_cfg {
 	int init_tbl_num;
 	const char * const *vreg_list;
 	int num_vregs;
+	bool babble_tmr;
 };
 
 struct eusb2_repeater {
@@ -68,6 +81,7 @@ struct eusb2_repeater {
 	struct regulator_bulk_data *vregs;
 	const struct eusb2_repeater_cfg *cfg;
 	enum phy_mode mode;
+	bool has_babble_tmr;
 };
 
 static const char * const pm8550b_vreg_l[] = {
@@ -120,6 +134,7 @@ static const struct eusb2_repeater_cfg smb2370_eusb2_cfg = {
 	.init_tbl_num	= ARRAY_SIZE(smb2370_init_tbl),
 	.vreg_list	= pm8550b_vreg_l,
 	.num_vregs	= ARRAY_SIZE(pm8550b_vreg_l),
+	.babble_tmr	= true,
 };
 
 static int eusb2_repeater_init_vregs(struct eusb2_repeater *rptr)
@@ -138,6 +153,23 @@ static int eusb2_repeater_init_vregs(struct eusb2_repeater *rptr)
 	return devm_regulator_bulk_get(dev, num, rptr->vregs);
 }
 
+/*
+ * LS/FS babble detection must only be enabled while acting as a host; it must
+ * not be set in HS peripheral mode. Program it per role on the instances that
+ * have the timer, and leave the register untouched everywhere else.
+ */
+static int eusb2_repeater_set_babble_tmr(struct eusb2_repeater *rptr,
+					 enum phy_mode mode)
+{
+	if (!rptr->has_babble_tmr)
+		return 0;
+
+	return regmap_update_bits(rptr->regmap, EUSB2_BABBLE_TMR,
+				  BABBLE_TMR_MASK,
+				  mode == PHY_MODE_USB_HOST ?
+				  BABBLE_TMR_HOST_VAL : 0);
+}
+
 static int eusb2_repeater_init(struct phy *phy)
 {
 	struct eusb2_repeater *rptr = phy_get_drvdata(phy);
@@ -182,6 +214,10 @@ static int eusb2_repeater_init(struct phy *phy)
 		}
 	}
 
+	ret = eusb2_repeater_set_babble_tmr(rptr, rptr->mode);
+	if (ret)
+		goto err_disable;
+
 	/* Wait for status OK */
 	ret = regmap_read_poll_timeout(regmap, EUSB2_RPTR_STATUS, poll_val,
 				       poll_val & RPTR_OK, 10, 5);
@@ -189,6 +225,12 @@ static int eusb2_repeater_init(struct phy *phy)
 		dev_err(rptr->dev, "initialization timed-out\n");
 
 	return ret;
+
+err_disable:
+	regmap_write(regmap, EUSB2_EN_CTL1, 0);
+	regulator_bulk_disable(rptr->cfg->num_vregs, rptr->vregs);
+
+	return ret;
 }
 
 static int eusb2_repeater_set_mode(struct phy *phy,
@@ -196,6 +238,7 @@ static int eusb2_repeater_set_mode(struct phy *phy,
 {
 	struct eusb2_repeater *rptr = phy_get_drvdata(phy);
 	struct regmap *regmap = rptr->regmap;
+	int ret;
 
 	switch (mode) {
 	case PHY_MODE_USB_HOST:
@@ -206,8 +249,20 @@ static int eusb2_repeater_set_mode(struct phy *phy,
 		 */
 		regmap_write(regmap, EUSB2_FORCE_EN_5, F_CLK_19P2M_EN);
 		regmap_write(regmap, EUSB2_FORCE_VAL_5, V_CLK_19P2M_EN);
+
+		ret = eusb2_repeater_set_babble_tmr(rptr, mode);
+		if (ret)
+			return ret;
 		break;
 	case PHY_MODE_USB_DEVICE:
+		/*
+		 * LS/FS babble detection must not be enabled in HS peripheral
+		 * mode; disable it before applying the device mode workaround.
+		 */
+		ret = eusb2_repeater_set_babble_tmr(rptr, mode);
+		if (ret)
+			return ret;
+
 		/*
 		 * In device mode clear host mode related workaround as there
 		 * is no repeater reset available, and enable/disable of
@@ -221,6 +276,8 @@ static int eusb2_repeater_set_mode(struct phy *phy,
 		return -EINVAL;
 	}
 
+	rptr->mode = mode;
+
 	return 0;
 }
 
@@ -281,6 +338,25 @@ static int eusb2_repeater_probe(struct platform_device *pdev)
 	if (IS_ERR(rptr->regmap))
 		return PTR_ERR(rptr->regmap);
 
+	/*
+	 * The babble timer only exists on Barrington V2 silicon. Its revision
+	 * register is an always-on SPMI peripheral register, so detect the
+	 * silicon revision here, once per instance - a board may have several
+	 * SMB2370 repeaters of differing revisions.
+	 */
+	if (rptr->cfg->babble_tmr) {
+		unsigned int rev;
+
+		ret = regmap_read(rptr->regmap, EUSB2_REVISION1, &rev);
+		if (ret)
+			return dev_err_probe(dev, ret,
+					     "failed to read eUSB2 revision\n");
+
+		rptr->has_babble_tmr = (rev == EUSB2_REV_BARRINGTON_V2);
+		dev_dbg(dev, "eUSB2 revision 0x%02x, babble timer %s\n",
+			rev, rptr->has_babble_tmr ? "present" : "absent");
+	}
+
 	ret = eusb2_repeater_init_vregs(rptr);
 	if (ret < 0) {
 		dev_err(dev, "unable to get supplies\n");
-- 
2.43.0

