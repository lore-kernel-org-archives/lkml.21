Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796696978;
	b=j9uKDICyVy8NkaoY82Q1jA8h9ce2XD01i/7xw8vbTeWx8Jrkjbmff9MUDB083RtRua54
	 U4VRZvdQxTrMy+wHLjvXIfkXl43WffPwgoJjsjeidgtUmLnUP1BntHoUZQpZT73S/URGZ
	 GltJlCpaYUqplsqdeVWn8qSPDoWU9jyMf9lTxdt8rysIa5XoPjmpaoZ1WNPcOamVDmmRA
	 n+onILdpZlOnb45FRLPtNcHrPQmPayTWAgIsggYRKhYtBnzfAyWT9fH3kgsqv6ge1ObfF
	 xRP7B9cesol6yduTXee5N0Pdo64xW0w4GhChE/gnNYJZc8WhETDXmqO6kWa39HmJHQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696978;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KFYhyHDKZeoNtuW7agu4iAW30WxtUk7xJuPp5KJwtH8=;
	b=2RQRhnH5Jeeup8gj7DENzeFH+3FTe3palggc7iSOTra6H3NRpA/QOOWl9xhOXLQPxzCo
	 LJAs1kFkMxN5xR/7yYwBYTOoM8jntb6giZcHhN5xme9XnEVAaXIgd9g27OCKLFKNf4NyR
	 U/M0Gt9wcmAY9uWc+FIJ+D0KGQ8OwYqY60H8OnlYDHuXRhus5Yj7nwZctOWc3zhB0SirJ
	 WzpdqDJ4STDnc6iSdYHOCEuG+WEXZHXQa7XMqEJ/U+Y5rOf2ffq/elxMCWIX6aTB+/LxQ
	 jkhp3RbRFWgwDqdOCcSrMHrNbdzRG89B0HnyX+QuJQlARearijZTL9IpuDSq6xoPPfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ff7keALU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ko1J8Y6C;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FDD8606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 02:29:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FDD8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ff7keALU;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ko1J8Y6C
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDSxs344760
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 02:29:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KFYhyHDKZeoNtuW7agu4iAW30WxtUk7xJuPp5KJwtH8=; b=Ff7keALUsb8auUnp
	GD5Iqj3u5svp2A8Si4LtzXvax4UDw5tFoXdavT3rrjmU5VWzEpo47fo+Ra9xULI/
	s0fMUdS5530NZIfK3vzIfOzNPoAMOFFRYxzgOO7Wzfxrg0uJNd0XFjdVDnQeDyMj
	95fZvYBkJmQpsLw8pDBza9SvdO1YFXD6h4z1+y12Z2XnNdWl9nJTVfiCRLyZ1BvF
	6qS6ekRka7x/dFH5ial/z+zFQEHyG6V8/LMWC2CpwnzaEHT8o4duMXeS2O4OGt9l
	hVmAuK+zdQRDmw/UMlcQvSMwzM4ikNCIL7uu2AEHhx9O5g30saKsDjzRADwPPBoK
	+Oh3gA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduf43hhd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 02:29:36 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3875029077eso11802893eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 18:29:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796696976; x=1797301776; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KFYhyHDKZeoNtuW7agu4iAW30WxtUk7xJuPp5KJwtH8=;
        b=Ko1J8Y6CWjYxXAa+Ay7PaVpF18W1FWTSexJHZzBMAaq9mV5Obq3H96Yd16jpVOcMBU
         rry2lSpfDIebcnHj5+8L8SY871ohFwh4dEhryV2M+LeEHJjxJDUo3Ggsupqpi3zvxc2X
         ox1mnDZ87gTieqo6gdMwK3Lspn0ZeqYOnED/mGHdFR8ElRTKmRWbXZWgbNEUp8O0ps+y
         zmwA3woOLbmeBO/MzVdflMV5hiSV0ZPYZKbonpHJ8V3JGow3GNePOu3oAllWEdDCTa7M
         9MB2hdd/Xr6YA+54zH8c+u22bJ8pPMausYrFwSAFi7d6DrlOFjJt/9ASOGARTRjVq2Gw
         is1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796696976; x=1797301776;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KFYhyHDKZeoNtuW7agu4iAW30WxtUk7xJuPp5KJwtH8=;
        b=TiWXr1qSp99CcbK2oWoWY+AANvyIHxHEfuXUAZbPGnOoK98lmHnoaJkeVw4ZyjT7Qi
         MCNxA4E9K0CEoP7lxdIikzdlOvrTXT4TXTkltkOS9c5bANGz6Pc40Co0KPUM42EmBOBf
         CjG+FY47gWGb5ntR7sTRR3ljU5mLzY3VsCJD2YcDG8ffUGcN1ORCosC0g4I7bYNrvPBU
         rHLNOyU50hgwL0I1WUwwweaXCieDRnhox2VIRU1nUpCxM1hLzFoTriGQJ3UdH2/1Tj4P
         beKqbK7D0V3aubi9hpjAFENssjiyeFHIvtwgn8mhesVW1hP6QpTIAwGIZ/h+9G368Jhv
         xwnA==
X-Forwarded-Encrypted: i=1; AL+hErEvVcx5w2okAv9fcPrG3RoNmaosuMktgPVeQByfrEDueXGb59JWFY75n7BTSuenLsBmZBxI2vIB0iigEVo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDLVhpvILqrBoeJmnQLe2L/Q021MWVzKbZewqy7xnScxpwL8r1
	OgSQBBziHL5lPmJgHc0k3so6MHFgO298l4lC/YvWXbgiWS7Tm0ToCnGuaDOw4jPJncbSj+btQoQ
	NepYEDtbKIn7jNd47bm+7Xvu6s/zZmCysov1+3h8TI3VkKrqLtjGyOY/RwO8QdfmFFaYO7ofDm5
	sYdQ==
X-Gm-Gg: AZFdTZcpXTTOywzcQpLSua3QGTzuOvh1XO6uwvK2sQgdv0g5KMmtz9CsPf5dqViYaAC
	zO5Zwg+VYOhwNdTE6Zet/sMI4xpAM1upQJZwyO9xBlpVNq/0X4ELIXDafFE5RAG0oOYYgSBImjX
	wsLNJMrFjNECSd37NmbMCjdBIRVN1VSQazvx/9m6ZE5dOOPuhN2+90iLLUZT3sHeINlwv5H5Uqm
	x93As3wWy2odYyG+4ckAweEaoG5qRw1QecgKrUTZf5MDJi5X06JIW4aH9LA9dMaqtft+rhnuLlS
	JhZuTNnNn23ZCZVwtu6zbEUyCkkiq95A2/iuDkKrRu80lq/uTASXX0RFLAr0n50ju3taQLbGA7F
	+q5KciFxRuULO50OitVh1vhIVGddD0FR7gpJesxUc1WTdb1Ta5Fda0f6L3mHsd9afg7uEdXuZ6C
	LYU+TxOJDA1SlxpOZUj4V1
X-Received: by 2002:a05:693c:3697:b0:387:3032:8cfe with SMTP id 5a478bee46e88-38752153c3fmr12500610eec.25.1796696975804;
        Mon, 07 Dec 2026 18:29:35 -0800 (PST)
X-Received: by 2002:a05:693c:3697:b0:387:3032:8cfe with SMTP id 5a478bee46e88-38752153c3fmr12500572eec.25.1796696975140;
        Mon, 07 Dec 2026 18:29:35 -0800 (PST)
Received: from hu-ashoraj-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389ad8c132fsm2639352eec.10.2026.12.07.18.29.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:29:34 -0800 (PST)
Date: Mon, 7 Dec 2026 18:29:32 -0800
From: Ashok Raj <ashok.raj@oss.qualcomm.com>
To: Thomas Gleixner <tglx@kernel.org>
Cc: Linux ARM Kernel <linux-arm-kernel@lists.infradead.org>,
        Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
        Vladimir Murzin <vladimir.murzin@arm.com>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Jinjie Ruan <ruanjinjie@huawei.com>, Liaochang <liaochang1@huawei.com>,
        Marc Zyngier <maz@kernel.org>, Radu Rendec <radu@rendec.net>,
        Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
        Sathvika Vasireddy <sathvika.vasireddy@oss.qualcomm.com>,
        Ashok Raj <ashok.raj@oss.qualcomm.com>
Subject: Re: [RFC PATCH v1 1/2] genirq: Add migratable NMI registration mode
Message-ID: <axdrjLX8uj6vdWGg@hu-ashoraj-lv.qualcomm.com>
References: <20261114234946.818072-1-ashok.raj@oss.qualcomm.com>
 <20261114234946.818072-2-ashok.raj@oss.qualcomm.com>
 <87fqw8kaq2.ffs@fw13>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <87fqw8kaq2.ffs@fw13>
X-Proofpoint-ORIG-GUID: IjuzCruKrwr62Kw6zS20Z0l9Y4gDIiPc
X-Proofpoint-GUID: IjuzCruKrwr62Kw6zS20Z0l9Y4gDIiPc
X-Authority-Analysis: v=2.4 cv=dJszC+Zb c=1 sm=1 tr=0 ts=6b176b90 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=2PU97CTalwVhAxH6Af8A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAwOSBTYWx0ZWRfX2P9EfTQyC7Tb
 FYAVA+L0y+IXE34zK2W1Zyk4cpA5wRHg3qBFBpa9BYu5Yxeske8lYBNZSZopePLLzqYP0n38GiJ
 La06J3B/+tY8aIYboFSYtZ1/VBepnXM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAwOSBTYWx0ZWRfX5pD8yZOWL68s
 PyQfhNEDDzO7Qnb9DKU/u92QOU5AKST94secuvlYoxVpPYir9nSdheCn7kT0DEnlh+TYJscFx0+
 kF043z+rld3UEXvEN8kLn7Pg3LKdqePN7QQx9CJ0gsqLStvlBwOGvgyF6KQM6G41NAY+bwuYR/x
 Vz5wY9pPfGBeEAZJHaOpHsFL87BgYcsgPGEmR3Be6dHUI//qCGPEU0OjY87an34HqRa074opPUP
 EWNkjK3jaCNDQgKV6dq6ROSv+VyweTU2aqDlqGtRzNHjF8Rv76/QIpwMolzcuRtWH8wtct9GUhw
 W1qymSjnR1MgpgnR+QbtUiXk2pNOkOoxMrzHp3eC7Rw1ZTLnyIiqrwbkQulT+o9VH+CM/H+BZ8b
 wDEyXzV9oJm5swdP4rwYANdlmlWCVf3GbwTC04IXWUrBdMiuYmzit8dv6+tZqG2uqAZERcHCW8R
 TJnPfAzFAjTXcMh3j2g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0 spamscore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080009

On Mon, Dec 07, 2026 at 11:05:41PM +0100, Thomas Gleixner wrote:
> On Sat, Nov 14 2026 at 15:49, Ashok Raj wrote:
> > diff --git a/include/linux/interrupt.h b/include/linux/interrupt.h
> > index ee2dd5349697..58c917ce7655 100644
> > --- a/include/linux/interrupt.h
> > +++ b/include/linux/interrupt.h
> > @@ -46,6 +46,7 @@
> >   * IRQF_TIMER - Flag to mark this interrupt as timer interrupt
> >   * IRQF_PERCPU - Interrupt is per cpu
> >   * IRQF_NOBALANCING - Flag to exclude this interrupt from irq balancing
> > + * IRQF_NMI_MIGRATABLE - NMI source can be migrated during CPU hotplug
> 
> What has this to do with CPU hotplug. If affinity can be set for an NMI,
> then obviously hotplug can migrate it. So restricting this to hotplug
> migration makes no sense at all. All of this is a big misnomer.

My explanation was as clear as mud. Apologies.

Current implementation of request_nmi() worked only for per-cpu NMI's.

There are platform sources that can also generate NMI, and this was an
attempt to make that path available. Nothing connected to hotplug, I
mentioned since that's how I noticed the issue. I also see your guidance
below, I'll try to think through this again with those inputs. 

> 
> >   * IRQF_IRQPOLL - Interrupt is used for polling (only the interrupt that is
> >   *                registered first in a shared interrupt is considered for
> >   *                performance reasons)
> > @@ -86,6 +87,7 @@
> >  #define IRQF_NO_AUTOEN		0x00080000
> >  #define IRQF_NO_DEBUG		0x00100000
> >  #define IRQF_COND_ONESHOT	0x00200000
> > +#define IRQF_NMI_MIGRATABLE	0x00400000
> >  
> >  #define IRQF_TIMER		(__IRQF_TIMER | IRQF_NO_SUSPEND | IRQF_NO_THREAD)
> >  
> > diff --git a/kernel/irq/irq_test.c b/kernel/irq/irq_test.c
> 
> Please don't mix functional code changes and tests. They need to be seperate.

Yes, certainly. I got that same feedback from Mark. 

> 
> > +#ifdef CONFIG_SMP
> > +static bool irq_is_migratable_nmi(struct irq_desc *desc)
> > +{
> > +	return irq_is_nmi(desc) && desc->action &&
> > +	       (desc->action->flags & IRQF_NMI_MIGRATABLE) &&
> > +	       desc->irq_data.chip->irq_set_affinity;
> > +}
> > +#endif
> 
> Just distinguishing this via the existance of the set_affinity() callback is
> as wrong as it gets. The underlying chip has to indicate that it can
> support affinity changes of NMIs. The chip can have the SUPPORTS_NMI
> flag set and provide a set_affinity() callback but relies on the core code
> to prevent invoking it. You cannot assume that this just works because
> it did not explode in your face right away.

More landmines than I knew, I'll check the paths again as you suggest.

> 
> > @@ -2299,7 +2312,9 @@ int request_nmi(unsigned int irq, irq_handler_t handler,
> >  	if (irqflags & (IRQF_SHARED | IRQF_COND_SUSPEND | IRQF_IRQPOLL))
> >  		return -EINVAL;
> >  
> > -	if (!(irqflags & IRQF_PERCPU))
> > +	/* Exactly one NMI topology must be specified. */
> > +	if (!!(irqflags & IRQF_PERCPU) ==
> > +	    !!(irqflags & IRQF_NMI_MIGRATABLE))
> >  		return -EINVAL;
> >  	if (!handler)
> > @@ -2311,7 +2326,11 @@ int request_nmi(unsigned int irq, irq_handler_t handler,
> >  	    !(irqflags & IRQF_NO_AUTOEN)) ||
> >  	    !irq_settings_can_request(desc) ||
> >  	    WARN_ON(irq_settings_is_per_cpu_devid(desc)) ||
> > -	    !irq_supports_nmi(desc))
> > +	    !irq_supports_nmi(desc) ||
> > +	    ((irqflags & IRQF_NMI_MIGRATABLE) &&
> > +	     (irqd_is_per_cpu(&desc->irq_data) ||
> > +	      irq_settings_is_per_cpu(desc) ||
> > +	      !desc->irq_data.chip->irq_set_affinity)))
> >  		return -EINVAL;
> 
> Bah. This really needs to be seperated so that it's entirely clear what
> this is about.
> 
> request_nmi() want's to be renamed to request_percpu_nmi() and then
> request_nmi() can be used for these magic mushroom NMIs.

It's been a while since i heard colorful terms ... mushroom NMI's :-) 

Agreed!

> 
> That also requires to have a dedicated flow handler function. Just
> because the GIC happens to work for you does not mean it's actually
> bullet proof given the amount of broken GIC implementations out
> there. Aside of that this just opens a door for other architectures to
> provide "NMI" support that way.
> 
> The flow handler must provide some basic re-entrancy protection which
> prevents that the thing is executed on two CPUs in parallel. If that's
> detected it needs to warn and ignore the NMI. That might result in the
> originating device becoming stale due to a non-handled NMI, but that's
> better than dying from silent data corruption in a non-debuggable way.

The re-entrancy protection is to ensure that while the NMI handler is
already executing on one CPU, and after migration that it could launch
itself on another CPU in in parallel?

Yes, Need to consider other architectures and how they guarantee this. I
was sort of relying on what I read from the GIC arch manuals. I'm not
sure if there is a situation of non-handled NMI as you call out here.

(but this doesn't apply across different architectures, bit naive on my
part)

I'm probably not accurate, Maybe Marc could help demystify this for me.

I always say I'm like a blind man feeling an elephant :-). 
Thanks for being patient and helping me understand the issue better.

This is my understanding so far.

- The SPI’s Active state is maintained by the Distributor, not independently
  for each target CPU.
- CPU A also has CPU-interface active-priority state.
- Writing GICD_IROUTER changes routing; it does not create another instance
  of the SPI or clear its Active state.

So the sequence is:

CPU A acknowledges SPI X       → X becomes Active
Routing changes from A to B    → X remains Active
X becomes/remains pending      → X is Active and pending
                                 No signalling to CPU B
CPU A deactivates X            → X becomes Pending
                                 Now eligible for delivery to CPU B

But a deferred handler from A and B can overlap, that might be an issue.

-- 
/ashok.raj
ashok.raj@oss.qualcomm.com
Qualcomm Inc
