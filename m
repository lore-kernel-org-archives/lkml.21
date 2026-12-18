Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588671;
	b=1SWsOobmbmQpQzObeMrXzhjW78kkstPes9H0u+dnu+yyZFye86lZR7Qdfl1FZod2kkSr
	 M9vo9DZtbWJMzpirhbiCmeJs08sL9HdjwFE1rN/kcsOl1cwoNXWUaJtxbZ9TwR09yFTvQ
	 gUpl2PLyKRfy28eW6oeHA2CLGc0qycn7Ppanh50XkPKBr5iEl2R65wt/QipBrUTRw0dXl
	 BhDLRa7th8pZ5O1h8vCBVfvIQHEzKyK0+EeJkOnCA74vT2ITrdNEd4zRyAE9GT5zyueYd
	 oM9ke+MfKHLI0HNcSB+odgM1enDmxABvDpIin1pECPhA2Pw7AfGEM7Lv9ga9X8vjyYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588671;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PDcwE/HYMKbUZkmtbbj+Sfn/FQ/Vr9u9uJIwojvRN2w=;
	b=S0kuk/uDk3b2D8fgS55791SG3L4Nvsl/JWhyJiVG6IFN1Uf2QwshY4g7ir+4X97nr5FH
	 Rqu063EysiC1heW5O+3ySI2flARQbxeSPmJoVCbL2LRRRpdIxe/VzKDEle1agMJbs6K+Y
	 sNPrK2YKNROPxzap6018g9aEwedLM3PoQsUKrqvW/NPs9Cm/TJALEzyxuWkw8sMF2v919
	 i6Qj6D32k5Qj1Pc5LJrrpD+v/Ce1HA+aEQApsK47PH79KLnRgfi8ANjph0qtIEIBuke4O
	 Fs2636TtM149CvAtntldB+kWzDkpmvlurKDHJqlNnuYWvnrr5RBsc4mfocg59dRxixA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QeLNLfiY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="WmLf/OMy";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 459DF606A689
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:11:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 459DF606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QeLNLfiY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WmLf/OMy
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q81C2015411
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:11:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PDcwE/HYMKbUZkmtbbj+Sfn/FQ/Vr9u9uJIwojvRN2w=; b=QeLNLfiY8wwdDJuP
	8mKJUZQW3zEN/0J8ETAJqXT9uwKozm+IKU17EbLNoSDpdbSTTQQI+UYAL5zbzE5v
	+HOz51Hsd4eB0lkdB0N3n2bFTFug0k5N+jzDKEQR6EEQwLYf7M4l928q03c9xJwu
	3iEEbVLwagYPt90wVAx3Gqzeg5F7L9u5g+U2S50X+f1yrbPX0K8+yLpAgjYYWMad
	v7QEGgph8iDoxvmcfw9AC6ne8GD0vKe24ZwCLOprwmluw0+6B71a4OFniiWqITMH
	eraNHEAI2x1YrQpzgpdGyW+vcm/syu/MshvFm+RxoYlNLEE0OPydLIutt33rNc9T
	AsNfNA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7ab4m5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:11:09 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f5844cb60so104937785a.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:11:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588668; x=1798193468; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PDcwE/HYMKbUZkmtbbj+Sfn/FQ/Vr9u9uJIwojvRN2w=;
        b=WmLf/OMyR7Dmk+NYEv4pnRq7SjGz988F8akCDNOf1iuEgtg5foP+3fc3ZNvxmOxUbU
         xdAgYQIGY3FppnukxqawqYCVzD2brTdDMxSwMyXFnT/yMv7gufk7Xeb5XekB8EQjFrka
         m2sJin9UkmkwbHfDyj+ryYTFYq0ZcsdfK8mdD71Uf3hNJNCPxkkp7eR+R+H5ClSYZP6H
         jUaketMD4FSZvQ6KpCFdFxDIZeuB0Klpx+AMPF65cYvouEZo041OX0eof2fxsb5qugjn
         o8Or0i2LdehY7WcvU1uC2SborvIfajj/XkkCm8z2JsOmXwsRweE6YHa+UTe9RnghC/YV
         YbBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588668; x=1798193468;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PDcwE/HYMKbUZkmtbbj+Sfn/FQ/Vr9u9uJIwojvRN2w=;
        b=ikk7Q50tSTlmeOyAG9u8rx5zO51vLoW21kFsnSaDf2O80qq+fODD+bgXDBrTLDPyn0
         a+5BfRA6BtFgs6/zILbeQRzfJKwbtVrNrkkzgo3IzaB1eibbm49ltZ1aZAg0KwNTmoH2
         DJ+6u1vM/DcQ0HQf3yc5/WELByGnSSL2zpGfMDzhn8L5mxbM8BwEBcp4rOY6Y60/VzrS
         CJsVicS00T3XxkeaEREl11E9AbaQR/tGHaoYe1kqgNcDCTxpWYEl5m+nyf6ZINV1duek
         R2oOUEvzmVIAHC1U2jhPlPrQH2BTapO6Pq+amQADn+1SWrFO69bt0HppwwMR6wEyDlld
         XgJw==
X-Forwarded-Encrypted: i=1; AL+hErFW3ieR6okHOI1ge6OvR+/w8zzp5rvhnQwVhpWqtcSlbCodQIU00Fj5BXc3nvb5clGYhCVdLO4BeQW21aY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLpNbJXYhgbzYyZpmkUWtZPr/ipb4ASeieOzjSJgH5kRyK+J7C
	eD4sEvngszav7BeBQ3vHEPIv3gB1eqBjvyA3bYZmJ5pANI3f4/V4ouloFFQmYNmHUPeHCX3TKg8
	x6Ac2PhDp97yY7FR6C0b+7v8/gdmyLioCcnKLoI9v2+mtO4oGTU3whyVppG6zzoRlComEY+r+8w
	CpWrCP
X-Gm-Gg: AZFdTZeHphTot0RfqhgPOIM4khYQ0SxSXRnwWIe6UEgSbMsIHerPcKk6DQndNNdbfFR
	lspN7dmjE5rBnwVc9VBNO7e9ZdOsS0EtGjxKrKEMVtMwLcMYmZ0Rkl5uZknexcBZliIgUJX1Yf6
	+2/03lsZH6GRpvFe56c0P/TTGO9EFXX52VO76jLbQuOVKiqzHQ9MKIr2D/WzLNGxuHE+03Kk0Ym
	YqkX34cRve6LW3FPvYxPGBogS/pcdGgcSprgU4Ec2vz+EgajR7PK1TWVGdwPF6MwUBM+tB6PZ4H
	QJwWFnLrD5DPbqz6vM4X+JI59a16+idZgpDqhIvpYRBwl9VFTBRBX/ptXX9PrOAlDURtZpVkIww
	vLR4gHg9CkOmTEu+8Tglq2RrhuHVjYkTk7tYlBAdLf1p4ODFqHPPMbjSIzgtWSf8+HV6xGwpkkX
	ZERlqQNE2MHzogSmxl22GmYlgNyat2m8HMdBK10FjfK4cqYF4ADVLLq9u3zcFrXB8NM0XYvczDV
	oMZjvp82HRSoomJzrGMXuMXRK9XVramg8JWPIw=
X-Received: by 2002:a05:620a:a795:20b0:93e:6e6a:b686 with SMTP id af79cd13be357-94e6da3597amr939233385a.29.1797588668357;
        Fri, 18 Dec 2026 02:11:08 -0800 (PST)
X-Received: by 2002:a05:620a:a795:20b0:93e:6e6a:b686 with SMTP id af79cd13be357-94e6da3597amr939229885a.29.1797588667844;
        Fri, 18 Dec 2026 02:11:07 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8a17sm240636425e9.5.2026.12.18.02.11.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:11:07 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:11:04 +0100
Subject: [PATCH v10 1/9] i2c: qcom-cci: Hold a runtime PM reference while
 halting in remove()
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
Message-Id: <20261218-cci-imp-v10-1-a84394fc76ee@oss.qualcomm.com>
References: <20261218-cci-imp-v10-0-a84394fc76ee@oss.qualcomm.com>
In-Reply-To: <20261218-cci-imp-v10-0-a84394fc76ee@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Wolfram Sang <wsa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Todor Tomov <todor.too@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Guangshuo Li <lgs201920130244@gmail.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.2
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b2506bd cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=fiHgs4EJ_qdzu2AaPLEA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX+ELz3WY92Aqe
 2uJZPSmghbiUwAurqehCmWLUNnbdbMvZBZoTUCKi9XczHcrv7z9GikNgMUq2Ld0EV0eVUfrfKY3
 d0mI3mplS/X2g+hKa87DtY3vMoP3sBE=
X-Proofpoint-GUID: qbaMAPjMxtka8uE6K_hul6iHCeUCowF9
X-Proofpoint-ORIG-GUID: qbaMAPjMxtka8uE6K_hul6iHCeUCowF9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX45ugLmmnzloi
 Z/A7l6aWXbVFIfNpOBYn4NgAyT5fckD7CnRnj6aRM7Kj90WGT3SyhAybYNjKpxtYpwJx5JW4BPE
 4PfnEMwyEEJYfzyg2jjofq2/ccSv+v47O5ruqpVg/SV7pLZ8ljTgSYm3t6s6gqlLetVH/gzlD4u
 fBzXMhugn/e3RwI3SXaHQgrJKoKtICCKpS6BIO8L9f6cPXcoZIgcymRXKEZlxoqUqccAScK6kJB
 veh9ppcEZY7FGX/E2K96XVlb6/z2BVBL+NdTSqq7zGm0e4U7sjem7A1fhYDJErvVGsdVNm43Bbb
 vGYy157WsMQbPD14mzyXHisTIFuANK8AOQAjkUYfc/pNvFfRBmqTHPkNwHUzqC+qpzbZut4tVtq
 Z0kBGf/fpVstL1kQZrmuBe3xy8ntpApdSc/py9kyvGrMbj/7ebGfnJOFGrJJ/Dt0DdLxkCZTty/
 2wLkRFPjIV44abF054Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180040

__device_release_driver() drops the runtime PM reference it holds for the
device before calling into the driver's remove() callback, so by the time
cci_remove() runs the controller may already be runtime suspended with
the CCI clocks gated. cci_halt() then does an unclocked write to
CCI_HALT_REQ and waits for an acknowledge interrupt that cannot arrive.

An unclocked register access raises a NoC error, which hangs the platform
until the watchdog resets it. The one-second autosuspend delay usually
masks the window, so a plain unbind looks clean. But writing 0 to
power/autosuspend_delay_ms before unbinding hangs (tested on UnoQ).

Resume the device for the teardown and drop the reference once it is
done, skipping the halt altogether if the device cannot be resumed.

Fixes: e517526195de ("i2c: Add Qualcomm CCI I2C driver")
Cc: stable@vger.kernel.org
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 476526b099c3504243fb5c9ee2031a68b8acc02c..9f6d5c3a28e59df6d206d599a71b9c60f678c2a6 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -814,14 +814,20 @@ static int cci_probe(struct platform_device *pdev)
 static void cci_remove(struct platform_device *pdev)
 {
 	struct cci *cci = platform_get_drvdata(pdev);
-	int i;
+	int i, ret;
+
+	/* Ensure the device is clocked before issuing the halt requests */
+	ret = pm_runtime_get_sync(cci->dev);
 
 	for (i = 0; i < cci->data->num_masters; i++) {
 		if (cci->master[i].cci) {
 			i2c_del_adapter(&cci->master[i].adap);
-			cci_halt(cci, i);
+			if (ret >= 0)
+				cci_halt(cci, i);
 		}
 	}
+
+	pm_runtime_put_sync(cci->dev);
 }
 
 static const struct cci_data cci_v1_data = {

-- 
2.34.1

