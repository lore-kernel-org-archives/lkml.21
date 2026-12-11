Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011101;
	b=bNCzvwZsZPd/BcjG/5ynq+AcGkGfQd3WNyPJowT/DWwBXeNkcEAygS8lKN5gNo8A80gq
	 E2v/EykA8WqAayo/Gf7CVjIX8yar5e7g33soFfiff0tgPGf8Kw0gVrJZ2N7QyUA8ACf39
	 Do0nRtyrlmo/l5G2BeD2cYWCwy9BmHckVbSOIa+SVX5AoV5CXRJ/T/3WSoekvwihAOjVV
	 AO8nE6L+gR4tDBCX6U112q5alFZb44UpL5mvM8M1vEtUvwQZYlBGs9MtG0eGGDYjLD6Js
	 WXKOKYRkGIJqfWKZEv1Nkvis0I8Hvo3EgTfa7vn1jO2OvZ+a6on9VmqCW0Y6ls5pvZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011101;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WtoG6LTkEZuNK8uIIla48+1D9RlekrfzgvxeEjxsLJI=;
	b=vu5nFLOFXebR0fUnm+OiZ+66ltYkd/N1ZnuZayWD7mRtDeecgp6t98AkIHIkptRe47mz
	 f6hi05hySXpOwmE9LPIJ3KDWU/AdWRynnbD80V7JurEYwHrTkE/maLx7XWbRmSPhIjswQ
	 HcdUCxooaaJllDhfEEEVQEPuiBuxBoIV+iOeVit+9Pliu6a8ew0CTNcgQB98WtE5XsWB4
	 00OxjmFne9WdMcMZKudCwcy8GdGGDToRpeeO2WQ918uSHyGsnFE0AFH9ElbCIa+lHmMkI
	 VPcPMqRP59DCXZAw9g20Dh09gOl4qr6q+2KzliAgjUwNYeZJ64pVmyOm1hwwPp+rW+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZOa7ZRl9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MdrmkeBq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72D1E606A336
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:45:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72D1E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZOa7ZRl9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MdrmkeBq
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBGuK7g2553283
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:45:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WtoG6LTkEZuNK8uIIla48+1D9RlekrfzgvxeEjxsLJI=; b=ZOa7ZRl93TaDB4a9
	C8wnSnWyoCZftBAaFp7HkajRvN81RRCGyNmDAv68hQcRGmITurVRrAgMnNJo1FXT
	3GTdmXoPixqVblmF1hzdYn25zoWOM6lAIyjWLxeYD8+Z78fkMX29eHUqQjVudT+W
	Pt5cZyS6lodB1kNJnDH5hwi97/TxcNvkRgofERvGOqFiamsn6EIAW2e9GcBONbT4
	ps9RR+cHFLd6hRm3XpLfcz0N6aVK+JmgeAIPDOmDbVlliXQZVA2hp+9FoImgpuAS
	fg7ZMdxJ42Ljb+6SKBcRMI5FyA9fO7tWOEzfj0xQjJK+N5+i7jxgh2OCfpvJtiq9
	63pl5A==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf2j7j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:45:00 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e052d513b9so903389b3a.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:45:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797011100; x=1797615900; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WtoG6LTkEZuNK8uIIla48+1D9RlekrfzgvxeEjxsLJI=;
        b=MdrmkeBq7bHd8w8bKY/VVylxN0XvRv3usRAbblkl27kdo3TQGrb4qDQc2MVxFJwtzZ
         iMY5OOCNH9VPqQTlLh72qDkcaBd1hLI/G1cT48FMCbbIIWGrn2kObXTCLOdN2pubZhG6
         OnxfAE4blYYy9heLP4U9XPmEMlA8lFBDd6yVdv4Fv+kXBbCYg4B9oe9i9qkw4HCDOftK
         rvmaz0bPxmt9Er07HC19W//zZheSj7so7P/fLW0jAYhP3NfY7YsjYy1eGqxOU32L06lx
         jgvwmBRcXBR+1zLTMR6yPwKuAwSyoZMULwAS4boN7riU6n7BYPv5N5R1pH1qLosEtaEJ
         2tWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011100; x=1797615900;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WtoG6LTkEZuNK8uIIla48+1D9RlekrfzgvxeEjxsLJI=;
        b=Lzp0P1zKS7kVnD646UpLpP5zua3GTfBWZ5XwJ4EN+1EW1btH5V+LZ2Kg4KckEWsELB
         fz001N0UsxcSfAWxG8T7DEntQbbC+zlApOhgSuknRVjeRYae2zvpuJpxud+JfSbUrcaz
         MID2NI8NuoHVd/EtCtM2QqAN8ZeX//IJlJYEfxmF9EexMAA85yJ/E8Bh4grm75q7Rdik
         PAZiS3rX5/F/xYGa27cUAawSfGwURL3x7n2Hdau98Zuy6xpevRqKYfsxFkqwTVHeKH6c
         JT0SoHQgTDPhMluDi6dJS+9JMjZMnQXgJ/3FWbmR5FATh0a3E3nMRfbhY9RfwcICL8/L
         ytuA==
X-Forwarded-Encrypted: i=1; AL+hErHDFPbXX2SriEoyd34uojrOGhXf7e34bb/JQHf6tHHHt6qnQBmSHqmKnt5WKBHj09AWDp6Td59WwtdlARE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRZpbm2aZ7T/CgPMQJpnYnbp3FmX0G/RUJeKQ1eGjFo4LIehEK
	dafhL+2t6KzKhcMMgIjtf1+VVu5b+m+0fg2P6YuCuz4IxHG+3OXLtafmeiVl84+/dODlB+l4tYg
	wBXmYwOj9AK82l5lt2ac/XwaXq3ykAeCX8xq77MRIjPjckRVSRrl1OYNN/382SIv6z+k=
X-Gm-Gg: AZFdTZf2dnwTFQyJ/nCxu51RoRxK1TseTMbwffSBj8TNxE4AZjaud7Ads+9vgoQ0y4n
	YT5QIeFIqFAFw7qUx9SfnYDawTscdYXPWnna1Kh//zz0nln1VaOeOY3duG5r9I/zKGWREFsmj9N
	qo3bTsXiVf3igrj1ARRmYHWQ9xy/GV6jlxCk84NVglOefifyTLTF+ujyAXG7A6Tn3C7mWvJndvs
	C+7neUHtXE4DmW/ntEdCkP8nlb/XiDS9IIMrBQkcDU5q8cVUk/Ls6wOREis5aDwHaE1nOeXzKAF
	YYb35K352za2GqHttGm1zmJmFPoFn0JRgXlQiTHA5tEw3yOFIR+YFRLQNcx//Suu6yKozqnQ9h6
	xzfatrfsYaUi1jnWaA4EBEiUObwSu37TZG3HP+dnqD0IRiLcWvyl+0lsDFY6EPumHg7s9ZKD8SS
	OSFqp7qjM=
X-Received: by 2002:a05:6a00:1882:b0:8e0:d480:7fe with SMTP id d2e1a72fcca58-8e7c876b04cmr3571889b3a.55.1797011099697;
        Fri, 11 Dec 2026 09:44:59 -0800 (PST)
X-Received: by 2002:a05:6a00:1882:b0:8e0:d480:7fe with SMTP id d2e1a72fcca58-8e7c876b04cmr3571872b3a.55.1797011099111;
        Fri, 11 Dec 2026 09:44:59 -0800 (PST)
Received: from hu-ptalari-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f25506c7sm2236549b3a.42.2026.12.11.09.44.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:44:58 -0800 (PST)
From: Praveen Talari <praveen.talari@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 23:14:31 +0530
Subject: [PATCH v4 3/8] soc: qcom: geni-se: Remove OPP rate reset from
 resource deactivation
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
Message-Id: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-3-7b44d4c13aec@oss.qualcomm.com>
References: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-0-7b44d4c13aec@oss.qualcomm.com>
In-Reply-To: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-0-7b44d4c13aec@oss.qualcomm.com>
To: konrad.dybcio@oss.qualcomm.com, Sudeep Holla <sudeep.holla@kernel.org>,
        Cristian Marussi <cristian.marussi@arm.com>,
        Ulf Hansson <ulfh@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>, Mark Brown <broonie@kernel.org>,
        Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Andi Shyti <andi.shyti@kernel.org>
Cc: mukesh.savaliya@oss.qualcomm.com, chandana.chiluveru@oss.qualcomm.com,
        arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-serial@vger.kernel.org,
        linux-spi@vger.kernel.org, linux-i2c@vger.kernel.org,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797011074; l=1581;
 i=praveen.talari@oss.qualcomm.com; s=20251114; h=from:subject:message-id;
 bh=FGIyERAqsbbRP7iGbIsgkZqrTT9D47Wyo/EcgKvWYMU=;
 b=BELVS9V5ux8x79goFZi6vpTWkvl9EZApXcj23pUY66QGMpB0MgarAek3jrQpiDCPOExlO4u68
 vXnMHLprKgpDIZ919YAf6SBhKcHz65efD0WCPEbRurtzj01bd63YWSA
X-Developer-Key: i=praveen.talari@oss.qualcomm.com; a=ed25519;
 pk=NGK/88fjyHXgfhIKwag7+uIytOmyOypvZ/hDFaYPEss=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX3ajiMKqLHEM1
 aVrja44sHLiug8iHtGRE5znTRe/e6y775eXCThLox0VlCUZq8ds7GZG5q1y0D2zKOPAimjFunxi
 GOjshktApDOFngmCapJ+dn7B3FuU8os=
X-Proofpoint-ORIG-GUID: Kb8DM6I7UaVi4tFs4OfypjzJoOF_4c9a
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX1OP1DkNFfR0e
 9bUznazb3QkJS7AnAmXfNhbJkAnrZyWCSeZqCY+ezBysKUy518pwPLAZieO9oCdTOTGi3RlIxx2
 JL6lnxm+fyyMTkRKEONL1v4pX+PXrTbUkbCGJcd4EzKl6PbMUcgg+0hfyCUFyYrsYNVgRNXhIoZ
 V5LfcBMnzrNnnbVgjJGEAjTvRSkzH9SwHupbesBpDXU+Y6464urbJeVbk0OTDmmptP/JbgR5SvU
 Di6T2dwXFQNZL1hMPPYyiuJ9Wzg4ZPCNWz8fEsYW8rPzVX8Vtr4OJXc8RGgX0tJn06byvvQ7Ftm
 McamGrW4akn2dmG4ZpxZi2uc7xUcCy1kWiwoCeOKmOqO0fTtKRWn+vQYh6jh/mou6m1dQF86SL+
 T62L5seBxng3TFEFN8C8hKzGSAs6gfvsuHOAjGzdH0TbpwFUSlpg5Ss66FIti5NW3JCBqIsl3uW
 9bucSHBejKBugGhPjVQ==
X-Proofpoint-GUID: Kb8DM6I7UaVi4tFs4OfypjzJoOF_4c9a
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1c369c cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=dehDsB7WAhqrwfXEkZwA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110070

Remove the dev_pm_opp_set_rate(se->dev, 0) call from
geni_se_resources_deactivate().

OPP resource management should be controlled by the consumer driver.
Additionally, clocks are already disabled by geni_se_clks_off(), making
the OPP rate reset unnecessary during resource deactivation.

Reviewed-by: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
Signed-off-by: Praveen Talari <praveen.talari@oss.qualcomm.com>
---
 drivers/soc/qcom/qcom-geni-se.c | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/drivers/soc/qcom/qcom-geni-se.c b/drivers/soc/qcom/qcom-geni-se.c
index b9f6183b68fc..31b525ea8f7b 100644
--- a/drivers/soc/qcom/qcom-geni-se.c
+++ b/drivers/soc/qcom/qcom-geni-se.c
@@ -1056,8 +1056,8 @@ EXPORT_SYMBOL_GPL(geni_icc_disable);
  * geni_se_resources_deactivate() - Deactivate GENI SE device resources
  * @se: Pointer to the geni_se structure
  *
- * Deactivates device resources for power saving: OPP rate to 0, pin control
- * to sleep state, turns off clocks, and disables interconnect. Skips ACPI devices.
+ * Deactivates device resources for power saving: pin control to sleep
+ * state, turns off clocks, and disables interconnect. Skips ACPI devices.
  *
  * Return: 0 on success, negative error code on failure
  */
@@ -1068,9 +1068,6 @@ int geni_se_resources_deactivate(struct geni_se *se)
 	if (has_acpi_companion(se->dev))
 		return 0;
 
-	if (se->has_opp)
-		dev_pm_opp_set_rate(se->dev, 0);
-
 	ret = pinctrl_pm_select_sleep_state(se->dev);
 	if (ret)
 		return ret;

-- 
2.34.1

