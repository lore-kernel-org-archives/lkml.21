Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797852663;
	b=Me2zLZ01JDjIOK6VNXt3Rd0bqfvmsftxcwNf29G2RuGTtrbMxHXd8HpJGsKOWJqcNlKD
	 ZvhJy75htcSK/GBKHM21YRgm7INRRDYMI1ySTXe93q8bHRaKzdAzb80eXcEruudnCbpcv
	 REk7cRQ7+UlynEHqjykW3FbCQe5AoE5y7IBP3o3sUYgvcPBriqqfd/TZzcdItz22RVJvK
	 sQNGZC83wT6mCd/AZHXBSAaVgk45fDxbVMVYjTaMTFd3qIaQuhkFnA9lu030yW4NsI0Uz
	 hx0/QkrziZ2g5LWEI2CRigl8VGigfJYL4cZ0NnAAVGzdr7DSNXuKVslMzhhUBC6vqXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852663;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=q3wvRMIyrVZsNMYjszHtKfmdYdpQ9ktFE4poucqs9+I=;
	b=JkA9G00bLw1avznL63y/u+mHR3F/igkkVQmDFELOdDawQF9Vukysdx7jg4Fcz1rLgdtN
	 fQR51AF7wEI0H+9/k9Wwk86tsPYAxnsO91lAfdc3OACJPvJbBqnUgIC5nhL8kmoEojtd7
	 WufAj5Zbf7Yh7c5yJ7RCr17Ss9tRfGQhwP8snRAZoFphTaCs6tW0oOoMUAvfSUsC6kgKX
	 KyIwjC7n/itwr9DYMlkokxDB1z+V5GMcztaF5DizLIZ2wc1fR2uQPypS800aT0t2fq44H
	 tt3GYE+PSmH/PQEElavBHJYoDl3B44zZwhri8qiL2/TIeGX66pQxpdodlKWG4elNrfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pG5U6y8D;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GmNhZwgj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48F95606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:31:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48F95606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pG5U6y8D;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GmNhZwgj
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9ngvw3015990
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:30:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	q3wvRMIyrVZsNMYjszHtKfmdYdpQ9ktFE4poucqs9+I=; b=pG5U6y8DXilen9/U
	q43D81xJIUP+PtR6SMom95Va8zvZtOQCl4poMaopdzdZ2vXisf5Tx5pHMTbldy3s
	D0KQnxP5bxbHZ9yT3Tm8EatGWXWw958zwCUbrl3iO6d+yV7LLfrsDjBXnwherrNl
	gDriGEbca1lKpbAdMaMp/zk5aLACEp62xhQJtRM1ALaVMfyCtxgzgIkT+7+da/P/
	HFY0MP1X8viNma5XxasiTbdbGsw9UlSxavPaHWEMLB9bbEpYWUlMP85lCxH6OT//
	IdGBNhEHRCuZl9eqwJqg5+LrrMXziCjTH7ajau/rX54kViKQUK+/pbWIB/Qaa52S
	TzrvBw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1890wp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:30:45 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f040c6e0ceso39741075ad.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:30:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797852645; x=1798457445; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q3wvRMIyrVZsNMYjszHtKfmdYdpQ9ktFE4poucqs9+I=;
        b=GmNhZwgjEP/henNJEQj2ZMmQzz4dCWsCF7kdTxtYVorRZh5GtV1F6ieVz8UifJpfl9
         dbOkLBFmVE/3ABKQHvJErffG89T35yoJEGVQYXQOejso0MdEl948XjOZlrMpxhsQJdtN
         jPlCNmuQxFkeXWqYskCKUA5XzPbr5suQok/vHaUoaobi2C9fgAGsinavaR2ohTosZKp8
         kyPkNShrzfGrsWhhDxLY1eRTqCm6LmGCB939XF7xOG/OZngR45y2dvJe3tDuP0IsvEz3
         rheJviXIeYyIeJMeohEMLs8myJJ1FGdC+Y/qdRWAsEW533jMZ8x36YwyL3y4/R6hUJ2O
         BJ8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797852645; x=1798457445;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q3wvRMIyrVZsNMYjszHtKfmdYdpQ9ktFE4poucqs9+I=;
        b=cmuLrn0ePO4aZTFuQjhRYYWaiTaF7HwwmP8A42Q6N0Huqf3k2AHYXyNdEft8bUqwq/
         wkfwxrodWDB0yX/XEV9WxUaaVEkhDlspmhP/9I9ErO0TLVwZbtFqjqWM8dxoYsZIHka+
         1jEXg3tuH5ylUqBC/AYEZKHrFr9BU5ZhvSVFUEbbOg0QvFBPlqrNRd3CUJLHGu6T7MqZ
         1wS9n8HQIf4aK3e0NM/wRBs0evvel497+On3H7LNTIa7RHGRutIT0+V5WuMjuOzexTkD
         2zi/uKioXt9FlatPzvZWidpu29YgAUmRMqyzp4KjKeA+jcMcLo6q7W4hwKtpf+tpD1v+
         YURg==
X-Forwarded-Encrypted: i=1; AL+hErGLYF2WWRGSnIJYOgZSZytIgu1O06u0bblptl6EN2CxZb25uOGwjx0QDK74UbhfsvhHxjj6XUSZ6eRVg6s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBDjWqqDQVplRGARa14oL5DSzcKRnow9AaTUvidcDtii2nHDq+
	XFrDbyKeCFJnLbS2iDycSl86NbdJ6miZsWr1+nfFCI7JXlv+2gxR+0SRupuvUNvAtv6uZwHBBB/
	CF8WYlHx1g849KKklHHfUsZua7fHxI6lD54L1zhVoFkHUdob5OxOAk4IJn/53pKa6lnBHGbU1pH
	w=
X-Gm-Gg: AZFdTZeV64zkwzWIYmeqhJb92iCNxlo07gRCCZdG/amM9UyRQPL1YVRJRTUlGt80hLF
	PV4N5AQ30IkfeKUPiCDNGu/Ydzsvn3RuKsLwZbKtU7Yk4eT6PZhyls/fP5Mu6UKv0j+TEAJYCT9
	0EjkFr7QhRNf5+q4hgsNUzsCh4sxPTrlmyg9oSZkEd+bQdoXPlFhoqsatkRNIZ1EHZhnz9xbIjG
	AsXATqaG9RDD7EGgUHCRvDi6vDwgMPkxwLsXdYevDDKe/Tsfj0WVFW4haixnMrAzDCshjaCQKd2
	oC3JuKb+xsIYKY8r/10GU1YIRm4ukvhW5BBYSFbR4XX6ZbMN3Lad+LZ+/uoVuoZtFMDoeE2ZNtW
	AHq4iU3uX0qf+PUeYq2GcuK0ZbbR8vnAg6WS44ThlElqHlTG95C0CCekUjh/g5HkawLv/FRVdrh
	qTOmUHwTwtI7zbpemiKw==
X-Received: by 2002:a17:902:e544:b0:2f7:23cb:d1fc with SMTP id d9443c01a7336-2f723cbe279mr27765515ad.31.1797852645076;
        Mon, 21 Dec 2026 03:30:45 -0800 (PST)
X-Received: by 2002:a17:902:e544:b0:2f7:23cb:d1fc with SMTP id d9443c01a7336-2f723cbe279mr27765225ad.31.1797852644488;
        Mon, 21 Dec 2026 03:30:44 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a072dd7sm44842075ad.0.2026.12.21.03.30.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 03:30:44 -0800 (PST)
Message-ID: <cd8421df-39ec-4e53-8bd0-b71a60c415b0@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 17:00:40 +0530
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
Subject: Re: [PATCH] PCI/sysfs: Hold device reference across
 device_remove_file_self() in remove_store()
To: Gaobin Huang <huanggaobin23@semi.ac.cn>, bhelgaas@google.com,
        linux-pci@vger.kernel.org
Cc: tj@kernel.org, lukas@wunner.de, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
References: <20261221102306.85428-1-huanggaobin23@semi.ac.cn>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <20261221102306.85428-1-huanggaobin23@semi.ac.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: nqFAw1FK5bMK3-PhiadyUxTE3bT6Jnst
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfX2DTdRSgh824A
 MrS0f+dpEwciX9y3warEwBbyVzfyIYTCCtHN/7HPeDQjEcBFCiMjcXPmnbTgCNBNZQEeBaafcq7
 5GSwCVcaO5F2AaxoxPEUiv1hmboaiyc=
X-Authority-Analysis: v=2.4 cv=CK6/zhrD c=1 sm=1 tr=0 ts=6b290de5 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=4wIvLBteUje-3LSWEn0A:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: nqFAw1FK5bMK3-PhiadyUxTE3bT6Jnst
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfXxPXX/C51aKS2
 jxtoCXxNabnVxpMgbIpMmb7y1k6wcX4kEPqgNwQtxLvaUzalvv0GnnK/bv3DOgxpXIm1N/FR0fY
 NuFf3Oq7RZO+geAPvnMiwnQNAR6vg4X0bVzkq/HCd1Qqu3SZplXDZfJyJiDtIH7Mm2NNu0+HSs9
 kxCWx/esOouvao0+Z92z9gar4lq+f3Ay2c3SW+SaC/EYX+w57BX3azmbfNThv5Q+NNLcxNCqKwW
 p/Fan4SHriQ5VxhZEXPdGjlVungO5gTpu3/GosAH69/jCXIZgd7EqrxKpgRuMZITFYlM6uNxo/M
 qg2hytvid/tiNmbZPGZR/c2JLrsFEWxqimoRpcubppEwz1m7WzJF7aWRAA4vxz5gOW0rEt+c7dO
 UYVaO9U9Rn6eYnv/d3LXA1mstwG9TX56Ckg/Q1Bc0v9Gwzp0l76/rZj7mjqdIhq7yYJ3jjvZG6x
 lmkKyjjMPafbh55o5sw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210029



On 12/21/2026 3:53 PM, Gaobin Huang wrote:
> Commit bc6caf02ccce ("pci: use device_remove_file_self() instead of
> device_schedule_callback()") replaced device_schedule_callback() with
> device_remove_file_self() in remove_store():
>
> 	if (val && device_remove_file_self(dev, attr))
> 		pci_stop_and_remove_bus_device_locked(to_pci_dev(dev));
>
> Unlike device_schedule_callback(), which took an explicit kobject
> reference before running asynchronously, device_remove_file_self()
> breaks the kernfs active protection on the remove attribute without
> holding a reference on @dev.
>
> When remove_store() on a child PCI device races with concurrent
> removal of an ancestor PCI bridge (e.g., concurrent writes to a parent
> bridge's and child endpoint's sysfs remove attributes, or hot-unplug):
>
>   1. The child remove_store() calls device_remove_file_self(),
>      allowing device_del() on the child to proceed without waiting,
>      and then blocks on pci_lock_rescan_remove().
>   2. The ancestor removal holds pci_rescan_remove_lock, recursively
>      runs pci_remove_bus_device() -> pci_destroy_dev() on the child,
>      and drops the last reference via put_device(), freeing the child
>      struct pci_dev synchronously.
>   3. The child remove_store() acquires pci_rescan_remove_lock and
>      passes the freed struct pci_dev to pci_stop_and_remove_bus_device():
>
> 	BUG: KASAN: slab-use-after-free in pci_stop_bus_device+0x1c/0xd0
> 	Read of size 8 at addr ffff88810530e018
> 	Call Trace:
> 	 pci_stop_bus_device+0x1c/0xd0
> 	 pci_stop_and_remove_bus_device+0x35/0x70
> 	 pci_stop_and_remove_bus_device_locked+0x1f/0x30
> 	 remove_store+0xf9/0x110
> 	Freed by task 117:
> 	 kfree+0x179/0x530
> 	 device_release+0x81/0x140
> 	 put_device+0x24/0x30
> 	 pci_remove_bus_device+0x1c1/0x1e0
> 	 pci_remove_bus_device+0x64/0x1e0
> 	 pci_stop_and_remove_bus_device_locked+0x1f/0x30
> 	 remove_store+0xf9/0x110
>
> Take a pci_dev reference with pci_dev_get() before calling
> device_remove_file_self() and release it with pci_dev_put() after
> pci_stop_and_remove_bus_device_locked() returns, keeping the struct
> pci_dev (and its pci_bus reference) alive until removal finishes.
>
> Also return early in pci_stop_and_remove_bus_device() if
> PCI_DEV_REMOVED is already set so a racing caller that loses the
> pci_rescan_remove_lock does not issue spurious config-space accesses
> in pci_stop_dev() -> pci_pme_active() against an already-removed
> device.
>
> Fixes: bc6caf02ccce ("pci: use device_remove_file_self() instead of device_schedule_callback()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Gaobin Huang <huanggaobin23@semi.ac.cn>
> ---
> Tooling note:
> Surfaced during automated QEMU/KVM lifecycle testing.  An AI coding
> assistant helped draft the initial analysis, patch, and changelog;
> I reviewed all code changes and verified the fix under KASAN+LOCKDEP
> in KVM.
>
>  drivers/pci/pci-sysfs.c | 9 +++++++--
>  drivers/pci/pci.h       | 5 +++++
>  drivers/pci/remove.c    | 2 ++
>  3 files changed, 14 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/pci/pci-sysfs.c b/drivers/pci/pci-sysfs.c
> index 1f21856aa..a8323be85 100644
> --- a/drivers/pci/pci-sysfs.c
> +++ b/drivers/pci/pci-sysfs.c
> @@ -515,13 +515,18 @@ static struct device_attribute dev_attr_dev_rescan = __ATTR(rescan, 0200, NULL,
>  static ssize_t remove_store(struct device *dev, struct device_attribute *attr,
>  			    const char *buf, size_t count)
>  {
> +	struct pci_dev *pdev = to_pci_dev(dev);
>  	unsigned long val;
>  
>  	if (kstrtoul(buf, 0, &val) < 0)
>  		return -EINVAL;
>  
> -	if (val && device_remove_file_self(dev, attr))
> -		pci_stop_and_remove_bus_device_locked(to_pci_dev(dev));
> +	if (val) {
> +		pci_dev_get(pdev);
> +		if (device_remove_file_self(dev, attr))
> +			pci_stop_and_remove_bus_device_locked(pdev);
> +		pci_dev_put(pdev);

Since pci_stop_and_remove_bus_device_locked()has multiple callers, have we
checked whether similar races are possible in other paths? Is the reference
handling required specifically in remove_store()because
device_remove_file_self()drops kernfs active protection?

- Krishna Chaitanya.

> +	}
>  	return count;
>  }
>  static DEVICE_ATTR_IGNORE_LOCKDEP(remove, 0220, NULL,
> diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
> index ba3c3fddd..71f9eaa31 100644
> --- a/drivers/pci/pci.h
> +++ b/drivers/pci/pci.h
> @@ -840,6 +840,11 @@ static inline bool pci_dev_test_and_set_removed(struct pci_dev *dev)
>  	return test_and_set_bit(PCI_DEV_REMOVED, &dev->priv_flags);
>  }
>  
> +static inline bool pci_dev_is_removed(const struct pci_dev *dev)
> +{
> +	return test_bit(PCI_DEV_REMOVED, &dev->priv_flags);
> +}
> +
>  static inline void pci_dev_allow_binding(struct pci_dev *dev)
>  {
>  	set_bit(PCI_DEV_ALLOW_BINDING, &dev->priv_flags);
> diff --git a/drivers/pci/remove.c b/drivers/pci/remove.c
> index e711ac1d4..e61dee324 100644
> --- a/drivers/pci/remove.c
> +++ b/drivers/pci/remove.c
> @@ -126,6 +126,8 @@ static void pci_remove_bus_device(struct pci_dev *dev)
>  void pci_stop_and_remove_bus_device(struct pci_dev *dev)
>  {
>  	lockdep_assert_held(&pci_rescan_remove_lock);
> +	if (pci_dev_is_removed(dev))
> +		return;
>  	pci_stop_bus_device(dev);
>  	pci_remove_bus_device(dev);
>  }
>
>

