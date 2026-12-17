Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496066;
	b=c4Nea09YRGe8ZLmdFWPQXbUTNXugVc+BrlrxecgswmkZX8dAWv/+n5seHVcqISMeVRqG
	 WyPmjIz5bJtgUX1B/iSvHW2fDZiDzlDT/wNHhqxJ1Q1zoQ9DcsJ8JYIPsUOu2MOSYVXS2
	 envJ9ZGEVLmRi4Sz0VY1/FylaraPmTLQLI/hbM3zZsklGdh0kjhpuym6EgHla5/nl2rjO
	 0s85LzMfQ6WParp/Dn4QIvczeVdhQpwy/rm68L9y05UNSMZ05N7hCRF65MB2rrBk0XlDb
	 nF6PAhnv8XxoiuzdxRYTTGPlqAfUbQqoUcRRCwqQWg6R46YQyzfJSD/XUFi85Gc4/+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496066;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dtcUfnhP6SZg68aIdQj/e/aCYfg2aGb0F161dl6cwPE=;
	b=3HlGLiAMC4PE0mhrcuQmr/7M9iSPPIW/9izB6JO02UTo7vS2vpqlBChEdgEI+rtGFoeW
	 Xoa5m/4Tlxch5/eLK+yfTnsNzzxbDjcLxYIOiw1D0A71ErwdZPYq3VcBHcY1kCcEhwpZj
	 up2CDbn/EhhRCufVzGsAWHMFnzHFJkBNRHINev4nK8VHkRh+hyVrfqkVmOzZ0FwNZlEtB
	 N/H5gqKgm2c0RriVgl76cl+CLNYthAShNLNyGim+HTDB64jk8uroioFGJqGatKtIwpclH
	 MbFAawxsD68LKV4kLdz0OJkkyyMI7TPwEI6+aohYuTYm93KbAQbAMbOwGOVqG3KiKpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E+3alr2W;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F09fxWVE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 473C2606A68D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:27:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 473C2606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E+3alr2W;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F09fxWVE
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c2WU4071279
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:27:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dtcUfnhP6SZg68aIdQj/e/aCYfg2aGb0F161dl6cwPE=; b=E+3alr2WCdmhkAjb
	w6Y9e50g0pmHkZmDPwlNir5iqKhl/lqStAnXocXNAwbPqTXRdMCYGG/yvnz6VSoj
	38tekBqne5k0VdPJ79kmnpGEDOW2dVD30K/zxkuCN2sFgzKic715FLJl2KcHlc8+
	ThO3a0kTM8bJxDvBAB0LtssFKoVXGBEcn6JAh1+CZVz763uRi7Eib4KbFOasMDPu
	PXJMqtPw0nLn1ScTymrLLBZQy0x7V+4xdgKgiaN0W1xVle/tLfwTlSQntsEl7G5y
	JzKlGe3LRUsI3UcuHy2hzcunrJRN5Gy86r+fN4LN/ga3lbbsVw1gm2EqYm0/hS0J
	fY6e0g==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h42mk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:27:45 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e4825e0729so622344b3a.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:27:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797496065; x=1798100865; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dtcUfnhP6SZg68aIdQj/e/aCYfg2aGb0F161dl6cwPE=;
        b=F09fxWVEiXiqvQzB0vfQKNBUVHizV/+EIGtXcSEi+oJg0rN1eq1j4BRmWaSIKWnWz2
         8iAnDkXtarnt6JYi5az/jLvFCi6aiOnfyOtljRGYwV146HWUCI7KLNM+HS8bq4PHsjjh
         kNjKNPTMG09rFVHu/IZPBROW7YIRFttSezXE+kzV1yieGjtVENlp9LW+vb+2Jdi4WyeA
         bJw4awqP7ec7EL+8sIefiWGW94mz8M8wvNPYeYuu/q9hijU8/9k94ndl/bVOI0V9twMK
         Y8Ebf65Z6N2jZkPY+zQJ18aD/Bwft30pthhCMJgHyNJhFAUBJjQn7WbJjaiwAZd+sK71
         Z5OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496065; x=1798100865;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dtcUfnhP6SZg68aIdQj/e/aCYfg2aGb0F161dl6cwPE=;
        b=y2s8hw9wtH634jRBDO62ZEeVTgpLZvrNEoGTOBt7SMvBD52Aryc4z0xz2o38nZ14q2
         ziLiC2yw0npJLX/HDNjN7hHJRU3GpyDYyoc0GcqVpUJ+//fTFRaPt2A+kMJz6KzvXNzt
         cBm6TIsGQPlRx8JoJJnro4u+k0WPLKK6OgyDdh13yyvMaQ73Ngoym3TUuOvZ6PZ4yMvP
         BKYfbGOi/fu8UGbMHdaMoCrYCRxYkH+G+gljFvZVZYjSCW+Ad66JnItRzQ6Ffrzu7kRn
         mHl2xJewfZOchIZFgzBIZJt2O7Q2GlTd4bhJQdqc4KISjHkmCsTAbCl81TuJQa8INsfE
         7C2w==
X-Forwarded-Encrypted: i=1; AL+hErGq4m6rJXrpvJovAnxsyiJwUuKmclghR7OH9gd/p69bURw19F3Yu+llMDAqAaRMNRlBAJVHBDrpbyPSKyo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGurWUASILe/emJLDRDSzUOIQVQUkXwV8MDtwoWtlEBR3jGTb/5
	j8/4kXVZMrmY/ppXF1t2bdNt9SUyqZXsWhw6sncC7cGKI0cMwfynf8RuwXKqr06ehfWOf4gZbmJ
	5n11T3aVE2Yl/UXEPdbmg5kv8exTZSFeKg5e5DSY0yemWFJvQaVs1B2mc5+Z9emikFWM=
X-Gm-Gg: AZFdTZdj66QXKA4eXnltqZiI9YRpfqnfYxHZ2nL8so+FlBqcHSEWA5oGNc8kodtIVQk
	qRZPtk8eWq2H1cDz7j4T7BB1Q7NcMEHrIwj47pGm2vJNAbrJBkvGwix7d9MFNhpOltUrsDDkff/
	J1x9oKNx0rxH807CvMi1/vGYfEz4Cheq6Q9tYP6FkPc35UvxZhm6RozMGcwopMz9/uRutdkuW8a
	UNNhc9iIDoM9dCGCTaIoEgNycqewQxbXnkEzWZ6TkEbztTzlRS4ww2diamDPt9BqVYx003hmZfR
	DroLpo5FmWGl2+FS4+rXMgNJVLanfGf9PFx28xlUqxQWh8O0eo+wN1fwB+CLKAz0wQH8Rss3Meh
	SnqAOkytSwHebEVgLFPfKXlp+pJhDPw1ayNfnWuoqDNuRud0NLdx9d2b9VngTCwq/noxJEqzFAm
	FotHCiPX6bpMQJvjOo
X-Received: by 2002:a05:6a00:8d4:b0:8a0:3ed7:939f with SMTP id d2e1a72fcca58-8f211bddd5cmr820085b3a.30.1797496064664;
        Thu, 17 Dec 2026 00:27:44 -0800 (PST)
X-Received: by 2002:a05:6a00:8d4:b0:8a0:3ed7:939f with SMTP id d2e1a72fcca58-8f211bddd5cmr820074b3a.30.1797496064200;
        Thu, 17 Dec 2026 00:27:44 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef887666e9sm7529100b3a.22.2026.12.17.00.27.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:27:43 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 16:27:22 +0800
Subject: [PATCH v8 3/3] MAINTAINERS: add entry for Qualcomm EUI-48 MAC
 address nvmem layout driver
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
Message-Id: <20261217-nvmem-byte-mask-for-split-macaddr-v8-3-fe594aaa9653@oss.qualcomm.com>
References: <20261217-nvmem-byte-mask-for-split-macaddr-v8-0-fe594aaa9653@oss.qualcomm.com>
In-Reply-To: <20261217-nvmem-byte-mask-for-split-macaddr-v8-0-fe594aaa9653@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797496049; l=928;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=/+JvHM6Wl8EeXm8roM3gQ/YnlkfwDbKHSPCteerji04=;
 b=/dX85/q6PBwffJlQuFa9ly4YP4pecUT+uwS+2931w2SBujoLN3xiEYsQIjqrEbBoz6Tr2XFow
 avhVajYlPxyC3k0cu/kQKj5CjOK1kTVf/8vlFvD8Nay5Q3mHVlKPX7g
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzMyBTYWx0ZWRfX5enKtycrUBrJ
 BlfFiP+Fe5TdLycgkmaNs/+Zqt0X4Yp22BN1t3OrWIqV22YEZl5ivgOm83iduw5NJF0jdo9NZx5
 uxgiJ48pi/iJnEzA/5EW4J/SD825DxzmEPtkhiDewpzDqm693DPuZY2XsKADOGcK95MaiMspcVP
 PD7wN9E37r6IU/7l7rKGOHXv0YbJ4tgr1hDMLDDtqTIXYKG6vc7oAzBBN90kMRF4cJTuZJHJfec
 3Dmvgh8qtqrdtLXwtMr9nif1iDkOh5czHakMIo1cEAUx8xQY2Vr9WCBlzbuxxbnozXAdStbOoLj
 akZqDXZVzC5oVlf39ea0qoB9pCqtHhUf59yTJVUw42WxjoTS4AdzSSFv4mIa8fNQRmMrvZ98ZwO
 ven+En/OcntgC0lrw3qZ0AaLZxxX6TmE76gEjMDIskzVQYAFppdrnIa4AvD6fSWX8OtU3Wm/YBO
 81NZaOSOP796S9LcCuQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzMyBTYWx0ZWRfX5qV7D/DRLE2O
 0zloLeTm2gePZnQpUxjA5hiQZsLQeK/hQlQi6bIFagxCVPcEEXDBidDD239La/Ti6wfu1hTTSxx
 6XpfU+HybddTRmHtQRE0klkJe7XPiTw=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b239d01 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=qCPC6I2CVHPiZw1uUvgA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: TQSgTBRU6wZwvPU1oZ35ld7OqUd6FWMo
X-Proofpoint-GUID: TQSgTBRU6wZwvPU1oZ35ld7OqUd6FWMo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170033

Add a MAINTAINERS entry for the new Qualcomm EUI-48 address nvmem layout
driver and its DT binding.

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 MAINTAINERS | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index fe23913b1e43..f71b21a50762 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23041,6 +23041,12 @@ F:	Documentation/devicetree/bindings/net/qcom,ethqos.yaml
 F:	Documentation/devicetree/bindings/net/qcom,sa8255p-ethqos.yaml
 F:	drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
 
+QUALCOMM EUI-48 ADDRESS NVMEM LAYOUT DRIVER
+M:	Hongmei Xu <hongmei.xu@oss.qualcomm.com>
+S:	Maintained
+F:	Documentation/devicetree/bindings/nvmem/layouts/qcom,eui-48-addr.yaml
+F:	drivers/nvmem/layouts/qcom-eui48-addr.c
+
 QUALCOMM FASTRPC DRIVER
 M:	Srinivas Kandagatla <srini@kernel.org>
 R:	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>

-- 
2.34.1

