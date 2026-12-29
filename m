Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798566290;
	b=wQnsLnj65dAtNwBhwxokBj28cxbikugWE7ClD1E8uEskTcQiJvjYX/2Zr13IZo2TZdDC
	 VU8lBELFDALoLfWyWXvycRIpemJ2izb8UmHSqqWiMPGHfF2NDAJghoC0UweYyn1zlkANm
	 3qTAuN+opJx9uACH1LAe5mEYPbx720TLC07Isez3+pJQv5O/J0oC5gItcmqp6mFYUFxEC
	 dpHpmKqhCQ2WSKeV5GE/ZvViGJ6QDk5YtyMvvUpETbTkSpb2oalg7i/0Wm53yP9j0Yc8h
	 f+zTWKYYe+jRg8AabsuUPnoBiEmRPC2R3Kulwe7MwoUQqQvk7fZqtx9n9Lh1W5BCH1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798566290;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CfGzPyq+DRVl9NLtrD5nYrpJ24EeCApZZNba9WYfw8c=;
	b=YtfbVyX8bG/HruE7Wf/Yf+bqAWyKtuKMdJJZKcflrX0X6x9wPh520HFfnakCJOoA2uRq
	 LxKa+cOzyGvAHLvA8NDdxK2BSsy+JcLtKvQyBr4UcX9d0AmTj/L0K3rC4xIL8OVVMHMsj
	 Ij1/a9fFAGa2lBUFaqkE6Tu+49T1RUfCmzNHdgclr2O7PWknEIK2fjYl8O7Z9vYFxEl8w
	 1gLnH+ulAYt+vWE5X2gjvCPW+L4JBYoybCKgTbgXNMLDHHsTHem1wFMlTM7zKVyN2gkp3
	 4fTyHflXPc0neb7XflusrbtJk9qyNDETNV5c532tXv338iRlKOfc6KsbnW5SN2rUNuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F4zNLroi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="fKc2/yv8";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1224606A68A
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 17:44:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1224606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F4zNLroi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fKc2/yv8
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTGBjdv3782688
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 17:44:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CfGzPyq+DRVl9NLtrD5nYrpJ24EeCApZZNba9WYfw8c=; b=F4zNLroiPwzguRVC
	lAeBE4FX1jcKV/J7nWXXacYih25FsPBmuhay6lee9NE9YOUvGKlsg42+InT12+6g
	xT/m1RHe2Ru/8IzvkEDE2Q65wvy8E+IIR+xS4bGweiVi3n5iyaayicAkkmW5jnlc
	2fGg8ch85Q34y+K8XLyPb3SR/FYyPjPrCjIPd+D7uejKK5zxQpIVPGwrpHOkty6w
	EdT85kNn3mAQMgZWxbC19bLmN1pvbiGKpKvSD3R3Vo/rF4szHsCucMlAbJ0kU6nf
	rq3FHxSj2gz1GHh8152wI/YCaY4OC4tRnMEM1JmTNrHtUTdOBxFo/b0VcytjNcVg
	VJ4AcQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juuu7ku42-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 17:44:48 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9531f865af0so1163758585a.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 09:44:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798566288; x=1799171088; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CfGzPyq+DRVl9NLtrD5nYrpJ24EeCApZZNba9WYfw8c=;
        b=fKc2/yv8BBTYJ1ZhEPTWUong548S8HFj6EVbg6+t0IZkfLN0tXhuwiPm2eQJqmZE/1
         DGuSmGCmAb5HVg8tyaq8v0TmQs9F4XVq4HHcufxI4mR+u2cXVhERUZj1+ZMLi3Ruec1F
         b745q+hXqYBYxQ4Is6N+cDzffpK84QqgsDJC8IV15z4V8Kib2TEbImg8FvS7QYOd0OsY
         CJyZV1Hu7tJiyfs2pZUzJFB/pHdEYfFsbPwUkxXijlcrhwfyEqz3Wqe7u1uldR77gEzq
         IblYg3+bYPiQv3D48X+6/fS8QripE02OgAnUQ5l+BuVraJ6MgZy0VXZigUEaMpKsHyhW
         3lzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798566288; x=1799171088;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CfGzPyq+DRVl9NLtrD5nYrpJ24EeCApZZNba9WYfw8c=;
        b=jOv4tE8EkH6SiF0GDDdITWp5z4wD3CfCiXnOhKUEaQcp6BG5bxmbsUd2e3YfD+/vO/
         4MKhD9xwd255Iv5aS/hr6annZ0K8TlBS+/wLy9h9OKDVVMvIsMbaVFAbjTFTxNQVzvhB
         jBW7+EuhPZ9Ak5D/zIqfg306Z7aniTcWvgaXEN5OA0jm7oumw09KjvsopKvzx5cvHDOa
         GA7KSWhMTNjp3p/uomCqivDoLrF/JRxrTg5btWBOf9fzeWNAAXYXDvdKz+sjKhuO+8eo
         Fe3gZFP/qmYGwFnXy2Y6gkKvGTTmCTVS53NUqO5OFDIyP52BtIxHA2/FWG/VHyNUBnA+
         pJtA==
X-Forwarded-Encrypted: i=1; AL+hErHFunMwuAa/w11KTNtUcz39OpBrEEMZnwZTGTzkaay0W0xglDnzbQ9jtJ42aDnjQsXVDn3t0XIWhyyJc4o=@vger.kernel.org
X-Gm-Message-State: AB4q+uG571gGhWisbAH5PBSRdTikdKgvTjkfn6RQ8KJ8/yCv9hezrfH5
	b0g9ts72lwU8E/4SgO/gduBouxbC/R44wMD2L/3xTqBPrm29vr87AUtiqz98enp2HzGgWDOmZiG
	rJ8Lrnma8nyGfxWNmTalQ7XmRm3Ig4erRenwOn1GY1/ABCRXBm/5yPbvp+Hd4SYO2amE=
X-Gm-Gg: AZFdTZfw1KfIquinzAgVSZeK8p42v+F1Mb4j69EjBF5dGbvVF6mkzMPWEHLjh/MiuWa
	6izuJpoq6PtXv1HarqRr5HPf0dI0FH5P6pFJMWPyseT4jVcV0cyK3wqR+TiiueiJCLIsCcMUdT6
	fFoCioPOeCLTeIo0gf3dADUYasMtvrxUZHb5L3Dsil+IChYzQfydVVqHyrTlecLPaUzPojNUOOy
	iWii3YBIXrUbcVaj/pwU2dlA+9qVt1cwjT+1K+1srk/nHAzwsGYDHHHnFkeFKulG+FI+6MndwGX
	CbJU0gajHBl+ZMndSpyj4sDHKB5XY7yr6b0BHaLM4Ibe2HEw6Bk+9FbmjnD9ACLq933DZ6f6hgk
	8jcIJolOadRTfhZr38E3ryz8XvvWWw/DfI5hMkFl5BRt3kZLDNfsngw5h1u5OtOBMUcEo6/wPfv
	tHIVXmHIpBvPtDrorWvMkHJ03Z+4smBT7769bMYUQAVKxA/79wmz1XHTfIGtGll9grxrJCYUjJ
X-Received: by 2002:a05:620a:462c:b0:951:66e2:4aad with SMTP id af79cd13be357-9562ba33ee1mr4512897485a.76.1798566288007;
        Tue, 29 Dec 2026 09:44:48 -0800 (PST)
X-Received: by 2002:a05:620a:462c:b0:951:66e2:4aad with SMTP id af79cd13be357-9562ba33ee1mr4512893685a.76.1798566287563;
        Tue, 29 Dec 2026 09:44:47 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c755fac11dsm177544e87.34.2026.12.29.09.44.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:44:46 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 19:44:22 +0200
Subject: [PATCH v3 6/6] arm64: dts: qcom: msm8998: add the CPU BWMON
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
Message-Id: <20261229-msm8998-icc-v3-6-2a9e88f2cf4c@oss.qualcomm.com>
References: <20261229-msm8998-icc-v3-0-2a9e88f2cf4c@oss.qualcomm.com>
In-Reply-To: <20261229-msm8998-icc-v3-0-2a9e88f2cf4c@oss.qualcomm.com>
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2176;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=p89zgbsQu7B/hD1Qji2jufG4QNo6163UVrNB//Rz5k0=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM/GBDeuzcvKve6M4DzYLeLRsqfMgf/WIZr1ID
 jVWpgixXYKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPxgQAKCRCLPIo+Aiko
 1bVEB/9AiG5IHUyEzCSSwJzxYH7126Nw4ZxrrFIbkaBjqYjYsh+0u3ayGO5oKOYuCziqxfZxfdH
 dxJICCEGe0ghLf0Bp6Iiehd2w6GBeWnnBlNfP9S8ZXJMq0T0JZHDiDujekWacY+3y6DMeYA6HLU
 OtTIjy2yxVTL8hrYLcLRBbd8HmNTR6SGAci5E9m7E5zU56DLorPKmOyrOTzW2YAwQqDJSuIXLNX
 sK7f6/VoovmKOzGAC3Wh8jIT9WUYxspaCNL78AlRpDWPQ2qyJqoO6wlHBEbPQqXjibLo8Uu+EHF
 W5ynvyyu3/8vYv29j4OVwB8kKttnxzv4XIm0nR38n7Z00RBW
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA3MCBTYWx0ZWRfX+XlojGDe+lmQ
 H6AAwp+ZtxsVynGNW/xgy8TIouM9qY8zI+hIquXl7llgyVy3pQw+Vc7XFWDNAM5ehaIklmjIYCG
 DQ82r3WeUJv0iJyygjAsLodRXIcW+vg=
X-Authority-Analysis: v=2.4 cv=QqfLTlyd c=1 sm=1 tr=0 ts=6b33f190 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=qcCgDuncDsGDHNGGdDgA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: -Ypymw_f23YTWDvz-Xj_EmYgODSlnCXz
X-Proofpoint-GUID: -Ypymw_f23YTWDvz-Xj_EmYgODSlnCXz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA3MCBTYWx0ZWRfXxuBQ7czQiVHV
 beqy/dBldiWdyXbSawizpMXWtDDuEJ3Uy14i7M+ObLxNbgmBvkaN7fX/H7sZJB/wtOliyTtRxgD
 UgEF7DcNgQgn5SLacOJrGXVUhMCQLHwvmpANiVqUdYHIZ1mo7ajj+Teb0ZgRL+UVXw4GpZT+122
 obH7d3IoP4HHo5g/oqJRSvkQVe7I2AZ2tJmqqDwjMq8vxZ3R6ea3SKsmqFZfI/lydCTzX9MY63X
 60izZNQHXzdtGkpBrnP8TdJXXarfQoyyXmxVtxdvB1PMVBSvlyB4lEFuZ4Rd1RIuuN9jh7M970x
 4aMNVgyIHq6H0aZOX+2F0mPqvfsQySizFvR44FIMV0JgZ/h1sI7x6B9QrSxaUP9S5eoggp9Tbqh
 Zfic8KVUGl/U8gt0E/a+sQxeP3igGyr9Ku4Cm6POd9hkjCn8yP35/DcUnamm3e4TpMaWyvcmAI4
 VUjqrhTLR2yiy1vBmtA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0
 priorityscore=1501 bulkscore=0 impostorscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290070

The CPUs vote no DDR bandwidth.  Once the interconnect providers drop
the boot votes in sync_state, DDR runs at whatever the other masters ask
for, however memory bound the CPUs are.

Describe the BWMON v4 in front of DDR and its CPU to DDR path, with the
DDR levels of the vendor CPU bandwidth table.  Like in the vendor kernel,
the vote only applies while the CPUs are active.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/msm8998.dtsi | 63 +++++++++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/msm8998.dtsi b/arch/arm64/boot/dts/qcom/msm8998.dtsi
index bf9dcecd8981..627447437634 100644
--- a/arch/arm64/boot/dts/qcom/msm8998.dtsi
+++ b/arch/arm64/boot/dts/qcom/msm8998.dtsi
@@ -861,6 +861,69 @@ qusb2_hstx_trim: hstx-trim@23a {
 			};
 		};
 
+		pmu@1008000 {
+			compatible = "qcom,msm8998-bwmon";
+			reg = <0x01008000 0x300>, <0x01001000 0x200>;
+			reg-names = "monitor", "global";
+			interrupts = <GIC_SPI 183 IRQ_TYPE_LEVEL_HIGH>;
+			interconnects = <&gnoc MASTER_APSS_PROC RPM_ACTIVE_TAG
+					 &bimc SLAVE_EBI RPM_ACTIVE_TAG>;
+
+			operating-points-v2 = <&cpu_bwmon_opp_table>;
+
+			cpu_bwmon_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				opp-0 {
+					opp-peak-kBps = <800000>;
+				};
+
+				opp-1 {
+					opp-peak-kBps = <1200000>;
+				};
+
+				opp-2 {
+					opp-peak-kBps = <1600000>;
+				};
+
+				opp-3 {
+					opp-peak-kBps = <2400000>;
+				};
+
+				opp-4 {
+					opp-peak-kBps = <3296000>;
+				};
+
+				opp-5 {
+					opp-peak-kBps = <4376000>;
+				};
+
+				opp-6 {
+					opp-peak-kBps = <5448000>;
+				};
+
+				opp-7 {
+					opp-peak-kBps = <6144000>;
+				};
+
+				opp-8 {
+					opp-peak-kBps = <8136000>;
+				};
+
+				opp-9 {
+					opp-peak-kBps = <10368000>;
+				};
+
+				opp-10 {
+					opp-peak-kBps = <12440000>;
+				};
+
+				opp-11 {
+					opp-peak-kBps = <14432000>;
+				};
+			};
+		};
+
 		bimc: interconnect@1008300 {
 			compatible = "qcom,msm8998-bimc";
 			reg = <0x01008300 0x77d00>;

-- 
2.47.3

