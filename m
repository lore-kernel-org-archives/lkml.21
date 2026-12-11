Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796962354;
	b=O8ZF3VKXCLlOa0IhPvdGseA7JPm7hchBUDUeKl5s3aAMfRFGG1aOqvNLrBf2+FRSUhpt
	 JPjSLQfKedzFD/599dPRppFT9htONxUGrRQbbz+Xwuc3ZaZYqJVRwuxUpF1J3q/uVuPkA
	 ilINSk190Dzw9cvE8/dAam6p3NqlUUeKcRQyB+tbTvXH3aUrmXu20aIrEYkS1nkfXZqF1
	 Fej3twZjxNiJwqJkcs/F9NCJPO0XTaqT7jOIidRE29GdZCrD9aQnEw+TMCPwHnaTgRNjA
	 de4XWYCBbvQ1+I4I1BqFwk0QD1JN6tqtYiBEnEmrwqjATJ6MG4KXzk2sMtxbrEHhEuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962354;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tkfEhJATf828qNkADDRtTB5VXw+YOlmIItlspKMdNO8=;
	b=seiPNx7a/mndjg8fzfoCXgIO8depPlmzUpcEBlPiSCih4J7QA1zLkg4x5MNpt9tx73+W
	 0CaZOxodDQ9VEJzXSUJjeXiGJgEMCtT1WjfNCe4XhF+PtBZrCCZ3WRO+kFy/O0A9lQDdh
	 rK6qfdHnyKxMWIWi8BrqkkyGTqPHvP0tnsXJVQj5MB/oxB4Ga7PyvR3OdNnHSWE77+K0L
	 cbvVMP4UkKaJFvD33L3kaDbj89UDSr+0AntzoSSZRYZc5aljWPdK4jgCruioT2dE9wqss
	 6Jnqazq/2NT0KefWacNt0+Qf/MRuQhQwUJR0NT1gRPx3E1qtWtELoTPoIgj9N01I8nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eWwUMejO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d9FuvJwp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0373B606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:12:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0373B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eWwUMejO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d9FuvJwp
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB2wpPB2319213
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:12:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=tkfEhJATf828qNkADDRtTB
	5VXw+YOlmIItlspKMdNO8=; b=eWwUMejOvGW4B4VD8syYW+rM4Wdw7CtTrlDftX
	WSb03ncFXGSxnMT7k5l59K3gsHYG1pDnPXlfoHN/Ayl8ZX3/DzdPHZ3ZJzC+ahin
	LUSy3CCLYnuUAhN2kZCKhB+DKACP71NTa4lEhUReOM5FRAcxr8I2ytT5MozW/bIv
	qwvfY2aGqpxSUn+1UCg2DLYuDtyvFja3IT3EpdqWZhzP1BYAzmdpdLWdbBFd8sHX
	g1d/CiZlacv1sbTCMmYUFR51Wt5D1ktyIB3p6nqIQaqEuMTRdhhIbHVIxUJQ8ues
	/9dQLYbXAxKKWTMaIgLuWCF3FcF06FYEuE6FAdp8snAIF5Zw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hth9ey-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:12:32 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-341eff9e381so871651eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:12:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796962352; x=1797567152; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tkfEhJATf828qNkADDRtTB5VXw+YOlmIItlspKMdNO8=;
        b=d9FuvJwpCvt4j/DYbLerSNrjYDA8iQTScAYr2w/CImbMai1HiLAX3YByrZzj7c4081
         Y/Q/PzpbpQRx4H+n1zg1oVkUQALjSTe0LcuTbEA9dTwAziOGQfxYIimU4ALOScmBxomH
         DKuaJ54kIbwLkTR7AWdMP+GThEfNdvZquO0X3bYFg9K1IoOTbpamFAWdPvbHRCCduQqd
         mdDAqnLFkipjNDnSUQlA4irZlh7Ojgnnm02G03seBT7aRGQR3V2QOze/A12ynt1bk4fL
         GzTMg5QVnF9jzbbNfmuvN59pSI+zLLt+s9j2BChyHk2hOniTvDutj6oGKRUYbfDVEo6p
         c8Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796962352; x=1797567152;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tkfEhJATf828qNkADDRtTB5VXw+YOlmIItlspKMdNO8=;
        b=O27rxNyAwaHs8LSkcruiuDtg2zELZqTWz1+tlNb5oFfcQ0bMzpKvrD6/Ed1m5TgVil
         cSbkIlPl++oiNb/fLJqr58nW8qwehNTzvtUP3GxiRiMPgqxNQonMkUpZeVO/HDF7e6j+
         N+gmago6Ov64aPcJXvKiJCeFv9V4xSu20kHdw8eX0FaNUVO67ySXlE11sfXKMTTwE0+U
         uYFkTgtOMPOC7LP5QOyExo0dYkraTmo0Qg+GJq80mesNZv9+6zWJIRUfP21qjV5jXDcT
         6lkwXD4FEdzi+VpPmbEKZetiPBOjIfY0j531ysM3p6vXxAlNiSDco/w5duCLKIEmIgHp
         WW1w==
X-Forwarded-Encrypted: i=1; AL+hErGpMzwumx+bGTKNx9m5VkJgDaN3ZxO4nN/4f2ZrugvI6G8do3CE2aR2D+LAXyqiOFquF+vV5oplDjZSUuY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8rjUB9EhSGPs4rIAOSfsupY8Zcv/S7RZzzDxZLERVjfbfTG/3I
	LKibnAKjR6wL/S8uXQpmkl0BCRWRUj6djibFBWw9BYyPOmmTTbo682P+BwpHhR/+Lzx0GbrzeIG
	g+DPEJzEtuqo4Z/Aiy67pyVg33y5/Sp3s99s76SAPUG26VKh0yw4tNcpyHtJHCyyNmxc=
X-Gm-Gg: AZFdTZcEebBTEFYtQ7kHhwT4iegATy0EFm96OjWcifQJ43QVMMJZtiGBug/6nbOuewb
	yc6ps+y8iA/YcsIAbkhXzTgBoDhm3fmYCzDyuacw3BtOZDjDu+AzAexGdsGo3RWTd8ic/PK6R6w
	3rZuw7Uo6i0d7rysrtdBCGCOrWKTd0n2F8wJoH1W4tN0fotvfXf3LX+fuTaDbETsgI5fiSGQDML
	7bDaSuzd5kWx07ifqt16CQZYpgda35HPOn2axbcYKTsU5ygERDUx2BcHiMHuVs0aEJqTFWXP4nm
	2pHxBlGhSrUJkJys1ThCBsz6gBooKBK6ULW+0jRJLD+FgUdCH4bWtOxpmBssY7W+yVrF3xDDaHp
	Z8plFyn4+cZsJ4TGmM3G2HqE4tixa1saYanA0rrXGYOMuIJx0IhcXUgw08e0rLYUm/r6G+H5Fh/
	pn2lV0zduMWrdYR8OT+e7g0x+VGx4IPds+sP+JbzWflx4=
X-Received: by 2002:a05:701b:424f:20b0:1b5:4b48:b9ee with SMTP id a92af1059eb24-1b614de3d9bmr1419362c88.26.1796962351667;
        Thu, 10 Dec 2026 20:12:31 -0800 (PST)
X-Received: by 2002:a05:701b:424f:20b0:1b5:4b48:b9ee with SMTP id a92af1059eb24-1b614de3d9bmr1419347c88.26.1796962351065;
        Thu, 10 Dec 2026 20:12:31 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c54848sm1273485c88.15.2026.12.10.20.12.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 20:12:30 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Jie Gan <jie.gan@oss.qualcomm.com>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH v7 0/2] arm64: dts: qcom: nord: add CoreSight debug nodes
Date: Fri, 11 Dec 2026 12:12:00 +0800
Message-ID: <20261211041204.948381-1-shengchao.guo@oss.qualcomm.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAxNiBTYWx0ZWRfX6xcUCXeiQR2B
 GgehNSKAiqNXZ6MbrL9RZFLBDT+tGgG9jWAGzCzTiliNwUJj5x05tnlkU9GHLPMfMy/oR/6/3y0
 4H0/J1J9VF+S9gvyat7CNcP0bThTyQL5lVrJdruSy3oDwcEDfYQYENbwK7C9FC+VR84EcR2T47x
 bapKrKYZd8M1Ogw9tXqjRuW9aeV4I1IwvSWgMSxPaGKd+trcimWnZ6ZouemfmwGfxQN9y1TYDij
 yIRQNsYXJ0U/FoVQhRa2o2XD9kjFrXC0R+6ljbvS9SeaLmtIK4+dpgKEDsVgmajxDAOJOJHp/42
 yIdhofcFXHfhCjPgY/kgIhA7PO8cgOtGbGig9v0vhWSBVqWwhPVehFwZLBCUlchpIZ4qVMJEaiO
 lU8HX0tLCjjrc/GUVpp9+swE5fnF6iaVCp/pK3HxS9wJX5syn/XCmVOByZIce0SUNDUxRFKHxB9
 aeZaQo1PPZMEQx93h8w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAxNiBTYWx0ZWRfX3EtkcLEgq/td
 OFfUsm44KmS/vRDbDRaiyF0pBUFWXkoEhAtAcl7nY/gAozvh+lSOboPUmDtksq20rZR7TKhLstf
 urn68GK4IqW5l2TN5JnczG1tpVGub3I=
X-Proofpoint-ORIG-GUID: a6mLtgiuKE4jm0rDNlrnJXufO_6mHflt
X-Proofpoint-GUID: a6mLtgiuKE4jm0rDNlrnJXufO_6mHflt
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1b7830 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=VrqeJxwALhqxttaQB0MA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110016

This series adds the CoreSight trace topology for the Qualcomm Nord SoC.

Changes for v7:
- Add label tn_ag for TNOC node
- Link to v6: https://lore.kernel.org/all/20261210035442.762233-1-shengchao.guo@oss.qualcomm.com/

Changes for v6:
- Drop stray blank lines at the end of the DDR0-3 TN in-ports nodes.
- Add nsp2_tpda, nsp2_funnel, nsp3_tpda and nsp3_funnel labels, so that
  board DTS files can disable the NSP2/3 trace path on boards where
  NSP2/3 are not available.
- Link to v5: https://lore.kernel.org/all/20261209084023.534529-1-shengchao.guo@oss.qualcomm.com/

Changes for v5:
- Rebase on next-20261207
- Drop RFC tag as dependencies are cleared
- Link to v4: https://lore.kernel.org/all/20261130141919.105669-1-shengchao.guo@oss.qualcomm.com/

Changes for v4:
- Rebase on next-20261127
- Add arm,primecell-periphid property for tnoc and use arm,primecell
  as fallback (new dependency adaptation)
- Drop cti_aoss device due to it has issue to powerup on secure device
- Link to v3: https://lore.kernel.org/all/20261111041956.3639092-1-shengchao.guo@oss.qualcomm.com/

Changes for v3:
- Rebase on next-20261110
- Drop RFC tag as dependencies are cleared
- Link to v2: https://lore.kernel.org/all/20261028075044.431228-1-shengchao.guo@oss.qualcomm.com/

Changes for v2:
- Tag the series with RFC due to dependencies
- Fixed the ddr2 TPDM labels: tpdm_ddr3_llcc_2/3 → tpdm_ddr2_llcc_2/3
- Renamed tpdm-nsp0-cdsp-llm-2 → tpdm-nsp0-cdsp-llm2 so it matches the nsp1–3 nodes
- Link to v1: https://lore.kernel.org/all/20260922100850.527109-1-shengchao.guo@oss.qualcomm.com/

Jie Gan (2):
  dt-bindings: arm: qcom,coresight-ctcu: add Nord
  arm64: dts: qcom: nord: add CoreSight debug nodes

 .../bindings/arm/qcom,coresight-ctcu.yaml     |    1 +
 arch/arm64/boot/dts/qcom/nord.dtsi            | 3077 +++++++++++++++++
 2 files changed, 3078 insertions(+)

-- 
2.43.0

