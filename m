Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050103;
	b=AwCJv8de7ZEZ+t4zQS7D+nOXuerB/luCMAdr4U5Nqu47M7cV64PUEQqp87uPLNGLDysM
	 eM9q/+Jiwqg/p+z0SjGmNHdhc6dBMhCRWP9Gd8B+DV+beTjb5Yym1RS2AcVMqlVbjuDx+
	 9A8hDl4R/GfFHAIfm9bR6KZnKFfPGcGBEV1ZDPeVpEfzMFh9HDaHHoiluzfYMauuTlzKz
	 1tDvokdApC05IWM+zgOCXcZC8FPOXjYTnC0KYUSjE4WmPF7FgYFMdYXvX+AjHp2xDBueD
	 3SiEbF2iYqnghAN3nZMAqi28jH+8/HZdAE3HpqXwNNPGQf8jxqWB3OC0uCz0Wgtj5fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050103;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mEMMDHsUXIBzU/RTv8XkcGI1IxFzKcC8FBEMfzo53jQ=;
	b=OOMwKbrSzFTiNgS4ZkG6hAU4Xhnuki7HJgIJUp1QgEppuGReZSkrb4BbRJXpE/tGyqUB
	 3qv8CiEQuAom1myc4CIni0oCDWWo5vE2SthNbsGAhs0d29RQ64I783Mvam8RDUjX/jevk
	 ISvoKwe5BqVPu3utY6EYtXQ/rjE4Ve0lH3V2lrBlOH3ZLEs3nnB7faaMNcEQ2FlLclPok
	 QSdFy7Zv1vbn0Lx4u+1NJhczPLeyn2C/EBXjtMQcwaSGaX65QVKERV/eFgkJnthCChMU0
	 S9vqyRzQdra+zhpz0llLrx9GJwXHCzmIuT9oFNTr62ao7acvBQvsKXr/wrkq8Fhq1uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OzAmF3Dh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Szlm9Mk0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACC7A606A6B7
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:48:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACC7A606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OzAmF3Dh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Szlm9Mk0
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD82Wq3702981
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:48:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mEMMDHsUXIBzU/RTv8XkcGI1IxFzKcC8FBEMfzo53jQ=; b=OzAmF3DhHApNgMqC
	h2T3AnvNALE/m3oQ73h1qo9JuMg0Bfx4b17tW4MOulKNeOpuuSKtJmj6qsI7pjb3
	d7fzLwgOBoNFbzbFBD6ogowQAVU3Lyg6MChF/iuUAiQ1AlLlyc5ZJqjzcL+wkwyn
	lpKMWdEbJvR+yFBdk9AJgDDA03rNY0wdnY9J6+WhsQY4KtnydcCJrn2blPCVcQH0
	Ahn9FAcNEtwPX7m0AQqyLOKHQABRF9PolayRu04L/TAf7LNcL+jW9gTR5dLV851K
	oUogCS9sXwq3F441xBfT0x1UYxRP5ui43u6HZ5WRZbFkwVIk+tT+UE4Ikm6mQi09
	qVfQRQ==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j97xygus6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:48:22 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b3b7d66416so138445897b3.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:48:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796050101; x=1796654901; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mEMMDHsUXIBzU/RTv8XkcGI1IxFzKcC8FBEMfzo53jQ=;
        b=Szlm9Mk0SCr7N/gh7q0p+ZET+qEDiJCF+czfbRlptQ1rBM6cwXNIKpzqEZYPz/N3Gb
         veeMiOf2brUOyrHoqFd/QexylOaltbkU9WMI8VHDLCQ3evlUHCMHL5T4whFssqpAyB06
         PGFbCRJDK8a9SpNsb/s6yCA0tU6dq7svyP3FN9hwcM4k+SZ2JwFktc3V56xaVnuYcsS1
         QM2Jzg2LWYCO6GWzjXav7SAzGjP2kDtj0HDG4GArvth3qkmdh/TJQTSLDFfmkMqFeOXX
         LnsTuMpY5zTwFlTAt6H3jCEpOEZwMIQoneWIO1iNPMIwHiLFdg3NfED10P2ImWZHpveK
         1knA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050101; x=1796654901;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mEMMDHsUXIBzU/RTv8XkcGI1IxFzKcC8FBEMfzo53jQ=;
        b=Dgr9ttXRO3k1N1c6sCMTLxkf8rV5IwvZxb/O9WV/YJ8NQguwnX/MCClgBSNWL5MZyb
         Kk82ZWnGDzV3k/7CGzzjy1jnLr8wiJZUonKwYvNOyeZpJiLuHZuqiaXyKwuXoYZPmX7f
         0d5gh691n7vgKb10d4lkP9ovgtXd8HjHaHM3ncPCCHN1K2sVey0DeihqHA8oru9+2BRO
         wVzyV5KhR9xw6L9qJAFAiEt/DDLiejOjfvkRwoIjooLJKWlQE34z5gI9PCDLKzQs+0rl
         DBl6wFiDfWmNewPuyUZJsIularZMEl7dT853rw3vemooG8rSzAnpsDhOZxsapPHHgl+Y
         r+tQ==
X-Forwarded-Encrypted: i=1; AL+hErFYbl8CL17di49O3IrBklKw24nFGb6ZutATdC5+RHDvuu2pK/Os097h8GthSZXyjkEfKuF2Y77vHzhjCns=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZlPodKKg8VKtZGPjJl9XQiL1DUKI/kMIgYSH0T/1/1ZmudUA3
	FtyAb47hsJk6H/rRC2KKQJi36+zBKj7AizvW6H1531e+Jk6fsKAsh3zfvyG938fC6refuh3UIPf
	EMs/mwjnytVM2NputedIapGDZEVeRCsgeGpS3oXCJyylQzy/i/ZSW/MeiTndUrl60lCM=
X-Gm-Gg: AZFdTZcoQTzyQShrjbHJlBAiJJ/Wkimlp6BWmXqH8z5uz+mACrlLWo+0RAncMkg492b
	KTAT1PiwLTHpntYooSYjT0oTPBJUvBZu+f181kBvEqTud7tzWDhor4adUfXeSssiW8f8Dqt1czE
	UG5hFOUiBKRZb84YYv1BAP/DHqrb6evYSArE/OLEaOaPNekh5RGHv3QaExhqkJjwwstO55yKgSQ
	QalQcAFu/cJska0/JWLyf1KvqZ/RYLAhbOih8PeMa2yhwCfioKzq4f9KjAEgXUlizGRAubIKkex
	ON89x/yjV9ujRJ7wMKzv3NT7Ag0eiq/ue7q6L5y72n32n7hS3xnuiY/4purjzPt3onR5BHvAXj3
	ZV0TYCtOVwizkU7cPuG4kvSgmh0XUVRbDgs0H+epwwwabQPqIy8AdfD8LUVmX7HR6xrTYUcBhPY
	HFSNaDL9FYbCD8CKegyyGsvarCe6qndGOMOYiWKjQdCaj0ChXxEgbAQJqcU5nek3I=
X-Received: by 2002:a05:690c:650c:b0:8b3:37e3:7515 with SMTP id 00721157ae682-8b52050fe7dmr107163987b3.67.1796050100777;
        Mon, 30 Nov 2026 06:48:20 -0800 (PST)
X-Received: by 2002:a05:690c:650c:b0:8b3:37e3:7515 with SMTP id 00721157ae682-8b52050fe7dmr107163787b3.67.1796050100014;
        Mon, 30 Nov 2026 06:48:20 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm65816214f8f.48.2026.11.30.06.48.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:48:19 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:47:59 +0100
Subject: [PATCH v5 10/10] gpio: shared: generalize most code to firmware
 nodes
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
Message-Id: <20261130-fwnode-for-each-prop-v5-10-2eac6c4937f9@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=10626;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=Gllu+fpVRBJWSONhi39mHYFZzUmTb85sdWd+KAefAaA=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDYycyQdHjSBsdSU3IPg0mXzdQjA4CGzOiwIao
 4ag8zGKl6WJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw2MnAAKCRAFnS7L/zaE
 wyLlEACBOpDwoXmu53vT+u3m3C8OzTqXtC7RQI20Hs23hQ8IPr3/yCXDUbtp8D+r62JzC6qehnN
 o85YwzjaOTiHnBq5kJIBwxjFB+xpSQYIGfqyWq8YwP3ntR9eDGElVoIYNvpCvY0J5JcvZY12u6/
 UY29ho3aWS8TXG0SGiVI/qsEpb4AGsIOyiskxgd/ddRuagYaRAjx7UaZWJcg+lGXkUbX6914W5V
 COahiW6bdPwFfq6D58M6Nn7YcphFpq8A/jSR1KVfwJ9x5UPyCz85Ad0xBIdT1Bzdxw9rK43xv1v
 5LYrCrAeZyS2QEiuCSZOgbqrFyxlQtPqbxZxAxpCPIpB2JOe2hEcfSiRB0JJp1u06rQxB7rrp11
 HPaRKJHfBQdw8cMvEWz/ehsYQ7OctYtCG0cqOJGHOHbZ3KKE5KqM0/Rzvq3VkfI2Xw4Y6PUWdJq
 7Tcl3f6TMiGTeFyn2BSHHWm7N/hvaGXONFeh73OflfGu9/3YwxJjhbfflccQc+yuE6c8v2WZkiY
 oDdcKUcbbxieM5qtGaNwYRwxRaSJQrEBqpBadv1LQVgraplcDHUvEDXuM+Mgle1PJr0Cj3lJsfn
 TjWraDw38NGqKFwEzXy6cfpYCBt16Vzm/ED3Ps4p/5BH8H4uZNSAZ8+0TSo+BJaYbBjswQEnuEu
 R0dfQkNCTVM7M1Q==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfXzqIwo+SnWO4m
 YWMsc7s63XvhgT7X3cdmb8flfIvTYulmyRz+nTgIGDNJgIwPpCKPUoAhdHbRCge5qErTjGY235h
 B2/MeBOGtUsjFS/xEHciDEAzmrNI7UPiTW+oZlHjHJChQWIqWtfLKpCkL4/yg5EsvBQl1P9bpf1
 LsGwfWgsmX6Xl9IkwcKnL6lHSMTFu/kCQ0PRHBBUqCzi17VpUiKTIItKMw/G1cwxp4GxH0Jmt8m
 PQiPWG2rJHeUAjRovx4/kLL6OGJcOvKSe6AYax2k1CiMCMHJiq4ROQDlC4iaMdIOsKBACxBDu7b
 kFdflY0zniiuIMBjJaot9ixknxvHHZJy8S+4e+rijKpJoDXpw6u523VGQV+SHydpc8OGa5r8d6q
 iwOdLjO8iImoVZmTKK+WPE6kFZikketTHdADMK2JVlJbx8EflVtul6RnbTFLeF2YTWsYFUVza8U
 vC0Y2I5tZqLR9mB3CxQ==
X-Proofpoint-ORIG-GUID: YsCu6KOBHjeQecqYU5TRbSCR-Sr2iXAW
X-Authority-Analysis: v=2.4 cv=PscG/AM3 c=1 sm=1 tr=0 ts=6b0d8cb6 cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=ziVQ5hnd3nnfPSIR4FkA:9 a=QEXdDO2ut3YA:10 a=kA6IBgd4cpdPkAWqgNAz:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1OCBTYWx0ZWRfXyuQOlwLIDC33
 ySHg3+uHvV8X9wYj3xHtCySJpLeQfcVC4bbXcJwaLbdSnwxvrCkn5dRyLs43QZuTMUPlOxCVH8L
 Nc+FFzOkPvcrWlvoQN17zmtHntIi7Ig=
X-Proofpoint-GUID: YsCu6KOBHjeQecqYU5TRbSCR-Sr2iXAW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 impostorscore=0 adultscore=0
 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300058

Ahead of adding support for sharing of GPIOs for other types of firmware
nodes, convert as much code in gpiolib-shared.c as possible to using
fwnode APIs and guard the remaining OF-specific bits with CONFIG_OF
guards.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/gpio/gpiolib-shared.c | 236 ++++++++++++++++++++++--------------------
 1 file changed, 125 insertions(+), 111 deletions(-)

diff --git a/drivers/gpio/gpiolib-shared.c b/drivers/gpio/gpiolib-shared.c
index 610d4b35d37c512eba6e8feab58dca2d9da0a152..dce93585106c712cc82da74ab582dbd4b52ca40a 100644
--- a/drivers/gpio/gpiolib-shared.c
+++ b/drivers/gpio/gpiolib-shared.c
@@ -22,7 +22,7 @@
 #include <linux/printk.h>
 #include <linux/property.h>
 #include <linux/slab.h>
-#include <linux/string.h>
+#include <linux/string_helpers.h>
 
 #include "gpiolib.h"
 #include "gpiolib-shared.h"
@@ -60,7 +60,6 @@ struct gpio_shared_entry {
 static LIST_HEAD(gpio_shared_list);
 static DEFINE_IDA(gpio_shared_ida);
 
-#if IS_ENABLED(CONFIG_OF)
 static struct gpio_shared_entry *
 gpio_shared_find_entry(struct fwnode_handle *controller_node,
 		       unsigned int offset)
@@ -126,157 +125,158 @@ static int gpio_shared_setup_reset_proxy(struct gpio_shared_entry *entry,
 }
 
 /* Handle all special nodes that we should ignore. */
-static bool gpio_shared_of_node_ignore(struct device_node *node)
+static bool gpio_shared_fwnode_ignore(struct fwnode_handle *fwnode)
 {
 	/* Ignore disabled devices. */
-	if (!of_device_is_available(node))
+	if (!fwnode_device_is_available(fwnode))
 		return true;
 
 	/*
-	 * __symbols__ is a special, internal node and should not be considered
-	 * when scanning for shared GPIOs.
+	 * On OF-systems __symbols__ is a special, internal node and should not
+	 * be considered when scanning for shared GPIOs.
 	 */
-	if (of_node_name_eq(node, "__symbols__"))
+	if (fwnode_name_eq(fwnode, "__symbols__"))
 		return true;
 
 	/*
 	 * GPIO hogs have a "gpios" property which is not a phandle and can't
 	 * possibly refer to a shared GPIO.
 	 */
-	if (of_property_present(node, "gpio-hog"))
+	if (fwnode_property_present(fwnode, "gpio-hog"))
 		return true;
 
 	return false;
 }
 
-static int gpio_shared_of_traverse(struct device_node *curr)
+static int gpio_shared_fwnode_scan_property(struct fwnode_handle *curr,
+					    const char *propname)
 {
+	struct fwnode_reference_args args;
 	struct gpio_shared_entry *entry;
 	size_t con_id_len, suffix_len;
-	struct fwnode_handle *fwnode;
-	struct of_phandle_args args;
 	struct gpio_shared_ref *ref;
-	struct property *prop;
 	unsigned int offset;
 	const char *suffix;
-	int ret, count, i;
+	int ret, i, count;
 
-	if (gpio_shared_of_node_ignore(curr))
+	/*
+	 * The standard name for a GPIO property is "foo-gpios"
+	 * or "foo-gpio". Some bindings also use "gpios" or "gpio".
+	 * There are some legacy device-trees which have a different
+	 * naming convention and for which we have rename quirks in
+	 * place in gpiolib-of.c. I don't think any of them require
+	 * support for shared GPIOs so for now let's just ignore
+	 * them. We can always just export the quirk list and
+	 * iterate over it here.
+	 */
+	if (!strends(propname, "-gpios") && !strends(propname, "-gpio") &&
+	    strcmp(propname, "gpios") != 0 && strcmp(propname, "gpio") != 0)
 		return 0;
 
-	for_each_property_of_node(curr, prop) {
-		/*
-		 * The standard name for a GPIO property is "foo-gpios"
-		 * or "foo-gpio". Some bindings also use "gpios" or "gpio".
-		 * There are some legacy device-trees which have a different
-		 * naming convention and for which we have rename quirks in
-		 * place in gpiolib-of.c. I don't think any of them require
-		 * support for shared GPIOs so for now let's just ignore
-		 * them. We can always just export the quirk list and
-		 * iterate over it here.
-		 */
-		if (!strends(prop->name, "-gpios") &&
-		    !strends(prop->name, "-gpio") &&
-		    strcmp(prop->name, "gpios") != 0 &&
-		    strcmp(prop->name, "gpio") != 0)
-			continue;
-
-		count = of_count_phandle_with_args(curr, prop->name,
-						   "#gpio-cells");
-		if (count <= 0)
-			continue;
+	count = fwnode_property_count_references(curr, propname, "#gpio-cells");
+	if (count <= 0)
+		return 0;
 
-		for (i = 0; i < count; i++) {
-			struct device_node *np __free(device_node) = NULL;
-			char *con_id __free(kfree) = NULL;
+	for (i = 0; i < count; i++) {
+		char *con_id __free(kfree) = NULL;
 
-			ret = of_parse_phandle_with_args(curr, prop->name,
-							 "#gpio-cells", i,
+		ret = fwnode_property_get_reference_args(curr, propname,
+							 "#gpio-cells", 0, i,
 							 &args);
-			if (ret)
-				continue;
+		if (ret)
+			continue;
 
-			np = args.np;
+		struct fwnode_handle *fwnode __free(fwnode_handle) = args.fwnode;
 
-			if (!of_property_present(np, "gpio-controller"))
-				continue;
+		if (!fwnode_property_present(fwnode, "gpio-controller"))
+			continue;
 
-			/*
-			 * We support 1, 2 and 3 cell GPIO bindings in the
-			 * kernel currently. There's only one old MIPS dts that
-			 * has a one-cell binding but there's no associated
-			 * consumer so it may as well be an error. There don't
-			 * seem to be any 3-cell users of non-exclusive GPIOs,
-			 * so we can skip this as well. Let's occupy ourselves
-			 * with the predominant 2-cell binding with the first
-			 * cell indicating the hardware offset of the GPIO and
-			 * the second defining the GPIO flags of the request.
-			 */
-			if (args.args_count != 2)
-				continue;
+		/*
+		 * We support 1, 2 and 3 cell GPIO bindings in the
+		 * kernel currently. There's only one old MIPS dts that
+		 * has a one-cell binding but there's no associated
+		 * consumer so it may as well be an error. There don't
+		 * seem to be any 3-cell users of non-exclusive GPIOs,
+		 * so we can skip this as well. Let's occupy ourselves
+		 * with the predominant 2-cell binding with the first
+		 * cell indicating the hardware offset of the GPIO and
+		 * the second defining the GPIO flags of the request.
+		 */
+		if (args.nargs != 2)
+			continue;
 
-			fwnode = of_fwnode_handle(args.np);
-			offset = args.args[0];
+		offset = args.args[0];
 
-			entry = gpio_shared_find_entry(fwnode, offset);
-			if (!entry) {
-				entry = kzalloc_obj(*entry);
-				if (!entry)
-					return -ENOMEM;
+		entry = gpio_shared_find_entry(fwnode, offset);
+		if (!entry) {
+			entry = kzalloc_obj(*entry);
+			if (!entry)
+				return -ENOMEM;
 
-				entry->fwnode = fwnode_handle_get(fwnode);
-				entry->offset = offset;
-				INIT_LIST_HEAD(&entry->refs);
-				mutex_init(&entry->lock);
+			entry->fwnode = fwnode_handle_get(fwnode);
+			entry->offset = offset;
+			INIT_LIST_HEAD(&entry->refs);
+			mutex_init(&entry->lock);
 
-				list_add_tail(&entry->list, &gpio_shared_list);
-			}
+			list_add_tail(&entry->list, &gpio_shared_list);
+		}
 
-			if (strends(prop->name, "gpios"))
-				suffix = "-gpios";
-			else if (strends(prop->name, "gpio"))
-				suffix = "-gpio";
-			else
-				suffix = NULL;
-			if (!suffix)
-				continue;
+		if (strends(propname, "gpios"))
+			suffix = "-gpios";
+		else if (strends(propname, "gpio"))
+			suffix = "-gpio";
+		else
+			suffix = NULL;
+		if (!suffix)
+			continue;
 
-			/* We only set con_id if there's actually one. */
-			if (strcmp(prop->name, "gpios") && strcmp(prop->name, "gpio")) {
-				con_id = kstrdup(prop->name, GFP_KERNEL);
-				if (!con_id)
-					return -ENOMEM;
+		/* We only set con_id if there's actually one. */
+		if (strcmp(propname, "gpios") && strcmp(propname, "gpio")) {
+			con_id = kstrdup(propname, GFP_KERNEL);
+			if (!con_id)
+				return -ENOMEM;
 
-				con_id_len = strlen(con_id);
-				suffix_len = strlen(suffix);
+			con_id_len = strlen(con_id);
+			suffix_len = strlen(suffix);
 
-				con_id[con_id_len - suffix_len] = '\0';
-			}
+			con_id[con_id_len - suffix_len] = '\0';
+		}
 
-			struct fwnode_handle *curr_fwnode =
-				fwnode_handle_get(of_fwnode_handle(curr));
-			ref = gpio_shared_make_ref(curr_fwnode, con_id, args.args[1]);
-			if (!ref) {
-				fwnode_handle_put(curr_fwnode);
-				return -ENOMEM;
-			}
+		ref = gpio_shared_make_ref(fwnode_handle_get(curr), con_id, args.args[1]);
+		if (!ref) {
+			fwnode_handle_put(curr);
+			return -ENOMEM;
+		}
 
-			if (!list_empty(&entry->refs))
-				pr_debug("GPIO %u at %s is shared by multiple firmware nodes\n",
-					 entry->offset, fwnode_get_name(entry->fwnode));
+		if (!list_empty(&entry->refs))
+			pr_debug("GPIO %u at %s is shared by multiple firmware nodes\n",
+				 entry->offset, fwnode_get_name(entry->fwnode));
 
-			list_add_tail(&ref->list, &entry->refs);
+		list_add_tail(&ref->list, &entry->refs);
 
-			if (strcmp(prop->name, "reset-gpios") == 0) {
-				ret = gpio_shared_setup_reset_proxy(entry, args.args[1]);
-				if (ret)
-					return ret;
-			}
+		if (strcmp(propname, "reset-gpios") == 0) {
+			ret = gpio_shared_setup_reset_proxy(entry, args.args[1]);
+			if (ret)
+				return ret;
 		}
 	}
 
-	for_each_child_of_node_scoped(curr, child) {
-		ret = gpio_shared_of_traverse(child);
+	return 0;
+}
+
+static int gpio_shared_fwnode_scan_properties(struct fwnode_handle *curr)
+{
+	char **props;
+	int ret, i;
+
+	ret = fwnode_property_get_names(curr, &props);
+	if (ret <= 0)
+		return ret;
+
+	CLASS(strarray, names)(props, ret);
+
+	for (i = 0; i < names.n; i++) {
+		ret = gpio_shared_fwnode_scan_property(curr, names.array[i]);
 		if (ret)
 			return ret;
 	}
@@ -284,19 +284,33 @@ static int gpio_shared_of_traverse(struct device_node *curr)
 	return 0;
 }
 
-static int gpio_shared_of_scan(void)
+static __maybe_unused int gpio_shared_fwnode_traverse(struct fwnode_handle *curr)
 {
-	if (of_root)
-		return gpio_shared_of_traverse(of_root);
+	int ret;
+
+	if (gpio_shared_fwnode_ignore(curr))
+		return 0;
+
+	ret = gpio_shared_fwnode_scan_properties(curr);
+	if (ret)
+		return ret;
+
+	fwnode_for_each_child_node_scoped(curr, child) {
+		ret = gpio_shared_fwnode_traverse(child);
+		if (ret)
+			return ret;
+	}
 
 	return 0;
 }
-#else
+
 static int gpio_shared_of_scan(void)
 {
+	if (IS_ENABLED(CONFIG_OF) && of_root)
+		return gpio_shared_fwnode_traverse(of_fwnode_handle(of_root));
+
 	return 0;
 }
-#endif /* CONFIG_OF */
 
 static void gpio_shared_proxy_dev_release(struct device *dev)
 {

-- 
2.47.3

