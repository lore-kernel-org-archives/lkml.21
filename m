Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796365362;
	b=EnoV8k/9XjG0gBSysrmFUQa24LWLW6HqZHvYlkv5hE6PmgyDureChqj8Baw7lHwLf02T
	 siTe7YDVS1UTkBdAmHGb6vJ98TAD/KFZGOCqEFSUi4qGWCIrbQNeyV1M/M6g+ITWCtd/h
	 Kd40fchaAgwDqx95fL+MLUKTc5EqgpwvxMCZz9iCGGAyo5Gz0qP4W2fuamRQoPM32oaYB
	 Nvrve8lus5zvkbB6V4p6W2d/wz2sPwvZakPJVAuhtjq7+g1kAC/PMso9rVJqHLEAQuNi2
	 QxKZ+OoqO/JBQW4SntgKyY/cd+rQELhRDMaacekMP6EFp0SFAGqd/lUavOM2ndsObgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796365362;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LqXd8CacPpx7jr114dGj8vpvbvgn+aAlsDWlb3g+v3A=;
	b=elfICF34BujQZ8F3kIQkcQGpP4Y+/bwV+Y8ifbrvFNsXqXOC/FKln0l7xepgxXrfmEEf
	 i5NeALJN5xn95eVjc3Q3wj+J8HTkxp+XK+NDvQ11V+GB8ZZskMKUvQOiLJmJOyggINpWF
	 Ry2Yn0s6gj2DsXcj1mE5OIuoDQ6Ly9cRGf3en5BOjZ5bc/N712LI3D9QENviaUNLvZG7J
	 anTtGl3EaGHQzpQYSrLJrvXL7plg1wqjRFxEpMUjiZP9xal6d3d7pORQ+1UDBIaVHS8Mj
	 5knJ4eL9GEXHWnIM97VxWTgYjsM/C485j7yoZlv1lBJ9K+phyyUuVrATZUkupBvRR0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HFtpxDJd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h6aJfZ4N;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41C07606A69C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 06:22:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41C07606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HFtpxDJd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h6aJfZ4N
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45H3iA2770177
	for <linux-kernel@vger.kernel.org>; Fri, 4 Dec 2026 06:22:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LqXd8CacPpx7jr114dGj8vpvbvgn+aAlsDWlb3g+v3A=; b=HFtpxDJd2IITLFvN
	hQ2d2BUF+3RqKUk6QNh93da5G9TeBUHsG06RU8hyY+/zH9wnPJLj/HYWernKgbw0
	5MNRzRy2gyWKuwQLtZkd4CRxQQ126P4hTXCUZ3xZ1EcweBD95h9nIHP3kk31yuiJ
	HCvnyqJGTtgre7R2JVpVO3eX9PTjJ0rNZyNajXv0UrRpaJXTXMQJIJgfM2YtUT+Y
	dE9qUqCyZuCjFw75eAAYEixhCz2JNKPOc0NH4ChrMZJXoyX0ravMnDl9b9hcoFBM
	LEkCcAKrfLawqsQEBLWrB1d8XyOxKYLOMCHf3wxrITgRXXfEO1UQ9jyFToGO3FQ/
	tByp4g==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7s06vr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 06:22:40 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4b76a2b95so589862a91.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 22:22:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796365359; x=1796970159; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LqXd8CacPpx7jr114dGj8vpvbvgn+aAlsDWlb3g+v3A=;
        b=h6aJfZ4NUJbdNLR3O6IBY5PrhgLCN5TUTy0lGGi/SyNuTmutXA+CEayb6VqUIiC1d9
         Gg0JY2XQs6a1EEau03Gx3lj/uuzOzejPbUNjbAKMts1fXMTStTHWPJ6nLb93ka1ORcGp
         X/2LsbMQce24rGHOaCoF291wOrTahCsRJgo5635/wYemqqivME1PFnB6LbClxTbChpTP
         4i+3XUSbennGgZPnSQ7mjfVY1kqLFm+k+mz/RvIcadfBIzvCqpp18+oHdBHuz4FAG7fq
         x++jrKMrwIUQi6C6d/64loOF9bJn2ae2p3quAoWi9j+o17HrI/xUxqtazGz/itWoX4s3
         TAxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796365359; x=1796970159;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LqXd8CacPpx7jr114dGj8vpvbvgn+aAlsDWlb3g+v3A=;
        b=i8hc3r+Zy8mfn+gNkdEAeLH8dvlPhMw4IKNedvh+gT93utkKwyLtvEfVaDd1K/16zl
         f2rJrEl4y+3YM5qBVQIPsy3WceYsGc4U746jXLiQQJh4Z5huiB0wOR3qX6X2IGuGfSwK
         m5zgVPDXb42AvTqgPhusCHo7o2zx8GFoGnn2HaLmWAyIPMkNKn7Co+7qNW/7bIkn6K+c
         p0sVvfMAn0I9qdc74CPwo3ShpvE+KBqiAKiKKhAATQNW7H/MVhwWJauTylOsb7o615av
         Udi8DaU7sPuEVs3qRoRXh7mt+geH5wGh9gOaHWWvF8YOlOMhQlpuq5LFjVYuxR2rA/Pg
         FSiA==
X-Forwarded-Encrypted: i=1; AL+hErGsVUl2GP67djMQgfFg27AlEYe/wIZ4nKDnoOKhlVyMmG6Qbzr5ig7lkfPOoFHxZHHYs5GqjkPKoao/VGM=@vger.kernel.org
X-Gm-Message-State: APuU4Z//XakKcRdTeCKFbH6U/fG6P2blfCLp8fmLMdKyt/NhjjUKYHYp
	Fatbho51KVM/5BljCcZ5Kfxfqs+sR+eJQTbHbPHudD+DFb+4jtl2uwjce6X2JvwgzZlKVucVSuu
	L/ZeyftsdaG+ovao6VySjJVysBn6n/1zMtL6Yf+K+0703CG9drB7eeYuU8fzS+JIGrnk=
X-Gm-Gg: AZFdTZfpKpZwsxqLAfRkZEjoVmtM/S77yUBkxlIayvmsEiwM4s/tdBO8cTI438g+bup
	zQmrsOXIoqKEltpPett4E/wgw5HTPKsVkd0bb5sVg0cPj7XLJCRWhXrI03uPFwUClhhnpxZkJjJ
	tJnxdnPYd1W4qGUIscFVQvpxfVsP6DTvyPptGreBeoH8DEQNcaRNn5YwxeMhM+odS6FE/ieZ9a/
	o2vF0NObyaWrO4kJs4+NIZICUIkJ/OZQ6KjqWS7ADzLbNamFYWU27v/cLxHQxfFhXBQ8sHCP3Vz
	pIPmGEtvOpWcd0BfQRf4WomQekmYQ4Y+4JJA16emW1IF9hjbD2MhpMVymBFbTYRLozaNbCCMMDs
	IP37TKddzJQPZ3AhIShgUYE0v5GMiEeq3svQmWbAOg7riTdKtt++V4B1YUuksXkXFfDFKdiFtRp
	2+wz4JwQJ4q76gPLtk30Ws/Nq5U6+94lSw
X-Received: by 2002:a17:90b:278c:b0:3a4:ad5c:d48a with SMTP id 98e67ed59e1d1-3b5e06a6c00mr809838a91.67.1796365359157;
        Thu, 03 Dec 2026 22:22:39 -0800 (PST)
X-Received: by 2002:a17:90b:278c:b0:3a4:ad5c:d48a with SMTP id 98e67ed59e1d1-3b5e06a6c00mr809828a91.67.1796365358677;
        Thu, 03 Dec 2026 22:22:38 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de1397d865sm806197b3a.56.2026.12.03.22.22.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:22:38 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 14:22:27 +0800
Subject: [PATCH v5 3/5] MAINTAINERS: add entry for Qualcomm Ethernet MAC
 nvmem layout driver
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
Message-Id: <20261204-nvmem-byte-mask-for-split-macaddr-v5-3-13c12a99383f@oss.qualcomm.com>
References: <20261204-nvmem-byte-mask-for-split-macaddr-v5-0-13c12a99383f@oss.qualcomm.com>
In-Reply-To: <20261204-nvmem-byte-mask-for-split-macaddr-v5-0-13c12a99383f@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796365347; l=833;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=Nfsp9UqMJ6DiQf1+fIzWdTQtxzeqAyqb+1WupyFMJTA=;
 b=jtpTqDuLgr7JXT5YKwuESA+YzCq4TkvNsneiTl7cPBN9ZxnboM5GcAiEDDnDzR9341Z5JGaY+
 mO3N+3KogdzBOLpHGVO3aWIBSzXeRO0e/f3fr5ooYKWA4Y8VJZvxAtX
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAyNSBTYWx0ZWRfX62hUWBHaVbV4
 SYNeToit/lHqMKdn/A3dL3tZh+o93+TVkwMqldxrnx+Hn7yLw9x4KYiOAIt9XLIOnxlQw1iBkEr
 AarjsHS+IPUlR82Znb6i9M0YamiQtYOb6HwFSr8a4Zd+UEOP6tgKMOAp51/19RAiB0o+J3t9pyy
 mKA6cW3U4SjxtpuC7rqIhJ1q9vYioH/OcJ94vdZLrJOnzpuCnsGJ0sydEwTefDwFiDW9fLhx8xt
 D+E66Eml8+lID82ZmkX+VV3VZ6lwESNU27dtd6se9LkB0CPgK/8XhZUEc2k0doLNK26FzxtOpJ5
 VKFwaPgtBOsxw5agyL8Jx7M4ASRwQ/S5WxrTCHbShlqilBvAu2aeSO7UMC07jqd6KvS+TDQMlPe
 SRQzaZxdYS2c3+R5fzN8zHEAleEjgL0KIKM7z6KWFDV7bny1dWOFSgmwUd3cxWKHTBR2A9CQeeO
 rzzeDbagaThfGvab4xA==
X-Proofpoint-ORIG-GUID: CA2c3wAIEFczFGRPwPcpX9mnHq7BFt4J
X-Proofpoint-GUID: CA2c3wAIEFczFGRPwPcpX9mnHq7BFt4J
X-Authority-Analysis: v=2.4 cv=AOKPfg2Y c=1 sm=1 tr=0 ts=6b125c30 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=qCPC6I2CVHPiZw1uUvgA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAyNSBTYWx0ZWRfX4BZ6wC/LPgTf
 HmPJB9C80sueTzhRTc7/HK/UoP4Sq+/aBQuOyGe7yx68Qfj+fjXv+g5FgldqWpCXIIVlYdBoRBH
 QEkE5fbJblG6cjMg41+gjYmIANAtRwE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 malwarescore=0 phishscore=0 bulkscore=0
 suspectscore=0 priorityscore=1501 spamscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040025

Add a MAINTAINERS entry for the new Qualcomm Ethernet MAC nvmem layout
driver and its DT binding.

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 MAINTAINERS | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index fe23913b1e43..dfc53bb0bf7e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23032,6 +23032,12 @@ L:	netdev@vger.kernel.org
 S:	Maintained
 F:	drivers/net/ethernet/qualcomm/emac/
 
+QUALCOMM ETHERNET MAC NVMEM LAYOUT DRIVER
+M:      Hongmei Xu <hongmei.xu@oss.qualcomm.com>
+S:      Maintained
+F:      Documentation/devicetree/bindings/nvmem/layouts/qcom,efuse-eth-mac.yaml
+F:      drivers/nvmem/layouts/qcom-eth-mac.c
+
 QUALCOMM ETHQOS ETHERNET DRIVER
 M:	Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
 L:	netdev@vger.kernel.org

-- 
2.34.1

