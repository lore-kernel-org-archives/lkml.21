Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528659;
	b=1Mdwm861rkijYFHBDUoQ8bvNraoKEHUEpUnlF7AgzPty9v6ShDXvjTA3bIBolDUyEl4u
	 Rn+CY6FYdhaXF2otIh0fVoDmJut3sHOHNxTFoqgy1kz8gwblnoo+/M832q2PHQaQ4Y/7D
	 wnK3nCsZVfFS2Lnw+wyEPSIWeSZkofZ/m1hxUMaW5yjy0NlTdcTZFXGUJxIBJkZTm/JBx
	 31WYlz4MmYvlC/JrJoGmoGQzB3tXA54cSngooEp+dMfvsLrB/O9yqWmxA07D1vT5T6b4G
	 MdW51gAnmeJRHU1DlqdQLU+ASyVBSj0R/vBNEEBSBZziAEMwjolcaigCSWJf9D0COUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528659;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xuVAoYMo4pF55HChZ/BdweRpaFISJ7c49b5RdJIpwjU=;
	b=DsWMKMzzS0JdqH5lyXPhLzMqC+tZ24mn5AeLKBPyw38jFNDq5EewwyKnH97UqxuQvQB+
	 qYpwiQNSVsl3r1E/VN7usXR6Nz31fWmRAgQ6tZ/MO/jylNXNUr7+W7EmlgKFfI6XBVujr
	 a6uGYXaiCHY8XdGhPZTUpgSQcjVZi3QQUo3L4fkJWnPucUnsMJjDWiuDz/zKHjvidYCcg
	 bly0xX+K53soRzS12w127zcOo4DF20A8MJ4sq/nuI0+Sh3tDqNdJz8dm38PsjhRmxw92S
	 M347wQY3XDhYFvtFw1BlBx2p4PTGyjF6pZE6C/P6lWKiFOaS0qewzcwQobwUsdCghcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f4BgVm2m;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FELInnXY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D752C606A6AD
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:30:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D752C606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f4BgVm2m;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FELInnXY
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8QUP2100886
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:30:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xuVAoYMo4pF55HChZ/BdweRpaFISJ7c49b5RdJIpwjU=; b=f4BgVm2m6QC7X2Bz
	cjvYXjhDOaCrzTQYh7OLSFZhbAihBv9z7++2jFfH7kYe42YgyMosE1bcKOPnA6em
	bCVTvNsIGIbtmwxmx26PZt7WVzIJSs/LxN08HM5KjsQjcEX/0dgEj+GCy3QUC7NW
	Ndb4sI/M7W2BYcrkz7Gn3go3y5qxDmhhudRE8GsLCim4qBCh9h0cq8GjmBClwas1
	Hq5HlN4tDkdiW2LzeKKG/glcjYRpXLyxNetJ1mgGClyLTqI489A0thZ70l2yedv7
	/w64BVb+WMAHTSiY+4eb2BhL0+3wDNEX0kV03wrWPsWg16YD8YLV4rWvbf9pljwA
	Vb9vGQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcvej06w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:30:50 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-947a607ec40so107920085a.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:30:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797528650; x=1798133450; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xuVAoYMo4pF55HChZ/BdweRpaFISJ7c49b5RdJIpwjU=;
        b=FELInnXYYq99TDJuBfLvZOfHJWZ3pElxo/jjBMZF/MueV1zS8IJmo+cKznK3bc/GhM
         irU5R5Q0axuJV6l91IreARF74UukMKh3HwdfwdrbGuyosbdNSlooOmR5fxrBdosMPJ7k
         6t5cR9fqxQcQNgpWP9/xx5iFLI/N+siGKv6aqOAElQJ3CsERq22KNDtuyU8YkKG6E4Nx
         BtAbl1huhGtVQtwhxFq2Ai0sNAS8na3a29vcDXOaFC8Qq1xt0PiodHG6IJOC370c0osb
         m4M1AKK0S+1w5F0fVxSbbd9AMytHC5Bko7MpfCwkBOjESMPzvB7W98X7FWLiyGNV+dvg
         FHQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528650; x=1798133450;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xuVAoYMo4pF55HChZ/BdweRpaFISJ7c49b5RdJIpwjU=;
        b=rRT5VUhnDIom02Yk+SnMqW0+CgQScM3KBaqwF9DsG++4tVPEFXXUdinTyHoNFjJKBz
         +JXKudGCUZNo0vuRkdZbS40lC5ncEA+TX1SyJpyyHf454uWvdgNU2StBCX9s3MHQ7jYl
         Ys++Q0kn+Rb4asqxgCOFCHL7b+hiV/vsb1ixVznlpdJDGIuEmJZXKlfXH7QEi2H576pP
         ZWYE1gTtGELVx2LVFJ5Oe299Dsr78WbqYOpm/odWbcbTc0+hXysY4qhJZR2YtrO3kcZz
         o2Ie+FcaBVX76/8W0UBPjU1488wdK1fxl8I3kvaMbVln9pV9bxMgwScma94wypoj1Oo9
         1m3Q==
X-Forwarded-Encrypted: i=1; AL+hErHKErH3a8SqIuBcVnlUgLuz781QECOFMQ1RxvB2sJpNPyt1V+29gS/EzalpnIfTvRfDDGCTrQZc14i0gCU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHw7C+Ne/TtHvA5JA6tdCu0VNWmCF821Chtz0ovUlx6xXzMDnAd
	HE5vjtXtFXVN3H69VmcZ5bQR02ThhvJ4jZIc/d6dDBAT/1irBDLgkUuqCxKGcZlrdFuEV9FhcnM
	6E+NpAVNQIBltmNtWltQy58uYCtBUY3pWkm9+uTWavZtmGIwvmO4FPOeehJEV2Jl6uMw=
X-Gm-Gg: AZFdTZc3U9KO8CzRNum14PXPy25H+N2m1T1QomhvPIycwwA8VnSdOHLmcymuXsZ3IEf
	KZFWPumhUOkpfuvCrrIIOaK16IwgHkJL0ehtGBnV7mOBpftnu5CvOditGlqsQA3RsXOSUJRpdFI
	cQi2Mg8OqmPc43YkBvg3t1Emua5cQknh/LfjtFZU/d/PWRRUiLKel71j1k/yNvxiLkb7C1SnubM
	x7mQbFdQIwudshDHrSQWLMTGI8l/MXNbsCb2QpyzNmztMHFiWON/T5+i1fcZmzBh1Qj7HY+aMB2
	PG3zvIlty4GKiTBf/ngYjJYK47KYaeBUq30SAjEPhxn5k2jOAcZEaKcwQ3Jr7hQEvipLRrch/ti
	6wJ8oo2x7zscqKWv5baZ+aU16zx/9udYv5kbwiaJO5c7BUT7YHmloMWMUeY/B10J29jdKxcqyi0
	O1ZjUAOv0Pkw495Izc6tNv5/w/bpaACT/NsJP3Y1MYzZu9DHkTmDP7x2xKg6mMrUTF2SLcmxry
X-Received: by 2002:a05:620a:3182:b0:94e:52c8:437a with SMTP id af79cd13be357-94f11149d2dmr458909585a.18.1797528649757;
        Thu, 17 Dec 2026 09:30:49 -0800 (PST)
X-Received: by 2002:a05:620a:3182:b0:94e:52c8:437a with SMTP id af79cd13be357-94f11149d2dmr458896185a.18.1797528648999;
        Thu, 17 Dec 2026 09:30:48 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bc247a5a84sm2717321fa.7.2026.12.17.09.30.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:30:47 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 19:30:11 +0200
Subject: [PATCH v3 2/4] pinctrl: qcom: Warn if requesting an IRQ remuxes
 the pin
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
Message-Id: <20261217-rb2-bt-fix-v3-2-e7cffd2cbdb8@oss.qualcomm.com>
References: <20261217-rb2-bt-fix-v3-0-e7cffd2cbdb8@oss.qualcomm.com>
In-Reply-To: <20261217-rb2-bt-fix-v3-0-e7cffd2cbdb8@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Xueyao An <xueyao.an@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=7166;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=lN5daH/wNuj8BdSuTalySe33PO/pl3SNB5p5eSof1Wo=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJBw9nUgP/Nl9Joojpn9G9JerqYtekhNpWeVQB
 7KRVqxFt6aJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayQcPQAKCRCLPIo+Aiko
 1QNrB/oCBEciSap80Zj0/ux9KgyQuA12pHhBLGw0umUY2cV+mwrv34VzY0DaZ1oTzntbQQiHU5G
 eP8Pm2l1pO0jsBrteSs5sPTOENOtE43LdBbbSD1OWsNRbqAE+50nWnNf3y+yn6T7RrFmbie6OoB
 Kykw6OlyGhYqHehvNCG7E/8yUmTL7cnlQZVH1ab8G3s3zPwLUTxXLoz4xf3phFqydRTQhRPWoYn
 TiJ3etIZC0J7cgWR4ftIWNOasot2FoEv2VLIxKK6HX92H+ljSCXt+ZfSH8KhGeEGy26Um/E3jBk
 xVqEpJAedQBLfNQbps7GY4skYwFSDrHEMQE/DyPfvXaGHwqv
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2OSBTYWx0ZWRfX4Qytg/O96qRY
 c4DrYYzDq4tKCidhmfLQN0uIMiN3yyN6rPakKX0CT03YGn2KN6oOVTJ+e3aE1ShM/WWBQZEg+yx
 TjE8y5fUUlP86RoAq6+J5zh6OCA1yXk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2OSBTYWx0ZWRfX6LtRDl0yHYxf
 /yd2FKBS+5dtAXbhyc0dh3hOavoFJohQE5H1JOZy2NR9MdFJtsN2HeRnBzBDCS9jNh1l/FfrAXE
 uNHWCX6TxHaXGSFb/lJMsBHGwE2rluw1s6oJuRwohIC17R8PoDc/oLquSfr7IQCFwx0rp+4Xx0C
 Hd9M/DSXgYfOx/oy9nQQoSBJZSnn6eV/bOD4AaEUkH7fcJAq15gEjZAj9ZdHOc4A2HjaxgyKLCD
 c+o8+FvzeqwOf4/uKRc01cLUCXYCvCY1gbayf9GWDxzb5W0oK62NKVauqp7XhuaYb8WssIE9yHM
 9ykWtSUWx+rW698fAAPcAY2STeWOrxj5yt8xBzx3k/F7U6a2dHWuhMEcwsYLbXqD4k7Lc7YSXiX
 VzgYbR0szV4UyfaIeLlY9E4dtSFWSv0vsdFIJAx3tESH4JYbRh/DxSgwg9/DlgSFEUUsEYNAdva
 T6tJ1MRjYvPikM7CSfQ==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b241c4b cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=dYQDxI8yIHyuIotu1N0A:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: 2WEmTSrx-d6QEIwZcFGl8P4VuIYpeaUX
X-Proofpoint-ORIG-GUID: 2WEmTSrx-d6QEIwZcFGl8P4VuIYpeaUX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170069

Requesting a GPIO IRQ muxes the pin to GPIO, even if pinctrl has assigned
it to another function. The pinctrl core isn't aware of that, so the owner
of the pin silently loses it and can't get it back by selecting the same
state again. This broke Bluetooth on the RB2 platform twice, as the wakeup
IRQ was stealing the UART RX pin.

Track the pins that pinctrl has muxed to a function other than gpio or
egpio, and warn if an IRQ request remuxes such a pin while it is claimed.
Both are updated under the same lock as the mux register, so the check
can't race with pinctrl changing the state of the pin. Claims are counted
rather than flagged, as the pinctrl core can request a pin for its new
owner before freeing it for the old one. Releasing a GPIO doesn't drop a
claim, so provide an empty gpio_disable_free(). egpio is treated like
gpio, as the pinctrl core allows such pins to be requested as GPIOs too.
Pins that pinctrl hasn't claimed aren't affected.

Once the remaining users are fixed, such requests can be rejected.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pinctrl/qcom/pinctrl-msm.c | 87 ++++++++++++++++++++++++++++++--------
 1 file changed, 70 insertions(+), 17 deletions(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-msm.c b/drivers/pinctrl/qcom/pinctrl-msm.c
index 7230780ee8d2..9d856ad6bc64 100644
--- a/drivers/pinctrl/qcom/pinctrl-msm.c
+++ b/drivers/pinctrl/qcom/pinctrl-msm.c
@@ -64,6 +64,9 @@ struct msm_pin_state {
  * @skip_wake_irqs: Skip IRQs that are handled by wakeup interrupt controller
  * @disabled_for_mux: These IRQs were disabled because we muxed away.
  * @ever_gpio:      This bit is set the first time we mux a pin to gpio_func.
+ * @func_muxed:     Pins that pinctrl has muxed to a function other than gpio
+ *                  or egpio.
+ * @mux_claims:     Number of pinctrl mux claims of each pin.
  * @soc:            Reference to soc_data of platform specific data.
  * @regs:           Base addresses for the TLMM tiles.
  * @phys_base:      Physical base address
@@ -86,6 +89,8 @@ struct msm_pinctrl {
 	DECLARE_BITMAP(skip_wake_irqs, MAX_NR_GPIO);
 	DECLARE_BITMAP(disabled_for_mux, MAX_NR_GPIO);
 	DECLARE_BITMAP(ever_gpio, MAX_NR_GPIO);
+	DECLARE_BITMAP(func_muxed, MAX_NR_GPIO);
+	u8 mux_claims[MAX_NR_GPIO];
 
 	const struct msm_pinctrl_soc_data *soc;
 	void __iomem *regs[MAX_NR_TILES];
@@ -174,15 +179,21 @@ static int msm_pinmux_request(struct pinctrl_dev *pctldev, unsigned offset)
 {
 	struct msm_pinctrl *pctrl = pinctrl_dev_get_drvdata(pctldev);
 	struct gpio_chip *chip = &pctrl->chip;
+	unsigned long flags;
+
+	if (!gpiochip_line_is_valid(chip, offset))
+		return -EINVAL;
+
+	raw_spin_lock_irqsave(&pctrl->lock, flags);
+	pctrl->mux_claims[offset]++;
+	raw_spin_unlock_irqrestore(&pctrl->lock, flags);
 
-	return gpiochip_line_is_valid(chip, offset) ? 0 : -EINVAL;
+	return 0;
 }
 
-static int msm_pinmux_set_mux(struct pinctrl_dev *pctldev,
-			      unsigned function,
-			      unsigned group)
+static void msm_pinmux_mux_pin(struct msm_pinctrl *pctrl, unsigned int group,
+			       unsigned int i, bool irq_request)
 {
-	struct msm_pinctrl *pctrl = pinctrl_dev_get_drvdata(pctldev);
 	struct gpio_chip *gc = &pctrl->chip;
 	unsigned int irq = irq_find_mapping(gc->irq.domain, group);
 	struct irq_data *d = irq_get_irq_data(irq);
@@ -190,20 +201,12 @@ static int msm_pinmux_set_mux(struct pinctrl_dev *pctldev,
 	unsigned int egpio_func = pctrl->soc->egpio_func;
 	const struct msm_pingroup *g;
 	unsigned long flags;
+	bool stolen;
 	u32 val, mask;
-	int i;
 
 	g = &pctrl->soc->groups[group];
 	mask = GENMASK(g->mux_bit + order_base_2(g->nfuncs) - 1, g->mux_bit);
 
-	for (i = 0; i < g->nfuncs; i++) {
-		if (g->funcs[i] == function)
-			break;
-	}
-
-	if (WARN_ON(i == g->nfuncs))
-		return -EINVAL;
-
 	/*
 	 * If an GPIO interrupt is setup on this pin then we need special
 	 * handling.  Specifically interrupt detection logic will still see
@@ -220,6 +223,9 @@ static int msm_pinmux_set_mux(struct pinctrl_dev *pctldev,
 
 	raw_spin_lock_irqsave(&pctrl->lock, flags);
 
+	stolen = irq_request && pctrl->mux_claims[group] &&
+		 test_bit(group, pctrl->func_muxed);
+
 	val = msm_readl_ctl(pctrl, g);
 
 	/*
@@ -254,8 +260,16 @@ static int msm_pinmux_set_mux(struct pinctrl_dev *pctldev,
 
 	msm_writel_ctl(val, pctrl, g);
 
+	if (i == gpio_func || (egpio_func && i == egpio_func))
+		clear_bit(group, pctrl->func_muxed);
+	else
+		set_bit(group, pctrl->func_muxed);
+
 	raw_spin_unlock_irqrestore(&pctrl->lock, flags);
 
+	if (stolen)
+		dev_WARN(pctrl->dev, "IRQ request remuxes gpio%u to GPIO\n", group);
+
 	if (d && i == gpio_func &&
 	    test_and_clear_bit(d->hwirq, pctrl->disabled_for_mux)) {
 		/*
@@ -269,10 +283,48 @@ static int msm_pinmux_set_mux(struct pinctrl_dev *pctldev,
 
 		enable_irq(irq);
 	}
+}
+
+static int msm_pinmux_set_mux(struct pinctrl_dev *pctldev,
+			      unsigned int function,
+			      unsigned int group)
+{
+	struct msm_pinctrl *pctrl = pinctrl_dev_get_drvdata(pctldev);
+	const struct msm_pingroup *g = &pctrl->soc->groups[group];
+	int i;
+
+	for (i = 0; i < g->nfuncs; i++) {
+		if (g->funcs[i] == function)
+			break;
+	}
+
+	if (WARN_ON(i == g->nfuncs))
+		return -EINVAL;
+
+	msm_pinmux_mux_pin(pctrl, group, i, false);
+
+	return 0;
+}
+
+static int msm_pinmux_free(struct pinctrl_dev *pctldev, unsigned int offset)
+{
+	struct msm_pinctrl *pctrl = pinctrl_dev_get_drvdata(pctldev);
+	unsigned long flags;
+
+	raw_spin_lock_irqsave(&pctrl->lock, flags);
+	pctrl->mux_claims[offset]--;
+	raw_spin_unlock_irqrestore(&pctrl->lock, flags);
 
 	return 0;
 }
 
+/* Keeps the pinctrl core from calling .free when a GPIO is released */
+static void msm_pinmux_gpio_disable_free(struct pinctrl_dev *pctldev,
+					 struct pinctrl_gpio_range *range,
+					 unsigned int offset)
+{
+}
+
 static int msm_pinmux_request_gpio(struct pinctrl_dev *pctldev,
 				   struct pinctrl_gpio_range *range,
 				   unsigned offset)
@@ -289,11 +341,13 @@ static int msm_pinmux_request_gpio(struct pinctrl_dev *pctldev,
 
 static const struct pinmux_ops msm_pinmux_ops = {
 	.request		= msm_pinmux_request,
+	.free			= msm_pinmux_free,
 	.get_functions_count	= pinmux_generic_get_function_count,
 	.get_function_name	= pinmux_generic_get_function_name,
 	.get_function_groups	= pinmux_generic_get_function_groups,
 	.function_is_gpio	= pinmux_generic_function_is_gpio,
 	.gpio_request_enable	= msm_pinmux_request_gpio,
+	.gpio_disable_free	= msm_pinmux_gpio_disable_free,
 	.set_mux		= msm_pinmux_set_mux,
 	.strict			= true,
 };
@@ -1241,9 +1295,8 @@ static int msm_gpio_irq_reqres(struct irq_data *d)
 	if (!try_module_get(gc->owner))
 		return -ENODEV;
 
-	ret = msm_pinmux_request_gpio(pctrl->pctrl, NULL, d->hwirq);
-	if (ret)
-		goto out;
+	if (g->nfuncs)
+		msm_pinmux_mux_pin(pctrl, d->hwirq, pctrl->soc->gpio_func, true);
 	msm_gpio_direction_input(gc, d->hwirq);
 
 	if (gpiochip_lock_as_irq(gc, d->hwirq)) {

-- 
2.47.3

