Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797225651;
	b=gZ5/fRXj9DdIfcXoXGWUdsizCT2ZOcNEpFLIeSGQwjTMU2dx6/SvKnpDcWS20zXCGDAa
	 2XnNzRKL1aCK55Swj+iWCN9sq7J0SdquikhmLbPCG88LrKjXmkF3LVQbQBOuAuhezRmoT
	 DuV9X4bHEN1vHu7N6SPPjNVC0xhPu+u92o50gXerQsGdmEIJn4gUqn78h6nNXwElfbkcp
	 Gn5kgkyX8+Gya5FddqmnC4QDbJZIrHaTaTAVWTclzgaIW+J8sKzwvhDhODoTIDi2OppiC
	 dEl0TMgTwRmpsKbGEScFUrti1boUx2LTi965j0ci9/RcIH5ufb6sceqDHQjiANe8k7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797225651;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=O5qYs/Uh664vDW0CY+GuuzyPDFC08JNX1l02FstVJuo=;
	b=bVAYZCcbqFOg1942V78gshr1ofDExkyzWY0mzt99ztUrUviwhdSx1y4I3gssSbH936kG
	 sqEDmSsWVa6yWTWSc6kYI3UHO3l1Kc161VLSPqcKmXeoWNnuBkacBNfDSb6TVl7YmT398
	 hVrMwKGhEQl8ZDxZMgrvE56SsbETA+GEmHlN1LP9MRLe3TgxZL2F5OG8nwGwWL5s0NOqu
	 9RFtyInIFJ9EDTf3XR17v7ywSpvBJjfw+M3xeb9qKY8aRZSskbNbPjMjCruefGJcC2mAF
	 838iG0ICSAnjk/hPxl6tEphf+/c3xa66F5EyHXKhry31MFipNLIhrMO/MY3/vrNwQ2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kWDsNtlM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sn9SsSWK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69B2D606A32E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:20:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69B2D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kWDsNtlM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sn9SsSWK
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE57IdG1946452
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:20:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	O5qYs/Uh664vDW0CY+GuuzyPDFC08JNX1l02FstVJuo=; b=kWDsNtlMr+ffHf8z
	8+jacdJL9bsHsrC7ta8GHb7mbFToaF2zTb8lfY4pf6LthEwMA/ZKEM4lrnAdPuSe
	oE/hsnbWDfpQpLVo5ABdWr8pSq57t8pesr+YE+USycdR2of/8GkgNV3WvykU4rpQ
	cKoX1b3pQK9m1eSmjAwmUeA0GE0FVE2XnPPm58PZCgNMW9sditoUMtir0MCRLXS2
	MRcwn1tOJE7WQp45dTGX9tDW2lhAyOEb6IP1gKH30lDseBXf1la3D23Dbvy736P7
	k+7FHy+6fl6SxPA1hoviSfl/Y3B0j/bkRstMYQiXfajWzdcIhytYhkmRDnwsppXn
	IN3sQQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jja1gr11h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:20:49 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f022026e60so27628465ad.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 21:20:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797225649; x=1797830449; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=O5qYs/Uh664vDW0CY+GuuzyPDFC08JNX1l02FstVJuo=;
        b=Sn9SsSWKpF+KxlHaN+HOcX6tI4oKvYug78WHGKea/zbxuTAw7CTO62od28Qi3ONWWf
         +5wCMQnsc9iAjvlqzB2GIk5Sa01afEp6TV3djOJcnm+drUMFb7I2M7HufooPE2BjPORL
         A/3dSAObw47QW62hZlSDB54mQ6qYC04mB7mMiM4+EWg4tFVHokwrf7GPBn0RGxKuuN3w
         ollJRZ3btG68WVkN17lQcSEcla48KE+TwMablKLkMxACKKdQacVYFYI7ihx23K2d9f0n
         GUzsjNA2drRyBT20GkuJr4qN4OFdiyOlCL9RTvSBhiofQf1V97wvaoSMJiWNQKFzfudw
         xAeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797225649; x=1797830449;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O5qYs/Uh664vDW0CY+GuuzyPDFC08JNX1l02FstVJuo=;
        b=aFzMKgOZ4M1yEbMfOExTxtDRzqozgUBc8DYttSietaFWYkzSl937RMF+0lvJkkX1qq
         i5VHMZW1yNLB/2UXUK9veDMAYK9c0O1002o34PgOdIRVSJJAmn4Xl9V8wwd6sNQculPJ
         DGwAetKnRPdae0M/8k5I6Z/oPvpTYumU5mi4+ipkDhB8RROWxJJBCeBIxyc8pRHNaFjK
         hn/BKAFe7J9pA1Rec4C31EFduYmlSL30j+IhJiZo69G/Ai6Ll+teull9hivtutSO5B1B
         yXLvmqKKJKXSpCG6dXnUBiGFVY0DcJX9Mw+BhJ2eABYHPzKQF/Mx0E2A5yYre8ptwVdU
         V6Pw==
X-Forwarded-Encrypted: i=1; AL+hErEppFu+M6PzoKUgudPrx5NivDNctmiVUYl4+XhOE1wSjaRsC5OZ/kjXb5c/8WUbKo5NtXtb19fEd3vjX1o=@vger.kernel.org
X-Gm-Message-State: AB4q+uENqCH1IFMW9xdBlnzS4cgP0s4d6HtYP4763yEUvP7h/Pw5YqUu
	fuXrQtbzCvoOdF1p65mt4+SuEbcebqIT6fcfCyC4+9CJ9dGFvha25XIMBtZVRQreZc6TJqaFoXz
	gmeCFtDIOBRyTHZu6CLxOucnJtB5+t7tYnXt/3IvJsA5HZRFiB7VSlyU2E953KoAlOmU=
X-Gm-Gg: AZFdTZeoekz1ETkfpoyM8cv4Tpa0aFAQ0GhnwrmmcnXJ6kM4cNWIF2YpInqmqX+QSbS
	bqhLUbSpybEyXbtHbHNr1PTAIyaUDsnCnyPBb11PX41URbvWhyV3/39EnQ4WCm7uCHE1fIzD1DE
	BoK9Vqbpf98Ffsrs2O+HKYnG3YeM4LuYXRr9kciGVT12OsQHw/oCq82ovAVYPvQgub5S6LuAQuo
	LpQfV/9kryRlfDsb8auzWXZg2B+R63XClEOVoNkjilfRtsoW6Rwk3DoKFYmqZoTjbUwOMJyOUnu
	Ur82nqtDx+m2bGr0luwJ57JRHXtdlBP1hmcgxJe+pHl9vgiaMFUw+EMVB9dlZaxbds0Pzpm1iVR
	LvMTIYxxbJoJmvqUs0dgo01j6dmIe2SbC7mV/L34wCSuqJPHwRLHZxwcdGM2vmUDnKPoJKUCWc9
	sTFjTKqsJCUUdtbqkamveHS53QNuL/ZUoo
X-Received: by 2002:a17:902:cec2:b0:2f0:a586:81da with SMTP id d9443c01a7336-2f49a175498mr40355035ad.0.1797225648540;
        Sun, 13 Dec 2026 21:20:48 -0800 (PST)
X-Received: by 2002:a17:902:cec2:b0:2f0:a586:81da with SMTP id d9443c01a7336-2f49a175498mr40354935ad.0.1797225648019;
        Sun, 13 Dec 2026 21:20:48 -0800 (PST)
Received: from [10.133.33.42] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b30788c3sm30747225ad.16.2026.12.13.21.20.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 21:20:47 -0800 (PST)
Message-ID: <2f921ac5-1ebf-4766-9c06-6c5797268f3b@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 13:20:44 +0800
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
Subject: Re: [PATCH] wifi: ath12k: don't count a vdev restart as a started
 vdev
To: Birk Skyum <birk.skyum@pm.me>, Jeff Johnson <jjohnson@kernel.org>
Cc: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath12k@lists.infradead.org,
        linux-kernel@vger.kernel.org
References: <20261020213505.31624-1-birk.skyum@pm.me>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261020213505.31624-1-birk.skyum@pm.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyMSBTYWx0ZWRfX+RHdYl14hU/L
 EjsFwLa3t/Falmq4K5ZHOi8OeaVVpNgRA5pBUnLtG9HQCljuSriJtZzhjo99xmbPk0YwyTI3Ghz
 XMCKKQsdD6wg3LyFyCSW5Sew3Ike47EI/pBIX2/i5keSblUftayDrnzPYtd7xILgO9cb7r/xuI4
 zqSGLfX1w3Y7loKDjZ84tC1BbGov0yEKV8181DRkLeJjDXdL+E3elc64YoXjCzEaOGraEBU8iVQ
 5iu1fVI3sK+uFv38LTGdMPhNcE8BAfWY7ZyI4NfYs8bm99O4wFORuBU+0n6oFOtxd2Zg0XWABkx
 ytUeFGS3F5K320nzFMb4YHR+ovIiOzXn4J2UqJWvMselzKciBcGmtL8fJ5eT/fVpHoGBzcip/iJ
 uxnpcaGMGt8Fotukc/SjXGU0+dEPLdW8tvND/CC96SehSSf5PjjCcIVtPzLx1nFqgGOS1iRdLEg
 xnfraQIkvCa7256034w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyMSBTYWx0ZWRfX51MaKiudr26w
 vKiRoQVmJjX4/HouaaqCUKJo9U4+8MZMK1nmC8O8twhWrUwrDxMI3jKvp8WYWocm0/MxNxwgguQ
 Kr0geXCc3LlRpYeiXWffnssM2Sue2Js=
X-Proofpoint-ORIG-GUID: SlBTw-DTWRFyRZyhv3LmNEItgvWtYFBQ
X-Authority-Analysis: v=2.4 cv=Z4h5j3RA c=1 sm=1 tr=0 ts=6b1f7cb1 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=HQ_hzq_KkZKmao20-ZIA:9
 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: SlBTw-DTWRFyRZyhv3LmNEItgvWtYFBQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 malwarescore=0 spamscore=0 impostorscore=0 phishscore=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140021



On 10/21/2026 5:35 AM, Birk Skyum wrote:
> ath12k_mac_vdev_start_restart() increments ar->num_started_vdevs for a
> restart as well as for a start. A restart is not paired with a stop, so
> each one leaves the count one too high until the driver is restarted.
> ath12k_mac_update_vif_chan() restarts every vdev that is up when its
> channel context changes, for example when the AP changes the bandwidth
> of the link.
> 
> Since commit 18ae7d0cdd76 ("wifi: ath12k: Avoid CPU busy-wait by
> handling VDEV_STAT and BCN_STAT"), ath12k_wmi_fw_stats_process()
> completes a WMI_REQUEST_VDEV_STAT request only after as many vdev stats
> events as there are started vdevs. With the count too high that never
> happens, so from then on every station statistics request waits the
> full 3 seconds in ath12k_mac_get_fw_stats(), with the wiphy lock held,
> and logs "time out while waiting for fw stats done".
> 
> On a Lenovo Yoga Slim 7x connected to an MLO AP, the timeouts start a
> few seconds after the AP narrows its 5 GHz link from 160 to 80 MHz and
> repeat every 3 seconds until the driver is reloaded. While they last,
> channel switches take minutes to complete, transmits fail in bursts and
> group rekeys end in a deauthentication.
> 
> Count only vdev starts, as ath11k does.
> 
> With this change the Yoga went through the AP's next switch of that
> link, from channel 128 to channel 36 at 80 MHz, without a single
> timeout, and the switch completed in under two seconds.
> 
> Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3
> 
> Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")

there was an upstream report of the same issue and I had suggested the same change. So
maybe we should add Closes: or Link: for it?

https://lore.kernel.org/all/CACfdPNH1Hgz70gYNRFBupxzjpOyBAVBPdxF+f_OLRUwMwXmXFg@mail.gmail.com/

> Signed-off-by: Birk Skyum <birk.skyum@pm.me>

anyway:

Reviewed-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>

> ---
>  drivers/net/wireless/ath/ath12k/mac.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
> index 01f8c65..1b46723 100644
> --- a/drivers/net/wireless/ath/ath12k/mac.c
> +++ b/drivers/net/wireless/ath/ath12k/mac.c
> @@ -11472,7 +11472,8 @@ ath12k_mac_vdev_start_restart(struct ath12k_link_vif *arvif,
>  						   &arvif->reg_tpc_info);
>  	}
>  
> -	ar->num_started_vdevs++;
> +	if (!restart)
> +		ar->num_started_vdevs++;
>  	ath12k_dbg(ab, ATH12K_DBG_MAC,  "vdev %pM started, vdev_id %d\n",
>  		   ahvif->vif->addr, arvif->vdev_id);
>  
> base-commit: cd026e68fdbf88b9cc522b76c7a9d92c9a41f709

