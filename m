Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498590;
	b=jRd4FyFLUwLu8HHP0ii+i/+DCCxz7Jwzmy6xDsaDcAXTXoGK0SvubysKXHwKDbBqXUSm
	 VNWSPkzrZkKNkSOBYccZgs19MQ4yP1DnoeJ8POcbfxRRExvxuPKo2zfKCb9qwjTEuXwiq
	 lxMLT3aSjDYhpFICaVhuVQ1H1HynbaJj4bUQhv4mwNZXpfWF5jdVE2IybxUdX3xPyy59i
	 JZ8TpR4XA/Oqkmebf4Pz2/AOSOqj/uk3ANrG6TiwIsY5175Y1/YCEUU5cb1D9xnwAUE7v
	 MANIfzf0DHCp+bXWbvCSZA9aPU+k1+VEYYfdVlpxpYRk8bEVuYoPI2c6EYOpTfgEwaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498590;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zqgseH2Gui/kQfRAoIwScpeJxQtBWHcwFIQi2SP8or0=;
	b=U9QAzm70TAfO7Hlssy4vj+toAyr7IjZaKefD/WZDSGATHR4/mWDil05KMy/E4utHwa5h
	 1rVzShMSKeKgr1GWeELUTAPXwtHZffQJcIbfXBSEJqEkL1IvMn+reduZig3vJoIRUabLq
	 8lfDezyW8jrmuqU9URJbu5DYiEaV1zew700CPwrHU0g7Mhn9LANcgB42uB9/0G3ID7xY6
	 /vj20YrdHpg+HLvUCiVed4aLWHAvXoEyKoO6ZH5oHejoo8AntFVcr19jBLXEyJGJ8dd5W
	 jlvzbpOHjVNl61TH2H9OYatelvulZUcstGi4M4is0XM955ncdojNXplaDN1D5z8AmXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EZIBpqs1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YjLaWK4+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 851AD606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:09:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 851AD606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EZIBpqs1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YjLaWK4+
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7cFYw2944127
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:09:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=zqgseH2Gui/kQfRAoIwScpeJ
	xQtBWHcwFIQi2SP8or0=; b=EZIBpqs1hYWWRkRYqjkl48kwx9ySf6gz3gzBe8TZ
	S8has+Dx33FPsNko4IcoSQSSdp7tD/Cfhz10DAdQkSpnxN3m6kAUWeifYtYhn9eW
	RwwQNjn0Ov9+iCseoPz25SkjMEcojBhYV/HK+1brfeCrpQV8LTwRU9NaRhishg6Q
	zNmVj7yXYfxTPfX38kvKdP9BRP5TOCrJCvrzAwfOpyAVumgvjnNLg9zu58ncVwgT
	o7U3vf5xcNY4zwi6g/pgjJAiHJzaAU8U7c6r0XL597y3pyqlVPQsAG1/IAcBhxcd
	yJT93nqsrLdzRdt3+seCwUbDC4t3IzVKeKbuN41xCie2gg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hgha0p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:09:48 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a759abf35so123530385a.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:09:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797498587; x=1798103387; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zqgseH2Gui/kQfRAoIwScpeJxQtBWHcwFIQi2SP8or0=;
        b=YjLaWK4+5MJ0HtGdtJK8yrjQYRuR2Zp7ODDuGOA3rwfuezPLCNj4MAvzbAcnAlwIyl
         bBcLZypoC55N5qEFPa+HgsHibQul28QP+SboNwXAwCs/VhEPP0j9BxFrenfMt2LuWfFH
         MixdjpHMPs/YNtTdEbgQ6bcUjPLgy43jAOMoKHsbhUTq+RHmQpaRvlVn5xkFdmmG7Xlc
         zGVe7WN2APuI+YhJF/jAJswXFe6owsIioiQLkKNOcDbiOwYjucvk+4i7o2nFWdDT+pdj
         tAui2d1olFLa7LheJyYdy3Bwv+qr+qrPNBqcEPCUzlrP5GCzSwB38CC8JDl01d67EUzJ
         XgdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498587; x=1798103387;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zqgseH2Gui/kQfRAoIwScpeJxQtBWHcwFIQi2SP8or0=;
        b=UAlGya70Ck/6NLuRcaZQ5rsh5Ly3TkK8AAMmciMnnTO3egtb9+V7W1Ry5dd1I+yMME
         n4dUhVRhcIkvtsPsxoHcklUggMM39qW+cvB4LO9j7Orrr6IsQfNfu7V5UpHQz9jhNv60
         LH1CrIusT0Qc7qU9UgiXDIs5VH73WJBQXMqxR8P75+dnBz7ugNwsr768vzWo4bHIWwOX
         DhXnhbWNMhgg9GHc2LGNn4YhGCmz4P7BMsrlCPphOJuusLDqhaYgz4vvHB0f4dvOx03Y
         BBaiqujKPFHJDPeyRDvFgYNPpdXdHhQcnSgrgbWmxFufgjJdlLtlzecFrAGufTCOBuA/
         hWKg==
X-Forwarded-Encrypted: i=1; AL+hErEexkgI4FF1O++Yawtnj6jfFiPOdLrpQvKP3INM0JyzeYeRuUcqnd5a1Dx8SqdIyL3o4JzJTac/Lzq5cmw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPWMcR44QNetLvQoXgCbhGi0m4XPHKBKCVWSykiITshBczH5JS
	H8K/dNDbjOQJ7cXZC+uteiX9yEbGnzWILuy8JKBT1wTzGbABYNlsw9vhs7WypEkdm8It87D5GmK
	TSnuwQyOcMxiGtz/9c3/sLbEmxJfGtHegLH/rOQOM5a8PdelEZ1k4si2VQJ6df/7afOM=
X-Gm-Gg: AZFdTZeSwidfbPUt4sAKkLE3X2KdnGtGhNL6CPGdWQiFVp6kjcVMIYCQ1vhcW0Eyrsg
	7/lMzgqF7THnkTsgR5ZqhvOgOYV8yCjXw/KnFUFKAkEbXVeVkQ1p3K+wpgKf+g0ov2OPA3DzspV
	WsAKlUmEwsO27dfXBKsXS9V99NvIU9UbbkWlMbTHK/xf8m7XUPGWMOXsYHy15UMYE+0NbkcJBBq
	TOeX39/MfzDryS9DLUpIUZhNvr9ibemlxXitEPiHvk+zAZdrVtlFfE4UaIN01u8EyW5+eWeDMko
	QTyB9jEAaWSgFZ8OFKd9BnF+xLSUQbnZBEAphUiskZNowToBgnioZ85Ko9IC+tIZbOUmBSlltp3
	ZQJE9YSIzEiMSTmy3aDyEsk3DutegPHvdFiVnWu2D9MSBuGOGu7JZ6O8iMFzuCpbiBtjALuTmAP
	g=
X-Received: by 2002:a05:620a:5396:10b0:94c:9c7b:914 with SMTP id af79cd13be357-94f11d04f0amr134058185a.13.1797498587301;
        Thu, 17 Dec 2026 01:09:47 -0800 (PST)
X-Received: by 2002:a05:620a:5396:10b0:94c:9c7b:914 with SMTP id af79cd13be357-94f11d04f0amr134055285a.13.1797498586660;
        Thu, 17 Dec 2026 01:09:46 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e75a6sm10607324f8f.52.2026.12.17.01.09.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:09:45 -0800 (PST)
Date: Thu, 17 Dec 2026 11:09:44 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: David Heidelberg <david@ixit.cz>
Cc: Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC] spmi: pmic-arb: Clear stale unmapped arbiter IRQs
 before enabling APID
Message-ID: <5hwoox5fq53fikrc337ikkgtqtfxah7ni4uc66clsrrffvj5jo@cwurkplban3m>
References: <20261217-b4-spmi-pmic-arb-clear-stale-v1-1-b8a2b01e0b4b@ixit.cz>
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
In-Reply-To: <20261217-b4-spmi-pmic-arb-clear-stale-v1-1-b8a2b01e0b4b@ixit.cz>
X-Proofpoint-GUID: IP8R7hG9ZwxnaLLOuuAlJuJkceMTNTtJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNiBTYWx0ZWRfX9hEPnpQVByaP
 +IhaIyRv7IEe1GI+rRkcFRJ9UmV6+SmY3xW/NlCYYJlo7pdii8o9oCStZ/n4vuYhuUlkS+WtljV
 T2T9QDv9UW+nEf+XinYPwSKJXMyq+uZwg7s2r9AftvY/ZY8YQ7zteVRDF7wtoU1hV0mX+JSS2Dy
 XeXzTL/cQRqxct6BmVdFSwsSEXruVsrqzOgQC/FbEfc0cfIGYQdnPgPtz2ClWM4SBAeQSloh1W6
 m4v1iUuQeBWTSwOoSG5Bc4mRHE3c+P5rlfuqv00evTG3rKZl1Rv3A3Slnqzb8SFw6rLg5t6n8NH
 8IOervYn2qYfrudV7pcAnvq+vxRbW29u1fTpNlfHM52mtUtgLuxwE1Ap4VjG1ZvQzSMgzoPh1FX
 HLD/j9W/dktC1KFZC56HkD/wdIgpz4UPu0L4B0o4ESJHjlv7vUj0JA5eOuXBcUGs6Bu3/9nnTQp
 LZHDAYr/LExwcyWCI2g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNiBTYWx0ZWRfXzQV+Q8pr2MJ+
 dx2+I56lzwHnVufVwuvvW8uYraHM1uByb7v5rF+Y/S8aECkJnTkGKtWzSS9VRkue6gXFcx4hAze
 dLTiDcnR2WV9eJOF8DEN0ZB3TTBKxvM=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b23a6dc cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=gp09qcMEkPnwiCBtSC4A:9 a=CjuIK1q_8ugA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: IP8R7hG9ZwxnaLLOuuAlJuJkceMTNTtJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170036

On 26-12-17 01:57:47, David Heidelberg wrote:
> The SPMI PMIC arbiter enables interrupt accumulation (ACC_ENABLE) per
> peripheral (APID) rather than per individual IRQ line, while IRQ_STATUS
> holds 8 latched interrupt bits independently of the PMIC peripheral's
> own LATCHED_STS register.
> 
> Because qpnpint_irq_domain_activate() only clears the requested bit in
> the PMIC and never clears the arbiter's IRQ_STATUS, unmasking any IRQ on
> that APID sets ACC_ENABLE and immediately raises the parent chained IRQ
> for those stale unmapped bits, triggering cleanup_irq() and
> handle_bad_irq() (bad_chained_irq).
> 
> Clear the activated IRQ bit and any stale unmapped IRQ_STATUS bits for
> the APID in qpnpint_irq_domain_activate(), and clear any remaining
> unmapped IRQ_STATUS bits before setting ACC_ENABLE on the 0 -> 1
> transition in qpnpint_irq_unmask(). Only bits with no mapping in
> bus->domain are cleared, leaving mapped IRQs untouched and preserving
> the cleanup_irq() behavior introduced by commit b6c176172119 ("spmi:
> pmic-arb: do not ack and clear peripheral interrupts in cleanup_irq").

This contradicts the code: activate() now also clears the arbiter bit of
the IRQ being activated, which is mapped. Please describe that (it drops
an edge latched before request_irq()), and say what the user-visible
impact is (the bad_chained_irq dump at boot). The log below the cut
belongs in the commit message, trimmed.

[...]

> +static void qpnpint_clear_unmapped_irqs(struct spmi_pmic_arb_bus *bus, u16 apid)
> +{

[...]

> +
> +	status = readl_relaxed(ver_ops->irq_status(bus, apid)) & 0xFF;
> +	while (status) {
> +		id = (ffs(status) - 1) & FIELD_MAX(HWIRQ_IRQID_MASK);

The FIELD_MAX() mask is redundant after the & 0xFF. Also, this only touches
arbiter registers, so the qpnpint_ prefix is misleading; pmic_arb_ or
something next to cleanup_irq() would fit better.

[...]

> -	writel_relaxed(SPMI_PIC_ACC_ENABLE_BIT,
> -			ver_ops->acc_enable(bus, apid));
> +	if (!(readl_relaxed(ver_ops->acc_enable(bus, apid)) &
> +	      SPMI_PIC_ACC_ENABLE_BIT)) {
> +		raw_spin_lock_irqsave(&bus->lock, flags);
> +		if (!(readl_relaxed(ver_ops->acc_enable(bus, apid)) &
> +		      SPMI_PIC_ACC_ENABLE_BIT)) {
> +			qpnpint_clear_unmapped_irqs(bus, apid);
> +			writel_relaxed(SPMI_PIC_ACC_ENABLE_BIT,
> +				       ver_ops->acc_enable(bus, apid));
> +		}
> +		raw_spin_unlock_irqrestore(&bus->lock, flags);
> +	}

Is this needed at all? activate() always runs before the first unmask
(request_irq() and the hibernation restore path both do that), and it
already clears the unmapped bits. The driver never clears ACC_ENABLE, so
the 0 -> 1 transition only happens right after activate().

Also, bus->lock serializes the SPMI command channel, not ACC_ENABLE, and
the clear is W1C and idempotent, so the lock and the double check buy
nothing. Please drop this hunk and keep the clearing in activate() only.

[...]

>  	qpnpint_spmi_write(d, QPNPINT_REG_LATCHED_CLR, &buf, 1);
> +	writel_relaxed(buf, pmic_arb->ver_ops->irq_clear(bus, apid));
> +	qpnpint_clear_unmapped_irqs(bus, apid);
>  

Two writes to IRQ_CLEAR back to back. Fold BIT(irq) into the mask the
helper computes and write once.
