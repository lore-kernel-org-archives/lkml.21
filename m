Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334748;
	b=XauxFgd6f3VuxsCTU+h10pp5LXzg3vuu/eouIQmMOdVJ2RgNfBh147gactXdVTycktYg
	 GXmDhVLvv7bT3Z3OesV4BN0cn+ycJfMPtbmUdLjED6Xt581AUjjHrd+ooiGg6m0MZs/mK
	 B7msfWIiL745YgavQk2Jg46dz4nwCli4LKKyvPgZdvxd+Rhs2p5ObKTkC6yusIHbSCs6t
	 6j3E8LkQShO9N6iE7o0VqNFr/u9I0wB+TDPWlXSNWJ9k2/EziYUPed5+ySMkIbjzg77zi
	 tljwNcS1iA/xjwbbE4wFmT2S1ouJ+MyF6uDbm13RNZGicRw7U2GUy2n63PEWtStg68w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334748;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rVYgqPRxZ8F1xDIy7c7fVVEuxwm1sxP12P7M/HtyirI=;
	b=vgex0eEqCjo81VNYqiqiyd5nkeAnr8Nz+L0jT1aUPcnt1TCg6Ga3Hy6NhYjLRCwQG5+0
	 zA9drKKqyI/9QdqRfXywNX4FXMGJyHBNIH7Hq9vPYl4aeok4fzPpo0hAZWj2X8DPpjQ9y
	 sGI2OpDqWzK9uBocMG17EEMb1a3LFC1Gu6uA9/j9E7EooFQpBe8htCQWS5xI6TZX32X8C
	 7kBlJM9Vd8sJ24aXBkPFVkN7uxJnLv2X9FcWhQ9Q1srN+ugwn5Hbu6hrrycPDlv1+gAh+
	 8Ib8xVXPxwXeUXzCE2yW6Dj5MPHg0O44fyQz4LJnbJJikZJWJv7ZVG63/RGfD/8xbtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dCf7mXiK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fyLhoSmF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C320E606A338
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:39:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C320E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dCf7mXiK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fyLhoSmF
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF96Yjn2932265
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:39:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=rVYgqPRxZ8F1xDIy7c7fVVEu
	xwm1sxP12P7M/HtyirI=; b=dCf7mXiKeQTEM4hrJ2hZBCgNu43tz2KpmXHQKuBU
	BF1r/MC8LigVK1p82TCa5GD3tDSaNnTPTBcKsuMpdk5jDoO2B6/WtZ/1gRDxMJ57
	2JV/LUTnLYimaSIHygU9rCQAC8a8/5C1CzJeATA6hUfHkmP+moxMQ8bkSYoIA4aD
	AdN9+EEpgiVd8wKHL3tUqIVOZqY52bFOhe21CmwxNmTl5HZyXTIjnWDgRHWnwG57
	6s9wH0E26J+jZaDrcNAgtpei0qhtdVEjt+xiwYF3zvJIBOgnKgM15WDosac4epl+
	KIQx2ziyEbyt7QrRkkN5EGszuzVCmFZkp5kfhhRBPl0ihw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd5221v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:39:06 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55bb7f70b06so15805821cf.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:39:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797334746; x=1797939546; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rVYgqPRxZ8F1xDIy7c7fVVEuxwm1sxP12P7M/HtyirI=;
        b=fyLhoSmFDkw/fdqguevT2HI+WzxZSHR3r7dr4ZXQ/tYlrSj+6hkDJHStsxyBPVxIzV
         QCQf6bFZoD4z4J/DFqQWuwgLTU/qgOpBrcMP4bPII2Yijxo03AaIDojxlRKyKhmD/g63
         DaAQ8g2l1zXGvGFQLbMuro+GGkL3bRwgsRNh3uopoxc46Zmx4AtU8SrDNqe2aIINQhAU
         HTlIVqRNDHbjLMf2bmfmuufZc9G467gCkP6bnfXmo4Lo/RnzRRxw7wcg6Ogo/O0hprpl
         2y3UdPB5s+/kZtMwpKuWtvdt4srqmvOCJdReWyo3Z+yQcI+dMwQx3lE336JzfjpQ9Xr0
         6jmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797334746; x=1797939546;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rVYgqPRxZ8F1xDIy7c7fVVEuxwm1sxP12P7M/HtyirI=;
        b=MS55hs9cMkdtktgzAsHa8/GvT0p0tDcat2bizC4mN4c2qaW77fzLR1BOvVzerOHNvy
         iW4L9BZzCWUXj+AEXGI617suWAS94RuWwqtK6+EU2YMEL8A3EuuvEi/0y84/D0yK/EEB
         3IangmwZCLkoTC4u2ajl7VRk5DiPBVjmVbe45qjtUA65kJxiPuJN2yY8ZUUvWj4mIjua
         VRdL719YjDIe0GpPYLkrjCdbhoO6VGIF5/ShPvVMyWmxFJnDea5SwL8CsehACK3HQFL0
         sfwEzb03cCAyCS+I8Gi4kdxlPNULub6UsqYgvqi8NxNMki+GwSpiDaPankq7q9giYue0
         tWUQ==
X-Forwarded-Encrypted: i=1; AL+hErFrDIHESdMUUW5qyC2X/+xjTd12RNftUeWnojr4aM8nj0efaP1xCjlJJcAZ54hSLvlglIGMGqL4JCpXdlk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqPdGruBwy2XbY6UAPozyke6vEjBmV8kO8S2EY6yQAwA993Of8
	9YyUHVUxgaCJ1DkguEnHoMFkBVnbys1ZgttkpsBs+WT9+0VySvbJHBxOKYIdFhMFkhu+Vlau3X1
	sCxLljMSVOw7irSZsieifknXH6n3oKUIPtPXSNp4eAnvutbUA/Y3JcrhRJ1aADHRZaho=
X-Gm-Gg: AZFdTZej79Icy23MNlipRJU4odXaTIKvTEIdt1pFcbSVpnYmWL/PgEmLX62JYdK3bYC
	3beKWElkrARRpjE/jeuk9A0zcuKhANA7ytLZ76Q3e2POc4Zo7oQfzYGdREUFCjOPCwshS1H2xA/
	7vINixJjX0E3Hea6M1763CeT0G8h3rnMMW+skSS4hMLR6UAkWXjoNhDjdQvNdan6JwxZ+I0Z0X2
	lp/7DR+oHFpjKdHYRh817jn9TxWW+YXHY2KWztbqmius5Kc0YoB2+x7T3Sey1zHh8iH483TPmwe
	bb7SFYhK3/ccySjq/hbetQWT8mcb9CG4z6TMjiykiTeWMOyGlaJSQWgjS8BOy4FCq36wsW7dwjX
	ExdXVcIN6Q5/7UcEHreCs+ChbHtvUgTaqMyntNjZJfxm52c1gFaTLgLwV7h9W9LiiAp8yA/Y8
X-Received: by 2002:a05:622a:3cf:b0:55e:6256:245f with SMTP id d75a77b69052e-5603002e1bfmr39345381cf.16.1797334745860;
        Tue, 15 Dec 2026 03:39:05 -0800 (PST)
X-Received: by 2002:a05:622a:3cf:b0:55e:6256:245f with SMTP id d75a77b69052e-5603002e1bfmr39345041cf.16.1797334745323;
        Tue, 15 Dec 2026 03:39:05 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897903dasm69420825e9.6.2026.12.15.03.39.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:39:04 -0800 (PST)
Date: Tue, 15 Dec 2026 13:39:02 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Pankaj Patil <pankaj.patil@oss.qualcomm.com>,
        Rajendra Nayak <rajendra.nayak@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v6] arm64: dts: qcom: Add Microsoft Surface Laptop 8th
 Edition
Message-ID: <spbrrgnjqrxom7m65cmmq6de3cr4l2gihtxs6263i7ppwcb6ck@zrcwfatgsawr>
References: <20261215-mahua-surface-laptop-v6-1-5bf094f9e0df@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215-mahua-surface-laptop-v6-1-5bf094f9e0df@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b2126da cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=953T4oCqX_Q_AHbvp-sA:9 a=CjuIK1q_8ugA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfX6tw2GOsjqylu
 QY18S72uepvZLAByNyn979Gme+BY6phCkp2Ubc4rktAvrjzUi6IiMFqr96Dyr9R8snTSwh2QXZz
 iwtCXnjNxkrLNl3KNsqmtksnFugi5I6xxKMhtvKhs79q3myxjKXx2tbf3J6xWsUxkJR+U96nMuw
 +UJjNr5DxdubQ+wWhq9v1UOpvLtCxuJLYroli4fa2wZYfRm4Xv1sYfJ9Pnn5fcZWRRYoNLE6eED
 5zq3CAa6vNh4AaMTwdttx0abfB6D8SXZEFh16zkmXLU583RuRTfQ6XsSuCs8cdIiOi3IFdVsa7s
 Xq/kuJEDfLfG6JWZErDfG7MyJaDQBYEju65jF+DZUWmJHXjPMF7lmX4scJoDesD88YoqLjq2LN0
 Q79Nt5PRcwWuqXwglQpYJ3ngjxhZxjLZs8C3djxY9cNqxlFGtTP/o4Figm8yDcZZLUpgxds8FBR
 lBTAoBi9atpvp8QlcJw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfX4/n741/d4pfE
 5dpvDTM+ILVtEuTpLyohpTbhIoGtoqje1HygtHdnDWfd92Vn3c9zi9bRjF3ndcG2ukkvsq7FUUc
 /wVdjIX4aJsjoC/s0KJVyA8fxayn6ho=
X-Proofpoint-ORIG-GUID: NeT2HrPcSEeI0uZveBfQEXqO0TbQpCRX
X-Proofpoint-GUID: NeT2HrPcSEeI0uZveBfQEXqO0TbQpCRX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150046

On 26-12-15 02:18:36, Gopikrishna Garmidi wrote:
> Add support for the Microsoft Surface Laptop 13.8" 8th Edition, which is
> built on the Mahua SoC. Most of the board follows the Qualcomm reference
> design. The keyboard, fan and platform profile sit behind the Surface
> Aggregator Module on uart22, same as on the Surface Laptop 7.
> 
> What works:
> - internal eDP panel (link capped at HBR, see below)
> - both USB-C ports, data and charging
> - USB multiport controller behind the two PTN3222 eUSB2 redrivers
> - Wi-Fi and Bluetooth (WCN7850)
> - speakers (2x WSA8845) and the two DMICs
> - NVMe
> - keyboard, fan and platform profile via SAM
> - touchpad and touchscreen (HID over I2C)
> - lid switch
> - GPU and GMU
> 
> The eDP link is limited to HBR because HBR2 link training fails on the
> current eDP PHY driver. Once the pending PHY driver fixes land, a
> follow-up patch will lift the limit.
> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>

LGTM, so:

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
