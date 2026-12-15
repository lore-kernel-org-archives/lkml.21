Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797344533;
	b=Rtbroj0cEWwRRXrBmaeR/DkIYX4Y9rVXUvXaE04ZS+g0AwiQfa+j8Nd9FNspXwe/t22H
	 neK1VAmXl2PlYfVFM3nA6DwLSBi2oXy2nZEoW5eUbHHBqitscYsgeAzNd0sHT1Qwv562j
	 340C27QW4ijTYUy8P923ermYRl+dxn6lL8EbFKrE0N+QAn/y0nkpTq8PwYFEi0YATJtTY
	 Q9d3bQKzXixEKoubV00crblBgXSMxGtGOE17hI+NaU5w0KncPXUUzc9+6CE7LM8tY288z
	 cdglKeLKpEYHYCTR5dGH3/1XYaNS9wksqTpR4pPqstKOIY+l3SgzcoW2OnzCEQzuCFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344533;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:Reply-To:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=uAehpa1QpboR46Ep+wFns2Ohtcl/U0IXU+l7SK/VZkg=;
	b=BbG4hsJrISq/FxvT6aGOJRHnCqT0CwzxiFSKYHnBnoZRkXcx30GNXPolJgICVIybX4G1
	 AbCMIDLayQFohEvEPKXa4RzRXB6nq3CRtAm247EWSSxHEjWXCSYeuTO76jIa+EDPA19ZO
	 NWX+tFVkeEMq4UV+xld21BGWN/yDqlyF34ld/vhVlBv8koxIY5cVyR9C12gwTDTY3F6Rt
	 9zTJYykBi9YYzDQjbsO2i3G3xa/20/UXMAH4ZA1o/9sxlhYqE9C2EeEK6N96G+Fla18Yv
	 e+bGxC0T7X0+/6qba6Zy1hc1Rq0ROZvC/MqpRq11OJYfhdIwXzr8K6JjeNa/7z+UMsw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Zrt2T711;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ThUec7Bi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C427E606A329
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:22:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C427E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Zrt2T711;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ThUec7Bi
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1vpj3493912
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:22:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=
	qcppdkim1; bh=uAehpa1QpboR46Ep+wFns2Ohtcl/U0IXU+l7SK/VZkg=; b=Zr
	t2T7111L4VxPmXR+GIS9ALl6lCHNxPVQiytxQtz2qj21PSPmG+kySz3wxeO/pNdf
	xXsSmNWA6mi8nbbYeoNF6jxCbCWgODoqrqBprunKZqAKnVN6kcJzU/JGzvOVAChM
	6ob05dsrehtndmCZ/VZnd21xFP52ZjShe0rXmNVqSeF9NJ5zgUKQx4C+xgKWLN4v
	VfB/VERtfN/IutNq7bBS1nqBidHsb2B/XftRR4d8kF3I+cp6ztysFGuD4xWcsT5q
	1BPzNHSGQwynzZ1VPV3zb3o143kLlWUkd8qaUFTyYv24SW46d4Alv5MNLPwV6DK6
	+9OGtdyuH6A7/qizI53A==
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjaaufu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:22:12 +0000 (GMT)
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-71e04410623so250429eaf.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:22:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797344530; cv=none;
        d=google.com; s=arc-20260327;
        b=nj8O/oCt1M8zdGkTli3xHkmxiR0piGRS13/RidvlJQcp0of4l0cfb7X8RE91TQIr3m
         SNetW2N3JVGZl1eHDa+bBRkG9SRIpOkhNT/ZaRpVUViIB9/6DRLs7MjrPGd0jMTaK/Wk
         zeIA2phAK2VQwy6KrIaYjfPxTcWiZQCwOFVGk7nR3my4UsfnJX0fb2r0oSgXtadV5XUy
         6FYAw9+BU+9LiilDEm8OF2fITT2aoWn2JcvFUcbmbHc4cvXPltdhnKhPEBjvlR9+/sV6
         Tjm0gQTeEQWh3xZLTEhkYlpJ2xOuoWMphiEvVb28wmLBuQAybYRYdHmwbdYvcwdZkubf
         z1bA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=uAehpa1QpboR46Ep+wFns2Ohtcl/U0IXU+l7SK/VZkg=;
        fh=ySc0/q+H03Ms9XH+8qwvueWTVR2i79+gRCOcxHq47QA=;
        b=Y6l3R4KADgBa5C5RT4yu3rzQYCGmguGSnFzV2pnLcA1ZL9qUz0YTcPWL0RJiRL9WbJ
         +8+GM28rDhb9tb2afEpBOdKu0vIrxMxPWn1tQwxtGNo4v1hloG/eFDzcXiBQi553eGxx
         TDB96zoVTGcVl8XZllQLxlKDPhrbvmiF91/pgOviJK8l/j01YgDzvb1qgAw3ppbIC3Gc
         4rkQfnqEi9L/7NjuH+0/00DPMZN0k7OuqVw4dGNXzQ48Cx6AGu4YU+lrLh9MLKkELDVL
         CjhsrfgKPS99zcOCEiz41+JIy7vMhA/VUH46hIUGq2riYhJzLhFgr6L7UHTqcfmA89pR
         62xA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797344530; x=1797949330; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uAehpa1QpboR46Ep+wFns2Ohtcl/U0IXU+l7SK/VZkg=;
        b=ThUec7BiV0h5veJMomF8zoH1TJp05saWzqvb9GWEBOy3U4GDFMnao07nmVDf4YvXgG
         O+8SLkfrWDgNfHY9cJsOfs4uUf3ZlWtnAp5bACcSFsZzpvDjpzbAmtoSj0aNt/3hDiMR
         FJ7pJ4e4A+AnhzZMAJ55bonWudstCDrr9aNa6wZEHgkrDNLe/Ybw+1HPEBKFn3Tvpp3J
         jrlF2IXreSN2o9gHPKLFxo6zSpb3pdNvFGHAFwZ3XK77Xf9kFhKZKn9YkQeBmbR/VI5C
         8b9+rMBDlaMBr5+7Szkd6ojTCdsOQkyo6c9rCnBuHjlADpwuLWDbmmHRyRWF7Nx7PWNt
         ljkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344530; x=1797949330;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uAehpa1QpboR46Ep+wFns2Ohtcl/U0IXU+l7SK/VZkg=;
        b=UGHMataFb5P/BeSCa1m2zrl9lqSfCy1owYtOHiB6AQBZSUlLOhHpLZcAyaRG4q7j8O
         vcrDA1pDVsdoDlViLCCeFl9xfy1O/p7B4SF+O5LHbz5kSyciqL3OtbLz8AZII1OZ4cXR
         QN2ZN5FGC0y8BFYJqMVHEMLuGayWk7Xm0KG7U+TSVAXKRJVCfcbSFh6OHXVJVfLvQGui
         H+mFH88PKRPjtGNZ4NVzz0oqsozLhUKiYmdM06L/khxCtq+1aXxHp9zCG/rPi01dcPYZ
         UKRGanW8A/T++3tNNEyoCzawH+GsO6GRiDcQ6n6mKpZu/T7dyWcWCJln5gMVhpDJ5vlK
         H9UQ==
X-Forwarded-Encrypted: i=1; AL+hErGyN3UBhRVwthGnMFB2euj3LbCEzkZ7OVVsX3+TZ/7pIVNrUtFStkN0aJz88996fZAqAuYcdZJzW2Q27cY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9JErWGgD+0eY6FQaQ/9XCn8XTryBjkZGLC7/6FJeM7Uz7o+b+T
	Dwrc3kXzUtCgUv5foXahC54ypYTqWtRP4F59dTOEtkCW5BB7PZvhq05eeWbt54PkVVHPh4LrKoq
	nSrUUrYUt1L46Sf6QMqx1n3+gJKcFGJvWr27y8hXaCRe+OeMhMpGwDfhN9XRO0ccl27qaQp44E9
	XRqHaN5jsml6YWGD9tLYjO9WsXvK8PLBrAA7IyNifKZw==
X-Gm-Gg: AZFdTZcz7xJEngQnkOStA5NEafoLtI2WS3Ggft20ujDry2w5ObPFsmP7k1LUgdQOuKo
	B3BppmRkNvnc8gveIt2QSz5co3o0rewhjrUE6JdRviJ9WfkxW4HVst2CQ8LZWtTZs/YzqLDRe02
	o5lg060yCvkAj133V78d7Ya9sHbgRWw2nNRnb30vNSYkinz7CnRFc5/hrpfRTC4BUv9RvVBBsSm
	pXnoa2v8DDtHnX5RYiv1Q==
X-Received: by 2002:a4a:ee06:0:b0:713:da3b:938f with SMTP id 006d021491bc7-71dfa1ed47cmr1886988eaf.50.1797344530222;
        Tue, 15 Dec 2026 06:22:10 -0800 (PST)
X-Received: by 2002:a4a:ee06:0:b0:713:da3b:938f with SMTP id
 006d021491bc7-71dfa1ed47cmr1886963eaf.50.1797344529770; Tue, 15 Dec 2026
 06:22:09 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214201546.1569466-1-robin.clark@oss.qualcomm.com>
 <20261214201546.1569466-8-robin.clark@oss.qualcomm.com> <c34914fe-3fdc-47d5-bc0a-10592da4d6c0@amd.com>
In-Reply-To: <c34914fe-3fdc-47d5-bc0a-10592da4d6c0@amd.com>
Reply-To: rob.clark@oss.qualcomm.com
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 06:21:58 -0800
X-Gm-Features: Aa3M54qvKIAyJqDH_dKSMpWHQPj8zT-eVH87OKefmPgNtQqn5R8HoIqq6TgrZcU
Message-ID: <CACSVV02fhJ7ZnZfiGXv2SVOgX3sihWAxd3KupgJNNq7Ed1kyog@mail.gmail.com>
Subject: Re: [PATCH v4 7/7] drm/prime: drm_gem_prime_fd_to_handle() cleanup
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        linux-arm-msm@vger.kernel.org,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Philipp Stanner <phasta@kernel.org>,
        open list <linux-kernel@vger.kernel.org>,
        "open list:DMA BUFFER SHARING FRAMEWORK:Keyword:bdma_(?:buf|fence|resv)b" <linux-media@vger.kernel.org>,
        "moderated list:DMA BUFFER SHARING FRAMEWORK:Keyword:bdma_(?:buf|fence|resv)b" <linaro-mm-sig@lists.linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NyBTYWx0ZWRfX3uRoc2nTu544
 rB1y1rSX6gk5N+KtlK5unM0LlhTs1nOgG4siGUYY2EOwxqXepmuFBzgO8dOaCPWduEvV2EMctfm
 5HudK2RxWLfU1Yn/MfuTqH+oeLNlmTE=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b214d14 cx=c_pps
 a=V4L7fE8DliODT/OoDI2WOg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=zd2uoN0lAAAA:8 a=EUspDBNiAAAA:8
 a=o6jUfncv-RF5gkFFKYIA:9 a=QEXdDO2ut3YA:10 a=WZGXeFmKUf7gPmL3hEjn:22
X-Proofpoint-ORIG-GUID: kgJap0dgezSQFMGBRgwyFgtW9Sh3yXfd
X-Proofpoint-GUID: kgJap0dgezSQFMGBRgwyFgtW9Sh3yXfd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NyBTYWx0ZWRfX1/EE/+0cm1Z/
 b5mpb6NJ3WsHylz/F3mJpmJCI9WW2FXraLwITby80Cakhf/sa3KCZ2KWYoSEPbM9d198dci7G/6
 1yLQ2ASLnv6vj2lmreZKiwbuDGSp2kyauWi6LchK2RB8PoKknCXu3g5j4Ls4dZs+Uvx60opP008
 bUorG9w3WfQ0/460hdUEaqGqlGwTyL7KcHLTJMkNP/kaEVYBo4UGrqlqL4Qajm54dmQJxXuj4Zz
 iUrLoYD5P3eJmpvTNVha1gEK5NAJGfx3z7BkwnJHJGXyHeJDgbYsXO1Y5jwiynvwK4ejlFkJsRn
 COoTcSGcgKK827IU5EQh9v8r1W15UCPefAWijb6nnHCPwLYwOMlUHdKHYaC7XvZsermwZGHMSto
 2QoPQzASs3UgJKbybdRUznKW2mQeljTIGZY8wZX7qrVKJsIvixhksGO8C/ijagE2ZlszX0bPnnf
 WQ8Ac+vf9BWFtxPMA1w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150057

On Tue, Dec 15, 2026 at 1:46=E2=80=AFAM Christian K=C3=B6nig
<christian.koenig@amd.com> wrote:
>
>
>
> On 12/14/26 21:15, Rob Clark wrote:
> > Re-work drm_gem_prime_fd_to_handle() to utilize cleanup helpers.  Part
> > of the function is split out into a helper called under scoped_guard of
> > the prime.lock to keep things tidy.
> >
> > Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
> > ---
> >  drivers/gpu/drm/drm_prime.c | 95 +++++++++++++++++--------------------
> >  1 file changed, 44 insertions(+), 51 deletions(-)
> >
> > diff --git a/drivers/gpu/drm/drm_prime.c b/drivers/gpu/drm/drm_prime.c
> > index aee587c78ce2..2ef041129337 100644
> > --- a/drivers/gpu/drm/drm_prime.c
> > +++ b/drivers/gpu/drm/drm_prime.c
> > @@ -275,6 +275,34 @@ void drm_gem_dmabuf_release(struct dma_buf *dma_bu=
f)
> >  }
> >  EXPORT_SYMBOL(drm_gem_dmabuf_release);
> >
> > +static int dmabuf_to_handle_locked(struct drm_device *dev, struct drm_=
file *file_priv,
>
> Please no dmabuf_ name prefix even if it is just a static function.
>
> I'm also wondering why this gets its own function?

Split out just to avoid indenting everything in the scoped_guard()..
but I could do that instead if preferred.  Otherwise, open to
suggestions on the name, it isn't the best name but I had to pick
something.

BR,
-R

> Regards,
> Christian.
>
> > +                                struct dma_buf *dma_buf, uint32_t *han=
dle)
> > +{
> > +     struct drm_gem_object *obj __free(drm_gem_put) =3D NULL;
> > +
> > +     WARN_ON(!mutex_is_locked(&file_priv->prime.lock));
> > +
> > +     mutex_lock(&dev->object_name_lock);
> > +     if (dev->driver->gem_prime_import)
> > +             obj =3D dev->driver->gem_prime_import(dev, dma_buf);
> > +     else
> > +             obj =3D drm_gem_prime_import(dev, dma_buf);
> > +     if (IS_ERR(obj)) {
> > +             mutex_unlock(&dev->object_name_lock);
> > +             return PTR_ERR(obj);
> > +     }
> > +
> > +     if (obj->dma_buf) {
> > +             WARN_ON(obj->dma_buf !=3D dma_buf);
> > +     } else {
> > +             obj->dma_buf =3D dma_buf;
> > +             get_dma_buf(dma_buf);
> > +     }
> > +
> > +     /* _handle_create_tail unconditionally unlocks dev->object_name_l=
ock. */
> > +     return drm_gem_handle_create_tail(file_priv, obj, handle);
> > +}
> > +
> >  /**
> >   * drm_gem_prime_fd_to_handle - PRIME import function for GEM drivers
> >   * @dev: drm_device to import into
> > @@ -293,68 +321,33 @@ int drm_gem_prime_fd_to_handle(struct drm_device =
*dev,
> >                              struct drm_file *file_priv, int prime_fd,
> >                              uint32_t *handle)
> >  {
> > -     struct dma_buf *dma_buf;
> > -     struct drm_gem_object *obj;
> >       int ret;
> >
> > -     dma_buf =3D dma_buf_get(prime_fd);
> > +     struct dma_buf *dma_buf __free(dma_buf) =3D dma_buf_get(prime_fd)=
;
> >       if (IS_ERR(dma_buf))
> >               return PTR_ERR(dma_buf);
> >
> > -     mutex_lock(&file_priv->prime.lock);
> > +     scoped_guard(mutex, &file_priv->prime.lock) {
> > +             ret =3D drm_prime_lookup_buf_handle(&file_priv->prime,
> > +                                               dma_buf, handle);
> > +             if (ret =3D=3D 0)
> > +                     return ret;
> >
> > -     ret =3D drm_prime_lookup_buf_handle(&file_priv->prime,
> > -                     dma_buf, handle);
> > -     if (ret =3D=3D 0)
> > -             goto out_put;
> > +             /* never seen this one, need to import */
> > +             ret =3D dmabuf_to_handle_locked(dev, file_priv, dma_buf, =
handle);
> > +             if (ret)
> > +                     return ret;
> >
> > -     /* never seen this one, need to import */
> > -     mutex_lock(&dev->object_name_lock);
> > -     if (dev->driver->gem_prime_import)
> > -             obj =3D dev->driver->gem_prime_import(dev, dma_buf);
> > -     else
> > -             obj =3D drm_gem_prime_import(dev, dma_buf);
> > -     if (IS_ERR(obj)) {
> > -             ret =3D PTR_ERR(obj);
> > -             goto out_unlock;
> > +             ret =3D drm_prime_add_buf_handle(&file_priv->prime, dma_b=
uf, *handle);
> >       }
> >
> > -     if (obj->dma_buf) {
> > -             WARN_ON(obj->dma_buf !=3D dma_buf);
> > -     } else {
> > -             obj->dma_buf =3D dma_buf;
> > -             get_dma_buf(dma_buf);
> > +     if (ret) {
> > +             /* hmm, if driver attached, we are relying on the free-ob=
ject path
> > +              * to detach.. which seems ok..
> > +              */
> > +             drm_gem_handle_delete(file_priv, *handle);
> >       }
> >
> > -     /* _handle_create_tail unconditionally unlocks dev->object_name_l=
ock. */
> > -     ret =3D drm_gem_handle_create_tail(file_priv, obj, handle);
> > -     drm_gem_object_put(obj);
> > -     if (ret)
> > -             goto out_put;
> > -
> > -     ret =3D drm_prime_add_buf_handle(&file_priv->prime,
> > -                     dma_buf, *handle);
> > -     mutex_unlock(&file_priv->prime.lock);
> > -     if (ret)
> > -             goto fail;
> > -
> > -     dma_buf_put(dma_buf);
> > -
> > -     return 0;
> > -
> > -fail:
> > -     /* hmm, if driver attached, we are relying on the free-object pat=
h
> > -      * to detach.. which seems ok..
> > -      */
> > -     drm_gem_handle_delete(file_priv, *handle);
> > -     dma_buf_put(dma_buf);
> > -     return ret;
> > -
> > -out_unlock:
> > -     mutex_unlock(&dev->object_name_lock);
> > -out_put:
> > -     mutex_unlock(&file_priv->prime.lock);
> > -     dma_buf_put(dma_buf);
> >       return ret;
> >  }
> >  EXPORT_SYMBOL(drm_gem_prime_fd_to_handle);
>
