Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797429096;
	b=uDso7wxL1wyedc0GcwkXVw4yQsklYKsk9AvwpmxYgxxIE4xpYbT7+D8DfoX3mFqYynGb
	 bFX9Wlzo9M0/+TAl0MiDqlMG67pyhoXi+7n/2leRSqX5giuee8/OMyafZ5EAcULgyohbm
	 iK/odl6ltDps2hOIMHmmHB5qVIWMFi3Dnukg2yRYkSFSTdjXz0HtJyrh68o8h1bamA43b
	 niVTZo0FN9aEjS12d0Iwb0PXcoWx5db+05tGy8bFuAy8OG1m1bzTjEGomnXuoAh/z5cpG
	 Quk3VTYXO1oTg8WjkqcDkvd5b7J4WeTU5+Loqn90JLCA0kNcYFBBagzKwup0HKqTHOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429096;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:Reply-To:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZLl0qvpqBMxoSnCPN/blvnc8E1YPi/A4/5P6VgHHQto=;
	b=rtZJ0YYhd2iVj5PmVSQhcOdIo5wKBzFolqDSzlxrG8AndvXEUEIJa6nCnjH/9UjbQQkx
	 KVLvalYSs/A/qZVT78kjFJ3qP6eIaPugnExSpNTOCz6najHFkY974B7m/JK6bp14wQ/T1
	 0EcS+sACf0Aa3b3tdgiNxqMi6tPN2ucQILYnOmdjXzMyJyTb62Mr02OmORrX0F3/0zQKa
	 lxOiLjr7fgfbFL2PljONvaoZFaFHj9OzfQr4TpwJ0/UM1LUyVcXrNSxmbhPxSK1vcjXlW
	 Tnei1eg0SEkdA2xbHj5oQep9Urt+QVl6c2iJqYKxiactQk4Eno3IieJiMAvE4DyC61Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QUEAk5yw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dpPVxFPd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7276C606A32D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:51:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7276C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QUEAk5yw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dpPVxFPd
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb3bs3380445
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:51:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=
	qcppdkim1; bh=ZLl0qvpqBMxoSnCPN/blvnc8E1YPi/A4/5P6VgHHQto=; b=QU
	EAk5ywDeUJYAOoo533cC+eLIpGNb8Ze0RAZ0bedcceeIOXRkSmmCZNUPyrWG5/s0
	KI9LFcrlsWAw/nl1UxOqyuuY4EvsM5zQQh44wTd58cflMwLbbq/Pymz+X5S08QUk
	PZaHIWnjk36ggSaxYaNzbubS+VEFTs9DR8xcfTzki0jaCia4JGQG1Jq98kIzN00c
	PcJ4msPMiC6WUINQ1cNjdw/PMglkGWB/w7ID2WNViLrM/vIXzI911GLMcQ95cbrW
	j9aYmwek8JH8NKoqkK/yewD4ZKgrCbvQRtpj93+c4v7ThumDV4h+3NbQPCPK5atD
	kPHxYC+MMO+U6ujlBz6g==
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9a9cdr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:51:35 +0000 (GMT)
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-86619d9dc76so1006275a34.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:51:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797429095; cv=none;
        d=google.com; s=arc-20260327;
        b=s5bxe95kG5AFXoHJ3YrG9B5ggubeofuK4ZxuRSPRoSqfALtT0bIvhCQwxXlFdNaG1r
         ChZ2gEbjFp8BY5vWKfm/OjmCbnrDfCmuFMDQbX0J+w9qNfh8oXD+H+FnzdzzUUeisD7f
         fojPmIobPZRFrjNZoDLBgc8IV2m1WGUvm3UYJfSvgHY5BGENT8ZgFR/QfuqmT0pD3YgL
         aMoqIwfD2kGOndoNe3XHkA9JaZ6VtnM+50ZLahYvF3IGqY92wJ2gFMvuGV9HKqa6ycQ2
         CRw/s9I9mji6+nomm4klUbGDJsTli7UIJsapM3SryoofuUYnvsz0D3FtUqTZJ51TSCGn
         xG9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=ZLl0qvpqBMxoSnCPN/blvnc8E1YPi/A4/5P6VgHHQto=;
        fh=DJofuLM6sowq1nyXnpDSeu4LdYzq4/+Ll+0L1BABEZ8=;
        b=nQ5/NyXRhTg1Wq/6vSBjfusCOUbfo02JIG9bQFNROqqdtNyTot/qqp5g5VhPFPQ6Tf
         Tmw7r9dkEKDCzduXJ1X2qsjKpTasPygkrHUfvoSYkAjUHBN3bEJkcGG0itqRsBoCn/7x
         gFhabJSyxLPK7PnQ7Mjy7ta+gzp/45cCx/gdnnFjOf/LFvKaSyXv6lDc0GJGsZOx4ucM
         CNtPBFzYQJYmZ6LA2aO532+tSU9U7Sv/vS94l4lrjaRDiazFRM9u4cHIUmnO6In4H7kb
         9BVfekW/z0GhcMJ1HMHkngmY9UM3apDfN+RMIcU+NunsvuzlH06prqwTwoaGmdH0W3gK
         Iweg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797429095; x=1798033895; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZLl0qvpqBMxoSnCPN/blvnc8E1YPi/A4/5P6VgHHQto=;
        b=dpPVxFPdsZ1XjDG6gQZn455HY9MmhxVRvZl47odTtPIuCCwwVJViUtd1QaXeMg+x8l
         15RYGyn/vrIBvtRKs2YFNHnEMpqeQPloXN/nDDvpGJsVRK6805RspXK4xTjo2ZnEhj+5
         oT3qVh6KszyeZvthhAEHTsPpJ96bEDqOpyg65oIEltA9lMFijRjMFafUrDlIWPSu1JDc
         x4QjBmZ4LRBdbe1gDdfilcbn59iN5JKKm8HEvJUebZa/r7C9B+b0KV9/+m8J5icrdYa0
         WA8y/djFF4OsQ7irDTYWGJwWuzmhuXczbMTA2t1iIz0QX8Wq6pVAcXHvj2IAc6r6Ra6c
         /8bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429095; x=1798033895;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZLl0qvpqBMxoSnCPN/blvnc8E1YPi/A4/5P6VgHHQto=;
        b=Wd8IwoMu/I6nOoqZuhvYClbnboSMUPPMHi0YXr9DC8We0a2eb/oMk+3sT5ZHnZb6ir
         +otetWWG1RmWo1DkRILPkjuBL6+q9Q7OzcUgd1pLFh4jh+YhMxMjNjs56Vo0tsVhhK3E
         4AvBDQ4U7f9Ziz5TwfUznal/O2lqgZ2f+h25ARxNIqsUHSOTod8bSJF7502bsZfwqPkQ
         r8v1IXhjlgXI+1ABPeE2lQGjZr1SXj4pBDshpIhJTxGPqksWO2/7MCvQVMckuNHMCGDt
         SjieqgGIQMWAuw0cWTEVSa1VV343n/H2Ii9mJwtt8sm8N/HST5GBiScigFVJ9iyrwzbk
         B+vA==
X-Forwarded-Encrypted: i=1; AL+hErEzRcA90EJ7QiwloXI4AWwjT5BHXNV1d5Bx81V70uQfKcQCDaHSBVI1/BTyky+3GnR5urn0ArYj3tnMq5E=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9Fq4xU+zlDWp99/8U4T0AsNWa/SNEnMRtef7Q0OCB7Y1yGVir
	sImRztV7l6YQ6YjlkPkJvnJtHFZJWBdj7rJIRJfvX+IZqK6M89bjns08eTekuRyJnIIK0AvQYCo
	W8LR0NYEvDlInwOfPXD+rpbh/M3/tjRe0x0M+xuZTr4RZK1pZZUIaCS8mfhlb8rxZL7Its5zN3P
	qyt8o1PvRI7SG5ZQ+lBZ6sv94NtO96n/FEG1qOe6OLGw==
X-Gm-Gg: AZFdTZexfhNaaPRH9dyYHMa2CddUT1zmOPKEVhU82qJwJuc95pzq4Phf3wFURfdJNh3
	B8rL63OVmgwNiWlPwvmKUFgcxzlyI2NUA32ioHsLY3ejMg8uRd6o1JDDwunsXyQNzWbOw01Po9z
	7NuNR5H2xL0gIW+TGd+GuW3pWbbXOSsCoiMuZSq3FT8qQbMXnn6R70Hvmtcmd8PpAf3V5V2CFTd
	c+DpT2DVbI1oF99QX8BT9lyACtHrCMo
X-Received: by 2002:a05:6820:c3ca:b0:715:21d1:b70 with SMTP id 006d021491bc7-71f5c9e12d0mr1590784eaf.4.1797429094702;
        Wed, 16 Dec 2026 05:51:34 -0800 (PST)
X-Received: by 2002:a05:6820:c3ca:b0:715:21d1:b70 with SMTP id
 006d021491bc7-71f5c9e12d0mr1590769eaf.4.1797429094204; Wed, 16 Dec 2026
 05:51:34 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CACSVV00Gev-Mp6+2VYYPAaTE5VofL-PA4-gH3EvLRpD8Gd0ZHg@mail.gmail.com>
 <20261216104355.707-1-arpe1618@gmail.com>
In-Reply-To: <20261216104355.707-1-arpe1618@gmail.com>
Reply-To: rob.clark@oss.qualcomm.com
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 05:51:23 -0800
X-Gm-Features: Aa3M54pGMqoP0xFufxKWh_ue8ujMEayAtlnp7kf2em3yh_rltHxSayBgnPc94Xo
Message-ID: <CACSVV00+s3m5=phLTiuQ+0Yz4DZY33Ghq6Z-2UJ3qFuEgBx=cg@mail.gmail.com>
Subject: Re: [PATCH 7/7] drm/msm/gem: Add VMA map_fence
To: Jiwoo Kim <arpe1618@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        freedreno@lists.freedesktop.org, Connor Abbott <cwabbott0@gmail.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b229767 cx=c_pps
 a=7uPEO8VhqeOX8vTJ3z8K6Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8
 a=mzJJ3WDu3cm1Qpe4F6oA:9 a=QEXdDO2ut3YA:10 a=EXS-LbY8YePsIyqnH6vw:22
X-Proofpoint-ORIG-GUID: xzVnrylkN0owPFo6hvt9FN_Xwob15zQJ
X-Proofpoint-GUID: xzVnrylkN0owPFo6hvt9FN_Xwob15zQJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfX0hWQCkWmJGD1
 7vNPCuMGBxZBKbI0TX3WP65Gd4aAqRBK8eBnG2Fx9VOWOkgwU03VEND5FSgpYZO0m8OhiTt52K6
 A764lOK0heFP03AIgg2ya+VyEngzXOI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfX0P1mvRn1iGm3
 0ME03sKlzna6j9+9jQJMPXgvKZiMew/ck00yIRvdCybw4ffmNQpDie9CEb+eEhiqkxg1NmO+/fK
 1/kd+QXIkpjbU8u5CNsFmrzaQGhZl0RsdlrbQRNu46JrQ9YxBXBocPzzNh08qacSJDCuIFnGben
 DR7ja+f/4OaHMk+tGVYl6EGRum4JTjZQnw1x+M8QBO7YwR1PN2I9Buuh7MeI2IcdUk3qHK551+r
 rU8wcL+WZZNrvM2BfQm6TwZotXtN04iKQrxVJ638KpZA2bDj4mmGWu/glsLczKpAQUi9WwJNUVX
 sBnBzMmFa4VA0TG8h8/PUeNZbGjnxpMSOD8NhlSLepqh7BRkCF7GhVU8gil60WARnjwz6cpkXpU
 2DtxGF1fn+G4iqWMjHjXu1Btg3ba2MUY5muvYdfq4M2Yhz4JVhxJO9OORtJkoT4cWI+VQQd189u
 XlknD+sRRf9MJSQoOdw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160055

On Wed, Dec 16, 2026 at 2:44=E2=80=AFAM Jiwoo Kim <arpe1618@gmail.com> wrot=
e:
>
> On Tue, Dec 15, 2026 at 7:10 PM Rob Clark <rob.clark@oss.qualcomm.com> wr=
ote:
> > It would be kinda nice to have a singleton "already signaled fence"
> > that we could plug in here instead of using NULL as an "already
> > signaled" value..
>
> dma_fence_get_stub() returns one: a reference to a static fence that
> is already signaled.
>
> If msm_vma_job_free() put the stub in map_fence instead of NULL, the
> remap would copy it to prev/next as it does now, and
> vm_bind_job_attach_fences() would leave them alone. Only VMAs created
> by the job itself would then have a NULL map_fence. The check in
> msm_vma_job_run() needs no change, since the stub is signaled.

Ahh, that is exactly what I was looking for

BR,
-R
