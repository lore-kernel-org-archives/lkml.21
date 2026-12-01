Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796091601;
	b=qIZZvs546k6CLN8ATw/4xvY49TIigFR0A2xXWaOlzqaTtMRv75D/a4wC0T8zuIdLS+CO
	 32T2snPmDt3HzfgX16H4uvHJe0Ho4IXfhIIGfIHd65/XtDBnNQJFlgePCmHVwdbVNTyj/
	 g0WCLpOeIYI5FDPixBqlD7d5dSPehwJEgXTKjG2UXGzh6t3AzI7afErqx6HdRbVKcecsN
	 yLa19pK0WclUOv+hCP7TcZvhl5OwJIvhzi1AXQHiiQ9K1mrhpGR/EOG6Lnq4+IeaVb+rL
	 odKly4P+e914H4hMq9rZPOjOfQEy5PYjC+dl/7T1cS5bv2M9kIow55hvSaQUJcRIVqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796091601;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uCIbQn1Ui5tEzDVi/eKNS+H7S9gJpjT5mq3nSZW3/V0=;
	b=BAf2n8pzXiwVOrmzQGnD7Bk/KR7xaM5d9SVbIWmbzFf6yzXowTeSzba2vEqNAdKG78eo
	 3wIQJYccfRM9Wg/hDz8E4VOcsJRF0tBH1nsiSYrIzuViwgHQ8nTCE9uvLhjZqgmTjQ2Ge
	 LXBau3j1EICzTz86ljpeqMmGMFrNRdLQG21YzdL6GL8VHk3ZK2z/14/sBhLmo1Iazby5z
	 i2neD4ljcBU/LuilT6P4hqPK+yIBC9bZlKTFzfiHMXKqKOpNJG/IRlBM7Ghdi1DZ65Tt6
	 4RC+ctWIsSTr8O5kL4pZVM1tcoj6TseDZVe8rog5VhSDTMtLVGfYIZwnP6dO1YHoygQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N0nxAUaI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=edF5I4zV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43E3D606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 02:20:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43E3D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N0nxAUaI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=edF5I4zV
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B10WiQa3987064
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 02:19:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uCIbQn1Ui5tEzDVi/eKNS+H7S9gJpjT5mq3nSZW3/V0=; b=N0nxAUaI/ggMQSkh
	2vZXEYfG1VJzvUaodsN/A7pfv7RTUb7zBW4JlB4LYltf7u3S80Qo1pYVZS4MrcCE
	iPqd4VLSH3QgnQL08YPMFHyeJmJC0xQMMgS3qcEUM3ggDUmjoQlUmKfCLnEzWNhA
	BStlbpk55iugDFbrZdu0dqZDZFwRntnDvkGHX+Rwl8ECbXnVY+0umG0/T5UfX1G1
	HtEYyg+HqV6l0GjnT6aI7wW1e52AsG35C2fM6jIRUxQ6H0RG+P4BURQTsa4pYYG2
	pJ1eP1C7ShOZNZhY0sZHA7BrYqMT3bsi8aZNWeiF1HOVSswBxfiRgz4wi5b3G53W
	/okoPg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ffgs792-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 02:19:59 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-30bcb065bfdso11051538eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:19:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796091598; x=1796696398; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uCIbQn1Ui5tEzDVi/eKNS+H7S9gJpjT5mq3nSZW3/V0=;
        b=edF5I4zV3RhDTKcBQIVPXIUSi+41NYIWCcexNJzKJcoc48Gr0qP0Sb30EbyU51Y324
         TjxEZYMxLjbFGGTt+Ovprw6RBaroI9GCioNwIhOS+t6j7Tl+mamLbzyKjqmOeCZcbUHr
         hgQrAC3swIbNb5LuSjUjqRI7QH84+JvpwcBMx42JIddF4sIGu6Jp8Z+48WHw3q94X52D
         wf0vw92H8KvnIpazMtfW3T7XTGkGzDd8yuIHkV4NJCN4poGOrT7hK8ck4a81eUS3hF5+
         6z1oaDovj64IaMhYYGzgUl/f7A0qa/8R/PJsHDNhPNuTd5DlLScZjYhLbSebsX2TUy8U
         F0Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796091598; x=1796696398;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uCIbQn1Ui5tEzDVi/eKNS+H7S9gJpjT5mq3nSZW3/V0=;
        b=WaY3ByWq3/KMMLUR5l29dUxiyTy0NURSMN1k+tiE8BQmTOQMmuJbKdvCgzOckdA1SF
         WP8S7OgEbAjCixn3NhHOirSkjh8IDk/9WlwLseEx0o72gEUlbNNbLTITKxC6RESbzxai
         KdVD9qf+q6E8mv5MnUarqt2RcrfYm2cg1ovyY0zDzpwzR05ZAicnw8wkx4jpLjqLPJRo
         SotNKM+TlouY+ocoSu5yOsGgcCMqbTRkGyKb5+FtDC/speeGcffXYfN8SJ5fIVKiFhGr
         yrBLtIMNh58uSdP6HKOfPLtvy95KjOogwEpEC8VEO3JGEbPe3UQM+kuUC50iMtzSTfel
         V0WA==
X-Forwarded-Encrypted: i=1; AL+hErH7jQ3a0q75yOBMh84ZV/6n5qDzyRxm1SQCUd6nxiap+RQbMaFWQOmHuv4pL31V4WKi4MROTfrM0ARk7cs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8HPj5/8MGwoU4VKg0hOku6TUXqD0DR9cvjVvnUgGCECPxWcnfW
	80XTH2k5DW5yU+A+LCsZYTNAzY1sun7F4kOKTjTh9TWW55ygSTR18Ypb8G1CH3Z07wkxcKm2fbd
	SUlTC+wuEha+ZjLl3uDDJ5clN7ueRcylEFHB1w85PVIjfgTQdBrfDtwGHG+ZmUcTw8iw=
X-Gm-Gg: AZFdTZcrSugJDFmxf5NU+6mKB229WmWVe2bhOGqBzF9NEqTlBiwPC2gVsZGs0wnu5OE
	4ZR7nOhxchwk5VLuHSX7G/3yP9hcsynvrPpLYSh1I59Xj2r5Us/HhBAIq73zQ+MDZOrZrhy1Qnf
	pC7k/c3oA6WULYxTdfzN2FblgLUs7o6ldTusrbUum57Ii5RLoD7WrR1V/LYWOAKVpLpj9roNS/w
	ExZa+myHFrSiFcujDnIjJ4bKuSN4zRWRQeyiXDLSc7ggu81501mLaObFEBMEPdTPRhRHMoF3uOZ
	VxNyQp2x9p4B9kPMyP2eWZyI0Z4wtTWaaNBhIDvWkyyCebEkDpi0hXxbqbRAp7Dq4oVurdC37IM
	zjYJQcK4ZwCM+yaZEfaNCGqtmjANhT0M9HxNn1XGgHyQniWPV4o4lvW0524r8F0K229DX5cJbAM
	TeVZG8NmnxYHj/uKE0YDVUqc8=
X-Received: by 2002:a05:693c:88cd:20b0:386:a16d:1bce with SMTP id 5a478bee46e88-386a16d1cb0mr27608748eec.36.1796091597917;
        Mon, 30 Nov 2026 18:19:57 -0800 (PST)
X-Received: by 2002:a05:693c:88cd:20b0:386:a16d:1bce with SMTP id 5a478bee46e88-386a16d1cb0mr27608730eec.36.1796091597422;
        Mon, 30 Nov 2026 18:19:57 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386b9bdafb5sm70938532eec.9.2026.11.30.18.19.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 18:19:57 -0800 (PST)
Message-ID: <79129bf6-5103-4a68-8b41-aa447a55b4f2@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 19:19:56 -0700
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
Subject: Re: [PATCH] bus: mhi: host: Fix uninitialized status handling on
 BHI/BHIe read errors
To: Ian Rogers <irogers@google.com>, Manivannan Sadhasivam <mani@kernel.org>
Cc: mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, llvm@lists.linux.dev,
        Elkin Cruz <elkin@google.com>
References: <20261119170424.1512172-1-irogers@google.com>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <20261119170424.1512172-1-irogers@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAwOCBTYWx0ZWRfX5nbDgfxF/oN4
 ENJzNMYD7KK6JHwvzoa2w8TYsOjHdK5FxQyGA8ny7iRG99clfErX5+v+Hu3onpXQ1rr5qmdzVZY
 gHM9GpGWD1rl10ZzNxPPPL77a5w3LHDXGsDhwdFgLLITT8+kFrWeXLTBY9j1XwjwO2e3XSZNqTw
 j3Xtti2aArXJ9+KlJqEw7j8ybNbHCxQKB1XnDjk1CYVK0hHw7FyKBXKjUwksyaQQi1WNlFDvuZA
 CVuOyGBHqgOwokbwN+NsbMxq9jXhIjTcURhBMuNEAeAZxFXOWKkEEzfMiQgFTc3sbN6r0FQIoz6
 3G+1PnBJh/RTFZeEsFUMYoMfsOOEvbq0qtkXTR9AUVV5mAz9C4Hylhvnep1cJZFij4ON3WJmKht
 u7yTKjzSAs2RyowYKgyfdHoSNp1AlPZ5nmurGOFWJjXEWSjGGHKcuwwGBBFz/mCVO/FOw6Ryomr
 iMmASqdfgl7e7Kh1YtQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAwOCBTYWx0ZWRfX08ehBQFiPTc1
 TWkQB0OMNx1W3SoZks1EPRmJWEZF2e8VcbFCctS99NepTOBpj93fOnjeZx4AmmX0r+q4ikAA84l
 GpRv0nnVsWVzYWaOypmP1I7f6KhuT8Y=
X-Proofpoint-GUID: xZADABRiRjFRiyqR2nYL3_Qj-8sfzrRI
X-Authority-Analysis: v=2.4 cv=dvpOmFg4 c=1 sm=1 tr=0 ts=6b0e2ecf cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=1XWaLZrsAAAA:8 a=EUspDBNiAAAA:8 a=vlpPlc9-J1Djpf4wdyoA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: xZADABRiRjFRiyqR2nYL3_Qj-8sfzrRI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 bulkscore=0 clxscore=1015 suspectscore=0
 adultscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010008

On 11/19/2026 10:04 AM, Ian Rogers wrote:
> mhi_download_rddm_image(), mhi_fw_load_bhie(), and mhi_fw_load_bhi()
> poll BHI/BHIe status registers inside wait_event_timeout() using:
> 
>    mhi_read_reg_field(..., &status) || status
> 
> When mhi_read_reg_field() returns a non-zero error code before ever
> writing *out, the short-circuit OR wakes wait_event_timeout() with a
> positive return value while leaving status uninitialized on the stack:
> 
> - In mhi_fw_load_bhi(), only tx_status == BHI_STATUS_ERROR (0x3) is
>    treated as an error after wait_event_timeout(), so any register read
>    error where stack garbage is not 0x3 causes mhi_fw_load_bhi() to
>    return 0 (success) despite failing to read BHI_STATUS.
> - In mhi_download_rddm_image() and mhi_fw_load_bhie(), status is
>    compared against BHIE_*_STATUS_XFER_COMPL (0x2), reading uninitialized
>    stack memory if the first register read fails.
> 
> Initialize rx_status and tx_status to their *_RESET (0) constants and
> require tx_status == BHI_STATUS_SUCCESS after a non-timeout wakeup in
> mhi_fw_load_bhi() so register read failures reliably return -EIO while
> genuine timeouts still return -ETIMEDOUT.
> 
> Found by enabling Clang's -Wconditional-uninitialized on an x86_64
> allyesconfig build, with AI coding assistant help to audit the warning
> and prepare the fix. Build-tested with Clang; not runtime-tested on MHI
> hardware.
> 
> Fixes: cd457afb1667 ("bus: mhi: core: Add support for downloading firmware over BHIe")
> Fixes: 6fdfdd27328c ("bus: mhi: core: Add support for downloading RDDM image during panic")
> Signed-off-by: Ian Rogers <irogers@google.com>
Reviewed-by: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
