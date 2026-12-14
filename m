Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246672;
	b=o+GPvTkgko1ijQbgFyI6AzIPGp5YoOTwxAjSMTds9GzBx04/P44ztyGIMbqH3nI3MKqf
	 9zm42vsuYwSOdE2hU5YE2TR2BVNDhVyeHwG2OdZYxpEtlniC1v22CvFjAdVOqHBkirR9w
	 KmYPn5MqoG0HTPsjYcGWRrhA/rOjjwyy1Ml4lpRNCmLDZPHBFT2gUg+HWMP4smNSqD1a6
	 J3J/UsY6NitiAHep2CCUIkdtELO2+mh0YojJKUqKAazb6+JtSdPlqedl75Uw+NIA0uxtT
	 CQ0UGutGSuUkA9/hXZonb90UAD5F5FZ6yg0HoqtP3RZX8IZ/KItngccaLRxA27plZkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246672;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=STIR/zWd+muv2HZzgR1nOfne+GOHWrjfy3Hyphynoao=;
	b=KTHPilSrZBnIMqdb4Fzd9TakAVum1oG/a/ljey0n30Opyy7VuyrB+3S8H1ytMv3Q6LcD
	 P+LxTwKt7/nHCYjfq9vx3OUwRP/KqJKdH8eMg4x+loWBGoP9ys10i4X3TLnRwvTBHPADH
	 khuX4FXOSInT7siPliC/b5aou2NsJ+SGhUZpl99SX2V212IDv2OKEF4Ids/S/wSkKAbBU
	 UNdMB/qPXqlrZLMXHQdNIVfK5QseH1jpWg5yVgPpgo5eOromeH2Sfg6MReVK1XRvOwcZC
	 cq0YPSH4FY491NMnzj8UBS7xx5JwMYVM4Pv7HBHCuLPqHU2vCmIJa+N6DcXzH6tCtCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kKuA9IBJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KCMp3FIt;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C046606A6AB
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:11:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C046606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kKuA9IBJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KCMp3FIt
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEAhDbW2707089
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:11:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	STIR/zWd+muv2HZzgR1nOfne+GOHWrjfy3Hyphynoao=; b=kKuA9IBJXl0AR53g
	uRg73SHjOJGV0jeGmXri/64sAxvZmw+Y4mp3wKcq/WG8eD2+CWQXkmPdkk8rWlsY
	JJpvX6peYcrn+ULFF6incLCyF36bVdFn/MA6GecptpyFYnC3kMZe/Sstv/pxykQX
	yb/qiIcZC2LZt6Xso50XGyqJvJJRcDJys2dXn1HQiF7odqkh9rhhhmkG0BHObU0m
	z94ciWh6hhAz2p0MG2aCgEOiMeRTYuQE0epm0+ZbjyMFOp+pUTTTNThQskk+kDz9
	4bcG8x5R2GevJqc6cBmSW+AcyfDKFBLHQvUvko+AtF8R91sWffZGxOKo3xvmqXsA
	E74B8g==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jja1gs8ec-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:11:10 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9495e11a684so67138385a.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:11:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797246670; x=1797851470; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=STIR/zWd+muv2HZzgR1nOfne+GOHWrjfy3Hyphynoao=;
        b=KCMp3FIt62S8G3lhpWU3jhmcDwURnRu3MdCWD8M0G7DJndlBdMeT1N1De2qKxUArZC
         MjV8MzSVG7k5CvNrMZciWnz0sBBKF1L8+DBqovVRaGVFyrn0gVTkjzUc0M2911gKrvL3
         vPZwBpUNwinKz93WgPdtyZXdCFhGx1ifsVGxBPy8VKsekjncIrg4JIoLZAOpZ4kyS+os
         06TL5RVSkQtc9KpW85PMmPn1sy9t2TFnNfouNwqF/xpmSbz7DZil2YSwMAinMHw5qKvO
         Aas5qpNGIbq5iNksTPd6DZud3xkVQyHGCKfmwMtVT3SJOGPLCi+eHTKRp8lVhrGiGeSu
         1upQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246670; x=1797851470;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=STIR/zWd+muv2HZzgR1nOfne+GOHWrjfy3Hyphynoao=;
        b=g49ESxMevkVHjIyal9CJ7X+h2GR1g1Juim0FkvF/vIUzcn94lPDOqMxB9q0VmPNnHN
         fzBbBmeBLrnYZ61OUaBTGy5f/5hBMVujHhWssmVM+YVREIOAdRUDxeN1pe23HLEjv76a
         vg7NClTi+yBMqUtOTlJQVz8orqXdYoZanf4l3sqgp95Uv2e1eb5012fmSyF3JiUE+erl
         9KATvPX+x6xL071CjNq/6FmoaxgIAHpo6Pm6LfTREmD4uQk+d/AAHGXJFmsGermstQ+h
         tZlTCvyh7/qLMq9fbJBPnMDl2rRbxDCZNdu+pv3nTdBIl71NUdLzA/U00EMD7HWtkwrj
         ITNQ==
X-Forwarded-Encrypted: i=1; AL+hErG8fZspOYyOZFdCOryktwXFI7zBpTk4vMbJGfm4L15nIpkxNmKuNCH5KUh/LC6Zya+GglKZg+cBvfOC9v8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9tHs6QkQIB31Walh9D1ioeFGLn080lQpWvhSoB9CvhL2Sc0RJY
	zpJL1hKWX/Y4OrIcttJB3iiW8Ul6kojSBwKoGZ1xFTS2Z1a2FeugvbhmaidlqcPc2Ulay+WGHpb
	kgZcNIbNbsE+Br+8DdAyR/EsahBgPOqH+jBCvbDXuhdTw6s7EMod5qyC4iOGhp/7QnDg=
X-Gm-Gg: AZFdTZflvQ8cFcwC05zsLBqZGiXwTvPWpAUZQP8AoDAANBhirh5UodcjLcoqmaKBvdK
	7kSkQueU3uRt4tbcVLdhEgCU231sTxFloqCxu99C4olPglAI74sdOVzil8TJlZWBfZy9ezqln+t
	FQTEOtrignUyc05DTSvO9kNXMZEA2J68jE8FHi6Ki+YRP79oW/pVk1tvwmUKgnpfgZoAsXj1W95
	vLH79chHVNFfP3o57UmOaQD9oUPl/g7xV4OAEU1kRxMnvQWo9taSgePDCo5V945SaM9gjc1/VzS
	btLmZAAhZwGCp5C5NGJd7bBbp1LOyQ99QsS2Wt+FgmWucqabQLcRlxDCTx5TOE434OceHqy3O6t
	GEyTrJubBj199FkcLnXF3tdnm+pjwFSOXV0/sC+TNBAso7+ycLfLDVLqdKdwymklVSb0gpTA=
X-Received: by 2002:a05:620a:a8d5:20b0:94c:9538:2f0d with SMTP id af79cd13be357-94c9538310cmr471677385a.4.1797246669498;
        Mon, 14 Dec 2026 03:11:09 -0800 (PST)
X-Received: by 2002:a05:620a:a8d5:20b0:94c:9538:2f0d with SMTP id af79cd13be357-94c9538310cmr471673385a.4.1797246668860;
        Mon, 14 Dec 2026 03:11:08 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40db0fdfcsm1892191a12.23.2026.12.14.03.11.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:11:07 -0800 (PST)
Message-ID: <9ee536b1-cd8a-442e-a05c-ae6f1ac9478c@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 12:11:05 +0100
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
Subject: Re: [PATCH 1/3] misc: fastrpc: allocate the session at attach and
 create, not at open
To: Abhinav Parihar <abhinav.parihar@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, Srinivas Kandagatla <srini@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Bharath Kumar <quic_bkumar@quicinc.com>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, quic_chennak@quicinc.com,
        dri-devel@lists.freedesktop.org, Arnd Bergmann <arnd@arndb.de>
References: <20261214-sid-pooling-development-v1-0-e2d93fe7640f@oss.qualcomm.com>
 <20261214-sid-pooling-development-v1-1-e2d93fe7640f@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-sid-pooling-development-v1-1-e2d93fe7640f@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfXygrfSBY9RSq4
 36w0K1blUgMyE/7k/EBPfsV/Uh3Q1+3O7PGYL/YeIDLM3bNjPFbFJxlQYBmLbiRC70I0wcdtwg8
 O3mllIkwHbA94pmgDNeJJodNohCmcglFIVN35sKsaA1zpjE4qNazyBpP0h4zD51vc9271FyOT3o
 2QB+zgvOq7SKHSm1/2vSP5oi2NusGCodUx6O2S4qY2r4c+4j3WiLZ8U05J+4emacuXjiDr+0v1G
 k+GXxLhvuDvFbFAHdeqnlQfKMxva/X1QDg/DFJ9lki9Bh7nSYRZ1FykHLZbqsAmaNxMSPkq7TIB
 I3Wy74GMylSNsJCzWAHERjeBUtvz/4Zexoi3YcKTo4yQFmufQnQlRnH3Ezuwl8yqHvnWh9cIe5r
 1jjSSgfsn3uYDS5ndHz1I56KovefKvGpD1P6qQqsdiBgFWnBZxD3lWDQZIc2w16b7TKm7JzwX3H
 qfdvvxvp+TP3gk9Jmxg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfXyT8yhl7AvE2Q
 Am/dKuFpptbPEgB5qzHGsaKl7yVh1ZMBvSvO9smO9Zl6tKI0jqSnMQnE2W4LbYWB/TAzEC+mwvk
 3Gix3nbG0ez6QrWRB+x6s/KQqxW+XXI=
X-Proofpoint-ORIG-GUID: Yf8kXH6WV39mD8RGU0iCeynb2tMqrhY8
X-Authority-Analysis: v=2.4 cv=Z4h5j3RA c=1 sm=1 tr=0 ts=6b1fcece cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=dAeWBbdRlMpz4ACmskMA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: Yf8kXH6WV39mD8RGU0iCeynb2tMqrhY8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 malwarescore=0 spamscore=0 impostorscore=0 phishscore=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140044

On 12/14/26 7:09 AM, Abhinav Parihar wrote:
> Today open() takes a whole SMMU context bank (CB) for the file, before
> the driver knows what the process is going to do with it. A process that
> only opens the node, or that never offloads, still takes a CB, and open()
> fails with -EBUSY when they are all in use.
> 
> Allocate the session when the file attaches or creates a PD instead, with
> INIT_ATTACH, INIT_ATTACH_SNS, INIT_CREATE_STATIC and INIT_CREATE. The
> first free CB is taken then, as open() took it before, only later. This
> prepares for a session that depends on the type of the PD, which is known
> only at that point.
> 
> Attach and create allocate once and never move a file's session. A file
> that already has a session but no client_id, because it allocated
> through the device fd, keeps that session and gets its client_id. A file
> that already has a client_id keeps it and its session, and the call
> carries on: this is what a retry after an interrupted (-ERESTARTSYS) or
> timed-out (-ETIMEDOUT) attach or create needs, because the DSP may still
> be creating the PD, and release then sends the DSP release call for
> that client_id. Any other failure releases the client_id it acquired,
> and the session unless the file already had it.
> 
> Attach and create decide the session and the client_id of a file, so two
> of them on one file, from two threads, must not overlap: the four INIT
> ioctls take fl->mutex, which the driver never locked before, for the
> whole call.
> 
> One call can need a session before attach or create. An allocation
> through the device fd, which the library does when no DMA heap is
> available, takes the first free CB for the file, which it keeps for
> attach or create. Any other call on a file with no session fails with
> -EINVAL. The capability query, when the cache is cold, goes through the
> file's session if it has one; otherwise it goes through the first free CB
> on a user of its own, so the file that asked is not bound to any CB.
> 
> The client_id that identifies a file's PD to the DSP is no longer the
> session index plus one, which would not be unique once a CB can be
> shared. It is taken from an IDA, starting at 1 because 0 is what kernel
> invokes send, when the file attaches or creates, and freed at release.
> A file that never attached or created has no client_id, and no release
> call is sent to the DSP for it.
> 
> Depends on: misc: fastrpc: query the dsp capabilities during probe time.

This doesn't belong in the commit message. In fact, the commit message
needs to be rewritten since it's an unparsable wall of text with some
clear LLM smell..

Konrad
