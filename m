Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502157;
	b=ZZZveqm4u9wz+NMEMTA7IJuve22SQtysZvvvRWEDWLDQT6xh9Drcpb16hej9hFINIhwq
	 XvoiThYU3B53FLJyv6eoDDXbiAvadCfRQcVdQAKAQiYn6pvJUoYx6yKMz775zD4+Mxyui
	 wVAG1ARASPPzMflAEdiUtfxcLyuzDYOJdaGrFkCx+sNkxNzamnShgbUcNtFuKW6l3u2aM
	 GcX8ODWR7bH6BPxGBCGZG0QPfMS84SZ+dQcofVs3sFEYI6zPI3Pby9ofMVYTRN6UNUoUT
	 MZroHDhDsorqsybWBzdRHJB8AmA2oxkWJgOT8Qy07BDbw2n9bTuKKNN6EPyuWI6x28Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502157;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sNta/UD3fzIBBw+ZuUY3mLCN/E8IODqbhbK8bqnXFNg=;
	b=1Or4CnkyrfgwBH+6xQYvIWqVyKxJxEAuxF7FgMhJAkv4M4WfJpoOzUQsWGIynpyPIvsa
	 60UeKL8x78BzksqH+c4iasxGmrq/wVy/BsldA4JEkxXrHbwSw0P6/U9gl0MDTKneu++ZY
	 vDdgn87uhs3dhxIcgThWTad2X5K2WNe/ztoU/bk6tAOCPCnzPpiW8eStz0hiEd/y054Gy
	 B1xQlp8lUe1/o0YsmdVvJPQEDWsXqaxY8j3pfJt7ZT7prRdCCTW/AKE2mj46kiEJEr+56
	 6hPfom+9BTjlOKdtB/zQL7ycKS7c7XP9Ha9rJtWwbrVPPA90MXLKKB82wldQw5Ctocw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TaTZJPKH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VvuOEM83;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06F24606A693
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:09:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06F24606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TaTZJPKH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VvuOEM83
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7bnRU2773939
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:09:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sNta/UD3fzIBBw+ZuUY3mLCN/E8IODqbhbK8bqnXFNg=; b=TaTZJPKHYViFAcWA
	fx8V0bfvriwcr2bNk2KD3HzyfCQLPy1en0bswD+2nMBQoKeoocFGjC0p6DcIkA7l
	+f0//qxQqNl6v2ZP+xGD0U0IULL+YYA0T1TIEl2gXy+VUvz7myYwmlmF3rm7dNhg
	Wf4Sqny48l2iLI4h3PDSer//YI1By9U5MQeNvqLBN3QQR8aO65ZOmXYeH6CuOEFA
	0RGWIwfJ2LxEQc4d6N479OrPo4OFjh4S9PCtDEZ3TQlJLLoDay4/V9OZV336IDwH
	caWZoab/prUsVrHoSF1EWC7VZv1CrmBEWOAHT14T4ck4Gs8KNvASDV3VBfe6D8Bb
	1DhtUA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0ygpdf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:09:16 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-934963b2bc0so123583485a.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:09:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797502155; x=1798106955; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sNta/UD3fzIBBw+ZuUY3mLCN/E8IODqbhbK8bqnXFNg=;
        b=VvuOEM83wd1vMxj2Eyv99S7nNaDA257Eb8yZhwhGhXQwIB33dxqJEjGXs+xTtci0Ct
         /RzxXtZONAn6/7pPFULzx64JLTBu+He26YiieFwAzT19q5fsqxcPQ43eccmYh+bcTovt
         hD8d5PcDg3BcX8W7aii8keIkTDYC7UsTeT2l4AVAwYn9OnWxrLP1+ZY/z6b5gIzlpVF8
         tI8gdW9RTqpe0JXKBxAAdclnsA4jSDKd32k28ACAxK+WRA9So5C1Xx1PZFObKdW9bmaW
         TpVh3kXbbb/LekkdaS2hBxXsemwnMYEHJ8fg/a/XZUYOohZcjl34O0Twp9j4m/QJ9NW9
         d3lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502155; x=1798106955;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sNta/UD3fzIBBw+ZuUY3mLCN/E8IODqbhbK8bqnXFNg=;
        b=yxJKxDXmWpYB//qBL7u8rfYWTwTy658uZXSuAc85H5ISFDish7FJioV3C1ToeVhXW1
         vBzz7L+Zu2UBVxnO9pTJC+pPngJdagRNiDKEAbI53JN3MwRL/GCoqsb0VaaleCY2rPxe
         iX6RAAWei0liHIDgMzaQbxBEKaF2x7kNPWHO9hrqZbWxJAvHIuq0dAbE9qz8ydE6KZu6
         867kEW6/cRCmjX/qOXGCcZ7hKaDiNz625CJxfOp81Mjlkty/jQEPVQKL6lgI1Pf6CsmK
         tZUYb0eLdKJIB10fn06UnV3iGiNupMWaV8FWKLVaERQCzb9hlhIoL1r+wUsCKnx8tu2n
         hdaA==
X-Forwarded-Encrypted: i=1; AL+hErHkzeeb5q7HXuxcgGsNv4f/5X51cgz70wu9pZG67yxlgy+ANJAxla4m8EH5pivlpkpOyWIG0AVfIYvxNAo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4WKIQE4n3jC92leEdJK3gDGPeVzUYhg2yb5x4hPPXDnECbnLH
	iMFGlaXjA2He6OnVOxv/4vpYNnvSv3R/WpTC3S1ODt/SH3ayJxqxWAGJjiIPDBFObCUHBK/fvcN
	22NIb5U0vYtxxjGVt32aKlPn2IU9Q1d/nzKQPt/tDaEXZNTXjFwcuLATkq+/g5gDQgwI=
X-Gm-Gg: AZFdTZfrQ9zsnpiGbZPXP47SH+yBHs8/lC2o0BKKVDaBWanS/2FbOMitr2QbuaWeJaU
	VJnZy/v710zfj81oqvR6LGuJUOmlGgLTForEtuJsWlF8GIp0c9vBLLZ+VHPAv/gOE2r+1eAjt6F
	lStH51cBguJC9iXsUUQwdEH6mBlR8L6XYtXYUil6E+gKykFpgCEKCDENOtv2wTmHyajMFPYS393
	iW24OlVw7TYvut15k8vDx9FsslfB+atBAWP4jHk1HX7gNWyB4MSqBYtHmldVfrvRAqGfI1rNW4b
	f7IuujD9w4ke61d5E7I/a/l/vUUISnBSiZdRaVtM+QGWCw0z5YwCuRxpTIrkGX+NuHwMVgywhLa
	0ltipuFCyiqdOL2G2F6XJt7MpayrBoRFypXkXh0AXmcYDhNlp6cDm/ay5q+1wzvggy3R6XiDASa
	1/kW7VUHYWVv4/PePLR5qZllfgukLaNIqRtOgP2Ov6h792rP1iIhYkXKZZ2tsnSGXxgnR1BIot
X-Received: by 2002:a05:620a:a90c:b0:94a:8f4c:7d97 with SMTP id af79cd13be357-94f12e8bb3emr137937285a.51.1797502155292;
        Thu, 17 Dec 2026 02:09:15 -0800 (PST)
X-Received: by 2002:a05:620a:a90c:b0:94a:8f4c:7d97 with SMTP id af79cd13be357-94f12e8bb3emr137933985a.51.1797502154785;
        Thu, 17 Dec 2026 02:09:14 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de3a15e7sm11926671fa.14.2026.12.17.02.09.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:09:13 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:08:58 +0200
Subject: [PATCH v3 2/7] regulator: qcom-lcdb: limit short-circuit restarts
 to ten per second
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
Message-Id: <20261217-sm8150-display-card-v3-2-19c16f1f2afe@oss.qualcomm.com>
References: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
In-Reply-To: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        Kiran Gunda <quic_kgunda@quicinc.com>,
        Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1683;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=QR0FVzKQMV0dTQMrfHh7slnqUNg1yE9mZKY3y2Y24fI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI7TB0iXo8dU4RzHq0z4yryOPTEJoZANAFM9lr
 ai910wEbl6JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayO0wQAKCRCLPIo+Aiko
 1WDHB/9lEJ8qlYKbQzUtORc1aWSyDaFa9+aJpSXHdiK3sEsFdYZospfn8Bbz8+m4J8SmNPzNBYz
 3XkJLekm0njEdoak9rpNXbSco94DN9vXNTvQTBOtJY5LDeFx8ZRqTiOPyi2yCYFA+nzYKqhGGFn
 6ga9TxDYlEn2TRsMyg/TYIQcr9tAWyo8ljvphUa0OzJ3Dxizn/2mmoVIwKTxUbytaSBRQ5YQLbL
 bJR+4a1JdVtCX0XKi2Cn5UcDxUkT4r17EaslpwAnx5a3fGJJGs2t3KxchR0/ASU/e8OzjGrEBNn
 ukG6dsZhk7Q6D9BROln/MmDS6enJJs/R3G5lFWIL0PyEbH51
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b23b4cc cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=SDY1R_MP-aHvWO7LYdAA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfXzbRB0j5a718A
 q3LJ1D6otpyG6vP/DDHb8eBZSoVYohlzLyrrgzF+JeuZLNYu+Vl4hVtjTHDqwFcpyOR0phEBd21
 NM/NRD1uVCEGEFPhzu3qoHzZK+1m+b0=
X-Proofpoint-ORIG-GUID: urtfYaqX03ZBDg_QYZg5x1BmIIg7tRVB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfXwc5KwJ1gX2HQ
 nntjvlRl5QzcGx4+1a1+5ulQLtnxckELUoJTivk33XT4bEk1GLg5NkulwitWkYzysPx/MeUpU1U
 vH2nA9JdObl9GnFnq7YsuJneR+ApWoCte4Ryn2fEHUBJcWeB1haacW1htDi/WwennuO6bsgVoTp
 j+JyI9hHjbPCHD++VuVnt4JZF0qSaoXd1wCZ3F/8U6zL6a5p4lCn14ZQaMk6evjC7EVEgIDE8qa
 qPs5McqINPC8/sfth9QHtrHzwanRUuca9LAORfzRCFlNEo+SMYE9RRwgU8rXLSFTgE/p2Klsv7L
 bex0GnJB6piKcfTCnlkZC1VwcJQ7kOL09C9tRgzko29pDb23P+Tf31TrrTu1WXUs+AGBP4TeiZv
 tuej8ECcMQM9YrGksptdsExAWW/DQqWKirqrp4bSlxu2rE8g67nJzaLw/8j9m/cUA4sNMqzFjDU
 Amn8X2SIHkvuKEm7AdA==
X-Proofpoint-GUID: urtfYaqX03ZBDg_QYZg5x1BmIIg7tRVB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170040

The short-circuit handler is meant to restart the module up to ten
times within a second and keep the outputs off after that. However the
window start is moved to the time of every fault, so the handler only
looks at the gap since the previous fault: occasional faults coming
less than a second apart, e.g. one every 0.8s, never reset the counter
and eventually turn the outputs off for good. On top of that the limit
is checked with a '>' before the counter is incremented, allowing
eleven restarts.

Start the window at the first fault only and stop at ten restarts.

Fixes: be8c26474857 ("regulator: add Qualcomm LCDB driver")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/regulator/qcom-lcdb-regulator.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/regulator/qcom-lcdb-regulator.c b/drivers/regulator/qcom-lcdb-regulator.c
index bb2d4ee23ad5..f7731f4e7ba5 100644
--- a/drivers/regulator/qcom-lcdb-regulator.c
+++ b/drivers/regulator/qcom-lcdb-regulator.c
@@ -356,14 +356,14 @@ static bool qcom_lcdb_handle_sc(struct qcom_lcdb *lcdb)
 
 	if (ktime_us_delta(ktime_get(), lcdb->sc_time) > LCDB_SC_RESET_CNT_DLY_US) {
 		lcdb->sc_count = 0;
-	} else if (lcdb->sc_count > LCDB_SC_CNT_MAX) {
+		lcdb->sc_time = ktime_get();
+	} else if (lcdb->sc_count >= LCDB_SC_CNT_MAX) {
 		dev_err(lcdb->dev, "persistent short circuit, keeping the outputs off\n");
 		lcdb->sc_disabled = true;
 		return true;
 	}
 
 	lcdb->sc_count++;
-	lcdb->sc_time = ktime_get();
 
 	if (qcom_lcdb_module_enable(lcdb)) {
 		dev_err(lcdb->dev, "failed to recover from a short circuit\n");

-- 
2.47.3

