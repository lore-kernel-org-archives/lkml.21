Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797018644;
	b=nPP5DBoE7eWr3grYuGM2npjZu4nnt7awnpoCvT6G4D/GhDtmL8wwYz5w1821YR1udhie
	 iXTNm76Jnwx0Xs0L85uwo9RCYRJKAPSdvcBvUt0VWB8lXrAHTD8of1edFVm0EnuCIquxI
	 6mdCXbLzXdR5YZ4tzQjfJUPZoldjPpgQDmnJNkEpdkZxc2YGmSfgu8dtfuL2+WyGX1dZm
	 SCHLCd98wve5trZ+slUyAf6eKy5kHoNnbNlu2yYgU9KQ2rIze9X4vQMZVXVCF6tff4wJ6
	 tYtLTbO9PN+qh6oBr1mwNYiAJ6oENil10UyOvlE76EQL2c7bexyjL34ugmm6Er8/WBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797018644;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fehlGCqKok3vSqtWAxocZZZxrGTZ3vJZS1eTuSF/+hc=;
	b=PiMLEBju378aw1hDQT+ffRRoILprsQdYM/iJM03+ukFzGrFk6lJ2t8LAbuNCUl9JhDyA
	 6ZftK8x90gaRPdZ85jeyo1yEgq2HWLmCxRPEqCCsWWIOSjERFtMPTeKX5EtxGbSFy5aWv
	 EkIXwSe9iy5+c48MpwLgYuPj9OvYxOEnXv4RF6dqp1Mn2PLjj93nvWZLgoEUyTfwwOqt8
	 Vd2dn87wBYhmLNrSx1dJpvT8nG7GXQlTvvkmPyR1BRVEnaHNNV0kq70J1DlTqJCc6aknO
	 7bL6v1tbLzhW20m6QFs67UGTefY/mzXtql927jpOlC6oZXaR2lln69y9ZAyfJVqRRyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gy9ohqxU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vs634nC+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 985FD606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:50:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 985FD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gy9ohqxU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vs634nC+
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBGufZc1173770
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:50:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fehlGCqKok3vSqtWAxocZZZxrGTZ3vJZS1eTuSF/+hc=; b=Gy9ohqxU3Ly1WeAr
	LYFX0Hdhj+0GQndTWB+jwJiWWJaNLG+WKzg7JuSeigVswsOD0BPHevMbBEp9Lkqc
	4j7N3Odo66kL0eGcXCooyP0vSc5CRnvx/1Bcl6l51rO4Xi4SM3G4lUVPIQMTGEZO
	+6ztWee2971hgv2whtZlYJdgyopzoE63MQBwHD6Z1atNWcuzF+cxzjHUpVRKv2vr
	0T7l/zdu8bZjz9rLsfHa0LYHG9f+MbljO1+bdOabEFS6jcCwuKd1sLfGarHDlTgH
	PzOOoEpi8uilnZ/9DB1qI7b1Z4t+tluLxc/XSnVsoCyQe3z1CZatQjwD3a4NUZ/5
	NeL+Iw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt932j0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:50:42 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b5c5797c3eso1124497a91.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:50:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797018641; x=1797623441; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fehlGCqKok3vSqtWAxocZZZxrGTZ3vJZS1eTuSF/+hc=;
        b=Vs634nC+K2CKnltaqd1ky3IxszOj8Bk749ohwmwYA1IwcTcG2PBDFMkylY0ILGIwOY
         pOEwUWNWl9SooZyHuNBDZjirE1kd7NvlDM1Xi2J19jXZzvKPU531U/SI+WEvoHWXoAWt
         QN9Ux16cJTffWLgfokwDpXNgL+RBpy/bFGWaKhZb+YPnBs11F57T8V9imwmatbk0Cale
         H4qQAdvy4liNNvnKiRMOZZHfrKG1cLiCvRHJxJo0+uRAPXpOBstUJ/ANYqHyoQgv8A1Y
         UPct8JZdMi+fxEdAEMP//g4HSln9z6+jG3kpIqGvmHJGYu+E+ni2L5mq7smf9xQ9ATkR
         cUWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797018641; x=1797623441;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fehlGCqKok3vSqtWAxocZZZxrGTZ3vJZS1eTuSF/+hc=;
        b=XAsN6bIsbogKaftA00ey9KJxCfD3GM9IicPbXQMf0FzasiApn/Y/QXCqqd/K2Hwk8Y
         Za61GTHMDzRdsFdOP7eZUBL2FlaQUNTVGpTDWN3TvTnLlvBcQw5u3n7luSC/9jmKS9c1
         mQV7R8jKoSfVBT/AP/HixUSXfrmUCiTsjWLp09cupn/mG9iN6as/wJpc4aM1hosUU4IF
         Rxzp7QIhfFKZwFciEqsTQ/Gnt2d4iLcz71UiWWPB+sUfeSAnB+UQYWwnhfYGYfSy/hHg
         O/lZUzatcVIim6zm4x0UFC7X0F3awY69YPpSPjEggT2Sl0ajWpBsAwbV+3hfRqZVq6pe
         OhsQ==
X-Forwarded-Encrypted: i=1; AL+hErH/Rt1MJxMhcJXkX4fyKUQxyyI4v9k96sOPd+cbyXvsyf90swFXAWuy/EcKlbTqs8izm0u2RX5gwcMR/a0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPwHKV8ODSwqrXVooaDXkqfmwDGcp4Qt83eakaK6FbHqsYvQnU
	deijzewhsjIitxelMAxr0Ni9GVbhHM6ZW6fD7/MqMabzCF1jYJI6lrwQgY7jykFworZEpD/Knyc
	ZCdP0E7KJQUJSIcx+EiBLyHIgc/fRNvVttEcmVkmEs8n0apYWKBkQZcW0avOz6Ox4cpY=
X-Gm-Gg: AZFdTZc+QDlthbQgNPi4eoxa7bwBZLtlcuJRfZZUMI4QrhSpU8E1aS3Kqpi8W0J1ou0
	tzYzJB83k1W0FeFqZfYWgYgsclVnw20v9iWqArPHzbxw0yYyGKjIabMgAOcg2FQbMyevX4EKCWr
	IQQ4dDuYnRJj1nbV1qZ/1Bj6ghTWFx/nnjBoDRuaZ22IGIgQ3/Jm/moAe72HVTOo8hyXgwpuQ1I
	CPSrKP/voRybjvVWXe9ViFtDnoyVOuRTEarcfNIn8N8tPB7/2as4yu6L5Fhsg6+VUArn+nA8eLJ
	6xMuIDsQxGCBGgBg+RaVk+ja47Eeix1OlHfHJhMwLctVdlKj1+Iv20fEOhA8oAxP55OpKKyiGgQ
	2TmkVdZUQqerk3V/8QM9kk7hMHh8ltfhBqMTy+HW01+wGSK55guBKPTqyamO1uSDguF/+EidydR
	sbDE1jw6xxr6AAyEKnk6WI7uo=
X-Received: by 2002:a17:90b:1cc3:b0:3b3:a1fc:136e with SMTP id 98e67ed59e1d1-3b8ba861fa0mr2959813a91.58.1797018641405;
        Fri, 11 Dec 2026 11:50:41 -0800 (PST)
X-Received: by 2002:a17:90b:1cc3:b0:3b3:a1fc:136e with SMTP id 98e67ed59e1d1-3b8ba861fa0mr2959800a91.58.1797018640930;
        Fri, 11 Dec 2026 11:50:40 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bededf1fsm5192733a91.1.2026.12.11.11.50.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 11:50:40 -0800 (PST)
Message-ID: <b613eb67-a022-42e7-9688-5cd191ca6f64@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:50:38 -0700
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
Subject: Re: [PATCH v2] accel/qaic: hold dma_resv lock when mapping imported
 buffers
To: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>,
        Carl Vanderlip <carl.vanderlip@oss.qualcomm.com>
Cc: Oded Gabbay <ogabbay@kernel.org>, Sumit Semwal <sumit.semwal@linaro.org>,
        =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, linux-media@vger.kernel.org,
        linaro-mm-sig@lists.linaro.org, linux-kernel@vger.kernel.org
References: <179620523445.1748.9890336734113660703@mail.zgclab.edu.cn>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <179620523445.1748.9890336734113660703@mail.zgclab.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3OSBTYWx0ZWRfX9gsCeDrf3Db6
 32wZamwJ/sk1aeTk1dletLRdb4hu1Hx7iu8K/Xx05Vo2eznb0pPZ0Ad1nhdoiZWISLB8A1kMBQE
 4KMnMngojnPrRWia5BZseyz/LSPYGe4=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1c5412 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=UuN_9RbnIQ-5dlSAKtMA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: sWw_OTn7XOq793icEl9gLRWdKjbW88pJ
X-Proofpoint-ORIG-GUID: sWw_OTn7XOq793icEl9gLRWdKjbW88pJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3OSBTYWx0ZWRfX6vbSCr0Bq4z7
 LI+k5uVTKVAGSEUSyCOkt9Aig00RhY5SbQd7S3v3KSDLNTn1//EZGDopMidOKS4lhzkOS/m9ETv
 DFhyxPki+Jq9bzLawhzSbH1FyzRxRr3CngHLFcnedzjOUlWTYG8KWqvG+met632s9rWbX41FUIy
 GWNLYrieo+0Yze9fPCMsyFMW1wWa/AEzAdLWbdlVb5XvUAaOt8LASFzLRkp+A0tmvN4GIQKo1E+
 7kPbB5A8yZ6pV2v6U81USAJQlyXPL362WD1V79oCh9f7SsPIWoR/SpDdKFQrvUziisiXHFK2LZj
 dmRUBjr4MtspIu0quaazrPzeNVDtZsmPavysIpIg/3hFGEg0EKpWvSeqHuOgElZM6e9QkZ5LiqT
 Y/Phw0DQedN+7/VTUdUDurN73YXe2dtgxs0GdpwKN6lKvMNpQUSrlEGp3YM9aNpDJ/tkwKWfeWb
 G7dgXfEVAkfkaTE5WXA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110079

On 12/2/2026 2:53 AM, Haoran Wang wrote:
> qaic_prepare_import_bo() maps an imported dma-buf with
> dma_buf_map_attachment() and qaic_unprepare_import_bo() unmaps it with
> dma_buf_unmap_attachment().  Those are the locked variants: the dma-buf
> locking convention requires importers to hold the buffer's reservation
> lock when calling them, and both assert it via dma_resv_assert_held(),
> i.e. lockdep_assert_held() on attach->dmabuf->resv.
> 
> qaic calls both without holding the reservation lock, so on a
> lockdep-enabled kernel every slice attach/detach against an imported
> buffer trips the lockdep assertion (a WARNING with a backtrace).
> 
> Use the dedicated dma_buf_map_attachment_unlocked() and
> dma_buf_unmap_attachment_unlocked() helpers, which take the reservation
> lock around the map and unmap calls.
> 
> Fixes: ff13be830333 ("accel/qaic: Add datapath")
> Signed-off-by: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
Looks fantastic.  Thanks for the update.

Reviewed-by: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
