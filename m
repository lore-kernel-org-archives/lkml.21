Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408233;
	b=Ml7OMMnYQlHTOVVQLihIhSdJbSm/YPEJioLxjTXNBeqqCkjJ2NgmBuHHZzugpU84P9QQ
	 bQQkgZS2T05U2UDid++zRl7RUmOpQLftIZD4mf90W8Fq4Lch6TtFnVNmnnUs5G2PIzEzp
	 50+XHtErS513mzngv0FfaYCaTrP+s7SHw2+TRZVEEIWtbA0PGL9QlOO81BdWmnlwRPrKI
	 4Pint38TnkdFRBKv/2xJAIpxCupMKDq4lWiASdQsH/+D8DGjspD+Za4FcKFBm9YX7Awdp
	 iqY/AA5fUgMyBdg5vc2CBEMVthjdQKpSpiPBhfJjxmukXUue31bda6P7r/TF2GwNwew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408233;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rgfxun2Qp3iuRz13yFVgrN+8700CX63E0+H3JIhASQM=;
	b=c2V/WG3ThOgFpVz2sDb6lWab7jrRoNlPGsj+Hyo4ojrsLI4UcBSHLwFQilQX9pdkdGEF
	 MyjdEs0gjVVIDxcufbJrBQyfpShRwHR88peLh/Flj1RAUwv3kWSaw2k3ou+YM5qlBi0iq
	 JkQQ6QkZaAD5isRn/oPPcig29G5fA/+e5VDYuDlqiUmVvC1BKAei9mybOTIw3+diNBbJo
	 2AIv4hUtve5tSs9SFvpuzr4hI4c93LteT+W/aLRBD9yVLvlOX9ocodpUmOjyAunzJmh1f
	 VNYXJbDZpl1xR9hAWU9gEKStJFGgvCCbgCkHKb/UNWStJxpzEWARB41DPBI4TrgTnog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n2rj0KVD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="QZT/2W1b";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A33AC606A680
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:03:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A33AC606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n2rj0KVD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QZT/2W1b
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7hjNe1573636
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:03:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=rgfxun2Qp3i
	uRz13yFVgrN+8700CX63E0+H3JIhASQM=; b=n2rj0KVDacTYuBmIKVv+xHFzxI3
	CSx8cVhBkLC2RD/+Mf0LG8W0TO1ssz+Kud/uwOBL3JXDqU5OlhqJ6ueB5FhR2PzJ
	djoLngZC7pBEbjYGadO/VhQxYkaZ2UuYpUejP7YQ1SZiQXessvZjcFwl8376Fvt8
	NJjKDExaSx8bH+G5U3nwau6YA1bCLKVHN4EGecVWmgAVzu4EDj/7Xc/MnHFxA/Tp
	W4ZyI5S0CNXRov+i2k/1UvByUDSxLJrBVtK6WStjNSQljayJGmyx5nEyVkvWCAlF
	s50mnnN1pL6Q/VFenO5pwk3qnVCM/KLG0z9hb32nYaFkK0VaRqnchKS8NLw==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk7w8up8r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:03:51 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-990835cec5aso843159241.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:03:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408231; x=1798013031; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rgfxun2Qp3iuRz13yFVgrN+8700CX63E0+H3JIhASQM=;
        b=QZT/2W1bX5eyHYiJEQ7SOLQv+zwCTPS6AJCLz3S4qAK2Rj7KfzwajRnHWCakDKhKgE
         XtMwmAzl/Vo3UvaL2700Ba8VaH5plTb+fSB45Wo7aggg0mF899FM+tLf/kPyg8tK/yUi
         qDh/P0Amrs2+m7H52k03w5u+pzK4+3/m+daKqiM+lf84VluGIk4dWIKCNG3PQcYL5vwS
         TC3kG7UNiOo0vgOkqYeEB+aJpYA2oWc0kCCnGnhAnYqPgZEFq8A88oeMz6Ccwe8K4VPC
         WrTLJkWXYTWhJ9ZCZZjwqyZwQz1rIX/1Gzo3DW+wB75zf0UN+fb81EUuYQSkLDT4bgeN
         ggnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408231; x=1798013031;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rgfxun2Qp3iuRz13yFVgrN+8700CX63E0+H3JIhASQM=;
        b=AOdEgAXoZi/6AiD8Q6fW3qdxeFYK3FOibxTvfrRm/4GY2O3jfMfXqCpUgHJXQeH9m1
         7lQEEbFkZvkci+nD4rk5ovoFi/U3lI8fgwSvSlGPTL75TCkKMsgN25Jy+/0TIB28vHYf
         hadGGaiTek6YIIXHJmx5wtCWBoxZ4+Sz9R54qPKNIGFkmv9ACdlHrcmcVh1R+qWhds2u
         dKZtcMz5oOJ2BxSJiHzpoToSPvgJpw7ZN08lBhsPW1x38bJDcYsMcsDGv13LHBeFjjXd
         m8GUV6sBbzTl1DrpkV/qxTXadVEjLxDLN8lWz3abHaThYpX2Ooqc274mxK20qljtV2Mh
         idtw==
X-Forwarded-Encrypted: i=1; AL+hErFylUdepfmbghJm4fLXHo3L79eu4ZBEMB4dsn/oOZ0zW/A3VgXdwKZLAnjKECuOnrRXKIgyr+wqyDfDCA4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFy55IgySjIhBsrAlPyPLbcK9viXjebiLRZ9BLgOr5nmpkOkfXs
	O11nJfM4DJtBT8MwwUCI186vFh1VrgGm05zSL1Gv+8t3gqM02IcqHIP9IRarQ7TMMjmZKohxpEr
	W5clOXLMYkS5kXwaH8I/4b5Yv880RYtMcNsizbIQuB/hRkpqtFu8+0mvDuuk+0HVL/Fw=
X-Gm-Gg: AZFdTZceQhmwXf5kJFG/LPdQQFvr+0LoeIBPmzSRpoqEtU0+4og3/sm+pY1EdSPh7VC
	miY/p/MIhruMNT8cEKXYOv3CtzU7+HGf2vapb0W2lYkMF6LbM6N8ELaUbYj6oJ4HcKo5w7h8L7n
	/UlWWgAeYszLonxsTmHli1ddsa3lwjFdkcIVv+OT4DF8OFCA+W35swwHWUWd7Rfu/ycjeefzCrL
	WMZHsFRkUMz/v8/fk1VYObRCeSWPpAYq0Z4vSxDxwEMR/XJFpr1AiLCkiBGrLjVUsCMWf42pP6t
	3Ilu6Y7J2WlZxfASfScXcQwIsgf+MfRAny3AnEb9iC0pc6v1NnxqutWRJnZVMKeg/NUhjDecsxA
	16LLQ/oYKF0Ep6NxSErKAFH+jZ5W0I8G4Kg3eARU8ZV72mpGGzXIKa0sEZ6C7yKeKT9r3bnmQKx
	M=
X-Received: by 2002:a05:6102:8098:b0:7db:28b7:b059 with SMTP id ada2fe7eead31-7dbd22f27ddmr284089137.10.1797408231111;
        Wed, 16 Dec 2026 00:03:51 -0800 (PST)
X-Received: by 2002:a05:6102:8098:b0:7db:28b7:b059 with SMTP id ada2fe7eead31-7dbd22f27ddmr284077137.10.1797408230663;
        Wed, 16 Dec 2026 00:03:50 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.03.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:03:49 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan <skhan@linuxfoundation.org>, William <william@mantly.vip>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, alsa-devel@alsa-project.org,
        linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v6 05/25] ASoC: dt-bindings: qcom,wsa8840: allow one sound DAI cell
Date: Wed, 16 Dec 2026 08:03:03 +0000
Message-ID: <20261216080323.19893-6-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=DvfDa2/+ c=1 sm=1 tr=0 ts=6b2245e7 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=kSI3p4Jxhxt2vPjtXf4A:9 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-GUID: jiafu-1H4k37PsQQigeLADqC8Kv18tQs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX3eoLuMPgmkmZ
 FxHzbi6X91k5tqP/nv3s3H/m70IF3BX23oIaauG5qARs/W+Kcr2Y2as7K2SKkw33Mw61QAFszS+
 4cglj19ZrN5FtvK0pbmo3lJPuXZC90g=
X-Proofpoint-ORIG-GUID: jiafu-1H4k37PsQQigeLADqC8Kv18tQs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfXxFiySpXMzFIW
 3A1pLwmWXPZJlzKustyS+XFxqOl6SF5aXEPEsXV0UPXK6FhP6M5ypIyIOGEl9OzEwpvqMc5Mxct
 Fbdd3Ap0qIyBNiRwQKilGRZDgFWCVhKPNyXP56hcUfpdLmmdCSqpGtHJhVSo9HdqZfMvLAyJhwx
 qaNNPF0wFHDZubJ1lUOqNezCGQi3zhzVHXNTsvgRvBFC++KGutkIejMGPuwb12ivCYV5yJ4wOx2
 WQ9S35xjUBNFDH21mN4kdnlZA0q4QlRAJM9j0l1YwztqAUNpUmUMbncNdL4OJqvB4/ODhCIuNFm
 VCD49JYjLW0sxOgvocD4T8Yy+bzqMeR4FpnV59wqKliwz+nd0TLk9sJFm+ubX1v80bl6KJEPzyh
 uNoViMMD8/x1ErD3fea45fMyx1cnMqrEAaCAp3eufa31TCSwAyE3+tTVhUIK4OWsGCLKx0aKyeW
 TkQRXaGi8Q8KJZ8IsRg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 malwarescore=0 priorityscore=1501 adultscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160031

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The codec now has a VI sense capture DAI next to the playback DAI, so
boards which wire up speaker protection need to address them separately.
Allow '#sound-dai-cells' to be 1 for those, keeping 0 valid for the
boards which only use playback.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml b/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml
index 866c5e780fb0..42ae6d60a874 100644
--- a/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml
@@ -41,7 +41,10 @@ properties:
     maxItems: 6
 
   '#sound-dai-cells':
-    const: 0
+    enum: [0, 1]
+    description:
+      Must be 1 on boards which use the VI sense capture DAI, so that the
+      playback and capture DAIs can be addressed separately.
 
   vdd-1p8-supply: true
   vdd-io-supply: true
-- 
2.53.0

