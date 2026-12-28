Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798447886;
	b=Uo2lWkn0g/PvqqFMJHYecE689LHEybouOTcb4SkDvzE5EklJq9FhQ9yVZM4D/2qgZLTO
	 jBnb+586YmXS1DjKtvmck90XDr/OKZQIBu47zCpjOZwtkIH57TLWOhNM7oyGjcRHenySS
	 AbS8D+b8fRw6z5sWeJyjeswWpdqIEx0vaYvZfmodx6cuiDGpcmL+lQ0lPzESqVf+bJvz1
	 iUM/G23uPCAALeI8BIlwms21ukja8WJHxzC/o9crQriCXalGGVqZz9odv+h6ltDGcfVoE
	 LqsVLtYNYvDmZ+rwlVykunzwyftAgKoG9zQBPF/5j7Dk+AKKBIMCkye5MeRtVel4f+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798447886;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0He0LerXY8yuQGh7wAf0YcjXX/3ZSZHmVAJfsai97qk=;
	b=5CyGdniavvMk8EEwKYrzcIqLmB2W05eJ0goPnChBVCGBB8yrqdXQtf6e+R83MHkIar5a
	 PURgj5xVDodNwPFdeP7SaaX6TKUnuXd8Smejw9+TXi65EKCFR6JDHxdxaaq9jucDV15ab
	 oTTBTBZ7eGbqcocDg+t2CPVLJHbjaN8MuwaJDGuwrjz/UAi2FsiDj77d5tBBx8GsNIMdX
	 mBMek4aiZyilFFAFnGdG5IjHcwrEJnKBsByHsbwTJwIXKJfLgZXyz/9R6dOA/iwmnFhOH
	 e48eGApfut4jb3bOl6mAHilrKSvTeEs4ngkin4sYq7Ic1iH+I/KY4yrEvGy0pZcYUDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jsFLTxwZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BLFl2lD8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 053E8606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 08:51:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 053E8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jsFLTxwZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BLFl2lD8
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7oxf93241533
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 08:51:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0He0LerXY8yuQGh7wAf0YcjXX/3ZSZHmVAJfsai97qk=; b=jsFLTxwZLr6x0eDU
	dpmwppnNTQ5BCBEC+xwMA8RnAC6sKzoWFerrvsyZRBejvWm8fOD9uQSlX8NAc+nU
	tnXLtQydqzM3cvaqNunR4yyc+fCTfeWmafOZcQnY7w+4tka0G2iUZ1RJQsHqXjqu
	B4Yah/RX5rbtx9pYGdiBd9mLnDLikbbXRZr1g5Ev/ox4oOMTc+f5RYLXzA0DeJhr
	+Qa4UDB2vS/kRHGQ0vktMmpfSef+nwmWgfTtgPKORJjEhybXzfaoOxor02gEurLk
	8pGSk0JJpgQaqsT3sKqi19ucVIJ0y7WOU/J1qwTIG815lVrUWGhH77mWuBJezm9h
	oa3VDg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4hrmq65-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 08:51:25 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38d4ef14eddso101624eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 00:51:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798447885; x=1799052685; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0He0LerXY8yuQGh7wAf0YcjXX/3ZSZHmVAJfsai97qk=;
        b=BLFl2lD8AMoxOYdVbQXVz+QOVa+PL5HgEJkUi2glg3f8ijOD903UXq5tq+rHta8tpN
         hNLLz5GPdZRZt1fWtjLah5AflFD7rfSqyrNmLr1rO1rc5b9o0tX7hGmdpB1p7Tb0sFzK
         SF6DP0JYXBQDg2fUCy6Mtz7WAS4jCmmOFCVro7ce0378T2zO/DKIGPMytguSMZfAJbrQ
         3ahKktQwPNPQoB0tHe2N/2kwdf/tcGWHjT39CQ3BYNYgeA7c8QSfxgnpfyQx+he22tub
         gkfi9zEdw60xTd56pMKrbgqegFhO9COeT8ZAXl2Q5A5b/MJ1yBH13wFyxBc+ajdhyhey
         84Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798447885; x=1799052685;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0He0LerXY8yuQGh7wAf0YcjXX/3ZSZHmVAJfsai97qk=;
        b=qvBvRORkp7aMI3zjBeaGQk1Ia4GwfSUX+u5QW0c/dwe86dN69jN/oJO5rQmpwZzyjI
         2BvJKNWyPtS6VlNnb6vydg7ntN9NMsoncekvX2vXRsc8pyZqrTg5aq8kYiukS6+/wFqG
         MBpUTecQ4fbb28KYnrtD7i2XBD+3pWp0ipRy2nMWCuVa4k4NmaVi5Vzt0F+x6YVPWGZK
         WH5lxtUxn2hqKoKwBG8Kv54MEVKTTeM8uQ7c9s8SUORXWhXTCva2YY1flto8OQRLUqy5
         LwxHCFH85lD4BCSbVr9gt0UqKVzIKuv1r2AcsTye/LlJCJe7WgeG4098SdE73fwKk0aQ
         djLg==
X-Forwarded-Encrypted: i=1; AL+hErHEUlGin7+Tucm4k4FSOgEFXVvGtRkUCwx8ic61hKxXR2Hytm5eYxqpuZqqQ0sbgTaD7Bp7hxYPYyFagw4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/M2BqnB+mwmTD5j7FzdU3nqrKsXYINQImhZISW762QzFoyr9y
	D2L2d6a/X06qdT8tYIa7tvr3j9QI4ELWBYPOClCpD2G86a/uF+MkwB8hxLtBtDVWviyhqzzJb9V
	/QzisfOEm9gqw0XjjtzNXQ7ftmI8nmFyhpuRsMvszaS+K+YkRjIR7dvm+G2sh0/6IXbk=
X-Gm-Gg: AZFdTZd37E9xEWWsjuvbmvlkSjpa1DCxfI48I5V4IwxtsGXgRHmtDl/Jb/7qi8nrfXW
	JYPBi/xeiPSxaVuV/LUU3iAbOuvO2iQDmRN8TEEBbpm06XHO3F6e4RRn6U9VNq67uR1q0RzuBHb
	rTZiYFe2LE7QEF9/iLvQe800WwmIRBQda5y/+U7xiRlAcX1g531CeSQes0cU9e2f7UuhvijJtTZ
	A8U+xJGhesggFpsG9lXbR03b4eYlqnUVbjCL4vaRL4uEyzWR/upbff8+ytWwYazH1F6zCy8PxKR
	tTH2hqzBjiTxHjUmgSbsgCJSeCMjFL5QaCu8YA5o7K1+ZFxgEkQ3gujNriGYgx0KHA0qRt9RKEc
	rKBgW+1dmuBWrUp9QEq/r3Ukz8jrlbOoQGiTJUzAFg6iqRwHMLk9m4+8WeC9mgQTsS1ec5PLrRm
	jz6dq+m2UJRIh3GYarRO8v4owCtEK5lg==
X-Received: by 2002:a05:7301:1804:b0:381:6297:8f99 with SMTP id 5a478bee46e88-38b182a2445mr25813375eec.2.1798447884552;
        Mon, 28 Dec 2026 00:51:24 -0800 (PST)
X-Received: by 2002:a05:7301:1804:b0:381:6297:8f99 with SMTP id 5a478bee46e88-38b182a2445mr25813339eec.2.1798447883949;
        Mon, 28 Dec 2026 00:51:23 -0800 (PST)
Received: from hu-zijuhu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm65997526eec.15.2026.12.28.00.51.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 00:51:23 -0800 (PST)
From: Zijun Hu <zijun.hu@oss.qualcomm.com>
To: Markus Elfring <Markus.Elfring@web.de>
Cc: linux-bluetooth@vger.kernel.org, luiz.dentz@gmail.com, marcel@holtmann.org,
        zijun_hu@icloud.com, linux-kernel@vger.kernel.org,
        luiz.von.dentz@intel.com
Subject: Re: [PATCH 1/2] Bluetooth: btusb_qcom: Implement and apply driver-local devcoredump
Date: Mon, 28 Dec 2026 00:51:22 -0800
Message-Id: <20261228085122.3642811-1-zijun.hu@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <c1795c56-2ad8-4ef2-b197-cdfa4eaf93b6@web.de>
References: <c1795c56-2ad8-4ef2-b197-cdfa4eaf93b6@web.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=OfoNnRTY c=1 sm=1 tr=0 ts=6b32230d cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=P-IC7800AAAA:8 a=jYpqKs97PqQH9UtxbbQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-GUID: 8oweEc_eZkghe2N5dyDlb1xtVKqPUAHe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzNCBTYWx0ZWRfX3NA0gakauHCR
 wf95Y7+2IIvXHfIK6D0vNzsiXUNS6HNGQ7FtL7wMyCUrLQt/dBHdOllTNAZy0/1Lhs0joamN5i6
 mbLgwEgTsBRHXUxHRYbVSZmu4b2gG6w=
X-Proofpoint-ORIG-GUID: 8oweEc_eZkghe2N5dyDlb1xtVKqPUAHe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzNCBTYWx0ZWRfXzyLck7BAyO0P
 A9gy8hU2aYVvtZiZKUQb1FajVj2ukbAgUU5o1lDEvAvz8/OOh9EspWDsHP6L1G9uMFXQMIzJQmp
 rv69CE0qw25EMSv1gEk8gj5/qdqy6AYIY+NOklUiXE9Ph7VS9/IyCO6yr8mrz9HY512zoBDunls
 HYoLpZDVja3A07kYvFyjOAJynw37/dgCGl34laLb+zhegDKRisA0+i20y2vEHfjqam3BR8bndDb
 9xeLnficmhurZuPkR9FNNJvNz24rlBGtPWkwTDBZDvT2T1ACjL/gh5K3tii0FxcxdSH/egNoLwd
 bOaiCjV8ftmotiIGy+CnQ6b/im36PpBHVFWPDTxgf0XstBEI+PjAY1zIg272W6l6OSEoRCIhgsu
 pmmEEgBZw+X3JsRjAV0yvBZKm2lvlEv43VRCUP3vOaYf5Xkg9i0+BZgfIxPLS9qF0EXG8AdxFnr
 oSykqvLoq1DjY334+Kw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 impostorscore=0 spamscore=0 adultscore=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280034

On Mon, 2026-12-28 at 08:32 +0100, Markus Elfring wrote:
> …
> > +++ b/drivers/bluetooth/btusb_qcom.c
> …
> > +static int qhci_devcd_append(struct hci_dev *hdev, struct sk_buff *skb)
> > +{
> > +	struct btqcom_data *qbt_data = hci_get_priv(hdev);
> > +	struct qhci_devcd *qcd = &qbt_data->devcd;
> > +	int ret = 0;
> > +
> > +	mutex_lock(&qcd->lock);
> …
> > +out_unlock:
> > 	+	mutex_unlock(&qcd->lock);
> > +	kfree_skb(skb);
> > +	return ret;
> > +}
> …
>
> Would you become interested to apply a statement like “guard(mutex)(&qcd->lock);”?
> https://elixir.bootlin.com/linux/v7.4/source/include/linux/mutex.h#L253

No, as explained below:

https://elixir.bootlin.com/linux/v7.4/source/include/linux/cleanup.h#L148

"Lastly, given that the benefit of cleanup helpers is removal of "goto",
and that the "goto" statement can jump between scopes, the expectation
is that usage of "goto" and cleanup helpers is never mixed in the same
function. I.e. for a given routine, convert all resources that need a
"goto" cleanup to scope-based cleanup, or convert none of them."
