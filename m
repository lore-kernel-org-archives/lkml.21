Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205762;
	b=USegSMwUZIhu+L6WZm9TljvG/4wNxjmC7BY8GzXhwNDDoVsLXNGpcqvlPoLgGX/mdWgV
	 YC3Y4WEXrsfQSkxo0LKjo/omZb583e/tzZafLHOeWq7siB9KFeu9w8tuObr/1HfW4ZQMC
	 q2+MP4jPVeFhwAiB5vXLZy+DF/UruCBk8TQ0btJt2fgYqZabyt+Dm5v9lcCRyfY2v0nTN
	 Sy38U7bvSKbCkNZxL7ThsKTItV520Vm7p03ykfH2txmsgxRdxQvbEURW/Jrb/EiIRjXEk
	 SfMmqsCqNx+eKPS/VvuYlowYsTThcu/5Yn9Fk+xUkDOssUn8Qf/J17r+tqRbJ8c9+VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205762;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZmeoehTVH9wSbY83Ym0i3V9tXFLEAHBKsEzVt2iekSo=;
	b=JjeEdGbGIUT6gmU9HPACUHM/xJNn0DiFEWGLc6R9/RsBvjzTA4xdAJpabzM7yop7whK8
	 ViFqze2KvfXlfo/jbxROFxCdGilyIpUjwvkqwraeQHggwxg03rRzxZQaFCkIJUZj4quNA
	 +aYYgf+UuovO94jzWUARNM64r2OWXZU9wmfsKvKQgVaPKoL6i7RotXmiS0VdkcM8F2ysE
	 tUI9MSHVm/IGxp9xBh/N8nLGXze3qPby+PRjSh8Br1xzbhWAq0Vbtvfa2yN/9m4HELena
	 ZdeuVwilsxTl9zYX+1WNUobbCedkamTGe16BFvXenoS8mSx5OCeho5szHhT/lqoDN5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hj43zCJg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fGuilbbR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41317606A325
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:02:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41317606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hj43zCJg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fGuilbbR
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pJaL672446
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 10:02:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZmeoehTVH9wSbY83Ym0i3V9tXFLEAHBKsEzVt2iekSo=; b=hj43zCJgHB7kC8tJ
	KrGmQFSRy4tP6B78CKxVdQgbW0DYUF/wHQvG2QRXFfNYEtpS0V0EONGydzmKeVJe
	fSMUmJzGXU6RLoXZEqJTJ1MhDoj8OFIDaEZCPl8Qeb0pfaENfrZcKItVgaqMwFpe
	ity1zFP1xl4ir1FY787zBQOoyVV5fKB3kf1Q13vJoM4IfFjsznbzIjcFJPWsDbxs
	2h1MqntyDuWVEmhinV49BOJ+RjpuC/wzxXITUbKCwRlTHRwQzWTGkbYA4rzu//Ne
	WlqfP9aqVKdsk6240FrVEJYD9VhN5CWJSP7IIuGwrbZN/fzOuqIftkw3Iw8cDkYt
	d8cSQg==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4jm2ykh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:02:41 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-92114c39cadso234076406d6.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:02:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205761; x=1796810561; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZmeoehTVH9wSbY83Ym0i3V9tXFLEAHBKsEzVt2iekSo=;
        b=fGuilbbRfZxTOCKGhZAd+UqBsFWjEwwbKnU9fLSYa44px8tLUoOc6NolvnZEgjW1Vq
         NNGpm6mPpy3xuuEBocIKubnn+CDGS6afZTfhDGKk1JagcCA2c8LPplgxpJ1kWcTNzaHH
         4qAjy7t4HLSrkB5U6v+87fmmxi+nmrdB2GhqLHIpSSRjlpc/bQnToEU71oR0uhFEt0PU
         /4u2n7KtEP9wbP61+gQs036zQ2AuLFS5bYwEqNNsLJ6QihthTF8geQ0INBA6xHTnBitT
         tgyuTfvD5zuvu/65l/60Y6TPsxlbgeVGgLHe03LvHp1Sg6GLBJCft8aC4FI8xL/J6VXR
         26CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205761; x=1796810561;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZmeoehTVH9wSbY83Ym0i3V9tXFLEAHBKsEzVt2iekSo=;
        b=a5hMX9m6joEkLv9cxNXnwjmwGelN/NApWwPf3t9+jjSCLJLyPeoWuvxkDrKz4PwpLI
         to/x3hekq8UimaySiOaVpHKV90m6VaUMlOGy5bRQeegEsJdZoC2Gg2E65lu5Uwt1l1o8
         NMhiSZjsqovQY0VJp58aGZ4QOsj9clIfN5dnADFPddD2rqiYZRXi1ol8gTvWjR+sEwjY
         JrlhjN5dNJSshWSUgFTUw6p5k+/TO5C/Wydzg1uibLJTdpzmYwcaQHP6ZXH2VP3ky9WF
         sPTL00k4pe6kzKieo0NwyF77ukWhr2ZLWtjag/m3JJBtnrjOL0LN4KEpdonWNPWroCah
         OWBg==
X-Forwarded-Encrypted: i=1; AL+hErFXBGeeDjb2r07q42X0rkl9or21Zf86IQulD97yDQg64Gc5ykwKdsehNG38fvpMdnBFBI0o3I4yOgkNbB0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/zlWkiSDmaRignk9NsC8MMUFevVaP8cunib4IMduWJloqKVdKA
	9RVmlKEpUlH8PjTVSxS2GCTNEONTNy/vEyunSylAS1EAc6+ebaZF6ktlqqsrfPcTJK2U8VMhQPt
	5BeTsMk5nLBBRUPolbsC/9fL3ucz+02wRWIRW8KPHf18u9qQ3JtQDrolK/7lFhPUPP0U=
X-Gm-Gg: AZFdTZcIj347v74C7kio9jUmeU8KAJbPpDpTQiediKUnjgBWIyblkXH3hRAnYJUy/7L
	rJLaN1mGYeOGn6pYy3F2tarlLuAw57IA449INmpsm//godgC+9UtZWRpXIZ/36M5ariWZzLjt1Z
	V9Qs09RqIqLi4G3/wQPYmtmegSWF+91wyTuIBVdOwZdgIeXeyjgb4MOjLesvs6id16XLwZL0BGG
	LLSHynsWnbcISfySIhRbA3vKEAn4dAMclc1DWw6tepM8tQw8jR1/p2ntTUmDeSTKrQ9mfCviYzI
	4JCvp4yranAaJ5FcedF6QVtJ4U0lipx0TAPpi8aa8DAWPV2ZjmexkHE8tJWUwPyXd+NkbVyLepb
	y34u1AIm2BdKFSb32qywQfA0W416+RvxGPq9c+9C8DZf+a4Yt7xGUMFVrZkeIy01VCQYF7Zk7Ob
	3IxslQjqhRiJcMFWhU+3pdWx32CmJvvBHziczhYutg5A==
X-Received: by 2002:a05:6214:5904:b0:921:a41c:8c5c with SMTP id 6a1803df08f44-921a41ca2eamr251451686d6.38.1796205760738;
        Wed, 02 Dec 2026 02:02:40 -0800 (PST)
X-Received: by 2002:a05:6214:5904:b0:921:a41c:8c5c with SMTP id 6a1803df08f44-921a41ca2eamr251450976d6.38.1796205760165;
        Wed, 02 Dec 2026 02:02:40 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.02.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:02:39 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:52 +0800
Subject: [PATCH v8 20/23] arm64: dts: qcom: eliza: Add camera MCLK pinctrl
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
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-20-a07210023c55@oss.qualcomm.com>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=1625;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=3UIIdmKQBGhTdqlb32xA/DtXGU+muInw96xmbhDFEKE=;
 b=AjyDNuGkcKTQBniZBIW565JFOVG5Fn0o+mAaDrm9mWeey939uxDQGFHXrfRgvsgk84t89I46/
 x/mi9e3p9hvAFkV3pQwnqFMzSZLYJKjqxth0V85pUqdPj/5+tIXMYA3
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfXz8mpwCb6wxY0
 JdhB31L7XLoIEbT7wwSxDKMWfZ7OGwRmdbmsWHdcUtXAe5SmQZWM26yNC0Y5J6GQnkRwqFpkmGj
 OmKnUNjaB7gNa/535jbxjHE3eGyOgLA=
X-Proofpoint-ORIG-GUID: aplaa7xr9CXuUqYUs23rd0AqB5qX1oQs
X-Proofpoint-GUID: aplaa7xr9CXuUqYUs23rd0AqB5qX1oQs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfXyKBbgEvTM+Wo
 74nwQIlr6h9rgydOBZpDUlbQc2ZJy56IoEZAYzIjQl35QOw4KHNjlsPFxzD486NxbGwA6SaNg4q
 L9iMktTyOz3S/HH7B909Uvy9Dv3XXaje+9HmnmslA+eQS1H9DANRG+eM0HxwmV9+XvGQ1Jy9xzF
 LuDEDnFpdtkd7zd4puVQhfaWCIUjpDPEQdIcOkRsAmcRk8ch4cxuuw9DAdOmRWCagQe4R8oE1bS
 p2gU4ZNnOWrz5vUZkPpw6GDEw+p4X/Eg9FnRJqQKiqX2Hxei2GsH3dtGzTwzs1xXVnBqB9LgZk1
 rYyw28tXWWWK4hAEJPjrLPdOoCOAQF55F665RBDr350S2OZT8jghsELPgv6PY9NVqd2VGJs7u3N
 bl8pTAyQpxWO6Ee/1Kj3aZrmx4NExxwgDOIkrsvorB2xRjAdlj8GvAYR4ZwNkjc7Zaw5xQSH4Jk
 2JLDt+Oz6cJjDsy6JHQ==
X-Authority-Analysis: v=2.4 cv=KYBHIgYD c=1 sm=1 tr=0 ts=6b0fecc1 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=LM6Kg1mColL0LhShjW8A:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039

Add TLMM pinctrl states for the camera master clocks MCLK0 to MCLK4 on
Eliza so camera sensor nodes can select the MCLK pin functions when
enabled.

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/eliza.dtsi | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
index 3bc3c9413f57546c981622f139cc533d83a030e5..5fe04303647055138c8619c745607b12f314dc21 100644
--- a/arch/arm64/boot/dts/qcom/eliza.dtsi
+++ b/arch/arm64/boot/dts/qcom/eliza.dtsi
@@ -4027,6 +4027,41 @@ tlmm: pinctrl@f100000 {
 			gpio-ranges = <&tlmm 0 0 186>;
 			wakeup-parent = <&pdc>;
 
+			cam_mclk0_default: cam-mclk0-default-state {
+				pins = "gpio65";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk1_default: cam-mclk1-default-state {
+				pins = "gpio66";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk2_default: cam-mclk2-default-state {
+				pins = "gpio67";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk3_default: cam-mclk3-default-state {
+				pins = "gpio68";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk4_default: cam-mclk4-default-state {
+				pins = "gpio69";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
 			cci0_0_default: cci0-0-default-state {
 				sda-pins {
 					pins = "gpio70";

-- 
2.34.1

