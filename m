Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522772;
	b=R7+ZHceC27qqcQEz3y234elX0NNILxtlkp1GhC+/hABbY4cOoxQKdSP0ec1KMu0cI1R2
	 YtgZmnE7ZvbMg5bEcchAziGTz0NF45ltIRjVt0y6eSoU5Uv6UPqKlUn9nmkPn3ugSBVgs
	 l9kNCQQxxjiAEliBB4tGgof72ikAa/3YBQLpOwCVVewhd7OfmuNN43PqPUVra/MMbrsV9
	 MPJIHwVXUVQsRuxMA7EgN/yArdOuQ5AIi/4TljW2NJEYrKWnSE02LQLXknvLh5SFxefiP
	 oddGTw5AS7iRYz1QQo6CImigTJrHmDQ9RwESTAHvQhx1cYAgw/UE7IVrVu1Wt1hbGtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522772;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=x6THwALnngV4LwNESo3q6oPJV8aEBTPkzlpGzOcLODE=;
	b=KSTXXzDBuoJC1qxiydYKT7g3SU5nGWpb6FD0L0AXJnsNAsbLroOTO4ki+uE97vojqdeV
	 nuxeqF25KFPyvxvLYM9bgzfZHDKYxMhBb1QvGRZUzUmkKG+5bjZl4TbP5NpVBmkqb5Gjy
	 qmlLjQbzo+pYHStHmtPjafCXwfbCrVcAo1VITjqmbEv26X31y7bOKLdiL6//nou6p6iul
	 /sLotx6AtOYyZ6HVJ0ezJXtjQtN2moofsl6JEdQK7VwoASbXXkW+Hm41UKPylmSNmLnXu
	 BvHmRCutmUemj+In8VlbN/ZyQutgPpV5/zNXjyak61ygdlrGSYCJzg0jm7GLzWpzgCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="REQDS0v/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JHhrRoc4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08818606A681
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:52:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08818606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=REQDS0v/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JHhrRoc4
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFcug13863455
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:52:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	x6THwALnngV4LwNESo3q6oPJV8aEBTPkzlpGzOcLODE=; b=REQDS0v/RSG8GKnw
	Xpu1Y7Ua8/ML4hMEv4U2dUOD14gCO73og84OR5xvpcEvXVW7/sU0Dyc+ozMG5naZ
	CwHVBlp/F8uMlHgI79iVElBk8nDcGEtym9mFPBBl+1L6AHeH+vNs0JRxEH/6DnkI
	5K3tlxSV6FwS5Nrg24w7pfC58//NxIGGrCa0M0I07D9uu+YA9wrbbmqQIKGRcaIQ
	R9nC5eImRympbe/Yn4xCuZwez6WQF/MnuCCkdAjA6/l1SXfeCU89Zg6YQzVtEueY
	RHjKJ2YrctyJcQLRG5uCiMaxflMUYBwlVMRMU1YwyTbzieoDdCf/h4oFMpA4Rxnw
	KStzAw==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmhq689x2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:52:49 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f039529bc2so366081e0c.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:52:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797522769; x=1798127569; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x6THwALnngV4LwNESo3q6oPJV8aEBTPkzlpGzOcLODE=;
        b=JHhrRoc4jnrA0YP8EYVQpxkOGO7TP8wNcj4Ygam7bV3n+6XQb8trC7oODRSD0Ekpwb
         00pf8/i0wITTf1yoQhxVhjCmhKdHn0qG+DoElpyJAOTfV2Rrnm4qG/waf2J9XZjQNZgB
         DHithHV2HpXlO5GArJhMze4s4yL62v+t+JbDItaNMS4wY19ZYPLKI2lTPJLFU8tI6z9X
         CkGLW6Ahbd5gPCtu/wDeHHxmGfz6Q0qcAfpCDzD/GZjvW1US4GRfsTG4d/SRoBMriIlm
         CBHwUgUZRHNNgI4mBlw/K+zM+5XKCImCAP7aqX6aWeYIOhFJSBfbdElmnxLzRWaeqCwE
         t1Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797522769; x=1798127569;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x6THwALnngV4LwNESo3q6oPJV8aEBTPkzlpGzOcLODE=;
        b=KR+/1chP15hMkxvWjzPVequuqBsY8Q6h2x25Nzkq5aJ9i7VObzxZUSFJba+vR7BEyY
         uqO05bYL7qlM+atGP1XNtwDRdYCn4J4DYPzj+bG+JwJnSn9NeHfOFpGndLXCunr9V08H
         GmrOMSr+daLMxAat0GoRMusH5ylqkzWQswCDt9nJLIOu3yAtAy/PBR6rTH+XsImJ1cQd
         vkt8bOFSzUYaraTLmHHjKxrnxt+FxedMyZ40oRzEesRtamroQSx5tPr/FgiUX/fNfNbh
         Pyb7xVVgPdoTUWpEJK5HZaipGtFgWNM8PNdK8CAJmKIVKf3+2Wm3KQIhNPrCgBfouHWs
         NDKg==
X-Forwarded-Encrypted: i=1; AL+hErH8Irx47kqbK8ReMRfK9x+1eBIzzuH7UIQY1tanGd/DacaAy0hrQKqH0d8ixbIx1k/dUOc7zIG8HbKk4jA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvZbA2OTXaO/me6ex08R7gScAWfliqYmsCxhV0wbOeSEa9osgm
	YPw72SVux7/ddsAJSBmXunf6PWEPfCaNlXLqx9+5SjpAuts3vR4mQYN24UjGhjmAL7dAX4wMhMu
	cufR84BnAzrnqH6XiHpBdTzqGqe9jUxRcVmNNppETVXC4u5cl/im6rjYj/indmqm5ZSw=
X-Gm-Gg: AZFdTZf4YabtVmGmDiYucuMY//sjBNN5YAiXlkOwiGdjmTfJX/omNjh15ieN/IqzQot
	DJlb3k1kUAViaw9WMRvFWoM+jlaYTn5tNKJt2WQ1LbWVaiJZpJtvgQZ9TxU1eVm6ovQzaBvGTNO
	QVUXohJJek33ljc/VGKZl/aa361Iu326ZQSOztkz9yM231aNseZkK4cTNXJJbHDlhPx5dWLVEoU
	DWkwAJvEf8QwOmJ5A2Ifm8GcyNQ2LcDaxDZNpWWxxwEJ0AuXofK6uhe8fT4XmJJFtnec3/p8ZQY
	ILd0hynYvMHWtrTQD1aJwNX3Gel8dXec/lIzjeIpJov2dcgSfxvsDNUsDSNoqWBIiWblXXFX2qL
	Ha1NOkrNUIQ9H3H/0sIcmQ28C+vRvftNkCjqRMk6lnqRaxrGiasoLEJisFueBwhYUPiAC++koKp
	eh5C4Jpw8A6tEehfh46uCnnAIu3upeCSKlk/e+oKYfoWBtlZAwQ4Jcv5K4hcR+MMs0YbdZQc0Fm
	g==
X-Received: by 2002:a05:6122:6602:b0:5f0:3a4c:dc2b with SMTP id 71dfb90a1353d-5f1bfb4b8f2mr1005618e0c.9.1797522769263;
        Thu, 17 Dec 2026 07:52:49 -0800 (PST)
X-Received: by 2002:a05:6122:6602:b0:5f0:3a4c:dc2b with SMTP id 71dfb90a1353d-5f1bfb4b8f2mr1005591e0c.9.1797522768787;
        Thu, 17 Dec 2026 07:52:48 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41d11dsm16432468f8f.44.2026.12.17.07.52.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:52:47 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 16:52:41 +0100
Subject: [PATCH v2 1/5] dt-bindings: clock: qcom,nord-gcc: describe the CX
 power domain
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
Message-Id: <20261217-seca-gcc-segcc-v2-1-09f0e80870ed@oss.qualcomm.com>
References: <20261217-seca-gcc-segcc-v2-0-09f0e80870ed@oss.qualcomm.com>
In-Reply-To: <20261217-seca-gcc-segcc-v2-0-09f0e80870ed@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        netdev@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1344;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=YEL6RNIKOAkeacUV/4c/TcY3Y5OG3McwU6DFXJyuTWc=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrJAVLjJjfz9JRCSIgmNELHTeHsD7QIiSZwfEsR
 lk9aJNHA5iJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayQFSwAKCRAFnS7L/zaE
 w2BCEAC8v+KPuvV6YzMBFGMcHYT/1GOEAoVBfId+DrWI9bmFGgysiG+3OV7nhXT5Vg0MHzTm6nq
 JWii1kGtTgqzPr0oKfm0R8tqS8aRPKz9OUdIn9gPibZ4RVlnvC0oJtpUuY2g0esrE76PdA5/7kx
 f6VJVl/7cs40VMO/lsG9tcMgor8jP813e2oojQGedPgrbHMKQ0mh6UWB4kbYpkUTDik9DOexnU3
 2aYG1iVqNLoF3xG5tNetugjhcX9Tqf7Fkq6/ZtHCSYRRnCTmXZByv5AwwefBJohNjNzfUJvRKdz
 vmdaxpeINI8wN1ZOP42ZmTl6Y6F3UMq2tx6YcorS+/c8lwMDf3IR5HKipXS+oKezK9dtd3x1zO5
 gPr33TWQ39GqWDC6X//GukpjiJ7c29YaIO4+nsVX9BsfFxWuAZCHTGz1SeRedOGu+wKlE0oXKNi
 rfqSuWjakuJAx5/tNyqoOByqMnMwNCh6FOb+pG+wG/FtUQZxHEXW2gb63TDATIL1PNxofEz62eN
 MLrIkHXlGZL1JkvhvkIkCa7oJbU0lup5AyA1XN9Fx3jIEdj35KrfRwH9vDE5mR/yVqkb2IMIm54
 kHGA5lEjy4wbTRDqKd9tcH9p/+dTY5wYatrz0/byT8cxTlqbsUb5W8kvf0Dq1UJzV0jM39iLr6K
 koef+uSYI3p1fNw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2MyBTYWx0ZWRfXwIuulsXhHuem
 VynpF+L/rh17jdZSfo5mrg6OOiYO5yS7MFcw2iHPu18Xir7dcCt1SaQu135dpi3gh5B3ynlp85g
 1RY3cPF+YTe1iGBF2f+6vdztbuktYiD6dn1rUT6LWkX7j+/CuuJw00VQ4FuC2nUMsa56xaj7uZ8
 zQb/zs2GQsB53LwFxP0OqRTwkALjanMlj7UYRN1W60sxJxvkEQasiY2yYYO82a0gauBDHWxCIBu
 cqe0Ej0MZUG/6FG1JgfbSZdXqAO3D0cEdxR3jAJTiOxd7MjLo4x0ACzbjEFBOTP1egEk133Mg1U
 zB476apVu2Yb3SeNL1x8HDpohHq5JlBDDdZXtcsFBtWPF609HoqEDbkmf+kFMBiCif+TPWAv1f/
 Cg7YFf01Ny7DSpy4zWJu7EdGzJt4oGIJoU3UniDrGaEMRGbYaZMFKJHnmtyyFh71la8hL711T/t
 jAk2Ju3NSf7xktiiE8w==
X-Authority-Analysis: v=2.4 cv=fK+sTpae c=1 sm=1 tr=0 ts=6b240551 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=-oRZ2CnkOpIKdc-HThMA:9 a=QEXdDO2ut3YA:10 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2MyBTYWx0ZWRfX+xJnBC1u0MAl
 PdWbaCsYbRG2zKur4qJyNVhPjoApFkNqmXp3/Y1Yg/Bni7M6Yz/bagx+N1jdB+EGSEPcI2oDiXJ
 BhuE63yZuh695BDukk8MRI+QaaCQxAU=
X-Proofpoint-ORIG-GUID: IldQINWv8ydQnr1PAqfyZKvP0ojw2Vb_
X-Proofpoint-GUID: IldQINWv8ydQnr1PAqfyZKvP0ojw2Vb_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 suspectscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170063

The PCIe and NoC GDSCs of the main GCC on Nord and Seca are powered by
CX, but the binding doesn't let the GCC node reference it, so the GDSCs
can't propagate performance votes to it.

Allow the CX power domain to be described. Make it required on Seca but
not on Nord as this would break the ABI.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/clock/qcom,nord-gcc.yaml | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,nord-gcc.yaml b/Documentation/devicetree/bindings/clock/qcom,nord-gcc.yaml
index e35136722a931..148bfd6c75a75 100644
--- a/Documentation/devicetree/bindings/clock/qcom,nord-gcc.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,nord-gcc.yaml
@@ -28,6 +28,10 @@ properties:
       - description: PCIE C Pipe clock source
       - description: PCIE D Pipe clock source
 
+  power-domains:
+    items:
+      - description: CX power domain
+
 required:
   - compatible
   - clocks
@@ -35,6 +39,14 @@ required:
 
 allOf:
   - $ref: qcom,gcc.yaml#
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,seca-gcc
+    then:
+      required:
+        - power-domains
 
 unevaluatedProperties: false
 

-- 
2.47.3

