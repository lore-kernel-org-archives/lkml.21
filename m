Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109475;
	b=ic3cMrFPoSSzkEpYO0U7QkQ368mSXfT7inxP2lLifmeqLs8Ie0nTasqqhBGRpbfHcCuP
	 0dzMN5/TkAQXecSIJo04xVjTy2z+PgCWeydYAsro208I49vb1pqvpmbDcaJp0QNDtxFre
	 6oEqcLs4xw82dF6nFPR12ft2emLmZLm3ZxdjGSkRXySR78jkeSeRfOL4ytpE2jW43Lj2V
	 O16xirMSRQr3YErxGrwaZsbvRaWM+esmHUkdqW60wjcHcP5idcMYYaqe4uzf5kTXWvRMf
	 tctXThPl2fGcjoYGiS2KHOkdb07jozDGIIldlZcTwc2YWzYNQ9HUpI/3xzLPuRaEw6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109475;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RDKkFfa6Fks8FfmOpI1g11CdikgQ2lAHiNqfMzQIz8o=;
	b=pZZkqSJ5jnGpMnCquQpFe5CTlTaWKKDEHVSPkQMs0ag1t7tSdGQYIuq/E/jFQ7Ib52c8
	 5pvqNYSCllZbpAgt5XqvqiyFdDXcsq8JE9Lpl4HAjngrKjAzLYRlBHYcD+8vTEV0tB09G
	 uAp6fLQCe0PPLtnhpKE8zneKNAIS7gFLtiNmuNctqb951cUA4Vst76/Tg9hjJn/QPKkOy
	 KJcdja8bRohDBZK6GzTwhed6kpnpCJjS8lXVi0TqxwKd9hic3dN6I6e/V/2DpKIiWjamI
	 6THhpZPNZzNQhLvv8QhcpjnOxTjSh/Xy9kK/yc3ykxp2815k0dEVtS0kLZXdhwqhKoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DDCB0h4J;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X4alYiUH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A06D606A683
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 07:17:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A06D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DDCB0h4J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X4alYiUH
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B13xwgh4157282
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 07:17:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RDKkFfa6Fks8FfmOpI1g11CdikgQ2lAHiNqfMzQIz8o=; b=DDCB0h4JFLIHBu34
	RGgzpLdYqvn33AiXWBg8rZwZO4u0D1fUOLM+dMJ62bHytHRQ2ukR7hmgQj6OGAqN
	8bMmBXCm8aUL3UBkOLW89SfIgFRvF6aAJFATmUqqk/G11T6knarW2a6wn6veJf4I
	s7F+uWdr6wZotDG5R8M4FgWaCP2snjCfWzjnp2yB3e1lqIuOfY3+DrlbFpynRwTH
	+z8M0moGFB08e5Qp1Wc6b5d397X9aNkO8BkrPQ5wIynPwGUkjJO13dd70fpu4YaV
	FQChYl9dMEA2nUzjaw330Cl2TJ6OMFnSeqdYoQSrOjdwTrarlTPtMNFaBcV0G/c1
	I2+pYQ==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts0pvg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 07:17:50 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5a36efd01so601883c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 23:17:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796109470; x=1796714270; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RDKkFfa6Fks8FfmOpI1g11CdikgQ2lAHiNqfMzQIz8o=;
        b=X4alYiUH837EE8gSkPW11HiiTrfeWur5xXURfsriAQjNPd28ZyuVUIQTaIRwALc04f
         Zg/TgaCmGlN5B1J74iXpYZcR43o8QKfRNC8J9DWhNqz0xxDliCvBxTLrXxh3y0DNMmZG
         Z7dyiho/yAuWtMu3S6ucTlQkYbhksgdy7xoM3UpjgTi9jcwgKslNE+XSMQHH3sYu5Flc
         TgiZF7ppNOSVYGJsnw1K+hJWeSZihtbSanQMnTtTjsnGn0QkBpaVUCXpDeNehJk3yHdp
         tf9Z8RxLR6KjIQQCHAQD1xxp5W3xRksGKy7MRkx3PoVExnzRZ4/kFNTl0TebuY9K2zra
         8RIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796109470; x=1796714270;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RDKkFfa6Fks8FfmOpI1g11CdikgQ2lAHiNqfMzQIz8o=;
        b=m8/jWbpr8eKTyESZjIFBVQgwmG1JlDnGDChaMdkOsdUgPCRZY29L2yDnE9f4hMwi+r
         /8WOzT+DkhKDwUwMD7lp9bKuoK8lHwyPMLZQ2xT0OF8MYZrwD+f+P7gluLeKZGthMWOb
         2DKSU+257OmOtaD7AWZkf1yW3fRZuHVU3Ke88dT3QhoVuk063MuwMj1vd1q8T/lcPvUK
         zNqtZctTjPHFuvYJQo9bCNACH0kCJfqeaiC3Xu1Oea52aadcnFVPNfov96UMK4Torepm
         uDAdlaZyM7jY+0uPMMP+HBUVdCLWmi8Kq/aTgaU8sR5hk72sqk1SsTRhZgW8k455w/2B
         Kq3Q==
X-Forwarded-Encrypted: i=1; AL+hErHzmC/WqD2bbh3P69fMc0TyPmb0G/a5L9uSRMH6gTnqNAcCwkFBXy0je4ww9SjaiI5B19s9e0kblgBMRAw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/GKeOVn6Q6X99M0y7eyILaxLmAqUlJDfe46sKI+Nm8w7XEnNkI
	izU2eADfZYrJoWrqUGMhGJMPa2R4YoIh3t2yplj2FhpeFuUCfgui1geSV+Dd5pLEy44yPjQDMqk
	6IJaQiqXtSTKREkKiH7proZLe4DrrH/hNXxsdto1NTMLfg/KYqPJF6n2ouHxA6YySF88=
X-Gm-Gg: AZFdTZcjsjZLnIoBm1WDUGyAxc9QXk7r34ks1UJUcM8JaovrpEB49UlWRjK5y8agSZQ
	roIoUgMFyHONwN/9lb/x94jjz+JsnkwSPSLKk1k8OxCA/CUfhbyHdOveuFWL6S5Pjfw9V38oGM5
	4BOyoau/btY+k7rb5hwdZGXlZXg8Td4nZ/4fadwQTm7WRj1ni+HLVBoQ0QYsnSv/kv2s3J4+MNI
	x5aslKVP9k0zzzkO7E9t8xgq1wBT8J8cEgrMTYo0jMnRMDCfsSksYqEqI7EEgdqJU7Bk3k0+oFE
	zEHI+Q8mpxS01ZBEBk5b9q/l2RcjxvXzd1xZIT7np5svbBMH0bBKPeBq9kGL2Jvfc38iojnz26V
	+Zkj77nl6k6qB5BnxlDbEQyEKwSGLgUAclPfiXoL6VvMal0guZcMk09/9PNHMizJtkczN2fqkU5
	XpcXjeBqfTVKNt
X-Received: by 2002:a05:7022:1187:b0:1b5:31e4:9970 with SMTP id a92af1059eb24-1b55689ee2dmr36017556c88.8.1796109469838;
        Mon, 30 Nov 2026 23:17:49 -0800 (PST)
X-Received: by 2002:a05:7022:1187:b0:1b5:31e4:9970 with SMTP id a92af1059eb24-1b55689ee2dmr36017531c88.8.1796109469153;
        Mon, 30 Nov 2026 23:17:49 -0800 (PST)
Received: from [10.152.199.23] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b562a82b3fsm102320444c88.5.2026.11.30.23.17.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 23:17:48 -0800 (PST)
Message-ID: <fa6b2873-8a2a-4ccb-9af1-f2d7241830ec@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 12:47:42 +0530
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
Subject: Re: [PATCH ath-current v2] wifi: ath12k: report TX status for
 broadcast and multicast frames
To: Vitor Soares <ivitro@gmail.com>, Jeff Johnson <jjohnson@kernel.org>
Cc: Vitor Soares <vitor.soares@toradex.com>, linux-wireless@vger.kernel.org,
        ath12k@lists.infradead.org, linux-kernel@vger.kernel.org,
        Nithyanantham Paramasivam <nithyanantham.paramasivam@oss.qualcomm.com>,
        Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
        stable@vger.kernel.org
References: <20261126175323.2390231-2-ivitro@gmail.com>
From: Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261126175323.2390231-2-ivitro@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyOCBTYWx0ZWRfXxtdxHCZe/BuY
 Hr+9VyBK3HvqpsxKwcz1cP5EcGygzMvwxziySCPWdIzmMHyBdBJHZjSrjNkhXHIVblwcSorFpL7
 Mopy9eYtknFrCQzFsV72jPmPU+grtxkpl7u2yt05+xr4gV8OYVbIKlZuLkvC1m2PUppmn3lr1Gw
 /UfWtrcUOAtezX1BLrn0jlAPTN7SrEBSMwzl80u3uAF95HP+oBUWsfgYc5lawiQEteRzQMqk/sn
 Rtf/LJbPLzvZJFZSZXwCkG2GjClY45aqLPoF66yDs9kt4V16Tmj24XUKeybkZqQ2Tw3pHbujSTI
 TvBHJ3w2Cjpt0pIFuE638hTULr7KOTDF1ZQtAhy4K7Zv3sa+ASAdbuWZdjjAarAtEwVTWA0x8c9
 y/KlW1TpMv9+ostBqkeo6ZxuxEQwmjHi9Y14d77UFs+zuB1zpya3uH6cmx1hmEsmq1DAgtFS/2t
 VEDscToiwRBbImvqQfw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyOCBTYWx0ZWRfX30HoC8skki+A
 fO8qY91OALCGc1RifBXFwj1seJq3E03U5hCPavMKHn7qkeMt62K+bUkPvSU05s0MaIXMStSRDNS
 pCjRhBTQ6wj3YZS3eEBjLsPlu67hjlo=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0e749e cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=m8ToADvmAAAA:8 a=5RRWBY4WAAAA:8
 a=EUspDBNiAAAA:8 a=PW8u2qXgVoQ20tUWj1QA:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22 a=kCrBFHLFDAq2jDEeoMj9:22 a=drtMOSl5Q_Tsf-UZi3mY:22
X-Proofpoint-ORIG-GUID: A2CrLTkv34HlIfIew9tg5BFwCYhWRE6x
X-Proofpoint-GUID: A2CrLTkv34HlIfIew9tg5BFwCYhWRE6x
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010028

On 11/26/2026 11:23 PM, Vitor Soares wrote:
> From: Vitor Soares <vitor.soares@toradex.com>
> 
> In AP mode, once a station is associated, broadcast and multicast frames
> sent by the AP log:
> 
>    ath12k_wifi7_pci 0003:01:00.0: dp_tx: failed to find the peer with peer_id 2
> 
> These frames complete against the AP's own peer. That peer has no
> station, and since commit 981050b918fc ("wifi: ath12k: Fix TX status
> reporting to mac80211 when offload is enabled") a missing station is
> treated as a missing peer: the frame is dropped and an error is logged.
> Before that commit, the TX status of these frames was reported without a
> station.
> 
> Report the TX status without a station when the peer has none, and add
> rate information only when a station is present. Only drop the frame
> when the peer is not found.
> 
> Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3
> 
> Fixes: 981050b918fc ("wifi: ath12k: Fix TX status reporting to mac80211 when offload is enabled")
> Cc: stable@vger.kernel.org
> Signed-off-by: Vitor Soares <vitor.soares@toradex.com>
> ---
> Changes in v2:
> - Keep ath12k_err() for the peer-not-found case (Rameshkumar)
> - Link to v1: https://lore.kernel.org/all/20261116230250.369383-2-ivitro@gmail.com/
> 
> This conflicts with c752394249f8 ("wifi: ath12k: store station pointer
> only in dp_peer") in ath-next; the resolution uses
> ath12k_dp_link_peer_get_sta(peer) in place of peer->sta.
> ---
>   drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c | 21 +++++++++++--------
>   1 file changed, 12 insertions(+), 9 deletions(-)
> 
> diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
> index 41abf1865702..3c2a008ba185 100644
> --- a/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
> +++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
> @@ -856,7 +856,7 @@ static void ath12k_wifi7_dp_tx_complete_msdu(struct ath12k_pdev_dp *dp_pdev,
>   	ath12k_wifi7_dp_tx_update_txcompl(dp_pdev, ts);
>   
>   	peer = ath12k_dp_link_peer_find_by_peerid(dp_pdev, ts->peer_id);
> -	if (!peer || !peer->sta) {
> +	if (!peer) {
>   		ath12k_err(ab,
>   			   "dp_tx: failed to find the peer with peer_id %d\n",
>   			   ts->peer_id);
> @@ -864,16 +864,19 @@ static void ath12k_wifi7_dp_tx_complete_msdu(struct ath12k_pdev_dp *dp_pdev,
>   		goto exit;
>   	}
>   
> -	status.sta = peer->sta;
> -	status.info = info;
> -	status.skb = msdu;
> -	rate = peer->last_txrate;
> +	if (peer->sta) {
> +		status.sta = peer->sta;
> +		rate = peer->last_txrate;
>   
> -	status_rate.rate_idx = rate;
> -	status_rate.try_count = 1;
> +		status_rate.rate_idx = rate;
> +		status_rate.try_count = 1;
>   
> -	status.rates = &status_rate;
> -	status.n_rates = 1;
> +		status.rates = &status_rate;
> +		status.n_rates = 1;
> +	}
> +
> +	status.info = info;
> +	status.skb = msdu;
>   	ieee80211_tx_status_ext(ath12k_pdev_dp_to_hw(dp_pdev), &status);
>   
>   exit:


Reviewed-by: Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>
