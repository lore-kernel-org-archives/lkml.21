Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797646635;
	b=MWSMLILrB31LD/zCmc6ICqSAAsrTFvfaFWEc7glLBJvS0yLJgXZ0NVVjnlH62W++FhTH
	 mpSwLXeNX0ZjlU8uiFNE0qYnkGtRIB/9Ee+L+jbeZhRhS6GHrpgWFW9TV9fFTHli+c3Sa
	 x7HbLtV65UCu9z59X/vc1V8FDryLtevh3itmgPWirOon6IJM5AQeJxa2YuRCn1PxJKhhj
	 rNqAPFGuu7kB14u+qUPkgzV13FRGFdu3CECdnJNgQQ+DkItTImU2n23qK7KdBTc6yk5vY
	 ZV9c7K34co5PnR2CojDLCV4LXrvpHV0Z0lJuQo5lXLoQi2IiGXJfNofp3orWt8DtgLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797646635;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mSckoYsQC+5BAB/GNK+u+Ehg8cfG/Xg6z6hrv76LuvA=;
	b=tw8q1E/LzJTn2LESgtubJOEgHFs2ygOnutioxWB4FXtoGPx6If5S1QZlEyoJEEM+E+cj
	 V3REqdKEHZf7ZZMVwiLe7mixt1uaDk/ZDHWb3CX+xu6g8Lb03awF+ViUJHf5w5B3bJBAK
	 Dnl6OVpQ4RZyVOM9/42fiRkHUoLqh5LL71VXn9JTbFkQkyExHHc9nsL7Vz7bxs6eaJ88V
	 E1q3x+IdMhrBbu+tNtIQiQ6q23QCz64P61+mKPatfUKglvluMWc1XVVRcIoaNbUhpBKjm
	 ucOhjsrTFBXaxWGj+lb/fclRV33En/xzhkPQ0qXAdCpyLAaXHuqn6EN7AmJn5TlewQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bqu1+D5K;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zi+CNPd+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8182C606A333
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 02:17:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8182C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bqu1+D5K;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zi+CNPd+
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ0JeK41309012
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 02:17:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mSckoYsQC+5BAB/GNK+u+Ehg8cfG/Xg6z6hrv76LuvA=; b=Bqu1+D5KJTAw5cnd
	HI6wp8JAL1CXjNROX0l8IHSTSApwTyKooCzh3PJGXpaaqYkpLxFWNo35Nwmj27uT
	oIhp/AAwY8hm80f4k6qDPl962KPz4MMKs4n32zGVTGaP3yk5Ga7yE/HL/aDMwR8C
	dhbOVFckbe4njyX+q7AmEBKBnBM1qOO/m63w+eELwKkE4zYXq7EzBV/yP1JyGDs/
	Ydi6DB+jgAgWenQFk9GEQEme/40LsW0MWkgtlbAX6R/qgtANocSoIzqipMii3Xb/
	cM9a3IrcpB/IwDu89bGozrqZG62IaJdpqwo4ZX+J39++KX45QksJzPdtF0Q7n4pV
	ivJaZg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnf9nr7y8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 02:17:13 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e2f375c58cso1845449b3a.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:17:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797646633; x=1798251433; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mSckoYsQC+5BAB/GNK+u+Ehg8cfG/Xg6z6hrv76LuvA=;
        b=Zi+CNPd+F1TpbbdxrOk1YjfLbcaovYoKzqbxCKBfo5xl11QGu9wagwMBzOFoOUGm4m
         hsHyCeBHiRwuZR7vyAODS2qpTjlSj6nnbB48aDIG1PIYpcTu1qKxv2b+WouUTPBM7vfi
         yD6OBswloHZYJr/lK1yg8WHfotITnC26SlF43xf7re4XUbjXVjAxEdlhk5mtiSjXg6P0
         y46wJGlqVL0rh6gPwPHLb8tJRNPtDF6F61VRbaz+BpHWWFONOR9gQqXEugkEmwjAh1cZ
         +HyI9zjgXrsvImxqthFoF5T9uYrk4TqupBXQPETVz7qvTMW0ljyDZOJe2votQDTdUF1d
         Tixg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797646633; x=1798251433;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mSckoYsQC+5BAB/GNK+u+Ehg8cfG/Xg6z6hrv76LuvA=;
        b=lso2ZlDclAeJtxkwUNPYa9tJc8MSPzyPeEfs8VPTSKdQUXfdR8mkvJRe+eybUWB4VL
         H94yNc3Xkl/DzWPPoabCS5Tsb51pBke0Z1ZkID0oWGW47ToTN+hFyO1Z2OmlMSNNxBkR
         mLIRAn8VFeWgLLjZLfWyNT5CWF3FDPpmUWOfOmZcj2N7gCWiCHxG0jHtnufhaG+DO7c8
         jIOIpvPb1ZXHsfYvkbsQ/grCH1neGyPVwdi6/uR2/BIQaET+uWr4Ru6LQ6UGSSArpma/
         K7Dzq2PJZFfRkOmg8JDn7RfptxDUiPlBNNghhxjVH2WtX54Cuxx+OD9famIpk8sSSkvB
         wUlw==
X-Forwarded-Encrypted: i=1; AL+hErHhtgVaXS/eJoh2a7G+R56UtfEkuo5GYA+goqFCwmsFZiFFedZa/qwNCG0KATA9zN9VHGQfm77hEMLIlDQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcNlU8suM/kqOfo8e0IRDTmVWJKKc64ctKT4i4BIwyzmvOYbuN
	LvYJYuvOL+7OwfB6W11ncAS/1L4FUbWgz9iCorUizVcCaso8/Q/xA8KjCTGzTBozMZnHRPmssI8
	wK+uwmn+8230HnC3oyRvE4JXll1FlFq7inEEWzTFRU3AJoVTr1Z4FQwNAFttS0Aswdm0=
X-Gm-Gg: AZFdTZdPBjG3cuuGUPVpjaPVYl390neN+kpDyI/MtasGN/Hk4Z56jRVPbj1PXE/J+Kc
	Ko0LtgalI8hpYlBsecu0qLnRLPSKH+OIlCjg8FqXTs+mvXJVO7WlUmeUMRt/tsktwsSipnTxqUs
	BddSLu+euP4/BAqw2JIogE4oU6SiAtSxFyqTfcDc9baj00YgxvTf15sfoAKiEYuSEvAsmhDS/pu
	GseE4fb0ZGWKQjkEjcRH1GATgCcZxS09n1/2Xhjz3ilh+mQMEF+AWs+iklvqR91ACLUD4iP1gAv
	kJG5/cFWPhDVCHm9UrpeDbrvozQTNZqa5u0+bg0luOE3MDqSoJWqVwIzxG5kDHWxYfDelblsymR
	YGb2LYvkdNKtiKh08NrLLMSVfzW1d5c9mGmNtAryFhykXnH5MEyJUAXaax86ANS/Ye+0otrFB6p
	jOgCA+rmw/ea3P1uT1968=
X-Received: by 2002:a17:902:f787:b0:2f5:4c9e:8f29 with SMTP id d9443c01a7336-2f58ccd6031mr2677115ad.41.1797646632586;
        Fri, 18 Dec 2026 18:17:12 -0800 (PST)
X-Received: by 2002:a17:902:f787:b0:2f5:4c9e:8f29 with SMTP id d9443c01a7336-2f58ccd6031mr2676975ad.41.1797646632151;
        Fri, 18 Dec 2026 18:17:12 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21241csm2168285ad.20.2026.12.18.18.17.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:17:11 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:46:04 +0530
Subject: [PATCH v7 8/8] PCI: qcom: Enable ASPM disabling during link
 retraining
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
Message-Id: <20261219-bwscale-v7-8-060f9fa00d66@oss.qualcomm.com>
References: <20261219-bwscale-v7-0-060f9fa00d66@oss.qualcomm.com>
In-Reply-To: <20261219-bwscale-v7-0-060f9fa00d66@oss.qualcomm.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
        =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Jingoo Han <jingoohan1@gmail.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Rob Herring <robh@kernel.org>, Jeff Johnson <jjohnson@kernel.org>,
        Bartosz Golaszewski <brgl@bgdev.pl>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Manivannan Sadhasivam <mani@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, mhi@lists.linux.dev,
        linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        ath12k@lists.infradead.org, qiang.yu@oss.qualcomm.com,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797646572; l=1054;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=i67JJonpgwfnxwDe7I+MDq9tUPpBUXXs5wrlDi9wsFQ=;
 b=YKAim5Zxr8AbRjqm5P54zO9n4+KcugyhTVS7FyNkinMqNzBDoaiGGAGLCwVNZfW4XMZ6yMLJ0
 475RZ+LzOwdCiq6qBc1eyglcZqZbIzGUDZLByFeg+5mUputFzoogS6c
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b25e929 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=HRYS-n0XVFqaSR6kwB0A:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: 7KCBG4VV7qfbmRfzgeycx8m0lHKWGIJu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfXwlBnHtxFfjhh
 EFGr3FK0KiDS3bmctfLJf8ETn5cJqF1nTjtlgRA/48o1hfrPb77AkXl0EtEEIPZRACsr6x1wdj2
 3DoYrFl960skW0eyTYK3wRcZWl4HznJzkGf1CZQpmS+1CV/4t+b1XUiFQi/9BMcKHW/zzrlBd7f
 4CpU6ppITc1rAqvqP2iuInVyZaDSEZaNjqDDMeBHQynjEIuR8t4ooyund3asbTYE1/G3Hwwy0Ir
 Xm/idAT0WU01GNEyuwjmasmQK/M5wjqHfKRVtGs7a4MrWY1AE6vi4HBXak70gTYhVPRNQt0ujlC
 c8PSVluz5DBCOtPBCmqYdEQ4BOAh0zI8BAO/zQpBHHLRRxFQ7xPSTw7nvUEOaacj+lToMDphRnb
 9yxyMi2HmDy1wB/h8dXcipNApJcaSIeN6QvjXeWYUKMStBU/L0bxdu9FRHOa60Lwpe7UaUQehyX
 j99lS5dBF2wiVrOhiiw==
X-Proofpoint-ORIG-GUID: 7KCBG4VV7qfbmRfzgeycx8m0lHKWGIJu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfXxVv13Pt9s4w3
 urk92RUD1nVZnPLfqff8FZpttkIE98+I2yo3m9WagF0aYi6xYFpOsZi42136JpQk57eSFP1gcit
 e8MGoR7ocim5LRdca1A0pp6XMSy59Jc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 bulkscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 adultscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190008

Some Qualcomm PCIe controllers have an erratum that requires ASPM to be
disabled while the link is being retrained, otherwise the link state
transitions during bandwidth scaling can fail. Future targets fix this in
hardware and will not set the flag.

Set the disable_aspm_for_retrain flag in qcom_pcie_host_init() so that
the PCI core disables ASPM around link retraining.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 drivers/pci/controller/dwc/pcie-qcom.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/pci/controller/dwc/pcie-qcom.c b/drivers/pci/controller/dwc/pcie-qcom.c
index 3b30e483874d..43b91c9e0adb 100644
--- a/drivers/pci/controller/dwc/pcie-qcom.c
+++ b/drivers/pci/controller/dwc/pcie-qcom.c
@@ -1522,6 +1522,8 @@ static int qcom_pcie_host_init(struct dw_pcie_rp *pp)
 
 	qcom_pcie_perst_deassert(pcie);
 
+	pp->bridge->disable_aspm_for_retrain = true;
+
 	if (pcie->cfg->ops->config_sid) {
 		ret = pcie->cfg->ops->config_sid(pcie);
 		if (ret)

-- 
2.34.1

