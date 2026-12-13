Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126756;
	b=mO5xi57yjQb1SPGLfhT0aOfW0UIkdpsgQ6ZMRwwh1fJqOlVJGbnVkJEjzIbNMYXpKp5i
	 kJmqOta7jCgYmdlsCnwke9yqkUaTDh1CnZDYT7vTZkZwCc1r4KvFBvfACoR0di9U5c/ju
	 ZRXPUnsz4Qdqs0ZIH/20AbQ2e7BA5XHofUitYlBN4Ms3zuvqoULmICLfJul+BISo4mid8
	 vXpk+9e3kqRrjRALrydQCRdYFlBVJWDEViSlMlSMKHFD9NKp6/tWTatcvZ1Axn4XNWx8q
	 q7d+LE/CtSDmwGiZMq3Kl+A/fmE2HtELZ9AomTIn+deoYvL16eNuQi9UKOlUnAnZUhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126756;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lX1IduYIDNXehF/VGRXXUa0dYRQeg7B14oEmzSF+Opg=;
	b=TaLAt99EG1jbGL6JdxrbkbxzHmiqL7SuvFqdSxV+/wiJwmhqMvSWVa25P7hnyKcZzWIb
	 dQ/Q9OiR5+iro+L4jaAK5WDfJ3v6kHKKK3o6rNOukelFyeBYpYbT3XK0h41pye1X5iKK0
	 ifMUW3icaf7ChSXLv2dFlIgzWSb3CeLluY8qQ73fuoWMm4WODZhyvCZ4D0TNDBIYvEnjI
	 XHChUjh7T7C67izajyYPumIAYRT9RsofpO5Cq5OfT/OeY0ssf5KCTFkv2sO0SDbYsUp9h
	 z7/bRM0i9kGpvD11df5GjgKw9XfPzxhU3nxbbb5E5N4arMRFDYHc1kdf9YswrW63r6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WYyTmmUT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P9ATjK0c;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC672606A33B
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:52:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC672606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WYyTmmUT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P9ATjK0c
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIbDto3697429
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:52:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lX1IduYIDNXehF/VGRXXUa0dYRQeg7B14oEmzSF+Opg=; b=WYyTmmUTNO44umLf
	kb8PyhYXq8nx2odaR6ICjDiXLORdChZwTpBGvHAeP4p6P0UHk28opYEhBSrWzSMV
	9FTmclYbqajuCXrzaZfIgeGAn3xGOOGlrW8dtdwkSNYs5bSbEKaP4LpV3hE+W+wf
	CfZQ6WhYj9d+hhmur+iEX+JbSEv5n6HjgmQ6BuxJWLJNMlAxCMnQT2JSHHzt392H
	DYqMJqZC0nxzLwM2JetBfHX5cKSAlIlQNrapBvt1kHH2Fu4RjtJHygTh5U88EpWq
	RavgA4SeWmIozpaSJE16Z1Yj528HT2VX/tRHgi+0ghtIlFKsf9JvWihlokgWRyIz
	czYMjA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygt9v20-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:52:34 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-536720195ebso38630511cf.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:52:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797126754; x=1797731554; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lX1IduYIDNXehF/VGRXXUa0dYRQeg7B14oEmzSF+Opg=;
        b=P9ATjK0cdyixAw6c4Fxu/bzoYzVGgAmDGVjs6p0YkYJI/a1MEnYKqyd35fgfiiQUMI
         DIAz860ClYVEjLCNnCywnp0YVPN4YY0hV7h8BoHSblMPYCD/6GdFOLy77ooYRsJ2jXaz
         iGrhlsqr4JTipQH7F8kwKjWLbyQ3yQJzJsE8exwBj+1OVu31cwwTRGSSUEzP26Fi4GpJ
         BquhgnF/CUhD0BS9Me8vBjjbddyUu/eTNgLB3AP46cZePRc8ocUx2g5C5b70SLrea1tt
         faxj7kIy4wDAAvfm8Y2Qrd9WAVt3k0E0zIMRohNDx2u5wv4s4gF4Bi39wiEZzKdYBiJs
         35MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797126754; x=1797731554;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lX1IduYIDNXehF/VGRXXUa0dYRQeg7B14oEmzSF+Opg=;
        b=Q9/uRz75ppineqP81xQSMUK3Y6pozcSZpWpFlQLcfPF1r4wXCmqSSPQkDKXqEO3ZZr
         ZCbS53TCXYjH15fLLXJqE6gkuPU2DBwYky6bByCdb7FIMwI1sTQoezAxavcg87q4YFV6
         89KE+3jXPyzgxjohVgVxQhZUlJXOI7sBFY9MkQs3y3jI5rQQSLfbdqOr37KeedjndQ2H
         oxri1Ups0g2PStBr8MW3LysICMBs90xVWF6fxUYHJZcB4UrX/w3kSwoimlXNuP1oUB/q
         98gYN6QI1F/dR803qVfeEUcBwcoSb6jW5F5U9BX3WiUAV0UMSYWw4rid1SLp296CyzWb
         Xk7A==
X-Forwarded-Encrypted: i=1; AL+hErHUWhTlkeOjH4kw+4Vtm+/CA9pnDvCPPbkLLWjYwBWMKKEJDbQdwTuig3nQGp86thAPnYncrOMwFHrEXOc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8hECA4CKDqczayIwNmuX6jVdIFh3KkdGmLte0wmP538Ln59mYx
	3ZwVrAYOtbb7MEwXYlYVwxxRXNvj6ex54bsxGNh8JYTN7tv7rO6Eq9YeZLwkHFB7nDgTgFRXmx3
	m/U0W+KKIwPEu20iYhhz5E6oDsNGR4TEnlG8+/uZYvz/HYoEC6Ppocx8aZ1bKgDWXDZ4=
X-Gm-Gg: AZFdTZccYG0IB0Wz9QxWuhjL8zyhZdc2jLwh/FQXDTFX/dWeD6j8JCeufnZJDaeOAdU
	c/KZDgvrwgvEw2GyqN5vJRd3tb0BKmnvBKJqHUyKvU0cEZGJh9eebq1kx4+Z1cOhw7FZxHl63xz
	ecICO98pMpRFdl/C9htE/dx6Y2Y/Wuhjan32eGMY/M3k2P0ZQF+XOcizLdu4ez5EEQS1AQns40+
	CzLQWm0cuOI+WPUMLpi6N2PeEqxmJwZroMiWLplnr2F+5DgK8Nqv1GL/oNGOi4fXqCXO3Apj5u8
	eGfXvjbeqheN2sCwGB9Co+CSXgEf/XRa91jfe+ZIJNXezgwUisL55+LOP+Ro6XvUSVLdVyfPTrc
	a7bpbJiQfDt2BU//SX0K7xVoF4Qz2yvRyD5JvR5KrNBHSwN4YkTeeThbT60MOFCVlOzlJ+2gdgg
	VkCHzEthkV9I/F5hEV8nD0ZMT68t5Z6K1SCtDLViG/WXLdO2aTQwVCrOmNV7GDSQ==
X-Received: by 2002:a05:622a:e155:20b0:535:70b4:3f83 with SMTP id d75a77b69052e-55ea9e1a39fmr34057341cf.73.1797126753864;
        Sat, 12 Dec 2026 17:52:33 -0800 (PST)
X-Received: by 2002:a05:622a:e155:20b0:535:70b4:3f83 with SMTP id d75a77b69052e-55ea9e1a39fmr34057201cf.73.1797126753438;
        Sat, 12 Dec 2026 17:52:33 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afd0e58sm400085e87.51.2026.12.12.17.52.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:52:31 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 03:51:38 +0200
Subject: [PATCH 2/2] pinctrl: qcom: Warn if requesting an IRQ remuxes the
 pin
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
Message-Id: <20261213-rb2-bt-fix-v1-2-2921cff85262@oss.qualcomm.com>
References: <20261213-rb2-bt-fix-v1-0-2921cff85262@oss.qualcomm.com>
In-Reply-To: <20261213-rb2-bt-fix-v1-0-2921cff85262@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2166;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=jImz7f4DxAYvCuH8RhVdk7S24swTIBF6FbQhyNM1OFw=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrHfpWBdCnsfE7S7lzTS9Og+KWEwvQUAcip+O4y
 C/krugxiy2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCax36VgAKCRCLPIo+Aiko
 1YzYB/9rDbcjCGZfdVt6FqlMMnQn+0gVhQrVprOFasOoGyFekjDkGl1gxbkV1dWEnFVRxiq7Ms6
 U1EK1iQeImuxxOiShzqrIdIHdmWUKvnlTmNcoBxPtvRVLzZ9z6Qa4KTPTy9gcGhWuy9LiG0G4NE
 5dsHXdxCtqJisp8MhqsdSiGybGKImIqQN+Ez1k85BVZKj3CVEpmK+oWbLzCWXNhByVAyKRt9A6d
 zVZQGdr2gdzBw+yNxEote2javch2LMbUg4ENN2G2H8H3dz9n4moULsnDvZd6kAavONYwdVP4O2z
 EIjsJyLqlXDiM4DD5lghE0iv5c9MFmQpAlRt3uXk+VWJgkp9
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=FayiV5+6 c=1 sm=1 tr=0 ts=6b1dfa62 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=pQDFJbUlvU5G4JvW8dAA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX3v1afgoTPl6O
 dGdbOwy/406ixVajlctZvC8qfs/58YLgVUods2QvT9LLgtHUbKqp61TpvQJzOwm0ZGmaVUsnCNI
 uYau8sJ68Z8+keKhZO9SZoeNTpF4Mj5iHfc5+S86t9+Z05D8uPdVcrtRnu4WiZ1U33sItVIlG1P
 Jo1V6lM81QXj/zM+UjQbG4/BhWyeM9gE91ivoRUxv7pa79KQ39zlg6mITpxaSo9Dg9q2M6h66y0
 xHQ0u5pVZ6NgXTn/vXAMFNALZFeEtDav5hO6zoSgjRj42aGorOIxUYA9T/rUmMZBYZAnbhfnJqg
 ctlRVNkLYRIzmOns2BArf+MQ4OGTdJEpAaHCm5sY+DpFo78Akx/uGlQKvRb+wEObYsjEYgonWWe
 EBhmvuhYdC/XmE7DfT95qadUnWLMwM+0iVdtMZRlMnDq/3ohABw3858hLAKIQGMtiNlJ4kEWBIN
 K+iMwPnlicjo8Njq9pQ==
X-Proofpoint-ORIG-GUID: S-a0VbgC69GXPdGhlV0BJflf8X2KJ-zW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX4WLTn3qBZC51
 aD1ZTGNTVY32i+lkeBYUpcDMUWTYNW7a0OrR7tqfbdB6IQF5xhzvnNbGDaN2lSxK+PbpzWxhQFj
 UxNE/QI3BRJujtMVxBphn6M8/Wgc/44=
X-Proofpoint-GUID: S-a0VbgC69GXPdGhlV0BJflf8X2KJ-zW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015 suspectscore=0
 adultscore=0 bulkscore=0 phishscore=0 malwarescore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130007

Requesting a GPIO IRQ muxes the pin to GPIO, even if pinctrl has assigned
it to another function. The pinctrl core isn't aware of that, so the owner
of the pin silently loses it and can't get it back by selecting the same
state again. This broke Bluetooth on the Qualcomm RB2 platform twice, as
the wakeup IRQ was stealing the UART RX pin.

Warn if this happens, so that the remaining users get fixed. Once that is
done, such requests can be rejected.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pinctrl/qcom/pinctrl-msm.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/pinctrl/qcom/pinctrl-msm.c b/drivers/pinctrl/qcom/pinctrl-msm.c
index 7230780ee8d2..1cae855b8525 100644
--- a/drivers/pinctrl/qcom/pinctrl-msm.c
+++ b/drivers/pinctrl/qcom/pinctrl-msm.c
@@ -21,6 +21,7 @@
 #include <linux/spinlock.h>
 #include <linux/string_choices.h>
 
+#include <linux/pinctrl/consumer.h>
 #include <linux/pinctrl/machine.h>
 #include <linux/pinctrl/pinconf-generic.h>
 #include <linux/pinctrl/pinconf.h>
@@ -1230,6 +1231,21 @@ static int msm_gpio_irq_set_wake(struct irq_data *d, unsigned int on)
 	return irq_set_irq_wake(pctrl->irq, on);
 }
 
+static bool msm_gpio_irq_steals_pin(struct msm_pinctrl *pctrl, unsigned int offset)
+{
+	const struct msm_pingroup *g = &pctrl->soc->groups[offset];
+	u32 mask;
+
+	if (!g->nfuncs)
+		return false;
+
+	mask = GENMASK(g->mux_bit + order_base_2(g->nfuncs) - 1, g->mux_bit);
+	if ((msm_readl_ctl(pctrl, g) & mask) >> g->mux_bit == pctrl->soc->gpio_func)
+		return false;
+
+	return !pinctrl_gpio_can_use_line(&pctrl->chip, offset);
+}
+
 static int msm_gpio_irq_reqres(struct irq_data *d)
 {
 	struct gpio_chip *gc = irq_data_get_irq_chip_data(d);
@@ -1241,6 +1257,9 @@ static int msm_gpio_irq_reqres(struct irq_data *d)
 	if (!try_module_get(gc->owner))
 		return -ENODEV;
 
+	if (msm_gpio_irq_steals_pin(pctrl, d->hwirq))
+		dev_WARN(pctrl->dev, "IRQ request remuxes gpio%lu to GPIO\n", d->hwirq);
+
 	ret = msm_pinmux_request_gpio(pctrl->pctrl, NULL, d->hwirq);
 	if (ret)
 		goto out;

-- 
2.47.3

