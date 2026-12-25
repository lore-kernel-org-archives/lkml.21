Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798182555;
	b=y8f1jvnLE/I3IMDmf1HH5l9Q6JOOKtBYz+dGhIu0UhQAn8OLBHOaJz2/93M6yVrMMvRg
	 HMaSfPwr2nZFpM9IFyNZp3753w7LoIRzMUK+CroEGnGunZdD8DVyup5A1HU869vP2GwCV
	 IuTiwmF/7XOx6vKu+K5aSZ3m7pVDQ3JMLB8Cpnh20nOScmWVjt+0bi5li/nRZbFWdvYki
	 /R71vspPhVOZppQaIo3hy1f6fdwvqavEdk9qtnaaFPL7YGdKKoa1YNdVlT1KllTjIdJyL
	 LVJl9owXiPlOt7gvwQAZ4eVnhU9vZdVp1VVYLEfVpmM0NjC4MLW9NX5ubOH2CJ0oWkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798182555;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9mC5Qxj9dkBL9HzDWhGR1z1txkdK9mhCp3qGFOm/JKA=;
	b=23UGDh6MGD/Zh0DejJ1Fyum7j6Chbxct5M7z5JutDC/Mw+76LJ1JoaYXfbjJ67bDdXq9
	 iM1Npft4MU80qThqkwKGCrJK9eqZh92do6SOpl3//TaKAuwTMskGQgKzAVFXsnCO6wwrF
	 UxgHGWKlsKsid4OJKmGnwOUpOgRymbP8B2K0UDxkU2jy3TfmLbIVes1sVa2U1dEqmg2di
	 Nre/Z9dTTAsC/eKsVlGyzYCZQ9PdX6kb6T1/tWVqeAa3szSzuaayfMxMOPgLSVYWSqrcq
	 /MfmUxO8bU6/yV1/w5Pmp0+pXXwx4evBtQ1Fqp5yKzE57HPv1ebu4R3nZHf/SAV8hQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="gBf0U/df";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bs6395u7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1317C606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 07:09:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1317C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gBf0U/df;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bs6395u7
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP41FE42588991
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 07:09:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=9mC5Qxj9dkBL9HzDWhGR1z1txkdK9mhCp3q
	GFOm/JKA=; b=gBf0U/dfdfM/mcDyIhcAry/QE0aNUXDsZD0ycepzC1wcHLVSWVC
	cO02m6PLR6XqI6dtUSw25u8T9km49rYrY0Xqwewj4XdInHoUeTKZP9rfRE9jmdQN
	JOm/qvXpe0rjZPEDeAEFcPL+D7P6TI+LuRALghOQomyYIjT/G1P64jXBmP6o7Wbz
	+k0lMS2LPRF5wAuxuIsyQN8i/+ObJv9h+w2PsG6xVHC87UwnYDBvqwgGOUFoX+3T
	1KC8opUc3WClXqtikdPbSx/BOPxcNqDrkcxYaOf35oRLAXviUiQBvCF+0stLqhJI
	Tw1+zTSgWdOdeUxl7qpaJdX93R0f/1D2TPw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsbug8wgd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 07:09:13 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38d06971444so2939859eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 23:09:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798182553; x=1798787353; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9mC5Qxj9dkBL9HzDWhGR1z1txkdK9mhCp3qGFOm/JKA=;
        b=bs6395u7+HrmRRE/iib6basyT4H3y7zkokdjl5DIrdB3iv2Kt3t2rowCIsE9kBh7V5
         bm7ADTV8HGBkvTMopc3bfFveJ2YUVL3ns4z6EewKnxNxjwVnJt4njYmAd1B4ivKuGOfw
         7p+HUfRpNXUxzValRk9vPr+Tjrqa3Q0Y8tDAMRYO1p0M8qH+bhTn1Rdf03y+U1Kn+gy/
         ++Uoab8hrUV1/KYzSHmMk9e/wNNrItFH+M5xmZ7J9Hacl3i4b1OdawQA/LNsoATMt2K4
         UoiZktE73BosKm49HUhbTeGO9W2vzvkUN9IMRvXlkHWV2zhzxmDjEqpspmYfABH9j4mo
         i1Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798182553; x=1798787353;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9mC5Qxj9dkBL9HzDWhGR1z1txkdK9mhCp3qGFOm/JKA=;
        b=HjQmM5p9k7Xj2MJKkhmv+esgf38oTqSLqPSUpMwzzacE2LwBHROEakoJ7bkejFIR+p
         +iVJ9HNvaIdf68SB5qXU/MU1EH8XnDpo64BmIL5i8BFJiFIexnnjQZiVLcHxnfkU3rdq
         C5g2dUX/tYnuK7Vyz9j54EIBtnOfZIhn58GtdJlCmbVUC4LaJT+H8owu34BYl7GjjslD
         Ne8SPiy+opmxTU9DpUFPBxFU0ZNpQuXBziZ29fJqpmZmK8Xjr/JkD5Cs2cenCysEqAaR
         BXUcreOEI2KZMTmHpExwnXGurMLxEO+IAZiVuS6TOtsHskc1Myhter1xpiQbcL5UCAu7
         M9Rw==
X-Forwarded-Encrypted: i=1; AL+hErG07bYXWjZ+bN2XdGMmlbBy+1j8fRhIbtB1Yoldn19wE79RFJeM1jwVhBVs7GqhK5uWLA9ckwbj9bXFOrQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLE1SnwPWBdcB5cFN1kBprV9O96qqgQ1cdlqxMs2OWUoQC6+rW
	34qE4olrsSFnH4ZemJI6mpBX/9tl4v+lsewe0lxZBsJF+1OWfWfUF9n0krP88j1gmNsFWApSJvX
	UzEKzCOuUUG+oj98MBfjOTBQXPn1OyIN17+5DsDsQjFFWPpl94W92beLSH/rHBHdRHHw=
X-Gm-Gg: AZFdTZdJwDBu6n9dBJHdWbvCXXpsAaYbmoHhnimsicFwQ3KSnPanZSR1emj823Rclnj
	CPM+l4/UXIPBXqGnRLNxr2FtqFKcu9tGuIc2EZ8dV6wk+sHrHzXyrKI4WZmFzEsj0KvY3Qt+D20
	VqJ71hVgqwYSDMMAkIHon5H54FVe/6UCze55LfslPVQDT1ZHD21ACh++LCh/8GL4qFEstq+w+8n
	GjLGGrN4kkCAQURoVEMHvtbfXixEklX+9HwbK8wECfG0lT+y/XZ9Z7yXi+v6PuSzQMHBhcvWpuk
	IqG1owETpnJOzqSSk3MVLDoayaxxEVz160phuIjvdGRmgovFBGt+AX4OEc6vx1jmqICC56LwBnO
	erhHS9usS57IQDJCIRptDoFPTLho3RWKJZ5FjxzZCYpTy6V7FJzvfgYwrjux0DLEcIs1GA3vtCC
	PKahZyjtYyhCOpoPJ46BnV55lvpPzc8JKca3G2/3Ve2cc=
X-Received: by 2002:a05:7300:3b0c:b0:38d:24ee:5965 with SMTP id 5a478bee46e88-38d24ee70a8mr4291948eec.19.1798182552813;
        Thu, 24 Dec 2026 23:09:12 -0800 (PST)
X-Received: by 2002:a05:7300:3b0c:b0:38d:24ee:5965 with SMTP id 5a478bee46e88-38d24ee70a8mr4291919eec.19.1798182552230;
        Thu, 24 Dec 2026 23:09:12 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm6031971eec.13.2026.12.24.23.09.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:09:11 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC v4 0/3] arm64: dts: qcom: nord: Add display support
Date: Fri, 25 Dec 2026 15:08:58 +0800
Message-ID: <20261225070901.1302584-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-GUID: ylKIxEFNC5QO5G2fdvW5oetBXVBx2dx6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAyOCBTYWx0ZWRfX+ddaKTfMcHpw
 wc9q21EdX04B38/g+hajQXXo1qVov7+NjuIpE86jYvaLJXobPwxp4mOloHfKNeK0n45kipeX0fs
 hxQxMzamCw6ejuahINki90JxlhiRqVxBcKUKWnSnzPoGGyItWNCjG4VxN/sAA/XIDa6O/TijtU7
 IRLWfb80WnvgeVo1pcFUcjeTv3wkU8VOg8t6EPcS6U1PJpEAx62C1N9lJ/itWO+g/zKcsKa2Rp8
 FpVoh2k4EUGO7XHrsxN2arXlC6P9kfRU7SYSKRfEle3YDF3Sv0wikXSSETiHaO9MXGNMBHQv1Tl
 nNf5xTsOrYuMvZBC9CnNSe61RGBtra3b/RzNIW8HNqmcBGppXQZvah8c91k7vIlfBkeZ0OEIhXO
 FpdyILuHw5fO2tAQyznjoODtGisBeMVuL6PzQb/BJRW6uBTepzmtl3kdcTY7ZrIlmF6eHN27RRI
 mC2YwZtJJUL9282+M8A==
X-Authority-Analysis: v=2.4 cv=Yq+a1IYX c=1 sm=1 tr=0 ts=6b2e1699 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=0NedIShEMx2EkoVab7AA:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAyOCBTYWx0ZWRfX8zgD6A8db1qw
 cB7m+0h3Rf7iOH/ZOKfd6aNqtMQWAyrTIydA6+y83pgXmTSDkaeG7X4LrDIsEBOQZo4iZhR1UEp
 Rb1sw3tUZi81+tViQRUvwjgLzi2IAJE=
X-Proofpoint-ORIG-GUID: ylKIxEFNC5QO5G2fdvW5oetBXVBx2dx6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 clxscore=1015 priorityscore=1501 impostorscore=0
 malwarescore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250028

This series adds the display and remaining clock controller nodes for
the Nord SoC, and enables the eDP outputs on the Ride Embedded (eDP0-3)
and RRD (eDP0/1) boards.

Dependencies:
- [PATCH v7 00/10] Add Qualcomm Nord display and eDP PHY support
  https://lore.kernel.org/all/20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com/

Changes for v4:
- Rebase on next-20261221
- Update the dependency to v7 of the Nord display and eDP PHY series
- Add "qcom,sa8775p-dp" fallback compatible to all four DP controllers,
  as required by the Nord DP controller binding
- Drop the unneeded #address-cells, #size-cells and ranges from both
  DPU nodes, which qcom,sm8650-dpu.yaml rejects as unevaluated properties
- Link to v3: https://lore.kernel.org/all/20261029034728.633495-1-shengchao.guo@oss.qualcomm.com/

Changes for v3:
- Tag the series with RFC due to dependencies
- Prefix DP PHY labels with mdssN_ (Konrad)
- Share a single MDP and a single DP OPP table across instances (Konrad)
- Drop odd blank lines in OPP table and redundant comments (Konrad)
- Link to v2: https://lore.kernel.org/all/20260920091930.2215803-1-shengchao.guo@oss.qualcomm.com/

Changes for v2:
- Rename label mdss to mdss0
- Drop clock controller DTS change from the series
- Link to v1: https://lore.kernel.org/all/20260918013740.1355096-1-shengchao.guo@oss.qualcomm.com/

Ritesh Kumar (3):
  arm64: dts: qcom: nord: Add display subsystem nodes
  arm64: dts: qcom: nord-ride-embedded: Enable eDP0-3 display output
  arm64: dts: qcom: nord-rrd: Enable eDP0/1 display output

 arch/arm64/boot/dts/qcom/nord-embedded.dtsi   | 407 +++++++++++++++++-
 .../boot/dts/qcom/nord-ride-embedded.dts      | 124 ++++++
 arch/arm64/boot/dts/qcom/nord-rrd.dts         |  62 +++
 arch/arm64/boot/dts/qcom/nord.dtsi            | 260 +++++++++++
 4 files changed, 845 insertions(+), 8 deletions(-)

-- 
2.43.0

