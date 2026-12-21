Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797826909;
	b=qbH4CeIS8YUUc7gknGGqRsBh/O+vEdX1skO8AYYp7mmMQ6Ja6x3RvpS6DAqNEehJcUC5
	 Z6zxy8jaxcpQy5avAiX9ZW2Z6RpqJCo82OU6MCnTtVmJ+owzafVO0wN/BRe7E1Ef5yuWN
	 jxut68mqZ2tQZiAfZ+IciRuIEy7Fe2cHHSP10wJcWmNpZwV486XVwFmDcmVVd2kNf3Qqm
	 P9n4eyQrdxQGZaIQPgWWk8peP6K6nAJL4s2G/rHX6yoeUwArg8Bho7x2rgHzcqqyQX/w8
	 5av2Y2JP2CDuUqIqN4uAVLxNN4rsEEbnHpvG7UuBJzSrkf8BlNxN1coR+WyEydQh+xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797826909;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jOBqatvgVJF5pQesN5mPcbccgjQZrBaQbTY9Ppvrg5w=;
	b=KMhm8ziivM34ZDeFEpchKMKGba59p70dA9+huiAkeUtGO4GLX1eZEYZsnjZAn1gn9hbT
	 tai6Bl9/vkkyEONam9rImCXiuD6GD+PWVSv7FH3DNdm0XcdQvhDFTS6vX1h3h0bOq9LUj
	 oU+t9ESSz+a/WF22Z8x1GZlO9WNJyeyCDdPg1KETRSckXLDWjVFCrYwicu3Ovqc8Pmgng
	 8rOar84cgCXFT71DJb2QTRibN/yRDHBsd80KpkccBgQRn4US6XQDnTyw6OerLQ3ultmEi
	 Q8z7eKaSY+x6W7kpirF5MlNk0qP9ObdVGSuiqlTYRfr3aMPUK7h8Ts7aq5v0C9sXk7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SH3D3doP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RO+TEUPz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5F72606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:21:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5F72606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SH3D3doP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RO+TEUPz
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL0v3051509814
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:21:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=jOBqatvgVJF
	5pQesN5mPcbccgjQZrBaQbTY9Ppvrg5w=; b=SH3D3doPfXngUviS4Aj3lmqpmEQ
	+PownxnNUnjzyofKj8GBpqG939V3v2DRXfNB92qK74jbAqcaueswBF6+10o86yJA
	qhGtWpezH5muXBvj5ru/L04DEOeFMC0IwOPgHgPn7idZumWbtD13B8AIKBrE0srT
	CebZjxP1Qd+fly5WbeBOwbWcdbGEnqpykwcrcu+7+9PdpVnMWiMoZy31U96IIYaW
	5WwvHO+rO04WDp90oFRQ6UxD1r7xqUOq/LlYRjb8p0xVxOMfFJ6k6ZTP4VPw8i/3
	uJEk8+EJUl3qVa57fewnMQdmQPKIEivJRnbo5hbKeIWIeFoCk8M2p1TT0fA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngvrvtfd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:21:48 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so5310457eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 20:21:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797826908; x=1798431708; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jOBqatvgVJF5pQesN5mPcbccgjQZrBaQbTY9Ppvrg5w=;
        b=RO+TEUPzgsHSxCNIKcZNsLGPLkdzW5BLRNy27GkHAZaFWQqsl2pARmZ8pFbtaabkfL
         vye3Iv5uzrGluNKMQgrCkGWYLxQ4b3t66WgK2xneWK0HfCqmHFr15PPJuH2vJAfaFm7V
         /7hFAbcaNh2ye5EFJ+0s59XxrX+L2LH9ZDh9flI1NWudFiKAAY2EEf+CLQMQmuNAkmY6
         YNC24tu8LTvLGb7ANPiDzVfTqhqxJYDx9Adf4/xykMglj/nOLSyfTpDqeqB01LCb+1bW
         Oge6GjOLzryjCnqWO6Q7uyCRMqTRn79Q9iX4iGQM+z3lwU2G+GoutefEAQvspfjkHgG2
         Fwow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797826908; x=1798431708;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jOBqatvgVJF5pQesN5mPcbccgjQZrBaQbTY9Ppvrg5w=;
        b=vz2yh5ZpIw5AUX1088SEgVFh1fyso/WgtVUxeXD1WoiN/OC62EF82hBqoguReXtb00
         VouP9zK5ve5fAH3NsUKrDfCxnAUnesysLNOeS1EJwUX/QhXFXFQcg9eATAU/ndJTkbdt
         9x+h1gpKnkg50LkuFd8X0A3IXoBrfNMSXoqBaL3j2zuHWd5KVapfhUWE5ls3QgBp1058
         eQICNQyW5R44aoFHpOKPl9kV1+4iIN+h6PU0B2vj1VBzH3eFMkQjfK8D8AbQdPXr1n86
         ia5jVxPJoaG0JsNQjYkRStb6t27W2AYMkRHZno83V+G2UiZVcT9tP1tdDNGvXw+j5khs
         bKtQ==
X-Forwarded-Encrypted: i=1; AL+hErEhkDKPD5Rtndn4zYjXrNBFhfd/sktsNCzsMmtwIey1drNaQlM8wleHeEQSmf35jwbz/D1M43z+5ld97FI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUpX9zkBIuYR5/KHrrRT0Xa97oB/OJt4gb1a4iTkYr31UcKlZ2
	VYagcolXSU+C/dqzytLiqzCS4VENqy7mH+WbxI8ZpJHuvYC00aV2c0v48u3nIkcRHtbIlMasy6h
	xetjPqsuXgMcAtupjU+YtluKBZGPl5vzojIHvWF5C/w6eN9Is7sV7TaF1E98q9qJcZoI=
X-Gm-Gg: AZFdTZet4kdXlOdelYL+syj+04IqTpRSvxA+HlywOnHUjEL6n1Ik3WZWtzjl9Bdkehd
	ABMZeA7C1pH+dCJCL/lWyRKbtxnt5JUX0caD9uxNvL6RUkutgtonDwfXPjkag/j19/AP0ejHi3k
	QVZND9wlfWshCz9CHa5WTQ3ufH41ueIpHpagH1YrsBzVwmiZhd62uiT3W/85/yUOvT0/2sq/H1r
	OCJzMwP3+GWznIvY+yshBD9rK9wXYBCNGIj3Z9IwQhsREbokuwhwbXj2iFDwdAB7LWG5DC2nKAY
	Fo1Y4lIr/LIHRZC5CkJPmQgPthcUErNzWvQmZAmDmoOrY31UtVxP8UM65GupoNvF8wntmKPSxU7
	mwVRBAiCF2fkILmxR+RUWgBr/Nu7c4MuqO6tAJYZOixn+3PomL/VvqlYrgFWY+wpnf7idr8j6Zt
	6xzBCLVfJtMrAuHjA3iAqGz5GGF9qlv/3Kg22BwwsK6CU=
X-Received: by 2002:a05:7300:50d:b0:38a:9316:a3c0 with SMTP id 5a478bee46e88-38a9a38f3c2mr9188880eec.20.1797826907585;
        Sun, 20 Dec 2026 20:21:47 -0800 (PST)
X-Received: by 2002:a05:7300:50d:b0:38a:9316:a3c0 with SMTP id 5a478bee46e88-38a9a38f3c2mr9188852eec.20.1797826907110;
        Sun, 20 Dec 2026 20:21:47 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm21753449eec.13.2026.12.20.20.21.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:21:46 -0800 (PST)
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
Subject: [PATCH RFC v2 2/3] arm64: dts: qcom: nord-rrd: Enable ADSP1/2 remoteproc
Date: Mon, 21 Dec 2026 12:21:21 +0800
Message-ID: <20261221042122.589741-3-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221042122.589741-1-shengchao.guo@oss.qualcomm.com>
References: <20261221042122.589741-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxMiBTYWx0ZWRfX49qMXBr5u1Pl
 go5/Dsb4uL45STU4l2sfLHz4Ly2uzMOTY3nP9q2qWIlAoFkYtXeZQ0/ITSAmLHWY4/p1tn8QNG4
 9gzqH+8w0rPeY0dWbFY+XQkGqHW5sWC5B+nwMAYYzUe/l9y1yxTbP0rxQpFGSvy9zzOI9vutQiT
 iGM3/Bty8zjATAMTZHuIwtZ3XbLFg1xiOvM312SW/FzjcPXe6JNeeqpfx/o8n97UC7ncJzwNgff
 TSMMC+JN1XHsVGq75ZRkVDbusr8SDhVCeWEt+KLpVhuDl5C7JEtFx/MBK/9CfwmGpVY6tHmgWro
 3m6aMO5B00/yMtushd2eCW4nk5P1i/UJiaI/UxMIekju/9YbsdFbSw7ktKM2uutMSMQS7JjUZS9
 PZoDxrQ3fdb8verGmv/n8U9PSAXY0dF9ZXKa0qfHH2chZWYR0n0XH7avnt0mJcIcCszYiq66vCz
 9O+/sejEodl0Ifb0ehA==
X-Proofpoint-GUID: L2K-TFrOZt11ECyZDoygtRd2Qvk6tSA6
X-Proofpoint-ORIG-GUID: L2K-TFrOZt11ECyZDoygtRd2Qvk6tSA6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxMiBTYWx0ZWRfX+i3hr5SGJM6P
 WSXBcfOPdWsS+a6WQkRY74y9paTx+rW5odN0gk9rJXoTjYYgpxbfd4HwOenDFmEm+tkWJnoMxs9
 RVSi2UjbaUNC29h60PZ4eJf1LKwwKDU=
X-Authority-Analysis: v=2.4 cv=FM2OVOos c=1 sm=1 tr=0 ts=6b28a95c cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=szzLRETWmFZf7GmZ5yAA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0 spamscore=0
 impostorscore=0 phishscore=0 malwarescore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210012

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

