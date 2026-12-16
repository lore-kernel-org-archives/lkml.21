Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797390642;
	b=2uhH1NPn4QlbMBFRoUZmdWEqAWIkVsLPNDKZxvvpl98oWk9RVuGhbBEfih1EZDk4xUck
	 UjPDCumhJTLvoOIZ6zo6WgAavYQVxcJj7/t41SocKAnwaykiQhG0/L4CHksf0BC1SqkU2
	 41EaBl5E++UkF472SB5YTh1x8kY2Pl+04OFUHX73pfmxTq+gx1zjJqwbtINUsMd2Hm0fE
	 khtvWsKaxe/MybXfBQ336Ex/4cepWwxQBgNbVLADsyeXwWwwa70iO9lJSNCHJ6EdPdXvU
	 WmBJRpQczmhdxM6V3c3lKXyJBcvukNcw0NGAGSz1m8JxmuCSn9xr9uROfIXE9OYQ7bQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797390642;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:Reply-To:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=r8sKXGSF1vYjobdsiRRa63l+1LIWlmse39u8qFA9VQA=;
	b=xULuuclreHXm7+52uFI+8ytoLkRYFIfwuwJALvMaGjXlQtXZowaDErpw+fLd5NelYX16
	 64csGtUTT4Hq7a1tJXwklR6ms+hHR9bSWvNhvDcLn5bbcX/5Q9n67lxbpk9OKTg01x5sX
	 COq+c+Sw72BRtmcJMXUwNWGgGnVHn7PZ4LZeg1yt7PGOLazbBs+/DmBeiqDcD167jZOET
	 DzLZCWnfrUafK0ixlmBZxEHGOmQlolDxRw3A6IiH7V/41jpk9jF16Cm3pHvDVtTUQgPM0
	 4UYERvANI+Jx5nuU0L/SC96zVniDdOmnHK5lib1GnlohDrwynw84C2CGk471aLSv/3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R9Yafhj1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dvhZE++i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D887C606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:10:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D887C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R9Yafhj1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dvhZE++i
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1b2lZ2939539
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:10:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=
	qcppdkim1; bh=r8sKXGSF1vYjobdsiRRa63l+1LIWlmse39u8qFA9VQA=; b=R9
	Yafhj1VCYNpFjA+LcjUNiCMhS49FwA5v5cxa2UXMhU9ae96C+BG4LvhXRf1P1xIX
	k2aRW2JVKpHZ5dfZGkaaCxdnXZRPFoTsjd9igZDjiUOcbPUu0bJy0e78ykw2/MpH
	H8pcisLrkhaZ27yNrYwUcsSfUAlLDjnRtsOptY20Y8JIrfiVKXz1O1fwLD0fXhIo
	U1pZ1UVXITr9OjEqWMBbJVEl1fU1G+m2cO8J7SJK7EtMACihhNV/Zyyyz4+XfBYC
	r5Ayt4xBLKaajQO1Hukibhk+1vv+5IopFucl8qvVUqWQB/5EkH87V6ExyaAKCNwb
	FQK6W5Rqiw2wS7X820HA==
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f1n30-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:10:40 +0000 (GMT)
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-4c89a0f0972so767349fac.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:10:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797390639; cv=none;
        d=google.com; s=arc-20260327;
        b=logfYu2J5aI4/OFauuOybSOJLFD5rHd09H7ekv/yAs1dd5Om7dPUYmRGo0MUxS2tSB
         snAFOlz7MnAGKcolIHRIU/rPuXaLFLPq465USYr/a5rcryF5TWg1UKfGHGgyHqzEvpsj
         G/hZ/27P01ZA4x5Tg88d4FHBKaHhg8J6iDlEoExIXLYbKLXw3DrBquwZU/4KQQ0CSLD6
         r6JFyv+p1VzQ3e2e5MGgcXKh60PO5/AO4UZY5I9F1Hc4LWZ5ItgoBFKTLi8bsxstcuF/
         oeXuzuPTN9p9EQRvozCZYycVdKIeZy2gSbupMoxhuw6DFXMQzSbcyZbVr3w0jqD7SUYL
         RiCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=r8sKXGSF1vYjobdsiRRa63l+1LIWlmse39u8qFA9VQA=;
        fh=xUcU1UeHeLiyQdf4ZgMC9qZG1EnOCQmGDDshX1K+P+I=;
        b=lOwmjvfspvomw8ukogR7+aW3bvYAtuYUE5S96+cYnfF40lgsn9CbuaZqif7sHo+VhD
         T0cdAXRYtFHVX4iaVE8G5qO4+ZERuTe/qk1J8BxE/s1s1KPPEuFk5Hlp4+QhS6b8095A
         ao1KZI6NO+oZzCgFg3FWA7JYwCRWQVyFK/U77jrhQ1lPlRByfrNoDtIXkbSC+vZ2yyyV
         WAmB9Jezflq2S5R7YgTvfPI5EJNnY52C2fAsDtX88b94P73GMMMC5gfMrn0h7GoEEtJ6
         4XjQbxJ3IhrNqwU7Uq2t1D6h4yZH5yEuArws8sT/xhf24rMQ9ENHcRnr0dXawU9x1vJo
         v/HA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797390639; x=1797995439; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=r8sKXGSF1vYjobdsiRRa63l+1LIWlmse39u8qFA9VQA=;
        b=dvhZE++ihqyQ0Sp2GQEmdhWpsprdEI9KLUkFWROEwJsN771GYmFrUDmOu6PYb3VO/I
         fl7Tig4njHKelkv9hjy7TBSpXppLuRyr/ghAePI1xge6G4jMDZm7W+HEPmXYr4mC0xgf
         KLjRO1CINpfYrb26QufWqPkdZuiNd+oiaj6k4AoJUgynHEXm0AQ6zUwRSczjZL1KtQPs
         hsc7vm9ipZFfmywjPnSy5FhwIofeMlloz6gy49ErpPbXDv4K1Qtns84umniRcd5SPAjH
         tVxdP4QcN+9zYFQc1sMt7bBdzFoMviMXlBuilSOu7NKUKlI2TBntHE3HpQHYY+r2J3+n
         /l+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797390639; x=1797995439;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r8sKXGSF1vYjobdsiRRa63l+1LIWlmse39u8qFA9VQA=;
        b=OKaPVWka2mBQMxwa0mTDou8M2aCFJMHe7x19efbNNB02nqJBER9oUoPpXKWl1M9seh
         A2a72YtnOxOfpblT5xhwUYksdGoo4YOUQDPjzzm5RzFYU0gRaOEqHcxXFSaNQ3tIERAE
         oZDsqv345AzmgaDBOQkZYTEIMWN9WnxmAkLua0HJI1bKsVMPLPLHTVIi5fJrVjrkZouU
         6jlGvAS8csVH+IXXFpxRCp9BSm8bfQtGAvOj+4xCN4YS+PtcCBef6lft/j1KDtDr+WZs
         BZ6t8tW3gcTT5t3tCgVr7eQxZ40af+iuN01mz0G6LNB3u4ewVxyn3vnxvv/7x9syoOKY
         CLzA==
X-Forwarded-Encrypted: i=1; AL+hErGrGb0OKQSVML6XRnjLIEDuwfhIYrxIdRHSLcVMGjYWyA8UMJhxdx/xzS7UW+KXd3eNnu4O1N6JDmfkim0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgX+Zuk+JT8glfUfuhfw6lBto4ifnLmOjlW4ZC3gVBziKigbtZ
	eJsRgsGvVgt5PQHWKLgdqVekXrBNP6cyldDH+Cu5Flp7whRQUYKdlYHJA8qXbxFJkFjIdAufHZ3
	Yd+iKLzGWOJ/xOX5Vvh3y660dxBM4rlUYg51KEZ17yvcI2dgoYGynz7/E1trVj7WMO2CKG1D/fv
	rgoZ730D/IkhHC4fsUzJw4TR5KCfc88gQfFUxGr2XOPg==
X-Gm-Gg: AZFdTZf0xSpjOZLy9/xzilJDtelHHIBJIsaWoxVeBEG4ZLxguygPldTvIwH56HdlOMc
	OQ9GnCPVIT39FlNGaTmvTbus4rBIngWOd7g+tC9nGUfTCSnRaSE1u+bQBYqmwuCbFb6AQ3EGVQU
	9kF820eikf3LFExdSBqI+djTPzFQFOnLOM6mWtrPmrdTBEpQlBMi4x+QNRrfPr1iUv16ITimBqB
	rr27YPy4rD80hQNwRVUSdhpNd5+nWVI
X-Received: by 2002:a05:6870:1d08:b0:48f:e137:dc80 with SMTP id 586e51a60fabf-50928abf04cmr997938fac.57.1797390639102;
        Tue, 15 Dec 2026 19:10:39 -0800 (PST)
X-Received: by 2002:a05:6870:1d08:b0:48f:e137:dc80 with SMTP id
 586e51a60fabf-50928abf04cmr997915fac.57.1797390638556; Tue, 15 Dec 2026
 19:10:38 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215223743.233144-8-robin.clark@oss.qualcomm.com> <20261216014705.759-1-arpe1618@gmail.com>
In-Reply-To: <20261216014705.759-1-arpe1618@gmail.com>
Reply-To: rob.clark@oss.qualcomm.com
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:10:27 -0800
X-Gm-Features: Aa3M54oixZ4C3QMBPVnKrcsHDhfRhZMXDMj2iEBni9vaErmk9S7st3-TfyFdDNo
Message-ID: <CACSVV00Gev-Mp6+2VYYPAaTE5VofL-PA4-gH3EvLRpD8Gd0ZHg@mail.gmail.com>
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
X-Proofpoint-ORIG-GUID: a1V7uuLZ-7T1CVNLz21fKBSK62Qpaek-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAxMiBTYWx0ZWRfX6NR6fkEnDxlf
 mTy9+hQIrV/wij967YQtCIQc3Twwvdxfr+gHn62h0yvsWmyxdE93HS3TGvSm6Z2a9Y3DO2i7Mfq
 i1mG4+YqAwRJyUhCK2kgK+bbfDrosh2ZnMZr+dQlPPlx6nXAu8NPG0b1Cgop3ubaaplevV7H2ya
 rrgqk7Rosr0vv6pzTp2xYF5xYEfrKG5Q2UQ/cKo5NYDvtiY6cNMYD4O6qkZ0UZIQmyrf4R+HTp7
 q10zoksZCAx4V3yvbXpnN4k3V7vtdrUxvVdS+zMUOqZvqRM7DJamLkueBxhaGVDBdEOaPiy1mRn
 ZVUMpx84og9Sg9WdzQspRdDFS7bIlvuc+AL4LTA7PkRM/eby8F7DuC7eqjXCdeiWTAXagHIqk8T
 XirfeCXVk+HmU7mlX92B6iabFDf3QK6a3o/g7+YC+gx6xAyIda4aP3EgAi5rKy2YVfAvtPrXfK2
 t7zAhfxDR1ibema3WAw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAxMiBTYWx0ZWRfX2l/QGjDi/Sb+
 GdleB+77cSoHUbJdNPFJ8XeoDlUN4Y1tsrndRLV2gju7F5/2AZoUHUYW4g0L0Z4B/I6jJVccLv7
 13K2NdDncelafyjMn4LudPv7i5Yulmg=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b220131 cx=c_pps
 a=CWtnpBpaoqyeOyNyJ5EW7Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8
 a=fiujXig0rViN_rf3DEEA:9 a=QEXdDO2ut3YA:10 a=vh23qwtRXIYOdz9xvnmn:22
X-Proofpoint-GUID: a1V7uuLZ-7T1CVNLz21fKBSK62Qpaek-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160012

On Tue, Dec 15, 2026 at 5:47=E2=80=AFPM Jiwoo Kim <arpe1618@gmail.com> wrot=
e:
>
> On Tue, Dec 15, 2026 at 2:37 PM Rob Clark <robin.clark@oss.qualcomm.com> =
wrote:
> > Use the existing job fence to detect if an unmap on a different queue
> > races ahead of a map job.  This way, any failed unmap is legitimately
> > a kernel bug.
>
> [...]
>
> > @@ -1471,6 +1517,16 @@ vm_bind_job_attach_fences(struct msm_vm_bind_job=
 *job)
> >               dma_resv_add_fence(obj->resv, job->fence,
> >                                  DMA_RESV_USAGE_KERNEL);
> >       }
> > +
> > +     list_for_each_entry (vma, &job->vma_list, vm_bind_link) {
> > +             /*
> > +              * A VMA created by a remap step splitting an existing VM=
A
> > +              * will already hold a fence from the original VMA
> > +              */
> > +             if (vma->map_fence)
> > +                     continue;
> > +             vma->map_fence =3D dma_fence_get(job->fence);
> > +     }
> >  }
>
> The original VMA only holds a fence until the job that created it is
> freed, as msm_vma_job_free() clears map_fence then. After that, the
> prev/next VMAs of a remap start with a NULL map_fence and get the
> remap job's fence here, although that job does not map them: their
> pages were mapped by the earlier job.
>
> For example, with V mapped by a job that has since been freed: J1 on
> queue 1 unmaps the middle of V and waits for an in-fence, then J2 on
> queue 2 unmaps the prev VMA that J1 left. The two do not overlap, but
> J2's unmap op takes J1's fence as its map_fence, so if J2 runs first,
> it fails with "out of order unmap!" and the VM is marked unusable. The
> same happens when a map on one queue replaces part of V, and the rest
> of V is unmapped on another queue.
>
> Maybe prev/next could take over the original VMA's map_fence as it is,
> NULL or not, and only get the job's fence when the original VMA was
> created by the same job?

It would be kinda nice to have a singleton "already signaled fence"
that we could plug in here instead of using NULL as an "already
signaled" value..

We could keep the remap prev/next VMAs out of vma_list, but that also
means their fences wouldn't get cleared.. which is maybe not the end
of the world.  I guess we could just keep a pointer to the job that
"originally" created the VMA.. or just a flag that it is a clone of
(part of) an earlier VMA.  Hmm..

> This is from reading the code; I haven't reproduced it.

thanks, I appreciate the analysis

BR,
-R
