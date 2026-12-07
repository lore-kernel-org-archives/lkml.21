Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641140;
	b=kmrlDu9I8NlckXUDX9heUSEJtaygB9WJltlZT5fIHHYGJlVCJCT8amcR/B2SFXrJNHSu
	 98X0Pp5en1lY/koy8BpuBJSNP0JYM7DjrRly6/TN5XKz744WIfRGPOv/Y/hodd3krWKCG
	 ez5K+OXNAFw0tSYxNxYOsGNLlwmv7OsD6XMTqaF/a+8uMzcVvxVkMzua24GkTuSOsPJLh
	 jNqTk/5sMrGqVejBdW6evdXAaKvjrwC8xI5nVhjoBUZ8t4gvJ4OfWSwvmzgOoazMP8UWp
	 Ev9KyvkU/RievyHWTXPNzAdtbVek2c41+1oWfASy3AebUPFjmuvGaBvOIYDV65bF2JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641140;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LqXd8CacPpx7jr114dGj8vpvbvgn+aAlsDWlb3g+v3A=;
	b=x9GfejjFvN429y+nXyj73t4TOGSpkszLg5EbdvzNS+qFPdPi5zvpAwqoobR4WrNU6lHN
	 Ent9L1tVH8YnDgqCW+yDceGvlpYdnlXKMyKJJpL7i6XDprJ3beM9ti+3ffLfAd3sfFm/f
	 8LvbbdBhpB3KFw4If3VssIm0tjdC+t2bDWNgP+tlABGnf1pmSrb/Yiy9AA60xH9xyjAwT
	 qi86BYugJkee97t37lMJzvUWPutx1W+IfcOGXwJx6dswaR6odNajdKICLEsvR8pzSTfna
	 z7V3++2DqoSwFFAGCtcyuxmtmS/wqe6NkG5OWQ9tn8vIH0EWX625/jbfN1ZO611UFGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gPcgRDw3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MHQ+rI0m;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FE82606A339
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 10:58:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FE82606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gPcgRDw3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MHQ+rI0m
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQI273347939
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 10:58:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LqXd8CacPpx7jr114dGj8vpvbvgn+aAlsDWlb3g+v3A=; b=gPcgRDw3VGU1gHg1
	wdi6j/RXHjBC2jvwuKEAte0bhWRPwDPVOQ6BjFYrGqxlVIwos3tOGujysY2gmAxj
	a3u5QJYYGFKp5wD6y7mNALpSxgK1dDJ7Kb4n6Xs/kBU7eUBY/5MbVLPQNTaKlMhw
	l1V8NDc8hR3Sbx/3MyIsxbxNKR0CMggpvVxp/1iCYbRwyiBfpLLHp7mNYOuECsxq
	nrT6J7j+4z6j5/fCTTTgzCf3DYpl/7IEPKyASrYZ1bdkJi49Dxw52jCITpnnG8YH
	8GWNpxLjGK4KuF2rs0mkaTwO1AyVYa6A2uEFr7j8Tt125I8juHrxYE4vgMCl/P+m
	NoPl5w==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbk570uc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:58:59 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b41e8c1ac0so5062288a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 02:58:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796641139; x=1797245939; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LqXd8CacPpx7jr114dGj8vpvbvgn+aAlsDWlb3g+v3A=;
        b=MHQ+rI0mHr4eLTPpXF7wPf3mfDcaaixTs/7X+qcGDDrroY8OBjzDBP9CStYQl8G2du
         PY2rYvM6IW3iy9jDlvBfVTf49XK9EEWeZKJXNw0lg6ED7ua4qVr5sdFJWG5MISeQLeTZ
         oRlYx52M1FV5mmoANTgmTC5ihLlw7oCiE+Zv7+B+VGoOrBzP2GV1ZlACxyu/qk1ZjfO0
         04GsTBioZrr5JezpIf6ho4elitP8t6+3USr/n7fjGFHyknYN43xijg0TRKZbtbSDiDwJ
         r77B59MNlffxMKmhrBCa8QmCqafVQspO50qkGhJWKLBarXrfFLLbAAySWZ71MnGJRQwZ
         N22A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796641139; x=1797245939;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LqXd8CacPpx7jr114dGj8vpvbvgn+aAlsDWlb3g+v3A=;
        b=IPjpIBN+dn6MYodzo0VLLYgMo7FLaZMMAMzBvGe6Rj7+vWCNU2KkFz77ZaXm7vOo+F
         vYTvkhPl9udQqe9IkKbzMSui/nWLlZLC8s/6OqMPUhX4fRQ/6mfVxPqHBrHUuQS2DbUA
         mN7fRpgyuyEiq5nrosf258QxCtrkz7O6E/wn2w4JpVbcC24L/HAknFTZzyZyqDxqpu/G
         Hx+cerKBO8X1Spg21oidCgc44NrTllUSDYW+PWmwN4fknPDD/HgIFrfHRiK2r3WxReAf
         CLloZahXpAAu3Nhl090lKmT7xaWX7ZfiXtZWq0tVL+u8U/6Z+x+dm3OM6pJegjZ+A9Or
         KaQA==
X-Forwarded-Encrypted: i=1; AL+hErE8m30Kk3tr0Qv0Vl5LiPXEvEYBKbhTNrD/8seypi1DNSM7/sDg8iEqdUBvZSpK0HKuIuBIHntcAKxwbng=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvLJQVPxXEhEaQCtsCMUXOlXycwvwUuDKMorIFws6IAyrp2gYS
	ulPI6uvm1MEtUxV0o5aKu8/KXRDTRkZy+ykwt9Nz5a7zIwbbGUXPU5WchaqSpPdHubgrUtKahz5
	ppm7VkGt+OsYI3V59b27a7PPezjfZD1KBeWqY/JYFzRiBK5NvftItvE2f5u/h5K/cTKQ=
X-Gm-Gg: AZFdTZdAPcm8e/5WjJyY8cbCZByR0kaesHXyEjkwFool8XfXbs9JiIxp8J/UHqhAKRX
	mqkOthcE6tAxSZxVYpS9hngp5+l/uSoXh07bnhdv4nxe+brN3Ism42DXdCfDNkULwv/QcH0JQFp
	jJoXVyw4yCOukmnajoR1PH2gT2UcLpOKTa48K9dOCc3DkUZEN5w4CH17px2Urymj+wtlcKEreB6
	C8HZx4Mlsj4WQaA4g6jenr1tz6ZczNCElB3GEiHu3RVh1jNkdzz6cx74e85JUzkdWth3FLxDNl1
	3znyOLSH/WvzkPE4lYG7nCGP3pIGWtob4WDwR5OBVoOX52HwxrAcP/7MvMoqO6glsXHqvl/k0aq
	CSPRGrFncf6nheAriUd4ky01V/lYpwO2bdjX4kNxp8KN6nzJj75NkbD7O9fNHsmYEyoTWSt7dUE
	XilvykyxeXkGbkCBf5pnWYPbBe9IyMRFH8
X-Received: by 2002:a17:90b:2241:b0:3b3:cae0:2b6c with SMTP id 98e67ed59e1d1-3b5e067825dmr9752675a91.34.1796641138614;
        Mon, 07 Dec 2026 02:58:58 -0800 (PST)
X-Received: by 2002:a17:90b:2241:b0:3b3:cae0:2b6c with SMTP id 98e67ed59e1d1-3b5e067825dmr9752663a91.34.1796641138183;
        Mon, 07 Dec 2026 02:58:58 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm21914978a91.12.2026.12.07.02.58.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:58:57 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 18:58:40 +0800
Subject: [PATCH v6 3/5] MAINTAINERS: add entry for Qualcomm Ethernet MAC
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
Message-Id: <20261207-nvmem-byte-mask-for-split-macaddr-v6-3-a2598b14abbb@oss.qualcomm.com>
References: <20261207-nvmem-byte-mask-for-split-macaddr-v6-0-a2598b14abbb@oss.qualcomm.com>
In-Reply-To: <20261207-nvmem-byte-mask-for-split-macaddr-v6-0-a2598b14abbb@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796641126; l=833;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=Nfsp9UqMJ6DiQf1+fIzWdTQtxzeqAyqb+1WupyFMJTA=;
 b=pk/kRvOw/Z6jNU9rDGvnanvWORt5XUj04oCKrYyYXxvv52aeIObFFaE/CVrSMkNSnliqCCnik
 bWyqlZsehWED9SvdfKWAN+75xGNxQFhBc6Rek36uFvNPKAnaUDNGP8K
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX+nD0IcscxSV7
 vvrZxj/Ysp1keAOjI+4pkw5DV0iQ6Zu3fGYppa6XNfnwUHfMgv8I5OSZvkW0fsJdjCpur+5J3RY
 tEIR1Kul1pf5iH6koKy36tsHIuWGX8w=
X-Authority-Analysis: v=2.4 cv=S51MU4sP c=1 sm=1 tr=0 ts=6b169173 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=qCPC6I2CVHPiZw1uUvgA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: 6D4SkZo9n68RlnaLNehetnBbc6GIp6Al
X-Proofpoint-ORIG-GUID: 6D4SkZo9n68RlnaLNehetnBbc6GIp6Al
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX59ga7EOf7pHd
 V3viBbG2mH+jKiq4RFbrAGk7Y8iR5GdjqIXwE9RBpuSfb/xO1RNaCooxhm0+kIP+dAu5P8DqRL/
 42FJj2joVjS8LWKaemdOw5EX+HHklU2HiTImNJ27AGRweMhVDLr3mmrcuw3cvjeNzDZ+RFv7hJJ
 XbvG294T5V0mCPXX82t7wScSff0J6R/mINOVCigtxeZZNb6CMsEubHYDEvaAY6j2xSD3GKeoG4M
 CRBtUnEVV9A6YcAvn37ecZXqIVN7WDp3kmmKX7u8btpIAECNHqP2E/FwyL9fGdvx+kwAy7pVt+e
 vSzCYRYrBk3QuiyVj3h2eMGXx+qN/B9p2EVeCEmQKZn0C6Aru4Xk1E8pbafewZRG1fohrKCxnxX
 nGbreJ458vZtfZYZGjSBsR8EW6E8RUfkQYNi4wYf4HFsbZ+89cunKOjrXuJZhqim9rKxRZBEIBa
 lDrqyuOWaXBPPQd6lNw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070033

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

