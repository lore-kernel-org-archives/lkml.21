Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960060;
	b=AdqCAZ4XPcE+svyMXe83S0rJWvpLce41SlaljbuLdi38ggB0IMGyftr9iQXR79LxqC7o
	 qY6Pt2fcT0hUJtfP8f7vCFOELuRspSCzodBGlS88KQW/XgWUCXI9gfcDGSdorZMtwADYP
	 Ul25JIRZh/nUzxTE7RjOVEt9iuNVkpfvR+2aGiQ+iuZgDHior/LaI1NLpu4xgAH9Ph3kF
	 0NNRV3feu699PoRFtD7aRXHZHGAyBoUtuwugOY5CPVVki67BYNaNzUby61rdmiyvOxmMe
	 6EyJSIFnLc7egGYiyG9/1ZOyujCC95JKmfP8dCArbdtFRELp2yHoE3ZvemRRvFAyXwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960060;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=deKb2IT0tq81aZFByLjkXv8Z/OXX/1RCn4hhYOqR1gE=;
	b=Y7PoCQyt0rQfSF76Ih2K1s2Gsmp9Te4oxXv/bHfwumto8kgiTLr25nj3zG588djVC3RV
	 j/gwQQmtiWKSYJbj9d01cbuyZdHtMInP4K1SlQyhrsFTy7eTMDOd+8acKqb7lOJTYiz/8
	 3AbNNujD8kE4VMIiY2+nzPN/c4AswK62fDVnULdmHL/za9ZTye9c1BNGcN8Hb0Opr6yXN
	 io2tgD3HSG7hGiJhlThOhzimX/OBFwFQ7fKDGx34qoTksktj8V1RwGYTz0ChfmeM2ca1R
	 hwqCC8kg4f5c2t5OFTnUeGroIu3SvMzkIVDPHBlJo5V24R05LhehaYrG5hfGtc3YcsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OGyfqoqd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d51z0+QD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C418606A338
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:20:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C418606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OGyfqoqd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d51z0+QD
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMH4ZN63034418
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:20:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	deKb2IT0tq81aZFByLjkXv8Z/OXX/1RCn4hhYOqR1gE=; b=OGyfqoqd2XLjOieB
	bcGeEHu0ZJbRlL8mbMXRet8VYAT9iAkOneOeR1Lb/arB2VV0841hTI5MMyP1O7qC
	OWx5lIZ5LCLAWfW8cBRe4QL8Q3eBFM1KRC8gO5tjyTXuNlc3ymDgwtDM739/xPBy
	U8T6TwnhAU8GwcB83IOaz+fuiCxOZSDcbTyGJgUzP+pFa+bR3Rrpl+96uKcx7MDN
	8g2142aA0POCREH6NGXJnqOPB3/JariPI63QjH8+K0q7QnyXdC0n2kBNlt7RGK3u
	Wi4N5wFAZama9UiQif4NFnT0V4tKReka/shOod2KVVXziA6okPEUNs9WZhfQ1yTV
	5lISjg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqr3098f8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:20:58 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b9b67a813aso1119606a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:20:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797960058; x=1798564858; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=deKb2IT0tq81aZFByLjkXv8Z/OXX/1RCn4hhYOqR1gE=;
        b=d51z0+QDOuy0nAFvyaDqtJHfccxhq9kv7pJEN3U5FbtRZZAe+UEM2Mz8loOCgnxraT
         VcuPMBp5/G2IVPNj2VaNgRzGiIetiMPavksEDVFu6tYxFtrcEgCMN5NlEhSsxK+HygLI
         tdoSUHxWMJICcg9MOi1qQa53EYVYd/X9k72/RLAolVGrraW0SY0BQu2Go1UpApbavx1w
         XwRHFHI6ot6LC31oIOgt1YlfWUtMoSEFkUGMK96/XKQTAnNnc0AoCWkz8JUArVKxdZWN
         zH1WZz5glofd2u1jpzu6Tv4vQ3FuVO7wZYJjmV20u/8KWmdAmcvw91GXMFo65TGRa9xr
         L1Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960058; x=1798564858;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=deKb2IT0tq81aZFByLjkXv8Z/OXX/1RCn4hhYOqR1gE=;
        b=RtI6S/WJRbBGzMsWjiZtWxFrSeT8WoOehJv4YqCuKr22N67b6jznnn8S71pBWsiRS4
         qVdMJQvfyXtYD99/wNmw0tqYTgiCSXEuVqeegasK+5ipiB4uarsNveZYfTne6cTbXZhF
         pj2Hexr9S9n7bWiy8XA+pt/CbWCtACMfX6hRDvduVF7K/triPqTYrl0UuDSuSXeb0Jec
         GSRmS5PbVnS/shJiseG7aKqgaOWolW9DZkUraash/n8R3ka+L+UEbTKkoy8UkrAVtQWm
         fgLm5ee2VSV91zdqpXE+D3I/FbK9GNPWcAK6ooScmJ0oDKGg9HYF6ehAe1cNaCpVifr8
         hL/g==
X-Forwarded-Encrypted: i=1; AL+hErEANvv58KCZi1VO7VNjnmHPKJBH9oCxUCPRU8gK53+QLF9GDC7kjuW37IQlty4zwdRabwkHiXV8ISFhxo8=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0n586XA7sz+31kr1ChH9NSzovv5pUZ2c6Xm3HVXr6mxq2QaZe
	hZsXNb3VCUzHIV+LJnvJaqfeIZI56MBk8ei8Fpa5tCoLNsba5PwZOoBF6qJ8TGq0jR01+5Mgl0v
	BQzlIx8s7l0tpasNectLsFpxyWNxNWdC/0UGyVciw/uhC50uZrS6aoPS35y33cv5zlsA=
X-Gm-Gg: AZFdTZcsl5NCdquzNm5KAJlr3rYGdet3e3pnFMDyTWjcaIDAFeJWhpiIWvSdGocL6CV
	Inm5M6cuC1qBLU3NmS9RmdsYDOJMkQVbotIriPrQZoEKupiIsCWimE5lCQAN6HlVvwGSqVGpKc+
	SZlYVYlfxPGOWMSp87wG6xJj3BygIwU/YoHxIsNDI3NZTpJUKJv861elnbqJqEwonFtldv2DA7o
	RpBtKj/2Oq9EUMvZrgCqQ3Kw5+WISQOtc7QrlCFfZQSDjYEb+oQ1TaU77nSal/o4DI2alEUCaO2
	CBQH5lFW9Ch+ywQP71L14ti9gfDHEr30GAWZxG8cOnh3x0+AdS/QZ+/0UmWpWpprj8wNFZTS1yZ
	uX+CIlmEaqtEYUofWazy47ZX4NeYet81V35Co4UFLEJj15DGf1Q9nArrdrI8qRU1da9/mfX6/d4
	rcAq68vQpS8PpRkg==
X-Received: by 2002:a17:90b:5109:b0:3bb:96bb:d146 with SMTP id 98e67ed59e1d1-3bbbbbd6d7cmr2611660a91.67.1797960057492;
        Tue, 22 Dec 2026 09:20:57 -0800 (PST)
X-Received: by 2002:a17:90b:5109:b0:3bb:96bb:d146 with SMTP id 98e67ed59e1d1-3bbbbbd6d7cmr2611617a91.67.1797960056946;
        Tue, 22 Dec 2026 09:20:56 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm14187433a91.17.2026.12.22.09.20.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:20:56 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 22:49:48 +0530
Subject: [PATCH RFC net-next v2 02/11] net: pcs: xpcs: make media
 capability tables optional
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
Message-Id: <20261222-qcom_xpcs_nord_emac-v2-2-8c0578d96f8a@oss.qualcomm.com>
References: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
In-Reply-To: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Serge Semin <fancer.lancer@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Eric Dumazet <edumazet@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
        Eric Dumazet <edumazet@kernel.org>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>,
        linux-rockchip@lists.infradead.org,
        bcm-kernel-feedback-list@broadcom.com,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797960026; l=2609;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=DInQwjmVVMjQnu3fYR9HkqTLUIHfs/4tUdsNIZ/1nUY=;
 b=KATOKLrvFIYwwXGqgUJ/0cI9H9amzN3l0k9NAG4HkywjDAvvgUf+/NqS93WUEgGDfIvKOgYnX
 heO58hXxlMFDWu7CZ2b/716GESUs0FILdGDNWGvXlGxUN6kDif+4GYR
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-ORIG-GUID: q-5-OTcjrmM7H-72IilcpWKHamHphZqj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA1MSBTYWx0ZWRfXytzhH+WBt5bl
 DnyBs0i6EZ0+MeTlCip+0W88bjY2ML0/rg6kZDmvbYnZZH5vm+qZV3TEIuWFA+BTEdSF7Slu0Ny
 oKqYe6b9Z6wWW3189hHYGZVtXcBgWoM=
X-Proofpoint-GUID: q-5-OTcjrmM7H-72IilcpWKHamHphZqj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA1MSBTYWx0ZWRfX9pl/4ga9CmF/
 K7uGOMuDPwwJ8/HMfCcuZyIj4Vz7RaPkgPdQzrMefFWiElmNdrFKtqjMYOlkc01WG5eltrswkRA
 sCzFtRV7kzN9leVeHnowsvISK/0i1byXFlvH1KOfVj1IeutrXaIlE2wSa5Rl6NArOwlfK70hsIy
 sHmo8YxtgJ+JUU+2+L7lSAdOJjooG9QAcnepqZLVbTlX2yAL2SDbBIJHyzEk8llX9nr27QqyBMn
 TSPrH3pVCDMN2gXhJ8awKhAhF9peZ23pzn9782mdAPnqfLA45WFXfdYXSt73DXrhqI2Jhc6i4Hb
 EqFS1EF2WS7naD4D/5v9UvFrre6aH8+4xa8cKT2oSG86GsiPvdcYhe+iHW0BL7YlNgiG+jxJHG2
 fTliT2bYTA40Z2tdL0QCc1mJ9zS9xQDp4AKGeKvYVi3bl0jpdqIUN3HWbrE2PykP4ZRQz26v3/l
 gX3nuwbk0uP0cagUwJQ==
X-Authority-Analysis: v=2.4 cv=CLu/zhrD c=1 sm=1 tr=0 ts=6b2ab17a cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=W_hVwo6RvvueX7s0cYsA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_05,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 malwarescore=0 suspectscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220051

A PCS on the host side of an external PHY has no visibility of, or
restriction on, the PHY's line-side media. Phylink already limits link
modes by the host interface and MAC capabilities after pcs_validate(),
so a media list in such an entry only encodes a particular board's PHY.
Allow compatibility entries to omit the supported media-mode array.

Terminate compatibility lookup and interface enumeration on
PHY_INTERFACE_MODE_NA instead of the supported pointer so an entry
without a media table remains discoverable. Return success from PCS
validation without changing the supplied mask when that table is absent.

Existing entries, where the XPCS faces the medium, retain their media
arrays, preserving validation and advertisement behavior.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
I would love to have some feedback on this. As I understand it, the PCS
should not have to always add a media compatiblity list. Especially in
this case where its a MAC-side PCS and has no visibility of the
physical media used in the link to the external PHY.
---
 drivers/net/pcs/pcs-xpcs.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/net/pcs/pcs-xpcs.c b/drivers/net/pcs/pcs-xpcs.c
index dfdbde37538d..34307fe689a7 100644
--- a/drivers/net/pcs/pcs-xpcs.c
+++ b/drivers/net/pcs/pcs-xpcs.c
@@ -173,7 +173,8 @@ xpcs_find_compat(struct dw_xpcs *xpcs, phy_interface_t interface)
 	if (!test_bit(interface, xpcs->pcs.supported_interfaces))
 		return NULL;
 
-	for (compat = xpcs->desc->compat; compat->supported; compat++)
+	for (compat = xpcs->desc->compat;
+	     compat->interface != PHY_INTERFACE_MODE_NA; compat++)
 		if (compat->interface == interface)
 			return compat;
 
@@ -659,6 +660,12 @@ static int xpcs_validate(struct phylink_pcs *pcs, unsigned long *supported,
 	if (!compat)
 		return -EINVAL;
 
+	/* No additional PCS media restrictions; phylink applies the
+	 * interface and MAC capability limits.
+	 */
+	if (!compat->supported)
+		return 0;
+
 	/* Populate the supported link modes for this PHY interface type.
 	 * FIXME: what about the port modes and autoneg bit? This masks
 	 * all those away.
@@ -702,7 +709,8 @@ static void xpcs_get_interfaces(struct dw_xpcs *xpcs, unsigned long *interfaces)
 {
 	const struct dw_xpcs_compat *compat;
 
-	for (compat = xpcs->desc->compat; compat->supported; compat++)
+	for (compat = xpcs->desc->compat;
+	     compat->interface != PHY_INTERFACE_MODE_NA; compat++)
 		__set_bit(compat->interface, interfaces);
 }
 

-- 
2.34.1

