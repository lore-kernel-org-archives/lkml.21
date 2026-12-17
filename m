Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497597;
	b=QpsUXRu+1082Kl+IqAMyohZYZnvXRjMFjNdYQlYKgeaH+m/3G37a/bICwquizrntWpFe
	 0+aZCCIM837jVRv53xp/hFLutAgddY/VGzNCvDKonjbewjxZAxJl0gIq+P8h1x6bsph6w
	 C7abulP79A8FtHDihb5IviLrZw5kTxO2C0EXSCl7RdevF6EN3fqGSUwtLfS4H5x+EJggN
	 vObxkRw7+i6JVHiBeOH0OqU+fZVZVjbdlJnF16UsPPdaCNtPYK9bmsQ0h3mw+PlEfFl+u
	 SqrymR50AI5geJkGdfCYHelbgWmYftcw5CqK/1aWC5NVxsgPJf3AjS9MzKhNJpjBOUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497597;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7eINSamGdKsaJeuO9dYGl5PItiU7ShovDhPsNKANnPU=;
	b=XLHi3mka6wTqgAcG8HsQs3UdcxocIzKee+x9T/qX40QDTia8J4c7/+rKZKPy3JseB6/i
	 ZUciCHb47FXfaHaGIzN0gBQNNKOXpkpNcF7z0gzVIxDUs3kNJDQbUa0+fMWhlsecvmRlw
	 8DQaqj70vOAZW3UEeg7GyaxORZ8BI2eETvFuCqD7fKPE15S7I9Ey7N1fOhto8PdkKS43u
	 DWC2fdhCycl1Ia0tfYQk78wj5W0OOt2Q1LN5aizLoTFGO7LkV45KddYbF6YkcxE0Y8TaB
	 buaGFW0JVSSSO/ZAO8ymesQb1ub77XiDa1l8CLVcvMwJu6ys9mU5gAmoCxcJpsEDhjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZqIYVxE2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kYxUOIVj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5E1D606A680
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:53:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5E1D606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZqIYVxE2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kYxUOIVj
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7cTRH508765
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:53:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7eINSamGdKsaJeuO9dYGl5PItiU7ShovDhPsNKANnPU=; b=ZqIYVxE2qYKPrxkD
	QPaVczREuzn/39bSAu+FNg9v/bz/pLmVjHhdk2lhyij7bF/ry2CENTpaduzZ7PJ0
	MwHNjU8+wiP7JsIlbW2smQx4nQxvZy5OGUWujTgWUpgbOpbkU2UG2nUQ8QFUwAto
	ZSo1pEHdtED+CXLQbFNyCVcOWxFyr6XbO9xOVCY5CSojLTksH0drcWwxueBeL07G
	d5AKpfbmS8+u3M7AGcytBY6mTq+fMvzoC5MQRtw3vvuq5iOPqnHxiU6zpnF1nkc8
	+53gUlpp55/5WXgTsSBdH2SPxyPfNHK4wtNnBzzXt7rPH336kESAPkf1FtD1f+aY
	5CS9iA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn2svj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:53:12 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b9586deea1so877846a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:53:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797497592; x=1798102392; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7eINSamGdKsaJeuO9dYGl5PItiU7ShovDhPsNKANnPU=;
        b=kYxUOIVjZ3oqOLYn+MnHlI3rbqAvOd+fpPnSxN8qpnTLZo7UWlcLRQVeAazoWbkQ23
         4H+LL8xPWQzK1GIVSAoZLYghrQH04kzdYUoSsRIY8gfWnatB75PtQ5AQ4VO0lmnrOiU3
         wegn6UVrA09p9xUhadyoCnnlxXjFCgGoJ6+9M6tE3kuiU7mt4uDoi29VxAuDOijah5Z9
         8b9HZEKsGEcvv7oEyTLaOF5tf8Boi2fxpC+ZK+QAt8Lj06QbNoyyknYdfs/MV1FbEDip
         9jxqFChPlj941J8tsD6METtVDD2xqZ5chLAyeXeSbXyVZ49tDB06o68QsXQnYmyyOXSA
         hF0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797497592; x=1798102392;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7eINSamGdKsaJeuO9dYGl5PItiU7ShovDhPsNKANnPU=;
        b=L0AqfJalCZWolkML1Qsz5wLfUtI+APuc4+o9tjFUq/kOTzLoAIsdiMpcYUns5xqqEE
         6UUx6+CIdP6M01SxbThsWtK4X28zzCeLDrwnLu+3zoRFs/qbiMEeeaTMYRaJ75s6K80I
         Do7IVFcr3wrKbvs1vN+fDxyJE/2yLc77FL5nnThS2vlTV/DAlwms+27eKOthuHcqf7l7
         M9g8JMy19U0RxaPbAMinQw0HpUqg5TEHQ3dU0Uff5ocNA9f0WnbJ9yS3hQ6/qszsBueR
         PXelupJQCFzaMEM2FiDtH+Q6wc9nDqt/EHZOvV9yibizBRa8GFusiv0Aac13HTlu7oXm
         fM8Q==
X-Forwarded-Encrypted: i=1; AL+hErEgzYO71vGHSJ0+nvjSWxZhzFPvzEHqPKaVzOk/WFGBR9s0JK3ZtbhEpDqU+MXgagbWnHpFXKaukpF0/Zk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHc9oD0QfxFRyMwxiNvks5AXdGBbXg2Zuj/sAqguW4/XB9YLkvr
	Jh0rQ+RM0LQySUiBCgl29RKls4cTagn61351CO2XOFzYQ50WYblcpJYSy/HbYQ3iBwfuDYcoaEX
	oCSPGM0KCJrWbEtGYEkEtWserMoQKcxgmBMMPcuspY85WivF0NZ56i7MwrdzlevAdQ4s=
X-Gm-Gg: AZFdTZcSVuil3J7k0GvxkvQywgnuDRSGRC2NB1mrkI1GFw/+Z4H10Y41FL7wiZumvne
	YiQeOAudvYJzuN77c9POYGZouwIemaTB0HS3Fd7ykZ7gQPv4ZOdc/qxhsaAf+tZA/ElP8hZTorj
	URKrwmuuPYO/MGJO0GvKl6cXL0WezxJvVBQxg8vhPEiFWPbhHbjjjzjjNNlTtf9xrs0P+UQbqRA
	GqRorOT0/QxJ55d9BPwSRwKzzTGZhhwcu6u7vj8PogEvG/eJ+9a891bnkIvSHUN5pwPy3CBw4YV
	w0QbKp2aGqtSpX3j/L6gA6Nd1JtbGxR9ifv9YMRz1YFrBhTS+9SCAUNXrEuMuPb1DQuKkLh6dcZ
	g+aR1rSBIZ7WALbVx/OKNsm2DZf6TJGYo+pv08OB9HFd56ZqIArvetcwdcl4/+SUvh0v+WFWdK0
	fkbjwKxs31qWVxloTY
X-Received: by 2002:a17:90b:54cc:b0:3b1:d40:2c4e with SMTP id 98e67ed59e1d1-3b96f3c0477mr676504a91.0.1797497592017;
        Thu, 17 Dec 2026 00:53:12 -0800 (PST)
X-Received: by 2002:a17:90b:54cc:b0:3b1:d40:2c4e with SMTP id 98e67ed59e1d1-3b96f3c0477mr676484a91.0.1797497591415;
        Thu, 17 Dec 2026 00:53:11 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b945e30ebcsm5768387a91.1.2026.12.17.00.53.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 00:53:11 -0800 (PST)
Message-ID: <0f6779ac-c137-47a1-a154-1fe03fe2364f@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:23:05 +0530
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
Subject: Re: [PATCH RESEND 2/2] PCI: of: Avoid config reads for disabled
 bridge nodes
To: Xilin Wu <sophon@radxa.com>, Bjorn Helgaas <bhelgaas@google.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        linux-pci@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Stephen Chen <stephen@radxa.com>, Junhao Xie <bigfoot@radxa.com>,
        Daniele Briguglio <hello@superkali.me>, dragon@radxa.com,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
References: <20261127-pci-of-disabled-bridges-v1-0-3bedcbe51cda@radxa.com>
 <20261127-pci-of-disabled-bridges-v1-2-3bedcbe51cda@radxa.com>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <20261127-pci-of-disabled-bridges-v1-2-3bedcbe51cda@radxa.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: brzWhpgV4r9j5X0frltGBgh6Ywu-2bRo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNSBTYWx0ZWRfX7ZbhafsNAFML
 qbq7LHUcvIFA3tRo0jfVS9GNjj2/abD83lZh3Kk2KLg3CcmPhWbGPCe74jbYvkYX5CoNGXpXJCb
 GWbYwpgAhyYf9azpJ0BG73bz8CQCjSdJ3dnjhncQoTJ9Mf+47T2Xhez9mrnlj6TCJwewj9jupMT
 D/qoYbTVyV6g8biznT8EBb7LP1qcBymkI9/jF3Fj5+AbhbbgMMpQpCZgUS61Zi9OPCPqe7Vd2Uc
 7JNxa5POruxUQXZaiIZRYrYS0KBWVgv+FQ/PMXyMQSWj9HyrKqIDcyc3i2E5kOX4FAk5lYQukp1
 Vd2KuzzlQliy42UiG6KdIW14xF9bjf2x71WRTggghg56Pw9XezJkLzdD/h89PTLVlb0Acczsl2N
 Tx1W07AGjaiwy1SGJWK31pbRRnn7E1gunqXXhRfF6ESJS68yHC6hIpXCVEsetu5EaQ4FOVOkpRz
 rEs7MTf2LZfExQyvqiQ==
X-Proofpoint-GUID: brzWhpgV4r9j5X0frltGBgh6Ywu-2bRo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNSBTYWx0ZWRfXwU8e6abblOIx
 2Irr1FgI2oXgI0gAdmqhp5cDyq3UGFsHo328hN6JWeLre7xMRdbG9Ba36lah5EH5xix5RPfL+j/
 I6G8+fSOkmEifpHvjggyk7xV9DPLg8o=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b23a2f8 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ksxQWNrZAAAA:8 a=jHdlevJQDPwDMGolqikA:9
 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22 a=l7WU34MJF0Z5EO9KEJC3:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170035



On 11/27/2026 5:19 PM, Xilin Wu wrote:
> The TC9563 PCI power-control driver powers off external downstream ports
> whose device tree nodes have status = "disabled". On the Radxa Dragon Q8B,
> reading the Vendor ID of one of these powered-off port functions during
> PCI enumeration raises an Arm SError and prevents the board from booting.
>
> A Configuration Read request to an unavailable port receives no
> completion and results in a Completion Timeout. The PCIe Root Complex
> reports that timeout as an AXI bus error, which triggers an SError on the
> CPU. The link between the Root Port and the switch upstream port remains
> up, so blocking config accesses only when the Root Port link is down
> does not prevent these accesses.
>
> Commit 1a8c251cff20 ("PCI: move OF status = "disabled" detection to
> dev->match_driver") kept disabled PCI functions discoverable so that PCI
> fixups could still run, while suppressing driver binding later. Preserve
> that behavior for endpoint functions.
>
> For an unavailable device tree node with device_type = "pci", skip the
> Vendor ID read and return a PCI error response without accessing config
> space. This prevents enumeration of the disabled bridge and its
> subordinate bus. Perform the check in the generic PCI enumeration path
> because probing unavailable bridges is not specific to Qualcomm hosts.
>
> Functions without a device tree node and disabled endpoint functions
> remain discoverable.
>
> Link: https://lore.kernel.org/all/fsrr5xg4plfknfcvv5co4ciklz5pywa5bbfxbthwsnjevysr5v@myghuxblnend/
> Link: https://lore.kernel.org/all/r22to3joold7ugzwolni4qahyumcekbyugrl2bms3xmiysqtgo@hu5s3dnyqwsj/
> Acked-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> Tested-by: Daniele Briguglio <hello@superkali.me>
> Signed-off-by: Xilin Wu <sophon@radxa.com>
Tested-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

- Krishna Chaitanya.
> ---
>  drivers/pci/of.c    | 23 +++++++++++++++++++++++
>  drivers/pci/pci.h   |  5 +++++
>  drivers/pci/probe.c |  5 +++++
>  3 files changed, 33 insertions(+)
>
> diff --git a/drivers/pci/of.c b/drivers/pci/of.c
> index 9e82c79be3d8..37e9062065d7 100644
> --- a/drivers/pci/of.c
> +++ b/drivers/pci/of.c
> @@ -46,6 +46,29 @@ int pci_set_of_node(struct pci_dev *dev)
>  	return 0;
>  }
>  
> +/**
> + * pci_of_device_skip_config_read - check whether to skip probing a PCI device
> + * @bus: PCI bus to scan
> + * @devfn: device/function number to check
> + *
> + * Return: true only when firmware explicitly describes an unavailable PCI
> + * bridge/port node. Disabled endpoints remain discoverable so fixups still run,
> + * while driver binding is suppressed later in pci_bus_add_device().
> + */
> +bool pci_of_device_skip_config_read(struct pci_bus *bus, unsigned int devfn)
> +{
> +	if (!bus->dev.of_node)
> +		return false;
> +
> +	struct device_node *node __free(device_node) =
> +		of_pci_find_child_device(bus->dev.of_node, devfn);
> +
> +	if (!node || of_device_is_available(node))
> +		return false;
> +
> +	return of_node_is_type(node, "pci");
> +}
> +
>  void pci_release_of_node(struct pci_dev *dev)
>  {
>  	of_node_put(dev->dev.of_node);
> diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
> index ba3c3fddddc2..7cb1d04d947d 100644
> --- a/drivers/pci/pci.h
> +++ b/drivers/pci/pci.h
> @@ -1244,6 +1244,7 @@ u32 of_pci_get_slot_power_limit(struct device_node *node,
>  				u8 *slot_power_limit_scale);
>  bool of_pci_preserve_config(struct device_node *node);
>  int pci_set_of_node(struct pci_dev *dev);
> +bool pci_of_device_skip_config_read(struct pci_bus *bus, unsigned int devfn);
>  void pci_release_of_node(struct pci_dev *dev);
>  void pci_set_bus_of_node(struct pci_bus *bus);
>  void pci_release_bus_of_node(struct pci_bus *bus);
> @@ -1284,6 +1285,10 @@ static inline bool of_pci_preserve_config(struct device_node *node)
>  }
>  
>  static inline int pci_set_of_node(struct pci_dev *dev) { return 0; }
> +static inline bool pci_of_device_skip_config_read(struct pci_bus *bus, unsigned int devfn)
> +{
> +	return false;
> +}
>  static inline void pci_release_of_node(struct pci_dev *dev) { }
>  static inline void pci_set_bus_of_node(struct pci_bus *bus) { }
>  static inline void pci_release_bus_of_node(struct pci_bus *bus) { }
> diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
> index 27008e2ea5af..ce29bf78a6f7 100644
> --- a/drivers/pci/probe.c
> +++ b/drivers/pci/probe.c
> @@ -2586,6 +2586,11 @@ bool pci_bus_generic_read_dev_vendor_id(struct pci_bus *bus, int devfn, u32 *l,
>  bool pci_bus_read_dev_vendor_id(struct pci_bus *bus, int devfn, u32 *l,
>  				int timeout)
>  {
> +	if (pci_of_device_skip_config_read(bus, devfn)) {
> +		PCI_SET_ERROR_RESPONSE(l);
> +		return false;
> +	}
> +
>  	return pci_bus_generic_read_dev_vendor_id(bus, devfn, l, timeout);
>  }
>  EXPORT_SYMBOL(pci_bus_read_dev_vendor_id);
>

