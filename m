Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798397679;
	b=X7NjquGvJx4JBneonhKlEBOpBkFxQyb/J412jnjiFsMRWQ9bM8oFXgOFBqjTmF+cHplT
	 UkqBBBC2+maLWjbruEnjOYUK6yoWvM9MKoro97rlsrOGg38uds2alXRC87S0E9v8duwkp
	 pBZZITV29ScbmtNQfvJZUBM0fqGtsRf2nk1mWxxRe7m35RVXdkK1QjC4BW68VVRIPczDK
	 CONempCEv/mClD5sXLiUILdyr68ct0Q77bup0bFrCIMJB6wwOwTSRdCVxC2f6mJrpGbZw
	 ShOgQCo0S9/NxS6hb61ZP/TKqB4h4/lHek3elKxMDtrAW9ZU6W2/6hBNXqMsEOlgJKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798397679;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vgdLBJ0EbStTp6pSJbK5UGr/XaUV3uKGMqeKoovfW9w=;
	b=XxJfSr02GdInUv4niQsKfm/3/OQFhiyJn97ElIa6h6o55FiNx7SpYfBIMH7fqKgSgXw1
	 x6is2EDaKzHRjAdGPMFdqH9RFKxLE413gfruf198q1P8VWqdBFidAICnKz1wD/ylDB8Qs
	 /YggBLFu9R/GkruDnRnq/E0MDl9vbURFa7q6W0s/bQLR4ip6rh4s9+MTw98JYLKGGwy70
	 4bWl751X6g6tzElP0EJbHw6I/FCLU+E5o8HZinFOGe1+SY1X6VUR7hWZNPtm1eTmLXd1A
	 Q6tu1eaKwsy0ASAiAYrlMmPni4rdYm4bplu5gWLJXJz9bJo11Cx1HHm2Jfnjqc7cPfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ahjaAq9B;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kD1LFqvR;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41CC2606A681
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 18:54:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41CC2606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ahjaAq9B;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kD1LFqvR
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BRBmBG42222426
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 18:54:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vgdLBJ0EbStTp6pSJbK5UGr/XaUV3uKGMqeKoovfW9w=; b=ahjaAq9Bx7NYpESB
	utOQ9BMIOOp2AQSlpQ6YlPoMXj/endcmwl/zJG66Dv2naPkESQ9/5h7nm2F+sLQg
	W0fgtetqiMk6p39BRHSu9zhzZa0LbgEPkUv4BCFtyhomP9MyRA0kYIQa6vRyKvJ/
	ojIzPJLEHjtBbGvRh36bBOlS64pkj2h5JC3Bl6qVj+oh6CZCAI9+YRUwo/QVfvsJ
	Dj608/xTj57vdZz3+0vo4Lia8poQjbTzP8N4oBaeM6UtNLCbM2Nq3xpJttLLHUjR
	hjQTDQZ/vUeqTEup1DeM2Iv26l1I7z1Mz3AsSGKFJUF792v38eakmximqwX6hVsJ
	skUAOg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6rjtut5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 18:54:37 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-95370f75f10so941424085a.3
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 10:54:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798397677; x=1799002477; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vgdLBJ0EbStTp6pSJbK5UGr/XaUV3uKGMqeKoovfW9w=;
        b=kD1LFqvRlDHUvmKAgIow9/U1u6oNmRpSIsr8XqBZh4C7mIbbAb8If2nlKbx4YopnyH
         YnPYKX7X0rl7rkZtpe8n/CvSU3oFmGb5IHlajPupPuM4ulPTwRRAmVV0qRV+obmzUZMO
         rMAw0KFbiRex3GJp/z+0/Dv9Fwglkg7+gVIgJ3t3qJHNTW70uiPAdVNbwdKWRjl5b/gN
         hjGT8oicbCxknqzkC5WVJ2dVLZpnSebFrMDQfWNSVX8Nh2c5pTMGTa22zoGPWO5Cqw1k
         rPxuJdjT2Tya8gXEoUXFWPL87e8lE4VGuiVwPNTCehvTI+13Pd0mwgCt3Ky99A58HoXC
         yzfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798397677; x=1799002477;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vgdLBJ0EbStTp6pSJbK5UGr/XaUV3uKGMqeKoovfW9w=;
        b=Q27zSEyPBeQtKWNb+axMk3HYkfuFjJKEoCxqYrpDVtfRBO6TvzJ93oZ1rN5p2jOhvd
         KOM7fiv8FoVB/AzIba/YoofViBfQAF9yt/GE/4XW7ZohPuz56yZH36kRXcSvj5Bog9zZ
         pV6/YAPqfSkFB8DYkJx9WXUHBqHCLhYl+fOeGInjcHqkzQQgBjO3jQvPJX5Qe5dARUEa
         sC0zey0EBzKiGa3d+4vGbWcw32rk4AfhSYKl58qdhSGpgKyjY3bjjsGmrplT9hXF9lLf
         uy6W4tmDLoqL7AI0IWeO/ILO66+8rmBLfHMYjuCVYjCnwHKOQcY6WrmLgDsIbH++5FMf
         tH/Q==
X-Forwarded-Encrypted: i=1; AL+hErHj0tuQiYkN1fj7lL82qjfbHAp7ZdD+5KMMSOjkYzfErZwxO4oOQhTDRGh0ptRoxnfJomgBzT6Lapv7aVc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxpMq1nvw3j22fAraJ9Esionxk5usYXxgR9R3bUp4kVVUrfKYW
	b230okilu5bQdHz5gHTigxn7+4hHrwZchOlhGrtgbkRlGmj+eApWgRqe5wvZ6i9SAs2bpim3j10
	oA0CsVxu5uFRpclh3quVtYFhuS4Zdo/OPHh5skp4oXefkKU0uFwD30IQLnU0kSuhgk0o=
X-Gm-Gg: AZFdTZcxVJTj3h0OPmmrp+qJhH1kwB6E9uZNZNPag0sdbuVWa3oF3rEs2DtvPvCdDDo
	l8weocLSMyN9ONaanpYM1RY1fpOHfG0HX4K4en1wFCcOUQ6CPzcReaGaaaAJjoxmTuEYracXqcF
	ebWd5m4SRrWl2dDqS3gkp243XqNxkuSj3gCAwXKWMUkAcoZyYfzfcC5hw0ATcbNEAua6joGLe0Z
	gTu5RyW2FHTNWpNUO3SvM8/FUUdxdeKpBM5k9NKL+nennFZ/nROfrXSvYsrjmYOJdAISf/TeL/W
	pBXGkExxUrfqhwPDmfeWE4qB+L5R5uilHN53sNQnrou1npjeGoG8hnBWy+6Oe2upZK5uj4Wuhib
	lPA5fQ1blz+Et4MBVKDCdhfAhW8Xfv/4Q/pHIOqOi5AFcy7RcXaR6f7X78ujEX/b81lrdGJ5e19
	FiZ9QJviYC+blkDSTlfUR2FruXC3T5mAMdcftPg4wlalY/0rg86+XlaRs/3mPDb1y6N3uoWIea
X-Received: by 2002:a05:620a:44c8:b0:946:1219:89ee with SMTP id af79cd13be357-9562c8bc960mr3242189585a.45.1798397676546;
        Sun, 27 Dec 2026 10:54:36 -0800 (PST)
X-Received: by 2002:a05:620a:44c8:b0:946:1219:89ee with SMTP id af79cd13be357-9562c8bc960mr3242186485a.45.1798397676078;
        Sun, 27 Dec 2026 10:54:36 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27baf0sm61430941fa.16.2026.12.27.10.54.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:54:34 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 20:54:04 +0200
Subject: [PATCH v3 3/5] dt-bindings: bluetooth: qcom,wcn6855-bt: document
 WCN6851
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
Message-Id: <20261227-sm8350-wifi-v3-3-855d557c8922@oss.qualcomm.com>
References: <20261227-sm8350-wifi-v3-0-855d557c8922@oss.qualcomm.com>
In-Reply-To: <20261227-sm8350-wifi-v3-0-855d557c8922@oss.qualcomm.com>
To: Rob Herring <robh@kernel.org>, Jeff Johnson <jjohnson@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Balakrishna Godavarthi <quic_bgodavar@quicinc.com>,
        Rocky Liao <quic_rjliao@quicinc.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        devicetree@vger.kernel.org, linux-bluetooth@vger.kernel.org,
        Demeter Barna <me@fromdisposition.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1158;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=PUZXTxzHbTabsE4dNNp05cz71cy2QmWQQZJQ2IaC2uE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMV7Ur4+19zN3U8ITDW34EPnkQezj2aj2tRdkP
 O/Y5Q2oEwOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazFe1AAKCRCLPIo+Aiko
 1aNeB/0QfL83nYdbF9LRSRNEBHPB40ii7eZaP9ONcJ1JfTBrZ/HzoRiR0sAbslIv9o/MhclVSlY
 /ryDlFBf3WWE/4v1H7JmzB+zQBteKNmf4YDlx54jQM5YN/D3mbtCyOko0CrAOjdMCCrEplQIZ7i
 qOMOLMHt/Yi5qIkkwwlyrOrXQuRt7JakJui2yEE7c3+ChrkILjv/1oe38fzb3Y+skI8ogaQMtkz
 339tzI781dmlhmXcuGb1toDljWMbO/3celsVNglt0u1QAjTKGTNmUrL1s/QYttn7EFrkf6pMlEo
 cuDpBw7WSCWpshU0tXDrEUShQkablZgJjxkNxMWTx2RsLWen
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA3NSBTYWx0ZWRfX4JfW0AL6m9j3
 d3cnBLzetyCNpHRaA+0Ib/WNGtlQX8IELq3niKUxmWUqB3mpmQFDSfVOuMWNQZrNOdd4F63KiWI
 d2eUsHr4vmOrXOrDalsirVgGKuC3oWE=
X-Proofpoint-ORIG-GUID: imyxpgrHy6Bilms78yly78xMEO3R9exd
X-Proofpoint-GUID: imyxpgrHy6Bilms78yly78xMEO3R9exd
X-Authority-Analysis: v=2.4 cv=DYGCOftW c=1 sm=1 tr=0 ts=6b315eed cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=dvh2RpXz9-UaKh2pYLIA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA3NSBTYWx0ZWRfX+ZZ4sBTlrd+y
 VwpoSN+aFNhIJRkVFCsUq1m3HdPo5gf5URbzvUfQz5xs88hjun0SImvZhE3Rx0tmXfq9M+RUvrF
 6wnDCZTcT4w/QVbsr2IsZXEXuhoJjxUMzdXrBy+BW2eZ+Za//ViMgUTcBgzuQzZ4a1Yq199rYvb
 7OaPbguMUDj6sTT4kTvIuezaYORxkdQv+oUpeV0sXW7B/6Czx8ODQUO3Jlhf9OUyG1+dTZkz0xs
 VfHfocsLyw0/7bP6T0MWfmLWkKlYKoTUC12ns8DgL96Gt9Q7L8TDSGSz5NgTcsNtUnhc6983Eiv
 cKkGYlLkIIdmwM95iSzeosb+AkBuWS4uwDDheGg7ih8ft4NuiiZBV962fAs9KxxI5g86RjDG2dA
 kC4w6XYp4PoXK5yuPGWdMPYUG836h7jpZvMZhLjfWd+NLkVo8pAMimpKiBotouL0+GvnkWuxi0n
 Dnw8z33kzWz3kdc+pSA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270075

WCN6851 is an earlier version of WCN6855 WiFi/BT chip, compatible with
it. Add a device-specific compat string with the fallback to WCN6855
one.

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/net/bluetooth/qcom,wcn6855-bt.yaml        | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/net/bluetooth/qcom,wcn6855-bt.yaml b/Documentation/devicetree/bindings/net/bluetooth/qcom,wcn6855-bt.yaml
index 0beda26ae8bb..ec766f40a042 100644
--- a/Documentation/devicetree/bindings/net/bluetooth/qcom,wcn6855-bt.yaml
+++ b/Documentation/devicetree/bindings/net/bluetooth/qcom,wcn6855-bt.yaml
@@ -13,8 +13,12 @@ maintainers:
 
 properties:
   compatible:
-    enum:
-      - qcom,wcn6855-bt
+    oneOf:
+      - items:
+          - const: qcom,wcn6851-bt
+          - const: qcom,wcn6855-bt
+      - enum:
+          - qcom,wcn6855-bt
 
   enable-gpios:
     maxItems: 1

-- 
2.47.3

