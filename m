Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211397;
	b=DLgetS+X4Qo6I9Yr7Ibwy/s/K6pdCimm8Xz9BSIczklVLaQL4OGG0HC/h2vAvAPgcpCE
	 cONR66d1IS6sZE7va1zdL1wNHWOn5evAtmG3uYPyTIhfXBt/PV5ayxJ0zeQQoSRQMZCfV
	 M9zoQ8yxE7OHxEZvu/VXIPdnJCS/O4XtTix/1qQmDNYj346mahRnu7LTDSB0PIG79LKAf
	 xpQ8DMruQF/wIr4NTSt7W9c9Vf+ealj+LKuOrOcVK14ZaWhuSj66tPYPOASf9LUK9co5l
	 K62d97YAz7T6mYeEH57iHNkT5Rww5XGWwv+vDxX/grxtZBuSDyXaD+QVHSDjPUKZjEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211397;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=v/yjsdd8zIuNr8O8LHZdDuFwdyEOgbYAOY+nmOLe47Y=;
	b=Uuge6vQkKie2rfq6WfeSMFwZpEByXEi8LkRpP+TtUCNmUWex/W3FpMK68LpC4WaP8A/4
	 ctXvn7iEBSWQ9veaWQrGRZCZO7czwIGQJlVOY7hrBfd4q573d3mk8pHcN0X6JNVcHnkNc
	 9IJd26B0ipoZV/k9f2O64dwjINGGGxnGE9NhUWN+0WrVz8vhek4jKRZ7QdKuhajOHQZOe
	 sTmOBF4jMv/nU8YFD866ETtjCoeFnlHBUnLCGLYh7oNCnarBJOBnl+ypC/kOkpuiIVGY7
	 f559y/f/qFy7QU9xupRuP4JqJbSzTgbusdq+66y5Tb6oigPYLCjl9pTsMU+DqITrgQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a+i1qgeL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kivzUld4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4102606A68E
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 11:36:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F4102606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a+i1qgeL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kivzUld4
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2AB9443653892
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 11:36:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	v/yjsdd8zIuNr8O8LHZdDuFwdyEOgbYAOY+nmOLe47Y=; b=a+i1qgeLOHTQtwh1
	IHdElVU3xJbTZigaSyWthWXkz77C6nBNjjU/3jEKQTFZVtF3fqhdxhPcxDtA6zRt
	Io62L4FPaz2m1UvQKrApW0jyqn+t+iYuMwpTbjKAbb293pa6X2x33y7RyK5GGyjO
	/EWUTx3RqCGlkPEH0Kwo4k6OuOL31pmrGL92MWpvfml4DIYWRHIQv6hLHXogIzNx
	ozI1bQiBnxpzT+QHQ++yLmyxcZmj4IBYzhXmTAgPH0CPRjIkQr6hcEHXaiJxiF92
	Iiar42emsIdOgAdljAF9EsADv4KbfMiZyHGJLkXKyRd6isQcWIx5/c4WzF+GJU7P
	z72XcA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahbx0aua-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 11:36:36 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b41333cb47so11646803a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 03:36:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796211395; x=1796816195; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v/yjsdd8zIuNr8O8LHZdDuFwdyEOgbYAOY+nmOLe47Y=;
        b=kivzUld4VOyYRHRz1ze+YoY8MCCS8QCyi/5sFD5ceJ/p0iCLvmb3+52nrhKetzrnbw
         BvLNSVwTF+PbQO3RfxS1ipJ5x5NsiGrCBppWSqxb5iQM7Slo47A93rF0hXoAY2nLDL+l
         H2RgkhVIiys0mjohCUC2V4Ay3Oe3nM0OhyYODyehZrkq9eVCCQ1ACupgaNrCIzYXmx7T
         CwZJ09VoNS0gwYh1P1ZEDrqCsDUdI5SDoPPyVuFBscPChJ9NUMwgdiaID6uZGxVklHr7
         URDUjcvAYEKMKuv4JYxJ/Xd/luwd+juj0HRaCPByVQZT9kv9xBXdOYNTvgNmpnBbYma1
         gJEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796211395; x=1796816195;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v/yjsdd8zIuNr8O8LHZdDuFwdyEOgbYAOY+nmOLe47Y=;
        b=fqaRIjOnAt6IIm0H5SqiwGEoD0Mphxlfl0M6TqDeS13DGClNLQyKgGyv5ocgBDoCsb
         ukEXB3YreZZRWXv6nrmG8ssoe8SFyre9wr9y9LAYj/JYpc4mk9SrNk+EK1xkLCHlIW49
         AEzboNvAQMB6Oy/0pnWQ8xHT5YzrtLT0rwpRZfpfmsYKkwgUPrS5Qy9epcBaU1+1k/rP
         XalEgvICXiWl+aYqM57nGf/qqDd/E+QgOfnWbDU6rNzKJEM7zYp+fN/KkYtSMPyOzNwH
         eOujWvORrM/5wLKl2IeLmwwiqwME39CA0qIkLbue0Wgf60PeiHe/MH5Flk3541nRfJI+
         hP1Q==
X-Forwarded-Encrypted: i=1; AL+hErELOxgUCJB+H8bH5F1HotP+3DluXeEDj2SCw5fZ3LCDhulf5VSnPA8k/0JaxvuETN/VmvMjC2jyvl6ZXw4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ElAxvwBIqahBVE5xdWmFi4O0roBmJ7vnWqucm8UeM7A2sOxAK
	K5rr15jx/OWl08X618nutyZ3CElKb8GeN4g/Po7z5GXt3Qc4Q0eTmhD+6WV4otzy5xfgOnQA1at
	LM6dKIQfmB067AGYaopOe5WVcy3BnDyGuTK5INerbirtKqz92RPXHBuBjqCkmoTJkS8MHoqWOYi
	E=
X-Gm-Gg: AZFdTZcD5MHWBm4NTEdjgtVZV1lQs394EOJjVM9DmyMwyzJCwK4gMBEfeKVJwB8CIYp
	40wX6wvWFdbIe0WnX+K7co+aFiztX8dk18asMiWLcUJqbUtYLokl/1HMsfiuPjGgEK4CgUrjZrK
	A5By4jNrDpaY0YbkRAQL4rf+FK+ZS6RdNY2ipaV1U9h/GfFR4F+4KrRm7cXAaZnEBIuSo8FM+MU
	g7BycIWB3J4HZB65zc2MU4bAN8BjNNI41tq6KcWi9deh8p+AMfTtyhAKwI8V8olEdUnTXbyuxtM
	ePPrZ5F5Ghj/oGRV4egR24EJOKh4DW7JnbZn7Vt01BJb9zxJ9dul3mClX8470Nf9cMrOO3BhuBU
	V5rNyKhKx5wLws2qq8ja0K6pwQhq/FacI1yBT5Cxp3LXtzdiOtWNlBonxf0fKXykdFrm7eRCzgF
	uOiB2N61I6WKRkeyshY+W5sN4rJMhNHssh
X-Received: by 2002:a17:90b:1dcd:b0:3b4:1bf1:988a with SMTP id 98e67ed59e1d1-3b41c975107mr38723295a91.55.1796211395500;
        Wed, 02 Dec 2026 03:36:35 -0800 (PST)
X-Received: by 2002:a17:90b:1dcd:b0:3b4:1bf1:988a with SMTP id 98e67ed59e1d1-3b41c975107mr38723272a91.55.1796211394951;
        Wed, 02 Dec 2026 03:36:34 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b73b2b3sm31078342a91.2.2026.12.02.03.36.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 03:36:34 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 19:36:20 +0800
Subject: [PATCH v4 3/3] arm64: dts: qcom: Add eFuse nvmem cells for
 Ethernet MAC addresses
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
Message-Id: <20261202-nvmem-byte-mask-for-split-macaddr-v4-3-039f1b0afeca@oss.qualcomm.com>
References: <20261202-nvmem-byte-mask-for-split-macaddr-v4-0-039f1b0afeca@oss.qualcomm.com>
In-Reply-To: <20261202-nvmem-byte-mask-for-split-macaddr-v4-0-039f1b0afeca@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796211383; l=1722;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=CH0BueJHMdUGvlQm1Dz3Mb23NoHf6wh4duU+iuOeyhM=;
 b=o9H4LBj3wDv2dQle08MIbZ4X7o0W4ANjBbeNQgnqUz6H1+mTfz/vqLmrzmhQq8MBOeO8H/tBt
 H/1WieV7m0DCzpl9vjAtepJ96A6I2yCJ1zrLCgAGk39UV0GEtLaxhm/
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Authority-Analysis: v=2.4 cv=K5+3jCWI c=1 sm=1 tr=0 ts=6b1002c4 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=MQD3KQrEEL3jYbjohHwA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: JmRN-NBpnifwjUw7z8-Yjy3Ze28zOCBE
X-Proofpoint-ORIG-GUID: JmRN-NBpnifwjUw7z8-Yjy3Ze28zOCBE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NiBTYWx0ZWRfX9YXaT73xdgFn
 lpBCogHBO/23cjyQ+459v4SXofy2bKPkZBcB3KExfWO12itlqyVF+VVlkAE6BW7F2NXRNozjYkl
 014NDJm2VmNzWuD0wnaAs1H0UNqKUDk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NiBTYWx0ZWRfX/G98Dap4dY4O
 GR1zuOb8ZrK5qtBbSai7qinOU7PXHthtyQUY/YCJ4Xvzyss7ORlj2T3VvXKYTShMCViB8OU2Wcn
 AijKIY4OFX/3flA1XN3MzjF136hhIT24nRETEsg2aKaJxTAMn0zvCRuQJYXt7Qi10+msVSuNILa
 v2Zh64rLugM7bj+RSYFgFApaiXxDWVDA6tgEGJZtzi47vMED3Tv46Mh1BznKmU+rZgrA2FaE7W2
 q3QuJq+Hh/DBTsiTY5pwsDNVJmC/KiCRaRNuCvSPEZRP2Fday+x40VLxbM874ok+7rovL4phwwf
 qUkYC+o8TxKJEzyWrC+v6w0lrZw0vu9MhB4YXfsiROkd3biCSz9OS4NUsL72fmEl8vprwN+L0YS
 aE1heGodidO0sfUhoCvJZ6u+j/Wm9QAGaQ0+zaNpBv544+IC9JANqqoaLU2mRmencLAej531uEI
 2jwLj3ktg8e2tCJ7haQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 phishscore=0 spamscore=0 impostorscore=0
 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020046

Add a QFPROM eFuse node to expose the Ethernet MAC addresses for
EMAC0 and EMAC1 as nvmem cells.

The MAC addresses are stored in OEM_CONFIG8/9 registers starting at
0x360d4320:
  bytes 0-4  shared by both EMACs
  byte  5    last octet of EMAC0 MAC address
  byte  6    last octet of EMAC1 MAC address

EMAC0 reads six consecutive bytes (0-5), requiring no byte selection.
EMAC1 shares bytes 0-4 but takes byte 6 as its last octet, skipping
byte 5. A byte-mask of 0x5F (0b01011111) is used to select bytes
0,1,2,3,4,6 and compact them into the six-byte output buffer.

Only 8 bytes are mapped to avoid overlapping with adjacent QFPROM
devices in the register space.

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord.dtsi | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index fdbe290350dd..cfe1f39648fb 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -1471,6 +1471,28 @@ rng: rng@10c3000 {
 			reg = <0x0 0x010c3000 0x0 0x1000>;
 		};
 
+		efuse: efuse@360d4320 {
+			compatible = "qcom,nord-qfprom", "qcom,qfprom";
+			reg = <0x0 0x360d4320 0x0 0x8>;
+			#address-cells = <1>;
+			#size-cells = <1>;
+
+			nvmem-layout {
+				compatible = "fixed-layout";
+				#address-cells = <1>;
+				#size-cells = <1>;
+
+				mac_addr0: mac-addr0@0 {
+					reg = <0x0 0x6>;
+				};
+
+				mac_addr1: mac-addr1@0,1 {
+					reg = <0x0 0x6>;
+					byte-mask = <0x5f>;
+				};
+			};
+		};
+
 		ufs_mem_hc: ufshc@1d44000 {
 			compatible = "qcom,nord-ufshc",
 				     "qcom,ufshc",

-- 
2.34.1

