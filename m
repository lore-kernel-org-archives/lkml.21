Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797027054;
	b=zoqM5WbJsb0qoQWyr5xg744j8AdQeso2MqmWpEYEO+x3bubf0WK4h2I18wMZfB+RNvCd
	 n7dbSBdipSyynGK6srw2jnCCYnJ7rDL9wkTuYyRvz5q8GEbhSk8YrnrFG8zE7jACovr/I
	 UtqfiIN92u5DcHzs4hor/5BEJ7Dascn9QqvVyoXn+RWrXJ84m7GukaO4dZmvWVZDlAHsG
	 1TG1oGpxed0wUNSQvSPPt8CwxFpoAKn4saTLS9HR/efG/+PKs/H2Ve7hODHoj2dYEHgHm
	 oBytmC3YRuM31x9TsAt2nizWVeNJgV5Q5H8Syc+ppoiF77qlYx0eDiUYtXDhAUjMI/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027054;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EcyAPXfnmTl6WE6geryWAKkj/EPJrw3Gi1wHzLkuQgI=;
	b=dV99hCp7aoHNK/oQT4Xmuujpg1jb4KABqCUUoTdCvT3nGehI2xnOLO2vDEbEv5NWtpLc
	 qJyfN0RYEk0MWqY0endf+q9i+cJXvS/hTRb3CpwCZBf2khMBOcFMDD0qHqX8gE0yyRHos
	 ro99pRU8kbzxBSTR7JrlqpXqvMdZ28K6xM36dVdq/KM8e4Yk8dTk1jxu0toRB2P3MjUqP
	 EIHAQa9Z/yu3RFyfWGrE0f3XIF0f6XblcCImz8ZLlHyB8fJh3ee6sUSTTEHADsbL6C7jo
	 r54Y/Fmq2y23P3VpNE/R9OaYvssvDT6rzxEC11VxCEFeh6fOjrtqRdkpMocxmS4Lb+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p6oRjKLJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HYb6+jVa;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18DC4606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 22:10:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18DC4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p6oRjKLJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HYb6+jVa
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBK7NvP840506
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 22:10:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EcyAPXfnmTl6WE6geryWAKkj/EPJrw3Gi1wHzLkuQgI=; b=p6oRjKLJNEhvfmVr
	8W/Cdm/H+9Ed1Tj3rj0D2THU/Ra0Qcy9+HiXZRBPVWO/XWkVwiYvPUdd6qnCh/H0
	sGBQ8uOXwxHuCampyAENIOND68/r/ao9iugZvDA7Ic2HssqpFt/jod+RnBmVkQqI
	aID5dvTbT8CPGnTF0XAtekcRg+aRnv9IUiwj6w/qHcXN0ESb2OnrF6RVDN7/YgxM
	a9hQ2GSszB+qwu0JUR136K6Fn36/TqkQxdVA4RwZxL34tchQ5tuON52UXL4Su1sj
	Yt2bA87ldrTIr6F+62NR9zc3XgzQguueedjC3VlZqBaJFRC7blLzTqoaCRFcwqzi
	6GXMow==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgp6brv6n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 22:10:51 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9a137c61bccso164458241.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:10:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797027051; x=1797631851; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EcyAPXfnmTl6WE6geryWAKkj/EPJrw3Gi1wHzLkuQgI=;
        b=HYb6+jVaoRvb473aXw7Nw8PPzFB9Wu4qItwVgDsaYelxgR5V5yzNss5WAz79bBZM7/
         1SIGJf9NbuCgGWsZyddTezIDCBMzE/I/i6YXwlni7U0G2T9JwodaDY5dTU9mAgYSecuK
         OJPYCOWnZoB75Xs/aHGuXakezdWkcu3eVMNILFmXkBQSEntrJJRuRMxueGRZn0KnEH2k
         +5X7dCo27ZDr16RqXQiOdbpPqE4UmNwBwOpYL3iADPXIDZMhgDKlyewzkCahejIS9rhN
         uaBwa+sLNSc/dgRNEh5x8aJuIn8UTo0MUC8djQargxFZ6PWLWpYQEOrwqq2Z2vixRbt9
         hiZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797027051; x=1797631851;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=EcyAPXfnmTl6WE6geryWAKkj/EPJrw3Gi1wHzLkuQgI=;
        b=GSASRBelv7irUx3eqPVu7ZXLPkQ+bmQxWMqnGF8C0cRHcGm/fwPmsWBcGSWYngI+pR
         N9xItA3vHo3ALKZdEeY2L3PBKAR4lHScrJ5HZjvoVn+SeX7oVGjJ7kB6F6iTOWjStD4o
         jLxtdBfhPk1ofqbjYjurEap1tECkwEc4nkXFqLlIifBec+WYqWxFlil0Nu8VdRJFiHuV
         nwTXMPD5SIMOxESuy1Sl1Xrh1nFA7sRMRZiYhV41b3ddyCJXZzXX4h3gwxNPhcgGqIl0
         P63uM+vL08Qb015eDoTEOEHbknmsZ2A4THVlBEX54OynE8ZO5C37f7V5dKtEJRPdZD6q
         Z8/w==
X-Forwarded-Encrypted: i=1; AL+hErF+B+shsT9PtrAV0kBER5rBIEHs96Iu1BElYDrPk02qP3bkPYU0p+cMSMk7Gi2Xp2+q0Yjn0l25WysBYAM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfuB9LhjIsDJhhjyyd/wLWC/UWQLLg+MXtK/GOhKwiNambc8QR
	4BGkil4fXvb9sfKWEEeS4OAKgDjZmSQlsQuSeajyjy4rIdQf7YLyxyZCHSIefhccnkiSGppctq1
	Vp4BsyIVHFA444ZsmCFJDkprc5J9Gb8W138TIOdXNOJyEBXk1yJ+iLIHihQYvUi4Wke0=
X-Gm-Gg: AZFdTZcjOfQWFU4mQXegSeRz+kDRSb/kHF4tvUqdriLESBcJoswjfiIMrKE9Ad62Elj
	BWKAvzKYleDDrXf137ENckNAepdYYZhdX6771dnhOk8AagM9R2KRwyvna935+nlTsfnOpZRe624
	r2ANNtxjVLP3NmPZ0Rl7u5Nwq/zCCsJW449yoFHchc4ZoJCFdkExUOgjD/kC1PkctztBPHtqrXD
	Il4RO2FgPe6cHN9ahxLqkft7wBv4EjzUL5vJ2cSQzGdUvw07iC0XX9N96Ymjlx1bQcDjZVG8sMh
	pIX4TdEOl4VFFG9+wUU/bDLu1qsiteVWEV6wEJdhH6HAu0mmtDSaFsbzmPFtJoU7kItLduTnEJu
	s+9O54Tg1GYYHjg2neIaTISqece8HLdFJq0Gz/yx3wNJbT/+pwR9wQ09RWhLZIQIrh3schGWf7y
	Yi4KXAJIgudqOtif77eU3lFXTc72xTYzkB8+j8WQk3P/K5RDHqqGhYXlNl3J/LzfsGQl8pLxK7B
	zNwuLs=
X-Received: by 2002:a05:6102:3590:b0:7db:153e:1a13 with SMTP id ada2fe7eead31-7db729fe4e1mr3172011137.0.1797027051097;
        Fri, 11 Dec 2026 14:10:51 -0800 (PST)
X-Received: by 2002:a05:6102:3590:b0:7db:153e:1a13 with SMTP id ada2fe7eead31-7db729fe4e1mr3171998137.0.1797027050659;
        Fri, 11 Dec 2026 14:10:50 -0800 (PST)
Received: from tern (2a01cb0807de0d00b3e43f06996e032e.ipv6.abo.wanadoo.fr. [2a01:cb08:7de:d00:b3e4:3f06:996e:32e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34225184dsm6744257f8f.31.2026.12.11.14.10.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:10:49 -0800 (PST)
Date: Fri, 11 Dec 2026 23:10:46 +0100
From: =?utf-8?B?TG/Dr2M=?= Minier <loic.minier@oss.qualcomm.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Andrey Derkach <gabin278@gmail.com>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] misc: fastrpc: Keep compute-cb devices across channel
 removal
Message-ID: <axx05vTcQqrsomAa@tern>
References: <20261201084430.398721-1-shengchao.guo@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261201084430.398721-1-shengchao.guo@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=EutHPicA c=1 sm=1 tr=0 ts=6b1c74eb cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=IMhub2P-MAQHQC_nrvoA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA4OCBTYWx0ZWRfX1o8ovAShwCM8
 EBX6sgOUkqmtJfrfcz04lVJAYBlo5RbefhhFH5EEKf5EXzG6Xdeq0Xc6tTNFVEJBK+7yG7PezYt
 m/JqTGTzJMM+HJJT82pP1Ki6JKdkTGiVavfpaG0Cwg1D9x5ToAmwBtZ6z/XrOclHBz46MKtTJmv
 gXGnqhtLmtErr1r1fRmESVXTK9JUij3oyV1xZi4PWRRcRB303gHPV9n67BjaLfQh124qCZ4B1DC
 73KZhEFKhMnkC94NuNbp4bAYMj2tJEGT5fsnE/Peed7mQ21yXFjfKUchoKgaJ1qd4p8B4B/Tfv4
 AOJXLoxoOrK9d3teEeExY7PcLmlj76Z4ZzasqAuyARhbWjaNrlfyGsKfa6VtaOK4pn+NxvEFOT5
 o/8cTiOBaA43iGe+zGDINjPQnys4RwHLw4V89tiymDeinIc4Wn52/ls69pZOAlcFQzzE0Xyd5xU
 +/W97eObHd9qrS8r1/w==
X-Proofpoint-GUID: 7EwOBmKGK04teuY11R7Myu28bEe_0T77
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA4OCBTYWx0ZWRfX03wLvfLhrWaZ
 LOYUNDNhdYGQTHkVP3QXsHZcPAzEznN11p0RlYiWFsxUOC2yBoBZ8B5LK4foGN4Da/O/Zj4Gz4k
 uvSKpqyqXToKgmHUaDS7OboiALdGEu8=
X-Proofpoint-ORIG-GUID: 7EwOBmKGK04teuY11R7Myu28bEe_0T77
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_05,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 suspectscore=0 spamscore=0
 phishscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110088

Hi Shawn,

On Tue, Dec 01, 2026 at 04:44:30PM +0800, Shawn Guo wrote:
> The memory of an exported dma-buf, of an invoke context and of the init,
> map and mmap buffers of a fastrpc_user is allocated against a compute-cb
> device. Userspace may release it only after the channel has been removed,
> e.g. when a fastrpc daemon closes its dma-bufs in response to the remote
> processor crashing, but fastrpc_rpmsg_remove() destroys the compute-cb
> devices right away.

I tested this on the Glymur CRD, with adsprpcd and adsprpcd_audiopd
attached, 10 ADSP crash recoveries (remoteproc debugfs "crash") per
boot. A boot passes if there is no oops or SoC reset and the ADSP is
running at the end.

On v7.4-rc6, ADSP recovery resets the SoC (PSHOLD), after a NoC error
in some runs, and this patch fixes it:

  v7.4-rc6 + 7b982a5e39b1 ("ASoC: codecs: lpass-va-macro: manage
  clocks in runtime PM", for an unrelated audio reset):
                                              3/5 pass, 2 SoC resets
  + 81b3908cf7b9, 112dc91edd51 and this patch: 8/8 pass

For v7.4 and stable, this patch needs those two linux-next commits
("misc: fastrpc: iterate CB nodes manually instead of
of_platform_populate" and "misc: fastrpc: move ADSP duplicate session
creation to the driver"). With them it applies to v7.4-rc6 with only
the context of the fastrpc_rpmsg_remove() hunk adjusted.

On current mainline and on linux-next, which have 5cb8f2410bee ("misc:
fastrpc: drop the DSP-response reference on channel removal"), this
patch fixes the page allocator oops Andrey described, but the ADSP
then fails to restart after a NoC error in most runs. I reported that
in the 5cb8f2410bee thread [1]. Without that put, this patch passes
everywhere:

  mainline 03b7d7c0643b + 7b982a5e39b1, 81b3908cf7b9, 112dc91edd51:
    + this patch:                             1/3 pass, ADSP offline
    + this patch, no put on channel removal:  8/8 pass

  next-20261210:
    as is:                                    0/3, page allocator oops
    + this patch:                             4/8 pass, ADSP offline
    + this patch, no put on channel removal:  6/6 pass

The patch doesn't apply to linux-next as posted: there,
fastrpc_rpmsg_probe() creates the CB devices before registering the
misc devices (create failure goes to err_free_data), and the
err_depopulate path still calls of_platform_depopulate(rdev). I ported
it by dropping the err_invalidate_sessions label and calling
fastrpc_cb_sessions_invalidate() instead of of_platform_depopulate()
there, and in fastrpc_rpmsg_remove(). I can send that diff if it
helps for v2.

Adding "misc: fastrpc: fix use-after-free of fastrpc_user in dma-buf
ops" on top didn't change the outcome on linux-next (7/8 boots with
the ADSP offline), so I don't have a result for that one either way.

For v2:

Tested-by: Loïc Minier <loic.minier@oss.qualcomm.com> # Glymur CRD, v7.4-rc6, mainline and next-20261210

[1] https://lore.kernel.org/all/20261127104354.8452-5-srini@kernel.org/

Thanks,
- Loïc
