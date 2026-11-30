Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796055308;
	b=yLmMHaVH1Kt5niLneiQ2zscQPyx7PBA8Pge+pT3HdnGuqv2SbybV60YFE4Xa6M2rY8XP
	 T08KK3ko2dDXSbtzjB8kdEsTD4W3X0/3r1F4lWKYtJjw9tVTrefuBJr0wRDGC/Z37cp0S
	 rSCJUsuv+9WkXxN7WJkQSlo/7LqdBCn/kwt9BaOqvG2YoAoZNDvZYaw5HRZUSyVWf4bEt
	 dDO5IsW8UU0mCD4agMyzzAO6Q3b37xFJSTZUkrIOAc0tPzQzryuoAWl2Nxqxt1Ix3Dq4U
	 OzerKAmqWqRDflbZmZ7UdR3dZWcRZbVA9dqLRH+lqZ9NUt2nZsq5ZWqlCR1bXMAjm9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055308;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bLcZN0XRWKz6E1/hLq4F8VcM5R4qHq12w18aNefs4m4=;
	b=itbqQjGbq2WH4egA1WZQmeQhy3n1bCZYpcNq66/dDLzLISv+uirHyGAMEJ0/DsQMqULs
	 6jqNrzjo5T0899MAwSmtfdha0M5N8WmbDPda7CP54wuORLUdfqnoqBgJOiY37q3/TYcoV
	 KF2D735q5buLdsCmbRt2F6IxIRR6Tr+3l22Sv5ABATVC4derKNGzBmZfuZbB8Jn8/mUSJ
	 JuNcuDNNS5QUb8fqiuQ0zjJV8t10n9zojadcARZXPWH648NsPHTRCXNqF9Uw/GXoLDomU
	 4k0HKPvj8voyvMsWYdcwck/a6FcdiTuklPI0twIq/CG0p+GoZunnFdCJj3PURtEtRDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hb15ZMVq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="XV/0r1+N";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3EEE606A32A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:15:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3EEE606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hb15ZMVq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XV/0r1+N
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFk5X02836986
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:15:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bLcZN0XRWKz6E1/hLq4F8VcM5R4qHq12w18aNefs4m4=; b=Hb15ZMVqYqVLmkiz
	IHDZ6czt2kcPTRnFtNNGfgVk89vZ71n3x7NCBnB2lnsHvJqUMlyqmEo18PGdC89C
	pFStyBJK8i2cqDnLOcrejujQfO9HyzJ1WB4kuB5WtRWxDemAPIytG+CWmwPGjQz5
	W6TJA9imb23nbUCCxO9+2cd3f6Me5tJ9jnKU2VCQsDjTjmrYXlAWnUwj9SxNXMQm
	VVJF9KnO6lh6lTw7W8ILrRmCkJjE6QzyT1qGB0JLABDF5PIbuLNrT6YaGAcffK3R
	05U+QH7p4Py+wnb2KLLhufARTMpLsVygHUUEs4V5yjZ6z4PJ/3A8rtaoQe0HaUPT
	FwvLDQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477j93p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:15:06 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b41333cb47so9368157a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:15:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796055305; cv=none;
        d=google.com; s=arc-20260327;
        b=WBTYTPsvq5YmXBtBBOFHM2GpRlt8hyO9yq4iiNiB/kxDCuUpJuy38PIega0rXPd13J
         wUGsvFejjmDmZwtFvGD4aFJ02JczlfeO3EST2Q7OGD6qq3PYeyZdVNhloqjVDH5xdMv3
         0eVrldJ07kA/hq3j5so88ttlQ9O9tAbcVuXCUb/TCDhZKZbPIbCikAvEzdj2V5QryXa+
         8kxV9M3fWayld28Ez2x/E7IgWMUslmyJjNTmoHzDyM/iuzX0X/CjN1Z37CFv4VTsOndz
         Glnmjxg6DccajtUlHz6eoVaBotx4fFnYRMUWFTe7rqR5p8DlRkZ+bKdIj9CoqNVNJGuV
         wY1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bLcZN0XRWKz6E1/hLq4F8VcM5R4qHq12w18aNefs4m4=;
        fh=cg4PHVAUW1v0JTmCart2XpXTJSUAp5XuaCG6FF9pkAo=;
        b=cA1IyFjM8zvblf/GJ3aOsMvlgbDvI/38JPr2yg+osU0YP7eykS0R9IRp43NtAaLT7T
         SgjiHLxL0HRwcKCwkrgYsM8t2jCdUSnaL/HjkN9AwKxWbaklmUIrNNSPS464zMKCANrA
         MpjtclrDRd9XOdFHDkaDYmTAxrxdyfewYD/J1sJIJk2xX4J/XIsHZGMpgai0PjIwWU6/
         F33r4eDaAa2I3eoLuvWdU4sOAZ6fVjRCZeODvYriTcoAIGkqJEEhHcPG5WbeSAlgPqpf
         CEVhDcmW7Uoag/re7N1pQcFhbyg1le3k4GmmtVA7eMqweF0SjhBDLOlug86NBtQ2igVg
         JGSQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796055305; x=1796660105; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bLcZN0XRWKz6E1/hLq4F8VcM5R4qHq12w18aNefs4m4=;
        b=XV/0r1+N5I0R8nfhiTf8EvvWtDbaC0d1CjC7sRiinZlr8xmhx7Bmf1SyAyYGTD+GR4
         eiuRm1SI3VuSezyZezxD45DuneIjrcXMV7IXI2HzBQ03y6fkC+NktOk0gXqIZZynVJ8c
         WeW53FuMKlcNpD6e5glslM11hz4xIfXbr69xLTVBW/HqDRq+3qeN1ZiS+ENihydbuxeg
         97sJokEN0Kw0fJHCjmvdNGDwV6MH/GZXtHX5IwL2pXqzRjmw8vpvmwDIVJi9Qw94DK2e
         eLj04xYH593I8LA45nc4e2E/BQ4egHtOLTxS+bL/nuxiAG2rZ2Hwr3ZRuH/hnu37kKkV
         bmQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055305; x=1796660105;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bLcZN0XRWKz6E1/hLq4F8VcM5R4qHq12w18aNefs4m4=;
        b=tGLij35nFG9gxLgl6xYGU3yapyzSczsNzZeqb0RwNZ6tWT6gUI8oHw4ZSFp8BhYgAW
         N6Be4nYlj+QwKVthX5ygzQeM/aDfxclmlqMeLLJTqgUCvexdFlYI2Pyf/k/bT23flynI
         iTpDmYkmE/tzrvojoENlrj0YBZPeZvEl9HaCi9BhJca3gFpZaiHinEz535lRkBUiqvo0
         T8BdSRmFA639el/HKHv/VaNVf5kldNT/ghBw6GfHCc3rKwfs3XZOuAKGmQpX47EnZVII
         RpZvc/hCcyoSgqE3Eb9mmyP1x8Rr+ykpM3PAYVR1EwmlSoLaseiPLf4qKIEWRNfWIzno
         N79Q==
X-Forwarded-Encrypted: i=1; AL+hErHnYgrNU5TUCdakE4PYd1mQfgk32vwKS+o5cNILPOLbEKaBQj1RXpSZQMI/hT7gZc3xbi6yitSC002/Lx4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+9Hi6xcsud4t0a+H2adErZtv0lhAfDZqcRlU+tNq1NLsjT2yEP
	s7Vl/2QGf98koc8kYkSEEuNUlAyVMoXO5x8sIZb3UnCkyFzcGP/5KpIUWq+w0n9yZv1WelDLb9p
	SbZ09vaCfbblOps8Qb0XKHUu/yD9BUI5CSf2+yrxkNg5RkGaAT+h6lUDC5WnlEUTw0l7TtmSbID
	WATcfbg1EkYcx0Ifc0J2BwKDE3EP9y1Z8XADo0gvF9tw==
X-Gm-Gg: AZFdTZd2GG+SUYGqeHoKQcgPimSeNWaON3FS/SSO8nK6pL5mZ6qv0XzKJqGRL0Lpuyb
	a5P2VgmGraIWFS5EiMIWeQh5xtDOKA3B2NyTShkfbfb93SbZq/+vGORONG/LgdySRmeNlBKyVSr
	pTWxg0T0ajFd1Fos/2sltQyvt75TE3W3+bvTyfPO6/Yjg5fre4+fcrqW4kuA==
X-Received: by 2002:a17:90a:e7c6:b0:3b5:a3:4423 with SMTP id 98e67ed59e1d1-3b500a34682mr17428673a91.28.1796055305483;
        Mon, 30 Nov 2026 08:15:05 -0800 (PST)
X-Received: by 2002:a17:90a:e7c6:b0:3b5:a3:4423 with SMTP id
 98e67ed59e1d1-3b500a34682mr17428646a91.28.1796055304856; Mon, 30 Nov 2026
 08:15:04 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261109175441.1180468-1-lcy8047@gmail.com>
In-Reply-To: <20261109175441.1180468-1-lcy8047@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 17:14:53 +0100
X-Gm-Features: Aa3M54pY7_rri9IbwmngSG3i6oplthYYARKOWU22F7wMhIvAOT6c-KLb6pm9fZc
Message-ID: <CAPx+jO9AgSNJaA+wimJuxy3QdZ2gyPwt=4=-9bmdF8p3GOdPoQ@mail.gmail.com>
Subject: Re: [PATCH] memstick: core: Remove the host ID after device_del()
To: Changyul Lee <lcy8047@gmail.com>
Cc: Maxim Levitsky <maximlevitsky@gmail.com>, Alex Dubov <oakad@yahoo.com>,
        Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: C1N7AolklJas6_S9HrCo6XXEdsdD8sXs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfXx67sXEYdBl0Q
 EvrQ3Dhy0kZimDl2boT8+vUYhy+oTJfXWzOWae0bAf4aw85QyX369rCHwTrd1GBHOCfVDuIrY5s
 QBouWWX74OCaFL9lTDZ54DAs9ap+z4k=
X-Proofpoint-GUID: C1N7AolklJas6_S9HrCo6XXEdsdD8sXs
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0da10a cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=pGLkceISAAAA:8 a=HEmezsGEnWkwOriNpQUA:9
 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfXwSTBbO5WQVKV
 oBVFtBgst1SnTOrTef8brjhPDI5Un9LbOaaX3+C6BTS+7DIjlUDzyp9RiusFgM+hzwMyZmN9GUh
 //f/HkJZqBSvqeL+t+Z0GLrXImvvLekHAI6/9R1u/CWMPxedH5OKcGtOkjZaPL2E1S9aN9iJG0g
 HgLPHcHTH+sYIvnI8ljj3fEczEwlrnxGn/mXmG6hr9sOyt4TkEJUoz2uNGaOmiWlWOpQshVGT4a
 EqKry7qw0yX6e8AN3Wo+SZ7anTzBU51SOdc0ioEkOahSKwGdCU8rhJsCixHffw9CnuoZHblXWyO
 xw4JPWWLELsLWCjNSZWn1GPaY+1Z9f2hXExSDTXdBTagZ0o4zB3DXA+fwBi8xYbT/2JfxUAmHTy
 IArD8d64LRKFfup22B6NUHYieBm7fv64kFTHqtO2INJzMgmXU8sr/VaOsyySnOyJw7fE3loGuX+
 bb2zZizs3ghCJWlzt3Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300064

On Mon, Nov 9, 2026 at 6:54=E2=80=AFPM Changyul Lee <lcy8047@gmail.com> wro=
te:
>
> memstick_remove_host() removes the host ID from memstick_host_idr
> before device_del() removes the "memstick<N>" device. A host added in
> between, for example by another card reader being probed, can get the
> same ID, and its device_add() fails:
>
>   sysfs: cannot create duplicate filename '/class/memstick_host/memstick0=
'
>
> Remove the ID after device_del(), as the error path of
> memstick_add_host() already does.
>
> Fixes: baf8532a147d ("memstick: initial commit for Sony MemoryStick suppo=
rt")
> Signed-off-by: Changyul Lee <lcy8047@gmail.com>

Applied for fixes and by adding a stable tag, thanks!

Kind regards
Uffe


> ---
> Found with a static analysis tool we are developing.
>
> Reproduced in QEMU (x86_64) with a test module that runs two kthreads
> for 20 seconds. Each kthread allocates, adds, removes and frees a host
> in a loop, under its own platform device as the parent. Without this
> patch, device_add() failed with the error above 3713 to 4442 times per
> run in three runs. With it, it never failed in three runs.
> Not tested on MemoryStick hardware.
>
>  drivers/memstick/core/memstick.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/memstick/core/memstick.c b/drivers/memstick/core/mem=
stick.c
> index 0d15f48ef51d..98057ffa1bf7 100644
> --- a/drivers/memstick/core/memstick.c
> +++ b/drivers/memstick/core/memstick.c
> @@ -562,10 +562,10 @@ void memstick_remove_host(struct memstick_host *hos=
t)
>         host->set_param(host, MEMSTICK_POWER, MEMSTICK_POWER_OFF);
>         mutex_unlock(&host->lock);
>
> +       device_del(&host->dev);
>         spin_lock(&memstick_host_lock);
>         idr_remove(&memstick_host_idr, host->id);
>         spin_unlock(&memstick_host_lock);
> -       device_del(&host->dev);
>  }
>  EXPORT_SYMBOL(memstick_remove_host);
>
>
> base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
> --
> 2.43.0
>
