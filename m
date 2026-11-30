Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035800;
	b=oFFjrf82CWlSMc1pOHH2vn69v1q2x3hFSo1j7bg2qH9vHRqTv4FBR6oHU3wDFgJsdb21
	 2wjsgGov8PZt+JzyYbT9mngCA1FNBxhDJwMX1nwSf4qBQyHVuy9gFrin0ANRnH1sqXaMm
	 5o5hj/V5gGIQ5/pa4JhDO1rN9nraox1D/6aKmZM7pIF6KpHRPETzAPGzRNNnbUlhSFXJ7
	 TAdewGrXFXgTnnhYwf0XeLIo9+et76hbireatY8iAvKYBL6R6Clq2uTHFxo1T2IoGzHgH
	 bxrkM3gGvBjHxCIiWeHsHZ8IYdYtdcpcojo2vLOZlO9rorLdkR7U4aKA7qOTpFgEvMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035800;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ej6PCgJE3ZhJBnOfI8XODB8g92rd6+eHiMAmNjt03NA=;
	b=eieTLPcH6i1MHdgZJyigAhIo8xWECODyeIsBoYnQvekaj3IDcBeOKiBiweRiG6MH8PEA
	 EC4I9XjM7gqE0Ox8Gzu4BbpgBS2QF5ezZfUzcoxIlrbBlLleptBZJ5jlTnbN7pkHxiKuS
	 72yWZGR6E1N8fTkV94wHy9OFX4ngWCkKIt9R5f0WPFdxyA3ikfFp19q7jWP1OAPUkixNz
	 cVisvWE9IeEbVgWb9PX154oi67pEJ9IiRcGS2p3X4+gIFheEk2RF6N3rm7gBDzahev8DJ
	 e2eiggK1+On1YvR5V8fZLT8KsbOz3V4cCE+inFCsR+ieXlSg0lcIRefvOZlxVSW8KcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="eW/CCSgU";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f37ggM+1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE9CA606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:49:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE9CA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eW/CCSgU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f37ggM+1
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V1sh3220008
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:49:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=ej6PCgJE3ZhJBnOfI8XODB8g92rd6+eHiMA
	mNjt03NA=; b=eW/CCSgU9620wJoWMVMCB6HDdtKkKfb9o9PNoE4KIrE6ETBaKba
	yrw9s+Nh+kM2cg0YP+kl4udymZ2d+SuFUG/SAgKfa4XdtSQkl7V9myWCSHL1YOy7
	rSmsKhxqrpapfMsdHWJSkr2X0u9nDwsiO5Pj1JIi0Y4nA/C1WUAOEIiQUzwfOjW0
	hhxVN4kKEpCwYs+Ui1AIt4zrfDSEK3Dt4YZb5EP4R/nGi1aMRuKjT40YGixzsN2i
	ChoIX++QVyVjXSl6cQDj8kHycNRfaA4KtZ+RXE4TndYRXAjSbbWc8+AfcH03dPG+
	k4VeUNX1HtP1vOzB33wG4TzmCUZYV5yMLkQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7mnep8up-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:49:58 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f37c94ceeso1759090685a.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 02:49:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796035798; x=1796640598; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ej6PCgJE3ZhJBnOfI8XODB8g92rd6+eHiMAmNjt03NA=;
        b=f37ggM+1+wTIk72C28wAqc3sDeewaGfeQbAb3rnKxI2/JLl9/vZjmCoPF6EwrQoSsn
         6Wnj21WCPpPIKQbs1uE48YKQj50+ia3YhKldjU+Z+og5ZOZj8NH2N1E0WB6x191LZZtM
         h/ZLvCwja6DBLDaFVcGQOUefSglzhBOIZbN7X3Q7BO4mGQnn7ZMuD3beQaYp8R/N1Wsq
         D9FZ5AcgABWAvW4nXeXj8mgQf0rFyhRkkS7Y+/s3U9d0XYfYYDbM4LJRAeanbIb8eGx4
         ex5/oOiN7lEMYCUwaYm99qz0JAnHxB+i3+oZu3wzFdraBd8kcx/V8aHaPqMPSyr2sOe6
         S/AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035798; x=1796640598;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ej6PCgJE3ZhJBnOfI8XODB8g92rd6+eHiMAmNjt03NA=;
        b=P7ADUoR2Q/dAMzCQ0zpsCpPw5CXNkXnPmdz1Vnf4PnL0VYXLMLrUdqOi9RxtX/xFnW
         YfeB3F6Aor6jJwP9rV30lodH+JujQ/CL25o1376doVVd4V9ueFWWkscm+hJwLTdtJEad
         amH2u6Xx/I4lHKS9SE2y4dK0Q0LsYdc6W5hYRJMHFGWvBW27HcyQXZqPokDO3zJjTnT5
         62gsTC91Syl0GTyY7ZLrZ3EtOUGdDcyszPPpsLkKQkfUV1G+9A5fQCteISNkVCAmL9+m
         mkVHCjIU5VajA95T7REk4DPNfaZzkOVnTsn0OY9xJLV25Pcplhp3Ov6neNBOS10a8rpO
         mjBQ==
X-Forwarded-Encrypted: i=1; AL+hErF4VDLEF+ULsmokkxrWq5ngV96ktnK9Q9rJ4Nbc3zBc1abrifoPHYd47Qle2EoX5kEvu14FBZlgyn4j7tk=@vger.kernel.org
X-Gm-Message-State: APuU4Z82d2KX4YAmB1gTzWqZbx+LqT0iri68Y8gBrsDMU/gocgIFeYh+
	oC0Mna6nRbvyeO7UYGpw6HmRo3nwoBzns4o6iIL0qXYtHuM1AiZ8YEPXgKRj9QYRy32UHbbZJtg
	EqKKVu18KF3VX+ZCZz69TzIvig7szv++lxpuP+2sX4nFAj69efR68ZSASCOsty5127Uk=
X-Gm-Gg: AZFdTZdApc1eogH6ikZDfc9aiwyWENcdjgDjubiNcgESoZa6bZ//QyZ8XP51Ta+ySrI
	VyDHCJDoVvyDabiHeM3su/eR22iFCWQy6apK5CBoy77grXfkwkjUMQPDRsRt6IZedqjAjc4aQHG
	rFAAHHHq7E8nJlzIRDmlPyTMbneA4SWs4fhMNuIfLbbwTevthUmM3biRUUN++U88RlX9TnqszgJ
	6m4D0U7J6/53nmEUU15rJogiqfQEI8ROWTUH6dcmnUAI8E5O1oP0UM2ncnSwOGMIUsOwAPC7nRx
	tPD9oh6kVs+N51HN+NXk08XsJH/YEv0Fq2i8df+stoOyJawc4OGXZXfqIq9tCHsg2gN/B19wSeN
	QIMZ8i+/H3xo0jAmF8dmt/h8Ufv68brnS50mWc5fmbap/MRF4SGFpo+B2wx1lMIUBJCI6ib1Rsw
	==
X-Received: by 2002:a05:620a:408b:b0:949:3cfa:8592 with SMTP id af79cd13be357-949b35acb46mr5790683085a.17.1796035797836;
        Mon, 30 Nov 2026 02:49:57 -0800 (PST)
X-Received: by 2002:a05:620a:408b:b0:949:3cfa:8592 with SMTP id af79cd13be357-949b35acb46mr5790681685a.17.1796035797412;
        Mon, 30 Nov 2026 02:49:57 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442693sm845401435e9.1.2026.11.30.02.49.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:49:56 -0800 (PST)
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
To: djakov@kernel.org, bod@kernel.org, linux-pm@vger.kernel.org,
        linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>,
        Atanas Filipov <atanas.filipov@oss.qualcomm.com>
Subject: [PATCH 00/10] Add the Qualcomm Titan camera NoC interconnect provider
Date: Mon, 30 Nov 2026 12:49:45 +0200
Message-Id: <20261130104955.1288089-1-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: nyUU1QnpL8J_WR_PCsmxN90AJUQVgtgN
X-Authority-Analysis: v=2.4 cv=Rf8FmFtv c=1 sm=1 tr=0 ts=6b0d54d7 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=-eNaMT1IT4K17V96HlYA:9
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfXxal/1uBU0EaO
 8+gCCXiYgkLsrQ9mm+mLm5oYsxD1uG6nLPBKtpos3n0VTMnSNkCrDT6/QFuP0g+854KVPwNQv7D
 vvGLTmo7huTuo4p5MMlFQUziF8uTmkdqbXyDW2zI5rCUsOJGcmlEkt6MxKQwVufP12GS1mPhlEz
 /NTHh6AIQMjxRUulj5D4j/capoRPWrJqHFFGdBFYJZdFGzbd3sfgJt0NfScDX+Rwx01jXumdE5c
 aolpqSrfzEgZthTcxhQo/M1RY2+TYnc9h7mjQqWVavm0ggrr44Shap+YLWgo3P18zcoNFJ+wr1i
 kyaVX7GcG0fXnFfSFBSuU0nKTl2PV/oT91yGWz3LH3TJD80eP4znnBsUnU1jnkhVlZ5JDwZOr6f
 63kJGXu0iLWDxkI5e+nxs38jJqO9hod+vmnoOvZMUV6pQvPKXpvrwPgJYdc5D1wNaJIFhvNhYvO
 f6jth6wkGpRE756FPiQ==
X-Proofpoint-GUID: nyUU1QnpL8J_WR_PCsmxN90AJUQVgtgN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfXxFFwxyJ4H0vu
 Q+bXOG4nytkjHJDSVnIglyIu9GA1i70lkixr7GQ/aFBDfoqqxaDdMlYq8455REpWXgUzrFetEU7
 b7ELF54Zr/VjV9ib7uZNTnCq4GKyecI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300042

Camera drivers can set a minimum rate on the shared camera NoC
clocks. The interconnect provider lets clients request bandwidth on
their camera NoC ports and on the camera AHB path. It uses those votes
to set the AXI and AHB clock rates and select a power rail level.

The series supports SM8250, SC7280 and SA8775P. The AXI rate follows
the largest bandwidth request across the rate nodes, with a margin and
a minimum rate. The AHB rate uses fixed levels. The provider uses OPPs
to vote for MMCX on SM8250, CX on SC7280, and MMCX and MXC on SA8775P.

The provider programs static QoS settings on runtime resume. It logs
and clears camera NoC errors. A client can use qcom_cam_icc_link() to
resume the provider before it resumes.

This series adds the provider. CAMSS and JPEG client conversion will
follow in separate series.

Validation:
- Built this series with W=1 for RB5, RB3 Gen2 and RB8.
- Checked all three bindings and the RB5, RB3 Gen2, Lemans EVK and
  SA8255P Ride DTBs against the camera NoC schemas.
- Ran sparse on arm64 and x86 and checkpatch with codespell on all
  patches. There were no camera NoC diagnostics apart from the
  checkpatch notice about MAINTAINERS.
- Earlier hardware tests used separate CAMSS client patches. CAMSS
  capture ran on RB5, RB3 Gen2 and RB8. On RB5, a forced IOMMU fault
  produced a camera NoC slave error and the next capture worked.
  Hardware testing of this series is pending.

Atanas Filipov (10):
  dt-bindings: interconnect: add the Qualcomm SM8250 Titan camera NoC
  dt-bindings: interconnect: add the Qualcomm SC7280 Titan camera NoC
  dt-bindings: interconnect: add the Qualcomm SA8775P Titan camera NoC
  media: qcom: cam-icc: add the Titan camera NoC driver
  media: qcom: cam-icc: add the SM8250 data
  media: qcom: cam-icc: add the SC7280 data
  media: qcom: cam-icc: add the SA8775P data
  arm64: dts: qcom: sm8250: add the Titan camera NoC node
  arm64: dts: qcom: sc7280: add the Titan camera NoC node
  arm64: dts: qcom: sa8775p: add the Titan camera NoC node

 .../interconnect/qcom,sa8775p-cam-icc.yaml    | 163 +++++
 .../interconnect/qcom,sc7280-cam-icc.yaml     | 160 +++++
 .../interconnect/qcom,sm8250-cam-icc.yaml     | 149 ++++
 arch/arm64/boot/dts/qcom/kodiak.dtsi          |  62 ++
 arch/arm64/boot/dts/qcom/lemans-gearvm.dtsi   |   6 +
 arch/arm64/boot/dts/qcom/lemans.dtsi          |  58 ++
 arch/arm64/boot/dts/qcom/sm8250.dtsi          |  49 ++
 drivers/media/platform/qcom/Kconfig           |   1 +
 drivers/media/platform/qcom/Makefile          |   1 +
 drivers/media/platform/qcom/cam-icc/Kconfig   |  14 +
 drivers/media/platform/qcom/cam-icc/Makefile  |   5 +
 .../platform/qcom/cam-icc/qcom-cam-icc-core.c | 638 ++++++++++++++++++
 .../platform/qcom/cam-icc/qcom-cam-icc-core.h | 146 ++++
 .../qcom/cam-icc/qcom-cam-icc-sa8775p.c       | 116 ++++
 .../qcom/cam-icc/qcom-cam-icc-sc7280.c        | 143 ++++
 .../qcom/cam-icc/qcom-cam-icc-sm8250.c        | 136 ++++
 .../interconnect/qcom,sa8775p-cam-icc.h       |  17 +
 .../interconnect/qcom,sc7280-cam-icc.h        |  21 +
 .../interconnect/qcom,sm8250-cam-icc.h        |  21 +
 include/media/qcom-cam-icc.h                  |  26 +
 20 files changed, 1932 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/interconnect/qcom,sa8775p-cam-icc.yaml
 create mode 100644 Documentation/devicetree/bindings/interconnect/qcom,sc7280-cam-icc.yaml
 create mode 100644 Documentation/devicetree/bindings/interconnect/qcom,sm8250-cam-icc.yaml
 create mode 100644 drivers/media/platform/qcom/cam-icc/Kconfig
 create mode 100644 drivers/media/platform/qcom/cam-icc/Makefile
 create mode 100644 drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.c
 create mode 100644 drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.h
 create mode 100644 drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sa8775p.c
 create mode 100644 drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sc7280.c
 create mode 100644 drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sm8250.c
 create mode 100644 include/dt-bindings/interconnect/qcom,sa8775p-cam-icc.h
 create mode 100644 include/dt-bindings/interconnect/qcom,sc7280-cam-icc.h
 create mode 100644 include/dt-bindings/interconnect/qcom,sm8250-cam-icc.h
 create mode 100644 include/media/qcom-cam-icc.h


base-commit: 3dd8c790a7b7027abdd568e36db5e82ffaea7c77
-- 
2.25.1

