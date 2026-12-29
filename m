Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528074;
	b=wj1LSFYKGbWz1ggAnM2lpE20nJ3EwdYuMU6yvbYPOaUbh1VbtvrwKWhqWg8eJltPD/IN
	 YaywDNXZWwmt5BxS0iShfm02jxggTXeK0asPa1k7/klWyN/Cu+CNh1pWcGp3RZ5EOx90Q
	 6GS9vzYbcX4r4jBAHDFsJlF6ILt+XuFEm/7AS5NFszRd+wECoG1Jnuno7wL9ly9peHZ/7
	 sGoB72AGuhJOWSIawLqORySMBdsgzsjE5dehN9vyV7i1RhnsG+PLrZ45d/gz2R0+k8qAy
	 RSuG1CKPpqkemlJW91CHixaYXoJOyGa6lcdLWxEYES947EfPLoVdAKuxVbSBdwvnzag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528074;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bb5H9czMF06T+JoMi+nkubNefFkfI2B6oQb+3v/sERw=;
	b=RsHdbUR39WmbCLvBzOtIAgDeHZp7cWMKLemlI9Drg46+R5Z8nf1oL8UjBMHqFLJzUVRP
	 BnS58H0x0I9DK9kob3SAOvLrGe4fF39/I3x66mbPIiZh+gbTuPStwjDtT/6oHPeGpAAom
	 aTjcQ0wytUkr5Yzim2oZ7FD9KCIknOCfe/mjU0URrRiRtgXjyn8V2v0pByG/JOv5Ht7+b
	 0qqTrLi36G4FbE6ttXBMoKJlHd/ZHsHFMRALRsQ3MLUEeQgCFTjYU2aZUAKYsvMYVLXZp
	 pq0jnNNTG4YAEMQgMhda9n3PjZP7oLXA1mFyNH3KkGbrwEmTAVGEkoQTm1R516sY5lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PYcJgVAZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g5EyiXoM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 747C8606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 747C8606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PYcJgVAZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g5EyiXoM
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT3mFPK3220702
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:07:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=bb5H9czMF06T+JoMi+nkub
	NefFkfI2B6oQb+3v/sERw=; b=PYcJgVAZEwdnbq7QMavVo7+INudHazSzb8Brhq
	DgEE9vprKdKLtd1o3qzksll8Zvu07F04wr9MdgJtg0jzMaLfr9WOqQpcd+AxbI3i
	0dSpjTdJNMVQCkm9pLOPDkYJhjdIhEjpINMydczNuPqasrVwWHpYN9MQrNL0i0zb
	IlZGOaT8lBE6kKIqeD+C+kXZ8u7ryaSw7+GoOpmu+thcl3NNH/yBGbbqPwoPzMxC
	HVbWZG+k9eNFOMhyPzRIal36Dy90wNyIH7qbN3WnufONcI9nlTp5eXsJWUn3skVY
	X4SB4CsdnbFxkwRyG6QrcTq+utfYI2KPnSfsS8fQng0nVU2Q==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jupgn31as-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:07:52 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b9b67a813aso6770124a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 23:07:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798528071; x=1799132871; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bb5H9czMF06T+JoMi+nkubNefFkfI2B6oQb+3v/sERw=;
        b=g5EyiXoMN18sDg2lYfLcu25r8hG79AQWXpZziNT08PyUT3S9pf6RaHML2q0wAFoh+z
         YIVPJpTEQ2wn2vS/6fGQaF43ualXZgG1Jpmvr9zF0wqRU9OFYNOZZjJwgnDJohd3BD64
         +3qYECvHVZwWRDm28QpSDlENxKiQZD+JS2suC1Q8dflUy3l1iWzw6pxhru96FcYEPl+b
         qxl0dZmhqT8iVfnSGy4rn/4AlDyiQ1C6Du7UqaQJGCT7sOwcZgnurPqwHZ2WhnU06PgO
         WyozTOPte5OrC4ABsuUa0EMvruNCM92A6lnk4O/tWE9bLSidFRc0JV7bhqMGBsZstb/Z
         aFCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798528071; x=1799132871;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bb5H9czMF06T+JoMi+nkubNefFkfI2B6oQb+3v/sERw=;
        b=czqMmyY9HEzSTsja3lINSdjuvFy+YKZn2g9KfTGqbPObmK5DbzmFEPmh4Ao6mdTqyr
         ls7PK8JsTCKSkO+MAsbvDqcyZENblZ/E2oXSJiYo22rlc+DnBb/+UDm5WjiX5Omlmh7d
         LgAmaM9FPU1msCQzSmk2lKnUhCwkAZIjYABsWsrB/8130G7TpWA5EL2zcd3h1Lu1t4gE
         8nZFNFA5Z0DFdkg2WZFJDoIjfX3LYC/ZAkXlAzFJ081QfHs/gMeRO6clBBaeRmLYFnir
         P+FrypnhFGw/zV6mJoLYwk4ehlBqoVXc2eMPx3ZOC6WsmlO0aEnaiYFGrQ4A+w8wUnW/
         TBBg==
X-Forwarded-Encrypted: i=1; AL+hErEEUge86AJO+jpdX7KFUth+B6/xASl3+e3ggDIijvBk+S9m4aNS3EZ5hv9WFzuNBOdVpZx2mQ/b+ClYQr4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtLTO+ZcK/GpA9vw2GmqZBPBZ3aDJ5MBXOqh2Os6dgvVMXIF5v
	2yg3sIMqEz5nEL/3qqEnsjdM3sYXutwtkz3syZQ9xt0eNG0hnxPmQ2+SBjkMY9LY7q3sFEDCfdu
	dis1NjfyPuXANqO35a2BSkbzqMYMiWEV+6KbubCMXrH/9kEhFOFKZaVh2si9dyyu2av8=
X-Gm-Gg: AZFdTZd5dru0Ow6PgC/cW6/AsV9bCBK4wbEVCLnYWoI1Ccwu8pUeimfXuSESDG00hZj
	Pcc3OspSxXh6LXECe9IfAxqkY5cwa09n3WpzNIDnDsqvP6HGCJHTNK14cvSWMh/5XG6iGjboMBh
	1I+lq6zHX4qtN3GuzdJgP933567i84nZr3y80qn6sSApAYLvLth3HyPA9WH/qhtfcEH50f5S274
	q2h4wx1nv6Z06bVdpAAo9jVJScXoOe2bNgDzWlVF0oTz1Oxn2CwrHGdmAJ6BBUmnJa0UAXGcwzj
	ZiFgGu206F4CssRrjhF/2v2OJmPIfBfVOR07tq1V55ESgyYhwhHOCAEjD8L9RtVQ6f/K6BgxGR6
	ikeOpfHCgYL3isz3DfTecAJXNl/FHHgaC8G7yUjl6vjHn4NRT5QmKAaCyRswUBjrkEsbO2GiDfT
	oLrSQq+P4nvlyat81x
X-Received: by 2002:a17:90b:3c84:b0:3bb:a3ae:9d27 with SMTP id 98e67ed59e1d1-3bbbb7c7013mr18107862a91.41.1798528071321;
        Mon, 28 Dec 2026 23:07:51 -0800 (PST)
X-Received: by 2002:a17:90b:3c84:b0:3bb:a3ae:9d27 with SMTP id 98e67ed59e1d1-3bbbb7c7013mr18107839a91.41.1798528070840;
        Mon, 28 Dec 2026 23:07:50 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9edd7ac03sm26890961a91.1.2026.12.28.23.07.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:07:50 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Subject: [PATCH RFC v2 0/6] Add support to display QTEE/OPTEE secure logs
 on Qualcomm platforms
Date: Tue, 29 Dec 2026 12:37:18 +0530
Message-Id: <20261229-qcom_secure_log_rfc-v2-0-e04302779d2d@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIACZcM2sC/32NQQqDMBREryJ/3UhiVWpXhUIP0G0RifFHU9TUf
 JUW8e6Ndt/NwAxvZhYgdAYJzsECDmdDxvbeRIcAVCP7GpmpvIeIR6nwwgZlu4JQTQ6L1taF04o
 deSyxypIyLWPwzZdDbd776gPutyvkv5Cm8olq3PY2rDE0WvfZv2exw39vZsE4y1Dq7KRFnPLkY
 onCYZKth7vQC+Trun4BpV2qqdQAAAA=
X-Change-ID: 20261202-qcom_secure_log_rfc-304aed95b6b4
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAyOCBTYWx0ZWRfX1gwmDGrSVJJX
 0kk3ZeQmfPgub4lsoDbsV9/pTjIA94DBYEqRmZFN62d5c39x/bdOYQl/hZUf61xh7xMwao7QODk
 K5qf5I1TR5yQgodWF+oT1Of3LT3ahzicF+Mk9EJtOAgmTDArYcLkq7jCNQkaFvXkAvQws870AXO
 U/MqWPsMUej7Mn5UY0e4q4f+ONqzWg4QkDQEl6e4zSB3Uocgwit06kWC52Edxv3mn0Kkt+6jhpQ
 mn3mKRfsfAGTQV8AEOvxmYg8UJmfq8K80kTm/9TCNCdsZ2Sv1P6SNos25agbMyxiu/DNgMPQ43z
 qRSrOmLiaFtUPINvg/kfKgm3SBIBugFbAWmZC+51jJHJrEyWmiPUkLxDmICTvGH0jmBnHtIqdjJ
 9UDxqD05cJoUGTtz5lcdRm2wC0e2XJrqxEV617xsErx8j/TXb5shgVSAbHGSA0K123YKX2AsGmm
 cM0LTq5YphTvBrNvKcQ==
X-Proofpoint-GUID: uThzKxKbFymT2Doigi0GOZmhx8hM8KPH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAyOCBTYWx0ZWRfX+gRx7cjC0sQs
 NrxLsQo6WnmcBgUTOm7n0yqVAtMDtBITue0LXeBMOelp/d49oErZJhVjCnBrINPzBJihJKkGKBN
 Dbp1pEju5DgTJx8z06lMhMkp3LGqhHM=
X-Proofpoint-ORIG-GUID: uThzKxKbFymT2Doigi0GOZmhx8hM8KPH
X-Authority-Analysis: v=2.4 cv=W96txhWk c=1 sm=1 tr=0 ts=6b335c48 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=nOa358QJ0SWhr_NhiUwA:9
 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 suspectscore=0
 clxscore=1015 priorityscore=1501 phishscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290028

Hi,

Qualcomm secure firmware maintains diagnostic logs for TrustZone and
QSEE applications, which are useful for investigating secure firmware
and application failures.

This RFC adds support for collecting plaintext TZ and QSEE logs
through the Linux tracing infrastructure.

The two log sources use different mechanisms:

- TZ diagnostic logs reside in a firmware-owned buffer whose physical
  address is published through IMEM. The buffer size is described in
  Device Tree.

- Legacy QSEE logs use an HLOS-allocated DMA-coherent buffer registered
  with secure firmware through SCM. The buffer is retained while
  firmware may access it.

The driver checks whether plaintext logging is permitted and
periodically collects available log data while tracing is enabled.  It
tracks independent consumer positions, handles ring-buffer wraparound
and overwrites, and preserves partial lines across collection intervals.

Complete log lines are emitted through the common trace event
qcom_secure_log:qcom_log, with the source identified as TZ or QSEE.

Future work:
------------

- QCOMTEE CSecureLog: Explore support for the separate CSecureLog
  IDL interface using QCOMTEE memory objects and SMCInvoke rather
  than the legacy SCM registration mechanism.

- Firmware notifications: Explore event-driven log collection to
  avoid periodic polling when firmware provides suitable notification
  support.

- FF-A support: Investigate FF-A-based memory sharing and
  notifications on platforms where the required firmware
  capabilities are available.

These are not implemented in this RFC and would be considered
separately based on firmware capabilities.

Tested on kaanapali-mtp, sm8750-mtp and glymur-crd.

Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
Changes in v2:
- Replace userspace buffer access with tracefs-based log collection.
- Move ring-buffer management and overwrite handling into the kernel.
- Add a common trace event for TZ and QSEE logs.
- Add SCM interfaces for secure log queries and QSEE registration.
- Add TZ diagnostic buffer descriptions for Kaanapali, Glymur and
  SM8750.
- Link to v1: https://patch.msgid.link/20261202-qcom_secure_log_rfc-v1-0-9eaf98f14605@oss.qualcomm.com

To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Kuldeep Singh (6):
      dt-bindings: firmware: qcom: Document TrustZone diagnostic log
      arm64: dts: qcom: kaanapali: Add TrustZone diagnostic log
      arm64: dts: qcom: glymur: Add TrustZone diagnostic log
      arm64: dts: qcom: sm8750: Add TrustZone diagnostic log
      firmware: qcom_scm: Add secure logging SCM interfaces
      firmware: qcom: Add TrustZone and QSEE log tracing

 .../devicetree/bindings/firmware/qcom,tz-log.yaml  |  62 +++
 .../devicetree/bindings/sram/qcom,imem.yaml        |   3 +
 Documentation/devicetree/bindings/sram/sram.yaml   |   3 +
 MAINTAINERS                                        |   8 +
 arch/arm64/boot/dts/qcom/glymur.dtsi               |   8 +-
 arch/arm64/boot/dts/qcom/kaanapali.dtsi            |   8 +-
 arch/arm64/boot/dts/qcom/sm8750.dtsi               |  15 +
 drivers/firmware/qcom/Kconfig                      |  12 +
 drivers/firmware/qcom/Makefile                     |   2 +
 drivers/firmware/qcom/qcom_scm.c                   | 109 ++++
 drivers/firmware/qcom/qcom_scm.h                   |   6 +
 drivers/firmware/qcom/qcom_secure_log.c            | 559 +++++++++++++++++++++
 drivers/firmware/qcom/qcom_secure_log.h            |  33 ++
 include/linux/firmware/qcom/qcom_scm.h             |   6 +
 14 files changed, 832 insertions(+), 2 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261202-qcom_secure_log_rfc-304aed95b6b4

Best regards,
--  
Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>

