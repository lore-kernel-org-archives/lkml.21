Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528081;
	b=ZNnzYm8NAfhx63rHDi+gbJmlQlpkS04gG5qSAl8+Dr+//VR/fmhdnJiKdX/YXtPvGX8N
	 U+ntGHdOHy9gOtWnu/lLx8llh0hxi/MdTbBj18/vNl11jBil88rVbsjDgUX/mpKGksWFn
	 EnQ4fK2/A+zQk6iE0g2Kq+61faVgNDlHEQOYjoAWpRTEwagJTcssLmHdrOvRV/OBoeOIu
	 VXiymObwgE0sBu/Pyoy7OfRtk20NtcoRJTg6jjMzcno9fDQxYqNUmVudZyrdWf8sJxs5p
	 OD0i8en5SFtCm+uvOwdPSOi/VhyzQzEN3aEP84fKgo6KMOtMif4WxK2wXjtCI7UDbqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528081;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ojeLAi8idudkKnnJZA3f01Tcit4mOZ8APtpwi2kxYvM=;
	b=zmuwb61/+xW5hvVG85ojGvTKIzFsuMhuwtYGlq9BUQ61v/8LNRFfnIdGt6dFSrcw24gL
	 FEVWc2pAlhIp/fXhNo8cdIKgFpV42SfMA39OVLoaTs1aSZi+RkNEknlW62+r2fmgCIyMl
	 0+nAN6nMjnXe4yOo6DbMJehC6dJohQlk3G7K2cPsUQq1Pg8IF4AhKABkhekm3swSEW4zU
	 eefMgr7rzysTj5gOU/VpjL67u83QMm9Rg6icdg3hQfRbnGruhK/2jEqtdEHgpE+ReavFM
	 QQy5Ms42NRio/ZPu9KTuJOCqGfBCeDlvgGuhv0NPDGUkrft7d9CefkK4RxdIJOXutDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bs57bOHB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HKY+C0Uu;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C2B7606A68A
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:08:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C2B7606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bs57bOHB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HKY+C0Uu
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT3mYug3975607
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:08:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ojeLAi8idudkKnnJZA3f01Tcit4mOZ8APtpwi2kxYvM=; b=Bs57bOHB6tNIQoDn
	l840EowtAhGFRSZlDrbekI5ZDS/Kh8DCopiWvLivK0L2oawFlzjhT2VNCawtI/SP
	nc3AdilV7THrO81FDBa+/EpMG/PiMFda9UURyTvMwjW+lAT5IcqhifXmBeogv/A2
	KksuRJP6xApVUoR5tQIVpPOPcqmpSvBgVSWUcptsDvBweFK6CkQQD8Cq8d9Cs/JF
	e9vlaehYo/myifd8kUsoGmaxQCuTtIb2qXbccNnp1vanHfO20eSKKaD1NJSkv8/z
	1ERYoFt9uLBcZTGLEuZ3Y7W+GKsQQlFpL8XW9hIimya1231xFNMXWmqEximicSlz
	V1k/Yg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juuvs2240-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:07:59 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f53a47041bso51495095ad.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 23:07:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798528079; x=1799132879; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ojeLAi8idudkKnnJZA3f01Tcit4mOZ8APtpwi2kxYvM=;
        b=HKY+C0Uuc/2kcM9It7BcsgZcph+WlwjJ6oGmciMon8eEDZ2uaql8PpxDRa5vbUtnH+
         hz6zKY66gNk7Os4/S81WM/dIPN8aDpjvKZyBdmCHYhyk39PbHs9FYZ1tQ9JeEI563Wma
         JFwpfaAzJN+0YCYd1MJqnALreiBTAh3pN+iR28kvUMczzBw/LA/AzaRprGFxKaUTKSTj
         VTjwSGFkwXYB8Tq/fT6h8ItDNZq281g4ERnvjO3zyJrCFsmJYIjQ+LZvEHDVYmU53V7Q
         I8psTzifGjqGSVIZMP1KkD5Zz/dfS1Ivoa/l5855y4jWiev8qcotn0FcCeCr9VijKY3R
         DNRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798528079; x=1799132879;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ojeLAi8idudkKnnJZA3f01Tcit4mOZ8APtpwi2kxYvM=;
        b=12rbGfLJmy9WEr3FiRTrsyv/F6bjhxrkNhPBFskIc024x7nW2AwMvBy0H83SWBN0JS
         9blUfAkxAxiX4fmxDj52Bm6dOoTEsSmv0a3KlCE5/LypynNYa/PeiXp/KFwBmQE3jXVh
         q+inctr0GkjXP0ktqwZWNL5Xt8oB8H9Al4b/ipsYy4PhEKc+nMedVZrmo3piMOsd0cUw
         RQyg+aQAHPggxqsVR7ToMblNo+pYZmiHmpJ4KRnCFEf1lvqwfCv45fwduZiUDcwWjcii
         WVUXTZCUy1aKbEoyDBJS4L0XkDz4rkRCdgZ1/Lrr/ytyUoqcnRzVG0RksOd2/1kkavwp
         1COA==
X-Forwarded-Encrypted: i=1; AL+hErFyZGgp8xxWRRr89kenY0H3JlyY2WnwMBoCxZqoJPjIvrHiB2j5IR/POIX4VoWogBW6tSKUcQC9rEMXHbE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjRhwITeTe73o56ai07Y0emji+Mv149Ocpk0wm1AZaONjvqWNX
	CCMxHgcrS79iJkbkoTuzPM0uzfQnV5KKCs5Lv9ABR1xm9Rw29hw+xWJnBrazN/WTMhr1H+csXDw
	wQQ4zzmE6m4gju0jJpVAt6zF1Oz1Mh4R9JGbz0g/nRBWePDoqxLVfX6EGqDhCPPk/nqQ=
X-Gm-Gg: AZFdTZfMXQ5irQGGFexXA+qL5bdoU/0OXYkW6tOjGY+hxHegzdpooJYHGbc1nZhMT++
	Ot82qw54HCwODuSk3NOE02D62r82qPW89wr4FJzB0aE0FOA1q7itAivTVoff2uU9j7IuqOBzRtm
	PS9IknxC9InoyxqMbqPHaEpkCnUCatJA09+CCZxI8TbZuMDy2Ii/DAqz4CEfIJuxxoLVR8qSLeV
	KpqMPrmM8Rl1/1Xl03cXcvmXn48QxgrGDNhR1J323+OrMdI5EIfq77+yDD3OW9EYXk/sl5dJJ+F
	MyTlEQmhUGMAUIUBAFy8SSKK6dFr8Q7LbZLcsNJOoxuLNfsSkXz2gkRBSI45AinDlt2gXfZ7bE4
	WR6Me5mhd7Mm1e2Cwhmx5H4Hmx4yCQWwtLa08knEiKvFblWXYHV+EpE00xw6jxBMih/nERBKZGm
	LfvsmpD4FUfZ3rMsXx
X-Received: by 2002:a17:90b:4b8b:b0:3b0:9984:18c9 with SMTP id 98e67ed59e1d1-3bbbb0e7e96mr16971884a91.11.1798528079050;
        Mon, 28 Dec 2026 23:07:59 -0800 (PST)
X-Received: by 2002:a17:90b:4b8b:b0:3b0:9984:18c9 with SMTP id 98e67ed59e1d1-3bbbb0e7e96mr16971868a91.11.1798528078539;
        Mon, 28 Dec 2026 23:07:58 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9edd7ac03sm26890961a91.1.2026.12.28.23.07.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:07:58 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 12:37:20 +0530
Subject: [PATCH RFC v2 2/6] arm64: dts: qcom: kaanapali: Add TrustZone
 diagnostic log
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
Message-Id: <20261229-qcom_secure_log_rfc-v2-2-e04302779d2d@oss.qualcomm.com>
References: <20261229-qcom_secure_log_rfc-v2-0-e04302779d2d@oss.qualcomm.com>
In-Reply-To: <20261229-qcom_secure_log_rfc-v2-0-e04302779d2d@oss.qualcomm.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAyOCBTYWx0ZWRfX9XcIRHLeG8Rc
 giQKBVPBuXpC83QMyN0QYP3bUQCsgfG14qX/ASuZ4oRoHQupkDMgTRgjP4e04QpLstPaSVRYaal
 /A+wf0YTIjtw1kgqGDsrvSbweUmkOcU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAyOCBTYWx0ZWRfX/HLc8kqkH9yc
 xoNyVPvZsqM9XA33OVWakHW/ebLT28TcNSXx9xfZF0zANBumdlV+PdQu7Q4UvmIdxt+7PFplr9x
 +pom+6opPNRU9AlSjGsxN/Pp+RUd3Km4tnQX5Nl7tFYSbS6HtmmfuWU2Bx5tw2Pg2A2V96ypEeD
 vayaJccZBBm9m6SIcFlnEQvFe543Rwl9loBZR3y+rkzwtQhHekUMWXBhlmJUR7sJT95cjLHJdWU
 XtHqccd8xRkoFSIirt+MXIOhMluIPhe9rs2SJhPJV14IDJ+4jh2dA5G6hSwR1K8kIBWgWm+EIYE
 dqWUuHL8uvDxNeSpikBuvzaNRup6qBpklWPeZ8fihDJhKH+DtRjrR/wSBOEx4tDIxcrFZAm4Ame
 7o1CgmHr54fQyrEfT/uw3+df4FQ1lGV8rJRFMRIF4mwH4jW/TQ/ykYRhXtrwURo6MxOaYnpflu3
 H/8twG6qHZAXPXGvmvA==
X-Proofpoint-GUID: ojkUMhR82kYxeEtVUCIXPywiRd2qtCMo
X-Authority-Analysis: v=2.4 cv=fYM4WEQF c=1 sm=1 tr=0 ts=6b335c4f cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=LuJnE4Rh8a4KzJDJugEA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: ojkUMhR82kYxeEtVUCIXPywiRd2qtCMo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 impostorscore=0 malwarescore=0 phishscore=0
 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290028

Describe the IMEM location containing the TrustZone diagnostic buffer
address on Kaanapali-mtp.

The firmware-owned diagnostic buffer is 12 KiB and its address is
published at IMEM offset 0x720.

Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kaanapali.dtsi | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
index cf17ccd20d3a..7e7f337d67d9 100644
--- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
+++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
@@ -6800,7 +6800,7 @@ tpdm_ipa_out: endpoint {
 		};
 
 		sram@14680000 {
-			compatible = "qcom,kaanapali-imem", "mmio-sram";
+			compatible = "qcom,kaanapali-imem", "mmio-sram", "simple-mfd";
 			reg = <0x0 0x14680000 0x0 0x1000>;
 			ranges = <0x0 0x0 0x14680000 0x1000>;
 
@@ -6813,6 +6813,12 @@ minidump_config: minidump-sram@1c {
 				reg = <0x1c 0x4>;
 			};
 
+			tz-log@720 {
+				compatible = "qcom,tz-log";
+				reg = <0x720 0x8>;
+				qcom,tz-log-size = <0x3000>;
+			};
+
 			pil-sram@94c {
 				compatible = "qcom,pil-reloc-info";
 				reg = <0x94c 0xc8>;

-- 
2.34.1

