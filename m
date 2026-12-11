Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992596;
	b=LLTtN/scet6M/rnLy54LidT5GYZokiyCYa9QbQ4pJfHAIEQ3YZS3vIUqLY/wg3C9go9X
	 p9bEi78BM7TrZ0LPSZUBNHN67EOZpXPbQ82oqTwMv8+XMaWDXtY6vfpm82tPVEQmMB6WG
	 cpKEAWrdMcVHfl5ZRu0IW9iIg6UFzLNOanq7Q4IxDNE9SDGE8dXGrh9ji4w9DByZQhNrM
	 w8IdmZePzqRIid71STb3osmUdkRChKZdw4zas2IXEw3WpDd2JPxMVMEV48ZB7zHapsOhF
	 ZG2xsSY85KaQ0pdcr4RZKu/uEDC+np8y632Rns58jCBH4EQUQwOrLKWGTdZrrosBCrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992596;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UamJhJQShdA1q8tbrdyi4WnrwbVFwHaQ8hxh/0dDJ2k=;
	b=bfELoUnlWUy5Q0VWX/8yqtfqUIHqZcdcDVyBxBgk/eLzZ5JKQfYyZ64ad6eIz9ilFfoJ
	 viJQa82OvWspYvhRAWSM/0B6P2R+HxYIK3G2YH2OsVhDANlt9Sl3H5y+4mFMkC1gvoSOL
	 aE61nP4Cjs3HYy5w/RUFuU/rmOuxL3PUJiIUR1hHZCQ3o+qonsObbe0liyHnT34SQYoKt
	 WRJxzB0wy35ZjnJJ7QiWpP1s6iUsG5HASezxl8LBtH5ETeHLCQnEmunaVqK3bCfmJMqTE
	 3TRITItvEdYF2ajE9NJi1G60lblUSvZ+O/qEYSxVvJ9ejMYPflzRqAh+/pF3IQOps9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gzclvxvq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gXJgdgX6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CB2E60A3802
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:36:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CB2E60A3802
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gzclvxvq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gXJgdgX6
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pVxa2019493
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:36:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=UamJhJQShdA1q8tbrdyi4W
	nrwbVFwHaQ8hxh/0dDJ2k=; b=gzclvxvqjtknq+6/C9aEzEwjHANRdh7bSoaM3J
	ChL/USDRSRoxnhEg7SO4CFFapf3jUxtNLbm0X0mfToyio6pHDcbGoGVS6CxTQ1l5
	GXGYmeVhgzdijVSlLm9JPUP8ggvttyW/lxOke4NB/eWv1PLRMKqPDtcxjQPQQ3dl
	OXWUk0xZqkWbhuCtZdDf3vZjjQydPnc+7V03XkHVA0PbpkpzTs3/MG+sTMzCphDB
	5w7Bz+FkH5GF2c8KUMh+AeXFN+yaQlXcuYYZmIWO89h3EhQPT4xBm7TBf14/QAC/
	GjM0V6/u8daaDCPXL4vE9idWmqCQGYne6MVFMjVM7mI2r/UA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1uaat-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:36:33 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f040c6e0ceso8138535ad.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:36:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796992593; x=1797597393; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UamJhJQShdA1q8tbrdyi4WnrwbVFwHaQ8hxh/0dDJ2k=;
        b=gXJgdgX6k7nFg+JfWzWcetWsWfuWrvgvJ4uOCXd6cgPKA2tnM7DoWPMYUHuO5G847x
         H93rzBUHy/IFhK+gEGQGJuIQn1VGFcsuFPj1+Mxwgw2vwCLRR7WHofOf8PHxMNy8FKPJ
         aZDz4IkBsJ5HMPYl1u+UcwLQLVrvKXCwrqsgcx3dUeeW/6MKmUotsWdohHThd+Wmpdya
         ujjqotgTMZwwcTvs4RYCvd6tonnZXY25/ckRoIqYJQN1DVidFNIDvrsM3QcWq9qacl8R
         JjbqIaZwCjhu+ALGQXddYKSmvtZCaLCs5SwpLBlPd5IEolCqKlIuIENayOGasIDiVwyf
         XMHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992593; x=1797597393;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UamJhJQShdA1q8tbrdyi4WnrwbVFwHaQ8hxh/0dDJ2k=;
        b=OtsQztjdCs8nWlTBJjLqtlWcvgFcOgMGOOjYMGrFEWGZ+qKPsEf/vw9ciVu0IHjRJv
         uarQxd/ZsoY66F8VQdfQnInVKrUOtSEAKJkuKGwDMlFw3al4Fe4p7nwyH+jeVafysrgX
         alrZpiDhKewdnUJC/sWLs2RsM4Z1Ud7aBNOZu43yZxt+IzrnAvJbEz+M+Ka03MV+ITkR
         fuA3nMS9UWXAakxhoul71h0Itzmequ78JVtqCbMR0+RUBa0SbI0AIEQlCNaPVVRovTrr
         NGhZis5WEzxOohOU530lW/fj+4lnAhFW07ayZrSCZe/z2edIc1j0I9lc5mXnS9BJLwMX
         WlRQ==
X-Forwarded-Encrypted: i=1; AL+hErG1PV1Y9OIAw/kdhf5zGbpFL/aIyk020nCKHTOkhqnwHFpd5Vfj3NnbFNU6OxxLgZOra8lLpjXPrz7ol7U=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIRLHkdMqTlCOoi7srAxCOH415a7xsWrH06M6Cc1nJN0IOFbaX
	JK/aF8WO1seJ1YgQy2HdcOflPekvS66ltNxxI7cn3B4cvu8nv97DV4RW7pwImjGjEp2jYiCJJwd
	WcE45uVwTpjpNpqaAFtUyD29UUM8HID+dUzRZwBMqmFDntKNyfQRelzbZ9Clkw1tWBI8=
X-Gm-Gg: AZFdTZehep3ujHZUKHubE4ovqVj7r0lywpktJbhsIm8NaYCjPgxV8p0q+0T+543YT2j
	6VM1TxIdp2fSVSmTc3GJzEoHCKF8SYI4T8Xq4wVkP8jRUTlhviiiWScGBg6l4YtSksC8nU1EiyR
	u/i40B2rbKnY2a6BHSJyZQ3johuqtmIQ/TQse4+SpCMJqav6Ru+myOFsXMZ5zlThf7guI2k4QHe
	Y8CsIvlnerYzqVRZwL7wxv9D+DT5mmc7QS1VHCRfvQ1hC9LmYZ+V1C/KS5PC0eNLIDgU1gDKzUs
	pQ6cZBlAlYGVWRD4teRIEUewcMDWOP1/4dS0heNfmzslBQnfSVWa0ZdEW0zYVqVYcOJ0T0qGxcG
	DbXxDKceLV+pxlcCY5E+PVAkfYMod3I7Lc/wqsIoJK3UnS3FBkX8byerV91HmI6rahOQTNtH7zy
	znCBTs
X-Received: by 2002:a17:902:e950:b0:2ea:778e:8652 with SMTP id d9443c01a7336-2f47bb20765mr25412725ad.14.1796992592502;
        Fri, 11 Dec 2026 04:36:32 -0800 (PST)
X-Received: by 2002:a17:902:e950:b0:2ea:778e:8652 with SMTP id d9443c01a7336-2f47bb20765mr25412285ad.14.1796992592019;
        Fri, 11 Dec 2026 04:36:32 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9b8413sm16976125ad.75.2026.12.11.04.36.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:36:31 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Subject: [PATCH v7 0/3] Add Qualcomm Hawi I2C CCI and Hawi/Maili CSI-2 PHY
 support
Date: Fri, 11 Dec 2026 18:06:20 +0530
Message-Id: <20261211-hawi-maili-camss-v7-0-708d817d7e59@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAETuG2sC/33SzU7DMAwH8FeZciZT4nyWE++BOOTDoZHWlTVbA
 U19d7KBoIeUi6W/Jf98sK+k4JSxkMfdlUw455LHYw3mYUdC746vSHOsmQADzToQtHfvmQ4uHzI
 NbiiFehWDFI4xjEDq2NuEKX/cyeeXmvtczuP0ed8w81v3H2zmlNHgvZeASkhMT2Mp+9PFHcI4D
 PtayM2c4dfhjLccqE4KnQCA6GwXNhyxcgRrOKI6nZHgg7MBE2w48s/hTDccWZ2owAbjTGe83HD
 UygHVcFR1uLTCm6RtDLjh6LVjGo6uDkvSSoleCy8azvJ9zAlPl/oW55+LLssXY7cZqjQCAAA=
X-Change-ID: 20260923-hawi-maili-camss-b5dc43a00ed2
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Bryan O'Donoghue <bod@kernel.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-media@vger.kernel.org,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Wolfram Sang <wsa+renesas@sang-engineering.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796992585; l=5775;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=KgVmiUKbq6dzUecp8BzOMHM9oNzWcf/9kBLu5WYBeAQ=;
 b=yMdFMsZILpqe5XtfG3pPcXxMdmowxS7iCRY+9ssNPTGb9ICIrDbeD4vQI3WBn2+XCo/pB+L76
 3rr921zFk9HDdmWr/t0SarXvCAFVjXtXPEeQWhCSJMgTqrK0xeHfo8F
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MCBTYWx0ZWRfXzD57CVZifJJ7
 3QpJ0tfwo7QUU7rxQAVsL/KqBpyn4ScPmbV0qu81FYJbu5wBUHup2yQfecpGPakQoZH+TbS8J7o
 sARlTh/ahDKnEz27p//tg4/ARopFJ7/Jjx+JfOzg8vseKeqbI8EBanYMAfgV9ic9M5WUM7em6JN
 XnXbLx1BGqynucd3EVqO3j1G5s8al0vOfSMqjm+/jyoQVNYFvtg+2TntIO1HvP+ed9rV2xeTCR1
 zIxpIzz17MoLFxEWDg1pZstZ3DQa7nUMElN2s1/T8SohEvNCL+JaWpvmsb4GwcrBeU2kXjWfbfW
 rqZkdeuDoOGkO9oyVnk94fWqfbDpmNAUEpFnUSP6CwuaG4jtRWD31+ns9UHpXHsA27fkbJXw/Me
 SyNs3+4fI6f5lvHIlItuhhRDE9FkmDNeKhoLFG8+Nf7YXHPjHm++d6s+rGpPhwYX6GQlKNYUcqu
 tgtFa/0w9J2UzBcKy/A==
X-Proofpoint-GUID: 6BKohR3C0691iifDW9x2Sd81_X_dvwVr
X-Proofpoint-ORIG-GUID: 6BKohR3C0691iifDW9x2Sd81_X_dvwVr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MCBTYWx0ZWRfX5wxMng8zbVwW
 uav7UrhLa8J5WJyRRxwlFCYeSJdPlnOxO8P1X7BjKLQRpwiLjp5mJLKQImKJxpnHVyZKualANOw
 +Il/KN++fpo6TlQMs1Fxf2CL1zUWUZU=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1bee51 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=MdiNbCTM_Z-SUpbbCTEA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110050

Hawi and Maili are recently announced Qualcomm Snapdragon SoCs [1].
This series adds the I2C CCI binding for Qualcomm Hawi and CSI-2 PHY
support for Qualcomm Hawi and Maili.

This is a continuation of the previous combined CAMSS series, now split by
subsystem. This series carries only the I2C CCI binding and CSI-2 PHY
patches, which do not depend on the Kaanapali/KNP CAMSS media patches.

The CAMSS/media patches from the previous series will be posted separately
against the media tree where the required KNP CAMSS prerequisites are present.

[1] https://www.qualcomm.com/smartphones/products/8-series/snapdragon-8-elite-gen-6-mobile-platform

Used following tools for the sanity check of these changes.
- make -j32 W=1
- checkpatch.pl
- make DT_CHECKER_FLAGS=-m W=1 DT_SCHEMA_FILES=i2c/qcom,i2c-cci.yaml dt_binding_check
- make DT_CHECKER_FLAGS=-m W=1 DT_SCHEMA_FILES=phy/qcom,x1e80100-csi2-phy.yaml dt_binding_check

Patch grouping
------------
I2C CCI bindings part for maintainer Loic/Andi (1):
[1] dt-bindings: i2c: qcom,i2c-cci: Add Hawi compatible

PHY driver part for maintainer Vinod Koul (2):
[2] dt-bindings: phy: qcom,x1e80100-csi2-phy: Add Hawi and Maili compatibles
[3] phy: qcom-mipi-csi2: Add Hawi support

CAMSS changes will be posted separately because they depend on Kaanapali
media patches.

---
Changes in v7:
- Rebased on Andi's i2c/i2c branch.
- Adjusted to the new base where Kaanapali CSI2 PHY context is absent.
- Picked up common_status_offset from linux-next to keep the PHY driver building.
- Link to v6: https://lore.kernel.org/r/20261127-hawi-maili-camss-v6-0-0f4844eb63b3@oss.qualcomm.com

Changes in v6:
- Renamed Hawi lane register table to lane_regs_hawi_dphy - Konrad
- Link to v5: https://lore.kernel.org/r/20261125-hawi-maili-camss-v5-0-1483b7f68dce@oss.qualcomm.com

Changes in v5:
- Fix correct patch history in commits - Krzysztof
- Rebased on next-20261124
- Split the I2C/PHY patches out from the CAMSS/media patches.
- Drop the Kaanapali CAMSS media dependency for this I2C/PHY series.
- No functional changes in the I2C/PHY patches since v4.
- Collected Wolfram Sang RB
- CAMSS changes will be posted separately because they depend on Kaanapali
  media patches.
- Link to v4: https://lore.kernel.org/r/20261106-hawi-maili-camss-v4-0-d528c7a797b4@oss.qualcomm.com

Changes in v4:
- Rebase on next-20261104
- Collected Krzysztof, Loic RB's tags
- Added Loic patch to Scale the CSID clocks with the CSI-2 link rate
- Use 8775p TPG resources instead of x1e resources
- Align tpgX and csiphy_rx clock names with the 8775p platform - Vladimir
- Remove redundant CSIPHY resource definitions by introducing
  compatible-specific code and keeping .csiphy_num instead in the
  resource list to denotes the CSIPHY number - Vladimir
- Example Address should match your first reg addr in Hawi bindings - Loic
- Link to v3: https://lore.kernel.org/r/20261030-hawi-maili-camss-v3-0-9742bca8cef2@oss.qualcomm.com

Changes in v3:
- Rebase on next-20261029
- Squash Hawi and Maili CAMSS binding as a whole - Krzysztof
- Add description for IFE and IFE_LITE IOMMU in CAMSS binding - bod
- Correct the lane count variable fallback path - Sashiko
- Add CAMSS top region to binding and DT - Loic
- Use split addr_update/reg_update in CSID and VFE 1190 - Loic/bod
- Add SOF and EOF enable bits with top level RDI status offset to
  allow their corresponding interrupts but not configured on - bod
- Move the common CPAS/GCC AHB and AXI clocks to the pm_clks array
  drop them from the VFE clock lists - Loic
- Use the GPIO function with bias disabled for CCI sleep states - Loic
- Collect RBs from Loic, Krzysztof and bod
- Link to v2: https://lore.kernel.org/r/20261013-hawi-maili-camss-v2-0-fc93222da89c@oss.qualcomm.com

Changes in v2:
- Not an RFC anymore
- Rebase on next-20261012 and drop the external CSI2 PHY series dependency.
- Drop DTS patches; they will be posted separately with Maili DTS dependency.
- Collect Reviewed-by from Konrad, Abel, Bryan
- Split CSID and VFE 1190 into individual files rather than in separate
  combined Gen4 files - bod
- Remove reduandant is_lite condition in CAMSS CSID and VFE resources - bod
- Replace bias-pull-up and bias-pull-down with bias-disable for the
  SCL/SDA pins of CCI nodes in TLMM, as internal weak pull is inproper
  with existing board level pull up resistors - Loic
- Drop the unused reg_update_after_csid_config flag
- Add lane count fallback path for CSID RX configuration
- Add Hawi DPHY support by tuning register table, which prevents
  potential stream stalls and SMMU faults.
- Add a standalone Hawi CSI2 PHY compatible and make Maili fall back to it.
- Resolve conflicts introduced by Glymur in CSI2 PHY binding.
- Link to v1: https://lore.kernel.org/r/20260923-hawi-maili-camss-v1-0-cbbb42e534ef@oss.qualcomm.com

Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

---
Hangxiang Ma (2):
      dt-bindings: i2c: qcom,i2c-cci: Add Hawi compatible
      phy: qcom-mipi-csi2: Add Hawi support

Nihal Kumar Gupta (1):
      dt-bindings: phy: qcom,x1e80100-csi2-phy: Add Hawi and Maili compatibles

 .../devicetree/bindings/i2c/qcom,i2c-cci.yaml      |   2 +
 .../bindings/phy/qcom,x1e80100-csi2-phy.yaml       |   8 +-
 drivers/phy/qualcomm/phy-qcom-mipi-csi2-3ph-dphy.c | 135 +++++++++++++++++++++
 drivers/phy/qualcomm/phy-qcom-mipi-csi2-core.c     |   1 +
 drivers/phy/qualcomm/phy-qcom-mipi-csi2.h          |   2 +
 5 files changed, 147 insertions(+), 1 deletion(-)
---
base-commit: 143f66d58bc403e3dc36acb86b023c87e2809a64
change-id: 20260923-hawi-maili-camss-b5dc43a00ed2

Best regards,
-- 
Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

