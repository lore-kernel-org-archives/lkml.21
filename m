Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720338;
	b=xTh31hFrvq9D7OLGfmWfFAaxiW5RklbaCrZBdrj13A62jTC+CFc+Zgop48v/0v8rA9AS
	 wvgvuPVv8JSDRJ6I3Za6mApbKFcQF8VgiH0u7M2uAhNF8vrMkHSIPVboiXeJGCiDKR8aV
	 0jWUwwAZ++cVQyDYeSA8tDilX5JZb2Akh6sOaMr8ZYQnlChuX34dihXY8xIh4ayg3Vxdg
	 UtCw7l+WZnNmR2ElId+4XgTnlj0qfz3dt7g/frjTnTBTxgVAkqOJ1S89xEeWQd2kyijOk
	 H4+5IxDx+Ap8Fzb76qeZpoxgmbpWSLbpGg6fVpV+bRNvP28XWwwExF+CaIpvKZu/7MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720338;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=33eDz+Pglfg5yHGxUcZWY0hNM208R3Kh8wkOGpTCB9w=;
	b=oqfPK5GoP0kH9AFez2eDf0hiiuAJVn020rYNrYbCe85oD1nrQwl0CY/RWOEITC46YCfO
	 fXNsV5p0lhN9nMBetqnLrkWDdB8Kln+tGoZQ2GI3ZCtOcUeParMetDVD8pXc0r90dsUtr
	 vW3tIxn2BGmYYO/JutfVaAui4sn9gfgOpQpuUzoa1DFszF7Wax5XksuQOLtpYS4td3HCh
	 ADDihWkenkB4kDhn0vi70tGp+yMzLL87Nv/gNiWyWqyfrgoECYNKWlE/0qY9cCUpUgcWn
	 inVDIGMRN6zpyhiZRn8JUImfbAz1slgYtx6b76Lqm4oAz1CWKCj8QwBX7Y+CrlHHfJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DOZx5d3s;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FFTSVnVA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3CD5606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 08:58:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3CD5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DOZx5d3s;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FFTSVnVA
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8644Vc4098315
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 08:58:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=33eDz+Pglfg5yHGxUcZWY0
	hNM208R3Kh8wkOGpTCB9w=; b=DOZx5d3svJVjq52LPvLojE2hXAipeMR6YJx0ZD
	uQOcZ7Ae2b5hLqGsu0YcgiajjfOCbikPnhsUv2qYT4JCkxYbPOARBWUTNkkN1kcq
	BBkeVz2ety5flkq1F2Oapbtrl0YMU2yO547KD2aeMQq5sCVBPxNwtJYI+g8ixcsP
	9IvVUDdAV1WWc2OxR3i929/bI30QKf0cSqv4CP9BuhzMXGgKNisA1yrZmt3V96dA
	+DyQun2lFgZY5FQiD7Uih0Fcc58jK4OSPzr9HaBcCkc4LKw0eA7Oj2zxekhF7Swh
	MZljjLXgvPld094k0iNrF0yuBYx/1NXWzNsdxHuJpxdHnPaw==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je58fj6d4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:58:56 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99089f9591aso1009409241.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 00:58:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796720335; x=1797325135; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=33eDz+Pglfg5yHGxUcZWY0hNM208R3Kh8wkOGpTCB9w=;
        b=FFTSVnVAWaIcYdRnMdSzf0VZDVOeMpOEqQfwSB2weC7tw9RLApbFpT5t51pR1JOFGu
         7AbRzU4oACTKUGBpxtP5VCxRgnjEjZ05Vv/aAK/TCiKPEu6PR7t1tQVjEMk7IdWVmR/p
         Lt9l4GH0zjZFmHaGCvDfJIxMYGb5jszBs6Ve+RZfCWlyRtqtLRXUGlpeLVrDC9V6Czwu
         phPhs2qsDAdS3KTt6VrJ9slCs7Qzs+81kFIMNfq9pef2MMlqV1HuamR3p2nRu0n7uaqm
         jE21hED42LyJWvGHhsZP9ls8Awh8doQBLjl0I6lzn9tXtmAqaIDmx28sFl6GoIzdoPlY
         POxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720335; x=1797325135;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=33eDz+Pglfg5yHGxUcZWY0hNM208R3Kh8wkOGpTCB9w=;
        b=VE1h369oDFoBLnpg/oNMoT5B+2ZofzJXtW2W2TtRujz83WbZsxLXfO2oBWvPc0ODT0
         pcu1bM5+9QMUXxuR/ZHyKfBFCWflnaAPT/Brpnft6V8bBcILvh0FzH/+y5moQ9ZrchCi
         gKfqOzz6sQJWrgewwD4neL4VRLlWRCxeRPDxi850fHkKqpayMGoNi2+IFNYGu2BpeQyc
         53/MGwLGyAKuV9SNIF/t2mMlWzG75mcSqZhfQhP1v435XNsweNAXWBb6NmDz0+pETQ2C
         almcli97JCJp6/SC2yTMPMWMJPFEBgufnPfPucTbe1mQGyzG/gUKHrKndxwv0X557bnH
         Mw0w==
X-Forwarded-Encrypted: i=1; AL+hErEGr50+gU6DcAnrLhWarom83nh5qqbu94qbpQ2UTTv25tnyUR4F8ssy/XASbUY7XqkpLQnQUnbsBE+RqRU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFeMMb7XQplpWEEKpxZ0xsongr97GYg8DxiMLO0hKWxtMbsQPNF
	OsqWm+jGGl3Tlg1YryX2iFwcfSi61vs1uTnWQGiMc1OlP13utj68A9ItwJdW0MM/DyE2cHGfsKZ
	sdKDoaISxGecYoUwX9XiUKR+iPq/dQfk184NK3KhjH1D2lbylY+ZsLLbUok6SCTyKnvuS2nDD0Y
	w=
X-Gm-Gg: AZFdTZeeQch3WzxJOiW9uXq9SWroebJlDcOCcUMORHg7A+Oqk5G55/99tVO/ZSjG8IN
	ZR4D2YXZ6NRMrsb+Bu/8qUjhmXM4ndFPXQvqNtdg49QI3bLFEpmK4YlE71E8u8ElU9hDVyk0t1Y
	oL5TLuOlhvYzYAunjEWW8Hrv2LqFuKRX5JS2tKS86yEhOXJTfF6VAHmBCjmOPl50J53VRVRtOI3
	Jmez/CTXynUuzj0S1NXvaihzYy8CFYBx+Bs+KmI/8kzVfS3ugExPTXfOMah3kwLj9p/GOyPQfRR
	oanCAeeG9jBFwYNx7NF8y31VGZqDBhSNowtvD+Jx1tAiXP75r6ZRUHzGoCGRCEeXDjoK1bfOBj4
	Mn2rARbkzp2f1tPfgCAywAVdwJORTKUrhompButLVN4I4hoTUkWVgiFUz
X-Received: by 2002:a05:6102:26d1:b0:7d2:cddd:935a with SMTP id ada2fe7eead31-7daec8043aemr10642430137.16.1796720334555;
        Tue, 08 Dec 2026 00:58:54 -0800 (PST)
X-Received: by 2002:a05:6102:26d1:b0:7d2:cddd:935a with SMTP id ada2fe7eead31-7daec8043aemr10642418137.16.1796720333886;
        Tue, 08 Dec 2026 00:58:53 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0f6sm24845932f8f.31.2026.12.08.00.58.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 00:58:53 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 10:58:50 +0200
Subject: [PATCH v2] reset: gpio: Parent the reset-gpio device to the GPIO
 controller's parent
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
Message-Id: <20261208-b4-reset-gpio-parent-to-gpio-controller-v2-1-01946141c189@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42OQQqDMBBFryJZN5LENGhXvUdxEeNUU2zGJlFax
 Ls3Kt2XgQ8PPv/NQgJ4C4FcsoV4mG2w6BKIU0ZMr10H1LaJiWBCcSYK2kjqIUCk3WiRjtqDizT
 igQZd9DgM4KmSjMuybEumW5LWRg93+95Nt/rgMDUPMHGb3xq9DRH9Z39l5lvvZ1V/W2dO0/Gzr
 ECBrgp2xRDy16QHg89nnoLU67p+AQvz0tz3AAAA
X-Change-ID: 20261023-b4-reset-gpio-parent-to-gpio-controller-6401488d80ad
To: Bartosz Golaszewski <brgl@kernel.org>, Linus Walleij <linusw@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Philipp Zabel <p.zabel@pengutronix.de>,
        Tyler Baker <tyler.baker@oss.qualcomm.com>, linux-gpio@vger.kernel.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=4501;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=dy1ZkQPSeHl6TlODo9IQTlgkAxEdhzBz1KercUNfuZM=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrF8bLNworxiGgBxojWaAAsMUnHX5IEvdM9NaFJ
 Mlm1JiCwtiJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxfGywAKCRAbX0TJAJUV
 VozJD/9TvJwEbi2PmEtltQD2UgvD9MMlsMA0ZapLObpU0apSmR7br/n2exqD0uMSldKNiEWMawq
 OUVZE2IOfxFD/Vn93FW49fOWbPa7fz0eFxg7reR91mvc1diMW/+QcBYwxyaMElpEeKjNucwhFae
 OszbhjmjWYbe7cz3lOHQRxJN3fiRqzXt3WzNNWcfI6yf4/286wnHwzqtufcLvTqVUQhXPj/j48M
 mwJLSDyaCluHmMiYeWcci5VUzCy3BVX34mRmWpeC7hoTwhokb2TQRUBTDGkzSySUwlQDzz5sfRk
 zjq5HwfQ1NeTnbRa9EebdUjB45eqj2p9cbS9Ggq7fEqM9SJ+ziQi99GLOJSHSBciMbQIin5CGze
 iIygOBGypj1bDzq3N/mfOf+b3BrKnjC71/MlVMWbpA4xXHciwOPPl76PNxHLoHQLSl93Ff0ht1P
 6blaHJbtLyOHOwHL45u4ypDDP8gHt8szfw5x0/9v0l8M2X5ME4lEbhJPoXwEgXieecfzBUXqATn
 2kLBHeNeySGvMMu5k9EpuAPeyXBquz5ZN701bwan9n66egadrk1DqJy5QCqkUfeU+mQ9KgDebaN
 S3Irpraj+vFOH6FeevqeIDrl2q94cRxzJmnwNZqaq8TmEV6aFAkbRvt63nTX/nAmrzq9VIuqS0q
 9AP7XUROf5EwrMw==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-GUID: IkjQnxelHw-ggNQsbk5HqL9L2KW4gUjQ
X-Authority-Analysis: v=2.4 cv=bKyDs/+Z c=1 sm=1 tr=0 ts=6b17c6d0 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=LH0YZMinPs_rlUJ4-6oA:9 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfXySFY0hwBWrv4
 BgQn185dqP81uw3c+K5LHVcZHgzhJH67Y207a9mFbA7+pAopVIpuW6cOk1wrNHHc59+pqqVz8lt
 xyXbhazTOMFbopaamvYACK3ZAIFe+e4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX5r16sW4GRaf7
 JlgagtEbAb4RxRYRXMgaRnQpNhkz0TydpxjqF3YkS/3P8qduy8L2H1YOfp3MH+2WmMhSjr1KP2o
 mdFMn31sN4ebt3r5dUYSGRhWdVBpJBb0Eq7YKE8rkGn0lBtB90H0SbGuc9IU+jMPNwd4F86a228
 PFV7H+BWLn/4DlmR6DQtsgP5a1qzodT5HX2GxH2Gt0eeK1OJvdiZFSYq8INq3pvvbl6Vyzgnkpm
 6lNurPCd0JONgB11QbJWZgMCjm7xpc0nkPj99hJUS4FcI/BaOIs+2jy5V2iuV5vv3m5rh3enqp6
 RWfItq3zQp7vjtcXxbXpw5EejGIleH/PYhnm8e9IQesVhmCUNOJrZXAwOdlxqJ6L8xCOWUS4JxH
 quYsIyi1ilu7EBWezjIVx5+FCkiOI40/OXG17FfhSGMbu9DOxoPptaEsDe3VLopIRFm48xrYhHv
 TDfTeHZOOV7UpWlY8Sw==
X-Proofpoint-ORIG-GUID: IkjQnxelHw-ggNQsbk5HqL9L2KW4gUjQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 phishscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080030

The reset-gpio auxiliary device is a child of the GPIO controller device
providing the reset line. That device is unregistered when its parent is
unbound, which removes the sysfs directory of the reset-gpio device with
it, while the reset-gpio device itself stays registered. When the parent
is bound again, probing the reset-gpio device fails:

  reset_gpio reset.gpio.0: really_probe: driver_sysfs_add failed

and so do the consumers of its reset line. This happens for example with
the LPASS LPI pin controller, which goes away together with the ADSP.

Make the parent of the GPIO controller the parent of the reset-gpio
auxiliary device too, as it stays registered while unbound and gets a
new GPIO controller device when it is bound again. Keep using the GPIO
controller device if it has no parent.

gpio_shared_dev_is_reset_gpio() requires the reset-gpio device's parent
to carry the GPIO controller's fwnode, which no longer holds on
controllers with a gpio_chip and a separate fwnode per bank. The check
is redundant: only devices compatible with "reset-gpio" get there, and
their reset-gpios reference must already name the controller's fwnode.
Drop it.

Fixes: 46dae84a90f9 ("reset: make the provider of reset-gpios the parent of the reset device")
Acked-by: Philipp Zabel <p.zabel@pengutronix.de>
Co-developed-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
Prepared with help from an LLM-based assistant.
---
Changes in v2:
- Squash Tyler's fix dropping the parent check in
  gpio_shared_dev_is_reset_gpio(), which this patch would otherwise
  break on controllers with a fwnode per bank (Bartosz).
- Reword commit message and comment to use the GPIO controller / parent
  naming consistently (Bartosz).
- Add Fixes tag (Tyler).
- Pick up Philipp's Ack for merging via the GPIO tree, Cc linux-gpio.
- Rebase on next-20261207.
- Link to v1: https://patch.msgid.link/20261026-b4-reset-gpio-parent-to-gpio-controller-v1-1-11549e6ea930@oss.qualcomm.com
---
 drivers/gpio/gpiolib-shared.c | 11 +----------
 drivers/reset/core.c          | 12 ++++++++++--
 2 files changed, 11 insertions(+), 12 deletions(-)

diff --git a/drivers/gpio/gpiolib-shared.c b/drivers/gpio/gpiolib-shared.c
index 7f8b31ce4b9e..0f37342b9605 100644
--- a/drivers/gpio/gpiolib-shared.c
+++ b/drivers/gpio/gpiolib-shared.c
@@ -393,22 +393,13 @@ static bool gpio_shared_dev_is_reset_gpio(struct device *consumer,
 {
 	struct fwnode_handle *reset_fwnode = dev_fwnode(consumer);
 	struct fwnode_reference_args ref_args, aux_args;
-	struct device *parent = consumer->parent;
 	struct gpio_shared_ref *real_ref;
 	bool match;
 	int ret;
 
 	lockdep_assert_held(&ref->lock);
 
-	/* The reset-gpio device must have a parent AND a firmware node. */
-	if (!parent || !reset_fwnode)
-		return false;
-
-	/*
-	 * Parent of the reset-gpio auxiliary device is the GPIO chip whose
-	 * fwnode we stored in the entry structure.
-	 */
-	if (!device_match_fwnode(parent, entry->fwnode))
+	if (!reset_fwnode)
 		return false;
 
 	/*
diff --git a/drivers/reset/core.c b/drivers/reset/core.c
index 0bff49d9b558..7a16baed87a0 100644
--- a/drivers/reset/core.c
+++ b/drivers/reset/core.c
@@ -1107,7 +1107,7 @@ static int __reset_add_reset_gpio_device(struct fwnode_handle *fwnode,
 	struct property_entry properties[3] = { };
 	unsigned int offset, flags, lflags;
 	struct reset_gpio_lookup *rgpio_dev;
-	struct device *parent;
+	struct device *parent, *aux_parent;
 	int ret, prop = 0;
 
 	/*
@@ -1185,7 +1185,15 @@ static int __reset_add_reset_gpio_device(struct fwnode_handle *fwnode,
 		goto err_put_fwnode;
 	}
 
-	ret = reset_create_gpio_aux_device(rgpio_dev, parent);
+	/*
+	 * The GPIO controller device goes away when its parent is unbound,
+	 * which would leave the reset-gpio device without a place in sysfs.
+	 * Hang it off the parent instead, which stays registered and gets a
+	 * new GPIO controller device when it is bound again. Fall back to the
+	 * GPIO controller device if it has no parent.
+	 */
+	aux_parent = parent->parent ?: parent;
+	ret = reset_create_gpio_aux_device(rgpio_dev, aux_parent);
 	if (ret)
 		goto err_del_swnode;
 

---
base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
change-id: 20261023-b4-reset-gpio-parent-to-gpio-controller-6401488d80ad

Best regards,
-- 

Abel

