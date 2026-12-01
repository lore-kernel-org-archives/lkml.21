Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116699;
	b=S8e4YUkYC3Rfhn/NDkdZsQOJjgg8KHFpHnt42m4AjLqs9/hNS5sdsuAH5rZHGulYgZNu
	 9i3htMuAzpriF5iPV37uYDUcCwbmKGc1XHdsaZnBFpzg82+S/8und2TXunYR19VXPugq9
	 7zQf/+u9E9vPqbXdEtt3CuUuC8TWphQ2aMyKUdkKTikOwdXb19UeR63yasLaDtIethiGO
	 0CE1/975Dt/nXey+t8WSEuLZCq9e1e0CXkg1GxXjWlEwp2kLjEhrKz7W5fl82KwbJcOy1
	 H5odih+w6J0TKrsUyssztQENOKaVWZh+ysufwOwXhAP+RbHexo3H/wXDNSqJpQXKqmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116699;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hCdkHLdsV+cmaaj2SB4WW9Tguf8UR1cuW+zaO1bSye8=;
	b=VFXXj9k2l0gOTET2cLlo2X2oD4MM/yGi/j2bt5afNNXYfLauL8Twf+iciUrdzcQyAsMg
	 CWSXvyuEI5QD6V+6Bo6fjNBZM8a9F6jlhscG4spWOAmHqsNhJ+8iBCmdmw389qrpC8AJ/
	 tvi1/TT8rQSMdxbUJECAbj/0THIfw/alOpKzxjYGjq6EnXLZayIPeobFsycNAFeisKT+S
	 fzYa2AJtUYrvqm4WapGmFm8n8CDbqCQilUiDAZSD7o0lq29fJaUfCfcHYTsgFKaC5Lfpf
	 44qkeUYvNnPNXbOGbTj6kSb0denCtSvkkyLomdFowQb54DFDNXQHvnBocOTaYNvrHxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QdYSj45A;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zn210D0T;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 688DE606A68D
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:18:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 688DE606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QdYSj45A;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zn210D0T
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B18HLTF1044322
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 09:18:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=hCdkHLdsV+c
	maaj2SB4WW9Tguf8UR1cuW+zaO1bSye8=; b=QdYSj45A5IOvKX29zP0Rc0VWuH+
	qTjJDduZwq9Cc52/GcC0yW7Ij6JPO4uexnBpRyI0mRCeSH6jOZM+ndJ25JrtvO3H
	UFaWW4C3ID9brF8NH9Tc1f9hysDVqb1Ssqx4BkILTM0/4yUoC5IyE4hTrc6EguCH
	nVOvO/rDchHkb3qVPxk+2s/iWmEadYZXOTQqSm7yOKb3HNudfkFIYPS+vxYapbQf
	T1ChMunXR1WUXIlmpC1l+mlnD8DSkfqEKrj+3QcWnt4OnFUOeiL2BAGg0REpVqUo
	PJssLYKhVUKbRzVKRoesJgwNak5dey508MU7cxgI4pTfwhER5dMLv/FcH7Q==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke31wwy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 09:18:17 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-89fb6a45c48so8941469b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 01:18:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796116696; x=1796721496; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hCdkHLdsV+cmaaj2SB4WW9Tguf8UR1cuW+zaO1bSye8=;
        b=Zn210D0TkEWjYH39zeeYws27TpoKHwsitblksGKt3595DeE6V5gh3DTdl5dD5ooYlA
         o2lVYgfQGxIBIFImyU9w6ICULlSGIP3FAKeBX0bRWshyvCmRKqpe+xigilU2+NaKZYHo
         QMEgJovh915ajtynETaDd4Xig5TfgfDZBcz62yk6U1menalIurwMY0REr70TQEqVk3po
         3k/KV6frttuXY+BBOmDheS6I0zeV9x/o2g8BKrC8GU4A8HkGzzsIX7SexjSp0w3uz/JB
         H3cqHkX5cwlUWKRg5tqdpgh26xZ3MomgFKNekh99ikH72eM5NvEUPlm5AwWXPMjqSMBB
         YzDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116696; x=1796721496;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hCdkHLdsV+cmaaj2SB4WW9Tguf8UR1cuW+zaO1bSye8=;
        b=IsYjVDEghSlk/rm4Yt79FuEN7uWyBWxbnUYGCN8YbzgI+VVDn1MPQx0nXr6XkK3RPT
         iS7CiO5iAqn2aGaays6KVprdBKA9K2jR+oS8QzQD4GUfz7dhH4TyGbremTtuk5y5EKhB
         H4SU8EbDyfSHjBLap8NrYXjLakoxB8c6hn0OY4iSbQz/Ssqk2QO75NMuNVNWkpTGdr5N
         9RxrIbYO9W98npWYfngg6LMOBSxwPs/R94UbL41pfuT9wq1dtjC68cUK9+P3DWHvMj8f
         6XJu8mSy38PF2MRLXRmTlKp4FadbC9zw+F+gWlsHCkgyUbkMfuD39Lbq0QTtYqquSQCC
         Qsvw==
X-Forwarded-Encrypted: i=1; AL+hErFdG0XKOMJMd9BIW8m6EWeSl8DmxXERuZRxYtjklKtoIXxsISFpdUxaEzIDwLtHdqY+nnRzwziLHDqwrIY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+BrxCt4dTJoyNcNnndEcundbGsWrFlDCNaXV/e8x/QQKZL7VnM
	OKPYAp+VQZe/UzvXKDkQVlJbQFsHgOOvxyFVzjD8sCbmMCd2CcWoNNBsizCoa6bsOmop7HRlWi5
	cFcEZFFpo3+eT9PbEwP9ycCSriDu6QRRCs7uHR28GpItoA2PpH9aCD7Zix5EathLugkQ=
X-Gm-Gg: AZFdTZekvda+NQ0bjHVuvvzMRXpyvRpi3o5/RIQTVCkbltXNretBAFPj+9GwiHHM7jk
	sgwynKEYKJD6VkBxtnARj7K18JAHaxh6SthUlvJE54md0oKuep6NjPXaqhmg/BFCU9eCsHUa5zK
	RHzquMRLiVR47hCSxh+Rl7QqRa8mUlS3FjHtemm2wyk6NixqL5wm0ZdYn8WV7qL9qHvC0d6qu/2
	L/ZVFoI+e0nusDfMGOIR+fGTzTf1b64qV8SJD4S8ynNCQI+hgh6GtsIYslBAbfLVsgN8chXsTK4
	dcKrowp3cGbDaL7PCDHS2zv9F60+MVh+ckoCFrxOzjI/3f0fu9gD/ISwJdypquFGtzN8MgW3wvM
	b/82A7xEvYufD6gsJVZmrsUndQ+m+vbp4MCitqMvDpxw0B+dL9Jxk5ds4V3iI40fECr0hRBvbRb
	MqQDqEVv/fJSBiqj/+GY2UhFIT3J0XtWPH
X-Received: by 2002:a05:6a00:610f:b0:886:a737:e0fe with SMTP id d2e1a72fcca58-8cd9fe59529mr20706837b3a.23.1796116696128;
        Tue, 01 Dec 2026 01:18:16 -0800 (PST)
X-Received: by 2002:a05:6a00:610f:b0:886:a737:e0fe with SMTP id d2e1a72fcca58-8cd9fe59529mr20706817b3a.23.1796116695644;
        Tue, 01 Dec 2026 01:18:15 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285c05fsm19583190b3a.17.2026.12.01.01.18.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:18:15 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC 2/3] arm64: dts: qcom: nord-rrd: Enable ADSP1/2 remoteproc
Date: Tue,  1 Dec 2026 17:17:26 +0800
Message-ID: <20261201091727.415871-3-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201091727.415871-1-shengchao.guo@oss.qualcomm.com>
References: <20261201091727.415871-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: hydIPsJRED3n8qPQSnWCG1jZ3l3bNjZm
X-Proofpoint-GUID: hydIPsJRED3n8qPQSnWCG1jZ3l3bNjZm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNiBTYWx0ZWRfX+N8RY5V1nw72
 RDo2jOP+Bygv2QSuQRCPT2oyMtEBfEKHVOuwc07yNn+jYZDO7j6aEMzOh99FYwjzpFRFx+kO068
 amM7fXc8DMzoU0j+qFAjQzGhNX57RZNG377Lew+Plp3ELa+sBTmx6GyYPN44dZJ5FyNH4QTULQl
 P7OPa2JmYZ5J0s1twpWb+sBMexy6Xz0ZJI456I/tENdYHT3uPNlvf0QpmcXCTzC3CvuHIDGyN/8
 v8sgQtASyOj40vdQxcAXylvJYI05f4u+M91TEWdLW8pL2x1ciauIsr956yjw3MawmCfc/3+XewB
 grZ+PwZ8TmKJ7HERVM+qeRTvdCWYwgqeaUfNGpvv/7r1TCy2Bqcqa2zYh617r5WENePC0+xGaTz
 orphxaQlLu6A225Mkhjd6MnoRQuHlg7ansuvKvKpZ0Tgi1lUaoWiR5leTSHKkuJnrFss2EiFo98
 hZa+Jt+c+bvFFZOT29g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNiBTYWx0ZWRfX4Jw1VpyVuJiy
 BBYWEHkC9+JZ7Ex2w3yktWJ56eth2iPN6mNoz26ayejBAX2ngJleDJqX5RbOkOEdNDwbeus31js
 EJ7PFlyw4CPnABauYuzvXra6ykXQf7Q=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0e90d9 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=zgm1Kg8FUmBngLn9JoIA:9 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010036

Enable ADSP1 and ADSP2 remoteproc on the Nord RRD board.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-rrd.dts | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-rrd.dts b/arch/arm64/boot/dts/qcom/nord-rrd.dts
index 827d3ba3a238..06bb9e7c2c57 100644
--- a/arch/arm64/boot/dts/qcom/nord-rrd.dts
+++ b/arch/arm64/boot/dts/qcom/nord-rrd.dts
@@ -564,6 +564,20 @@ &remoteproc_adsp {
 	status = "okay";
 };
 
+&remoteproc_adsp1 {
+	firmware-name = "qcom/nord/adsp1.mbn",
+			"qcom/nord/adsp1_dtb.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_adsp2 {
+	firmware-name = "qcom/nord/adsp2.mbn",
+			"qcom/nord/adsp2_dtb.mbn";
+
+	status = "okay";
+};
+
 &remoteproc_cdsp0 {
 	firmware-name = "qcom/nord/cdsp.mbn",
 			"qcom/nord/cdsp_dtb.mbn";
-- 
2.43.0

