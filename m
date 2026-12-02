Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221016;
	b=5s1GWRuQaIxfrbyvhvho8l/jPGiVBXOddPRXhWhErzP62WtGN/BoMGCjHWHp3to5yDIr
	 2gAgJ5BmFeW1shhfRxBrv5e98k7Sc/K7ESpWAfETXxX3fyM19zF8cbxx4XkPQ0qmh/SWU
	 QifbkBxI3xno32tkvJPN8fXKjx+t64xbRKfwTwl9Om7lV6s/MRlpofPzfTX58Gq+VyrgB
	 r7GY0WpkXt3glE8I9IdDg0e+RJFDyPXPsws8As4bnAYA0vlxomk8083NDEOv3axO37JPF
	 i+nnlk/idDiYMn8xN4gbpKQlyJUY7Zz7Sk44thuna7J6QRdXNeLVEBg2SQdzmXof3ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221016;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bG/w/yKJ5eZLSBOIN96nLwhFmJOU6LHIlH/z8oA76Rw=;
	b=1VM5mSq7YvVsP0DsVRlqgLtbf4JivFkWEKFN39TvoS0TN7mbzKGidGJxjm9hWXF8nATN
	 0sSI3mWlxRtG5vUGsNk4fp66WhJL/4WG9cKfdU+mONiJ8qKTV4n8sTO3wUeKoOLkKtxcV
	 QtwG43v/Micpv6dmNuEpyGO5Kgg5mhQcgLGysamaZtvMG8tWAFn2+LbUUHge7gy2M4VxA
	 tBh+NYJg1fx0nFsr/mLvDcS989jPHh0M1ucl8l4qr/2GV2NZ7aQ0IidSkYtYV2jWl2D8N
	 iX1ec802LhyuSuQyhk5mbVXuz6VG804w6eCmC8WNTb95GFv3E0KWUyGXGinaYT5gwHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZUtkpJQj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GiTUwhLz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D95DE606A6AC
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 14:16:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D95DE606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZUtkpJQj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GiTUwhLz
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2B2pom849101
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 14:16:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=bG/w/yKJ5eZLSBOIN96nLw
	hFmJOU6LHIlH/z8oA76Rw=; b=ZUtkpJQjLEdpVy2Tgks4n3T7HRVpJtmWa3UC19
	GOQCPJWA7vxt/GBt5CdxeQgNFnLKi/WnxQ981EsNbAQLiAwl+HEdttZa4ClnwHK3
	1ClaB1ddNLhf80+K6xTLNxGO0F91EIVWd+Cf9wEXUYIyAVZtzq7OUoK0+S8RAtn4
	z/XH9Swrq5+rj7MGpNq+tBDi7cNaZ1QET7XzItaMB16Wvl8U7kw+QfWcHyeksgHu
	T3eLXy2MSFsQyc7rdDtx1LW7k84YFhyCrNFoL7qoi8ZqCWhlglHQKZ9n09vPi9XN
	Hl0Nmo34b+NEYWPQa3MrSqk11OMRWjiLaf+r0dO7QjKmgEZg==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj430p5r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 14:16:55 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b3ad0823c3so344397b3.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 06:16:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796221014; x=1796825814; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bG/w/yKJ5eZLSBOIN96nLwhFmJOU6LHIlH/z8oA76Rw=;
        b=GiTUwhLztnkOdbM2KtUJw20HaX/PKwSy/aC4DdZTpFblH8hDym9HDsqFYf8spzmx2f
         WE5+Q1Tbu7HuckMHA82G3TysotStDv8jzLQ43R8Klst7vbT4eQBowO6wOFxchYYuDcYF
         PCp+eqCjPiC3k98UOWC2EY5if5AyollMxNernrRYUTPfFjfoIZ6d5lUGHF+Qfu63o4c1
         +/ZKrAGRrcezpUMfLFP42J2H6NHxjOhvk1dEFSPvJniPajRPmjZyMbU5FE9ZWGLN8Edk
         7MFXlVYtZVeBERi/Zm1DRoV8iFvZfMmvp1xqcBDR6wHhejCaKF22x0w4R6aweYPiC5La
         XSPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796221014; x=1796825814;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bG/w/yKJ5eZLSBOIN96nLwhFmJOU6LHIlH/z8oA76Rw=;
        b=rntFOhUUtRB3PH4ePqRyEatP9ByqpR8L/bOzWdLnEtlqyQuqTPdDIASWio5UMrNrz6
         jq6tbUJH8No5eSCZ9LQfIfaRHQAc/4sh3Tduwb199b0dTEdI+CPGWKFJGP0meiH3PY9e
         Sk5+Yb8L0Ni0y0ngsdhM3sLMpKr8wwsQli2uC5fmo3/kEQf60sqPBiprJVxzRKg5hJjW
         HcNerMfZNuXj9JvdM1r7ySPdicgEnNh2f8lPZF9R5vqSW70S+s9tUdumJhKSDnX3vvDg
         VdAK6O6H22cJVAKfIPY6qEGQe9AxBGJbbDTTvM6Q3a1YFbMRgPNWWlF9vvYDAbCCx7If
         SFLg==
X-Forwarded-Encrypted: i=1; AL+hErEhCOlH0BAcKMSUFLTG9ahaYIG4N6DUak4AU9rWuI+IKP+jYzOlppYKlQCyKthNv4yD0ABaCpUp3TR1x8Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z/QPQnI/yQg9TecAEQlUemWaV66wj2+zAyFNnp44DTxELuavrbg
	fJxXe/wdFAaTEjsQcwsdY5MlFeHv3Qbcn4bEyD2A6jp0rj3ASyF5K+4jvo6Ra18V1cXgADMOp8b
	ZBhGD4iXCrCCwE9SZHUwyFQ3gwP+aeN0wJSzXC+XPFnH001Y24EEf52/pOXlLjnxNjJE=
X-Gm-Gg: AZFdTZfiqBbvWJ+WMBCJJjG/+5hpaCcv3os18PALvf8HpPPGugwnhRsiCB/DUsnqrqy
	jxBoE3k+f6S2SIbTccR1/nmtldSY6S1ohzTM8jtD59jaH4Tl0LadEr7GnTnGb7cr6N5Lx2xzl22
	WUE1LyIpjdg4RqqyMVXpJ9nprLmVocmiWR7Sbvv0rIS3fk9czHUengpMVkVL3/YqINutpfBeFQl
	plQBW0NVa7o6gvZIwyYSlHF4UFfAITl4x0aT70tFmzk8I5aBIp21V/9zwmaTUWAe5XdSe2Zfm7Y
	uFXYJ4ZHDHbFECuEotpMyALL7Qg64ODsrxImCovY+tZ3wLSlUK8zYvyPloGtwpdMEFE4YC5qisl
	Ndbown8RTLMb1iHnNNM4HmxCjmDP+NkWf9imBtBAkR+d+GPCimhQcEyfFMNcYJqK/O2g63X2jtn
	ywfQ==
X-Received: by 2002:a05:690c:ec8:b0:8b4:ca16:ec1d with SMTP id 00721157ae682-8b520442e53mr194970947b3.16.1796221014211;
        Wed, 02 Dec 2026 06:16:54 -0800 (PST)
X-Received: by 2002:a05:690c:ec8:b0:8b4:ca16:ec1d with SMTP id 00721157ae682-8b520442e53mr194970667b3.16.1796221013635;
        Wed, 02 Dec 2026 06:16:53 -0800 (PST)
Received: from brgl-qcom.local ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fec7sm73688041f8f.26.2026.12.02.06.16.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:16:52 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH v2 0/2] interconnect: qcom: add interconnect drivers for
 Qualcomm Seca
Date: Wed, 02 Dec 2026 15:16:47 +0100
Message-Id: <20261202-seca-interconnects-v2-0-627c7b0cc232@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAFAoEGsC/32NTQ6CMBCFr0JmbUl/TBFX3sOwKHWQSaTFTiUaw
 t2tHMDNS76XvO+twJgIGc7VCgkXYoqhgD5U4EcX7ijoVhi01FYp3QhG7wSFjMnHENBnFqdWadl
 Ya52RUIZzwoHeu/TaFR6Jc0yf/WNRv/avblFCCmdUP7S9sc4fL5G5fr7cw8dpqktAt23bF1ZUS
 2i7AAAA
X-Change-ID: 20261127-seca-interconnects-891207666a30
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Tyler Baker <tyler.baker@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1224;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=TTRKaeI3OWWHWa+07XwB+vwakFmny1AArdfTPf9IAw4=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrEChTSKADFvk1yFlisPV2l1rgXOPhoP8CPsxP7
 d21RDY0HOKJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxAoUwAKCRAFnS7L/zaE
 w5UXD/wJn56rU1l8nK8xwP50atkj4pGSI4HFOlXTINdQjMwDo4KOrnzru3czULhhMuo3mlJvOuF
 9hG3jGykSros97UvTFCyoAsN8/8hKXaB+bF9CVxXzaoDLiu6MTkUW7HPhWvFKoSavFy1rCd/OKl
 oQsdlUF2cxmHaUaT2tA5NhOZz+7AhUJGQ9hPEM2NwYgTpUOYZ7eUONHxGLIw87eZoNIbs49HWuB
 qWKcZuE7nW/zYp2zRDFSfv6wK8T3VwILHMOVAnE4mX/MbtRQWev57Ntj2l28OipgdjzrjI54s2R
 GhpKPJlxsxA/07mRZetiyDU1Q4M5FqBqI6dXBvPx81kp3vKq8NDamWUvWDkhwUOst9TiJ305OSs
 hNH6uCn88wPGjLbIy9a5rnnCjqS4yQgsgf5f0oybosVFYH/OprkG/H9v7i3bxRI2ie8HEgbqwMM
 39DJXjGFYrNhUx4bXgVqIyrSxR5a1AKItWMIPqhgttou6CEcDkEcPQQzQZaWB+Dbj3kIBUmgox2
 Cjoo1XnzujE90o7h3EK+WmFqL0n12EhYyJa4XxegCaQWRvK62MBjUp0UTg+zZDQ2IEzCkYNtU0n
 IWkfb1xf96XYgA2OZguCNdnmdOyWk1821zjXvVcGzapYR6X3n92veTIdj9u3QFkmJQPaw4zn/yO
 5FhPVzeb6mHP8Ew==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1NiBTYWx0ZWRfXyWNTNMLWRkux
 L2tGTKzBWTiG0XTTKcA83R3lIpqmybM4wklDsYz08zRIOb9VAupQDPbru97+inZUdX7ul9K3exJ
 TcH4g40sD7PUMZj0Q5LRQ7JTo8hpNR8QgHrFK/MptS+gDh6F/0pY4f0fG6QX46PG+kKQuFsgLyH
 MasAy0eoJZ7eRwXb5vswoArpSsYdhYGT+SqtnjoDQwq49L6QJJNAU/Cc4PNLiURHvgROu8pq3EM
 QNuqAO5/x9cdjlgujEDShuqtqpEXI+E4QZ8bDJIpLIirjh9rtlrk7kskXB1x2/YplqpS4YRXp98
 aun54u/2IYfzq6+q7WFQ4ZFHazMeqRA5vFRaCkxCBeuPnKnSRsXXadp5yxUBxa5Xd/bgfqlTB4v
 dTUB03sxGn+ifI/TIDPMS2dLNpXAYt7WSg70LCcftcYG4f9WGoPBhNDjGLW7DqcxU4C/b2XE5L1
 g2ZZjjqFUDYm0EmnXRA==
X-Authority-Analysis: v=2.4 cv=X7nHu2Te c=1 sm=1 tr=0 ts=6b102857 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=MgpmpxsL5t6MzeEwELgA:9 a=QEXdDO2ut3YA:10
 a=WgItmB6HBUc_1uVUp3mg:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1NiBTYWx0ZWRfX64AS1ETpwG3U
 DjVkYyE/eSMiLtnZZmqecjbTLDUVnu0nvv9fWJo/YH9j3ay+yfEicnfMjwZC7Yvb/4SaU36EvA7
 1Xd+IspvnRPYesfytesmGbeTTyYKD+w=
X-Proofpoint-GUID: X5pFR-yi2dOOIxEvAo8MKQw_gfKmeRo1
X-Proofpoint-ORIG-GUID: X5pFR-yi2dOOIxEvAo8MKQw_gfKmeRo1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0 clxscore=1015
 priorityscore=1501 spamscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020056

Qualcomm Seca is an automotive SoC with 12 Oryon CPU cores that's a
slightly less powerful cousin of the Nord SoC.

Add the interconnect driver along with bindings documenting the hardware.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Changes in v2:
- Document the EMAC AXI clock on seca-aggre2-noc-tile (sashiko)
- Link to v1: https://patch.msgid.link/20261127-seca-interconnects-v1-0-a31bf9b36ac4@oss.qualcomm.com

---
Bartosz Golaszewski (2):
      dt-bindings: interconnect: qcom: document the RPMh Network-On-Chip interconnect for Seca
      interconnect: qcom: add the Seca interconnect provider driver

 .../bindings/interconnect/qcom,seca-rpmh.yaml      |  164 ++
 drivers/interconnect/qcom/Kconfig                  |   11 +
 drivers/interconnect/qcom/Makefile                 |    2 +
 drivers/interconnect/qcom/seca.c                   | 2335 ++++++++++++++++++++
 include/dt-bindings/interconnect/qcom,seca-rpmh.h  |  191 ++
 5 files changed, 2703 insertions(+)
---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20261127-seca-interconnects-891207666a30

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

