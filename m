Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796261382;
	b=06OBTclD9uRhjQcZzbtrmkSPwjRHJKS3GQJ0dD20crfd8fDkFat63o3Ep0HvBoXxZoGT
	 lrAGq2A4i6upB04D8rFehMoGYINYBlo1aVluF36xpH1FmdyMAdpbRtgkseNQS1xjV24MM
	 5aP9p95BIChONTwjJyeAvDby75fHF8wkW6joBJGLqbbwpwzGotUYQTvtwS55ZMIdHEarA
	 JOB8/RxupyzkQb7at2FzQ3e3tllQMhjIjgWchoi+sRgvE+mBkKtIoAf4LVYangbBmnHPC
	 JZ+/WyHuTOeT8HnkJAgHnlbn6B0DwIaWpTAeolahV/VxVTnFB84XbzNK772H0c0IJ9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796261382;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:From:To:Cc:Subject:In-Reply-To:References:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YbI9ZkT20PKBZ9N39l8hFL3YOBjoItfIIVzEuztMVpo=;
	b=UK0IyJY9VabwN5s1jxXTAhXcosm3jH1rf8ZZ6PfALhn2VSX+9Mg2C3vatZwNxahGTFzO
	 v7XvOX4uP7cnhJLlkGT/gI+apN06dVFwSbZerrR+dHfOC8HBZ3gbzX7NHqJi4KcEXwxFV
	 cGo0KhAbrPuumEFsSC7zP5kHJ5zn2tdEKpayV+dQV4d0beTxbt6wbjrCa2pPG+HAXAlvD
	 aHaXeZ9IknPh1IYakWrAJpZFH1IYZg7fsby71WUwtLskjNVQlKWDtDotsAoRFi0EbD4B3
	 MDrAhXgWrzqPpiaM1NoYZG2b70WjFi3C0W00Ktmi2XRYVYOXRFFrw7p8r2qEdlle2Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="UXNfe/pv";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LaxV5D5M;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6BC6606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 01:29:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6BC6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UXNfe/pv;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LaxV5D5M
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3067gq490849
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 01:29:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:date:from:in-reply-to:message-id:references:subject:to; s=
	qcppdkim1; bh=YbI9ZkT20PKBZ9N39l8hFL3YOBjoItfIIVzEuztMVpo=; b=UX
	Nfe/pv+e4pAj4MfUA8hTzK1E7l3xqYhYy7bk6wLRYcfOB/G92jOaKACVeHTnEvXd
	5wj+hSj3LSVVVRGdwSv+alaJQRVCNG+fL31p/bXuu9pY/qXW2a5tJVxkhXLbyvBT
	bl8U/jaF2YN2pxA/4o+nYQskJFtlOGeK9yXLrCaG/atBBnrRYXekj9ndMcfa2N7v
	55zTHrQqpyHq/07HacQ0Vjnz269bZexzMeoFZ27E6Y47YsEfS3EN2d7zv6w96dqH
	c4D0Uqc3Eexb4woxAGvCcpAmIUaVW++o3FMn1NfTjxhWHj9RZLoW+LRx4ZQSXaP8
	YKzSvS4zkvSS8NOUcyeA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jam9ejmfv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 01:29:40 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f17b9759d2so18372755ad.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 17:29:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796261380; x=1796866180; darn=vger.kernel.org;
        h=references:in-reply-to:subject:cc:to:from:date:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YbI9ZkT20PKBZ9N39l8hFL3YOBjoItfIIVzEuztMVpo=;
        b=LaxV5D5MY1fQdaWNn9fCzTQvHFEg1Y8KK6cV0PwAORdM5UxYXUuR2riQJipk/TKfg7
         YuLksQL+NqasFCVzIfR31rr1E2G22zSGgcP+0D1jO5F2+jM34bmvNcyOGGBEClSPlZHA
         BwIdOgRQWDZtIBbe2+UbkNcKT8VL6udChh3uAOvHGMRZAo8vSxkatMI9bNWaQUjYQn2Q
         xvJzpR3ZcFcz5f2nR+8G3+uFlczE01KetxkLaXo/oLMnOVMfVGPamgPdLKEfFu72+W/Y
         5CwI90jl36nzxsMdOvI3YYTLPRo4MJrW6gQfc+au8qVEP8iWBjOs7nqL2s670sBsS5Xh
         YwEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796261380; x=1796866180;
        h=references:in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YbI9ZkT20PKBZ9N39l8hFL3YOBjoItfIIVzEuztMVpo=;
        b=nZGRnoKlx867RfNoLW/7vTL0iAlvWduZX9uUppeLapB0PxPny2IMSC4UQdUhSgLto1
         /rUXNi7doWZP8o+dsb2ecp9Qn6QzUdC9PZNV5ZRoz8I/cHJ51twBB3zPlPI0i9b9OjkJ
         MPonTYA0YFsXbccH3uuRSf2CCWTDdVmV9kkuudgNmXKjLiKZcn0g42ksySRBfn8BZ1Gb
         2GUeMqdPSczrOaW7SUNR2ptipRiQMuLoHhJW3sxQ7GMaIDScnyLUru3Oj00N5DXLE/Oo
         wZKMENGdaWndu5mQGTIk6IfNbNNKk+GXtEiFtoXGBP1q8TDTrymI9v+tKA1msMyMgt7i
         Cf7A==
X-Forwarded-Encrypted: i=1; AL+hErFec93qNe/3pdgLe04prCqfLY6g/BuKZzq1Nk7RolYa7qv2WV65svVF6MkAwjyUpYnVcQtLzGNUZyYKxFI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Noz3SbDxEuTXSJD+F3kRGV95aBJIdnwHLxDN5J545us4uM6M2
	A1wYH0eyyLGzXqWqB6YDhEWC8NsM6cF1G/cJ+84oV+rReYsMhqw1QCl8b6vpGDCrfS2bNhAId8K
	ATvSWYfCMfhbGW4/9vdQGyCpRo3jkVsP9WO3Gyp0PhpfHBEWTQ2NaeEe8h7Q3LOQlHLo=
X-Gm-Gg: AZFdTZeLqrsEQltCWjC5s1LZ2+VfITiOzzS4ZmdyivW4zTVL/Ph+2kLFdUwLMJ7N5yj
	xFP9pg9fR5N4O/83x8CMLXqqJwU/ASPXDBbcA9D1A7A07Lb7r2ZMEsuqeELZqQKhHUy0ZbtOio9
	7esRUWYqOMe1yXQG+VMGXhTAQj1jPINR2QhBnBJTairaFDQ3Vd09mjCq9578Eb3KgTnOqOJVrxK
	L+sE1V6HrfbvY0DxN7UCaVJaT7VcvdUNEm44IVlIMqza7KQ1M0HXjch42fU7SM5eASoWQvx8RVU
	HuHNzyoaH0vJSar6KmbILqMLnuuE9lo58qN/vJ9ZmHMFewK/KmL5ZT775w0s3UZoOc6HyuaIDLH
	auBqPD9CtmGTDFFczd3COOq6To823x+Gkruo=
X-Received: by 2002:a17:903:4586:b0:2f0:1f25:a4f1 with SMTP id d9443c01a7336-2f03f1cf6f1mr458594285ad.15.1796261379967;
        Wed, 02 Dec 2026 17:29:39 -0800 (PST)
X-Received: by 2002:a17:903:4586:b0:2f0:1f25:a4f1 with SMTP id d9443c01a7336-2f03f1cf6f1mr458594055ad.15.1796261379370;
        Wed, 02 Dec 2026 17:29:39 -0800 (PST)
Received: from [127.0.1.1] (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f120016sm211352935ad.58.2026.12.02.17.29.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 17:29:39 -0800 (PST)
Message-ID: <6b10c603.0695fad3.107196.47a7@mx.google.com>
Date: Wed, 02 Dec 2026 17:29:39 -0800 (PST)
From: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
To: christophergriffin05@gmail.com
Cc: jjohnson@kernel.org, baochen.qiang@oss.qualcomm.com,
        rameshkumar.sundaram@oss.qualcomm.com, ath12k@lists.infradead.org,
        linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next 0/6] wifi: ath12k: fix MLO capability
 advertisement and peer association
In-Reply-To: <CAKobHXAUZmEwOqNe8hjt34aXfTrqw4n9xBgYJ46JvgcVVQCZ0A@mail.gmail.com>
References: <CAKobHXAUZmEwOqNe8hjt34aXfTrqw4n9xBgYJ46JvgcVVQCZ0A@mail.gmail.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAwNSBTYWx0ZWRfX4v6E1cKCCA39
 pi7K3f+ZaYDPYL5oDDaUYbMOl/PtxrIjDpJq57qICTTmspgekC0bOjmQb64SIbNvSa4Tpg+f9gD
 lANiXqNCGmkCdWSXxIozgy3N18W2uGo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAwNSBTYWx0ZWRfX5jGWDCJ1WIxA
 XX3JbhVfpBvDQdRg3+gqgn2usw5f6OP/hjOb6Li6puvnXtd4LX5g6z8K1m7IYMUqa1MAkq490Ss
 NwFZ3tCwYepGelJQPMFC7uOe7UltA2OivHy1qyIh/oum/rOPMZlCPg1xoHUNsRTWr3K0fYTmmod
 aqYKhKxfVl81K9MS4MnaAzA2XSDWEvv0hqhEuWJLHYCHPBGNUeZEqGYGeiCIblorlesQR6qD1Kr
 zHncB48WXPp8/rRqQff5geufBEu3cIhQ3n9mi6/v9cOhmOSUxI85XcjcRcGoyoDlYZbeECg4Kge
 jh3nicXgGxTYvKeBpk8rerAThpA6MWvLaMvBPhFt0ffKIivMBOVpsEHXx6IgsnvDTsYF8HIKwuP
 cIH7GK3yCeV8GECxJKK/o0IH53Rqpjz7Up0BsDuJC2ATNvACeugOAsHfK8lYxR5znrKz928kTHK
 WT7KLtrVU4CIHNqk1eQ==
X-Proofpoint-GUID: TkUW8xF2sMi0q70BpgCVCH0FX5jTAfjH
X-Proofpoint-ORIG-GUID: TkUW8xF2sMi0q70BpgCVCH0FX5jTAfjH
X-Authority-Analysis: v=2.4 cv=NZdzRGD4 c=1 sm=1 tr=0 ts=6b10c604 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=pGLkceISAAAA:8
 a=z5DgdikIm05F9_nAy7oA:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_07,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 impostorscore=0 clxscore=1015 spamscore=0 bulkscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030005
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list


On 2026-12-02T23:34:44+00:00, Christopher Griffin <christophergriffin05@gmail.com> wrote:
> Hi Hangtian,
>
> I tested the series on QCN9274 as a non-AP MLD across chips, which may
> be useful since the posted tests are on WCN7850.
>
> Setup: an IPQ9574 access point (Arista C-460) with three QCN9274 hw2.0
> cards on PCIe, joined into one hardware group by a WSI ring in the
> device tree, so one wiphy with 2.4, 5 and 6 GHz radios. I applied all
> six patches to the ath12k in OpenWrt's backports 7.2 (Linux 6.18.60).
> Only one hunk did not apply: the wifi7/hw.c hunk of 2/6 for a hw_params
> entry that tree does not have. QCN9274 hw2.0 gets
> mlo_max_simul_links_by_num_radios = true. The station was an MLD on the
> 5 GHz and 6 GHz radios (two chips), associated to a third-party Wi-Fi 7
> AP MLD over OWE.
>
> Results:
>
> - Advertisement. In the Association Request's Basic Multi-Link element,
> the unpatched driver sends MLD Capabilities 0x0000 and no EML
> Capabilities. With the series it sends MLD Capabilities 0x0022 (max
> simultaneous links 2, from the three radios) and EML Capabilities
> 0x406b (EMLSR supported). Writing 0 to mlo_max_simultaneous_links
> and eml_capa_present takes effect on the next association: MLD
> Capabilities 0x0020, no EML. The AP lists the station as STR and
> EMLSR capable with the defaults, and as neither with 0/0.
>
> - Throughput, iperf3 TCP, 4 streams, 30 s, both links at 160 MHz. In
> the same boot with the same driver, changing only the debugfs values,
> uplink was 2.15 and 2.16 Gbit/s with the defaults (two runs) and
> 1.75 Gbit/s with 0/0. The unpatched driver gave 1.83 Gbit/s in an
> earlier boot. Downlink was about the same in all cases: 2.1 to 2.3
> Gbit/s average, about 2.5 Gbit/s steady. The AP split its downlink
> across both links whatever we advertised, so I read the uplink gain
> as coming from 4/6's peer-assoc link counts. With 6 GHz at 320 MHz
> and 5 GHz at 160 MHz: 2.50 Gbit/s up and 2.54 down (2.7 to 2.8
> steady).
>
> - Stability. Module reload over the running driver, six associations,
> eight 30 s runs: no WARN, no oops, no ath12k error.
>
> Side note, not about this series: with the station split over two
> chips, device_dp_stats counts "Frame OOR" on both chips during downlink
> runs (805 to 3,394 per 30 s run with the series; about 12,900 in one
> unpatched run). TCP retransmits follow it. I have not looked further
> yet.
>
> Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
>
> Tested-by: Christopher Griffin <christophergriffin05@gmail.com>
>
> The test runs and this report were done with Claude, an AI coding
> assistant, on my hardware.
>
> Thanks,
> Christopher
Thanks for sharing the test results Christopher, the debugfs entries may
be temporary, I raised another set of series extend NL80211 interface to
allow userspace (wpa_supplicant) to override mld_capa/eml_capa which is
under internal review. Please stay tuned.

