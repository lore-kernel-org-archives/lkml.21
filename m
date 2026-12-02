Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796205318;
	b=YiVhv2k9APY5dnN/fxbzt7v+qHpp6Y3ru01QP4VaCPreWSpE5wB6WvmMh5njNiqg81so
	 EYDwc/AbnFjIY7L/PKHDGmyVdS6apFC4oErBi1pg9w2Ka1EBIHBP09SmSFWJo7GxDdGPW
	 TCXyVUE62Z/Y6mHtYtSka/loFbQUaDN3NuALJSgZ2uVrT4vlYoz/JXmNxSa6q5MG/RKPj
	 eyvMmHnWQcSsCPMTjECIpdf1cA1lwfI2DJKQHhwJ2j+91Su6e4dWXjk2hx5vQZXrzQh7e
	 4cMJ/JSL+uHHdjjH2SYGRKgN2gc/cCpicaHh5uIfl5dQ1YcZ3I6dt/BnYinx8N724+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205318;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HxhmJbf1QbF2AqNkZFyAtYBbWOBoJ977XsurPJXIli8=;
	b=J8Guzkhb1irMVOhTa+/f7I/uS3kLcVsWGb0ul/FiDVqXZwE5NAZ22cBFrReL0ollg1g0
	 44RlnpxP+n8X0g0qoUMBWtNv8IZKvNkomDb+6m2WkyCRMN1LgNI8HCdyFY4e38ToDKkIw
	 UX3E/cl+vekmuRUg9eucP71tr5HQHDLHDkfufZmrs5uMq2WX1aJfGRwk+X5x4F5/M6+Kv
	 D6xtD2WA7Z0wARN+SSl6J+nKtTsVqJ+rY1MGSa9krM9neLoHgnMZNl5b0ksm6SUKSDTQ3
	 N9qjy5JkOBDVpude3lgqSEXY4Sr7kkf5fqWVGUz7pO4xAu7Rk3baUOxgsUpmjt/O68w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GjOHveFT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AfCi9q63;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58E4F606A327
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:55:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58E4F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GjOHveFT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AfCi9q63
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p5pq2201517
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 09:55:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HxhmJbf1QbF2AqNkZFyAtYBbWOBoJ977XsurPJXIli8=; b=GjOHveFTZGNd8YL4
	wRR1mAkT4rjTa4xMDPBfKSMgcg63ootrpDpEhLOwsPIxUd6UJppFLwB91oktcZ7z
	/P1s293c78MMV2SyWuu7TSymYFQp39yjMSAM766xJ43AYd1w6q+Os9COw1l2P3vW
	LuKvXmOM74CfK2r9CeAUguGf/PC1RXpQYq3zvgN0QCI1DvBMBVV0UTw+p8Re9fsx
	ZaVeD9Uj7gn4z57CRgtAeZV6jC0Y9riWnYqYpkJZarji0qIllLqbnkYu+HgseO+h
	wfBcBTnNgpT38qYwFf1UsudophbNvw9pvMhHiBY/f82czTnnXtHg7uiRgVUCGHtQ
	ZR2Xuw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja7v3j6mf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 09:55:17 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f32050e72so2820418785a.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 01:55:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796205317; cv=none;
        d=google.com; s=arc-20260327;
        b=LmGlq6Y0XqZIEL1z4XcxMVBmmLETIy6qp/Wg60Q5yv1kWCKLH0vCHPOdHan3hVo2Pf
         lUqaETihrep/p++auNI4XOaJjkAvlpPfWJSX9P4p+uzWXHHojCij4nnQPDWcscATnqj6
         zJD58UC8pWVI5+sZn+tFrLMDh1tHZ4o7r5kynwqdBN52NO5lu3rniNOiCu2ZflcLPrct
         64EKoQUXwb1nat7DMm9EUCKkaV4kbnp0wxodAyTSWoqiJbXgtfxXYxpvToUYKpbbbh+3
         D67bKZmbj6EIuIxV4xyOFe/7dsCWqQD2cr0f5T7PIr4xciikF6fkdcQsv+QHjLBa7TMd
         qSeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HxhmJbf1QbF2AqNkZFyAtYBbWOBoJ977XsurPJXIli8=;
        fh=CWnWXMN0qcHoGW/Dd8vLVSH+lAiRchPlyqRBkt5Wh3c=;
        b=jLcyqXrTxTI33Ha9N9XpXLhsfTJyIaGDPzAm+qhWX1WCadZFMcMFNeMKCOkOL3PxEf
         XIj2lvjQ8Lpsudbt/xCM2XqdinsPB7RynoVTJ5/VX8gWw4jhkHAoeXNou09bDLotXADw
         Q+JIJHtqTqanx6m9JLBMPUlk+qQiO8x+bUp6ZDnGh2cjHXYSI8Twjj1wwQQyFFyTnV+S
         Hw1Izqb3pOBWtwSmVysjtu32v0uk/mpgRlYjZVU17yeEJN678wiubpmEDixo9yQmuGxp
         Fc0vEEvt6d/UuTIXK+y7Os1fncHd7n66WJfSy3JRn0mVb0aX9d2HyR4HejneL10TQy54
         xFzg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205317; x=1796810117; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HxhmJbf1QbF2AqNkZFyAtYBbWOBoJ977XsurPJXIli8=;
        b=AfCi9q63rk0h8oUOsl+/mFbYA32LRxlYq0lk1l3KexLq/p6PLUCUCpMyXlFqctwC4o
         i9woww0O+vYwavCNy8pqftt5fiPsihwav0pLunqmtwQU6KOhDx2U4YDUtJlYFI5LIi78
         tOfYxRm8U7bWA/N0a9lXpMoLYTJUe1qNJIAlONwROPJI0EvhCjT1/Sk9oZNHsjaVL5v/
         S6iCPvSuisIaL3+opfszKNTgjSbHqsMBTnCXF8fla3Er7yFZzhmw7aLxOE6DwB4jQcTf
         drokL6a9ITaYtqpzZXEMtnGnIjEXL3x+vRBSuGeruBrTsz9rZT07Wa7FFQAMd2qVz4TN
         M46A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205317; x=1796810117;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HxhmJbf1QbF2AqNkZFyAtYBbWOBoJ977XsurPJXIli8=;
        b=V+UYYfx4evNeALs0Jo1NWLzzoRVw4+5RL/IzaNmHKbjDAa1u1qCIEOzHovT0n9UC0I
         iCEMFeMcBee2t9ko5pVoUMVlbhvSQH8bzTkaakRDJ68ZzLFOR0hFHqZSCvb/hxerHG5N
         RtX9YMIkKjIjm4DklkjgXpC/VaxgH7XAoR11GSP437sEmepED92a8rhC8eKoXBb+LPFH
         HPSHyrpNhf7Tn/I4VHFx0oo6z651EjBba5QOU6mLRdXtGq2fAh7UUZQ3PrKHIrYgmugf
         amlHTJTCh6/3/q/R+a83gg0ORN5E8HAnIp7ZcibAn2Sf1/XCmHFYw9xX5yqMMuZJnG5e
         mUZw==
X-Forwarded-Encrypted: i=1; AL+hErF1eEfFrOkKzfSNZobrN6nf7+Two+o/EUfTCzE1vocum8HxrrTY8mgpjYM/AucGv0j368ifC+6N8+kWUTE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ru5shsknetKj62Zfo+tjzuUC3FjF9TF2QrDgckbkUP0QPkEXi
	q5D7Ob20vmjXOre/esyHsy5xeDQ5zIK5cbshhfDjv/C4y71BhK3dRAEiktMN3Zd6amjQm+rn5xf
	jQcSzuhHu0wjjFHXkpV+NwIB7BHuaXQtfIA+ZWsYqQ5SpeACV36fdxJLCW9MW1zmZ6pY/Dh5gmM
	HIHSGF3yaKVT6hrHHRmrqlzew1+9knlYzBsf1K0OUETA==
X-Gm-Gg: AZFdTZeZrAlaBP2EzBZp7nRgpJYI5ZImlOopyknZagGsS25j2PG9diK677dBSqOcMRn
	zbwaLCDzk0XKR4VZ4Zox333J/mQ4AUmVbxO4+OW6GIv+XLMBoGd+6C12ZOUBVjIjXGdRYtkG4ni
	AP81tEfKagnweHhASXLWJCnOiA+lJSEHrF6Szf1CMFXPiaHKrIwfPZTTRpmtFVf2cnlsMD4ryrb
	Eq+dpjIz9eUcTp2PfoEFIZ9POO8bnd7VrsneOGdPf7yVe1onYMy24BEWJUss5/AO1tGRKQ1JVU=
X-Received: by 2002:a05:620a:1301:b0:949:70c1:12fa with SMTP id af79cd13be357-949bab48b78mr7191485085a.72.1796205316397;
        Wed, 02 Dec 2026 01:55:16 -0800 (PST)
X-Received: by 2002:a05:620a:1301:b0:949:70c1:12fa with SMTP id
 af79cd13be357-949bab48b78mr7191482685a.72.1796205315926; Wed, 02 Dec 2026
 01:55:15 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com> <20261201-recovery-v4-v5-4-f980968eec16@oss.qualcomm.com>
In-Reply-To: <20261201-recovery-v4-v5-4-f980968eec16@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 10:55:05 +0100
X-Gm-Features: Aa3M54ox2Xhr667xuwFl09e0x1CbHrZYsIGpQP6L4GsYMx8PoVP70rswNKWxYLA
Message-ID: <CAFEp6-0a7OZqynvqFJHb7mFWJLFr+-p5vX3ecJO325EqEpmF_A@mail.gmail.com>
Subject: Re: [PATCH ath-next v5 04/12] wifi: ath10k: wake blocked waiters when
 entering WEDGED state
To: Kang Yang <kang.yang@oss.qualcomm.com>
Cc: Jeff Johnson <jjohnson@kernel.org>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=WJ7qzXsR c=1 sm=1 tr=0 ts=6b0feb05 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8 a=a4m5kgtdxY4tjFFkCegA:9
 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: 62-xchiivvxJNabppNmbxQda1oKwCu_T
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX+auac/LUr2Rf
 8zii9HsI8lu6QSJAkuc6ArB545Z0UG4nguiWuAVsrq0ugaHg+TFgkfKs+juLLqtAmXxJIRK5pk2
 8jsg5MLRQqyHeVxbxb2qhydd52II0gE=
X-Proofpoint-ORIG-GUID: 62-xchiivvxJNabppNmbxQda1oKwCu_T
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX+/x8KJf6O8tK
 nCVrCUdBDiIcXJqqi3ZOcrnhifvCRx/T65XxglkkWah03Eo62ewDXLbbI3w1hOzkH75bThtXLcU
 VlN+l/BaVbNXt+V3pMHyEFSaTeGKGeZeBjzpPxgt6ytQey9gC4YMtR1q+0qcHH1/EfAtOYU2mOt
 Yp+A05oNbdwQPdfrU2DFiR8gNhUsIMwRDVFeUMoU3PEgBz97DSGJBoiVEiAZ7ZK4VgZdmFTYIMa
 puURFqMKKni+7B3bDsEbn5xsJximMInEumwrDJQceVnRFhdTRr48761F1YpKiZJkNHvNmaZJMeD
 Qklbr3TYl80QwfX6gnegBIj9jC1G3UNVHByPE9vcrHr3FOm/gXV+I6SyeuRfIn8ApH2EVoDd4UV
 EBbwsQGwOhRufV0X71l+AFQp5kSYUHjA8GlW1OTrLvxOfa4gGpNDfO4XN1JWVB/cyk7xRRZiXrS
 T4DlRZ5pN2OaYRbSLmw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 spamscore=0 phishscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039

On Wed, Dec 2, 2026 at 7:09=E2=80=AFAM Kang Yang <kang.yang@oss.qualcomm.co=
m> wrote:
>
> Commit c256a94d1b1b ("wifi: ath10k: shutdown driver when
> hardware is unreliable") added a fail-count based transition
> to ATH10K_STATE_WEDGED after repeated recovery failures.
>
> When recovery starts, ath10k_core_restart() sets
> ATH10K_FLAG_CRASH_FLUSH and wakes waiters already blocked at
> the time the failure is detected. However, additional waits
> may be created later while the recovery attempt is still in
> progress.
>
> If recovery ultimately fails and the device transitions to
> ATH10K_STATE_WEDGED, those later waiters continue sleeping
> until their individual timeouts expire even though no further
> progress is possible.
>
> On suspend/resume, these extra wait timeouts consume watchdog
> budget. Crash logs show cases where one or two such timeouts
> are enough to cause the suspend watchdog to fire before the
> driver finishes shutting down.
>
> Apply the same CRASH_FLUSH, queue-stop and waiter wakeup
> handling when entering ATH10K_STATE_WEDGED so blocked callers
> fail immediately once the driver gives up.
>
> Tested-on: QCA6174 hw3.2 PCI WLAN.RM.4.4.1-00288-QCARMSWPZ-1
> Tested-on: QCA6174 hw3.2 SDIO WLAN.RMH.4.4.1-00189
>
> Fixes: c256a94d1b1b ("wifi: ath10k: shutdown driver when hardware is unre=
liable")
> Signed-off-by: Kang Yang <kang.yang@oss.qualcomm.com>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  drivers/net/wireless/ath/ath10k/core.c | 43 +++++++++++++++++++++++-----=
------
>  1 file changed, 29 insertions(+), 14 deletions(-)
>
> diff --git a/drivers/net/wireless/ath/ath10k/core.c b/drivers/net/wireles=
s/ath/ath10k/core.c
> index b617066df652..e907ca1aed3e 100644
> --- a/drivers/net/wireless/ath/ath10k/core.c
> +++ b/drivers/net/wireless/ath/ath10k/core.c
> @@ -2533,6 +2533,32 @@ static int ath10k_init_hw_params(struct ath10k *ar=
)
>         return 0;
>  }
>
> +static void ath10k_core_wake_all_waiters(struct ath10k *ar)
> +{
> +       complete(&ar->scan.started);
> +       complete(&ar->scan.completed);
> +       complete(&ar->scan.on_channel);
> +       complete(&ar->offchan_tx_completed);
> +       complete(&ar->install_key_done);
> +       complete(&ar->vdev_setup_done);
> +       complete(&ar->vdev_delete_done);
> +       complete(&ar->thermal.wmi_sync);
> +       complete(&ar->bss_survey_done);
> +       wake_up(&ar->htt.empty_tx_wq);
> +       wake_up(&ar->wmi.tx_credits_wq);
> +       wake_up(&ar->peer_mapping_wq);
> +}
> +
> +static void ath10k_core_enter_wedged(struct ath10k *ar)
> +{
> +       ar->state =3D ATH10K_STATE_WEDGED;
> +
> +       set_bit(ATH10K_FLAG_CRASH_FLUSH, &ar->dev_flags);
> +
> +       ieee80211_stop_queues(ar->hw);
> +       ath10k_core_wake_all_waiters(ar);
> +}
> +
>  static void ath10k_core_recovery_check_work(struct work_struct *work)
>  {
>         struct ath10k *ar =3D container_of(work, struct ath10k,
> @@ -2547,7 +2573,7 @@ static void ath10k_core_recovery_check_work(struct =
work_struct *work)
>
>         ath10k_err(ar, "recovery did not complete in %u ms, will shutdown=
 driver!\n",
>                    jiffies_to_msecs(ATH10K_RECOVERY_TIMEOUT_HZ));
> -       ar->state =3D ATH10K_STATE_WEDGED;
> +       ath10k_core_enter_wedged(ar);
>  }
>
>  void ath10k_core_start_recovery(struct ath10k *ar)
> @@ -2608,18 +2634,7 @@ static void ath10k_core_restart(struct work_struct=
 *work)
>
>         ieee80211_stop_queues(ar->hw);
>         ath10k_drain_tx(ar);
> -       complete(&ar->scan.started);
> -       complete(&ar->scan.completed);
> -       complete(&ar->scan.on_channel);
> -       complete(&ar->offchan_tx_completed);
> -       complete(&ar->install_key_done);
> -       complete(&ar->vdev_setup_done);
> -       complete(&ar->vdev_delete_done);
> -       complete(&ar->thermal.wmi_sync);
> -       complete(&ar->bss_survey_done);
> -       wake_up(&ar->htt.empty_tx_wq);
> -       wake_up(&ar->wmi.tx_credits_wq);
> -       wake_up(&ar->peer_mapping_wq);
> +       ath10k_core_wake_all_waiters(ar);
>
>         /* TODO: We can have one instance of cancelling coverage_class_wo=
rk by
>          * moving it to ath10k_halt(), so that both stop() and restart() =
would
> @@ -2650,7 +2665,7 @@ static void ath10k_core_restart(struct work_struct =
*work)
>                 /* hw restart might be requested from multiple places */
>                 break;
>         case ATH10K_STATE_RESTARTED:
> -               ar->state =3D ATH10K_STATE_WEDGED;
> +               ath10k_core_enter_wedged(ar);
>                 fallthrough;
>         case ATH10K_STATE_WEDGED:
>                 ath10k_warn(ar, "device is wedged, will not restart\n");
>
> --
> 2.34.1
>
