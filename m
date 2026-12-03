Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294200;
	b=2RUt7P4WL0YKx83MEpauHd1tNsodJjfrFPuLteECZByk08wtjvApmyo5+dYIqG8CcAiL
	 4nPI4mDWjkLJ5cBazWnfx+0bw1zmHxm6v7H4eGRLvScA8sf2YWiAuPY1Y+btgFxJuUyHd
	 /GyVCjHlkweLiIjcTu8RMcH6SYreaGCuIqNYFEy9Xd7Yz2U75T9UekPbipqaVq0Yg0lyr
	 tWmaLA0FKo/KEiITFtcOIZ5rJIFpZLIQt8p3hhCImLyM94xZzX6vfZzYHFcIMp8gxVZiH
	 YIqHVM1pNpqfJwHcAxQKWw8d/t9u0pCgGk1xiSuXWtC3iS6qjuk9iPMYdHp2d+6HkQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294200;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zDgV27fnK1GLm+iaP3KMyAQERPkwd25dNyMUgrpVQMk=;
	b=ofOZmPKOGt8AmXenAL8MqRVz5sjYl00vTT5rJ7yjHvb1lKs8T1KP6LE0jRM8BhKae8Tk
	 bNb6to7em7KgvImyDpIsG0BUf7VlYeZx5LRH9JhvuRatwBce1cFZV93irOw4bye82vfl6
	 SoZbAPRDYMkpOVYywAYKRSEGsicSM6KoPcjodkqfZ/tl0FPXsIZg9rYvTo2QPcJXI9KiP
	 cwBqAa3MRAU0yVDuDRV/hrYplZG3TIIglLXQel13Dhaa189j+f9CVaA258QyKBoyFg+s+
	 Y1PgX00aGRx65Hth0Lbh4cxakin2uS2WRJbH5pWrWDMB3U9fru+euRjBPr2BIxODtdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=prrFzaJo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iu4RMNAE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88751606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:36:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88751606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=prrFzaJo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iu4RMNAE
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AG18b346116
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 10:36:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=zDgV27fnK1GLm+iaP3KMyA
	QERPkwd25dNyMUgrpVQMk=; b=prrFzaJoqlBq28p9yW8ebRhsVD0d1iqcG8Uyxd
	ehCPpI5MYo1i/MxY6SwSVZOA3KcoYv8hEkycyu6mjpgnUCLl/PItaNbzrIc3O2hb
	+WDo6SaHpAaTiKWBoBCnW+LYe6hOnUYaFlTrDj96afhgvqQZVno53H2UEIA/33mG
	FeqiLr2dEf/wfy9TKfAesNDfUvtEFZeh0DqUGLB9punNsNrDniCgrpiYxKlMf+I/
	jY6SyYn43ZDuOm8ulwtDPIO3oE2eIk4qy0dUFGhcdHWYupvDJyzMLemBJIdpUiMn
	mbTLRYYDO6J/T/FLGiKeaUKRzYbMhoLTAhWiSEo+Yy8G/msw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb2sqh5hu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 10:36:39 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-89f84753b43so11337904b3a.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:36:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796294199; x=1796898999; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=zDgV27fnK1GLm+iaP3KMyAQERPkwd25dNyMUgrpVQMk=;
        b=iu4RMNAE8mGtZPnmOjFn8TogxRTHTOB2C2ygyFfAr+I7DCUZCheyC29c5Q0n/E5F6Y
         89MtSHr16+ZoO+VI1dvSq9z3EBwbuFt0DW0wS9YztGPebE0CohUGnbDMNDO2LEOnzava
         W0mQyB9Dvb2uHizyPIN818IQciAl3B07fddNAx07KG+vRlSSMZxFOe9cj522zyYeJm6L
         YAk/Lo5uo7jalGyqoimaE08RKFdnnitOaMFIewfq3LRZ98CQlKq+wBnjRdwR+izWjCHk
         27HY0yeP4MkmveCkd0ifmKwaMBhWJ/z1ysOGSxmrEkBgQFW1C46ZwZW1wT1A1np9yGeO
         2WIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294199; x=1796898999;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zDgV27fnK1GLm+iaP3KMyAQERPkwd25dNyMUgrpVQMk=;
        b=uicfn3I+yXU7aza/cAopkuKqA37DtDJilRjdmeW+iwAyxBFtJqx4/8mDCc6kGV+kix
         c3EYuDNQiH6SQL1l0HYJTRBlp+4RhS4iblWTmsCCmnFDlWCtKUB8Ld4A6+6/owBwobsr
         0DIugmwuPk0XDck9rmhk5buzAbIxCa99HPxFZG1ntG1wfp7mlTk0or5DuOaaAB7SQHdY
         sKhShhMRMKFPL0XuVgDGhF6TUS8J+sZ47ikud+Vbnt6YGp8AFgr2VAUVygPy4tCt7pw6
         2f0zSScGcM3SHTdh7Yj4vUzTtkqcsDH62LZ036FbI/QQi0cEhHm87LpQ2dEDPjQ7ilVN
         Dd2Q==
X-Forwarded-Encrypted: i=1; AL+hErHrfF8I/dkQAN7s1ebVBcW8iUv9bYIWlPnX1PSoIo4kA8DNujPjC2IlOogD+MHf9ivo85Li6BDz0lVXFTg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9hgPs62ZboODWrwqVsvVOTy2wtcbqGNAijN0IiO5O87uhzqvco
	Pb9HybKajUxClCqYRzpuHYulu7MbnRtRJ82y/3i/idOy037uISJigaagnHXv2ZdzF/JyIQhZYtH
	uZ1pUiUH7piQYnnFgREt/9fwaGUUnNlGYvfsReaK4995pdYneoNHVPDJHTSRZppy2EXk=
X-Gm-Gg: AZFdTZd60jLTcDFMnKfJhpgyvqjdEufn3+qR6Gkng3zPZg+8zQUs91E6KQTh8tir6UM
	CZ+kpQ734Nn+RyyzcY/X9EKm6c0aBsDr460pKbXE/4lv/0kJ5M+Mv2tDfy2KlohZ9EBJZSqQfuf
	GY92rBBfZs+iKPBlXpvgvxFokQniVBPq9bCFxV/pwrZ4HskrGVxcpmZ0Ir0gIZlzP29RgbqW3fG
	IchPU9X1r7m/HX54GGU5VVwpCod9sR3hwKn/G1JstrZ2zRTVMRQF8ND0tt5ZZrYIlmOTingEH+g
	visYTro9cY1QxlNpVukcE0XkSRbxi7nvYu4QD3EmLkUEOQsT/x9AFVE09wXuPFPY0XqP5l1ix0Y
	Lgx0SxKQ19BgRXJ3Eg99uo3Ti6oSEXWiJ/uJ0Yykm4kz/6sMF4MSuIRB1NTIzJdwqbb53mWatZO
	Io
X-Received: by 2002:a05:6a00:21c8:b0:89d:f19f:5dd1 with SMTP id d2e1a72fcca58-8c87c862aadmr41329031b3a.33.1796294198899;
        Thu, 03 Dec 2026 02:36:38 -0800 (PST)
X-Received: by 2002:a05:6a00:21c8:b0:89d:f19f:5dd1 with SMTP id d2e1a72fcca58-8c87c862aadmr41328990b3a.33.1796294198403;
        Thu, 03 Dec 2026 02:36:38 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872951febsm23361403b3a.14.2026.12.03.02.36.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:36:37 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Subject: [PATCH v4 00/10] Add Qualcomm Nord display and eDP PHY support
Date: Thu, 03 Dec 2026 16:06:10 +0530
Message-Id: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIABpGEWsC/3XO3WoCMRAF4FeRXBvJTHZX4lXfo/QiPxNNqRubr
 KFF9t1NVlAEvRk4cOabubBMKVBmu9WFJSohhzjW0K1XzB70uCceXM0MBQ5CAfAxJsddKtxN3Al
 lELzcalKsbpwS+fC3aJ9ft5zP5pvs1IjWOIQ8xfS/nCvQeq/lAlxwwt6KrbQezPARc978nvWPj
 cfjpg7WDhS8EyAAnwmshEZtlPaq7xy+IeSDABieCdm+kE4aLwhtp14Q8zxfAX/4vPVFAQAA
X-Change-ID: 20260911-nord-drv-dt-d09b21f37ae9
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796294189; l=4758;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=JHxLEeMzPYZwhRA+v30cMnW+hRQ2TVc7nv+BcqXs8G8=;
 b=JF6AGN5nvkWlI2FxYbye/QbY3q1yU5cXr3g3fWrWRMno7V0H7S1YFn+AVJmugitovPz5AwCoN
 2r/PR286I29APhi5GlRe5NsvkOSkp747FVXSghsZNl0NeSruWMNbbqm
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfXyOMFy3iwbMiL
 JkA883ICag+plQnH/ex1wZCGo8XgkPO/csGZZD8GmxnPrZzyCGJgEIWqOlfDwaQI2C1fi5AJVq+
 OytbYxULbbrIGrQMGl6aemiaywaKHsQ50M3xyug94ZUxyZ3YFH3mKj7tcD8V02d9ISnHv3HIj7F
 fzjKdMCitpbMvpAzTLps6DQIhvfb4WjzjVh8k9d4HICdZnbJzKfcb8r2DvzJBftPfKLgAIO6646
 zLaJv879cfK591N+oczs1m0yunqbAxwi/xIuIo/siN7s8RoHSJ1iWjgScOev/UkYRPo5+lsZF7j
 M985SM1SmJQ7lcHDHe9glHlvkwDL4/Q+i6asM9eBW52IScN0cHGSUR8h2PT0Q/bWJ1zUkH6RMsN
 aRzjzPrbkWnpGu5VllJyr8kibIblV+MWEdCmIT7+NRmfmuHGWUNa91i9EbnAfc1W5XwlQtQg8sZ
 4xWNbT3iREfi6it19YA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX7OgGSJwl9dGa
 sZwP3PfLXUOhhtlU7irpPn71ww/XOaO2aYxq3rJVvQf4vlQsHWvg65ZnsYELA31wwwU60zndEEr
 4w/1R6fUg7Lc+ngwlg4hAW3Xm2mBLWg=
X-Proofpoint-GUID: abJUpzMLZ1SJq5cof69KYaPhJaDl5gXB
X-Authority-Analysis: v=2.4 cv=B4IsQ+tM c=1 sm=1 tr=0 ts=6b114637 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8
 a=pGLkceISAAAA:8 a=tVI0ZWmoAAAA:8 a=QyXUC8HyAAAA:8 a=COk6AnOGAAAA:8
 a=JfrnYn6hAAAA:8 a=e5mUnYsNAAAA:8 a=VLagYuF82rudLD4T15cA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22 a=FO4_E8m0qiDe52t0p3_H:22 a=cvBusfyB2V15izCimMoJ:22
 a=-BPWgnxRz2uhmvdm1NTO:22 a=TjNXssC_j7lpFel5tvFf:22 a=1CNFftbPRP8L7MoqJWF3:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-ORIG-GUID: abJUpzMLZ1SJq5cof69KYaPhJaDl5gXB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030042

Nord is a Qualcomm SoC with a DP-only display subsystem
(MDSS 12.1 / DPU 1499A) and two independent DP controllers
backed by eDP PHY.  The PHY uses a different register layout,
PLL/SSC coefficients and TX signal parameters compared to
all existing SoCs supported by the qcom-edp driver.

This series enables the display pipeline on Nord by adding
DT bindings for the MDSS, DP controller and eDP PHY, DPU
catalog and driver entries for MDSS and DP, and full eDP
PHY support.

Tested on Nord Ride SX board with one DPU. Both MDSS and
DP controllers probe cleanly and panels render correctly.

---
Changes in v4:
- Add Nord DCC calibration. 
- Program AUX_CFG2 and TX band based on link rate.
- Drop the Nord specific header file and used QSERDES_V6_COM_* existing header.
- Drop the R-by from patch "phy: qcom: edp: Generalize power-on path for per-SoC overrides" as 
  the patch has been updated to add the voltage and dcc hooks.
- Link to v3: https://patch.msgid.link/20261116-nord-drv-dt-v3-0-e3d3bf0e2c49@oss.qualcomm.com

Changes in v3:
- Used the SA8775p desc table instead of adding new for Nord (Krzysztof)
- Add the bindings for Nord DPU (Krzysztof)
- Split the patch "Add support for DPU 12.1 on Nord" (Dmitry)
- Squash the edp patches into 3 patches. (Dmitry)
- Link to v2: https://patch.msgid.link/20261012-nord-drv-dt-v2-0-a2ab9af954d2@oss.qualcomm.com

Changes in v2:
- Reduced the PHY patches from 11 to 7. (Dmitry) 
- Removed redundent comments. (Dmitry)
- Addressed review feedback from v1. 
- Link to v1: https://patch.msgid.link/20260911-nord-drv-dt-v1-0-e25c073cf1b6@oss.qualcomm.com

Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>

To: Vinod Koul <vkoul@kernel.org>
To: Neil Armstrong <neil.armstrong@linaro.org>
To: Manivannan Sadhasivam <mani@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
To: Rob Clark <robin.clark@oss.qualcomm.com>
To: Dmitry Baryshkov <lumag@kernel.org>
To: Abhinav Kumar <abhinav.kumar@linux.dev>
To: Jessica Zhang <jesszhan0024@gmail.com>
To: Sean Paul <sean@poorly.run>
To: Marijn Suijten <marijn.suijten@somainline.org>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
To: Maxime Ripard <mripard@kernel.org>
To: Thomas Zimmermann <tzimmermann@suse.de>
To: David Airlie <airlied@gmail.com>
To: Simona Vetter <simona@ffwll.ch>
To: Kuogee Hsieh <quic_khsieh@quicinc.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-phy@lists.infradead.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org

---
Mahadevan P (6):
      dt-bindings: phy: qcom,edp-phy: Add DP PHY compatible for Nord
      dt-bindings: display: msm: dp-controller: Document Nord DisplayPort Controller
      dt-bindings: display/msm: Document Nord MDSS
      drm/msm/dpu: Add support for DPU 12.1 on Nord
      drm/msm: mdss: Add support for MDSS on Nord
      drm/msm/dp: Add support for DP controllers on Nord

Nabige Aala (2):
      dt-bindings: display/msm: qcom,sm8650-dpu: Add Qualcomm Nord Soc
      drm/msm/dpu: Add missing INTF_9/INTF_10 interrupts

Ritesh Kumar (2):
      phy: qcom: edp: Generalize power-on path for per-SoC overrides
      phy: qcom: edp: Add Nord DP PHY support

 .../bindings/display/msm/dp-controller.yaml        |   1 +
 .../bindings/display/msm/qcom,nord-mdss.yaml       | 403 +++++++++++++++
 .../bindings/display/msm/qcom,sm8650-dpu.yaml      |   1 +
 .../devicetree/bindings/phy/qcom,edp-phy.yaml      |   2 +
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_12_1_nord.h  | 544 +++++++++++++++++++++
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.c     |   1 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h     |   1 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c  |  20 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h  |   2 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h        |   2 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c            |   1 +
 drivers/gpu/drm/msm/dp/dp_display.c                |   2 +
 drivers/gpu/drm/msm/msm_mdss.c                     |   1 +
 drivers/phy/qualcomm/phy-qcom-edp.c                | 376 +++++++++++++-
 14 files changed, 1338 insertions(+), 19 deletions(-)
---
base-commit: 693de981a44b0e7e3b6a73f0b0bcbae9c8d068e6
change-id: 20260911-nord-drv-dt-d09b21f37ae9

Best regards,
--  
Nabige Aala <nabige.aala@oss.qualcomm.com>

