Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199327;
	b=fYqVInFgrcymLT9oME5/oeWm73HmnlgSi3MeNYUs23yXcykR1MFs49f7x6bQkpSlOlda
	 5F+jsBAk3q8w65VHmjkuoLBvCygGBqi30xxqOhH1ArK08kL86uZXbq25VOk+Nv8mfaK++
	 MlvfOwZVr9bMLaTOnuV1FRf3NYsxWKcKV+swBKfjuvl0zDZzS+wqzF6I+4N9Vqb5G2KBL
	 MPww2dbTUriDK4KNOQSx66Xybyo19axJpQGuV7KBs1DnVlBvy1yTBdsb1g5aB68qZ3++B
	 4aF+ZGDylq0x6aun+2ahoj5AVynH/YIcyCR7t5CcHjRskXsunDM/tJK/d2kSK0EBf1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199327;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=spDNC5kfXZVZ7+THNQnMR4HAxj2TJWS1G/OHmOqXN7o=;
	b=VMy9YtPLqvFiMlZR/6laqN0zKGWsy3C6zlyZlgGO6Oq7ozCXCZy2SdSrqNdstaFWJ0rW
	 eQSXj6XSKEpfYMP5FCNtZcJHxhKwyNlZKoKViLvht/XFvZ7cBmJqUmsszSjPpKoTY4bAL
	 ZONVWExYVECcc3Vi6ZYyVnH7K4BHk0/8njw1jC06QEocDVmr1KqovxEtaynXjuUfO8Aeq
	 UvxRyQSnkESOLZy/NxZhO2ljzssb0ca6yszgiu9OO/nFCpxL21O0960YwYUBVbTD4+ra6
	 QmkC5+KUhJeiiBT32t4wlR6TslHoYChQPJFigDZiQmYTI0tAgCX74Ioj+N6F+vuKhSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hcFkiVbZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WpOwxrmn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E4BE606A333
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:15:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E4BE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hcFkiVbZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WpOwxrmn
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pHnd3829968
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 08:15:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	spDNC5kfXZVZ7+THNQnMR4HAxj2TJWS1G/OHmOqXN7o=; b=hcFkiVbZfVnowVh/
	YyWqW3Kskwi7H/Sbqea6bev4lWNIeDNmNcz6YivPcQmsrJEiDIcrRK/pEnyQX9Un
	IRSSrf1rqjOd6aWZMyltL4+JU301Yfz6bbycFGCUys2nk/KvUHQNE9ufokNHVfA4
	Z9tNp/kI1L9zjnAEzF0W6d6ggFxz79MzgZK4POVUv/w0H5elVKAW91/ak525EKjX
	eTTXfDwvpf0untYVoMuU4v44Sf6GDR6ZJB6kd7Vq1evDXs1wstSU/NInJGiKmOw5
	EA7sXC6VQSvO1nIQR2DlsvNVXYxs5BkiUqVGgSnw+SDd8pJWnPDfBJ7vB9zrcfRP
	Ponkyg==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m9jfvy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:15:26 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-14373747468so12300694c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 00:15:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796199325; x=1796804125; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=spDNC5kfXZVZ7+THNQnMR4HAxj2TJWS1G/OHmOqXN7o=;
        b=WpOwxrmntfM5Qy6USsHYxbm3fPdfJDS+K1Eh7PZnKdaskcMD0IFgeUQOpWj27c5yaF
         AdOG4lc3Y70cGUkvGxrK7duFI7JNQO1yNPqmOoGkjc6BWhx1WTTpb9cJxSmyf/uL2C/+
         HmZHXYj08b3/IMYKmb2BffMcK6X2Uir5d5A7oZTd63yR4JgLTdBNwzCjGgOmgfJi0jpE
         mRyQRSRpBImNoFH7s8pYZPpdZtnwpYNqwrimE4x6olB9AQKjruXeTJz30RdS0uCDsx3N
         7XPMYkTvDxop88EEXIWBREu+7gQvNMtEBBvtNeTC4rEii+yd9tZQmTcdZDylMR/XbAQZ
         H/Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199325; x=1796804125;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=spDNC5kfXZVZ7+THNQnMR4HAxj2TJWS1G/OHmOqXN7o=;
        b=nULHiKb/3qytJPW+uzvLXAErZEqzBzTt6ilbmw1e5iY+b0jHjwSZNs245DA4gRjqOI
         +kWB0R1bh3Fvg0Qu3yYrIZCZy/dW09ylohDt6ybZpF7xZ9jSBXsYCiD1/Jv6XbOOykBz
         LrWIrcRWoGZOrwPurG1hhjtxWYZT20HTL/mRzY2Phh1KFBJF+9Wf61HLaTj7C/9YjuIn
         lILLSj1o2+jNRyW1OSfUBazq2zDMj+rBy2Ayll2fo4aQD6PhTpjO5Q+N8GbV+spPDIyf
         wnvZisD+BkTKXS+pWk1CpPVS35mWevFFa6D03EAfN+TbpxJ2bEyDtbyRnvhM1hFKwR8r
         oIeQ==
X-Forwarded-Encrypted: i=1; AL+hErH2FyULXDQuK4CYf8RjLIHLgvsPPPSXyXZ8ZzbgHVgEUMDQVXzyC9rQW5qvJwyy+iWvTVBECo2bgwEkCVo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+cMX+4Fvpbqf98Wx8dRC7niB8zIr/ALtzc15qdD532iTzSKGpH
	Ma5JSJyQ99IDVibvtvlDcP3yoTBtc1kR6DwBS0ERtIzRiRlxzSlBndaiJikcQ7BWyaW9dDndnpK
	HdqeSTsCl6Df8D8c/Pxm/ELk2Bt3Ao7Bc3RYWFKUxVUhLLoOC9GLzsW9+adicQlPlLoI=
X-Gm-Gg: AZFdTZfiYDeB9FrqTlp6G4NIgA2uVKNnFB6e2bfETTETn8Orqp0teLMJJoyyPXUAjUw
	GJL9RG3QhdclKtECgYfZpVh1BwFXaGh7pmSl6ixjkrPPdRHklpw9sWknfYTGPeaShUi98mvfXE2
	4POnRna7usPWvGGC9tOqtNUaNuZLQPxl9tzcvqcw/QS3uMUmA22FQEqzo20A4exI8ACvKd/Qq5U
	9FXSBnjGlCxn4wbkr4oY264gukzu37Z916OXACbokJILQddKumxXOVCoNWsmHGexvaDsO8OQgeO
	CBTBD36KI1TxyICBEKUckml11Cm/ZTb5c2BotvCZv3RH5r3j5TyZw4Jw/MZ2Z0g/y4m751bEMrL
	ZHRFZQa/VSgnnOk7B+vFeA8KE4Y6niLprZnaYLK1qJ30dNAGHDBHNb8taKRe+P8B05B4WqX3pXi
	7G7Jwx0b0UCA==
X-Received: by 2002:a05:701b:454e:20b0:1b5:4401:9d69 with SMTP id a92af1059eb24-1b5569bffbbmr33449052c88.25.1796199325245;
        Wed, 02 Dec 2026 00:15:25 -0800 (PST)
X-Received: by 2002:a05:701b:454e:20b0:1b5:4401:9d69 with SMTP id a92af1059eb24-1b5569bffbbmr33449026c88.25.1796199324663;
        Wed, 02 Dec 2026 00:15:24 -0800 (PST)
Received: from hu-ggoripar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b56ef9fd16sm88145403c88.4.2026.12.02.00.15.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:15:24 -0800 (PST)
From: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 13:45:00 +0530
Subject: [PATCH v2 3/3] arm64: dts: qcom: talos: Add opp-level for UFS gear
 speed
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
Message-Id: <20261202-b4-ufs-qcom-multi-gear-scaling-v2-3-e2fe4cbce19d@oss.qualcomm.com>
References: <20261202-b4-ufs-qcom-multi-gear-scaling-v2-0-e2fe4cbce19d@oss.qualcomm.com>
In-Reply-To: <20261202-b4-ufs-qcom-multi-gear-scaling-v2-0-e2fe4cbce19d@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Nitin Rawat <nitin.rawat@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org,
        Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-GUID: 7uExbqGQqX759MbTSynoDlXcR2gGMdgb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMiBTYWx0ZWRfX2Nc9p5mRIYH2
 3gow5cxn7UWj/gJKapuPWo8yS0j0NDCWCyKQDndL0K4pWzAAM0psCDFj+kE7QkVLU0bf3Iw5DEA
 7qhUQN4SGFb36OXpGnCpWMkwLnYmWrM=
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b0fd39e cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=IWAy4dvJcaJ83IugCMUA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-ORIG-GUID: 7uExbqGQqX759MbTSynoDlXcR2gGMdgb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMiBTYWx0ZWRfXyHnK19U18IRU
 VqqApYw9gx5FhJt00BPds3fhw3UkPKBgsuYonzBOcOCqtXxUU9cUV5p2tpHTYXHyywHoni2kkzL
 xx5K/A28idgFUHU+FyKZQ24vxmzWyDsAHBfQKiOU5vGPlqYVBdDW3Fo21+/qgIlGmDSqmoPP+NS
 jjonObg9Hi/hL30YJNthEWyOjmcWk/FIDmUldGgd8t2tQ4IXvALzu2reMj+kiQzCu2QNRfx0lpE
 Q9L7VtKhC1l/JodE786qeR9MkWKiq0j0LthHMor5UhXP069rI3z8c+h75J22SujXON6el5l0Kjm
 h4EW7OBT6jXYkgBIrMHqgObbMDlHulMdKnhwY8udYIlGpRuuRMN7WSDNQDQIJueTDbnGo9XV65A
 3FZ+copofRmPuLavRyzV+vD+M38g7EuXrkrnZK0qost6lWGHOaSv/olQmtW8EZtnFrNtLDJ6z/h
 HOhT27FfM6qI9qdyLwA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0
 malwarescore=0 priorityscore=1501 suspectscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020032

Assign the appropriate UFS HS gear speed levels to each OPP frequency
entry in the device tree, enabling proper per-frequency gear
scaling (G1 at 50MHz, G1 at 100MHz, G3 at 200MHz).

Signed-off-by: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/talos.dtsi | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/talos.dtsi b/arch/arm64/boot/dts/qcom/talos.dtsi
index 1d74e459f892..b9e21108637d 100644
--- a/arch/arm64/boot/dts/qcom/talos.dtsi
+++ b/arch/arm64/boot/dts/qcom/talos.dtsi
@@ -1498,6 +1498,7 @@ opp-50000000 {
 						 /bits/ 64 <0>,
 						 /bits/ 64 <0>,
 						 /bits/ 64 <75000000>;
+					opp-level = <1>;
 					required-opps = <&rpmhpd_opp_low_svs>;
 				};
 
@@ -1510,6 +1511,7 @@ opp-100000000 {
 						 /bits/ 64 <0>,
 						 /bits/ 64 <0>,
 						 /bits/ 64 <150000000>;
+					opp-level = <1>;
 					required-opps = <&rpmhpd_opp_svs>;
 				};
 
@@ -1522,6 +1524,7 @@ opp-200000000 {
 						 /bits/ 64 <0>,
 						 /bits/ 64 <0>,
 						 /bits/ 64 <300000000>;
+					opp-level = <3>;
 					required-opps = <&rpmhpd_opp_nom>;
 				};
 			};

-- 
2.43.0

