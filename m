Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813792;
	b=N0UDjTQWkQHAISBr7D/7UG1w1pmQeLTeAqQb0W971rGCmmpOHR/xmckGsDC9O8ObFiih
	 O1/y0JxUmlCvim6RN2WMNc/nAybdchHgIwPr7/pB6Z3OO+OzuSdwvCJMnaJ2Sp9ZDfE+r
	 W8Wp5UOQWnJwaBexXF5xhe57jcOLIRW8DcwlId4GK6dOzoybw0zuZ6h7WoYKXlu2cXKSd
	 4VyZAoKGr+V8bCGhC8S/1dG5pdD3YXCamArWoQ+GdYusN0w6gQUD+zH4iANF85426Ph49
	 Dc0RF+P/nPqj+hrxCn3ThcDnYlsP9S9fQ7rFhB1eUzW8ZVp2d7zwJUKwWnyvo+wzcsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813792;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yTucB7a/88IiRzAmJliJARheoUcm7MWkRLbJ/cGpOwc=;
	b=ulI7MkFjO54e64E6AO5gqm8kPUmT2b1K6O7n796L52Vy3dv6nM+Ro6PSB2ytmq8tZqCn
	 MSshnMHSwrMvxFSiYyWz0bSrg85xK+W/eomxE1bew6Cjjxud0LQAoeEKj8Resl7LqoP00
	 h+1LCHHx/Hi89bQ1b/yHv+uKdTP9VyxjCS0+EXeJhrLGKLS4ZTREsPEQJtFEYZXvax9V0
	 UGQUxSZ1mIRY/X2A56dAQHBrobo7mv+4hUYFbubVpYRrMezZU4QmXXxvmmXpx6kSHERoG
	 tr05QdFlKzNst6jOm5qvqa1n6Vwbn30cNyPVOJnagnM+acJlJis8s3+NZ3M0uIWStSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B8wU3OBv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="TXyMBMs/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82C0A606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 10:56:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82C0A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B8wU3OBv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TXyMBMs/
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AT54T010068
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 10:56:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=yTucB7a/88IiRzAmJliJAR
	heoUcm7MWkRLbJ/cGpOwc=; b=B8wU3OBv+X3iRw9myy689E83zK6/RnQJnJNse4
	RMlvlcUPz0FHv+W7UjmYm911KnXkei6iYCCyV04VntIWJWuY054yprTzgLjQ4sEO
	Glpgp79nKUiw4Xo+uOLsSX4eYvyTU8cXtKYnHQaCOopYxKCW0UDsbFYIzOra8WJf
	GKIEDSGD8DYNZWIu7x4K9w9vpl1gSU6hz9/dKi7WtJDftj0Oolne+xYeZY4ScVsr
	3Z2VecnxFU7lRkBCwUf0eI1myvKHwK27js14AMHZZfCRwCsES2e+j3Y+ASG00J0k
	9fYkBHFP//WPSOJttRbk9W7IvOdWZWivoRb3QWktbsodPq6g==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf591835f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 10:56:30 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7db1419baffso627855137.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 02:56:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796813789; x=1797418589; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yTucB7a/88IiRzAmJliJARheoUcm7MWkRLbJ/cGpOwc=;
        b=TXyMBMs/FYkb7pk7wdlYfLW/1jBy0JCYlIZajOD4X4Vgml3qp2j0alqK2ZjNHhnkth
         0BDC1Pvl+JOQTsZeLGvbWL9JL6FgXOhMP0kWkj/nhi5XCM9B2G6EbQcNPcAssLANk9zv
         u8tXo0btXHqZ+0lRffH53I/7oHjmqErQgXRYMHWa5DaL2Qy8bMIFQpf1xUbgunz2mJLT
         46cA+fIQo4kTmaYCDQuilw7nz5jlAbSrMQyIUfrxvDOw3YDWqthS9GaOfZGoFXsujsSy
         Y3XH9GXlfN8QB+pnwzFc5xLEfVj8vGN+3OY+cMweszhMEhH+j3eYVH6z9U33oMPZohK+
         P86w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796813789; x=1797418589;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=yTucB7a/88IiRzAmJliJARheoUcm7MWkRLbJ/cGpOwc=;
        b=cuWttAoWSTfDBwGU0Lm8qxj9pJ9497yMZ3XXH3aFbhEoceDPs8khm/jjPIfRXJts4X
         TLPM223xvAj0PBxnfC0M2rZc5TDJUI2ftsi/+7Ztse0AFKOoz33aMKXfDREVRKYvT5OK
         Y8uKb3H8QX1BMo7BT0d4sYNTWZ1skvy+dZGtl1/FxLCxyNIfqu7P3aKHsoFjOtIVQl23
         s4F4Ud/TCZGZia8IEzwwMUkq5ohHloSj+99Y/gpMmWI6y/kVvz6KYWYkYGaJFeAHs/5d
         qxIbf/8Go+yvZ5qys+IWOSANEhCVycn2cylqGCKVbqHXSL75S20fyMd9ENyOgEW0pG6h
         Ki7Q==
X-Forwarded-Encrypted: i=1; AL+hErHB2/q26yrpnNNRmPSBsp+ZK26MKSz94S3JCihg8MiglsULVb2N7JbQ89giDSbi8hNqknR2W15r1eSHphc=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5mCb7E+kY5AZM9bmshzCRquPdm5MRunVSK+1kmaWQiw76IPwu
	O6OeGkPVb8ig+a56P5VUFHUZypW4iBCcOLFBcQQxmY/tdEqdCPAK0jrq0UK9oL7/H8AJbq4ljzr
	RprcnkL8UZv+s4nkkXXALUBtZtZQbAcu6o5MNtcJmHOzWgkC/Ec0qVSqXFu+i5pduBDI=
X-Gm-Gg: AZFdTZew8ICigt1phsv/KdnG8yZcbqFiGMwyZYm694xeQFO8S0R6JyH8AEvsc9Wbx42
	5Y8mlxxH93Km1u4khs/nwwvQXDdiilmTxlld8ei126kXjVuDwdvzKuh4LvZV99rlbt5PzNrtzo/
	eblAo2tcIktfuHNWxHVOrPTYPR1wbUFUnfcw5RTZxYCfW6oJTGvlWulIarajrQwqZqlxRH2UoV8
	ysi00YfAPQzqDSDdcAQ3GZe+2vTD+Lf0LVEIbZzxkHhsTheHiY5Kr8XWlul9OE3bazkab+T7ocJ
	OF5VRwFoiLUJBx79NVdJLIYr5qagZOy8IWOCbhJqFHjRZqgwoJXbkeFYDc+1PbmQhCNPjHyBegv
	5fRpTFC8zStHXz5pyA1xPpWBJZ18ktlCPTxzzlgw4Rf8SYnwOQ9HZ36E=
X-Received: by 2002:a05:6102:a248:b0:7a6:85d6:84c3 with SMTP id ada2fe7eead31-7db48ad0356mr709787137.3.1796813789415;
        Wed, 09 Dec 2026 02:56:29 -0800 (PST)
X-Received: by 2002:a05:6102:a248:b0:7a6:85d6:84c3 with SMTP id ada2fe7eead31-7db48ad0356mr709781137.3.1796813788775;
        Wed, 09 Dec 2026 02:56:28 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885a604sm5661829f8f.24.2026.12.09.02.56.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:56:28 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 12:56:22 +0200
Subject: [PATCH] phy: qcom: qmp-combo: Don't disable the pipe clock on USB
 power on failure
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
Message-Id: <20261209-phy-qcom-qmp-combo-pipe-clk-imbalance-v1-1-781dd2c7a772@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIANUzGWsC/x2NQQqDMBAAvyJ7diFJoWi/UjwkcVOXmmRNQBTx7
 w09DXOZuaBSYarw6i4otHPlnJrovgO/2PQh5Lk5GGWe2qgRZTlx8zniFgUbXUZhIfTrFzk6u9r
 kCe1sBheCGkb9gNaSQoGP/+c93fcPboNR9ncAAAA=
X-Change-ID: 20261209-phy-qcom-qmp-combo-pipe-clk-imbalance-ad28bff08913
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Val Packett <val@packett.cool>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.17-dev-bfad8
X-Developer-Signature: v=1; a=openpgp-sha256; l=1977;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=gFLLLEDvfE29zaqaidlhiqiI52X98+C3fE52tDpt4LQ=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrGTPZhCjA3iJ/NBIp4w7DfpnlPLbeW5S00yUkQ
 nRflN4uOZSJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxkz2QAKCRAbX0TJAJUV
 Vq6FD/9wlONLVLioKw7eLn4LRUIAn+3VraipN3jzyEIDhtbCULeWu9ckI1X9sTqRv7i1TCHYh2k
 bskhwywOvNgQRnjdN3S0MDJf9Zjt9azC+E91uyQALvHP8bGaIHNTQRzPlqMP7FgvcjghacR5ZfY
 Gnt8s3kh9EC6Z35e8TGxvNTPhmLWxw5R+3fxn2u+6KYBjbhiAsHWeLdAyurNUTlT+gnWYApLs4x
 p3pPn1oEtDu4hzY4CtE/wXB/5pMkacTOXvH+FH2RFlU0/6HKPxKRKu6Gp0oc6U9tFKjyje+4p2u
 ZB5zqRvPVpiBVIQA2FIIU7Xk38i22m8vl2VqSZ+HjHcoah6x7A90J8sjAepMWYrVYnEPTlKz/8I
 25vFLS+cWyePgDyTcKBqQvGRK2GWIlH3HAlero8s2vMMejoBKcsowXTacpF8fl+L9VkJ4v0mX1D
 iH7sCO9v2qh1lQ3tjlnzqDXJdigXDH037kRgrLkTwz9MI3Z0L2QEKjoY26bDHi0tMICh7Kfi8If
 L1vCIcMaIw1HiqdVs8A/xLiAP9p6DjIFwxhEQOm/tF0zQM/maITRTBCsuGIGKaAFspSFc7G+kEj
 xxpxjlAuAahF6A1ZRcBgUUjKDdN/3LszyXUStNnDrKZ4Vd7nxQeZiCLwAwb/qAvNBZDSqPtKN+N
 0pGmBqDt4dNiNBQ==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-GUID: FnW1AFh_fV1PQytyPhBJX9LEi7syN297
X-Proofpoint-ORIG-GUID: FnW1AFh_fV1PQytyPhBJX9LEi7syN297
X-Authority-Analysis: v=2.4 cv=B4MsQ+tM c=1 sm=1 tr=0 ts=6b1933de cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=vi9RcSMTKAA1w_huo0UA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MCBTYWx0ZWRfX6WLwAqgsLb8q
 dABxeXl4iD5tuwiIyN4xE0NRydlU3OJcCb4uwx7cfpct8K3puO5K+aesxQQdKezHhS5FXVxe/RS
 hkoLICTdUQp7/p5ncVhCgRA/IDWLIdE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MCBTYWx0ZWRfX0GXFZQgEMOJH
 rryF3LneuStOQEP/aqL38msFueWB1E84oxnJGBQHYuYpdh/sY5VXAVt/zsLE7QJc2dRmTkiBZ6+
 N49c7YRhm3aP48SycelRA2Hq3UxvkTasBMwnaI43kvuDJFm3/uHs4nQIGBto+yCt3ACi29agbus
 cWhVfvUSCKqgnQJ05qqhNhYPmjTj76Nwn4h7zwpaWwBF8xrd4Ycy/+yfqNzZZzh/kd4F5LIsh1S
 YiDElJ6F6s//i1QInk5V/hqJPOY/BUjkFD5P7bAXm41zsC6tvbF3vRFRe/7huPy5cOZf+XNCONM
 vgGiN0geSaWBI5o5k0nmFTRSGds4r9UtkytYhaQCk2R+0Cgb68TKIIGy31VSpHx5q3WHoTF9qxp
 5kTmmVEorWKEHzi14hO88EbvZrmViVqNzQzjTOeDADLD8d9qCeaek88NF3kzKxhpgTSSjShC8zC
 7/bcWtugtynAcxkaPXA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 phishscore=0 adultscore=0 impostorscore=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090040

Since the pipe clock got moved to qmp_combo_com_init() and
qmp_combo_com_exit(), qmp_combo_usb_power_on() no longer enables it, but
its error path still disables it.

So when the PCS does not come up, the pipe clock gets disabled there and
then once more by the following qmp_combo_com_exit(), either from the
caller's error path in qmp_combo_usb_init() or qmp_combo_usb4_init(), or
from the next forced qmp_combo_com_exit() on a mode or orientation
switch, which triggers:

  gcc_usb3_sec_phy_pipe_clk already disabled
  WARNING: drivers/clk/clk.c:1259 at clk_core_disable+0xa0/0xb0
  ...
  gcc_usb3_sec_phy_pipe_clk already unprepared
  WARNING: drivers/clk/clk.c:1118 at clk_core_unprepare+0xe4/0x110

Leave the pipe clock to qmp_combo_com_exit().

Fixes: f546912bcac6 ("phy: qcom: qmp-combo: Move pipe_clk on/off to common")
Cc: stable@vger.kernel.org
Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
Prepared with help from an LLM-based assistant.
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index 3acf28c7d7b2..bccf60846ff8 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -4410,15 +4410,10 @@ static int qmp_combo_usb_power_on(struct phy *phy)
 			PHY_INIT_COMPLETE_TIMEOUT);
 	if (ret) {
 		dev_err(qmp->dev, "phy initialization timed-out\n");
-		goto err_disable_pipe_clk;
+		return ret;
 	}
 
 	return 0;
-
-err_disable_pipe_clk:
-	clk_disable_unprepare(qmp->pipe_clk);
-
-	return ret;
 }
 
 static int qmp_combo_usb_power_off(struct phy *phy)

---
base-commit: 495f98f8dc61da7c5d9ad11ac7d07ee2cd2154cc
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/phy/linux-phy.git next
change-id: 20261209-phy-qcom-qmp-combo-pipe-clk-imbalance-ad28bff08913

Best regards,
--  

Abel

