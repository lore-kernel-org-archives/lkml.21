Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586625;
	b=UuG4zGIPO2yc7gJWl7B5Vq5hOS3MOsnxbp9RV3rly7twJ5Av9Rv+Cumy0ik96cfU/h2Z
	 Qi8S+rzZ3ehZB+t+T3bY43tW78t84q63MzfLesBfTcnI0SJNP3PfrUXDpC3bEwecN4KgP
	 fDJ33fpRneX9S2aNLotRDfcbwmKBBAtpQlWbThJHUAECNZFV1pFlAn5u9U2ltDG0ZdB1y
	 IwCCFYV0KjV4y50Fhlfv/4TSlknBhX3VvJXlb2n3pm7dhwahhAQysVzslK8VK6obUfsg0
	 CsR+Q+wyrjuSsyKAvkA4zK1lIEep4pxe+6MZQZu15HU08YceT/uk0j8phAgVT18Gw7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586625;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=T3GpRC5rtyZX/04aqIsgXF+abZpc1Jcw7pdxfR+D3/g=;
	b=IELslH3ZX/jnVxBicr50ztdtsxCaEWvA49pKil0bUY6EOXyWzJJkzVaYFGOCR66/EmE6
	 r5Aua8lal3BBlVeqw0SGNJS2+OoNIw65PHcsAEDS2h1nnd3D3MBiZ26JdvoAvH46hArLM
	 aEXOSfvWeGDmD+l0G5nrOEpKfCuHZeyme6Xf4f65ZNmm8dppdes8W76uBNTe5dx1Q1Moc
	 uZRtZwHH3yS6mDkjQ3NPoNMoDOm07K4P482hUfUsk4W0s6DYWybpgmjVIH92bNaGkDqpc
	 AR+hojIPMKiWSgZCFcBOsuF4bgRtSigX+gRWw3YPMcw3dKcZ4mHUleuZ5geh0YSTwNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jwDKh+jA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="HicwNp/R";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5B9E606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:37:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5B9E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jwDKh+jA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HicwNp/R
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PsWA2852078
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:37:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	T3GpRC5rtyZX/04aqIsgXF+abZpc1Jcw7pdxfR+D3/g=; b=jwDKh+jA+UCbAEkV
	pyU7LcQq5btm6cerK3XLfRaHPm6oYCGd3AjauE15x9NsGjapcBvw9EyaI6OhFfTO
	WXlOUdCnoU13sa593qsR7ubzbBer+niqAZFMNRMkp9gmlMurGJHO2Kh6emb72bmn
	L1/Vr/5rtSdJwoX8uNzYsyMoDFOf5+Y+CWT7YeDzVx1oq1CDYP8HjkjXZjmFksgB
	3AZjH8KYND8iBbHJkAmZ4PbLWmAK1uwD9QSM+ZM48O8PB/elDwLxCNuSzeUAKKs1
	tFvFloz2i4zxEq3QHSZWC7XTL3TJD7GO2O73o87v12RCQrql/3+BcvtQ3WxU+Eaa
	tHA9vQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb8res-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:37:03 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55ece5baa1eso4236041cf.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 01:37:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797586623; x=1798191423; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T3GpRC5rtyZX/04aqIsgXF+abZpc1Jcw7pdxfR+D3/g=;
        b=HicwNp/RuLdh2keTnArppfiwRDCKcBSYEgjdr1f5SgcFYGCHeWmpvs8RUz3lGZfn/n
         l0ujcmsxG4akZw1hvcn3dAEGoafEVob66DapUaJxtyW5QVKgnZzX+0lGg+ryw2SvNM/l
         CaRvKzk/uqd1URfev9R+3cFyRmpOivialvL6K7IL2KcIS/3eXdhyUe+fRfnDUBEk3BwJ
         UWkZyQoT+YKnEVPi8u17ZEaLz3JfgfaG0pj+6w+jQL+yFdi/Y1tPCQYF6brgpDq3nPbH
         ses23UvdGzKW/nO14twwvRcxiUbRp4B244gmRgNrVVkRDlWZtxb/ibodPtYALcg5UTa6
         TgMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797586623; x=1798191423;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T3GpRC5rtyZX/04aqIsgXF+abZpc1Jcw7pdxfR+D3/g=;
        b=SjNA1GyMy9w7W4bURMvvjVhip2BHRDtDxv95CCROGtMaTSyXel6ElX1zydqD+ETnYQ
         YWmqNUF2RkHHskhhqH4CGQDJ4/AgFE4fOdcUDDvvNhFW6lP4hj+9jOOa5H0+yrcGOgU7
         XZx5TL4VJ1JaDe5z5WlzmQSaHDsjeGJi0FHnxlL9FhEpA5d0aeiGc5Go06Nlhjmioxa5
         Zwxy87Q5ttGY2aH3sF2h8nAim7AP9OBOre3v3qTul9P0lPD3wG2QnnR9BA9zyz1MAtO9
         DxuhnOx38DfIf8ZKXrN9H0Bmw1lc+L8LVehH46IBv8S9USf3eL2yE/ZZtMzFnw3/8704
         AB+A==
X-Forwarded-Encrypted: i=1; AL+hErFTXXWBigcN0VMysDz8HbXYT+9JOUh20LUY6R/Z0jHYHNl+MjV3swbzS92W7JVqmJUnF5Nj6+BfPHpXtyg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEilolDSOiIqqW8h1lCvbjs42vEVHJkKiRcvnoNtw42bZtt0umN
	G2+ONfwlbMv1BVPr93qDZmaCF4/RxNBwpjfc/EERieGQAElQ6E7Gjj2fXJEhfWX4MJ91Yh2WHUI
	Gu4IKWHrTYEOr+UhIJuPfM2WA9Kad9FAiOja66HQIO/ouSBDotoIOT3ZTgNR3xRrVYlE=
X-Gm-Gg: AZFdTZfhRVJKhVn4WC6lwn8HFR+t4nmzYa7D+pytahje9JkOard0OFk+89Zw8Kf7iYl
	kIdCq17GVinNbL6LNF95TGAtRG63F66LkYxO25SzK8x9Vaad75Q82K+elzswYu6U+5Y7Tw2ybro
	WWkcbcexpY7LPsZ4eMG5+N8nJmXQSnNPhE6bIQI0q3VMnVaxgffwzfWVSXzMUnZlLthSNmZlpRF
	V4tvCYEbCaieqT+d+eEZE9XkOABdIwRKby7WmNMRxBFAMtvXcNEibQkiUNpwoTItndrTRx0sxDN
	bqI3zDO17y7gNk2yjDB2BKJYRJ17y6PrV/DOmOdoeoFZr5WCYrd/EPRkBTuNCGA7k0QP2aBaswv
	wfe9IP3g++rEnSqa6XZD3tRhsbhjqZf7BCTLf+Xc7PnoQD77KNo/ARpOlIRke0LTXCJAL3RUfOb
	hZYELD9g==
X-Received: by 2002:a05:622a:1bab:b0:538:40e2:ba55 with SMTP id d75a77b69052e-560507f0b54mr103517911cf.0.1797586622954;
        Fri, 18 Dec 2026 01:37:02 -0800 (PST)
X-Received: by 2002:a05:622a:1bab:b0:538:40e2:ba55 with SMTP id d75a77b69052e-560507f0b54mr103517411cf.0.1797586622320;
        Fri, 18 Dec 2026 01:37:02 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c971a5955fsm2724180a12.27.2026.12.18.01.36.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:37:00 -0800 (PST)
Message-ID: <92a79124-8478-46dd-b023-1fc8e0daf7f1@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:36:58 +0100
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
Subject: Re: [PATCH v5 04/11] thunderbolt: Walk router subtree for
 rpm_complete
To: Chunfeng Yun <chunfeng.yun@mediatek.com>,
        Mika Westerberg <westeri@kernel.org>
Cc: Andreas Noever <andreas.noever@gmail.com>, Sven Peter <sven@kernel.org>,
        Yehezkel Bernat <YehezkelShB@gmail.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org
References: <20261218061406.2269472-1-chunfeng.yun@mediatek.com>
 <20261218061406.2269472-5-chunfeng.yun@mediatek.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218061406.2269472-5-chunfeng.yun@mediatek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: vyccZA9sRzYUay6tA9z4Knu00yax2HjK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOCBTYWx0ZWRfX9iI/ni1lFncK
 1shu1KBkXLrkN/vhYlJd+iNlvTjFwhtN0oezqJvCtDcNN4tQXr1YQMksFpuSaF/HC4iL8bKGdQO
 1VIkoo7E6M1j0xBDoEkQVe/LiIZoIKs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOCBTYWx0ZWRfX4pvHaC4wptXa
 gukbzrSNeeGF2mWFyZPl+7exdRM9+Kz/8xOGOrb+E9AmVWsMCgQrx2uE/d1rL8WZ6z/jm7iz5ZJ
 fwN3vaBQDfXeD0OMGwKd8pk3txjdXp7nZMFDDAjywUE7ddOeykX/fSN+bL1YjaR8XyMq4EGu7pP
 EXDSHyPofsrzC+SivYzM6uTR4+Z59sS3/AL2P7/7qzKFj81xgM7IuWo7PxzdxO4tdqMzyTeuULM
 /mK7tZ3JsjoxdeyTFr5ZT3/mC/W/Ww4x6vpEefslf4CHb98i8h7g6jWppHpRIf0NOPyoKB9NfDj
 v1Q3Ea3eO1tesbP7uozwLEiTQhKP5aIi+OEUbV1IpX45QGxk5RCWepjnqzIPio8YKoig7zLbEMv
 ffP4jwNvIOt8wudop1dUeoC64DVURaKbGmAP45cjYe9TougZizXvB+79WI3ai4kBKLYwtPs4/2+
 RJmqG13veRT0TF5XawQ==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b24febf cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=jL7wghh38WZc512bbKEA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: vyccZA9sRzYUay6tA9z4Knu00yax2HjK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180038

On 12/18/26 7:13 AM, Chunfeng Yun wrote:
> Currently, remove_unplugged_switch() in icm.c traverses all devices on
> the bus using bus_for_each_dev(&tb_bus_type, ...) to signal rpm_complete
> before calling tb_switch_remove().

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
