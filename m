Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631044;
	b=Pv4xmhk3UP5GrSQB6dAzOqoRld5wMR+/KJVEhrT1lgA7dd7EttmKygq1BIe5cgARFfjK
	 /ZybJiMx3TfwxYdeXoyDwWldh+Q499c4TFwhmzWxBljBXImNatXM9QXL76LGGfafv7urT
	 1E7oXjna4uDQfKbieYmozWhWJGwjpUYSuoRz0Ch75ANRjkGDssZrHOwyKQ4NDUGLEeQhw
	 AkfWVwnmaKp3i76fQ+zQLWHUDfrRvxa3qucGuacd2iz+GkHY4WyIU6Kq7HhZaFzsRiPKL
	 thQG2H+86aLpdsq4lKCAtVIv4mU4/h35PCJRpXv4faDEu6lenF+iH8zlLU5Up4x0I/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631044;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zQ9ylq99eNsipPkhKcr9b6F62OnKmrGEwqQP8eIBtUI=;
	b=Q4fDWK0laR/Z3tAsuYim+5OcNysOAa0DRSMZCBaHpbZ5J0OX/tvRnbRjxfiAGzCGFY+G
	 QUhXsdyb/uX1mkQh0EP6Y9K6WFCca1BlwD+CwSBCgd9hgkPrGgC3rgwFNgM8qGHEi+6jo
	 E7XI4rLPD4BvJqrc2klZh9wHa9oRdM5/+gBKY/3J0m4d3zHjdQlOp5kgjczoLuKMy5Y4c
	 R7kE/47TYvbZr+BV5oU76JzzFVsN6vAtTLuHDDfuKDJlaNO7orY3t5u3AxYH+6O1dFBZR
	 +qrwayvZAteS7A0JGy2Mk6iWU+58fG0iXMgZmQM/42V5fQqE/XL/3yakt4WIlANy3ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GyxyhwaN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y8WFR6gF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9604A606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 08:10:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9604A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GyxyhwaN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y8WFR6gF
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76kJn51027452
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 08:10:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zQ9ylq99eNsipPkhKcr9b6F62OnKmrGEwqQP8eIBtUI=; b=GyxyhwaN0ymCZwsf
	OmfWfdctG/rHrYqaE1jWic29DiNR5vjvIHDhIMhMOEU+0rjOl8UIeKUN9M1x5uOr
	WAV014Jh2v8mgix+3KqJy01WyvelLmjCcwDazo1bOi8jdPaq0+WERmXaQfPA9aFk
	dWfgytIFkLV2pxWVbHjpaVpoHNwWEr+ZWUzDF1Gl4mwlN1B8rZBUFMhb5vyTr3eO
	ksIU0Ahj2boydptgTzVEzNGGuoj39CqLCqguGdqLFpBghFuQIuC723pAgs3hVvBF
	LTkc63sYCaAgUoZdl+588H1s9STFNkj0fwkb5sX8MvLxRxLOLCQovFy7YkAmfk/j
	/2x8jA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbshpbsr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:10:42 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b42c3dba96so4786148a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 00:10:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796631042; x=1797235842; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zQ9ylq99eNsipPkhKcr9b6F62OnKmrGEwqQP8eIBtUI=;
        b=Y8WFR6gFMU6hN+F6rja/W8KWCHNBb8kB3gkhLY2Sp2PxX4BxSpKfbc0ZR3thoajXW0
         ozvK9ujDmCuk9Hi4dGa20xaM39IlUBQwYEZQkhtlHXtmnUtv2J1nRMm8pJ0uPPTnu5bP
         JnjMhgFo070qZr55vATCjsjT671mFjWQW0yYcTcqxlBJd0zJwoJIMCqs1n8Vb2BG0Czc
         Zudzn+iHQQC26aNupWUiE8PaFTNAMEphAFWloO5q3dn/dZFB9DWhAB6LBMugcUuepnBa
         6MnCpSnefaX94bmNld1pDjJrmlIKr65f6OY8+KBxgEYWZOkTLPX9qtS0R6NeX1QzPZCb
         Pv2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796631042; x=1797235842;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zQ9ylq99eNsipPkhKcr9b6F62OnKmrGEwqQP8eIBtUI=;
        b=SYdpMf2ESFsrrnzL/jd4hF42Wj49tkuPkY7JK8lrgQ0T1D8zuGOVPEaf9GSmroWs6k
         nFn93EUy7iKBFWPgp5qKT9mhmmwsPduIq6yYT+pHUGnhTnVy/6r9rR6+e56yYflBCsn7
         8ppA5lIffwAnWVFPjJnhCVAenWXEtiRjlKSKgUmBCfM5oVYuvKXVn55NAMKH3fqwwaQ0
         iDFFtbAAnX4duUXi130rYjuYwHM8aDr885HeL2pnzKgyIOhAzJ71gGEE0x0VMeA7tnYR
         zNFgMJAEy3yk+t6VXI7E2b00ZDwnICLCcmTmwMmF9q4NjuZwVRCSwDh69wJx5AoIgfU1
         xDOw==
X-Forwarded-Encrypted: i=1; AL+hErEdbxINy8iMqS48jNqq1WfGuKm5OttHijoOHSU4Bv4/VHJlZS76MfHGjRMrZSfDAA1RGbS820qr0eF6MZ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEI9RD+iO1HmeAMDh4dNVgKM7PnEjTTEycP1PBa2lZS/8eCHf0w
	ZQE5SHafGXiMkwQk4ljMutXIoCQgzP2fq9xeCPL4QBymeg05+NCWLI3jXSi+Q0+xNUaYBFBfmiK
	PCl62xyFDAsHE2H7SwwdIT2606Zswzn0iZPkkJaSD3mjcTDuUJwRjZsdwIWtCpofgqCo=
X-Gm-Gg: AZFdTZe2nnlr6eGxfJBUtDk95c+ZozrXlkQ6WGOTdHc5SqIt8TnhkY0yXHag22Ylh8N
	JPUe56Il1sVSBGmq6qzyvjNcF2MZLSCMQIjCu7RZsWk1jfvY8mecN7TEoALuOsXyPJCr3UlZj9p
	YLlKBJPyD6YaoiQpZ+WN78SS8U0ZIwTV7SGeeGBzFCb7wzRSTJlZ0NsmXXA3OSZTS2mXif0i1Z5
	EL1FijDE3CrxzpY+Sy4aZS0hHvt9Kg4v8N/DWunGsVmOKw8+qa/2CpQjBNfxgNU75g884MV6DA+
	jK+M9F7geRFQY6wrntndH1PJVx/MnJA5f3fcMTTOvtMT18acaF3jcTs9G2iHmO9fX20Itv5XXnX
	6Z4GyHlYT+Q4hqP+3wti3aPDW+I1cz84r3ZLZpiVaN045C1JyK585hUQvWMHEBNm4FlA1AxkPmb
	aOU46aaHH3gp8shLXLF/yr2psMcXuxtjTfCrFEj6D94HY=
X-Received: by 2002:a17:90b:4a48:b0:3ac:4291:f569 with SMTP id 98e67ed59e1d1-3b5e053b0bcmr9083540a91.8.1796631041779;
        Mon, 07 Dec 2026 00:10:41 -0800 (PST)
X-Received: by 2002:a17:90b:4a48:b0:3ac:4291:f569 with SMTP id 98e67ed59e1d1-3b5e053b0bcmr9083524a91.8.1796631041247;
        Mon, 07 Dec 2026 00:10:41 -0800 (PST)
Received: from [10.133.33.7] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc54888sm15568061a91.11.2026.12.07.00.10.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:10:40 -0800 (PST)
Message-ID: <dbbdb945-0e64-45ae-9327-9d19d2a80076@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 16:10:36 +0800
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
Subject: Re: [PATCH ath-next v5 00/12] wifi: ath10k: fix recovery and WEDGED
 failure handling
To: Kang Yang <kang.yang@oss.qualcomm.com>,
        Jeff Johnson
 <jjohnson@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        linux-kernel@vger.kernel.org
References: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMiBTYWx0ZWRfX2FSQhREvPSnq
 KGIiVVvxhzbm2ccGdW7RJv27f9hTbTkUnnw73GuneEKNIoCJXJaUQXxK9XWN9kRVd9AlOOsEoL6
 gpYegG6G8PJVIqdzQxZucxXCL08rMow=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMiBTYWx0ZWRfX3HqA8vqTWoqb
 b0OZbSMQgp1xHd98erwqRQ5Q5e9GpBMiFHXVNO6pOCG4aL87cE6fdKVVgiTfxTpXP9iFTQ+mZ+t
 6fEfD7TqEe5Ni09hAGPwk5k05j5aIccb/b9ZLyEih+f8Ep0DYB+9hTXTzXcnuVFXPFwagoqxC8Z
 KJJGUaHwetWwTE8q4R6mF+bApdT6T/jNPCKbi4lUK9Y+peY0VQ4MF6qK1ZQoIAJjUrD63m0wG4G
 i2Zo+z+bMuTRFf/wkG0v+ObDjpPl3eTFo+5frHOzI1uI9rpLPSvGHRKrvtJZ3VWvwcqzxT+6/ij
 bsqIrt196Pqrn9SP7Um2RRw+IYTzqO76dngXD41j5kW3lUvjyohkIRYqlmvdmsyo5halX+/dkO7
 IRcORe1kc2oQTHnjYqmpiE6JNqFo1WWSBi0Dajys67poxICAg8JmxY63LN146grL7eU5kbD2Qzu
 mc7LWhTKxf2M3rbytow==
X-Authority-Analysis: v=2.4 cv=ONiyTiaB c=1 sm=1 tr=0 ts=6b166a02 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=JfrnYn6hAAAA:8 a=KmDZYeaBWni3bfZtPJ4A:9
 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-ORIG-GUID: P0V8HxOT-OsRfPLnb9sJNpHDfCDmSE6U
X-Proofpoint-GUID: P0V8HxOT-OsRfPLnb9sJNpHDfCDmSE6U
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 impostorscore=0 adultscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070022



On 12/2/2026 2:09 PM, Kang Yang wrote:
> Recovery failures can consume significant time before the
> driver eventually gives up and enters ATH10K_STATE_WEDGED.
> 
> This series fixes several issues in the recovery and WEDGED
> failure-handling paths, including recovery detection,
> recovery time bounding, waiter release, and PCIe error
> handling.
> 
> Several patches fix specific bugs and therefore carry Fixes
> tags. The remaining patches address closely related issues in
> the same recovery path because the fixes alone do not fully
> resolve the reported failures.
> 
> Taken together, the series ensures that recovery either
> succeeds or transitions to ATH10K_STATE_WEDGED within a
> bounded amount of time, avoids unnecessary waits after
> recovery has failed, and reduces the likelihood of watchdog
> timeouts on affected platforms.
> 
> Google has reported this class of failures for an extended
> period, with more than 4000 observed crashes over the last
> month.
> 
> ---
> v5:
> - patch 2: in ath10k_reconfig_complete(), move
>   cancel_delayed_work_sync() and the pending_recovery reset
>   in front of the ATH10K_STATE_RESTARTED check so the monitor
>   cancellation always pairs with the reset and the final state
>   is read after the monitor can no longer run.
> - patch 5: introduce ath10k_peer_delete_start() that wraps
>   reinit_completion(&ar->peer_delete_done) and
>   ath10k_wmi_peer_delete(), and use it from all three
>   peer-delete call sites so the reinit-before-send pattern
>   lives in one place.
> - patch 9: trim the verbose comment next to
>   ath10k_sdio_disable_intrs() down to "Prevent IRQ storm.".
> - patch 11 (new): move irqs_disabled_comp into struct
>   ath10k_sdio so a late complete() from wr_async_work or
>   ath10k_sdio_drop_wr_async_reqs() cannot write to a dead
>   stack frame after wait_for_completion_timeout() has
>   expired.
> - reformat the series' multi-line block comments to the
>   "/*" alone on the first line kernel style.
> 
> v4:
> - patch 1: also clear pending_recovery and cancel the monitor when
>   ath10k_core_restart() has nothing to restart (OFF state), and arm
>   the monitor before queueing restart_work.
> - patch 2 (new): the monitor never restarts restart_work, so its
>   periodic re-arming and fail_cont_count only measured elapsed time.
>   Replace them with a single one-shot deadline and drop fail_cont_count
>   and ATH10K_RECOVERY_MAX_FAIL_COUNT. The time allowed for recovery
>   stays at 20 seconds.
> - patch 3 (new): shorten the recovery timeout from 20 to 10 seconds.
>   This replaces the old patch 4 ("bound recovery time before entering
>   WEDGED") and its recovery_start_jiffies based 15-second deadline,
>   which a single timeout makes unnecessary.
> - patch 4, 7: adapt to the one-shot monitor, no functional change.
> - patch 9: reword the commit message to match the order of the
>   calls.
> - patch 10: fix the function name in the commit message.
> - patch 11: describe the change in skb ownership in
>   ath10k_sdio_hif_stop() in the commit message.
> 
> v3:
> - rebase onto the latest ath-next.
> - patch 1: fold the old patch 5 ("check the recovery deadline on its own
>   timeline") into this patch, so the recovery monitor is a self-rearming
>   delayed work from the start; move recovery_start_jiffies to patch 4.
> - patch 4: reword the commit message; recovery_start_jiffies is now
>   introduced here, where it is first used.
> - patch 8 (new): on SDIO, mask the target interrupts and start recovery
>   when an invalid HTC bundle count is read from the lookahead, to stop
>   the SDIO IRQ storm.
> - patch 9 (new): reject scan requests while the device is not running.
> - patch 10 (new): sdio: drop pending async writes and stop the sleep timer
>   and work across power cycles, so stale requests cannot touch the bus
>   after power up.
> 
> v2:
> - patch 3: also wake wow.wakeup_completed, peer_stats_info_complete and
>   wmi.radar_confirm on WEDGED; reinit peer_delete_done before each
>   peer delete command.
> - patch 5: remove the early-return time_after() branch from the monitor;
>   in ath10k_reconfig_complete(), cancel the monitor with
>   cancel_delayed_work_sync() before clearing fail_cont_count and
>   pending_recovery.
> - add SDIO Test-on tag.
> 
> To: Jeff Johnson <jjohnson@kernel.org>
> To: Loic Poulain <loic.poulain@oss.qualcomm.com>
> To: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
> Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
> Cc: linux-wireless@vger.kernel.org
> Cc: ath10k@lists.infradead.org
> Cc: linux-kernel@vger.kernel.org
> Signed-off-by: Kang Yang <kang.yang@oss.qualcomm.com>
> 
> ---
> Kang Yang (12):
>       wifi: ath10k: fix SDIO aux workqueue starvation in recovery detection
>       wifi: ath10k: replace the recovery failure count with a single deadline
>       wifi: ath10k: shorten the recovery timeout to 10 seconds
>       wifi: ath10k: wake blocked waiters when entering WEDGED state
>       wifi: ath10k: also wake remaining blocked waiters
>       wifi: ath10k: hard-block the radio when entering WEDGED state
>       wifi: ath10k: remove now-unused driver_recovery completion
>       wifi: ath10k: trigger recovery on PCIe MMIO wake-up failures
>       wifi: ath10k: trigger recovery on corrupted HTC bundle lookahead
>       wifi: ath10k: reject scan requests while the device is not running
>       wifi: ath10k: move sdio irqs_disabled completion off the stack
>       wifi: ath10k: drop async writes and sleep timer across power cycles
> 
>  drivers/net/wireless/ath/ath10k/core.c | 111 ++++++++++++++++++---------------
>  drivers/net/wireless/ath/ath10k/core.h |   9 +--
>  drivers/net/wireless/ath/ath10k/mac.c  |  37 +++++++----
>  drivers/net/wireless/ath/ath10k/pci.c  |  24 +++++++
>  drivers/net/wireless/ath/ath10k/sdio.c |  85 +++++++++++++++++--------
>  drivers/net/wireless/ath/ath10k/sdio.h |   1 +
>  drivers/net/wireless/ath/ath10k/snoc.c |   8 +--
>  7 files changed, 178 insertions(+), 97 deletions(-)
> ---
> base-commit: 1983b40acfcb3c3464b291c85977290a785bcfdc
> change-id: 20261119-recovery-v4-de5f5df13e9f
> 
> Best regards,
> --  
> Kang Yang <kang.yang@oss.qualcomm.com>
> 

Reviewed-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>

