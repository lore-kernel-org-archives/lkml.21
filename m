Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050100;
	b=lRKq+61Xb9FzIdJ2uSWWEIyaXjPwS2hE5sU0FZETpJoWUJ1mSSXHQ0yh5KyXUd72lh2K
	 bpyd6R5bphxa/kSE532UN2+gJBOZ6//gwG3ZAyIJKE7+faHASSnjo5ZVAmTxKSZpaBhvM
	 33YXjYbGEoRCxW6G9M73SILREO3LNuUK8bPOFZnMdNoXdKFtpOjTpHgSxUgx+Qv/i+hhH
	 C55hTRcUk6vZsHbCP3qy+IcSnt2+6IwGEJz+miAJ3kw90dndZMCMGAT+AZkpaXNgFtpnK
	 UO9KvVqU9XRLI+w+bo8nEqL06q7C2cxgLSgryH1NtTkBvlHhGcLke9eVRV3NPVxzT5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050100;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SCNpw1s464Tzj5KlGBOIPi2TTigUkXEY2fLFA/8KRV0=;
	b=PYK6VX6RxZnxA709f99ek/FxpUkZaQi9cEiqnwCqBfJpVhReTgfi4g3poZpcwmMXsz/7
	 15Vd2gf+J8JhGyhFpYG5IgbvKiwxeTs/aiuxy46NydlEuL4VTgi5z6kGJJlJvrFXPY5xL
	 rwl/+Oa0Ik+SLxRCATW3CBRmUCbwNhcYbP3ina2++O5+tjkuQ/aHSLH0T84+lJx4PJrPa
	 RKdbk7EIVequSK2x/dFTlnpdA8Q5Jntsst251NMYIwatFdaRqv5433+fUPb/ZuyICb8O1
	 h7gK6RNtM1A2WTilu3EuNqslN279LRS8z+iHcRY1D1pjX4Rzl9SljewYr8d/dDp83EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cpREWKg5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S5KUTdw6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0D81606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:48:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0D81606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cpREWKg5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S5KUTdw6
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8HZw2763948
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:48:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SCNpw1s464Tzj5KlGBOIPi2TTigUkXEY2fLFA/8KRV0=; b=cpREWKg5tan/iflj
	Khy1O9OAbhYJCwpd2KVLMgcA56RGEdZ7q41LS+SgUBIVUtmKIhdXQV0KqBp+iERk
	E4ceIcJyFi4YU/WihxkzQo+eUCZqAGgSi8Hls7BK41r5CmMIgLaGrwQos+sXkcWD
	BcRsC6OK55Q4Ej7ZxcHgB0BhlWjcNQghbhQPwL/e6N1k3enKs3iXh5SBEsAvpLrW
	VCmXsv6NQeJriBiwcbvuh1+QWbeX+pwQWctN527huYct8IfTyw/HWmRPDArJ1GS/
	jD7V+TWurHkAdq2GnBctuFxSXlPNP+Wjl0dgyMAyg+czCgVmAs3SR0Ms6JnF6Wtn
	e7Nr4Q==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndsh21-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:48:19 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b3b74c495dso156133307b3.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:48:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796050098; x=1796654898; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SCNpw1s464Tzj5KlGBOIPi2TTigUkXEY2fLFA/8KRV0=;
        b=S5KUTdw6EE0xvIeuANY1RbOhwSsRuFklMOqxG/hhS3aAlh6nq17EvdA64RIkU5pJj3
         fid5CyYFEBqXHDPV9M8foGxKe3kgAdULvrBEJavJEEZA+qrZY8qEOyPIfWYCbWFLNKOJ
         4HypA2ZbgjzxC5fSRB36+wnzWTFu7WMC4yH07oFCj+8eI7b0hAsBSKRt1aEAVCzn/fH/
         ESjEWG4ZtaybNoWKLcw4Msp+1QVrCFMSOSR6RT8/NjKuctDk4OzlExZ/og+Ze4inycyA
         nkiICUfDZH4vzXkZ29siOJuHSSVgAEF5z+GMPBJJrB73aD44WzSBajoxwNDvSMACHRS/
         195Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050098; x=1796654898;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SCNpw1s464Tzj5KlGBOIPi2TTigUkXEY2fLFA/8KRV0=;
        b=ccRl0tcYMm/ni/SgJZ/vLle5KQuJhWiWmvjJJaQ3shjpti4vRXaVz014Zc16bhRzit
         fpl016wAl/iQEIslSl7bTph9dVZRFZSdKOxuN7HBpvVmXRFh2FvY5rWaB8g5EzOTuTDH
         7+M3gJOMJy3WKebpKr3EZTtZCO4fflL6kN5oj2FWECADyvPSYoTrOgVkDFgQB1cIke6o
         4ZBPa5LwljdKETIOpbHYXlJIcdJsRaWEKdkOUdgJLjz6b9Uo6uuxyQsOxp2w0iYeMYmL
         Bp5mjCriKaF50JAXFdx9CON067khWCb12lrNHUUHPC00Hq/EoKuQ1tGmzzdEDxUvo8Eg
         iQGQ==
X-Forwarded-Encrypted: i=1; AL+hErFxsxs4flwrO4fLu/dMklID19HU/ZuuVmAuy2AtRScZFTBXobo9+5Sp/uQ+va3BQ8q/LUyPKHx/Gez59x8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/qItDwildwAz5UH7a6ed1co1drMQhmRM1mnQjqcodhQi2paeQe
	l/J2AbIhqdFQl5InU9YB0LH6qVs+9Jpc4i7y1syk9fu4rcE86h+smwq2r1fx/fpI6K+GGkFYzYF
	1NQ21izjfzYk/MSGu6LPgNXbrGJs/iJgTQMGGRjCOcE06oYOWj0tTGa7CWR53U0htqCM=
X-Gm-Gg: AZFdTZdXvan6dmj1QPNTrIBD+Odw+lLTQBppj0MIGSRKicIPxB/cw/YGJd0VSdEff1f
	UqRDe3lM8pI3Hf8Lsrfs0pzz9G3VYdgvx+ij3FkKLqIc1RAPol53H7x+CFAF1OJDl5efjYziRFy
	ednHJla2QKKg2ivOoP9csVVtrMdfX4KPyQOUDObFo6gfttMWVwM/ERx3fKQfWiPmVPzhFrH6L2F
	FUteZZNS008ZQZa1UwP4CflySwXq3SKCVDVlH12EUqjpOCF01wTCSCW09hmD+1BGhjiGhdgLoGQ
	380VE+11Zs86O7/+2yVOBlE2WhFNckQ0D6CTJ8ZgaPm2uloljAymg0wlWUXmhOCsdSOkrSG6Nle
	xhxdYrfXtkoNfJ4KAqt3JX2P9Qqb2aQWpEr+XWnEzXfMc4iK5ydMc8tx6E3r/G6uvA5tqhHV6aZ
	NAEU4XVDWHvx2x2FMTeFmFVFE7K3vXRNB50BeLq+oX4+EaLJGPs5xK4kWy6i106ec=
X-Received: by 2002:a05:690c:9b09:b0:8b4:a39e:48a2 with SMTP id 00721157ae682-8b520436896mr127402397b3.21.1796050098376;
        Mon, 30 Nov 2026 06:48:18 -0800 (PST)
X-Received: by 2002:a05:690c:9b09:b0:8b4:a39e:48a2 with SMTP id 00721157ae682-8b520436896mr127402037b3.21.1796050097972;
        Mon, 30 Nov 2026 06:48:17 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm65816214f8f.48.2026.11.30.06.48.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:48:15 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:47:58 +0100
Subject: [PATCH v5 09/10] gpio: shared: remove unused field from struct
 gpio_shared_entry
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
Message-Id: <20261130-fwnode-for-each-prop-v5-9-2eac6c4937f9@oss.qualcomm.com>
References: <20261130-fwnode-for-each-prop-v5-0-2eac6c4937f9@oss.qualcomm.com>
In-Reply-To: <20261130-fwnode-for-each-prop-v5-0-2eac6c4937f9@oss.qualcomm.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Daniel Scally <djrscally@gmail.com>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Sakari Ailus <sakari.ailus@linux.intel.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
        Kees Cook <kees@kernel.org>, Andy Shevchenko <andy@kernel.org>,
        Len Brown <lenb@kernel.org>, Rob Herring <robh@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Andrew Morton <akpm@linux-foundation.org>,
        "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-acpi@vger.kernel.org, driver-core@lists.linux.dev,
        linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org,
        devicetree@vger.kernel.org, linux-gpio@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1175;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=Gyj/ChOHQ3GV+pAQrZI7Aj+LCmcubDcyu6k27uxVWmY=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDYycxyv0Oq3poF6m+6PIq6Y6wiOK7SxaAjn8n
 4s8Z6UkUn2JAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw2MnAAKCRAFnS7L/zaE
 wwljD/0eA40NfMyBTEb+UbjJWZpkVp/g7NFGdb1FU66u175qd9xZqxSe10m9+58LFBDEWwilG8k
 1YLqreq3dtT/UJ2ngQT4xeM8PT6hXJeAtU95ABXHuQIKuss0LfXB4vulVrW+qq2yEWw/KDwnU4k
 ryciNl0M3CH0a3hyeZF24sBVo81KVpe00QQL2DYg45M/zT9oGkp/hI1V45W1MQV257ozXUbcezi
 qoGIxGPCLstSoGPgfuoW/1Qrvkd7KuVbWBx5VRuFsgxAnpwGJNyqDcqooYM7QqmNeG5E3108fr6
 Eq/N9MxdMtimebSb/zfODeiIPnLCtWzGQSLi75Dq58czfa+ki1dq6QfuuWEExDy58KTKwEqlVBH
 0PXEiPyzI1eHGT3uP05qS/iB3Sbie/+q5gwP7G9llgUYDnyz3FkjwIEC5fjp+7TpmxNLYtoXWwU
 5kOePEzlIhOLFtCQ9ZeAI9lUu3fufE/yE/Jd4Ca2xKoo6iFS0Gay87/fRWhYKFcWVCuyrXL2ofQ
 +yHFNn+3BzHis/G1c0AVj7mrTRnX5ThSJGfb0HutiI2JZeHKB3KZu6OREID5ugiDbGy4Dp08MDu
 RTQnFtIoHTe/9tDP3unDFiazKOEo1wZFxF2crrfBpxXlG0rVft+T17pALxtmlNPdOTA2uUvOODf
 DnTcxncRnPxs1Nw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0d8cb3 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=QyXUC8HyAAAA:8
 a=EUspDBNiAAAA:8 a=AZKRSRgWbs_cT9JdyuIA:9 a=QEXdDO2ut3YA:10
 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-GUID: _I6v2TxGP4SvjDrKbRHoZ70wBjlO7knl
X-Proofpoint-ORIG-GUID: _I6v2TxGP4SvjDrKbRHoZ70wBjlO7knl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfXwjzJajypqoql
 6Cd02JTnHxar51dOwnN9pQSy88MD4odSg/nk6TM5p7S+Ujnc3r9JT1liRPZFZnNgam+NqQbb+OB
 dIqvydHGJ2Rb5ZtaeiN+uDY4x124BK8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfX2k53DrGE1aLD
 tUZKKy6+vdVYPx1iomeNluEjw3bhfbz8exJEMfasOmb+fFe9F11iiXUllj0dTLBvIrvi28jmnrr
 1qIyfLMrv4qFxhLWFfLnqk/PAzxRJ+PByNX9HUpqA57+VYdPT9QDhl+ZuKQkCJdYLONUBZRXoxz
 4JLVrhoJDn0dzr8kwNxPRrgXZhLKD0rWEb2O/uHhcmnrUT+AaQhoz7656qe9jFjOxc3tOQQiGZm
 5mUJ5RGpI6RYvHNgjwD9fY6jX38DfPB21a85HUEasTVoyGnwh/QuUtERFKBlBm0iJHBNNyOdi+p
 rXrWHBIU+16yE0miGZH9Pz8aHtRwp+/c1vb9xp/NH+LYyfa6T5xSElWU6Tt1hv21qAcks4Vne9F
 0Imk1zwl0lFd0O8zJ3hUu6hAh+X+Np7MZycR2qTfb6S+9TMpYmIyxwbKta7M39t1vIxMFciuRkS
 kXn6n7eoaumKgqGQPFA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300058

The index field in struct gpio_shared_entry is an unused leftover.
Remove it.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/gpio/gpiolib-shared.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/gpio/gpiolib-shared.c b/drivers/gpio/gpiolib-shared.c
index 7f8b31ce4b9ecdff8cb8e34bdd546f44a21d9ed9..610d4b35d37c512eba6e8feab58dca2d9da0a152 100644
--- a/drivers/gpio/gpiolib-shared.c
+++ b/drivers/gpio/gpiolib-shared.c
@@ -50,8 +50,6 @@ struct gpio_shared_entry {
 	struct fwnode_handle *fwnode;
 	/* Hardware offset of the GPIO within its chip. */
 	unsigned int offset;
-	/* Index in the property value array. */
-	size_t index;
 	/* Synchronizes the modification of shared_desc and offset. */
 	struct mutex lock;
 	struct gpio_shared_desc *shared_desc;
@@ -228,7 +226,6 @@ static int gpio_shared_of_traverse(struct device_node *curr)
 
 				entry->fwnode = fwnode_handle_get(fwnode);
 				entry->offset = offset;
-				entry->index = count;
 				INIT_LIST_HEAD(&entry->refs);
 				mutex_init(&entry->lock);
 

-- 
2.47.3

