Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222551;
	b=Q8hEbcTW8amPNJmt4DUtrh8r7Z7xYLLjMx/onLkdD5C4jU/TuHjsm5xAY4rUEWz/I7II
	 2k8gTlufu6FznaAd0zYhrlhRlG5wuruDVc3FVGtEnJWudNYIVKZST9Q715vpQy6nqg+vE
	 R0PjkYMZkCKSVnnRskCi9ndkO8uloo/RD+TpLuP1n8aqBOPGczSuKZlToB7SNNkPQSi3G
	 sLxiK/iL04c6+vstC68smFL1wotVDXnMqyYksiUlF1e0dgznShSjRLg+JaxGZG9nZ2J5k
	 vUjzQrzLu9coZ6L0seHkcHdXjNCgMKau4kw4DPmkbfp6sG8of+oOSjhytSiGP8zbZAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222551;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=u51uDNDvC+zg2Mja/eL60ITNiDPq6QlxqtdfICg0Z1g=;
	b=Ayc28RLnux6j23KewOGXi9GJ8KWb2dWrFH1hJQpjJnV55WMD1U/MBuHVhY9v5Fhdhp9B
	 iWX1v9+XNE/Gf9ybiyDf33x+/WSgR/8lX1FLgg9AISiyCkPl8g0UdeG1JVy/9WT5Auz+T
	 QEjIP1e9Va8H05rD9EkAKlFqaEemh/CvQL89fCUjD/6+rmi2rDMWVJLNqc8vpDqXMLmwk
	 4BIa4GOIPdjt0v4Er+PIRWPfw6/raGBaatMvTrmg24U6Tjo5mkHNlhv3Dmr3QxwsZAcU8
	 kRYabxazT8WKBmjIRD0Zq3kMY3iTw+1QjmT8XsTAIJyOl0Ob09P/Gabul1ubbhnZHRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M6j18RLC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XTz57zE9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87BC5606A325
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 14:42:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87BC5606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M6j18RLC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XTz57zE9
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQH5A1054588
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 14:42:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=u51uDNDvC+zg2Mja/eL60I
	TNiDPq6QlxqtdfICg0Z1g=; b=M6j18RLC5tbc/jFoXO91IjJKZ8ElNo7ooAeN81
	qKk4NMHsThcX7ElCGmA3clogClBvcx0Xwjsy/MywGuYZzV0rp50AY4u+dPSCMXck
	5cZlhKdigzwFHNyQUrUiktU+pYRnMtTwDlOJYV3MlHvkbRKe+BM4E4oy4vVd9JFu
	rLGrL1DAqQon+sARar5xfaH/5k1zXWkxMHjeY/oqklTOLIn9rhz9vTob1xNdfkjb
	uE1rCI2FuIgPzOhcYKac2UgVSsSzcSemm8U0b0O9C+9HyowKr+sU/SZbmVqhgIft
	R+txVbXAsx8O0VRvbhTmehbGe8NH3Cj+1po13XMoj1Es4Acw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamhyr9pm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 14:42:29 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3869accaac2so8666113eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 06:42:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796222548; x=1796827348; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=u51uDNDvC+zg2Mja/eL60ITNiDPq6QlxqtdfICg0Z1g=;
        b=XTz57zE9g7THlQPvekbIVGNzhv6jT73QqbXc36uJsXQxyggwc66tzYulvtgPAjSsM+
         DWPwrY1WEoOAlyRUZbhW3OlWd6SaDTu9mMnMf3v1tSDLgKIapAyniIyzLhFtwVGRjCcG
         jlkrJ2YPUkDk16/HfgnWYgdgyA/kiyNGWLijKJs09kc6gQG55/PZ3GzsbtChi8B6UmGM
         Jtcm+M6ysm2jNEYJIKOEeqeg8toeQHcBlIDUvdQdVRPKawmF7vinQjqu3cj5EKIgjafk
         rZEH7l5/CBOHiHBqmu/WQXGIIWixBf+ZWxlIrYp7UCJYR+Qb892WgX74DcFq9g2pTuNV
         4w1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222548; x=1796827348;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=u51uDNDvC+zg2Mja/eL60ITNiDPq6QlxqtdfICg0Z1g=;
        b=DILO2pF/vEt9dusXOAdMJCBobP4u9oCheT1kbPZlLBJMsXp9lRwF9QEYOCPh5l5Lmh
         3ke8xYBagj6hpqAnX/fntIzP/V479iimvbl76yOGTiVgiXZMW0PryxYH/m8Bk9knSZuR
         tocdYPcBrT3V0Dx0kqilFz6JxfKsxWstWUgd6reNsFVYxldkpNTW3SlP4wIptSYvcS+i
         nEbj382orEcK+awOVB8/XAlrsiStIRyDM8viYP0mIs3+iZDa1qn0z444peAJOdcBo6+e
         OB+TKRR4dF9xwnqHaZnBh4FhObu0JFBM9AcAiDgUwV1Q2MWRP/33EPHHnFMiNoE3mtgU
         grtQ==
X-Forwarded-Encrypted: i=1; AL+hErHYT0uJ5ICnC02YaY5J4pyW4y6KwYxCVkcAV6dcvGr13A/LburZnnzgoBAnhKEj9LOJe9N5AwavijVfnJw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8igGbvraky3Qq33vbHIsRPpNci6KA7kXBHKe38kgR7VY1aHAWH
	Gh2d3WfPgAdu3Dc054uHQ6GjlKO1NG+YrZJd9VvbuDGq6w8S5IU8dmZ/SxQGJGJAmzfxZotNGtd
	h8xJEwAB6u2vqOMSGBDyuogEbur8qqfGtgvyF+S1mBw4lJXrTLflTmhtFUwcSaRT21c0=
X-Gm-Gg: AZFdTZfzF2vjqv27C2zcdfDAgq4cpcb5u9l0fQoo6JnQB/8oQivvsbUa+kwn1GLUMP0
	ctpj861eItZX8Hrg2N7My6Vt51mTfI6gWoicUzg+l/cmRS+Oiq3WV56MUDq7r07EF1xTbfsU1yy
	sUYWRUnZp5gk2B8HnujtBz/yj3ybUPjix0dN7wWI0fIZga1VBFToexL0xFDLMSN2XTICyTyVo3Q
	jEUEneUkpAkRQTo8gFU9yN3+VGlrqirHf4OPQ/rwQU0N19ESwP8AANuBxBXlfaVZhS4LK3/nZjZ
	428Kv+NT2BsW/B0A9oqmwcxayLVSnInsnmRoV5BopVTpRc52RtuatSNhkm0AM7zGFZbxiWrD5qf
	LUbtoMZ0V4DFIYjeXNEIYnIAabLj47jM9BMaXJoh+hfDYY6PAV+4qWRA2GHD433gnC12hAkmsH1
	UDBlz7+Hp7pWackauIn0IR9SDr171nT3ptiaZeC7Nyfsc/ZnhW5bOkUjIYvrI=
X-Received: by 2002:a05:7301:4283:b0:386:96fb:28c with SMTP id 5a478bee46e88-38696fb2022mr41406038eec.18.1796222547939;
        Wed, 02 Dec 2026 06:42:27 -0800 (PST)
X-Received: by 2002:a05:7301:4283:b0:386:96fb:28c with SMTP id 5a478bee46e88-38696fb2022mr41406004eec.18.1796222547135;
        Wed, 02 Dec 2026 06:42:27 -0800 (PST)
Received: from hu-hangxian-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd40c5sm147714345eec.10.2026.12.02.06.42.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:42:26 -0800 (PST)
From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Subject: [PATCH v26 0/4] media: qcom: camss: Add Kaanapali support
Date: Wed, 02 Dec 2026 06:42:21 -0800
Message-Id: <20261202-kaanapali-camss-v26-0-1b7285860a7d@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XTzU7kMAwH8FcZ9UxR7Hxz2vdYcUgTZ6lgZqAZR
 iA0745TJFppk0ulRPUvkf3P11BomakMD4evYaHrXObziRdo7g5DfAqnfzTOiTcGFGgEAI7PIZz
 Ca3iZxxiOpYxWWotJKcrZDlz1ulCeP1by7+PPeqG3d5YvP5vDFAqN8Xw8zpeHw4k+LmPFAQUMt
 eBpLpfz8rle6QqwlnRP5x9GMToglbUPOgn351zK/dt7eKkn3PNnRa8gN0gL14AkQ6gVJEdaGw0
 9SG0Q36kBKYbImowmBGN8F9IbZFE0IM1QFBNEAGOjTj3IbJDnov8hUyGfZTZZgROxB9kdhK0eW
 YZSZChJm63pQu4XAiFkA3J1anYKiiYSaer2yO+h1o08QxNG7SRlLUh0IBQ7CBrN5gGI0UjyLpI
 PsdsjhD3UGD/WQAqVE7rkQEfTg3AHoWpAyJBNQVJQPrrQ6xHKPdToEdZke51Rc5YcP7QetCUbW
 GpANdnJTG5NkjG5B+kd1Hq0WJMNyQqftc3StqZ2u92+AWLvdQyeBAAA
X-Change-ID: 20260112-kaanapali-camss-73772d44eff7
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        jeyaprakash.soundrapandian@oss.qualcomm.com,
        Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
X-Mailer: b4 0.16.1-dev-17221
X-Proofpoint-GUID: r-q_nzXDVQWyTN5UEBqKetXs52DothHg
X-Proofpoint-ORIG-GUID: r-q_nzXDVQWyTN5UEBqKetXs52DothHg
X-Authority-Analysis: v=2.4 cv=EYBd0/mC c=1 sm=1 tr=0 ts=6b102e55 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=evSYKa1S7t0lYFehcVYA:9
 a=Ay1gAUeqXQ1B2lvP:21 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22
 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfX5HJj6P3BMq/I
 ZgDUU0YPnzi7ARmJUeUUeBpoLW8zvebv7FveXx1X/TelgehkXk1qgNb8ibt6MG3XevEmwPaUDu+
 8JDK+8J/MRd2F1VhWhcx6iZjtoeRBOU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfXzuJ9jtXgk02r
 VBcOwt6CF1/F2kL3PiZpsA2LIAeBE9u++rrclUoyItvLg+zDyE7MPd4vTbxcME9sfeONO23/xoa
 V3XbJQlGXQ/Fsv4NfZksz5weX+ou8+TZpxbLoMZLInSYcJnAyPlrGzZGHJLWR/O4nzlkSOBVwHr
 +BJqnXc5tj6BqCgybvrJlSnof+3zds1jh5Hoxv3hLAonaRGMRhU839WCScPdMgWYdatBCcSSeCM
 jVCj2DphSGbcVt3ReiQaUsfkSGPIEnR3qTilknbSzO8Pw75IHuyaLxxwzJc8pk4Petm08h2K0RG
 DnRP4W92V6dsm7VG9G6S9UMWg7UWp2C2IJ1FQEx9+izxdO8ZxNmAirTonz/f0Cx/7AQkOcV9VXW
 Ft9tRascGlVDWqm8ucHLq0fCTq7Bj+5su9AaiCRrb2ctArYNn3vschR6WfGyoqjH3lbkyACr0+o
 p56bx379lHghUw4cNtA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 spamscore=0 adultscore=0 bulkscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020058

Add support for the RDI only CAMSS camera driver on Kaanapali. Enabling
RDI path involves adding the support for a set of CSIPHY, CSID and TFE
modules, with each TFE having multiple RDI ports. This hardware
architecture requires 'qdss_debug_xo' clock for CAMNOC to be functional.

Kaanapali camera subsystem provides:
- 6 x CSIPHY (CSI Physical Layer)
- 3 x TPG (Test Pattern Generator)
- 3 x CSID (CSI Decoder)
- 2 x CSID Lite
- 3 x VFE (Video Front End), 5 RDI per VFE
- 2 x VFE Lite, 4 RDI per VFE Lite

This series has been tested using the following commands with S5KJN5 sensor.
- media-ctl --reset
- media-ctl -V '"msm_csiphy2":0[fmt:SGBRG10/4096x3072]'
- media-ctl -V '"msm_csid0":0[fmt:SGBRG10/4096x3072]'
- media-ctl -V '"msm_vfe0_rdi0":0[fmt:SGBRG10/4096x3072]'
- media-ctl -l '"msm_csiphy2":1->"msm_csid0":0[1]'
- media-ctl -l '"msm_csid0":1->"msm_vfe0_rdi0":0[1]'
- yavta  --capture=20 -I -n 5 -f SGBRG10P -s 4096x3072 -F  /dev/video0

PHY driver part for maintainer Vinod Koul (3):
[1] dt-bindings: phy: qcom,x1e80100-csi2-phy: Add Kaanapali CSI2 PHY
[2] phy: qcom-mipi-csi2: Parametrise the common status register offset
[3] phy: qcom-mipi-csi2: Add Kaanapali support

CAMSS driver part for maintainer Bryan O'Donoghue (8):
[1] media: qcom: camss: Add addr_update hooks and guard CSID reg_update
[2] media: dt-bindings: Add CAMSS device for Kaanapali
[3] media: qcom: camss: Add Kaanapali compatible
[4] media: qcom: camss: Add PM clock definitions for Kaanapali
[5] media: qcom: camss: Allow CSI2 PHY devices without CSIPHY resources
[6] media: qcom: camss: csid: Add support for CSID 1080
[7] media: qcom: camss: vfe: Add support for VFE 1080
[8] media: qcom: camss: tpg: Add support for v2.4.0 TPG

DTS part for maintainer Bjorn Andersson (4):
[1] arm64: dts: qcom: kaanapali: Add CAMSS and CSIPHY block definitions
[2] arm64: dts: qcom: kaanapali: Add CCI controller nodes
[3] arm64: dts: qcom: kaanapali: Add camera MCLK pinctrl
[4] arm64: dts: qcom: kaanapali-mtp-camera-s5kjn5: Add DT overlay
  

Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
---
Changes in v26:
- Rebase on tip of next-20261201
- Drop merged PHY and CAMSS driver part and resolve Makefile conflict
- Link to v25: https://patch.msgid.link/20261112-kaanapali-camss-v25-0-1d709f57f370@oss.qualcomm.com

Changes in v25:
- Rebase onto the tip of next-20261112 to resolve a conflict
- Reverse TPG hw_version and reset order, as reset depends on it - bod
- Link to v24: https://patch.msgid.link/20261102-kaanapali-camss-v24-0-d6b8f3f6f66f@oss.qualcomm.com

Changes in v24:
- Reorder Kaanapali CSI2 DPHY compatibles alphanumerically - Abel
- Refine the CSI2 PHY binding commit description - Vladimir
- Use 8775p TPG resources instead of x1e resources - Vladimir
- Align tpgX and csiphy_rx clock names with the 8775p platform - Vladimir
- Remove the unused gcc_axi_sf clock - Vladimir
- Remove redundant CSIPHY resource definitions by introducing
  compatible-specific code and keeping .csiphy_num instead in the
  resource list to denotes the CSIPHY number - Vladimir
- Remove redundant .is_lite entries from CSID and VFE resources - bod
- Link to v23: https://patch.msgid.link/20261028-kaanapali-camss-v23-0-95f250b18612@oss.qualcomm.com

Changes in v23:
- Add the CAMSS top register region to the DTS - Loic
- Use the GPIO function with bias disabled for CCI sleep states - Loic
- Move the common CPAS/GCC AHB and AXI clocks to the pm_clks array
  in a separate patch and drop them from the VFE clock lists - Loic
- Replace the CSID AUP/RUP union with separate reg_update/addr_update
  field pairs to simplify the logic - Loic
- Link to v22: https://patch.msgid.link/20261024-kaanapali-camss-v22-0-7da3ea49c8a1@oss.qualcomm.com

Changes in v22:
- Add addr_update operation function to CSID and VFE to extend the
  CAMSS capability for split AUP/RUP in CSID instead of traversing
  the media graph to dig out CSID reg_update capability - Loic/bod
- Modify CSID 1080 and VFE 1080 to adapt the split AUP/RUP design
- Add SOF and EOF enable bits with top level RDI status offset to
  allow their corresponding interrupts but not configured on - bod
- Remove redundant space between the specific property and its
  paired property name - Konrad
- Collect RBs and Acks from Bryan and Konrad
- Link to v21: https://patch.msgid.link/20261011-kaanapali-camss-v21-0-04fd28d815c6@oss.qualcomm.com

Changes in v21:
- Drop reg_update_after_csid_config flag. Skip the VFE-side stream-on
  REG_UPDATE only when the connected CSID implements reg_update - bod
- Add address and size cell properties in camera node to avoid
  potential warnings during compilation
- Link to v20: https://patch.msgid.link/20261010-kaanapali-camss-v20-0-63e98ce9ac0c@oss.qualcomm.com

Changes in v20:
- Remove the redundant null check for reg_update_clear in VFE - bod
- Define the port property for CSIPHY nodes and align the style of
  CAMSS and CSIPHY nodes - bod
- Replace bias-pull-up and bias-pull-down with bias-disable for the
  SCL/SDA pins of CCI nodes in TLMM, as internal weak pull is inproper
  with existing board level pull up resistors - Loic
- Align the if-else condition in TPG version judgement and remove the
  redundant comments in TPG code but describe the hardware changes in
  commit description
- Add Kaanapali camera subsystem and S5KJN5 enablement dtso
- Link to v19: https://patch.msgid.link/20261008-kaanapali-camss-v19-0-b2c583ef50e0@oss.qualcomm.com

Changes in v19:
- Remove the internal CSIPHY hardware operations for CAMSS - bod
- Collect RBs tags from Bryan and Rob for CAMSS binding - bod/Rob
- Split the PHY and CAMSS into separate parts and document the
  corresponding maintainers in cover letter - bod
- Link to v18: https://patch.msgid.link/20261003-kaanapali-camss-v18-0-87ba4ebe0db1@oss.qualcomm.com

Changes in v18:
- Rename CSID and VFE hardware version from Gen4 to 1080 - bod
- Correct the description for CAMSS ports in binding - Krzysztof
- Add lane count fallback path for CSID RX configuration - Sashiko
- Align the TFE lite line count with the commit description - Sashiko
- Use hyphenated pattern for MCLK node names - Sashiko
- Resolve conflicts introduced by Glymur in CSI2 PHY binding
- Correct the spelling mistakes in cover letter and enhance commit
  description for compatible and CSIPHY
- Link to v17: https://lore.kernel.org/r/20260928-kaanapali-camss-v17-0-dcf3fd37f76c@oss.qualcomm.com

Changes in v17:
- Rebase due to CSIPHY re-arch dependencies merged - bod
- Remove redundant CSIPHY resources in CAMSS block
- Enhance the commit title description for CAMSS and CSIPHY blocks
- Collet RBs from Loic
- Link to v16: https://lore.kernel.org/r/20260915-kaanapali-camss-v16-0-c9f3f6f4180c@oss.qualcomm.com

Changes in v16:
- Remove RBs for binding, CSIPHY and CAMSS DT as tags stale due to
  split-CSIPHY re-arch - Krzysztof
- Update CAMSS bindings and driver support for the standalone CSI2 PHY
  provider and graph-based PHY lookup model - bod
- Add the CDM IOMMU stream and simplify CAMSS binding example part by
  removing redundant subnodes - bod
- Improve commit descriptions for CAMSS compatible, CSID, VFE, TPG
- Clarify the common-status-offset change with x1e80100 compatibility
  details and future SoC offset considerations
- Add Kaanapali camera DT descriptions, including CAMSS, six CSIPHYs,
  three CCI controllers, camera-control I2C, and MCLK pinctrl states
- Rename I2C and MCLK pinctrl nodes to include interface identifiers
- Link to v15: https://lore.kernel.org/r/20260720-kaanapali-camss-v15-0-c0b1c1167c5d@oss.qualcomm.com

Changes in v15:
- Add TPG v2.4.0 support
- Drive the CSIPHY through the standalone phy-qcom-mipi-csi2 DPHY
  driver, which let CAMSS csiphy_res only carry id, ops and formats
- Add a preparatory patch parametrising the PHY common status offset
- Add the mipi_csi2_dphy_3nm_kaanapali config and "qcom,kaanapali-csi2-phy"
  based on the new split-csiphy arch
- Link to v14: https://lore.kernel.org/r/20260601-kaanapali-camss-v14-0-e76f26aa6691@oss.qualcomm.com

Changes in v14:
- Define 'CSI2_RX_CFG0_PHY_SEL_BASE_IDX' locally in camss-csid-gen4.c - bod
- Align csiphy lane registers value capitalization and case rule for 2.4.0
- Rebase this series due to conflict - bod
- Link to v13: https://lore.kernel.org/r/20260508-kaanapali-camss-v13-0-2541d8e55651@oss.qualcomm.com

Changes in v13:
- Remove prerequisite dependencies that have been merged upstream
- Remove redundant empty 'regulators' initializers in csid and vfe  - bod
- Revert binding from full hardware description to CAMSS-only scope for
  modular and incremental development - bod
- Rename icc path names and vfe clock names to drop redundancies - Krzysztof
- Separate port index from VC value in csid_configure_stream(). Previously
  vc was used as both the loop iterator and the hardware VC, causing
  misconfiguration on RDI path starting from 1 - bod
- Link to v12: https://lore.kernel.org/all/20260112-kaanapali-camss-v12-0-15b7af73401e@oss.qualcomm.com/

Changes in v12:
- Add CSIPHY regulator current due to regulator interface changed - bod
- Link to v11: https://lore.kernel.org/r/20260112-kaanapali-camss-v11-0-81e4f59a5d08@oss.qualcomm.com

Changes in v11:
- Rebase this series due to conflict - bod
- Update binding commit message to align with previous generations
- Link to v10: https://lore.kernel.org/r/20251211-add-support-for-camss-on-kaanapali-v10-0-39e8874dcd27@oss.qualcomm.com

Changes in v10:
- Update interconnect and CX domain AXI clock names to be consistent with
  previous generations - bod
- Update the struct name for csiphy lane register settings to make it reusable
  for other compatible chipsets
- Updated power domain names to IFE for consistency - Krzysztof
- Add description for acronyms listed in binding commit message - Dmitry
- Link to v9: https://lore.kernel.org/r/20251208-add-support-for-camss-on-kaanapali-v9-0-3fcd31258415@oss.qualcomm.com

Changes in v9:
- Updates the names of some of the resources in DT bindings to be consistent
  with previous generations and improve the commit its message. The name
  changes are also applied to csiphy and vfe camss resource lists - bod
- Link to v8: https://lore.kernel.org/r/20251130-add-support-for-camss-on-kaanapali-v8-0-143a8265e6e8@oss.qualcomm.com

Changes in v8:
- Change csid and vfe driver file names as 'gen4' to reuse for other SOCs - bod
- Add missing register descriptions to binding and cover letter commit log - bod
- Link to v7: https://lore.kernel.org/r/20251120-add-support-for-camss-on-kaanapali-v7-0-de27f9a67ce6@oss.qualcomm.com

Changes in v7:
- Add ICP SYS registers to camss binding - bod
- Rename 'is_deferred' to 'reg_update_after_csid_config' to do rup/aup
  after csid config to make it clearer and simplify its call path - bod
- Remove unnecessary bitwise AND while configuring image address to bus- bod
- Tidy up a comment and a couple of hex values and csid/vfe - bod
- Link to v6: https://lore.kernel.org/r/20251113-add-support-for-camss-on-kaanapali-v6-0-1e6038785a8e@oss.qualcomm.com

Changes in v6:
- Modified the bindings to represent the whole of the camera hardware on
  KNP than just what is exercised by the CAMSS driver by extending the
  descriptions and the properties, the regs, clocks, interrupts, power
  domains, iommus etc. In addition, use the word 'vfe' everywhere in the
  bindings to be clear that all of those resources are referring to the
  same front end modules. - Krzysztof/bod
- Change camss vfe power domain names to align with the binding file
- Link to v5: https://lore.kernel.org/r/20251030-add-support-for-camss-on-kaanapali-v5-0-f8e12bea3d02@oss.qualcomm.com

Changes in v5:
- Refine v4 change log - Krzysztof
- Fix typo by removing redundant numerical version in kaanapali camss binding
  comment description - Krzysztof
- Add missing tags that should be posted with v4 revision - Krzysztof/Andi
- Link to v4: https://lore.kernel.org/r/20251028-add-support-for-camss-on-kaanapali-v4-0-7eb484c89585@oss.qualcomm.com

Changes in v4:
- Add detailed hardware descriptions and revise message title to follow the
  standard comment format for kaanapali camss binding file - Krzysztof
- Format kaanapali camss binding file to keep style consistency, by reverting
  power domain name from TFE to IFE and keeping clocks name order as last
  generation - Krzysztof
- Separate the 1.2 and 0.9 voltage supply DT flags for each CSIPHY to allow
  for arbitrary board design with common or unique supplies to each of the PHYs
  in kaanapali camss binding example, based on v2 comments - bod/Vladimir
- Link to v3: https://lore.kernel.org/r/20251023-add-support-for-camss-on-kaanapali-v3-0-02abc9a107bf@oss.qualcomm.com

Changes in v3:
- Use the name 'ahb' for 'cam_top_ahb' clock in cci binding file - Vladimir
- Reduce and simplify CSIPHY supply, port properties in camss bindings - Vladimir
- Resolve the dependency issues in the camss bindings file using ephemeral
  DT nodes - Vladimir/Dmitry
- Update hf mnoc name and bandwidth values for icc module - bod
- Split CSIPHY status macro changes into a separate patch series - bod
- Add clear functions for AUP/RUP update in csid and vfe for consistency - bod
- Clarify why the RUP and AUP register update process is deferred - bod
- Clarify the necessity to keep NRT clocks for vfe - Vijay
- Link to v2: https://lore.kernel.org/r/20251014-add-support-for-camss-on-kaanapali-v2-0-f5745ba2dff9@oss.qualcomm.com

Changes in v2:
- Aggregate CSI2_RX_CFG0_PHY_SEL_BASE_IDX definition into 'camss-csid.h' - bod
- Remove 'camss-csid-1080.h' and use 'camss-csid-gen3.h' header instead - bod
- Remove redundant code in 'camss-csid-1080.c' and align the namespaces - bod
- Slipt 'camnoc_rt_axi' clock in vfe matching list into a single patch - bod
- Add whole vfe write engine client mappings in comment - bod
- Remove hardcoded image buffer number but use 'CAMSS_INIT_BUF_COUNT' - bod
- Remove SoC specific logic for vfe ops->reg_update and add a new variable
  to determine whether ops->reg_update is deferred or not - bod
- Add description to explain why 'qdss_debug_xo' should be retained - bod
- Add the procss node in csiphy register list comment - bod
- Rename the variable 'cmn_status_offset' to 'common_status_offset' and
  align this with macro in csiphy register structure to avoid ambiguity - bod
- Aggregate Kaanapali items into the definition that introduced by
  'qcom,qcm2290-cci' in cci binding file - Loic
- Format 'kaanpali-camss.yaml' binding file
- Link to v1: https://lore.kernel.org/r/20250924-knp-cam-v1-0-b72d6deea054@oss.qualcomm.com

---
Hangxiang Ma (4):
      arm64: dts: qcom: kaanapali: Add CAMSS and CSIPHY block definitions
      arm64: dts: qcom: kaanapali: Add CCI controller nodes
      arm64: dts: qcom: kaanapali: Add camera MCLK pinctrl
      arm64: dts: qcom: kaanapali-mtp-camera-s5kjn5: Add DT overlay

 arch/arm64/boot/dts/qcom/Makefile                  |   5 +
 .../boot/dts/qcom/kaanapali-mtp-camera-s5kjn5.dtso |  81 +++
 arch/arm64/boot/dts/qcom/kaanapali-mtp.dts         |   7 +
 arch/arm64/boot/dts/qcom/kaanapali.dtsi            | 758 +++++++++++++++++++++
 4 files changed, 851 insertions(+)
---
base-commit: 7de7fb8ebb0c9ebc7ad6677974d715ee630496ea
change-id: 20260112-kaanapali-camss-73772d44eff7

Best regards,
--  
Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>

