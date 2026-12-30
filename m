Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798623993;
	b=Ma0un+AbKIY91oVM4LTLyrt/05nes6oIHFI3/7NcL91LfFjgtQd/Qao4NmSbHZ0Q1/6L
	 GxSABs0oMmAzCYv0tmaeyvmtsUzbDKJyCu/laeETzVxHfkl7I4OizJEAJwE1DvLYUBAsM
	 UMLuPAKpZtjtXCkz93f/kxlTfku+KQ+jlOylxtXkzdFWxBS0hYahIXSEGg00vFxF9s+sC
	 10gEghXpiEh939HjtemKxuV6yuo9aL7eYQt9g4f3Ha7Y2WCgGEtmGF8YApS1PSZgVsXt8
	 G39uIqjA1PvbNQYfb6Y2gb7dbuFDTIAzIBnlb1JWO2Yd1wl2mxaLW6x5MqV7J7iiFCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798623993;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gRx42xJFW3nHQXNFDxpfSTXRQ5fhVP4puiRzYFt8PM0=;
	b=tuapECLo9H/2BNqO6tRrdNLUf+CNBFl9UiOz1Lv/F6c/ib6mqkcZf68ZCXFhCxytV0io
	 f36XsvQHxCVfBqaEmYbpXJFPQFNgLk5NQnNasXjp/jSTsbf/liX5H2lCqtvhTQJCipbN1
	 jbwcJs5C5bZYsKppf3wpTcSCvGVXGc18I8TTdC4HGlxCSMMqLErN0p5SX2B/kb+m9BbMG
	 d9fc5nRlwnzqLTkRcOYxaZYKJNQiheg9Lr1VCQDRu1fxDGASx0dm2le5S40Om7OPq8z9n
	 axjJWA2wsAz/N5yS9pGoeCwX7bgs8/Wrt/GjVmFkSJ8SngiOurBYcd8dP11tPM7alSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fq9L1Ww7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ONjLDX2r;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F0E2606A691
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:46:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F0E2606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fq9L1Ww7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ONjLDX2r
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6aBP62475492
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:46:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gRx42xJFW3nHQXNFDxpfSTXRQ5fhVP4puiRzYFt8PM0=; b=fq9L1Ww72rjTDXUv
	AdbxbBy9oyzWSiEnFnmpAwDjqqlmN8N/9O2btgDrzYG2JaMIhUKAvqdM5OnR4fVC
	dRyuU14y7WCd3QIXZnuTYy7mFVd1NsB/qNC3oMqeZpckGROk75/b3+TVjIFSJ9hc
	4MzqbHdu1YwuhRSyygCmk/IumpfhwomvfMtUKwocHJbDR7f3b2WVXye4hRsgOdt6
	tAlSF0tj8AroOwddwoMNeoWO9edq+6OGLbCUYIeIzPHu8S9x6VWn0xSnZ7PY0cE/
	XeLqdIZUs3nDYO484Mz+Z9Sx2RjVLeZayaXO/VPgNKdwgXXFzXb9yY3dM4dloUB5
	52L1Ag==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjne2929-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:46:31 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f400b34631so101149615ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:46:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798623991; x=1799228791; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gRx42xJFW3nHQXNFDxpfSTXRQ5fhVP4puiRzYFt8PM0=;
        b=ONjLDX2rSdiG2zfw4HuK6V4YhwdfHaReKRrjF0gNIVzmUtwx2kEIPfTY1MLlSntrx+
         zoVXE4FbFT00U5h/YkLGkWmFB3sygffdk82yt2AMMQkMq4Xu0yw2RoZRf68IwgATvC65
         HtaOmKsUrGvXVHO+suMF4om6T/nhMj4/2Ci+zzcXrE63lXKIe8CTFsUD+VmTd38evGRS
         cxdVx2/aoH+XaAq3MKJnMrr3fWd8BP8LU4h5zN8+m7T8vfO6tmM9CCfEOTjOtw2nos0W
         8LPRLVZgbSpZpM5+BHljbyftzloDiP9244hLZR/FC1y/FHj/ioPXZ5DrsEyWEFFfF34w
         89Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798623991; x=1799228791;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gRx42xJFW3nHQXNFDxpfSTXRQ5fhVP4puiRzYFt8PM0=;
        b=ZmgiUJf5jjYIg3ZAr6rDCcsJMMpQeVY0K6XpAU1v/IVLKiZnZ2rna4lyNyXf/K6dz0
         1yVh/AP3HSYrZdhUZkiA+AYRoz3jom0Yz72+n/2QD6qxJKyEdYWpv4TjzQiKF33nEWS0
         +mMm05fbyWJwFRGCZ6JHn7dY9WZiy32Bk6U5HkrTFc/0IrFLwhTvM+TbJfEAOtjb5FkX
         ZcLmzCzisBc+8Yxfm3uH52QO6TvzXWWsYvhD0frGrc0kjvDCMU5RNQcsDIUTk5M45dJH
         1t7M77V35MIuUWm+B1xP1PJmY0oQVV2MSD/Ymg2eM3NeEVtJsnpgYkIkOlSHgXT5FlB2
         4Meg==
X-Forwarded-Encrypted: i=1; AL+hErFZYR0YgAouh7jOCAXK0lB5TGq322cu4BJYA7gwJ/mFCBw+TtIe4pDZ9G3wqP4GjwQqxnmQ8qfQD5OlHT8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkRWVK2oXhmi2/d4Y+acE7+gEVlMgkAgVgw9QrYIbsmLqFTgzi
	vNUoXIdLllIJLg1HEwL6Fgo8vkgVud2l9EZaWKIk7vTQ9k+ghyeVaPMzsC3VUjGQbt7ekNVGuss
	a9cQJa7lU2eLh+3343PR6tETk/zSk/6mMTjMgPgdTC0e68HwdFuIcuhUdg/Xmwr5wKXXIS5y197
	w=
X-Gm-Gg: AZFdTZeR3HfsAjwK8W/wqhE3aJqpmI9p+8vNMiVk/u5Yv0KocMOHrLC2ph5fU485Gt+
	IPnI9sctyegm3ZSzzGXDecJN3Swd62Tylct8UjiVVIKFlCTOWhziaz7Gh7oczkBf++3rwH8HCNi
	qlv+s3ZJWHF4m+3fXZ216GfObJdK3+hiGlVE4Zm14ZBz3/dkNlQaZy7sREQhCfpsek8n1n4ey2/
	mWysqm09pKOY8FfeksjB6WQNz3RpX5Pb5vFQJT+IHumuBM+Ie8Z1DJFFLVTUsXFexLhWT+Zu9Dn
	QlUnzjrbAWXbni+VbFQjES5VETkl8YzOukd1OIU1Xijz/yi+JICf+lke0TaVwnfykaevwviocNY
	/VnxT1BgCiUPOA7P5NQvshvCOskVRiYlrKdHXCqJimwf1sTOYxBOdytXW2vDOL1iMj+b6HTHdDl
	TzOnpBkBDfJxY=
X-Received: by 2002:a17:903:32cc:b0:2f7:3153:dbae with SMTP id d9443c01a7336-2f77237a469mr219963405ad.42.1798623990951;
        Wed, 30 Dec 2026 01:46:30 -0800 (PST)
X-Received: by 2002:a17:903:32cc:b0:2f7:3153:dbae with SMTP id d9443c01a7336-2f77237a469mr219963235ad.42.1798623990423;
        Wed, 30 Dec 2026 01:46:30 -0800 (PST)
Received: from [10.218.32.149] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7cd43009bsm107649365ad.9.2026.12.30.01.46.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 01:46:30 -0800 (PST)
Message-ID: <75fcaa07-d2bd-4f98-9b5b-d0cd952355fd@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 15:16:26 +0530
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
Subject: Re: [PATCH] soundwire: bus: detect SDCA cascade on peripherals
 reporting class_id 0
To: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, ckeepax@opensource.cirrus.com,
        linux-kernel@vger.kernel.org
References: <20261128-sdw-sdca-cascade-v1-1-a97540779103@oss.qualcomm.com>
Content-Language: en-US
From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
In-Reply-To: <20261128-sdw-sdca-cascade-v1-1-a97540779103@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 6NF6zw4KqDhk4klemSC624CM0SqSQ0un
X-Authority-Analysis: v=2.4 cv=Y/ZtIReN c=1 sm=1 tr=0 ts=6b34d2f7 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=mrNevj55zdCXFxhKOxIA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzNiBTYWx0ZWRfX7zqsTm5wAI7Z
 Tikp8HkoJpPAfCCiEjyvwHq2qbIBmG1EQfi1lP68riK09j3FCCSMDsouk/kkn/1rMAOTUCT9kR/
 kqGJeofHSHjk8feyIuO/CB0sJaKWeBs=
X-Proofpoint-ORIG-GUID: 6NF6zw4KqDhk4klemSC624CM0SqSQ0un
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzNiBTYWx0ZWRfX9GSzXLxFrG5n
 FTUAey7D4f8ehe2h6trU0prK83BiX1c+Yhpm/3m9sV3J1Ntdx/q2SW2g5R4fC50/jj3hqgBkK5X
 UlAlmJx48DryshOeGf5T58ml/z0IOVh96v1M0u2BAGPLBaKri0pWyhPSyQm5j/B1AkPlmTnVUJi
 6JJbCnPaJYbj26SXLHMPWigrvv45sM54NMsufnsk0GoPbyUAJjInJ6Eod1CUnd5CWrktQwZsgJt
 a8iKcz6uXdhMvAaT0RuxRKfiaFrOmTTG8Xot4nUwdLyoVXqRQwtIj8dWo8SiHGwWeNCBMsqQSZm
 AkMp362a1RHPP/45L3smxL6l+Yh6Unfxj3SQc1vmZc5vox3yqol0vqKiZL8Mm/ZawhxI7JGvI3I
 b+yOaOSs3ypVNoW/aUgWlWg4dZ/vz5DLIseM62rPZWBWzQJEfYNLCz9UxoC9M840GMgoPlqOfKw
 PfGpllFv8kwL2WG1QOw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 malwarescore=0 impostorscore=0 adultscore=0
 priorityscore=1501 bulkscore=0 clxscore=1015 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300036



On 11/28/2026 1:33 PM, Gopi Chandra Sekhar Reddy Kanala wrote:
> sdw_handle_slave_alerts() only reads DP0_INT, and so can only ever see
> SDCA_CASCADE, when the peripheral enumerates with a non-zero class_id.
> That is what the SDCA amendment requires, and it holds for most SDCA
> peripherals.
> 
> A peripheral that enumerates with DevId_5 == 0 has its SDCA interrupts
> left invisible to the bus driver: SDCA_CASCADE is never read, so
> slave_notify is never set from it, and if the peripheral also masks
> SCP_INT1.IMPL_DEF there is no other path to it either. Neither
> handle_nested_irq() nor .interrupt_callback() is ever reached and the
> SDCA regmap-irq handlers for its Functions never run, so interrupt
> driven features such as jack detection silently do nothing. WCD9378 is
> one such peripheral.
> 
> Fall back to sdca_data.num_functions when class_id is zero. It is
> already maintained for every SDCA peripheral: the ACPI path fills it in
> from the DisCo tables, and a peripheral with no DisCo enumeration seeds
> it from its own .probe, in both cases long before an SDCA interrupt can
> be unmasked. No new property or quirk is needed, and nothing changes
> for a peripheral that reports its class_id correctly.
> 
> Signed-off-by: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
> ---
> A follow-up ASoC series enabling jack detection on the WCD9378 SDCA
> codec depends on this at runtime; there is no build dependency and it
> will be posted separately once this is applied.
> ---
>   drivers/soundwire/bus.c | 4 ++--
>   1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/soundwire/bus.c b/drivers/soundwire/bus.c
> index aeaae5a57c89..4a88b2af7447 100644
> --- a/drivers/soundwire/bus.c
> +++ b/drivers/soundwire/bus.c
> @@ -1693,7 +1693,7 @@ static int sdw_handle_slave_alerts(struct sdw_slave *slave)
>   		goto io_err;
>   	}
>   
> -	if (slave->id.class_id) {
> +	if (slave->id.class_id || slave->sdca_data.num_functions) {

Hi Gopi,

Agreed that the gate in sdw_handle_slave_alerts() is the problem, but
this patch only covers one of the two ways the WCD9378 ships.

The same silicon is fused either SDCA-compliant or not. The
SDCA-compliant fusing - what we call compute mode - is a single
Peripheral with an SDCA topology, and is the one your patch addresses.
The other fusing, mobile mode, is not an SDCA class device and declares
no SDCA Functions to the SDCA framework, but it still reports its
interrupts through the same SCP_SDCA_Int register sets and the same DP0
cascade.

Both fusings carry the same device ID (mfg 0x0217, part 0x0110) and both
enumerate with class ID 0, so neither passes the gate on class_id.

slave->sdca_data.num_functions resolves that for the SDCA-compliant
fusing only. On the non-SDCA one it stays 0 for the life of the device:

   - sdca_lookup_functions() in sound/soc/sdca/sdca_functions.c is
     ACPI-only: the whole body (lines 28..205) sits inside
     #if IS_ENABLED(CONFIG_ACPI), with a no-op stub otherwise
     (include/sound/sdca.h:99), and it early-returns without an ACPI
     node. On DT it never populates anything.

   - On DT it is non-zero only because wcd9378_sdca_probe() seeds the
     descriptor by hand, and the non-SDCA path never calls that.

So there the cascade stays invisible to the core, .interrupt_callback()
is never called, the SCP_SDCA_Int status bits are never cleared and the
Peripheral sits in Alert. Tested on eliza-cqs-evk, which has the WCD9378
in the non-SDCA fusing: jack detection does not work at all until the
gate is passed.

Can we find a gate that covers both fusings before this goes further?

Thanks,
Ravi

>   		ret = sdw_read_no_pm(slave, SDW_DP0_INT);
>   		if (ret < 0) {
>   			dev_err(&slave->dev,
> @@ -1833,7 +1833,7 @@ static int sdw_handle_slave_alerts(struct sdw_slave *slave)
>   			goto io_err;
>   		}
>   
> -		if (slave->id.class_id) {
> +		if (slave->id.class_id || slave->sdca_data.num_functions) {
>   			ret = sdw_read_no_pm(slave, SDW_DP0_INT);
>   			if (ret < 0) {
>   				dev_err(&slave->dev,
> 
> ---
> base-commit: 909ef7a9a30fa139e69e555e3606680f5cca7726
> change-id: 20261128-sdw-sdca-cascade-8c6ab0089ffb
> 
> Best regards,
> --
> Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
> 
> 

