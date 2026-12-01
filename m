Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129964;
	b=BuLiSUvH0fmp6/xE5eJf5On9gkKqND6faPwIbnnbALC9Mj+GYRFt559VEUFAgGGV+zWf
	 kUfJNiFhvv87ntb9T5w27bCcQMjDPkUiAv8f/6tELnRmPELIV77O2+ZkGQar4k+x2WHCk
	 nFr1rGS9LlvpqMOkgRDsk0pFg2EsjGWh1CmOGAvL/dSVYu7u874Pnsi2jibOuaEyNPAT+
	 P5RQALbxh7O2YEnLR9t7tEsCtSzIVvxhKfDkToXm77KpWvGIa2NDC0xuKgOYXKVZyKUDp
	 GJydR1uPR2kIalrvfddaHPqPsXMfbVcPUASar5ImhI8Mwp7yrNXWsuqmmamsFMq2Hog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129964;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9VwRyNMnAYfIHAxme1KJHNbS4HCkaIyWE51UFJW/WuI=;
	b=1PuNtIorQmZIuhAQMn0S8k6eRwitirvF4FdA45nWA0CZ1djNi4Adjry7FChMzWh+8+rO
	 q5CQw0C8rJ9Mar/49xvekra18HuuZGloq/5SBKyzhcI8vaHTVk5BLQZmVHMSx1KtQTZ4E
	 VhbDWm5aKjEfsvBRdBQHVJhTd66uaqMM1yF/S9chkpqlxHltyUtl+rYbM4sKs6oZRZS2y
	 R8ZvNB6yQ6uukqc/arKzjSqSU8BxVkQYcH3/zmESB2yP6ghMPst26SBRHFhMWeyR0h0EO
	 nJ/HMg4iqO6KFAjG6s4QVJIzc/Q1YtObUrNXS6FExGkGa6Gkx24LWaqnUssWYU5Bj3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="XdwWVqe/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fYYBkik2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DB04606A32C
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 12:59:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DB04606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XdwWVqe/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fYYBkik2
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AsNF23716603
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 12:59:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9VwRyNMnAYfIHAxme1KJHNbS4HCkaIyWE51UFJW/WuI=; b=XdwWVqe/wOR7uSCX
	ZYvsAe0U6ZFGU7vyaQv/wE5oMUjJ97NgD4HotxzHKwObmCism/h4ljIjmX1Aj3r2
	OioT4FfQIkZE0YLWoq7ItTMYKzAO2pO93vzuLTQw1wnz6I2A5+yYoefgzoUAJ9ZI
	nrPdMWqYxSakSrRYi3gVLAPxs7oJFr4TXBbdqzpVS0kqn/XoFhQW6ZYJPFFvVMh9
	At6Sk3OcR4sipy71SazCRtr/RYlMEXLxvaHkxUQCoV6If1WxJpQKH0TuqQjyMWdg
	mwouOyIhnwSteIEHTBnrjXJrew7BeujAuqUsFAhLEdmbN9YqitAZe/YHYHsu1JwV
	91zxxw==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9vw78fev-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 12:59:22 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8c5408e418bso8539820b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 04:59:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129961; x=1796734761; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9VwRyNMnAYfIHAxme1KJHNbS4HCkaIyWE51UFJW/WuI=;
        b=fYYBkik2as6bCcnKQftYec8FKQUebfv2QQM+5YsOR6Wpkn7NRh/4Gx8TYHZxT6kuqZ
         7CtrlCIo02ptPDT79SnbLcjnU4vTQ/9Q7DzMV6XebgSOCT1KGHw4t+SmxKKeSpLCFzJB
         MWSxYasEpV9/wiWr2HZpe87WFvffQLhZDKX9PeMYCazk7rijecsu+i2c5zPMnNpXTQQJ
         7bXQPnOAucIFEmNfpCs+gUhxiEAFGpLfA56WYl25BPU2+UtZx/KRlAxlNJGDTTzSCIud
         nkQnO/mGPJRIdTAKPs9S3qZNc0U3RjrhkaNB3Ute3Fce3D+O4zovbx+ZNRVvSVU+Fb4U
         1vWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129961; x=1796734761;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9VwRyNMnAYfIHAxme1KJHNbS4HCkaIyWE51UFJW/WuI=;
        b=OdPE/52MM43IE/40W6LqDK6Dfph7uNd7eJ6jO9sRGwLtlFyTaxJiYJjXtgeZg7XRYr
         nTPZALU8PrmGQowOWB9jyI26nICPkvYDxJJd7RSequfsx+vKBBOysAG6CtBYgy/98Okg
         IiwTgpQ0KB/aC455NN0XpKOit43THlwXeBH8DKonF57iHULf+RXMAYEglGbHXQxPdgpj
         pgs5iC/HnI/5iLq+Hx0gNTL/LVi8fx0ciDwUm0fvXKSt42UFflu8nJ9sOm/6GqNP7jBW
         a1vzI5EdmWguIKbZmYBPgdXMOMwX2VrRZePJuZ9NHCCCxJSnbEj7KzGbUz4XCdbfgTSA
         9tdw==
X-Forwarded-Encrypted: i=1; AL+hErHk2EA0C7Mo3FABlbDjNuD/CL9ekU1vk0st7Rkw6LkDBHCPebfIC0lsDOnK2fDwbqGfNugLtlf2TGQ9iVQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9WUcPa980LKsDxLSkXW5e4Yhr+IZ64vlbuu+xuZr2VYBjg0xW5
	FXAh27BsDMoBEnT8OoeI7kki8H+oc69yWh9Qb4zRVKtFzGQbhoQaomS0YaLBMfKW3SOMLcqkIfq
	+hbgjBm5pb2Zoh7tnEKwtYfDPymrhwCRSrYFCzSZMB7Ch6HEPwqoYDYVRJupTavb9Y5w=
X-Gm-Gg: AZFdTZetDe2lFh2HKKhLqPVirY7kSybGVkUSh7VnEE+mhK7foKtogghmVNFohTY5k3F
	ZiZTF8cIaK976uJrP6fFZUQU6Ul+DyUNuh1ChfBRqOxfQELSuoRLJhyafr5Rp00PcrHVTVkPqTh
	TVsJij5ZTMxV14h5vlmFEzBDU4tJG3zVqcRg2DjBfvAJoJ6KyE81Fb+00ANaxN0cv7GwpXfZaTZ
	xOTNZhsS+JgWw+EgLkS3MSAUM3btSEJqdwWl87+CrH9VljiLMl/za68Lv8g17nh45OIHVK9UtlW
	lZP20zeVbLXKKT8Y4lb9EAB1UzPTJF96W7iTltxqB10aZUUokPQ1quGS20Lux0uXxWbc606ovf8
	pkuH+fqrPyCFNniTIXHZYsqfqCpQ+rWQ4uBxIZSwWQFqD2T5cEm2FdC2K1gm6tEyi/bZbXJxwzs
	HslR5s
X-Received: by 2002:a05:6a00:2d8e:b0:869:9298:ba59 with SMTP id d2e1a72fcca58-8c876741225mr39262609b3a.0.1796129960960;
        Tue, 01 Dec 2026 04:59:20 -0800 (PST)
X-Received: by 2002:a05:6a00:2d8e:b0:869:9298:ba59 with SMTP id d2e1a72fcca58-8c876741225mr39262567b3a.0.1796129960457;
        Tue, 01 Dec 2026 04:59:20 -0800 (PST)
Received: from hu-gouravk-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87420be40sm19539289b3a.57.2026.12.01.04.59.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:59:20 -0800 (PST)
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 18:28:56 +0530
Subject: [PATCH v3 2/3] arm64: dts: qcom: nord-ride-embedded: Enable iris
 video codec node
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
Message-Id: <20261201-nord-iris-dts-v3-2-70f2111338b8@oss.qualcomm.com>
References: <20261201-nord-iris-dts-v3-0-70f2111338b8@oss.qualcomm.com>
In-Reply-To: <20261201-nord-iris-dts-v3-0-70f2111338b8@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Gourav Kumar <gourav.kumar@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796129947; l=1022;
 i=gourav.kumar@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=3f/TKIuHesYZU9TLZcTkUD4yAPks35/nwbxYhtbY9Ko=;
 b=EKDYBd7cJG7E4ntFff2rRgwh2zzBflCx1gEbChtfzGpScCw5DCp6KtehONyjLglfzed6inwUB
 1P1myNnj0qVBz5PAaFwaBN+4N1W9Z+J/X5L7YlxhH232STJBJw1xbJc
X-Developer-Key: i=gourav.kumar@oss.qualcomm.com; a=ed25519;
 pk=pp/OfJjGYucjyEYKqArAaVDesbfWZ44Dom+QtAdDZ8E=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfX+bfNBRlY8Qy+
 smllKxlJcEdXOd3Mup9rnvnWRbClKlrrj9DrTNG8ylMIucegtXp4XzWDGVkQmE3cyXvRVCJYgao
 2uMES6c3XPV1wcVDuiVJIw/bCoD4nyfRlwyYntw+MTwnMc7il7/BpFTFPAjG6Dh1ZT9zTo+HUYC
 pBR8sjtchzhJkCDuB/MkJOmsRmPmPc6U9GO1U41tXlyChn6exRbXuXg1anG7c3mCCX8MEM1fUPL
 sfqWsVesLfvDQMJ7T7+w3NIzRKiOLAP850ZdkEI987kqXjNhG+wr8Q2JHaa2s4HLnjQrh7OyasD
 Omi5+1uLEKDWieJqztQTXSs7Aas20aCuWfvpzaIBJf3oCvtwFeLSjPpHB9fLf9P/BwIREM+l0K/
 7uMSjY977aJsqkV25voN8Ns6QM2nTBcFi0SZchFqOqhBAACyWtYbeL5YmChNLkIun8HYXn7fWc1
 9mIIx7GOA0SCyDGUoPA==
X-Proofpoint-ORIG-GUID: bn0hYb2Yd_wEsl1ETeGDCzdl3GDScswy
X-Proofpoint-GUID: bn0hYb2Yd_wEsl1ETeGDCzdl3GDScswy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfX1Ug/qm9zo4BE
 wl4Enun+zd3ypEvlY+e3UhRKZ8lXskYgd9gKF36kaWBBoUBKKMg1W4l2xtgyb1ZgG1i6bGGfe9a
 kdYZlM5Sh/Ms4fteltcjCnCtTAF5h/c=
X-Authority-Analysis: v=2.4 cv=AItH9idw c=1 sm=1 tr=0 ts=6b0ec4aa cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=2Kdgl9tpF7yuq2k2qQQA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010051

From: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>

The iris hardware block is described in the nord SoC DTSI, and enabling
it here allows the media iris driver to probe and use the video codec
functionality.

Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Co-developed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-ride-embedded.dts | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts b/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
index 3f764069bf1b4..b31c30f460b7b 100644
--- a/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
+++ b/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
@@ -464,6 +464,12 @@ vreg_l3l_1p8: ldo3 {
 	};
 };
 
+&iris {
+	firmware-name = "qcom/vpu/vpu36_p4_s7.mbn";
+
+	status = "okay";
+};
+
 &pcie_phy {
 	vdda-phy-a-supply = <&vreg_l6a_1p2>;
 	vdda-phy-b-supply = <&vreg_l4a_1p2>;

-- 
2.34.1

