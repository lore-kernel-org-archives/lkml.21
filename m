Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260307;
	b=xWaWXO4qJEkoZoT8i5aqxtxhPL7j/MyC28z1xqY8K/8Aho2PACWWKCZJNibDYLQku9no
	 1RIlDxd46gj7lQmUoJLZXVEcmdzEcZ/a4znPPj8zv0PyxoBMI9kkhr+rYNnrfpTJbbmgh
	 44sny/TDT1QSXcca8zhCn6lNeCi6L7/3Ir7o5zPAS+9Db3LGt2e5DqXftp8TPE+mFCRWW
	 a+TtpwCGwsrxGDzSmp/jYbTuH6FzxqHw9LmOHwqU/pTbtLZbr3AdXtaTQelzMhsgzQ28J
	 QblQZiN6bI4vduiBVSAGMTAZ1YYfXiG5qe5wZJ/8Rw+c45ZAF4Sg8+DPDwm+peLfong==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260307;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=j0QBjwSu3lqPBZzkI7gDKnWoPd/vRKNWc3CDbwTaIKU=;
	b=QKKm8cW3XLwDILnYb+qHsWpma3Fd+Wcqw8bXXFJVsuu5BIzbSyG/gMs5jLVBncqVr/il
	 s11MH9RhLMSwFfmvjgssUEgzmVcPZygAffTQ2PkeiAmfiEQrbaiPNmn5J7kC6smY/B2I4
	 Sb7W8DytUgokMmvolz4hwR//1tg+iQxpcdtKNYrm7cd/QUVfMrWuNRVOMKDfKXqTmyHz0
	 dIWlB1jlsRVPFWImQ+/3R+BamVdBcXUUPH+svuNjUrbCE6C28p19JMT+mZble4Kpizyor
	 tnsyScmTOv763BMZ7i9yP3zrXZDMVXK2iHl/JYWcUPLvB4cQYE+qrbjaxM6UW/0EnSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XYYvlPlF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b2UqldnY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C5B7606A32E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:58:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C5B7606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XYYvlPlF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b2UqldnY
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjsvu367538
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:58:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	j0QBjwSu3lqPBZzkI7gDKnWoPd/vRKNWc3CDbwTaIKU=; b=XYYvlPlFmwMXW3yL
	8CtCfQ0E45OTe6duaKEAqHaT7Ymak4GyLQjlzIPK5OyrXJHM9utzl0hpyVMGlMcI
	IRqDn432qt7HRZG1N4IF+xZUxdTwjf8OsCMEkZjnxoqZlCXGIXFTQT+yQp9oUU/6
	r01vMYsG/8nstphAoTl6L5XI+9ywxfGpmGZnIzwLjFeYV9/DojnJ/KJxW6tXEltO
	6d9iShfUExIBVCLrFUIxlqIDUdzAAZO+uomInZqorK/Nfq2k/4IBE4LhjxV7iiC3
	TW/prZ3OalH109Fde4DtCFzqn+1K+5l/8axAhu3rQqfdEqCYONLWyCuJ48JLdjsQ
	Z2hang==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2hav0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:58:25 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e0a705db8dso2294549b3a.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:58:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260305; x=1797865105; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j0QBjwSu3lqPBZzkI7gDKnWoPd/vRKNWc3CDbwTaIKU=;
        b=b2UqldnYP8/AnvAxRal88oE8Maoj06XtStoJpeYV1MnmubjKan2ML4yRtRyn9sgQyp
         zhF4gj1RniGCcGfzWRDAbr8dbAo/E0zT27QjtXS295ScXl71YyqqX0FxxuouNdYgwaXm
         5bS3iq/ttSvruyR5wZ9SLzjoD9HjOv+tsGaXxOVsXSohfEtzVaszUFJt/7cp4bnzbQ8T
         8Xorr0IsriFJuJNxgNMPmMDdr4jFUcgUvxdp/iSFNckxSRfBhjtkbI04b1+XpQ58JIVK
         nNfC+BROatLmo3WqsGe1Pe17ly38AFWIafOZNrzMDJJupgYRounl0yCadyglWjBUytr0
         zt2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260305; x=1797865105;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j0QBjwSu3lqPBZzkI7gDKnWoPd/vRKNWc3CDbwTaIKU=;
        b=gtAhkzYZYZIW8FvJMwFVEmmX6Uc17e6pZeGOzoz9QdCSWOBtH1Kr1LrjsbUTybOhE4
         2LGx5gHdrKb58BKaY3+GHRvRsMmkMDG9yGo9vN55Tiw8DhIb0XIOREDqKOWaEi487mCV
         O0RrSzs62kRJ/XfPVmuzmU/8Dn0Vfzc1qbnlPQaEX2pFm6PhHqVC/6b0Ue8UDuP06Ugk
         TBZd1cGtYa68gPnHE8OuKbRbrhJDLSA0rg2zAEE4o4WqVmpyXvETnmcXanHoDorOEzLt
         51S/6kVg2pfNbZT0YeOgL08LvBQcugdsLe/IgJzlOeCLXFpL9+oK/57rfPexU0KONYEr
         8Xvg==
X-Forwarded-Encrypted: i=1; AL+hErFPJDLFxaJXFmURLXyPv91NOyFVtiunbLp2N0H1aGih4M3OQDrngMr29EAyjeVemWUfUzqCGwsi8ddNv0k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhqV5qsrMQL9oFaUzrBW5tdEaj4tS3RRM0sq2UuZebUofIoRkK
	pRGt37iPHBzzvmC0B52uyr+oRnvQNV7H3+0KhQ9Iz/qAH3QLJ5JWogaa5VfwVMXToEVIUwkrizX
	cqAKigG4cuCfqaVuc5qHeO7bBntjjqGPhembzQ7P7UXDu4zjupQwvTFFhi7D23pQT25o=
X-Gm-Gg: AZFdTZc7hyIrrQjMS7supRJcS63nOnaauhHxotcZzR0bm+hKKF2eZjHFe+CLT1MHwxf
	nEKZ3skiUfCpG09Gy7VmxBI1IujHhx0n2SAAPY+ZxwLuZiZjkwY1eKvRTsyw/5OP+j1Ey4MfeVA
	OxZlXV7lduOcs41FcAoCy+I6Jp9OLdXa1PRQhSQM/pa5XIb6DhMiox76rbfovrvJ3BJdrYXiAdx
	/Xt5qKVcm6X/nrHEr5BjkT8UKiYzz30q6lpE1zyEYKPOC7z+5WdymJw23JJw6bXF0hlApI2UPH2
	fZPiXj7GZ2bvIBDcjHsCt/FlndPYvY1YExVMpTmdVRqpOSiXfRZ6yycElD/8AjuCn5eCM5iBPOq
	Jq+x9rHBwWafAdcWHc7k41j+g9qNgQ/9cP/RtRshhrJPsNW1ik9w/C9uf1BWMNVgtpTE6V8hip4
	hDqDqRsi4hn6ENHkerYR0LGk8bMPfbDMXD
X-Received: by 2002:a17:90a:c88b:b0:3ac:fe93:a731 with SMTP id 98e67ed59e1d1-3b8e0746527mr5125109a91.56.1797260304952;
        Mon, 14 Dec 2026 06:58:24 -0800 (PST)
X-Received: by 2002:a17:90a:c88b:b0:3ac:fe93:a731 with SMTP id 98e67ed59e1d1-3b8e0746527mr5125069a91.56.1797260304383;
        Mon, 14 Dec 2026 06:58:24 -0800 (PST)
Received: from yli42-gv.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b6221dasm265609a91.14.2026.12.14.06.58.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:58:24 -0800 (PST)
From: Yin Li <yin.li@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 22:55:32 +0800
Subject: [PATCH v6 4/6] arm_mpam: Add support for memory controller MSC on
 DT platforms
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
Message-Id: <20261214-mpam-resctrl-dt-knp-support-v6-4-d66399ede171@oss.qualcomm.com>
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
In-Reply-To: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
To: James Morse <james.morse@arm.com>, Rob Herring <robh@kernel.org>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Ben Horgan <ben.horgan@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Reinette Chatre <reinette.chatre@intel.com>,
        Fenghua Yu <fenghuay@nvidia.com>, Jonathan Cameron <jic23@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>,
        Johan Hovold <johan@kernel.org>, Conor Dooley <conor@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Yin Li <yin.li@oss.qualcomm.com>, Andre Przywara <andre.przywara@arm.com>,
        Drew Fustini <fustini@kernel.org>,
        =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        ganapatrao.kulkarni@oss.qualcomm.com,
        Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
        Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797260235; l=3525;
 i=yin.li@oss.qualcomm.com; s=20260811; h=from:subject:message-id;
 bh=lfaFaZ1ZmuoCYCoJBITcs6RxBoQBGwuWNk59RPV/34w=;
 b=DXd/9BbqGwUbf5nsXhsRSRiLdoY7phl7BRltjsy+pJfba7er5Qem6kY7ydnjfw3LZoseFF5aM
 sub/lri/h01AdJUvUlKrvUAE64ox5F6aikPw+ci4wLCQPSyKwyisQxz
X-Developer-Key: i=yin.li@oss.qualcomm.com; a=ed25519;
 pk=e/2LM97aSWGBMrxY240URBi9Zi8/kL5hXgB+VHkYvW0=
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b200411 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=Ikd4Dj_1AAAA:8 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8
 a=YM9RNYZJZtWq5EK5GGEA:9 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22
 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-ORIG-GUID: RAmrGOBs2Vw5WT95LnFS2fFK6j18hy5i
X-Proofpoint-GUID: RAmrGOBs2Vw5WT95LnFS2fFK6j18hy5i
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfXzy53F1FM9R6O
 aPQ5TcvlwWeds6haGu/W1KuDvW1HYkZOU+3kMmCYELzN8DPbsfYUeQieKvbR6MC9hBj9o3uCf5V
 jjkLnJwqnHu2qJ4Jp7AvziymMEX6gkM0mLIICjLa+pAJ2Z9QO4uPbTNn9dBG6W36qqCOYmZUVat
 RJ1v+99Vt02D0Tpshnql5AhoCPqL7mSZYKgMQ0UTODZnj5pkqh8JnPMaWLsizjFksbSSn75fKNR
 4kgrqgQg26rvlOoC/uszPp8UMg7bvDiJofw9X1CtiNJWZ41VGnr9DYVGfQFj0zXiCnpy9z1mMlr
 CTJwUVMW7vSV7TTpHOJCpKfXF144TMM4T5BwEdle78M92Ffxbd/y6NHVO1He0wRrZA99/Hk2tqu
 pNEPS/Tenxw6Ev2qgPLrYpIxcuaEXaXIZgDfhRWRixun+uhCMgmuOkiGxbWJv0B5QR54m2f8eTa
 1ziosbAmaU9+lZc/TwQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX8XqRkkbv4Uet
 c0b6lJMmM0GKC7g1iUS60pmbnEc0G3ECvhqlmhNrPWb75YDROr83KjQdpLJXYOjCwkrbIMaRlGu
 RhIHH85zdDBNwJjZF+iC7kKJR3PNtXE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140059

From: Shanker Donthineni <sdonthineni@nvidia.com>

The MPAM DT path only handles cache MSCs. Memory-controller MSCs
cannot be probed yet.

Add support to discover memory-controller MSCs from the device tree:
derive the component id from the NUMA node and create a 'memory' class
RIS, and treat a memory parent as accessible from all CPUs.

Signed-off-by: Shanker Donthineni <sdonthineni@nvidia.com>
[ morse: split out of a bigger patch, added affinity piece ]
Signed-off-by: James Morse <james.morse@arm.com>
[ Yin Li: fix context offset conflicts; use u32 instead of unsigned long
  for component_id and compare against ~0U; drop the arm,mpam-memory
  handling (a phandle to an external memory node), unsupported by
  arm,mpam-msc.yaml ]
Signed-off-by: Yin Li <yin.li@oss.qualcomm.com>
Tested-by: Ping Li <leeonion.muyu@gmail.com>
---
 drivers/resctrl/mpam_devices.c | 44 ++++++++++++++++++++++++++++--------------
 1 file changed, 29 insertions(+), 15 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index bc8d45a3a392..51cb7e691e1a 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -366,33 +366,45 @@ static int mpam_dt_parse_resource(struct mpam_msc *msc, struct device_node *np,
 				  u8 ris_idx)
 {
 	int err = 0;
-	u32 level = 0;
-	u32 cache_id;
+	u32 class_id = 0;
+	u32 component_id = 0;
 	struct device *dev = &msc->pdev->dev;
+	enum mpam_class_types type = MPAM_CLASS_UNKNOWN;
 	struct device_node *cache __free(device_node) = NULL;
 	struct device_node *parent __free(device_node) = of_get_parent(np);
 
 	if (of_device_is_compatible(parent, "cache")) {
 		cache = of_node_get(parent);
+		type = MPAM_CLASS_CACHE;
+	} else if (of_device_is_compatible(np, "arm,mpam-memory-controller-msc")) {
+		type = MPAM_CLASS_MEMORY;
 	} else {
-		/* For now, only caches are supported */
-		cache = NULL;
-		return err;
-	}
-
-	err = of_property_read_u32(cache, "cache-level", &level);
-	if (err) {
-		dev_err_once(dev, "Failed to read cache-level\n");
+		/*
+		 * For now, only caches and memory controllers are
+		 * supported.
+		 */
 		return err;
 	}
 
-	cache_id = cache_of_calculate_id(cache);
-	if (cache_id == ~0U) {
-		dev_err_once(dev, "Failed to calculate cache-id\n");
-		return -ENOENT;
+	/* Determine the class and component ids, based on type. */
+	if (type == MPAM_CLASS_CACHE) {
+		err = of_property_read_u32(cache, "cache-level", &class_id);
+		if (err) {
+			dev_err_once(dev, "Failed to read cache-level\n");
+			return err;
+		}
+		component_id = cache_of_calculate_id(cache);
+		if (component_id == ~0U) {
+			dev_err_once(dev, "Failed to calculate cache-id\n");
+			return -ENOENT;
+		}
+	} else if (type == MPAM_CLASS_MEMORY) {
+		err = of_node_to_nid(np);
+		component_id = (err == NUMA_NO_NODE) ? 0 : err;
+		class_id = MPAM_CLASS_ID_DEFAULT;
 	}
 
-	return mpam_ris_create(msc, ris_idx, MPAM_CLASS_CACHE, level, cache_id);
+	return mpam_ris_create(msc, ris_idx, type, class_id, component_id);
 }
 
 static int mpam_dt_parse_resources(struct mpam_msc *msc, void *ignored)
@@ -2543,6 +2555,8 @@ static void update_msc_accessibility(struct mpam_msc *msc)
 	} else {
 		if (of_device_is_compatible(parent, "cache"))
 			get_cpumask_from_cache(parent, &msc->accessibility);
+		else if (of_device_is_compatible(parent, "memory"))
+			cpumask_copy(&msc->accessibility, cpu_possible_mask);
 		else
 			dev_err_once(dev, "Cannot determine accessibility of MSC.\n");
 	}

-- 
2.34.1

