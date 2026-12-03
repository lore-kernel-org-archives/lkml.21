Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291333;
	b=DcQgdGRqgRzyIOn9BKi5gxV+ZLv7SRfDqUq1jUtesnmqqtCL1nqbZoJENvV3yCjumWel
	 kyymA03KTXkYiM0zK3lQWp4MkKDkhl4vaeBQG7OaB9H5zI9YGCeJ+c7+frTZHi5IkMwiI
	 TprI9nF9eKMQSbNhsRlvze68CU2u3HC6j7wfd68x80LK+7qmzx7fVTG/Bz1akgpDUOYvi
	 oAGY71XILwZkm8+V8KdMWABhk4Iowc23x+pnlvo79gksMZGbt0a2Pr6qHxuH3UBl2iWol
	 T2J9AqAjvdbPGW6q5PP39az9EQBJ5ZUcbqrvhr4DbRMOV0BxA2tvUWbSPZOC9H66FAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291333;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4kQSoTKXQMZgQuU8SycHkx1p3QEj9+rogeaPyAp1lk8=;
	b=oNhtJM6YB1hZNSoElUAeUnT8RE0fdGVJWxdb4bv1WQUtOnwrv4wtVo2a1Ub5+PG6mAC5
	 M8NUw35fWUG/b4XZmr/iOyuoQhY1+L8fA9qhFFcUTO91ONoljJUwgP5j2unSPMWbVAztE
	 W80RK+3pRQGhj8vYmLTwjM5iKJCkIZW4Pm6nvGEDNTpKHoE9fUVi0xJtEGdvJ4/KH96dV
	 WpUKy71D+VLJR/BtJy2KViDACOUjGzavSrnjMjaWJBv9qFLvfQaJ1kn68tu3MJOio3ccL
	 LIwH70U4RiKRT7qT42PC44NUtfuYPFgkzcZyqX18+JQTLQ9rX/HXisMS2oAUXvDxW8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SQaZkcMc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Xjp8F/d1";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18876606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 09:48:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18876606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SQaZkcMc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xjp8F/d1
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36k8lA3897297
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 09:48:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4kQSoTKXQMZgQuU8SycHkx1p3QEj9+rogeaPyAp1lk8=; b=SQaZkcMcnnSP7TSg
	GaXJT2OfkiDzDvLDKLSO75xJDtq3HSoC5DPyewcau71xkpM/lFOMgYtrqLGvnu6p
	11UYijG2f/rLPbXyBONxT+w2IkD4jJ9CM8FnSBuVEO8VQ1qaQzWAZQ16mf2sidJt
	/3YvpZhWfKaG/E+6zkGIIm8n9qe51oZdqzImC3EkHhKaAWi8yBQtKRk+zepgfA9o
	I3EpEMctQM7+6JHkGhspWmTjnZh7yyAM6GmVDxjETCyRSM+4/DifoeBueIC05o0l
	Qc6v2Fcnu4G0lfWmjwrpOzuE02CQr57+MJcMHO3RjENE6QWSL2T2vgHMN0qrw1VG
	4+Jvdg==
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4janr74737-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 09:48:51 +0000 (GMT)
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-6dd1142710fso21413738eaf.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 01:48:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796291331; x=1796896131; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4kQSoTKXQMZgQuU8SycHkx1p3QEj9+rogeaPyAp1lk8=;
        b=Xjp8F/d1FopRylvEcmiPkiqzwoi5eMakezSGf7knbVyaMzu8jXw5+gk/SsYkOXBaLq
         Sj85x94D4CqVjASHjase77JFsc0FBasrApwLlsWnw+5P9jO/sIRNB4znAWp1qs+zsjU2
         rmSDYOIAiuoNTQ4m1rpZNcGmjEIx1GNAI+n9QT/RjVBHHwWQdREilxw5c418kqIN1Z7b
         j1x7MJzN6Cd1wCTDAE4ganzUrlyGYFBs9BOY3r8QMp3JBI532lIFsvgBw+RMwsnrnHW7
         DSGvY7vsD77d2xTcq9CeuwvL1230QszzpY5oZBdFG+BQaFBvqhkt2V1lX9XRHXCqL8eT
         1V0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796291331; x=1796896131;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4kQSoTKXQMZgQuU8SycHkx1p3QEj9+rogeaPyAp1lk8=;
        b=xMbxZyq3M4LKy0ouS/VExnQXGkNc+daACv1raoMQGFPfyfJtsuHu2H1iCaErcs79N1
         gsE6vV7p5fSkNX91bLOeLMFHwZo7h3UqeGqGPvwnklxDElcY1ow1CoBVlEPyb3obSXgF
         JFC/qbNGDzzy19yaCsqHqh0bWjGNfM7egLdvBOmsnPgsVOCbImwT8IyW54Gfy+OSB44g
         5XBeFkt3sfWtPNjqHtgm8SfRmEAwONDorhefSEO/dVlJS97OMZJWhAOlnnpuv2hwsw89
         HdwHzQL9oDC5Ri+sW9X4FwE7Wuzizeg1rkiKmRBiv6ywXJ4yLO6qnsz22lgWVCmE+DWI
         NEag==
X-Forwarded-Encrypted: i=1; AL+hErF3AyaG4SakBCEW9D+hP+wg2X1FVJLzOzCGjLif463r+7rgZ5nkHLXW9A7LL9amFvP5QYzqChXl9hWsjss=@vger.kernel.org
X-Gm-Message-State: APuU4Z9d2Zx1henfhnpRBbJx/fnAKRXpcwE513K3+d/eJ8JYJjH7le6y
	zzbMWHwefEDZKf7m1ZQjr6QZU7tqT5KFDCTgFXhrOAfz7zzHb/MCoTRpTLb5G+6L70PbKPUR285
	ysfZc+qN5bpRYTwaDxzahNgBnDPMkCmupg14vDDQZKrQB5TWR5qshcCwR/mSR3M2D3Fg=
X-Gm-Gg: AZFdTZduO40PY4ygbAlVIDBYSlM8gWSqWVzFGCvVt0vvPjAbwTFrJoFkTNFPjKeO5Ka
	Fk1Mk2mN0dhrdmBDONNqCcs69CEiWnAIaN1br076iYewjvqW72m/aiXVby4ZkQxkUOH6om+8rxu
	KRmgIk+IHpkQOyot+/e5wdqay9FFjCxic08WoSXzsTR71l8yAje5judukH+JwG2u8fvTVYgfoml
	2U6FbByD3hV1Ys7qvqdyxwRXPMYQlkyzAGc1+K4Ak/oyxJj68a1jjd1BRO7JezQJul7CEpLK+OR
	tAHHFT2HzNZjN0q7Kv9/0U79sw7OABx6J+fwkTAjKyY80ir8nYPfUxgcj4+tt+XsTG1xGTx4Msx
	7op7OB557OpcMjlr2mm8nRuOMQxNzXg/kP9coH8m3bk2eRzcqXMqMx9wcb9UMIeTd8dxwxTgLGW
	Ax5Sox7GEGVoyoBFnReA==
X-Received: by 2002:a05:6820:80a:b0:71b:81a5:8bad with SMTP id 006d021491bc7-71b81a590dbmr23836183eaf.87.1796291330991;
        Thu, 03 Dec 2026 01:48:50 -0800 (PST)
X-Received: by 2002:a05:6820:80a:b0:71b:81a5:8bad with SMTP id 006d021491bc7-71b81a590dbmr23836006eaf.87.1796291323092;
        Thu, 03 Dec 2026 01:48:43 -0800 (PST)
Received: from hu-qianyu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8631682200esm30784666a34.2.2026.12.03.01.48.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:48:42 -0800 (PST)
Date: Thu, 3 Dec 2026 01:48:39 -0800
From: Qiang Yu <qiang.yu@oss.qualcomm.com>
To: Paul Cercueil <paul.cercueil@bootlin.com>
Cc: Lukas Wunner <lukas@wunner.de>, Will Deacon <will@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Krzysztof Wilczy??ski <kwilczynski@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Nirmal Patel <nirmal.patel@linux.intel.com>,
        Jonathan Derrick <jonathan.derrick@linux.dev>,
        Frank Li <Frank.Li@nxp.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        linux-pci@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Subject: Re: [PATCH RFC v2] PCI: pciehp: Fix AB-BA deadlocks between
 reset_lock, pci_rescan_remove_lock and pci_slot_mutex
Message-ID: <axE69w6N+lIfM0wZ@hu-qianyu-lv.qualcomm.com>
References: <20261126-fix_deadlock_1126-v2-1-c0ed50bc7b04@oss.qualcomm.com>
 <awyT2eWWL12bLxcH@wunner.de>
 <237a9b5170ecbda43074cfb07b3eb04458dc1b9d.camel@bootlin.com>
 <aw6clF7BdEESiMHc@wunner.de>
 <4c2839a6fb889d0b66d6b6da03a74bce85849ab6.camel@bootlin.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4c2839a6fb889d0b66d6b6da03a74bce85849ab6.camel@bootlin.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzOCBTYWx0ZWRfX6wj4j/sh0G1k
 i/9AlFbKi8Z5u60RM9D2Wp+lu61qClR5sCUMcPzhod6YQMljpc7o7jesphbdG8lf3WAIMYqPrsB
 XJeTn2Hy/ZnpXo2JP/HMdLFZn4RJRn0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzOCBTYWx0ZWRfXzAy00GUo5zRP
 Z2U7YxfkCB0ryVVOnO4S7JtOnNtwqY8+5VE69Wm6YhyTHcwl2U8FEue1Vv8CUSRraeRlEhg3K9H
 kTOqnXfO6c6MfJiwj2HTBaZBoRZ6GC+H9akXFisGy8gKdKvmWY/G2kTzE4e0M6UuQDk11DOgnQe
 XMbI0xYcScOtMjJ/pzSnByCDRuHU2nadGQ/mGCvJ59mNB/cHxL7dtIDI410qnGaau6iF+YuR/dk
 PuQvMCEZrsQheGnIH40lyiPPQfe90ynNM3IRF4ABoU4Vu2PX6JxWbmUIWp+3SEKKCC9PHTsp1Tj
 oyarewd8zmolQTzA/qt5ycz6euwOaPabYuiU96BIrRgrg75AbYpG+Kz/6RT9G531ef/MMbFPBv9
 zXSctuQIXsY0ROPnWH1FZ1dvYtchh5/57XJv2LkqjxYM+3Pa+bQNMhkMpyVN9mKBs8kPZkY2J7H
 rkI5D3friOFWCklEfjw==
X-Proofpoint-ORIG-GUID: U0mLctStl68_4rrFYmXToRek5lQA8qkb
X-Proofpoint-GUID: U0mLctStl68_4rrFYmXToRek5lQA8qkb
X-Authority-Analysis: v=2.4 cv=fYY4WEQF c=1 sm=1 tr=0 ts=6b113b03 cx=c_pps
 a=lkkFf9KBb43tY3aOjL++dA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=4xUZYcEH8nrxTIL8ZX4A:9 a=3ZKOabzyN94A:10
 a=wPNLvfGTeEIA:10 a=k4UEASGLJojhI9HsvVT1:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030038

On Tue, Dec 01, 2026 at 11:50:15AM +0100, Paul Cercueil wrote:
> Le mardi 01 décembre 2026 à 11:08 +0100, Lukas Wunner a écrit :
> > On Tue, Dec 01, 2026 at 10:08:18AM +0100, Paul Cercueil wrote:
> > > Le dimanche 29 novembre 2026 à 22:06 +0100, Lukas Wunner a écrit :
> > > > Why is it necessary to lock rescan/remove for a reset?
> > > > This looks wrong.  I suggest removing pci_lock_rescan_remove()
> > > > from pci_host_reset_root_port().
> > > 
> > > Manivannan said in the v7's cover letter:
> > > https://lore.kernel.org/linux-pci/20260310-pci-port-reset-v7-0-9dd00ccc25ab@oss.qualcomm.com/
> > > 
> > > "Added pci_{lock/unlock}_rescan_remove() to guard pci_bus_error_reset() as
> > > the
> > > device could be removed in-between due to Native hotplug interrupt."
> > > 
> > > On the pciehp side,
> > > 
> > > pciehp_unconfigure_device()
> > >   pci_lock_rescan_remove()
> > >   pci_stop_and_remove_bus_device()
> > >     pci_remove_bus_device()
> > >       pci_destroy_dev()
> > > 
> > > So if you don't get the unscan lock in the reset path, which can happen in
> > > parallel, you risk a use-after-free.
> > 
> > The proper approach to avoid a use after free is to acquire a reference
> > on the pci_dev which is at risk of being removed in parallel.
> > 
> > E.g. in drivers/pci/pcie/aer.c, add_error_device() acquires a reference
> > on the error-reporting device and that reference is released in
> > aer_process_err_devices().
> > 
> > It's unclear to me which device you expect to be removed in parallel:
> > The Root Port?  That can't happen via pciehp.  The Root Port sits at
> > the top of the hierarchy, there's no hotplug-capable port above it
> > which pciehp could bind to.
> > 
> > I guess the Root Port could be removed if the user exercises the "remove"
> > attribute in sysfs.  But again, the right way to protect against that is
> > to acquire a reference on the Root Port.
> 
> Yes, I agree. I was just trying to show why the pci_lock_rescan_remove() was
> used there, I am not arguing that it was the best solution.
> 
> > But maybe I'm missing something and you want to protect a different device
> > than the Root Port against removal?
> > 
> > I've gone through the review feedback to v6 of Mani's series and I don't
> > see anyone reporting a use-after-free, so it's unclear to me why the
> > pci_lock_rescan_remove() was added in v7.
> 
> I'll send a patch to change it to a reference grab.
>

Add a reference alone doesn't cover the traversal: pci_destroy_dev() does
list_del(&dev->bus_list), poisoning the field list_for_each_entry()
follows to advance.  So the iterator can still land on LIST_POISON1 with
every pci_dev pinned.

None of the walks in the reset paths holds pci_bus_sem, eg. __pci_bus_lock
and pci_bus_resettable.

- Qiang Yu
