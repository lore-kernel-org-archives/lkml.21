Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798566279;
	b=5k8q+2FZGD73l3E62HAsBJTZZps8NZuT5s6vCliHMvHAP/RGz0Z74umK9LHSPMOjEJOu
	 bm/lV7rHTszv5oMAtAz52f8LRMHZgSVW7xZHw6VZCTVp8hEHaLDSZHjDN2+hp9ikvLpAC
	 9PCgKC4MGtysVGaD2dchw+0BVh5NwEvcyCB6W+bQksZbmgZDyF+P24HcRdI9Z8toXV1PU
	 OanUs5NACBIAA2QVEpdh/1sV3gyBzWcHm6LzUYY/DxiZ5nCnl0PUL6kj57cnN8uSLqNLA
	 4M+hlxVD8NZdyHk7zCMH4TnudKnkg96IfKkSvJ6/F1dK8Cd9BqxMJ00Rryuu6wYOq5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798566279;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=cey5pM9oW1qdsiUmmA4JCs2CO9meHRBmaTxVQmETXVg=;
	b=VTZx2q2pNHH6xdGQVMFJnoybeK8RDZCYpxLqOcshfGttm2U618t38WtTzT9RFSoC7so5
	 A4QfnISo312FVpOnrH85gQhBlLVUngl55Tent+n3qdYw4YeNZNQ2Tgcaf9Rfro0vhKn7f
	 IwT2saKKHTyDqOxjj0lLIGOLPd4EtbQE2/EMdc3wvf6ULuwxWhtETXcM23533m3/YyMrM
	 XJF0Wy7hsLBmjQN6Whf+bVXo9qNazrjiumX2LH8ozbsZLoL66gmF3rq9GF0iaNdID74vY
	 8GjEGmkMQxut3qtgb3cUIvBWPwT4vScgrBoFQKPGyQgbmkZYmkEcvKlWNI8EHV+hBwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m+jsSdaz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="hF/LWvME";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A5C1606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 17:44:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A5C1606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m+jsSdaz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hF/LWvME
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTGBHEI659389
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 17:44:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=cey5pM9oW1qdsiUmmA4JCs
	2CO9meHRBmaTxVQmETXVg=; b=m+jsSdazIPIvbnhfwQPT+VNoUfbwiAsd0VQu5G
	lewdpZyk6imMWzeTr6VM3uIHc82jcLPSpnCm3/+/3illZ9r67mZ+bPQ3uAEE8D/h
	aki2tT9pWSgq8MR+SV7+bDoyxcBa1yx6A/NEwNhXeXyVKi2UBVmGR+nfJ6kazf4s
	gnHQuotmJyccghLJ48fzrw7SnfQpIt71HMYi6OVgbrgteB+8nBrlObOE+FbItW0R
	DyhROPk0OQnASlqdfSLItKzaq6ydPREr7MSJt5ikVpNGZs28Sx7abfjrMKHzBQK4
	jlQzZOo2xMpbHlXcTD8pxc7ywPfEkvkzQ3i1tTyECEmILOcg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jve9x8nvc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 17:44:37 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9308eafb465so365854285a.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 09:44:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798566276; x=1799171076; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cey5pM9oW1qdsiUmmA4JCs2CO9meHRBmaTxVQmETXVg=;
        b=hF/LWvMEb6AYXkyIGhuRRsoikxBEpW/k9yXQcD4zCvkmPH5WZeMCExj1ihap1ElmPe
         fqoY/2rModS14Gwx/2dR5MVHwQkPhEcCtoVOF1flQ4gF8xdbxQH9TwnSrsH+nRbRvHA/
         y+ZFPYoHwhbmgtbSQJbIEz6A4WdybRCVNduP5DuSjotSGIcCA4hESIjyuAi18T5lXs0I
         bIyMrOsBGdsyuTsbHDVjRqJY5CtPjIP8xPZ+phOST6VtpwEU/Nl2SPEV++QZ+xa47F8q
         XFVhsvUjfGRsUtxap/++SDJR3416iRHdNqDpBohfIlxTJ3H2NvQeN4EL2Ku3tMjtEKcN
         Qwuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798566276; x=1799171076;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cey5pM9oW1qdsiUmmA4JCs2CO9meHRBmaTxVQmETXVg=;
        b=y1cNLerFL3x1T9a2mve1yjRz4Fk9y4/CvLOda8A063YBNooh5YHzOne5KTY/cwXQ8W
         F9148FjEV3u7KsDyZ3alh6sVUqXEHRYNPf2jXchQl2CJa37iZPFb3KNwRniez866i8q7
         QPjJt/XtrqVBsfavoiTEDP2Jre7Cx4WpYyzIGjhQAjh1BZbGxYtSP93GVpBkQK5oy6vz
         3gF7JjFrDgzl/0t6e2jDHISmj5lV3Broun5Cal2aUq/cwS7RI3XuChGCQRPMdos0nfHw
         0SA9SMt8PDRKufYj6p12ovIhX/41IVNySfw1UHLhMa70ClbdJMxQLMdXIittq3riIlwo
         EmVw==
X-Forwarded-Encrypted: i=1; AL+hErG2QWRmSAt2+2mS66bwWm5+xGHp3faY88KnedD7dSSd9Q154Vkuk2c0iyqZ6krpiEZ72Q885mechgQbdRI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGoHb0eY1w71fulE8cKzp+yyvJSBnruU2I6MwQDA9mlGkTDIe7v
	IfAuibsdnYyUmotq3N+yX/L+AuVLiDTDyEI9GRIFfO/QkNLQfzGXuXhd2XF2ntQttPXd+0opjEo
	ya6c6U5vcf3wxETnjp4aRb258eluso/ASr7T2dYJjGJYWwjxtYCBC/qJ5pLTwENJGYBs=
X-Gm-Gg: AZFdTZfGxlOXlVZT8sfNxZp61o2UeCKlU0/B3hr//ZLGkCq5DlbyHKhUvxqbXOSHdJL
	sISeXS+S10T2UbS67KilxqbSTM8wtU+utVFAZxjqEfdGcbPATFs8TotubnkahTjJ0YlI2ZjsSmI
	+yQpBMs4kfTu9iyNSieDRrVZdV/CCg9QYaTq35pnhbHxGaWzX40VCEl7bYkZTtmE6x72jkV+JNi
	0uy75P+GgcKgxrrTZx+KK7h9AMym70B7odnNstZ3QZ7RiKWAaqR8fWiR0Lo7qkFbkuu8fmJtzsv
	/YTMjguPvUzryHvTvDhj6CAm6DJfv1isQqWw/srTTbfkax3HAtDysN0s0kcIaYToJI0rYRzerEr
	mtGXA1zIUrxLQMdVn2Ax9nKr6IULeqAALQ6t4Snn0gVPtrPalCdHTVcGfYwmKabK1UWOfV1x0Vy
	9ZH892lBLrPWbEi86bQ7jncgamKlizKiSsmtG77f+WHCm6ego1qfUaXWjX+djNNethNq0Mylxe
X-Received: by 2002:a05:620a:31c8:b0:952:6d94:d8bd with SMTP id af79cd13be357-95629264354mr3622412085a.3.1798566276501;
        Tue, 29 Dec 2026 09:44:36 -0800 (PST)
X-Received: by 2002:a05:620a:31c8:b0:952:6d94:d8bd with SMTP id af79cd13be357-95629264354mr3622407185a.3.1798566275904;
        Tue, 29 Dec 2026 09:44:35 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c755fac11dsm177544e87.34.2026.12.29.09.44.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:44:34 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v3 0/6] interconnect: qcom: implement support for MSM8998
Date: Tue, 29 Dec 2026 19:44:16 +0200
Message-Id: <20261229-msm8998-icc-v3-0-2a9e88f2cf4c@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAHDxM2sC/23PTW7DIBAF4KtYrEvEgPmZrHqPKgsYk4aqjhOwr
 VRR7l6IF1WlbJCe9Phm5s5KzCkWtu/uLMc1lTSda1BvHaOTP39GnoaamRTSgADkYxkdouOJiDs
 hcPDaKRCa1R+XHI/p9tQ+DlsuS/iKNDeiNU6pzFP+eY5bofVeyytwwUkOXqHqgyH3PpWyuy7+m
 6Zx3NWHtQGr/CMk2P+ErEQAsChtHwZDL4jHtmSO16VePm+bs+BL5K2U5n1nj8EKiMYZ8lKhpgB
 ofG+VAdsjam0HEbWhij1+AS3AaiROAQAA
X-Change-ID: 20261019-msm8998-icc-8009da583105
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vladimir Kanishchev <grenudi@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2823;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=DYBdSjRXR/4nCEJzh7ELdOWDsuXLiBbi7zbLs4L9nXA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM/F0Hcmv8L+mtPFVv3ogMQetkiLXEqnazbZVa
 w3NGl0xqgmJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPxdAAKCRCLPIo+Aiko
 1cleCACd0nHRy/vzGWKfkYJC9tk3hRwUS4aHgrAwq0Fvd8lRMfZZkdOWfBzhGa4Z3l4JUrxw0jf
 gB0KH0axBVwfUCXxxHtXYtuK08VXwh4/REm4skrAUyFWujLcOU/kefLItmQZcgM/3IfNu8ikZcO
 Rw26uXrHCn7nsUrbhXrc/sqltMpPcYkBZ7gz/kNFjYuE5kHnK1btZqZBEE/N19SN3/ExEiiQ6xu
 Zydkl0tUu4yWQNWKGCFU7ckR/lf91UqslJygKrIgV1zciIBJeGfAfTqZa4zhhDTU8ZSrHwv9hXe
 HxKGtp+CUmzoRZBJkctc8lWamsw3j1KUn0LWaKosaCNZQyKW
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: SqNfCd3dpCZ6vTvFPWvj6Y7kC5YGMJ_n
X-Proofpoint-ORIG-GUID: SqNfCd3dpCZ6vTvFPWvj6Y7kC5YGMJ_n
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA3MCBTYWx0ZWRfXwhd2j2kXxycL
 L0MXv19MY7c5ZsqMUuTwjyUywa0E8LqmkAvxQvc7RoSrJV7807BBM1JqjUrZkXafr5gE5CV3FRH
 4jCXL8N+nwlEHxLaikLbCS8DjOqNmqubbSXzSQRH4myu33UIRDDCqpDsdBsjO8UJ0aq8n9F6XOc
 TRiXLiuIAVeqdHecG9FrrrOjRqMwgicBPyRRGwQggkdLaEjUnKnCNEwnjVfyqyhAFnl9ZfASiQo
 eyTjVaPBHUlqvArqRLrelZK2tNbFgFTwlseTtPXJod4ARLBZhhQem1iTuDbwgGQA761Cl8j91/K
 6u8hDCxhc0NRK+gd85SrdRwJaL8TIEFZ8X/nKr9IJUXAAetmkAXWR9H3nWpOVb7VCN8KSjRmElI
 /nal6ffL4JreTlsj/r6kIuyHpwtDQwJPkSIU6ARdvlGv6LkPLZJTW7zr0aCE8LRIhVL5KZaZINl
 JKX0aZC/Z+SOL/V/6OQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA3MCBTYWx0ZWRfX+0IwRFnIituT
 9y9tGCPubTMEczZsNxSiHmbHpzAoUHZyK09iWfqYk9L0ZL9uYmLPYu7M8vHmkDUmx2PA1SSHGQL
 /zmGJDLWjZGXy8Hx/XNN+uHgJvLWUnE=
X-Authority-Analysis: v=2.4 cv=KYxHIgYD c=1 sm=1 tr=0 ts=6b33f185 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=Jv-6QjQgvjO2qsgLzGoA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 clxscore=1015 impostorscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290070

Add bindings, driver and DT bits necessary to enable bus scaling on
Qualcomm MSM8998.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v3:
- Bindings: described the MMSS AHB NoC inline in the child node, required
  reg, dropped the Tested-by (Krzysztof, Sashiko)
- Driver: limited max_register to the mapped regions, corrected the
  crypto bus width (Konrad, Sashiko)
- Driver: constified nodes and descriptors, dropped unused node IDs
  (Sashiko)
- Squashed the DTS patches, dropped the Reviewed-by given to a part of
  the result (Konrad)
- Added the interconnects for the BLSP I2C and SPI controllers (Konrad)
- Added the CPU BWMON, so that the CPUs vote for DDR (Sashiko)
- Rebased on next-20261229
- Link to v2: https://patch.msgid.link/20261217-msm8998-icc-v2-0-b1179274bd6c@oss.qualcomm.com

Changes in v2:
- Described the MMSS AHB NoC child at the top level, named it
  "interconnect", forbade reg on it (Krzysztof, Sashiko)
- Required clocks for the clocked NoCs (Sashiko)
- Used plain of_platform_populate() / of_platform_depopulate() (Sashiko)
- Made qos_offset signed in qcom_icc_desc too (Sashiko)
- Added GPU OPP bandwidth and an SDHC2 OPP table with CX levels,
  dropped the SDHC2 config path (Sashiko)
- Switched the paths to the RPM tags, made CPU config paths active-only
- Added the vendor BIMC/MNoC and MDP bandwidth coefficients
- Rebased on next-20261216, dropped the smd-rpm and duplicate vote
  patches, both superseded upstream
- Added the CPU route to PCIe through BIMC and the PCIe paths (Konrad)
- Link to v1: https://patch.msgid.link/20261019-msm8998-icc-v1-0-c2da3934b6c8@oss.qualcomm.com

---
Dmitry Baryshkov (3):
      dt-bindings: interconnect: add Qualcomm MSM8998 NoC
      arm64: dts: qcom: msm8998: add interconnects
      arm64: dts: qcom: msm8998: add the CPU BWMON

Konrad Dybcio (3):
      interconnect: qcom: icc-rpm: depopulate SMD RPM child NoCs
      interconnect: qcom: icc-rpm: Allow negative QoS offset
      interconnect: qcom: add MSM8998 interconnect provider

 .../bindings/interconnect/qcom,msm8998.yaml        |  193 ++
 arch/arm64/boot/dts/qcom/msm8998.dtsi              |  290 +++
 drivers/interconnect/qcom/Kconfig                  |   13 +
 drivers/interconnect/qcom/Makefile                 |    2 +
 drivers/interconnect/qcom/icc-rpm.c                |    6 +-
 drivers/interconnect/qcom/icc-rpm.h                |    4 +-
 drivers/interconnect/qcom/msm8998.c                | 1974 ++++++++++++++++++++
 include/dt-bindings/interconnect/qcom,msm8998.h    |  133 ++
 8 files changed, 2611 insertions(+), 4 deletions(-)
---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20261019-msm8998-icc-8009da583105

Best regards,
--  
With best wishes
Dmitry

