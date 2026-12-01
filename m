Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796091059;
	b=Z8zefOa81jz0Am6pNIdg89aI6vITmsPOUQc0zTh7eCcr4fLzzhP3tCNyyJSKXefrVhp4
	 8vWTJVcNzC/3MtA+7s7/MOW1x4+ZZgGIFl06nD3ofMvKgUktB/NfUL6gFoOYLd4I5st9Z
	 hMFjyzDwzRjJ+uhUNgIo0/LvsvUcyC5W/MS11w/hsCplOLT1sMiCglz3mCCkaP9gtzPT4
	 E5qXGuFmx7+F6APTsczmq/aKDTzTDg1HMvh9OPAwVHUSYz7+cKteFIcT9KYhsTLgQX83l
	 KYx/B+BsANOCIZcMWJ4EiPiYiVd+h3cZyCdrvqD4pKWRacHd6g/cpMbvfxrBhVomltQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796091059;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8S3Cgh/lcIPw/WVVZiOfptj2cwLbTLMgd1PDxNcNh5w=;
	b=wMECFaqiTMdDgdiaW0Aj/qZk1G5fruUMAm9b4lMogcXJzbVdB8/R0u19L/c81BLxEvjY
	 4/7UX3ofidJnrmlF0j3KVTGLqyJScWnb0+qMl9XJvaclm3tYVdEIG3P2ukUCvu1tqTtB/
	 FIss1Gl3q0iTvcv0LynZQ9B1X3IN+9pqSdCWi9H0BjiDH/qb1En+bQq090jN1uc94WNpT
	 XaVWo3E/tobd/QwcdzqNqxzhl/qK3bfJ5u3pXpRvocoxHUPSC8CuI+6bJvu1RvHuN3SEe
	 GidBP3nfmry+dhgUm5Aw1JvW6D67xm3KXZe0YizLVWhZAJtDSvbteC5Cq1Lt9/+UY6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=evA85rCt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZoDPIEkT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A0E0606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 02:10:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A0E0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=evA85rCt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZoDPIEkT
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B10Z8sZ1719004
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 02:10:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8S3Cgh/lcIPw/WVVZiOfptj2cwLbTLMgd1PDxNcNh5w=; b=evA85rCt7A787y+F
	VpORousXhm2qhDpKkfXvhtVreCskoYc7PZT17P3TgRpS/wlQl2EelH9DLw0sqdbL
	Q17m98fTqXICMKyeUT6Ie8YaAivZ0WLH611TVUIBPzNO5bEdX4XYmKypyblT+4F2
	0Bu0muzdd4Jr6uSNT5j8Iefddj+wQTr8wOafqL93BiICGumQtkdJcE5SEGY2cFMs
	vTG1vEqeaOTxzdHLRWpU241RciXTq/I2XRdjRTNua0QGM6SOyvSQlZHRrL1O7Daq
	7Sl3SExiqnD1df+N/MGx2fYtgFPbg7+ckShFaMZShCTGER+ToNaxbMXYGFP66Z+U
	wKHOMA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cpht0fs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 02:10:58 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33713e5e6daso16648412eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:10:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796091057; x=1796695857; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8S3Cgh/lcIPw/WVVZiOfptj2cwLbTLMgd1PDxNcNh5w=;
        b=ZoDPIEkTFBqJ4rbeAZv4lf0MN5lr59ha+HgWxTwVWDa8pxF3GmcUYKzniCxtx6bWPl
         Zyxn0eXWfeeFKytXr0FrUpkBqrYc8ACaXAG2rqhgj9yUdYJnWxcLB3zzQQ49eB9pLPm5
         9Nfl7dcuTRIZZ476AfnOFaORuBwMl22EjX80Pu3QcieV7BBQH9Y+Fgi+TRGadEgZaGnW
         TXlONxaz/p/Zb7YwcwUu4MXO2M2A7YCTOGQ3RYfGp6y9mcGUELQ/2ALaLACdGJWZsZDi
         KaooJjb5I8I/NR/XWycwD2zwHBHIx8Yim91r+2uMO/3XwxwjbXt4wMm5Oar+EFBW24jE
         ccWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796091057; x=1796695857;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8S3Cgh/lcIPw/WVVZiOfptj2cwLbTLMgd1PDxNcNh5w=;
        b=zpBqT1b0xxzwCKb20jKDDpqhkBI7nfv+Z9bP8hKSEfZvoZZyXMW5X1VaXONwtOiUkK
         DoO94108dYJcoXyyG4VZIj6TtwvcM5ZnhIik/Upxb4oYtSKvx2yI2fpV0TfN3d1yN/7Z
         +vt3jWuxOFHdOVDfoLM3XYLSGRZ1o4tutE59ULZ2bMgCEmT/rLg9la6dHFGLSiPeiNBm
         YxxcdxDacQ3kOwVoyD1j/W0fhq+bJLnKwWYKiFi8/3I1qviaoYlNN4Dw55oSsnmVgQ7h
         mRbIq1jeDyYgW7XmuThC5ah6Sei0DO4IM2YgWZHDrZ0obkYcY+AdxjYXa1DozfjuqO6U
         0cRQ==
X-Forwarded-Encrypted: i=1; AL+hErERvK/1PtnBNylS1r40QcA8RX9hUKIzymz6M9yX224/05insF+pLPAg422fUS8aVvv7RxnWVO3tuGl76TM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8t+iKSoPmDy7JU3ZlV5rTT079gbQ44V1fGNhwCQiL1w3WOS+vH
	/276u5TCCHwgppZJ/P7FcyPdAqMjdjygcxMU8qbdT3pmTr7egrx9w5hSi5+fDrTDUCzvtWLzmT0
	6TEe3SdeaaLxUuSsW06mCNEFZkTHKb4hOtSm72FgsvVN62T0rIo3mutTsifOz0hGuHs4=
X-Gm-Gg: AZFdTZdcG71BJu7JhD1Zx5Qdk9nzTNgBMzNJg64K3QAk6o9fF/owHO3j4LkoEUST9T8
	AFLzGLslVXHrfoSXlzu3Jm/DfFNi1cZQ/g3EwwSyUFXM81ZKOkOhLAKRseRg+QWxlp0ltumf886
	2aqj+td7u6BnXUjaqX9zCr9QA8AGT1ptlxOZ8xchyJV5QB4OnN1cfdU5jgnNP/qmU+FDdQADfzT
	ebdUdO/zaUoh9JWBciGaO0aD6dnUuoA06hYF9/tvJgz15fQTGd6IcdF2yBNhyAcmwqhsS/2QWAI
	yqRvoh4To/IvYwZ3aTszttBhzcmGP8yQBDWGOhmkvN4fEF7lBTQ7ETXBmo/pgHJsfDZz5ZRCXu8
	AeUwckQraZc7FqYf98n7qFR+05gG8WmVdwsVQCcYGE6vai3q+SlbDscV+OzqVyk23gnHCA+pPSq
	HeXhUTb8QZ5fblh5QlK2m8Jgw=
X-Received: by 2002:a05:701b:450f:10b0:1b5:22fb:848d with SMTP id a92af1059eb24-1b56f87ae7cmr26575274c88.16.1796091057240;
        Mon, 30 Nov 2026 18:10:57 -0800 (PST)
X-Received: by 2002:a05:701b:450f:10b0:1b5:22fb:848d with SMTP id a92af1059eb24-1b56f87ae7cmr26575253c88.16.1796091056720;
        Mon, 30 Nov 2026 18:10:56 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5568592adsm78813762c88.15.2026.11.30.18.10.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 18:10:56 -0800 (PST)
Message-ID: <3c308428-58e9-46a0-9cc5-6d99870accbb@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 19:10:55 -0700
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
Subject: Re: [PATCH] accel/qaic: hold the dma_resv lock when mapping imported
 buffers
To: Wang Haoran <wanghr2026@mail.zgclab.edu.cn>,
        carl.vanderlip@oss.qualcomm.com
Cc: ogabbay@kernel.org, sumit.semwal@linaro.org, christian.koenig@amd.com,
        phasta@kernel.org, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, linux-media@vger.kernel.org,
        linaro-mm-sig@lists.linaro.org, linux-kernel@vger.kernel.org
References: <1795076088845-1-b103cfa7@mail.zgclab.edu.cn>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <1795076088845-1-b103cfa7@mail.zgclab.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Op/aWC/t c=1 sm=1 tr=0 ts=6b0e2cb2 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=UuN_9RbnIQ-5dlSAKtMA:9 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: y8Z7ZAa4C68nCtSzFcAfF-4VcDlEMH3R
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAwOCBTYWx0ZWRfX5iN4AtfCSSQ7
 6qRg4Co/L94CTTMdh0DqsZFhRToOpwfSyOSdxXTX96XXGos7bgmyeNv5Iai4AQxYgq+D9YMoPPv
 dQhxqslTvSPv0rn14i3Ur3sED1xHFQ4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAwOCBTYWx0ZWRfX6Tj7UyFVHf84
 igsPSkDLoOUnxI4fgTaaettVQKukKozQ6XFGYAGPpF0E30/Eoab7WM8EsMNnspQNkklngsMgFfz
 gPlZ7qbdPXJ/LU8bnmQc1Kp0brOfIIzAvjKnY6+YTklboRiJpI0rLBFp7Yn8tzRfYk2fC1DCjdW
 Awfy+E+d7iU/Y8jZM8OWP9Ax7JksarceQl11bAOG/CTufg7nlBoTRITxXK2TOYjgPRjRRxWy9nU
 hmXmIVBNEi9/CxoYUoKrWpbAZ4kIsM0ubxSZtZJ/2yXgQfAQBUFmRAkRzJoyMOvhwoZSfyhCP6m
 LhzHMQe/QHgvmMKEXeyJpLTZrCR7l+c0bNuwuFxhvMJarYdDMgfOOBwBVRgXXSPXh8lh6SpvydV
 yYWLSoPqvc5exYQjeZe2dRz9q9rRkQ0Kh0yno6FFZEOns/1ViWISIV1i3tjt4uFJ+4uzfKdUlmp
 ClzfnqiPFjK0T0/wa+A==
X-Proofpoint-ORIG-GUID: y8Z7ZAa4C68nCtSzFcAfF-4VcDlEMH3R
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 lowpriorityscore=0 adultscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010008

On 11/19/2026 1:14 AM, Wang Haoran wrote:
> qaic_prepare_import_bo() maps an imported dma-buf with
> dma_buf_map_attachment() and qaic_unprepare_import_bo() unmaps it with
> dma_buf_unmap_attachment().  Those are the locked variants: the dma-buf
> locking convention requires importers to hold the buffer's reservation
> lock when calling them, and both assert it via dma_resv_assert_held(),
> i.e. lockdep_assert_held() on attach->dmabuf->resv.
> 
> qaic calls both without holding the reservation lock, so on a
> lockdep-enabled kernel every slice attach/detach against an imported
> buffer trips the lockdep assertion (a WARNING with a backtrace).  The
> reservation lock also serializes the importer against the exporter
> moving or invalidating the buffer's backing storage for a dynamic
> attachment, so an unlocked map can race that move and use a stale
> sg_table.
> 
> Hold the reservation lock around the map and unmap calls, which is
> equivalent to the dedicated dma_buf_map_attachment_unlocked() and
> dma_buf_unmap_attachment_unlocked() helpers.
Why not use the unlocked() helpers in this instance?  Your proposal 
grabs the lock to call the function, and then immediately unlocks it. 
Seems like less effort to just use the helpers that you point out are 
equivalent to what you are doing.

-Jeff
