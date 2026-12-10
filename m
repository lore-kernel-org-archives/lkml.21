Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908069;
	b=h6dkLWDJJpVh4pqKgR+qd+mNe5dsJgdejZ6WTC+oG/j0cZqKD8m8jIzOPKtNAE0+kXVm
	 WGHd0i8xnJpbdguvgSzEj3NhiqRTmc3OkysMUXYky5s9R+g+nx2NX+slL6R8ZT+qO2hQo
	 22lDQjFrGCp6HV5UuIuAQl0b4fQBiUCsEmntS0zTsbhuay0sf5l6vdMKp6y4abYZXHJ+d
	 DqTGC0f95CdpIY/+2d1UOesCVuWOJJuKw+6O652bWY9z/AmWfJeDMEoCc9yfVjHtFn/Ps
	 LejDhoxelSaMZ+saZNnXLxaArU/lTidCyGZ9/ZKsgMDeKjR0eZJ/Kcx+4DzjViLTd7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908069;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=29ArOFwI/mDFBj7aWTHjjcEr4ZuTs6Jp8b6gBFhtJVQ=;
	b=5rvpsQDy5joZmHiE8So+rT8Ce03HnwvMc2xidGsiZSS2VBRypdSyoYAgq1e10jKaMIgy
	 NHJOwtmdDY8Andd8LlzRr+wCyvNIHzyE1klK7qWjZ0HosFSin5o+eKIV83bJiNPYIQYGU
	 GAoPs/btyDlkJVAfa92qyqOP7kg8Z4FRpSj15aXxxdkYNJXS91UAIx4Tk/k2eDgvIPIhP
	 x0DUEYCPmjgZsT3vPPVUlHHhvGgmyOntAnQGsjFxy0qQ2T5x7o03PjcIksCDd8fopBA2q
	 0Iw4O5TVOIxzIlzPvUvO71l3HXnrB9JfJTm8nRqMipGkrPxpZKMM8Zc5s1UXhy1sEHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SEsSPEyD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gO86LyCm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1FCC606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:07:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1FCC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SEsSPEyD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gO86LyCm
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA8wDxR008777
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:07:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=29ArOFwI/mDFBj7aWTHjjc
	Er4ZuTs6Jp8b6gBFhtJVQ=; b=SEsSPEyDWEmsjQNVtYjH/r7scLQaD7mktPX45t
	3UmE3hpp7r59jAlIojqrVgHcpnshv+lCXLMcl90OtwquhvwiQiXLcf+lqfTPyXF0
	a8kKwt/QEo6MuQgGWPop/tO+QFIKFF6SDY1/cbusOY4t018j+Jihzdl69+eXKZAP
	N6N532qpwa87LMMfBHvD3na4zqn8wFHFA60QRH15/XhtFwybKZau9WhVONKfF+mN
	oZiQNpejqzGyWVfJ2dPuxN4JeWZap57eorkNxQnQRzSLrrQVkdE+x3VuDSIl5rbz
	rZnYNWkxK9vATxYg7MftfLU4ctGwujE0w14mxBbQPWYsIHRQ==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfcg03pap-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:07:47 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7cc06b9ca9eso336894137.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:07:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796908066; x=1797512866; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=29ArOFwI/mDFBj7aWTHjjcEr4ZuTs6Jp8b6gBFhtJVQ=;
        b=gO86LyCmdoe5AR9NqRNMNNXziLjH/FXWRcINgDGedPobTxrQET2m+VWwfpMQCFuthG
         Tm1a59DaQwH9OkALHaa+EsqbuK/TPoZfYVHvpmTdrdGSYzE/9ZuuIAcy+avOeU5KtERK
         /fCLlJAORST1yua73zsCik5BzON3Fm/T2/2sQ6ouGEEL8Z7c9umP7uMSqPmMIAkYE/pZ
         TouB15ou0Er6YBSOFt3fZFJLb6KlvGOYAqOqmWS9BjviJokxOG1+7kf0eUsrryYk4cDJ
         fueMJs9bLCnaTLVnXmz6YcboJZTMEUdcWtiDm03FE/rLtrAO2HmLkagG2CC0xp6OpIQy
         S/Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908066; x=1797512866;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=29ArOFwI/mDFBj7aWTHjjcEr4ZuTs6Jp8b6gBFhtJVQ=;
        b=hawa9sByKmypRfMnP69o4I13SWlSqrWoikNMRFuqFpzdy6OpjnGCLlxoDFSM/2LjCo
         QsK1lZ2A+KlLkK2ZhR3Ni5EKtNqxgZjTs3bYCDU7bhzRiabd/0IWuzxk82E/RRP2ZeSQ
         pf7Wh5QFxYqj2BWrxa1YxUcWVE7ugcdyXKPA2QWL5KPRdORfF1wF51Z073HLvbUUReis
         9BtZocnz1Lzayv2gWtHrZKva8BZDcAnliwpJ/bL3MhqSfi1QGYDvpT7MqGu5w1DprBWB
         ULuWGU67LqX9BbwHx1wekCXm8HKnjLWStwxYNbrKbC1BIugceOZ/CRuDH2cCI9pFWVqZ
         34hQ==
X-Forwarded-Encrypted: i=1; AL+hErECFcCw0CJ0YXwmjx3s4bBfbWhFlcaIbl4G6uGt5zctmIjCU0WW8dobAifyDsHO2HTXia1Jcg9TkFkKttY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5DoXVlNCshvzakGNXf1oaqPFkghb1KwHKmJqNqHfBQiTABnDq
	13f3t9ntY6WXE3c6TF5m9OcHY/HoRzE3VK/Jt1MMxNEq6goWIRs6JS7EwqZCmwlfOKVgManbmhW
	e7galGqYP+JYx4bvY2rW8dM6RzJkBFiBPN3bpgGyI8w7r/8ncSLdDQBCU12Qhh/sC+24=
X-Gm-Gg: AZFdTZemfRh9NCdWAktiY+bFOn6BSnIoXjLOxg7MjEcg/kF9DeyM+apOLJTNAdVI8Ne
	X37PwxS+7j0j8d2O8b7gKHRtd6NKVeGlb6xZlZVDzUjkxHVk68RwK7zFK/gqBTmOC9qVmx1aBkQ
	+obcdLuYYhr5GsPIk11dUh8Pva9dBcmsTZ2SA5YO2yYXkwS6BIPCVa51D86R9SCrV9MYT+sxFjO
	JyhKwPAO2nFSZW07SNmgdbtJ5B0rwP9riTgBgQVp32XjIOIcuoXBJWRvSc+nl8vHXT1enX5MUOy
	5c6qG6Rk/IjnHIqlfxW8aBYzezd2Z34thBFNyoWXcuPASzKfi30gmaTDz6FsC+wwgRZGacsZX8g
	Q3nQAeGfUl18aP8evHV1b31CFnTRt29o4Kq53oE3yGc0YM04NARgy/co=
X-Received: by 2002:a05:6102:6046:b0:7db:dd6:36c3 with SMTP id ada2fe7eead31-7db48f9822cmr3086049137.15.1796908066067;
        Thu, 10 Dec 2026 05:07:46 -0800 (PST)
X-Received: by 2002:a05:6102:6046:b0:7db:dd6:36c3 with SMTP id ada2fe7eead31-7db48f9822cmr3086022137.15.1796908065363;
        Thu, 10 Dec 2026 05:07:45 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1fd426ecsm19626195e9.1.2026.12.10.05.07.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:07:44 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 15:07:36 +0200
Subject: [PATCH v2] spmi: pmic-arb: Fix the driver data used by non-data
 commands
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
Message-Id: <20261210-spmi-pmic-arb-cmd-drvdata-v2-1-5aacb99d9713@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42NTQ6CMBCFr0K6dkhbAkFX3sOwKO0gNZZipzQaw
 t0teAEX7yVf8n5WRhgsErsUKwuYLFk/ZZCngulRTXcEazIzyWUjBJdAs7OQpUGFHrQzYEIyKio
 Y8KwEVrzlTcVyfw442Pexfet+TEv/QB33wT0xWoo+fI7zJPbcPz9JgACJNeqWV3Xf1ldPVL4W9
 dTeuTIb67Zt+wJDNeg32wAAAA==
X-Change-ID: 20261102-spmi-pmic-arb-cmd-drvdata-fe9a1e308063
To: Abel Vesa <abelvesa@kernel.org>,
        David Collins <david.collins@oss.qualcomm.com>,
        Stephen Boyd <sboyd@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Dan Carpenter <error27@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2158;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=3xWhFC8kcNvuxKqHM1HIwvf2orrJ/neJn+nglZ+5Mbo=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrGqQeHLN0R7ADk12xy2Nfjkcph4YGoN5x7g1zs
 qmLXDV4SnyJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxqkHgAKCRAbX0TJAJUV
 VmfzEADC4bJPQyyJhRwarWCrpmANiV0qxvytZbIK5k6wV2fTUSsRnDMv+Du5jGtnzmPQtxK/xJ4
 hgDH1uligRvEMwnIOMmGZ607LZdXOyLuVd1GZ6uA/zoAhOmjMTEuRaE02MAl2EXYVk9thY0JR/8
 6vCRI/bUYPj0c5Hvvbd59luahJSChT0kEJ4qF/DAAEipWajdqjDENf3Z6rUsjSNvQzaqbsjU4LT
 RljQt9F50meG3NFKNH8Nu1F4a88oWe6wEw8dIkhaUt6YpuJY5WfUTA6o7j48KxMJY/7opP8a9vU
 qyOLbCIQu7WrkciB10W9qeDGFzmreXjcXlzsAVF5QXZ1xbaccj1Yc10VndWsps7RnvWWG0/lc3E
 GW6qd3ZfHy0F8ywEi8AoOHj6MeU1jMPHGm7itMgrc+5PDbLEmnFANCHIf+ee8z8D5QBvMagNPLV
 M6DOwdj9XfvkQ/+1eiSSJZrQPxkD3yQVDxPZYBxhkg4Zo+VpEGZcsrVrMLZvJxZtGMAUmC0Yi/k
 za12ivMC0sCdtLxvFiPBI8ieGrsVj4Nx1whNCb1FqLuyPY087acOpaUkDzeG+h/O7ec5evFBnij
 9mDBgl8FWyr+Cp5vJz57+gRdOBHKK57XPcNkNWjP6Ulq0nMkE6fuwTTh7TrLpXzLiuGRPjdzWxO
 Ygs+sG1gfAdyCSg==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-GUID: NtfDsVVsrTew-73wstF7LDxwCtwnhzra
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1MiBTYWx0ZWRfX5PbAH7mP8fOr
 ks9v149FwQd7psaDlr9xrQgvf+syzRScQcZ+RrcsqW+VILVkhGB3FBdrfos/I3sPjGHpMYx9FxJ
 kfMwDbZ1WNZZDSM74ed+3dzJb4kVBeOBXkFWjKb7R5/LwYWdTG0Oy3cNnLEI7sox7lpbTpIfCVD
 RIhgrUG5+Qw/zouof4xweUj2z7A2b7tT09T3GSWiexxFOPn1g78D7BgMIp403r+fd+stH5N4bSx
 GCmuZs4WywH2PcNV5deWkq7MGQs2i6tuOg821H16S9Z/1WvwFoSZyM/qTihDLE5uYnr4LePYhi+
 s33ufK73MjSf0tjUBuCDrBDtY8kCPSfsvQ1oXOIK3PaxziG22TD8kMiDbkdiv3da3IYSrfvwOi6
 /cbnwMALMlL0bqOFcGXFUjhyCPtp1rhvaUH+yivSWW1UB4CNQfCxHNcqzBgtHnGP+pvkXyh4Tao
 qbzPOJujQCFYUPqyVtA==
X-Proofpoint-ORIG-GUID: NtfDsVVsrTew-73wstF7LDxwCtwnhzra
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1MiBTYWx0ZWRfXzzXO49CiD0Pq
 NVaPCbY5VFH1PAsyH19BayPQ+enJSyA6WAiX/y/d14tuH6x4ksDA40g0oREMY3gIfSjIbj4H/Op
 vgtCpUZTMdl5viybHsFsXRrIZ0rbHSE=
X-Authority-Analysis: v=2.4 cv=FoiQbGrq c=1 sm=1 tr=0 ts=6b1aa423 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=c92rfblmAAAA:8 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=IpUHLytmkc9unzF9JKsA:9 a=QEXdDO2ut3YA:10 a=crWF4MFLhNY0qMRaF8an:22
 a=GvGzcOZaWPEFPQC_NcjD:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100052

Since commit 02922ccbb330 ("spmi: pmic-arb: Register controller for bus
instead of arbiter"), the driver data of each SPMI controller is a
struct spmi_pmic_arb_bus, which points to the arbiter. pmic_arb_cmd()
was not converted along with the other controller callbacks and still
takes the driver data for the arbiter itself, so a non-data command
reads ver_ops from the wrong structure and calls through a bogus
pointer.

No in-tree driver sends non-data commands at the moment, which is why
this has gone unnoticed, but spmi_command_reset() and friends are
exported for any SPMI client to use.

Get the arbiter through the bus, like the other callbacks do.

Fixes: 02922ccbb330 ("spmi: pmic-arb: Register controller for bus instead of arbiter")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-29e1d31a-8d20-42c9-a5b3-41a90553d799
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
Prepared with help from an LLM-based assistant.
---
Changes in v2:
- Rebased on next-20261209.
- Picked up Konrad's R-b tag.
- Link to v1: https://patch.msgid.link/20261102-spmi-pmic-arb-cmd-drvdata-v1-1-2e5ec8035b85@oss.qualcomm.com
---
 drivers/spmi/spmi-pmic-arb.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/spmi/spmi-pmic-arb.c b/drivers/spmi/spmi-pmic-arb.c
index a7293fbec729..80107f5e3579 100644
--- a/drivers/spmi/spmi-pmic-arb.c
+++ b/drivers/spmi/spmi-pmic-arb.c
@@ -448,7 +448,8 @@ pmic_arb_non_data_cmd_v2(struct spmi_controller *ctrl, u8 opc, u8 sid)
 /* Non-data command */
 static int pmic_arb_cmd(struct spmi_controller *ctrl, u8 opc, u8 sid)
 {
-	struct spmi_pmic_arb *pmic_arb = spmi_controller_get_drvdata(ctrl);
+	struct spmi_pmic_arb_bus *bus = spmi_controller_get_drvdata(ctrl);
+	struct spmi_pmic_arb *pmic_arb = bus->pmic_arb;
 
 	dev_dbg(&ctrl->dev, "cmd op:0x%x sid:%d\n", opc, sid);
 

---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261102-spmi-pmic-arb-cmd-drvdata-fe9a1e308063

Best regards,
-- 

Abel

