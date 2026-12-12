Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797111690;
	b=Sg/DJWY7/sSHNy+soPdh+fzQjzc5AjRr+966khXrPahlTq4FigLk3U0ChTBreTUx3Xbj
	 0znhEdkQYVpJ93P/My7m72+GByeDQgl8kgczNVopi1WLEp1EcMXcreBYCIiFA/w8sSNWn
	 oP5GYBl5rJ6lSmxKoxRBXatgUEVGDkyoTEqVwSkAIsAOv9ij8FpJx5Y9kgsqAuQQgGYnf
	 wdp8V4dNJUpjBb7+GCbDf9KLAmSkBR315WwXlYPYYmcpAwqAPegERc7OrdOdzkV3aQmNb
	 ca8qffs3yqa09JvVIQphtjmbydXASxtR7LfyzRBxWM0aFtVsTk740s17uZRu9R5VTzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797111690;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9/wB3CXrB6fldfc7nV+DEXps7rgjDUyHsD8PIBgpkKk=;
	b=thzRNbvKuOq4swDHPPOxhXXZ9lXm/m+p+n/G1g6k4UHsifhQjTA5Mvj2A36WqbTgi8kI
	 pRyTTwr0nvmwyJFek+KnHaJlpT13IVQnsYuJdCJp+V5LxrMwheUHLkaqS7Z/bQQ9Q8MFp
	 OQ2nVYyPX990nE6mt9a/unDaxuWfoMsafTo67/7IB3+KiXR/TLxfZZFx22ZmP/HsOOCDP
	 WNaAxOm9Jxf36Gtf+YCl3fgprZvlvCMZoW+CaF+onylv1lWMzKa2SlZiC0NwHrSANx2uz
	 8f8na5DtPif7h8FFBk9ki3ZLdcKenO+00UKCjZ8KR5vw2TLJBGbnIEN5uy9MDo63PVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y1t7RQqG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lg8rLb6q;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A95E606A325
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 21:41:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A95E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y1t7RQqG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lg8rLb6q
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaN7L2188375
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 21:41:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9/wB3CXrB6fldfc7nV+DEXps7rgjDUyHsD8PIBgpkKk=; b=Y1t7RQqG/dspTIbM
	ctNFNOR3KiAr8RS/mmqXMQNOILYdPrdt27Qg11Im+96ES0MnA5ttALhhtaK2m4hK
	28DjH6JH/vVpUDXXOeam2y8RALRoEmgqBouwM8vY+58bfaPWzrjaCDRTLrz+O6XM
	JxyExcqoNL4xGn9Xx7QZZnXk3xX2XbRrtqNs5dGSKnFrXYOw/Oyf/CHXTqi5UlPM
	JH6v2Q90YikzLPg3DH/3eJMZjcxgqQt1UmvK8IqHFlOizKU4Z6wAZMvwuMgeWlwn
	iYisat3B9/NVFYI27+nnM7fXAaA7r9cI++WRZHtzq6mPVjAJKoeaFst9a0QedFvJ
	w1abog==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjq1gec-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 21:41:29 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso3227440eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 13:41:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797111688; x=1797716488; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9/wB3CXrB6fldfc7nV+DEXps7rgjDUyHsD8PIBgpkKk=;
        b=Lg8rLb6q2TnX+ETqXgFo6u8WtKGkD9A5lUHN9DPs6Rkc1UUae4Vmo1qLqevE677Wb8
         jJ3XwHF5M+xm/NBgXDTcQSDEwLPOCxk2NGD0yZKx/zHDTWf3MkYbiCgeyRPQ2KM1gsmQ
         qYsejGA08S8xukgO179z3gKx9OjtQ8cEBaB1dry2WV3Q1UgEMV+ArLrCPL84kH6LBCBs
         /LMVfdQX/aVssNgS03UTqcL0LhUzHAZsl/3d31WtmoCAYFTEm5YYZlZlRhwHzjXIB8NA
         zNqYlByQwaAjxlberXHfvuJKJtrKpAbY0RDrXGOTtNaUCNY9oqrvD6UbBZ4SX/zYk0EK
         G9zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797111688; x=1797716488;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9/wB3CXrB6fldfc7nV+DEXps7rgjDUyHsD8PIBgpkKk=;
        b=cQlJ4DZPelE4aMla+VLrVdTHRda5KuH66rfmlCxzQYhLvNyLnvLhLBrRG9eDi3fVtc
         JKs0xFZbtFCQWlo4FTsQZ0RwT4bELlsr9hsFlbI4qIkp2aAH7dY8tM0JQ0yyITwb8M8j
         7d10Qfr+09NwtfCEHV6fdfrQ71FvJqF83oJIZrpodQlKni2HneYFtkp4bSjk5a+6M0KD
         H7YaNBreEwAmZ7gCbEpJIithTSLhyrOUds04kLkElGFWW5RQYnDFupE7O/IRkxL2sWYG
         Y9Ewa2KSNrXAsugjtQYVAgCrSVZLhwLRnCvMQ7uqnFkyHdSo3Lgx8RhrouJ/hQydZEI0
         KMrg==
X-Forwarded-Encrypted: i=1; AL+hErFZUpWZDQQW7o6AJ2WBYxYi0bibAXbbw9ZveJpDuuTYxa6OAgjG9YmdDZ/Bs0Mw6rFqYMNswZTi9JQQENY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgZlwv4F88uTfm4OOgimVl7kEWX9zGjMGxukZ0KOsOystp+9JM
	pLqTuyzK/R9EOg252QdfwBZu5unqPE6CL7d4Y2VYiczztp0W0jW3+VqRURMy4MICGAW26X8wFiV
	ZplqP4ta0u8WTXE6z+9aZAxmUoipH9zqM+t00aSuaT0WMFSLadXhgmhTG2/L3diFUUAM=
X-Gm-Gg: AZFdTZeNtlC8pOFPWXp6lxdB+j0zOPE4h/LCBzEWwz/sPab0rqmdsfxdwte2b43fdJo
	yJtYLPbBABs+BswpvA8xuoLC10eoKGM5dvpbfyxNOAc+ZeHpX3bjZHS+F6ih7fdez5ziBJf4y5U
	yJq/XGwJtoK/SLUr+/fu1orCV4UK0f2wMGZ2JmpEVsT6GUNswXjmMEB2RbDrMQuVt8P4SbryQHg
	jN48P+EqsRVAPKtFCA/t9+0b0T1J+YeW++VBJOBT0aGPM1AJSoCkm67R9r5kkvCdeT291D7UZsA
	7h+BMLn4c3D+Q7YgcJeRuob9D5Drcfe0GhKbxAzBJ9xzy5upxNDlTff8h0g70LVpo3E2Vken0PZ
	I7WkmxPpmV4C5RS8P6VlrkgaJdj9yoJVy7FVkIllp3Z6ia8Lh0H+HJtVF1NzXx2mfIxlGSJJqsX
	ooKUz2d7ifQJ0MQ64f7OfCNRk=
X-Received: by 2002:a05:7300:80ce:b0:386:b7d0:adb3 with SMTP id 5a478bee46e88-389f6452f4dmr2915694eec.30.1797111688389;
        Sat, 12 Dec 2026 13:41:28 -0800 (PST)
X-Received: by 2002:a05:7300:80ce:b0:386:b7d0:adb3 with SMTP id 5a478bee46e88-389f6452f4dmr2915682eec.30.1797111687875;
        Sat, 12 Dec 2026 13:41:27 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7702c4asm10787237eec.22.2026.12.12.13.41.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 13:41:27 -0800 (PST)
Message-ID: <cefb3816-c935-44d6-81c1-4c0c73bc1a27@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 14:41:26 -0700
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA4NiBTYWx0ZWRfX8VjCkzUR8gW5
 kPWbHi60bnZrm2F1Gpg4fcYJdVlvCy01lGj1rSLHakyHUn3RuHV6fq4y7oFLfXjomafLK7vbNAt
 892CqK/lPOfnEbuL04GSkCQaX8qVOF5qq0xd6hiVVyC8yoBKldnQoxWxw5nHEMR/XNsIqXUQbcA
 AGrd2cU4D4MvOydRPZpF5MbUqU7iXNn1LK3hCUWwoLjmxMz0Qs6+CKeCdLyJhSge+Durs2sr4Q3
 azNF4jiN2hVGZtfie+ZXyTidf/ENXnbsvWIO8Tk7iD9gNM3DE7qYnW1/ulHDnk+iPqqzaLpA5MF
 satltRnRfe5wYQN24YMWC0zNbHy6X3bXIzIrmA9LZE/L/0NsXp4x/K1tTOgHBlZyxWu2A0GnCQx
 8VLGQTt0KC5O/wetS5yh1G32/I1EeA0ll/OliMJd8oOIQRNXHuZte2Hgof1/NfuL0jAO8JqngcC
 ewQ+RPX+UOslbllEJEg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA4NiBTYWx0ZWRfX3onkoCp6Wc9z
 hJbygrAECVytorgvDfSjRali7tJrBUBtkG1rXBI4Wbnwrmx26l5AhPu2RPqbqeZ4cVW8ziFIsMc
 8CxPxepLqk03qaVOSEE3fQxxJMTNG2A=
X-Authority-Analysis: v=2.4 cv=MMz1C8Zl c=1 sm=1 tr=0 ts=6b1dbf89 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=8oOGF9vb3mp8QmWEN_QA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: 7tVWBuUdvcBClrJhD5BbSyGuih2Znrt8
X-Proofpoint-GUID: 7tVWBuUdvcBClrJhD5BbSyGuih2Znrt8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 suspectscore=0 spamscore=0 malwarescore=0 adultscore=0 impostorscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612120086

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
Applied to drm-misc-fixes

-Jeff
