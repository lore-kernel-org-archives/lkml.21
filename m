Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797826913;
	b=Dh3QmaaVoc6ohFyNTaOXQ3dYy7qzU+jwEfrWauKD8NhvRa1PSaAKAbt8kt386co2k6hD
	 Yhkx2sB+ie9QfWNH9zRLUMJpFbXHhShBHRdyHD/n+gRauybdrc6JhjuT3SwKZmj10LDWv
	 MQ/8OinuE8lD0daLlcMH61JXOjNgwVSf0w+LmBFdyNpINWqDTaZt9f5QKlFvxadzl+8ms
	 P0Qtc/89QwTSJioPNqbeW6Nql48KDfB58cMBTweGijx8/JveWQM9+IBpjZX+B58ewgaas
	 1UI1Na+zFt5MEmz65pwkPDMqGDM+zPw+7IBlOkWKA7rSfRVaYpJFTSl8DWzzz+2e2og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797826913;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SYepDQ3KlM90v2o77BHakUqcyvPzmBnXpM0qWZasThg=;
	b=rik1mnGoomRmly+UitY7I8GV2cGN5r1SI2NLrlvOHdKp/B2k6I5E1osJryJl9gY8ih4L
	 lDmJtsnKHRc745Paw0OOE1d8l8noabu6aBtDhkL3GoBN0t4hSc6fHnLNSiWVjU9wRAHTo
	 aOngTYbD5UXeuDUnrLpDcCQf6vm1e2xGBAqcfYzDEZFktz8j4515dDZeOHwyotoOXy2RV
	 Fg4f7LNkON2qxZm5rmm08jPG05ZJUJ1vATzxceF1/MX7Z6tAW0B+5AZPD1z7y9FhYe2Y0
	 Rbl9iVFdknJXlxsTUflP6j8cVijEWIGa2zssAFfZU75GZkXZfZL++RPgEaIR/TnynBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bLZpaRyZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bwQ0ZxkP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39D8C606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:21:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39D8C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bLZpaRyZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bwQ0ZxkP
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL0v4cE4068657
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:21:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=SYepDQ3KlM9
	0v2o77BHakUqcyvPzmBnXpM0qWZasThg=; b=bLZpaRyZhSiAebNwxDGWn+hbPeX
	LkOu+Cg92hiANvQx0Be/RWVrJQNrQjaSgdqFOR89pijryPsGXzqPB+CuKRKUFzNS
	n9xpqe5i3xreFiRkqKVIfnH/pKMZbMaUkpwMsJrt0xPLxy9wG4nzWyU6JlrznOEt
	XMOA6m70aerJlKk7/9zmGOfew8MjxTQ25rT7V4UbSb2svBcG29wVw5lToHQxtXlA
	VSRgEHryj22XZrMHKpVPNLQgsNYeeaEzMOS76D0vIacQhWcb8cOv6wMT8Wo0mhFu
	Tj+oR0UfMJmfAKUM69DbGduaKtSiQ5yhsZn8tCtUAz1FBKDab+yGo/XYFMQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk79ve89-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:21:52 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38aa7b42477so2220988eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 20:21:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797826912; x=1798431712; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SYepDQ3KlM90v2o77BHakUqcyvPzmBnXpM0qWZasThg=;
        b=bwQ0ZxkPZk2m79Hjqsgc2iASA1kk9ei2Y1ovLeWTEEpE8Lo6kQqDT6/4sJSElqe/1O
         z8P4JxBLLVOl3IOh6Z69CMh1PjYYf+UwopWDbCacOWiumO4HUyMJ8ziIwN+PEqXsNUcL
         JH4Bkrt1q1uLjVSOvJyL0m8cb6jXez75cYwwRMgySHre/n3YBs0v5c5qshOOd4dEW6T1
         Fsp1NfKni+hqHKLv+tY2VjexJtkEh10GwrB/EIJZF41O/ChB6rbqER+yWj4qjxXSAV6r
         SXPVFyqYjNcOZIEwNBHreu4rqHtsEsMBIFqUeEo/bLQtis7Hl2zLhUL7iXsz/v7uG277
         yDiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797826912; x=1798431712;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SYepDQ3KlM90v2o77BHakUqcyvPzmBnXpM0qWZasThg=;
        b=uHg1dJYJAruJ8SqNtOwvMPicCzm2W1SbVj5zT6j35l313hJErU0lTWhMLBVuA7NAwc
         weOpKozyutywCteMjZ3S+gX2H5mmw7/xZ4vEzXa5ru99gLOTK3PdJ0IwCHxL/y9ewfvS
         DNrlplmIP6oYj5PO6CfKbK4Ovbc6CChpnZCbDkx1CX1e3gAofDLEaD12dZjF0ThVeZJ1
         wrxQpIWdSitJuEEtOeBvOsYbepQpKt+sX0nbORqkAH85LGCNnYpHVCnL7bOYscwEo4EX
         NC/6AulO6mLGRaJwW3klPEF2VagmvvDlCDIVd9hlr6Hl4MO34Ww1fk4PjCPfJ/qHKrl8
         wfbw==
X-Forwarded-Encrypted: i=1; AL+hErHmbkGvwWl8FJRT0uYy9u75ln2LI/qGQY1UeMVBzhhStDvJdoZSV7p3QddJWWno1hMzDZtu7VITQcgb90c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFn2EXW57tzZsUDVtmRqdYdfwY9+celwVf8Ug2+tHOB/g0ZqUFw
	cN7VtKvhUFzKO2JBibFDgsHJ9YB90RHc8tsqTeqfeuTs5vNWrD8W7aqg/6ZR158RAZQ2DQgPUd4
	E30Rdztsd6IhR00Vs+4bcaGyM7/5BlSVthvd9zvzkcMFrMmdqxiL296w3bXRMvnP2Ydo=
X-Gm-Gg: AZFdTZeAuLtIkjtClQYrbhVutPXS3wIjVWxP4CcpNA1xjU7Jg9dpxM1gXb2ghag4rcq
	WSuDMSMT8FMXwlELIk+svLvywT3x6Fgc0C4+/blhzLK5/4eiBxjjV5lcVk6sYZzsU+JsNpSABJJ
	+1lP7SD9jwsIE+Dm69qpnCjvncjzkT+AMZnJ1r8jR1rZRo6afRfXFitq6tuGQqt67ext/HITrMT
	1P9+YL5ud9SGgSipyMutIbj4JN5YiaiXsmbvRAvmCSDINRu4Srb1+x79uzQyj258cwK2UVc9hzr
	841Gbn4d2Srh1ONqlPRf3TFYegHVFUsuj1lS1UxUngJb3g2Mk12DzmX1fMBYA0+qPmDWiDk37PG
	e9kzTe2gxGOyWIXX7pWQaW9BA4o2lUSCspVRvigiUnOu6jKmieZHSMQ8EU9gRL3F6mThZlJkJ6f
	wIemGV+hDREKkK6nUNMkTS9gqn6vjgsHrfd0PiUPzOwVo=
X-Received: by 2002:a05:7300:214b:b0:38a:7bcb:a896 with SMTP id 5a478bee46e88-38a9a382ecfmr8200821eec.16.1797826911843;
        Sun, 20 Dec 2026 20:21:51 -0800 (PST)
X-Received: by 2002:a05:7300:214b:b0:38a:7bcb:a896 with SMTP id 5a478bee46e88-38a9a382ecfmr8200797eec.16.1797826911332;
        Sun, 20 Dec 2026 20:21:51 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm21753449eec.13.2026.12.20.20.21.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:21:51 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC v2 3/3] arm64: dts: qcom: nord-ride-embedded: Enable ADSP1/2 remoteproc
Date: Mon, 21 Dec 2026 12:21:22 +0800
Message-ID: <20261221042122.589741-4-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221042122.589741-1-shengchao.guo@oss.qualcomm.com>
References: <20261221042122.589741-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxMiBTYWx0ZWRfXxYT0ZdXEr/C7
 5P7Jbs9pvcVC0jJxF5ANjDU9CROJDs2D4pDm/jVu0yK1QXwcuEXDVg9xqIgoFsLkNE5eK//fevT
 qFdrBE5X/Aguk1gdzCZkJBhzXA0LVMU=
X-Proofpoint-GUID: zNekZ7H42HiOJlrg2ONaeVfvSblvetqz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxMiBTYWx0ZWRfXxwUTqDSKbUQb
 okCY2gbnBU7rAR4A31c4fBYeuNsSkP+HIysiolu6s5Tz6EyEmr1qCLvZfc/PereyM6gMMKhl4GT
 ZVcCY7tlG4Km+kUl30ps2SxxINHiueIZBza/DHhwOdUWLcKqsQuPbiT+7TEEVQcFMUW2cagkGJs
 2Mag3/2xPYqajjS/ZLELACHkVVr6NALyd0AKLUuWjNmvorcerM0xKQwpgNpw2+FNyMpO97w/ejH
 YyIcOfuSJpGEr5XmLjaIoGU5MyAMvwtxwC5r8vtjutdibRk0ELYvBaepD5OEEa7f+cdZkqY52hP
 +/fvhcyl4vth0ENZk8EgP9xtA9lGQTL1kSJD5TOtM7wHuKMjEy4BlpHLDQSUoE2zse8yXNGejyb
 Xma7BGC14vCbuAZ98lOHbcF4ETxc9Mwv+pBc8iDGFj1O8zUFFtj+s96hE3UiQtOaBaXRYqNxg93
 uqx22bOY3Xv5FHDKYfw==
X-Authority-Analysis: v=2.4 cv=ULJIjyfy c=1 sm=1 tr=0 ts=6b28a960 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=f1cM6hnKwqX_T7CTJdoA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: zNekZ7H42HiOJlrg2ONaeVfvSblvetqz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210012

Enable ADSP1 and ADSP2 remoteproc on the Nord Ride Embedded board.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-ride-embedded.dts | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts b/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
index cc1c39a1680a..602d0197fa3b 100644
--- a/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
+++ b/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
@@ -803,6 +803,20 @@ &remoteproc_adsp {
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

