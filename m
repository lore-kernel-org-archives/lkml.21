Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269108;
	b=Mo7Qmi/OrlZdScrlsZOhhekqvv4UbDHYXfqAeexO8DS/t1SJyoxZiKwXM2tagxx9NuCN
	 DGtbOSZmaPncZp3VbMZPGquP09mp7+fgRkTatIts8VS4/nF7fMHoGnfGbNKH/mbPrzo+c
	 uDgc3UR/tz1ZpvYU/1nOWjVRHybxjd8haWTY7Auwp/Vj2j8hGJ0H0uXDCE5LaCTM2EL/m
	 s4POFwPyn/KYKUQwm1Fu/MVKP4pz/ScPwKYVWVMDaC5fpzDQ5aAbbNDiAAuPeQV601fWV
	 FTsyXKQ7grPupQm6ihRI8XJRrU6QTmx5DQcEd3yulPFIFiteAo93Tef5gN+GnnCO3hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269108;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IArrnqYxT6apyjFzewDvFWUxseaqHD8GahMbngLXOgU=;
	b=uuqJaU24fsaA4UC6/9VZ7hm11qtBlDTDpV3+S5Phs0LcqgzqL/aQ8KmbDX1ftll+GvNh
	 Bgj6OkWDLn3LM885CoxrbhRKOKBePfUawTcrsKkTSljEUBxTe5+0wfdznepQCuzhY5dHz
	 NnZy8jKrWW1xbOt6/2ugGQTa5B4qRMWky5TDTlcHi9hFDMy+Zm4lqSepiut0kD4KNEcbM
	 bU7KE6+9foeJfd55JakG0rpNNAx27WseDX+/aKHX7r50Hukma+CIWpgFHJpbedKz4mh22
	 C7Zi5vX2Us69Rku7Yb4ML5ElXPbfP91K0Wmc6ys2N/qUSNNV8i8rEe24EYY5WPwb5Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=COTf5ECX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KtRawRXD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60211606A334
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:25:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60211606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=COTf5ECX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KtRawRXD
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGBSeT3451221
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:25:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IArrnqYxT6apyjFzewDvFWUxseaqHD8GahMbngLXOgU=; b=COTf5ECXmOiStK0S
	P36WEJak7UX4Op+fX1PCpij10HI53/i3UuNFy2Lhc8jAKsF+TExoHvTRrvZz34pe
	RwzaGMTEUkeu0+zRzZUmCPiM4a2Ptee2CCnTV1a1kpU03a1507JOK06g4GeiR3uV
	OOv3UdsDQOf8AsymKiPaKZpJYGmH4+Vt9GCa2dUMLe+bRpbpeSJNL05iE/AdOLTo
	xFjQbEE4IzJEoTZl7CB1Q0XZiXyHuTGF6h4RRHGwhfAP9inHvqA1F1cJW/eHu5Nd
	R6RZz3LqT4ZWhNjyo/6IXy+t75ucEKN07Lw0f293JYsbUfi3qGWvV7sChct+egY9
	mFxhzA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjgtfh7jm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:25:07 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b539019e1aso2980772a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:25:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797269106; x=1797873906; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IArrnqYxT6apyjFzewDvFWUxseaqHD8GahMbngLXOgU=;
        b=KtRawRXDYLbo09xXG+o1otUeyc8KC2O803b4fqieQ/jZuSPieP0u8xuM4/do6prJMT
         VcosZ5Rof+ciG3JfG5wGNvfTyWoNCQtJi76ODTMrDWNMcPhqFzX1ediCeHcg0FgAla4A
         Id/D8D3/HFcUMjqVNLkhNtJ5cgMqoX/P7jDaK0cJ3WYEF/uviOQa3yPgWjnGC/R/7Ap0
         Y0uoICRgbHI4aMtBPJsoX1tYn3Swuxcm+twRGJPtpR97LZ6ECDZkIbuKG+Xzmo06pFIH
         5F9RtkZusB8M3ptNZdvuHAbkRLqC7f0EACl5DDf+d3gNa7PXAzcaLCdOp8WhKO9FPFiq
         bnPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269106; x=1797873906;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IArrnqYxT6apyjFzewDvFWUxseaqHD8GahMbngLXOgU=;
        b=OM4u0w/I2isXhgdMGBxBDtb2hxsHEQSjlr0BB5X3Kq27nfrpVlRct9JcK2rbBBX6SD
         88RyjcsfHp2M+JcJC2ALC7l4RUv9vg9kn2bloHID/XmS0/DcafxVLM788BeEYfXsixy9
         QJymRiIHAK939lLLMfCZJXRkKB/+SMXHvHF7CcmTK5bgg+XAMEJmX1YBpIPnxvUmeSJe
         6x7JJOilWLgKXnDEaw83ajZv8cDIt8KFnM6DXglfuC6V1CqxGMBJ6V90yLrThVG9ESWP
         xIV8r8CIMi/CmmaK/p1UjtH8KAJq0Waj/Sn/5UWNZjCGJMFWJl+n7r4OuBU1r4ZGnw6J
         vb8g==
X-Forwarded-Encrypted: i=1; AL+hErFhvP2rgbvJnSX67dqmgJQuq8c5SzbIqhYRquj5QClRKKDa6gdGnrckymvhmTsmLYfjQDW1yRWoGpLdxWk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFeGjy+eiEurYODj4cPgf4T0VprF387CJXr2+1m+aNnujTUrMNb
	Oe5uEP8lvX+EujWyW7EKRp3OCfFhT9yskbuZpAuA4TIgfPklTS+xnnccF33OoVf/QXwf8CaI+V8
	XxOsZ2A6kl7buRVqHJXTW4cCCc0JQ1yMc1utLHeBk/9tPcbbVd6EUXhZpSGLXAwlL6+Q=
X-Gm-Gg: AZFdTZd6SzvbPZ8JRIGATCGhRQm5RWr75SKhChx6wwohpZi1jqApCmRmhJ/59jIw9Mg
	G4JPifxATtBIG/INSjZwS0z043MAC5Ri/7fyB20j+f3emdqWh5IOqJccyREl/LTepC7lLoVEDRD
	c7Y9PPOEVQBnlm7llMyunXSPplsecDhxI20e0xdKL9BAHmGfUKHt2BDpSrou75hIUG9VXaovbaL
	z7gTIKPp+OBFAAIkSxev9WmcVuqINADL46UjlXQk87iFi3E7/4zfi0nXznR0kb3uCQeOaENG7MQ
	8j1/hY0mgT7sYdfkByT3e2Vnl+12XOeQi+XviM4zhEIzEzz34Hg50+qVWZTF9v7quZISa/kw495
	G65OCWlqonyTgHGOUFXNWb8zzhy1xX1cei524mZU9jRsfKje+ljkAsWZZxteHAu1XgHPWPP99P4
	fyNqaVdR34/p6TqN9kow/IgFC0MYA=
X-Received: by 2002:a17:90a:1096:b0:3b8:a67f:995e with SMTP id 98e67ed59e1d1-3b8e9d2c24bmr3898596a91.1.1797269105979;
        Mon, 14 Dec 2026 09:25:05 -0800 (PST)
X-Received: by 2002:a17:90a:1096:b0:3b8:a67f:995e with SMTP id 98e67ed59e1d1-3b8e9d2c24bmr3898575a91.1.1797269105329;
        Mon, 14 Dec 2026 09:25:05 -0800 (PST)
Received: from [192.168.11.102] ([124.123.81.254])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b5ed30csm932270a91.7.2026.12.14.09.25.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 09:25:04 -0800 (PST)
Message-ID: <15b0928c-aab9-44e8-8c74-88120ad7b388@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 22:54:59 +0530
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
Cc: Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath12k@lists.infradead.org,
        linux-kernel@vger.kernel.org
References: <20261020213505.31624-1-birk.skyum@pm.me>
From: Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261020213505.31624-1-birk.skyum@pm.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: S4E9KBxXMTvtRdNS0lGLXzle1yVxGrNE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2OSBTYWx0ZWRfX32gvdyNFrxlO
 fD33oCTsiSubpYvzqWonNL9BMPmlyTQxSI+UKNUDwKTx8alrFzIJw+SFl9fu43jO3PqnuSUM61x
 2OtgjEEBjiIlTip2WP0FFeJoxTknJr52KofBwZOPBhYDQBVNv6QvrQtiepjx6Jmq/252T+NlzWW
 2gxUhj+xYPwCvMiajcCP1bntijdzImii4Whtj5S1Xme9+j7b+sS/Qisr3YaWcuSNlSXeKc4jAH7
 eyjWhWmT/9qOMZX7Mfxgl09yXeaEhiyNnPhk9nqRGRik1A3l9F2H4q5/N/iLqoQ9AtnGV9/eOyV
 olPb/3CEJ2pnwrxcJSALR5AU1URMA5fFqNrNXOdWFWqBGmgIp+B7Y6BFhTIMJZxDhC/YB55/4UV
 75+kRntWvT+XTGwjkRzUuteooueUdi4nb9Ls8iqcmGsisQnjmN3ikxJJC/QqLA/MGXtklgy2pch
 difmqWuPX9BqbsZBMKg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2OSBTYWx0ZWRfXxEny/TP9tx4l
 um0bjnqy1C2selDQsWQ30asOI30rE2qgB9q2Ajskgqvjjgxk252Fp3HAg+ILd4qinkmSWxoO2pd
 O2YMQStPuGLM0Ra075DW1D7xdoOTnpE=
X-Authority-Analysis: v=2.4 cv=e+GT2qp/ c=1 sm=1 tr=0 ts=6b202673 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=WcLwt0pvHDAIUQ3iVSLIEw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=UPJr3-ETp5g8qtFvVwUA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: S4E9KBxXMTvtRdNS0lGLXzle1yVxGrNE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140069

On 10/21/2026 3:05 AM, Birk Skyum wrote:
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
> Signed-off-by: Birk Skyum <birk.skyum@pm.me>
> ---
>   drivers/net/wireless/ath/ath12k/mac.c | 3 ++-
>   1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
> index 01f8c65..1b46723 100644
> --- a/drivers/net/wireless/ath/ath12k/mac.c
> +++ b/drivers/net/wireless/ath/ath12k/mac.c
> @@ -11472,7 +11472,8 @@ ath12k_mac_vdev_start_restart(struct ath12k_link_vif *arvif,
>   						   &arvif->reg_tpc_info);
>   	}
>   
> -	ar->num_started_vdevs++;
> +	if (!restart)
> +		ar->num_started_vdevs++;
>   	ath12k_dbg(ab, ATH12K_DBG_MAC,  "vdev %pM started, vdev_id %d\n",
>   		   ahvif->vif->addr, arvif->vdev_id);
>   
> base-commit: cd026e68fdbf88b9cc522b76c7a9d92c9a41f709


Reviewed-by: Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>
