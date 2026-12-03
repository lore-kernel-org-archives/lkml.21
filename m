Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796286627;
	b=FprVOk9xzlEIm8oy+qLMeUUrPAzqDd2qEEuRLrTw3ATyu0pDW72uzPsV4zmAtyPEhICW
	 7he9iRa+wdFAnAYguUDSApsP7ZOpr+nPTowJxokVeLGQdEKVAa/UAJgN/ikv+3QJm+t3T
	 CReooNFjOgwVufBBtb6F/5fxmzpKzy9xQEBX9qY10uaFZKntxgaNNApWD/b6M//V9uNp7
	 Dn0yqfoAL3ADaVTzOj4B5JXjwHt4lABxeJ4SSCwp9E06kfpEdG2hwQW1Y6txKN3d14Qr4
	 rUwZlytgVuNhUkU/D2ozkwHtbmWNjS4BSUN69aMLknyy6mF/izAIwpos77R0QSw65bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286627;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JJXXc8RndugWJRVGlsITr+AYD6MpSJkID1Gbrhu3ZOU=;
	b=r3Sz68bL7cp4UfJaE8S6MBrkciWY3nycSA04q7qO5Bx/3Gdg1EvPURYYUg13BFegm+LZ
	 dYuCgAp9pWa5Y1+mECmIDt+bxKpEso5T7gKjMQ8/bHIWgSSg6fcJywUAJy4tCnmV50waU
	 l9MpGSyDZeVMUgT2kjZsG3gLO4ux0o/SNqC6Sdfk/EJomr2g98GQfRzjUnBCGI70PaaHB
	 hdhQY9cnHp1wZTfa2nqaFbOWXZBJU+2G9wxl5vxPxLFOhT5vJNMRwFkTtocq3BJfffnV2
	 3cUfoFMZ3wUxoi39A9MP7XxxLVpE8JF14cRz9NeqPakeFjsD1p6FFsEiT1biynlRwug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kDxzNLsW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H8MN0nij;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DC60606A332
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 08:30:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DC60606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kDxzNLsW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H8MN0nij
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B38QeWl3350957
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 08:30:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=JJXXc8RndugWJRVGlsITr+AY
	D6MpSJkID1Gbrhu3ZOU=; b=kDxzNLsWkD41P7DAMwICGREnAymq9c7UcIyPVSvv
	bRvCnPVQT3/5Z2npA5tkLkYkS4OfBMl/NC184f96d8lP7KY7C8dAJfYShFszSa43
	PV0/jhEWObBo28kUxe8JCGWPZQROXplCVx+UMwKCAn6xmPPNpJman9qX1zicgOb6
	1AxQtBPaYloiMsk3mpd3qWRhCiiGmFc4vsYJ/ldc+ZVYDvLSV8dQ0yLnlubxm/Ll
	6PyqIdZ1bkQXhptSdcwW+fGJdSoKZXI6y3YSfwepkM8wXl0GChhVuMEnga3E8j+V
	5ghum5OGnO4DdwN0EKHfCR4ztO6HzprOiWD0hqsAsdrD7A==
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb4c985mr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:30:24 +0000 (GMT)
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4b37620eb73so18099438b6e.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 00:30:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796286624; x=1796891424; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JJXXc8RndugWJRVGlsITr+AYD6MpSJkID1Gbrhu3ZOU=;
        b=H8MN0nijDaV7UzFuVNenqzk6l9Z5t7fiHuRK4dSB9NxD9aFj8zh75ll+G/Ovy3Y2XJ
         sU3ob8XEyXS7oPqxO/z8SKWhPB08CPASfA5vOkosiGFZHywsH+Mi6S9Ld1s8YLPaYKPb
         jQnOFYmffZWS0ERQg2Rlu5erEuISSy1ZENslu7BWimSWxgQddYB76LwKU6Bp2HhxlO7C
         CglSeQ9BnF2KWYz84dEl/bSrD6OL7rIK+PL4Prc5afC2BQeuL0/A+BWgKEjyNi9ab4Qs
         k0+fC+9Z1qc38T4nDMlGNkM9sq5pEKZ/PhuTSm8Ern3DEkxWI8QvlU8SxaXQQCcVXqhX
         oeyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796286624; x=1796891424;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JJXXc8RndugWJRVGlsITr+AYD6MpSJkID1Gbrhu3ZOU=;
        b=BKKRG99bY0GTPePXzYyOPsKDMpGtZwUCZ7bOE6KCAH8QMLOBbQtUu8K1wA1nnva2sM
         1kabqymYWqSL/hGJlMGLqzWuxQdHSKM/Q9vBhulcrHwH3eD/7BmcYQlM7U8b3caabFEy
         a7AYDDoQKNwEHxirFC0C0S5LybGrWMo+5VEXLktqgS9AM4h6HI+Q8Tqvzu6zkAmKo5kv
         FqkZdB1iayFIgU+aY1Ms+nKdEJv5lAYkI/ShyCYLokn8ehVlIDzjrIYUFsFDhINdz49o
         rVVt0ugg2lxnL1lM6/AvXoZakHbYlp+6lugtz0BkEukvxWQ6VhrCv/ETWiBVuKJdjB1l
         aq1Q==
X-Forwarded-Encrypted: i=1; AL+hErHeJGY+qdU0w2RHlboqWq9LsTs1uLMkVPMCeTT6AIcLwFiAfsoHZLowf9xdcbqul5Ee6d9FHG54Jm7kQgw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/65olurzbvZd4Qd+BOS7os/dMxyx/jRdyX1KMCMr38cpqyTZMR
	CXgYW0kPLJ394878+RGd70ggXOq+0mOOKZeEwwOurMIS9KdreOJxbRzSPMjfdTwhiAYCcpTS0UU
	sDcmMaj/pjqyuwYMvKrxBDE5MH1anAEHZTh5QPDXjOkqbPT4+Al8IDrlyJiIXr2QyKBQ=
X-Gm-Gg: AZFdTZe1B83515F3s5e3hlCWtaaOzT0B1/bG1RJOZr5LclkWpx8tjThGwITD74qBIdp
	nquSiPqHRtx0wvyPAJTzpeoI8EhyM99lOAt+jV3QVeHvCrXE9AMbCYCiUmQYcf6OEtk1GW8o74d
	EpQiU4226pqza49oOj1DIT48IqvUqmq6zwT+N+ERy5yCtw0sfIgKZ3z5BO6xxJV3fkfem9MdOPr
	snkt1JYIPbI0T5KUN86MwTIQXfKWaIIQkBFzXNsrt9Rmh/3K/UoB5dV71nPR8yKUeRprKvsxhyp
	foiBF2DZGozboMue0QEgW1ob1gdc9LmjkmxcjsRw8aS+YcBgpdWmLCn5oNkTkWcad7BC6EV2ndG
	DT4bD1Bsb7IjSVt/Zb0uoOHr7t6DN0S2oYFtVVhlgZRTerX9lhK4WODjvF8AZEZGZ5Rq0njNq4r
	QOrWPga8OcfKaDnwtD9Mw=
X-Received: by 2002:a05:6808:13d5:b0:572:dc48:b773 with SMTP id 5614622812f47-57a06b1d9bamr47247282b6e.1.1796286623559;
        Thu, 03 Dec 2026 00:30:23 -0800 (PST)
X-Received: by 2002:a05:6808:13d5:b0:572:dc48:b773 with SMTP id 5614622812f47-57a06b1d9bamr47247256b6e.1.1796286623098;
        Thu, 03 Dec 2026 00:30:23 -0800 (PST)
Received: from hu-qianyu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5ebdc0bbsm36179858fac.6.2026.12.03.00.30.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:30:22 -0800 (PST)
Date: Thu, 3 Dec 2026 00:30:19 -0800
From: Qiang Yu <qiang.yu@oss.qualcomm.com>
To: Lukas Wunner <lukas@wunner.de>
Cc: Will Deacon <will@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Krzysztof Wilczy??ski <kwilczynski@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Nirmal Patel <nirmal.patel@linux.intel.com>,
        Jonathan Derrick <jonathan.derrick@linux.dev>,
        Frank Li <Frank.Li@nxp.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        linux-pci@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC v2] PCI: pciehp: Fix AB-BA deadlocks between
 reset_lock, pci_rescan_remove_lock and pci_slot_mutex
Message-ID: <axEomzqXTJyUjwQ0@hu-qianyu-lv.qualcomm.com>
References: <20261126-fix_deadlock_1126-v2-1-c0ed50bc7b04@oss.qualcomm.com>
 <awyT2eWWL12bLxcH@wunner.de>
 <aw6he+/Vplrh036p@hu-qianyu-lv.qualcomm.com>
 <aw6ugQV7LFWBq3cw@wunner.de>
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
In-Reply-To: <aw6ugQV7LFWBq3cw@wunner.de>
X-Authority-Analysis: v=2.4 cv=HOVWhYtv c=1 sm=1 tr=0 ts=6b1128a0 cx=c_pps
 a=WJcna6AvsNCxL/DJwPP1KA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=CfMk25AW4iCBKnjFhjIA:9 a=CjuIK1q_8ugA:10 a=_Y9Zt4tPzoBS9L09Snn2:22
X-Proofpoint-ORIG-GUID: wjZiX695M2aqFn8A6JMtOETgwiDF6jZH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzMyBTYWx0ZWRfX50fygHUvB/6+
 vKBIJuTnrdki+Ci1KQPK2TE8ykey15Fc2siiSLZg8i3jySNEyXg7nVqa4m+jMTWedpx66IkbKa9
 5bjKXXKoMVJu00ZJ0kK6CT5d+KEKjXsS8Ru/7ArB4MqLVTj9Yi+9sxH/c86QSBPIYUNpgRFPfyD
 CXev+fLBX9h4Qangoz1ZKAgcwfPSnR4DMUzfI19ahYZrlJw9uiUvZdtPTx5FSnTnwcKd++ya1ei
 roWwoIC+SSV8U2ot/p0KkwEEZTsANCs4TXlv0yXs6aimTNIn2uz6meC1vScm06i6OmPki5C40Cu
 ohvhUQ8ljEEUMAaw8lz3/uZ9brSpZcDG5Q6VMNofXbldDmMNIMYtyKqmunZH6Xs4MjAuy38DdC3
 dDa9i8ILmTjd5aAHP/WzgIfd12aFFfKG979SjSMAf3mDxantrI1m/J4ULzkMepfA67+kEhZ62Dg
 M/aaIO6E1RG2sBRmCcg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzMyBTYWx0ZWRfX0IZTQ+ZbzPpd
 kRSOqBOEHVcj83WOfoL/7RHVvW4TLCqwUbmcN5wEAuwLk2/v+/+SvtTiv2vY1dDd97bwUMoH8A2
 FiZp3GQu92iieCdZtFF0X+tpEME5gtk=
X-Proofpoint-GUID: wjZiX695M2aqFn8A6JMtOETgwiDF6jZH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 adultscore=0 bulkscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030033

On Tue, Dec 01, 2026 at 12:24:49PM +0100, Lukas Wunner wrote:
> On Tue, Dec 01, 2026 at 02:29:15AM -0800, Qiang Yu wrote:
> > On Sun, Nov 29, 2026 at 10:06:33PM +0100, Lukas Wunner wrote:
> > > On Thu, Nov 26, 2026 at 12:26:45AM -0800, Qiang Yu wrote:
> > > > A Root Port reset from link-down recovery takes them the other way
> > > > round, pci_rescan_remove_lock -> reset_lock (the boot path, via
> > > > pci_host_probe(), takes the same reverse order):
> > > > 
> > > >   qcom_pcie_global_irq_thread()
> > > >     pci_host_handle_link_down()
> > > >       pci_host_reset_root_port()
> > > >         pci_lock_rescan_remove()               # pci_rescan_remove_lock
> > > >         pci_bus_error_reset()
> > > >           pci_reset_bridge()
> > > >             pci_slot_reset()
> > > >               pci_reset_hotplug_slot()
> > > >                 pciehp_reset_slot()            # down_write(reset_lock)
> > > 
> > > Why is it necessary to lock rescan/remove for a reset?
> > > This looks wrong.  I suggest removing pci_lock_rescan_remove()
> > > from pci_host_reset_root_port().
> > 
> > It's needed because on qcom the reset goes through host->reset_root_port()
> > -> qcom_pcie_reset_root_port() which powers down the PHY, disables clocks
> > and regulators before re-training. So a concurrent bus scan would access
> > config space and lead to NOC error in that window.
> 
> Doesn't that apply to *any* access to the devices during reset?
> Why prevent a bus scan specifically?
>
It does apply to any access, and I'm not claiming a bus scan is special.
The point is that the other accesses are already accounted for and a bus
scan isn't.

For AER and link-down recovery, drivers are asked to quiesce MMIO via the
error_detected callback before the reset. After a hotplug removal, pciehp
marks the devices disconnected and config space access is short-circuited
in pci_{read,write}_config_*().

We obviously can't defend against arbitrary accesses -- userspace poking
config space or an MMIO mapping directly, say.  But every legitimate
in-kernel access during a reset should be covered one way or another, and
a bus scan currently isn't.  If there are others, I'd say they want fixing
too.

> If this is Qualcomm-specific, why is it in a generic helper?
>
The race isn't qcom-specific, the severity is.  qcom's .reset_root_port()
is just an alternative way of resetting the link and is reached from the
generic pcibios_reset_secondary_bus(). A plain SBR racing a bus scan
leaves the device mis-enumerated; the same race on qcom takes the
controller's clocks and regulators away mid-scan.

> If the Root Port is hotplug-capable, pciehp is prevented from
> de-enumeration and re-enumeration by the mechanism introduced by
> 2af781a9edc4, so why acquire an extra lock to prevent the same thing?
>

I don't think it prevents the same thing.  2af781a9edc4 filters the
spurious hotplug events that an SBR causes, it doesn't stop an SBR from
happening in the middle of pci_scan_slot() or pci_bus_add_devices().

What stops the SBR there is pciehp_reset_slot() blocking on
down_write(reset_lock) -- which is what 5b3f7b7d062b introduced reset_lock
for.

> I assume the NOC error causes an NMI?  Shouldn't the NMI handler catch
> that and handle it gracefully?
>
This NOC error always ends in a crash.

- Qiang Yu
