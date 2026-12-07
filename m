Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666571;
	b=AXnabFpsHH9+aGNzrEj4nOrZ2xw+wwCs6SOOVMjVlfbxZp8hi4cS+6VjlHIKZYM9U+3H
	 RRfipVSjeKrNsD5//1EAIZ/+xT+psQkmDWAq3XLuhODP9BPAGGA9R9LiI19k7QMCVBYzH
	 rkwix4MHQ8czrfi+FnF8Uqj9FD2QVwJiISpEEcad2zEWWJ5pWU8s9bAeUhXWs0vc8cURz
	 pbxUlR4EIBclEGgjU7lCaeEgRa36h6H+ejpHtKFyo/H4C7+TYC/B+kholesVgAZkWBu1q
	 OBLd1+NQBHixlp2Og+1jrG0t0OuP5MCIyo2weOPrvSPxJNM6QVC/XKaBce0jOh19IRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666571;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Kb5hpyO/BPkXwNZWQVqxug0JLhbtIW6bxBb2G8QZUXw=;
	b=bFXN6KqJGiARNz6ecGFRLGN5IGH4yfB52h6S52J7Z+lR22P7idOk1tTHr3rD5qj28OgF
	 nutHOX0nrU52qs59ki47G/3vVeysPmUddpoTx4gaX/YXcmPovfu55wAlCM5VjvLcEnbXa
	 SkJY9iAvZq5MyGJxxd3nTzvWI3idRwpPP+HsPigwpdttjnRD0YEJeyEebSaw8uzdYlFdQ
	 8M2ORR51EDCrnGV1H44GZp0Uk8rp2O7rbMggw/irjhzbwP1I0ekAsVn8dkzhtYJ7wAi4U
	 u3nbjYUFdjMzbiVsGEpUC5pnQMlNHxsaZbT08JWUIV88N7IWmDEEuUI0iK7nyFE4Ilw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MpAA+BKy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TFe014wQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2020606A693
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:02:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2020606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MpAA+BKy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TFe014wQ
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GV80o2226280
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 18:02:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Kb5hpyO/BPkXwNZWQVqxug0JLhbtIW6bxBb2G8QZUXw=; b=MpAA+BKypyO20kPr
	sKHIj2zGLebfNRLFrsJHyc6LxvbUrt5Tm8c0hRkv3q5V8cdq8eJ1yzkUfFeNk+R5
	US//8DTq5r7r2AQHSqYyuj63StlBx0i7e4HHbU84uhUDTNe67GF0cGex5VPFYfKM
	yBauWtnbnWqOBiSSto5iPk8w1wAvduItWQN7/89QYNx2oiLlkSb1ktvlBmWjfh1t
	B7zuswGy2vr0dPUah2f4lNHCo8qCF2aj0Dod2V7ROg5E62HnT7PRL+TLa/NngU3A
	MaFvIyS3nPqp+Znhq8bwAIwSYUvTL03GzHprEHdU7qO2n0I7AIcDzGMGBCxMlfm5
	IVJcqA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw9vsc7p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 18:02:49 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b41e8c1ac0so5622058a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:02:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796666569; x=1797271369; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kb5hpyO/BPkXwNZWQVqxug0JLhbtIW6bxBb2G8QZUXw=;
        b=TFe014wQx30LNouzKa7px05vrwZxHkZk4hLgv2FYlfiWzGnWR1+pRrqt6hlCVgOgjc
         KeO42ks/fkEB+X3Jwnku9eC5xBhYQu2YHvCMnuldZtorVy1PqKAp1hozrqPZOenK6MR5
         eMyY1P5x9eYf6MosycH/Zzg0bBmKaq2ZlntVDlU0+WWsCyXJCWAxexrHcSht7eGKwkVz
         o+U9j44HZVtdENcIoUd9h+6UenXLy+Av++RrSZhCrAGygUqzzwUCXUUtC/8/rb59ANoM
         Ltlt4Zqnd04XXFUUvW47v/4oe9UbS1op43dnYaaMLA7W5jUxFkTUCAt9dA62N6WO00Uw
         NpFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796666569; x=1797271369;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kb5hpyO/BPkXwNZWQVqxug0JLhbtIW6bxBb2G8QZUXw=;
        b=nE9kxgRyGuOtWvX61XrwR6nhtPHo6qxDaLftGzYCXi4LkrI5pS20xj9gS3xkWxpKtc
         YCFPyqirfP5C5G85Nm8LTbNLB8FnLzVD5y6Xz4zRyyF2Zgs5FgJrIMiLgnx+igGruxt2
         rT1tq6oJ570Yyrx9IUK1VpOpHurwbVTWFuIxHfh60feC7+KR6N7QoosNKMTH2HpJr0he
         X0anIxBpd6H2HO4x1rrDlmsyLlbJqViPb5gHYhqldZ51RfTOuAzalf12z+oV9YIgMX32
         yzFjZOhQjGPOx0QKt2AdUntTJhrrgOO3bLd8X5X3yUtS+1hrruoo8KxxTarRi1/fs8lW
         Xuzg==
X-Forwarded-Encrypted: i=1; AL+hErHD2y2S8UqkZPm+4HVms1ALp2RWJCTrbGMJA3i3NCdK/Bt491kzfZAqY+dy4w5GHwNf4bSAw8l5QDdKAug=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRIfaAC/QhuzKI/tA83VDXOgwV/CmlUa1lHeOIlyL3AUvF4IH4
	JipA1vI0Uf1gS1cLzN3QHaqL5AKmGl1XQsuuGnRKRAD29wT5NkpSyInYjGf3Idufp6BPuFfE6B1
	ZZTn4IUJL3uXc1+/62fwl1/1fFpOqSoWUDeDlJ+GZJnCx+pq0hZJMUH2DnJcz6tv7J6M=
X-Gm-Gg: AZFdTZdjKcaC0qHQwv3TTftSYolF1QVY9mOxW4ifwl9luIdjkhawvQt9JL2882YPdfk
	77tqF0iHFSDtUot9HwAyGEPcEnLr6FcNGNkrpMvQSeBKOxNmZ20Prj6OHdgaJRlui72rC4SecOk
	IW8nXUQOI6PibIsHJZxniDVpc3UNUVl13DAOztnzG5cJaFJ8DcdbZlCpwc0xjY7MwwezlFHCHj5
	waIyvtFt/c/8bgsgHBxPsxdg5t9tK12/nsrK4GR13xPYpUU7IOUR4QCWqqB4Aa39Wa8JbMvoPrK
	A7/j4FQ8+03vEe5kDJkxjUtvmsg5gkj3SMlSrzCwA61g02nV+ZoqEFalPpezoujNHu1KfI80cdg
	5LFJLuPDBH0nOnH1EgColNoM4t2CeEsRDXg+LUAgFgGeXZJcF3uSIqBFcCygjGIH+4QC//V9NEU
	fMQj49kZXEbg==
X-Received: by 2002:a17:90b:580b:b0:3ac:95d7:2fa5 with SMTP id 98e67ed59e1d1-3b5e0695f7emr10682041a91.44.1796666568844;
        Mon, 07 Dec 2026 10:02:48 -0800 (PST)
X-Received: by 2002:a17:90b:580b:b0:3ac:95d7:2fa5 with SMTP id 98e67ed59e1d1-3b5e0695f7emr10682015a91.44.1796666568364;
        Mon, 07 Dec 2026 10:02:48 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd40701sm314690a91.11.2026.12.07.10.02.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:02:47 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 23:31:45 +0530
Subject: [PATCH v9 7/9] ASoC: dt-bindings: qcom: Add Maili LPASS macro
 codecs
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
Message-Id: <20261207-add_shikra_support-v9-7-0de030b0b6d0@oss.qualcomm.com>
References: <20261207-add_shikra_support-v9-0-0de030b0b6d0@oss.qualcomm.com>
In-Reply-To: <20261207-add_shikra_support-v9-0-0de030b0b6d0@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>, Krzysztof Kozlowski <krzk@kernel.org>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796666524; l=3075;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=cBaR7V5ASJqHizccNRAHhu412fX3BksgkBmnut+5zdI=;
 b=zGqmWGDdrOmeS3xwVDWjJMsaVqlTm/XL88G2IE/QnyTN5g8c8Zfii02NI5gtukrLyNHnzl8s9
 Fv3OXAlCdAtDO7KphkbPgvOZqqqH+09XWXMmUwoQ5FUcYlqRxaAuIgw
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Authority-Analysis: v=2.4 cv=bd7+w+PB c=1 sm=1 tr=0 ts=6b16f4c9 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=ZHC3FEcZ_ob5qnZy4yQA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2MSBTYWx0ZWRfX3XUAwrLRfkk4
 2kjYzAnxr4TPophOo3OAM0hrBjcjXE4EP1+OmglUMgGBx7KcuzP+7Oh5qa1+KqSC/zxWdpEkN3c
 l8OIRJi7RCOB8dEOgK5PyXJCpmgQ8HqoavoVhpTyJqLtOPjzNwLOOWRFjYaGuCPouOQVzgFlxU5
 jPEDoNFeOnapKyHsBv9CJe61YjwEWHu/w+cNqzjAJqpJoDskyRWxtW9KGB4Tv+uaq2eMDjeDSW5
 x0DKoKPSPmw0x9G2SNCEhlN/dlre1ON+PgBIOQWTef2iWiX3uMB9RDcjHv5yjA4fZ17XbLfAsz2
 L6fOMEjSO1QPeFReeZyzXOo7WSDmcUMjY651IF36qyOzFwC2sis0+ouMgbjzfPcFyUvchXEMPEg
 IusguzziMomvxQ5XhTqpU7ye+lN+sQO7OdkIFiY952TMd+pxyohrUlpgJAZrKEfUC+s05Ql0po7
 4b3DGbYZ4JCnCXDvsPQ==
X-Proofpoint-GUID: -gu33TF4hXnpcu3YMNnMH2ikHrs2WzII
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2MSBTYWx0ZWRfX04y95pb6IKmC
 PBeKafOoLXNV5a6DABnJtLgcPI9bqsRwex1FiZvhbKQUKssotJBv9oMJNrdGeho/IUCDd7Vs7My
 CePd+LGujwpOh9C2W+N8dQPhWbCv254=
X-Proofpoint-ORIG-GUID: -gu33TF4hXnpcu3YMNnMH2ikHrs2WzII
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 lowpriorityscore=0
 impostorscore=0 bulkscore=0 spamscore=0 clxscore=1015 malwarescore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070061

From: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>

Add compatibles for the RX, TX and VA macro codecs found in the Low
Power Audio SubSystem (LPASS) of the Qualcomm Maili SoC.

The Maili RX, TX and VA macros are identical to their Hawi counterparts,
so document them with the corresponding Hawi compatible as fallback.

Signed-off-by: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Reviewed-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml | 4 ++++
 Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml | 4 ++++
 Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml | 4 ++++
 3 files changed, 12 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml
index 17fa54799d7b..44e3cde055d8 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml
@@ -21,6 +21,10 @@ properties:
           - qcom,sm8450-lpass-rx-macro
           - qcom,sm8550-lpass-rx-macro
           - qcom,sc8280xp-lpass-rx-macro
+      - items:
+          - enum:
+              - qcom,maili-lpass-rx-macro
+          - const: qcom,hawi-lpass-rx-macro
       - items:
           - const: qcom,sm8350-lpass-rx-macro
           - const: qcom,sm8250-lpass-rx-macro
diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml
index 77323fc2227e..666741e5869e 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml
@@ -20,6 +20,10 @@ properties:
           - qcom,sm8450-lpass-tx-macro
           - qcom,sm8550-lpass-tx-macro
           - qcom,sc8280xp-lpass-tx-macro
+      - items:
+          - enum:
+              - qcom,maili-lpass-tx-macro
+          - const: qcom,hawi-lpass-tx-macro
       - items:
           - const: qcom,sm8350-lpass-tx-macro
           - const: qcom,sm8450-lpass-tx-macro
diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml
index 373b1a0c9066..40c6f16db008 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml
@@ -21,6 +21,10 @@ properties:
           - qcom,sm8450-lpass-va-macro
           - qcom,sm8550-lpass-va-macro
           - qcom,sc8280xp-lpass-va-macro
+      - items:
+          - enum:
+              - qcom,maili-lpass-va-macro
+          - const: qcom,hawi-lpass-va-macro
       - items:
           - const: qcom,sm8350-lpass-va-macro
           - const: qcom,sc7280-lpass-va-macro

-- 
2.34.1

