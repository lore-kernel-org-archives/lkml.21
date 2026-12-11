Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981956;
	b=g0R21U8QsjxuBKNHRtD1JjsmK5yUJiDdSR9gdBTi+dSe5Hl8MAiFq7e+esN5n4rMrbV8
	 kMxbe/jQDNlaS444xBzoa7nCP6g1rivKT03G60nAsqATe62OHmNSlLqW4BXEkh1ymWROk
	 OY8kgwXTar3DpMqewx/QTgKJwa4Ui2WeY/zBiPS8Ip1YraQPvfOTY99IwHRv5oWEgtYsb
	 ONd45nK8SvLA1AeehgC70idPRO5ByCyGVFXzklLM6pvu6IIqvaCY+Hi8fGpaJCeLoj8NW
	 sQxfU6PKvRdr8q6Ijxb75+5MyseW6LWOSyW7RUC1pHSACtf/sG2mPGikEwl81a31aig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981956;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aOwcXxnK4a5ItwsaIqMOyWMYhSHFOakwItjg2UxQWl0=;
	b=aOxlouybD3+6+GpUk+2aZBABolRJpUjkQHj89gYUDJPrT9eDNoa9hLEuNi1ahuizShxb
	 W1S7bF5zExR9ML1GZyuQ1Q0X4Yx7GA+5Il2LNXZS4qVC34TdaswiPXil7u5RvzAO0OP/1
	 YI8rgLxfMfT7nmzXOmojqz4t9/BZYIYPMnqrMr71Ke0trze7BbAOW1xkpFZmAVnzaqnPE
	 /o8dbISFV9ZZimbsFinZmouje0kVipkaB31vhWXZMZUVxlTinE5nfm7OCzK/gmeuc/PnP
	 EwFXKG0WtvmbbY7tvZXtfgVznxbD1DaaZ40uN07ENjXA3fvnj1EaaJP7r7o7pXsvoGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ly491hvJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kCRiOiL2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACE72606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:39:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACE72606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ly491hvJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kCRiOiL2
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p5Eo1473690
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:39:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aOwcXxnK4a5ItwsaIqMOyWMYhSHFOakwItjg2UxQWl0=; b=Ly491hvJeO/0rcOt
	K0GM22XlFyaGoCgZ9/H68P7Y/CYz+Ys8MWwFYQfaKvMwmVnZELucbeSBr5kFlcdE
	HocaV3SDgXCOinu3BjhWr4FE7qz+K2dCO+b5wrons4yN3gQriHa+4dxctboMLq3h
	Gd+rHF1tqIx0U4ycJjpz2IhFMFw4ODlyaiLzbrNOo9W26LzN25o+We7hWBDmptJm
	Xj/qN//HeUZpHQyv8W71RKV4GvfYjXJDiUPhhL0kQ4Ix/ORSSbxlEyhlO15FNg8T
	axWyVW4s5BJ6RWAFtvF0vR2lzv6TJAJsfcwqqEU+HKuHjlEAFGBflXrh096c/BJX
	xSrWJQ==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf0pru-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:39:14 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921e105aaedso571096d6.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:39:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796981954; x=1797586754; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aOwcXxnK4a5ItwsaIqMOyWMYhSHFOakwItjg2UxQWl0=;
        b=kCRiOiL2hasXEKTYEOezXlNWz3XWnOZ5Jv6IU1TlseMTCugNrKZEJ7dQwF7gI/OKLc
         Ow2P3K0cr+qCgPxcG9levU2C/4RE5UbdPuxfjEiy6qzLtQtSTfkaxFgyDsiL0SMbXEFK
         tO8cxwOE7PezvSjKDRKg/jlngBieRM4g8f+fj/rld5utwFFLxjvZEP3qmi/+amogjSo1
         HBRBoavfQq7YHypSubtd4vXkCdQa4H1CNd9Vp9De13VCGrY3+uWjFXWukHMlx2eXnqqT
         LoY0IkuZic57Raop5NKW6tkj6qaAKtms2JmLSGHERBt+ALzXkntsv903xhBGupiW8vTb
         B1Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796981954; x=1797586754;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aOwcXxnK4a5ItwsaIqMOyWMYhSHFOakwItjg2UxQWl0=;
        b=lQWonTs5HwBTZJtF9A+N4/6A3ghpcrINrp6jzXAOh78xX74MDWTIrpAzoboHSm3Uuj
         w58el26DLwQkG+j8wQ1bXM8+1jAjMxevRO63/umhbv0FFfHC27Fo/+FyN0x4C6jWVgus
         O7svW8wh5WvXKATBOkr4jyYycm1IAvN6Y7l1b9jkfhuHrz33q/jPBf6gjNzfhrXjCR7V
         hD7DLEjVjOyKtpuh9LrqmWTW6NTbQ2en40cdZTFiAbQ/H8SZnmYBF5Wv7Bfdk1Glggjb
         YZTb9TAZ/Mr7ntCJgGTdd7niBpecfKGPOrqFQ/ekHAVZmrdg2/pMwG4f7+jDvA1JV9wm
         WIdQ==
X-Forwarded-Encrypted: i=1; AL+hErFmwkgoN2aT6iWqp0MKoP3e1RfJbRHHSxTg0OoXY8MXx3pslijQ1YUZ2mYoQTG8u2TSwOn+Ph4VqSn9Zb4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8hhL1RLLgFC7NXaOeEjbupQknsplkwMTLanv5q7Rm0Wt8MHbhA
	0aPRW0oGH66vymZwHCSHkj9F50eW8U+kjOrY9Qm/6iOHS14Q6nmTxHiOkBn9ySs20b0IJKwF8U2
	3ETsM8WJ15wi1hTyfY8GFnjpzUjyxyjtjALf+7NsP3oOq+RAwbCfbw8SS5bpwgsWrHgI=
X-Gm-Gg: AZFdTZcHY0xku9/j7x0BJKQ0ardwA1A2NWj2K5cWMAlWpB3yTZvzu/2vteA/DLM548G
	LaY/kwGrIEb0nHg59WR3orOn56TPEEYXbp2POL1lNNWFZ4gGTsjOHQn89H0C8q5vf3HYkAbjj1V
	DVo40JxQ3UH4Nr1SoiM2fArVQsgyodY4r/L1YU15/IMMP+a4VzE1/782p+d5BKXjLtmEp+gklL6
	YCyJGPlGm+Bd+EjEsQUvL4YpERXyB9bGThZWMNx73jedJOrPz8UjhOiuCfdos8vwSbbFSXxdHFx
	EMGtXSoMJwP4Og72lumCZw0EdjN/xpJXjxt5eUOVDE/OgK1bC5QFr3MZzL60ZDbPQHdKY888j6/
	PqQq+yfyLeGM41c8r5hPo0okjKKl9t4JlgSfxw6V+7pvfpysZdhj3a3pKK5637SCnSFXNcbM=
X-Received: by 2002:ad4:5c63:0:b0:921:f3fe:2536 with SMTP id 6a1803df08f44-923e5743715mr39698586d6.5.1796981953684;
        Fri, 11 Dec 2026 01:39:13 -0800 (PST)
X-Received: by 2002:ad4:5c63:0:b0:921:f3fe:2536 with SMTP id 6a1803df08f44-923e5743715mr39698156d6.5.1796981953044;
        Fri, 11 Dec 2026 01:39:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d095085fsm61428666b.23.2026.12.11.01.39.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:39:12 -0800 (PST)
Message-ID: <eb3c532e-5bf9-4ffb-8e5d-23851d99634d@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:39:09 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] phy: qcom: qusb2: Add charger detection support
To: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Wesley Cheng <quic_wcheng@quicinc.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261111-shikra-qusb2-charger-det-v1-0-5a9d919c66b5@oss.qualcomm.com>
 <20261111-shikra-qusb2-charger-det-v1-2-5a9d919c66b5@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261111-shikra-qusb2-charger-det-v1-2-5a9d919c66b5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzOCBTYWx0ZWRfX3LwZkku1vIyr
 s3H98gmFYpHEPZAPO4jZ+G+cI+wI7/L8LyNWbgLU2wUoCj5CJq5nsRE7hmS2+6Hn6ckXd728vpT
 1l2kXWObBoF6+AGPoH07T5DMjwsCyo8=
X-Proofpoint-ORIG-GUID: zfEft60r21ace6DHeWWXpiY4F2z2ZzRw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzOCBTYWx0ZWRfX1S5f2NQMYXJ3
 bYQq/MhtCB+y3fzC56lgtz17qFy7R9pGF+1UyCwMsNVAx2lSh3WWLHWk7wo/Ts6MDzFwzE6/pQm
 see8Sogt8EI5JiQFCurl7RER+HHGseucFodCHNfC87soHrq9weZJv49/NbiVjPFbyDhhx+eykhv
 ESGSdwtJwozXOhBrYMQb0rPDNHdjTGqyjLz9aGyBSXBDqe5w2HwhIwGnWmyA8y89ro3Zeobq3+j
 AYL/kolH5i8ymAA8ep3xtrzjxXWfpMCzCdr7AwCtdC8TcNTjFDNNX+XBATeZykLWNc0mv1XjAfN
 kcufJpO99S4TjjC0IP2hr35WT1Lt5B0EGMr84TJeYTjwbqJC4k0zS2xsvHEPfix4FtxJp0DgBqJ
 3SnQNLgz7mCKYZRg2ebl7Yg+BMvgcZAJJlPkEsUwKg2f57X42uML6sf2+mPXFrUjTO8gpwefDCi
 t1TTkEQgoqOMxSBRs1A==
X-Proofpoint-GUID: zfEft60r21ace6DHeWWXpiY4F2z2ZzRw
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1bc4c2 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=0lLEtS3XOcGf69DSImgA:9 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110038

On 11/11/26 6:31 PM, Krishna Kurapati wrote:
> QUSB2 Phy is capable of performing BC.1.2 Charger detection by controlling
> the dp/dm lines. On platforms where the PMIC isn't capable of performing
> charger detection, the responsibility is delegated to the phy.
> 
> On Shikra CQM/CQS platforms, the PM4125 relies on QUSB2 Phy to perform
> charger detection. As part of this, the following changes are being done:
> 
> a) Refactor phy enable/disable calls to control regulators and clocks.

This should be a separate commit

[...]

> +/*
> + * Different circuit blocks are enabled on DP and DM lines as part
> + * of different phases of charger detection. Then the state of
> + * DP and DM lines are monitored to identify different type of
> + * chargers.
> + * These circuit blocks can be enabled with the configuration of
> + * the QUICKCHARGE1 and QUICKCHARGE2 registers and the DP/DM lines
> + * can be monitored with the status of the INTR_STATUS register.
> + */
> +static void qusb_phy_chg_det_enable_seq(struct qusb2_phy *qphy, int state)
> +{
> +	dev_dbg(&qphy->phy->dev, "chg_det_enable_seq: state=%d base: %pK\n", state, qphy->base);
> +
> +	writel_relaxed(0x23, qphy->base + qphy->cfg->regs[QUSB2PHY_PORT_POWERDOWN]);
> +	writel_relaxed(0x35, qphy->base + QUSB2PHY_PORT_UTMI_CTRL1);
> +	writel_relaxed(0xC0, qphy->base + QUSB2PHY_PORT_UTMI_CTRL2);
> +	writel_relaxed(0x05, qphy->base + QUSB2PHY_PLL_AUTOPGM_CTL1);
> +	writel_relaxed(0x22, qphy->base + qphy->cfg->regs[QUSB2PHY_PORT_POWERDOWN]);
> +	writel_relaxed(0x17, qphy->base + QUSB2PHY_PLL_PWR_CTRL);

Please use lowercase hex and decode the fields of
non-electrical-tuning registers

[...]


> +/*
> + * qusb2_phy_enable_phy - power up regulators and enable clocks for the PHY.

Isn't this just manual runtime pm?

[...]


> +/*
> + * qusb2_phy_forward_role - forward a USB role to the controller.
> + *
> + * Only called after charger detection confirms the port is SDP or CDP, so
> + * the controller knows it should operate in device mode.
> + */
> +static void qusb2_phy_forward_role(struct qusb2_phy *qphy, enum usb_role role)
> +{
> +	if (!qphy->controller_role_sw)
> +		return;
> +
> +	dev_dbg(&qphy->phy->dev, "forwarding role %s to controller\n",
> +		usb_role_string(role));
> +
> +	usb_role_switch_set_role(qphy->controller_role_sw, role);
> +}

[...]


> +static void qusb_phy_port_state_work(struct work_struct *w)
> +{
> +	struct qusb2_phy *qphy = container_of(w, struct qusb2_phy,
> +							port_det_w.work);

Odd line wrapping

[...]

> +		status = qusb_phy_chg_det_status(qphy, STATE_SECONDARY);
> +		if (status) {
> +			dev_dbg(&qphy->phy->dev, "charger detected: DCP (dedicated charging port)\n");

Some of these messages are overly verbose, like expanding the TLA

> +			qusb_phy_notify_charger(qphy,
> +						POWER_SUPPLY_USB_TYPE_DCP);

Again, odd wrapping

[...]

> +	switch (role) {
> +	case USB_ROLE_DEVICE:
> +		/*
> +		 * VBUS is active; start charger detection.  The state machine
> +		 * will forward USB_ROLE_DEVICE controller only for SDP/CDP.
> +		 */
> +		qphy->vbus_active = 1;
> +		qphy->id_state = 1;
> +		qphy->port_state = PORT_UNKNOWN;
> +		queue_delayed_work(system_freezable_wq, &qphy->port_det_w, 0);
> +		break;
> +	case USB_ROLE_HOST:
> +		qphy->id_state = 0;
> +		qphy->vbus_active = 0;

Please keep the assignment order the same between different branches
to make it easier to reason about

Konrad
