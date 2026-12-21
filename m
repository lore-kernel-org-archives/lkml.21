Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858633;
	b=ZrGJ+VHbN3Y5TsTjzPLrMt99muoPB6OEDa59IIZhZaWjb+ojgRiTdxIR+s8/N0NBwoc2
	 i7lrnYc6NZumfJ2VSy7OFNNbKIbqwX6HmuwBtO1Dnz6BScG2IXEQ4EK7R5freML4fQBvQ
	 CDGsqpmret2364mZAt1d3cdRKEZut52+Diev7maz4JOpQG/QJ0yhXjPaGWsCZR2Uprekn
	 +NlOzzEPHQx5f5zvuafCKEPbravzsETn+HnS9DrTxGlZ/m7cCYNb1HcCcWq9JFIGLG+nN
	 dAeQCe3sQZNnU1UXMyMs4IjAn6bP01DYfY5fNGVgXVJDArzdjhJ6DnlG5Lf5WT9nSgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858633;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jOBqatvgVJF5pQesN5mPcbccgjQZrBaQbTY9Ppvrg5w=;
	b=lipKOT68MpDSyE43hwySaK2pXGMsoixDemwm98ozmatmm363k5Km2Bu/9c8Bpq308JTS
	 pkcVIw/XOe1hW/YzB9+GoGZz6R/7iijup5616syMna7K3mhEPL33oZW4TJDC/TQMJ4kNE
	 1qfHXInNAQmL/fxeaQRrMq6Ye5Npw4yCRzCFu28/xegL+zONu/Svae0k7qNWOIXbocE7S
	 ioJb/OFHKHuL9xp+O0t1VqgJveE+WUWgqKdE8yBnVf0hZLyUcHJUCNxzzY9c+1rSiWKZa
	 mFJvAJuyfwUG8Xo0acGYNSqor/5dHGS/vpmNPGTljhJx710bAiFpP03tgDVk7gIWVsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="jE/WQt5q";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SFc6D6lQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17BEC606A338
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:10:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17BEC606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jE/WQt5q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SFc6D6lQ
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBV7Nx3294993
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:10:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=jOBqatvgVJF
	5pQesN5mPcbccgjQZrBaQbTY9Ppvrg5w=; b=jE/WQt5qgtkRIQ9gbEx8YKIUcZo
	ILTsiUMmKDYUUeC6i03fhFS+3Ae1j+nKdTaoGeah6sfH/XFuU7fSwi1/HS0rSzGR
	H9KRyXxHwMIDTKYd1wE6zUromw4cpuen1UmpccGyY1jmxxGKd11HKfB0T26yCN7j
	R2U6aXDNTNsfRCgtnT0DmnGarz8huzOkGVsUz5/n0w4PFWq96bH3KAeOIKyCgWA9
	L8viqC5F0doQHjzfBQeUQs9vXEmSOmohL9WzJFLaXBP9Xl+eoz2XE/87MuDV0fTD
	prsVmLcpiNplgJCo0mb/Epj8cAz/vkQ0tUS6rlY3d9bftcOf8QNL9NmetrA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2qsar0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:10:31 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso5899148eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:10:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797858631; x=1798463431; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jOBqatvgVJF5pQesN5mPcbccgjQZrBaQbTY9Ppvrg5w=;
        b=SFc6D6lQcVu1B0AjlLqgbrejNPXOgnAjk5JCfD6TkbuB2E8N9SJ/51OcjM39VpoAwv
         OFcdMsfANs2UtcToAxncBn6bBhSuzaG9jrFmGBBPnMut2CscVB8TH73x0GyeivQwrtj8
         JIb7NdIQS+pC5UppXIgJ52HezHbcjGrf6FfYwoG1Pv2gQZHflybcktGP181MyHmylvLB
         xxsalFxt9gIxFC134qZlayr6jxq9OWmJ460aIZtwytFTw0DQOp9NgE+aCbRf3BHi5ew9
         zCA3LYgyMWfOXaIbB9Sgw2x87DjpVzIEWpJCyH/IS4ihNQlc/f+KofmdqNRB9SdCbbTQ
         8Jaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797858631; x=1798463431;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jOBqatvgVJF5pQesN5mPcbccgjQZrBaQbTY9Ppvrg5w=;
        b=zZKBD6QjPVCMMh2Vw6JCoULrWlDWg3aJNVLbF3/7V8B3cCz7PYdYAQtSrDDxtAbl0r
         tYTPSBTBaaTzspVT+B8il1bDvlOUAqeI31xUIDM4j8aBzURX6xzbZ+DYd7754QLq/QSB
         j47+jervwepNtkVSJX0uWB/dWyIUGWFbZ6Cl6o3Rh1f1H72tPx0By00oQ9LUUr8gFRMm
         RZANUmpHGNl87J8OflnBrUTwkKLrqADG5uc1bXy3Zfabj41kYE3bfqgXSVceHcAXLJXQ
         SpG0pXUZEOaAakyR2CPJEbfzAAvsK7bNX0T1gO7XWvO3gxZMaiVmhQgWQrtM4wfzcgqp
         2yuw==
X-Forwarded-Encrypted: i=1; AL+hErGUY7qAtDvLD49UyIKroV3c6jLx2sKUeXxZJSh57F0GUcUOMe9CQULYThPUebuJVw+MNsgzrC6UgYdm1S4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlh6MJaXrXzucwjdCMhtIDKciCukT55r7JBsL2ybjrjDKC9qLt
	svZkjF2F8jEwEw0+pYLCf8say3RvTb3ACvQksQ6/iLcHpsldLDi9tPs6/zy4/lPXGbZ6Dy4mO3l
	XQ7+2M9/gCmM6NDmETeyCkn1D/TLX0xCCCqq29/djYttQbSFvqy7Lu+2ssANvZkwoIUY=
X-Gm-Gg: AZFdTZcKIKvLBxn2PuIbxP+GwfFja9Xqp7NF1+Tz4aHAX42f9f5eqmuO6iUAbGjnlrJ
	Q7dyQD+s6Exx+GEVSArE4Mgr0lxLiG53hwjxrA/Ypm1Th2w8V/4qWKzn/Gpi5o7FA/6hCIIl81X
	qIQQcPIyKnWD2H4IT9Hh4jO7bcqk1dIL4f2XsLfMtHEHWdnLCPN+pmwD/Hd8M7RPmjoKwG7/yRt
	DtkyvOQhYg5l7hBMaos4/MB8xbeCL07Ac9276rL52JLbQ6z2mXtrX1X876OcJz9UyanePRjQjpp
	ci37HJOzQ+xwRNMGzOezeVyxfd7Ceqq+hGLFU89QWZPcdWy0AOIQeikhi3yoyoBUwyUsKNJ+3ft
	+CQoAlhTc0BoNih2fYVqK5905iJBmtHg2diRCVqdAxhv3/NPpLfLLBOSf8aAaXJkqNsavqbYibn
	i5n9+O2DIJNrhAyG3O9QZY5rrrQe4ajfCU847Tw58oSeo=
X-Received: by 2002:a05:7300:30c8:b0:383:71a:2b14 with SMTP id 5a478bee46e88-38a9a38e6dfmr9897327eec.10.1797858630929;
        Mon, 21 Dec 2026 05:10:30 -0800 (PST)
X-Received: by 2002:a05:7300:30c8:b0:383:71a:2b14 with SMTP id 5a478bee46e88-38a9a38e6dfmr9897235eec.10.1797858630222;
        Mon, 21 Dec 2026 05:10:30 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ad0c3f7e7sm1301970eec.15.2026.12.21.05.10.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:10:29 -0800 (PST)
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
Subject: [PATCH RFC v3 2/3] arm64: dts: qcom: nord-rrd: Enable ADSP1/2 remoteproc
Date: Mon, 21 Dec 2026 21:10:06 +0800
Message-ID: <20261221131007.639348-3-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221131007.639348-1-shengchao.guo@oss.qualcomm.com>
References: <20261221131007.639348-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-GUID: TZ0xK_j84-XBE0EPYugQudPyvcJKPQWe
X-Proofpoint-ORIG-GUID: TZ0xK_j84-XBE0EPYugQudPyvcJKPQWe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX3DAQXLZmfYjV
 yAFL89B4PEWG6bwd6ykHwpq2GkA3fTxrkv+DmZ/51HhyVO8aj2RH7fzttGKLaXEQ3a5GdaEZIPE
 d0GYnHodHRPtgLE6qvvEsBRg/La+l6A=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfXzANtJcRW68wt
 N9j7ms/e0RqNtq2i3H0+cVJ2fgJnOC1imVwrngC7Q1cILQSqlgTszfIBemf6AX2yYCOXURsXlii
 FqJWEJEBk+GtDKK/OkqZHZ+M6FylRJQ+GQqxDp/KP0KTd1Zog7rXIPkhL+V1uUO6Pw5g5oMm/yh
 fnr1jc+Xe9sNEdqsJ0oSecoR8Wry4WWVXg0WN5gAzMxi5AUDzdWnGdNMQRZO4aEvH75l5Xoiwdf
 t9/ZZWX2m0FcbKsZrYEutoXuZEFwpf0pu4iaaMJEePxuqH74hvmKqbdXXWClwEl+3NDrliC94Bc
 X3gbFePMc+1PYQTvKj32PLt7BdbOPb24bX2k4vQKnyd14EJBwlRGkBhBJVbSQ3RYBY84agOnFNF
 TsPrShK1W5VrgNwyBik2SyHNMai1Rv/ShlzhqJk2ZOQfbNLNH4GxHwLnVu2wVsMnleHzQge9mV8
 qKiG71M8SAOzoUAU6qg==
X-Authority-Analysis: v=2.4 cv=GqLXaU1C c=1 sm=1 tr=0 ts=6b292548 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=szzLRETWmFZf7GmZ5yAA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210031

Enable ADSP1 and ADSP2 remoteproc on the Nord RRD board.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-rrd.dts | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-rrd.dts b/arch/arm64/boot/dts/qcom/nord-rrd.dts
index 8606e8d17647..0edc7adae13e 100644
--- a/arch/arm64/boot/dts/qcom/nord-rrd.dts
+++ b/arch/arm64/boot/dts/qcom/nord-rrd.dts
@@ -802,6 +802,20 @@ &remoteproc_adsp {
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

