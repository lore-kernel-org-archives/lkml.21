Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225254;
	b=t5B22/GBXjFl8TcuNR1R6cfA8fvON9UIZDu5Pwn83WKJ+X76vHSMhNTZDF3Z55lfHJTC
	 WgxRzYibQJ/ZhRaqu5pB6rFJdzpBDmxhwJk9jgirVsKNSld57aQryqzn3t4ZIeXZ4GFiU
	 HmsTclmnPA2t6HcwchSW2w4DxS+/o4T/7mIwIbzszRsAnjtpygosFzjPQfjySpd6TBjHj
	 Gn20XzhkB3GRMKkegx1S6KoJQ/7DaHLzkQDjkqMyiAnAZ78iROe7gYjkokaFLKAANp/Rg
	 aZPMkfVK3iB2V2UwcUZwzkKjCDAenuhT6vM8JWqi3iO2jV9mO/+4o92SmrDO0QSywNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225254;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lmerqtetNBmZLj3/YIVcSPliubeelNN+kBnNmkXxn/8=;
	b=nMGHWu2tTN53hnODs9miqk5FQ+/Mio2chjDRoq1L3RqxK9L/1q6vkCx779Uj2Ei+NCX7
	 PeiJB/GpWEcMeqmIp0PlBcdJaOLRU1J6h7cPXapJt/EdaEN1ZBNR40bJzF9/Mn7WRbkV0
	 O5SC07UQyLvu0Y8j7LvCyV9nKi7aYFpWgzI9Axfq1sHF13uDZTxTS2JdQLwyzD33rvEyf
	 ahtW0QnAg6dn8EboNOgGubLTFFD/tm2q2F4+RApqN/643ZOp2CsT/aoiku/ciy1MLwsMe
	 360NDlgvdrJxpNKIDADhZmjzFS9gPoz0cn7fBzhsyueZoQCPEpO+JOjOg1eJxKIqp1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kfQlt20A;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jTcvjIU1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D810E606A330
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 15:27:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D810E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kfQlt20A;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jTcvjIU1
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQORA670276
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 15:27:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lmerqtetNBmZLj3/YIVcSPliubeelNN+kBnNmkXxn/8=; b=kfQlt20Ah1OFxCEb
	ajY3nQ8T19jMwNt3+LPYXpxiCG67xq7Nw5Gnreq3tQbGJNG796eyHK/Ok5l2JBnD
	O/Meh7AKsrfervR1g0SId9HP91aXfH1HVzAJwcZnEWyDW8DwinMKJ7+hbxZeTjOw
	EiNtXfFGLuOut19uu7xcVd85ttHYXTm6qCh4bEfnuEAKenILYhP5UirSZeCKPEho
	hI0GfuPbs8dsybOHxBuQTaKgZMwmriSrFGyivIHOw0d8wGKtGfshC9uPesC42VAD
	ssRZYJfHEiP6MteZSrNjx2Y2CcD0Cao6mZX+zkeyvfX5JBuf3UfMq1dUOdZEiqbB
	yzHItg==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jak3y0tvm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 15:27:32 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5ec3e192929so3191235e0c.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 07:27:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796225252; x=1796830052; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lmerqtetNBmZLj3/YIVcSPliubeelNN+kBnNmkXxn/8=;
        b=jTcvjIU1JsfdF9a7puZAEsH4JSZlJOd8cSpPhlXAE+44zZcKpx1PgHc4n3BbZ4mjU6
         95t7fw387lt0aEuLy6ZQ4Fo1hyh/lanm+2U9/fdGdt9xCrtz15ql1B8sCupNjPT6k1fn
         Bvn3PG6r69JpkTJueIieXoVtQn29Sg/TABsQyKlvVOYhYRYzEcVnytPkF575zALcaJdJ
         nkp1aN4HtlwsDTJnw0Oz9sxfELINLFcdCwH8uwapIkGCLKe65Wi0olrkbxzs1qrfEKnk
         yWLLPqf/CW0VDsVxEqyJkPSRp4JsIZdChO4S1nGxkNcCY4dLvCpoE6/fn+KVX7Hj1Xae
         f0EA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796225252; x=1796830052;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lmerqtetNBmZLj3/YIVcSPliubeelNN+kBnNmkXxn/8=;
        b=TfQzBK3NNWt6oXCQGjqymL7OyqV0dy1+Moflem6S/r2AbixMy2+dLlASXcPzwNqv3r
         3DHhihYjZ4Yf2/GT0iv5F1pocLKHddpEqBJ7RBrYhYvzIbHw23Deh+lWokOxJSbAni7R
         AZ2zbbQVLD/Mlf+Xz17a+c/YZG3uN14HNBmCJGzGHMy8Zzf3sWNCLPAAlDyVqpl62VmX
         yxVDGRQ7g8WBBQCXl3zBDi0LdF7sBbjiNSXtZkoXp1eVptg5gIkISpTGZQNSR+9QSPid
         qX/xyB7ZCX+jT9/IRDcSzbT3VMdbLoVy/0JRo8yL77QIwoxUU2DW2Gx12Qm5sV10rOTE
         XL6A==
X-Forwarded-Encrypted: i=1; AL+hErFZyQQJKjxTYGEuAHgKEgJXjq9AdqiENTnO32iH/2N9uXm3RmHVR+O48wOh+xFM8y+aPjoRs/yqcXr4Gh4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9GkM+IppwDcXLDXr31OWk8GICOgODuxPtNUaxyueAcH2KQYx8R
	bne1ySs4obzZ/SXBPSGIwpYhxRE4Guz+Ew1P6zsRxr/tsQWArzqcd0PV+67eYUlgswjdxZVhJ+2
	v9Otiu6fw7GA3/ALs1BXG2csG//qty0r8yeN2qffnFnmveel8m+hC0OWR02fkvjq1kRw=
X-Gm-Gg: AZFdTZcsrdy5Cm3rShvoY3Ut6e6y7hWywgkju6w/4Zx1bbKttNSz0pgZTosLQVldUBZ
	xlBNIc5tLL4I13p1bYzhoVDatEQwtoBfILSnwi1mN/xjZ2lTZbO/Vm0y+iMFS1yZr6mwYVr5/1E
	FYaeIXf14twuqLCyDBeMw1N0kc3neebklQVQrMw7T6TaoKBgxRLV6sZY5M9e+tc2OJaAvZwK45W
	xwHhriszjGH9TnDJk149vF5UisCOAb7rZAOtsBqBVGNtmggVANu4DpGhTOm34cYjASxL9VZBiRW
	Cq2txAf3pbVedcwbRzzQw79nvqE1G3bOMXezqmnShqog/GpUGL1C2znmBf71tsCH08lVOzrExNW
	piivNYm5FUPXRY+jy+2qVu+Rk/od4i/ARgA1jfVmrxqVbB02nvgQmewAcdW3mqOmidLZx/YjbqV
	hoy+oSe4SUfabpDb4kds0/sYsbVyAFJZM2PfOavh9i73wktrGOpjzSCug2pZrYbnQ=
X-Received: by 2002:a05:6122:4219:b0:5ee:3fae:39a0 with SMTP id 71dfb90a1353d-5ee8af5f419mr26589411e0c.20.1796225252147;
        Wed, 02 Dec 2026 07:27:32 -0800 (PST)
X-Received: by 2002:a05:6122:4219:b0:5ee:3fae:39a0 with SMTP id 71dfb90a1353d-5ee8af5f419mr26589384e0c.20.1796225251720;
        Wed, 02 Dec 2026 07:27:31 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8849e598sm1127158705e9.8.2026.12.02.07.27.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:27:30 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 16:27:22 +0100
Subject: [PATCH v2 1/6] dt-bindings: arm: qcom-soc: add Seca to Qualcomm
 SoC names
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
Message-Id: <20261202-seca-base-dts-v2-1-43d1951f68e7@oss.qualcomm.com>
References: <20261202-seca-base-dts-v2-0-43d1951f68e7@oss.qualcomm.com>
In-Reply-To: <20261202-seca-base-dts-v2-0-43d1951f68e7@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1726;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=pJ4sK3rzygUg3kgr19u8xu+pdljWPszJL93A9DJMY9M=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrEDjf2xiNZqhez1r/I2MnHz3r78nFn4T24fLSO
 Xa/p41FTraJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxA43wAKCRAFnS7L/zaE
 w65TD/4krElkA3AbPhnQCT2YWdCGtGuVLhfgpx3wdxJUP2TTVE2UofFflhB67BaDgQBf0O0gedR
 7K5Q51OfKTuDG+mrAQNp4U17e4vGnrg75iR1JCR75aEf/hmn3tR+BqM5dz1rzpNS/4Fx8cr0ASP
 LQSrBBHWjCWmDOkftLhcf8s1/JqD6ow4EUt9OYlvaMcDJHkKGypn2ROMumZxH3Hl+E8WS2H8d7g
 g+iskDkaKReq0EPdHnVl7oyMIuTF2/ljEk5nt+4a85REuf0KaprP/NT+jpNWjUbTYpQz9xqScAP
 AvYQ36xqo/ucU1Ra69Mm86hBBQSAMo3I/vvfYJpKyuzc6NuWP+XX6kbgvP7/s1kV38Wv1YYgbac
 ebaF/nkjecAkS6YzULpbxIyR+bFh1PHZri3UPlqoK6xUhzLOlzZH+pq71JsTBgXzxgkbCzbDXHF
 NTBhHDn34MVMFdyjVTex8ztLnhrMbTegBG8q3KUo+KYy40Vg33YDA1soicuqJqi36Mmll+r+mKX
 pWy/Z8mj0GjQEQCKMeKKeTOQyY4x8A6rfL53+XD+a1biXPJTY2WP6JX1+I2GOJvlrgUXzkiaCgn
 3Kxc11SRLrGiFYO7rYbkiSky3O60AP3IU/taiN3PeA8LcnK23EQ6Do+2u5nTM5PzWuUCY2jz8RR
 QePyV8YqVgEnmZQ==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: dKxUqaX8kYPY3xDb4U1n6fK6XqJm1Fc8
X-Authority-Analysis: v=2.4 cv=NPdAaE6g c=1 sm=1 tr=0 ts=6b1038e4 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=8l8wDyWti4VYtbCNNUgA:9 a=QEXdDO2ut3YA:10 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MSBTYWx0ZWRfX52/soYWSQ1fI
 GZclcHeMRBQ8EFsjMSVJ1EMcfCDqKwtk5Zv8DnNGwWeS5wKFxzz+RttefbMXcPMHb6yAdnrjiwB
 /IZant+egeLULGkS3272K9J9c/VB1jgdFrPE0nrrMpPuIGdC5fJ3xdoCO2IZ82wrzCMV9yWW6NO
 V8bPlX3c3CrV1hVjXk95V5tO1U9vKU0RjZsSL5bpJi2k3vKvNC1hjYPG449FqTJLpcs4STveq0K
 e01Ou93+S5+gsbldrzbnIbLXuRph44QvfWoKFCrm2N8wGg/3L9e9csmnz0Pug9b4abRd5uXH36c
 qwXI+QyrHBgCTv/rhs8JVSx509YO+HrxYyiEefuArOxqa6XNbnJrhf9yViqlTJozw1OgIKkMO3O
 XalPxQvp0XLYB2bAf7Tg7vmt4618AvxAvjhOi2ZNvSuHdqnllGOrLV845CXgX0vR/4+Tvkln6db
 rlsB3swqDr+/misqXMw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MSBTYWx0ZWRfX4LbKbwgFkmNI
 FQbPzENvCERIF13vifNSmOlW2j2TlnEq0i1ZUaV2NkS7UhFzHyB5fFs1phPa2wDdKu5STf2zzMF
 mKf0A0mfsJdydtcDhQOHppb7ZefVxWM=
X-Proofpoint-GUID: dKxUqaX8kYPY3xDb4U1n6fK6XqJm1Fc8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 clxscore=1015 malwarescore=0 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020061

From: Yadu M G <yadu.mg@oss.qualcomm.com>

Add the Qualcomm Seca SoC to the codename patterns, so that qcom,seca-*
compatibles are checked against the SoC naming convention.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/qcom-soc.yaml | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/arm/qcom-soc.yaml b/Documentation/devicetree/bindings/arm/qcom-soc.yaml
index 179aadc86a9f02c5e5be624bd77ad8161364ef62..d6032309e18548e0137994b3245a484f479ebc1d 100644
--- a/Documentation/devicetree/bindings/arm/qcom-soc.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom-soc.yaml
@@ -30,7 +30,7 @@ select:
       contains:
         oneOf:
           - pattern: "^qcom,.*(apq|ipq|mdm|msm|qcm|qcs|q[dr]u|sa|sar|sc|sd[amx]|sm|x1[ep])[0-9]+.*$"
-          - pattern: "^qcom,.*(eliza|kaanapali|kuno|glymur|hawi|mahua|maili|milos|nord|shikra).*$"
+          - pattern: "^qcom,.*(eliza|kaanapali|kuno|glymur|hawi|mahua|maili|milos|nord|seca|shikra).*$"
   required:
     - compatible
 
@@ -42,7 +42,7 @@ properties:
         - pattern: "^qcom,(apq|ipq|mdm|msm|qcm|qcs|q[dr]u|sa|sc|sd[amx]|sm|x1[ep])[0-9]+(pro)?-.*$"
         - pattern: "^qcom,sar[0-9]+[a-z]?-.*$"
         - pattern: "^qcom,(sa|sc)8[0-9]+[a-z][a-z]?-.*$"
-        - pattern: "^qcom,(eliza|kaanapali|kuno|glymur|hawi|mahua|maili|milos|nord|shikra)-.+$"
+        - pattern: "^qcom,(eliza|kaanapali|kuno|glymur|hawi|mahua|maili|milos|nord|seca|shikra)-.+$"
 
         # Legacy namings - variations of existing patterns/compatibles are OK,
         # but do not add completely new entries to these:

-- 
2.47.3

