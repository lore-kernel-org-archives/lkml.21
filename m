Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238990;
	b=fUgP8+7ktPwYtqQtRsmLreXl4VvTTL5Q33T3R4u+sz3Oxek6jNJId6qGhpbepxM90OY+
	 xD9+DNs0NvAxxtb21u6WlJr7sDwKxen6ELL2Gv7O0/oLNC7sr3UL2rQtJrmr8Xk9E0a3v
	 C7lL4UtgbZeUTO4AAnlEFZ5mec+fa1J96tdcxf1C7YpApc3R7uPQGq7tsnBn0L6IeCOeq
	 lBr18iNWt2R3AeM7GOZaNHQTBiZt1zFTGmNHDaAz0ZXqIAPgwHCcIM8wXfo2pgQ/2vlie
	 DCePR5dKAwH+5FNOkpwrjxfKHlGISfqCttBKe1Gz7gLlW9hgeFDZi2gPBrHTakb2qmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238990;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/p8aY7ukcbjjZMqorBZi9CovAqVjy6WYxAKTLcJiysc=;
	b=kcgkLx7zPppowYJlP1xlEs/7/+6Ymx6AG2p1627D1grVzieBOK0qmGKpt2MJdQv0idl7
	 yXYb+0bcD53wzUY4xYxqMeZbRr3S0bLSsVVRw2kWEbxdsWgy6dqbrFQ8HmroLqPvUlYfh
	 +pjKqz7QS73S1fCYzCdMIQD3gUIlEgHV6cznwKZmm1nRKA6jJDYnH5sRI4c0kxqcEzfU1
	 C9hC72tbVgfobISFI10KdxygD/EIiTq3k5/eX6Xya8QUyc4IQEHyTfGxhUhriivFHURnb
	 52622oi4ajfspdyw3495Efm9LsxGh7DamKfmc1I0TX0C3nnf0j1l+jopTyzynSlLZbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IV4VnCIp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NOV1W7Wk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6ECD606A33B
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:03:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6ECD606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IV4VnCIp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NOV1W7Wk
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE8Baqs1569103
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:03:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/p8aY7ukcbjjZMqorBZi9CovAqVjy6WYxAKTLcJiysc=; b=IV4VnCIp+ueBQiDp
	Wq+yMO0BMz4Fz5yUEN+CYMrjoIL5sQc6Qokd2E2kkq05zfcdzihwyIrcjUMWExEv
	EZmtr2YCee8HWUhBgrZ8nEhD0JD7AXHhsS7EtXtZEWBF6TkdqyfTEIuMzYrc2eVb
	B3LdDEibb3YdR9Gtl/Hu0hAlrmhR88QRlKX6Wsl3lC/eG80J+SSAX/bc2wUqqkqS
	Y1hsPCowXS9o91Rd1W4ExI3sQMePBF0fIDpPwAnokjqDE48wm/sGR2VVvPtM57ZC
	LllXoiBi7iJfHNHN0tX5OOeovw/k7i5qPxhjyDG0gmO1XLXf5N2Ye6dZ9BOT8oz7
	fVIy/Q==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw06cb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:03:09 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55ea8072fc6so7892741cf.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 01:03:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797238988; x=1797843788; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/p8aY7ukcbjjZMqorBZi9CovAqVjy6WYxAKTLcJiysc=;
        b=NOV1W7WkLxa3AerXJXaiEsY+n2bS1gSzGe5PuwmQicJq7w4KKtOCMORyc1deKycy4w
         6azdDR6wBR7yxPHbRnDk0mG2uQqFofCJOi/hs6hTsFw7pko2GFmxbJStzKA3zBYP4iWK
         dBB/Pv2LHAJ7G8A0+S+vUBEe3Zw71Nd6j5zKUq8ZYVCetYZZdaLNuFfnhhGFI/q9Lo/L
         5JREX2a5i1ato4pKHLdX9/tuv/5uAmh44JwYlk1GT795QORa+/ZMJdwXc+MOVcD+E8mv
         iezhWRm+w61pYO4SutTlTblNDcjLQrTnck88b9EAuUg1zYcU2GtTgEonhe5S51kpWBWg
         Di3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797238988; x=1797843788;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/p8aY7ukcbjjZMqorBZi9CovAqVjy6WYxAKTLcJiysc=;
        b=MJK67StT/UYyMO+FTqfI/3stF1bD7zFthS5nQGbzpp+4mT/6YIFuMwFyfOH5rcJdJ4
         2xGT8oFCsEfaEpMTt+GUC6xKMCp7Dg5op88q92S1BB+6QfL9+KQq912QzmT6UeCmFZi7
         F/JpP0WPISyW/dBlDKTPXdQKR6fr1Sa2WjG9HYTP/PmUs74PBPYie/SCRfuAgIkAitN8
         5eIyTmwggJPp/CYR6ibktVYDCUEA2gz7Ld9GtgbXGiOsdykkYtEh/mR4wpdi7HUT2pG6
         xi5gwVa0kQPyXKzBiYA2gKftPFHnUC2N3dzM6EIECRdF4WhDmk2u+wgwSl/Ndm9cLXwv
         vipg==
X-Forwarded-Encrypted: i=1; AL+hErEow/nKiOyusvSsf+XOZRo9kmFHaTUip540xt0yJqEPzfsGhG8XrdqYVtapuhJyfU1G0J95KuF6H4ST5JQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8x022ckyP2UkbfeSQqaonDcShAm9xpIPBQK/AVR8U2ebTiZ0HY
	q6+mwoSUzBeI4yjBSW3qSXAFSoBqhQrv0r30eIV4AwGinov0eWYPfE4ql/S52m3bqacQGJTWoog
	r6YRpF7tzND5HCvcekrdJlpFToG07ZcZ/iGo7AlA3v2orsrcVEXNjoNrUZJprABwlKt8=
X-Gm-Gg: AZFdTZebBxaXIitHjzjMo83dTZMyVh6JcB4bpMf0OyP2MdKriiEzNN9pYeLYXCta/bW
	3zMBffpfkyfWntee0dNp/jDDpRL5d9eZHytlibKKZOJ7Hc0rHR9WOBZLjk+50EO1dKkdo+Cbaa8
	jhm2n5ur62kY0/7jciBDRqzjuYAjl0ZJnVLPRHP2IKcHE+Ui2WPD1gpBVLH3ztomt8rj0qUfkiS
	8pPOoOO/p/viHnFSF7F7v1fQFhMNoDhtlxsDl71jE524/WhO3OJdMICyPzNpkk7eCUi7pmuY34d
	eVV/t3Np6EsZ9yFA6F3qqeLoFN0hyclyC+x4l0XjmbQdgRt7/wdxBNj3UL94g2x5eD3Fu2hA9yB
	cqFOMd07E3kTz4h6mdOirUBvsU1FFBBsxeb7GhJNUY89nJTgahMiPk9ElPPbgrzDztiYdS3s=
X-Received: by 2002:ac8:6056:0:b0:55f:fe2c:92ed with SMTP id d75a77b69052e-55ffe2c9579mr59530581cf.1.1797238987925;
        Mon, 14 Dec 2026 01:03:07 -0800 (PST)
X-Received: by 2002:ac8:6056:0:b0:55f:fe2c:92ed with SMTP id d75a77b69052e-55ffe2c9579mr59530051cf.1.1797238987479;
        Mon, 14 Dec 2026 01:03:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017a3d46sm150353066b.38.2026.12.14.01.03.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:03:06 -0800 (PST)
Message-ID: <e4b7c2a5-f872-4743-85b1-81b39fdb09ec@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 10:03:04 +0100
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
Subject: Re: [PATCH v2] media: qcom: camss: Revert to using sg buffers when
 IOMMU is available
To: bod@kernel.org, Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Allan Siriani <allan@fatecpompeia.edu.br>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, David Heidelberg <david@ixit.cz>
References: <20261213-contig-buf-fix-v2-1-cf293a717e6e@kernel.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261213-contig-buf-fix-v2-1-cf293a717e6e@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: dFBSfFg8HuLvkU765d9mq__3eVdUEUnk
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b1fb0cd cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=IXGdgDJHzA2u6TacE2MA:9
 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: dFBSfFg8HuLvkU765d9mq__3eVdUEUnk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzNSBTYWx0ZWRfX7VLs2dkss1s1
 LlyiMoe01M+0aJXVLiezGRbsyqncVexHOl8y/xpGCJiFop1EiNHN59eOK/rqcad8rK3CX61u64d
 k5CtQW5mTTlgJCkUjXJn4iCplNETYV6mOXhOYQoE6fmMtAPpm5awP+sk5Z9vPIbbP1nZUdUJHpm
 AWTaWdDrd/3qCg3J6BhFavYiMapmOxkl2NAJHZ/eD4fHjUwjNHpEe5eKNpTlMfbU49MyWILnOip
 eWfbscyDFNcqKdXKwoSziv2nxbahIlCygcegU1V9EGYWrAXOhuu1/onKpbdYdxA/TlPFJKMR+xr
 Xod4kyZ4nZmdnKF9rqqnlsJ4B4uxWRsThKRgtuxYVNxV3YZ/9yJdDyUGY6QS5Cxz3Q8GDB9gC4p
 UIO0GJ1OglI8Dc9EowBLW6VphPFWCH1jr8Vc+Sfv64hwb4UVSvmDDtPWnuH+vKvfFnwK+WbqBj4
 rKlEfvJxpkKuuaDgjlg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzNSBTYWx0ZWRfX1lup39hKTC8x
 Ggv+pPqVgUBT+LaUaRCF8sISguHd7yyaG0wRSHfas3e8ADUVTLjysu10smfz9uGBQpkfTMZtor1
 KVS9yALd7yMIKpbUwQyYVae07+2ty14=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140035

On 12/13/26 6:11 PM, bod@kernel.org wrote:
> From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> 
> A previous commit moved all of CAMSS buffers to use contiguous buffers.
> This was done because on systems without IOMMU we need to guarantee that
> addresses supplied to the upstream writing bus-master are physically
> contiguous.

https://lore.kernel.org/linux-arm-msm/2c31e18b-18a6-48f5-b892-b343f47907a7@oss.qualcomm.com/

I would still like to get an answer here.. it smells fishy that we
would have ever needed the cont buffer support in the first place

Konrad
