Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796914814;
	b=3vkXZRSM4sBksqFr0TPyK3XOHpaoR44Z7KwuWQ2g2bzWDmOEUXhld39ef2obicYR3bwU
	 neFNwPOk1C+cAmEjbNhWOWPSqCXowzKC/5W/40dPaNj53d7+wuJ0dEk1AIqhFPK3a3UbA
	 HgM3z3kDl3IoWO5BEywHoL0tfFElnsxQX1TuS3ph0OJiT9Z6QIzhc7xJVMTc9n8Q7VfLe
	 9BmwBJEg9dVu54Thq52xNMs0AIQ4lKTqasIf5vsJJwyVxB/9b+9m3HSQ0JsZPCjzqYc0R
	 vwfUNBJAgzvvGXThVlJKXjJD4Dpk/6rHzDl10JjDxAuU0TONFrMS6aYZhuIt/K3xeCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914814;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:Reply-To:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=k9wnY9P+DJ8NEzrNxFFI2aQiYjDlOzrJEYzL4h/PsVI=;
	b=gw0pZ4IASBUo3vOd3cUKaUEliPQzNRe7v3r8/fw0f9v1oyruPuDTWW2Xz7a6HYv4Keuj
	 lEjTGkJRWNhIrtniN1s1qtDlHNUbqRzDCa9SzSx8BaTyA3LMwHNJnR9luAJEFCSHBbyzd
	 klFH/Bhf3/YVH+5plakbPu6XAcAXoICiSUjjZln4Man+nNx1S02KtHTWnwFPW4/tAhm0n
	 TPuaIATZMz/sYYyM0dj0HJTRXFl5nUTI1+cCs4xMdfEeeQxRjTZRq3grxKPoetkCSrMb1
	 O4HUwZhxaLFHssUrI5e0zYWbB7M+hUKsIFhvya15pZ+UYn60fN6CrvYwmFxD8jpsEXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p7YdrlWv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=di8JmK7c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 819C760A3811
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:00:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 819C760A3811
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p7YdrlWv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=di8JmK7c
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADrwbq1715466
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:00:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=
	qcppdkim1; bh=k9wnY9P+DJ8NEzrNxFFI2aQiYjDlOzrJEYzL4h/PsVI=; b=p7
	YdrlWv91QrpzXxjVPLORiGwGVoff4aki3Qe8B90au1yecbVCJsAYkWSlGPGq5KuF
	JnFFQJYX43/zeHf05EbhrDK89tMPSFf56TJhHzDAwIaIAucCT//WZUyAV6ahH5GX
	hiImkSWWpn0RmVdiYgJZd8ZZnslWFpy0o6k891F0I8RLplsYmYTpQOVvrSS8fGj9
	2qSyA++AeJotCKaNhVzmAYmlmJEikijjfcuEbppUcnUdgl1w8rl4THHcfDWXzBtw
	R0MzDDd8fNSqParmMqgnYWvoMGUYp/DBvIVKSdmQiuM7VE09J0t4WyoBGQJXgds5
	JYzfSKl1jHaa2OjWZs5A==
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwcd8a4f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:00:12 +0000 (GMT)
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-8644f29f2d5so809241a34.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:00:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796914811; cv=none;
        d=google.com; s=arc-20260327;
        b=iaRgJ5LRYbtV5+GuuoF/dyZmth9W3cLWJzJ9rSFcni/LITQiUI/okLk4VR+mP+D2aG
         edXOUnc7s/YleiH3KKjG6Ym+e4AoxKav3Xv/E5YXCuVgjMDV/GCaWeUjmij/iM93Z4rL
         W9eyYWXiKkVB/o+gWIcwufizSRbRcyrIZ2Ws1cGjpGyS3zj55mtgeCRryexFDZ9Mu0Zy
         rx2J0DdGtY1fKZYwuW+FAAF0JYDOtgn5cRRjCiKKCaBzWEc2WiTojkE+51Bt0JHyYIJV
         qfSgUIy6TjVMHkq1RfGkV+5R1bqyIOHRMGtp9z52yMSRTbNeDelBbO/UTCc47eqWMdFE
         B5Aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=k9wnY9P+DJ8NEzrNxFFI2aQiYjDlOzrJEYzL4h/PsVI=;
        fh=0fat9dArwvwdl5VEzBouIUgON4YPxVWRIvUSiGXZ75o=;
        b=nwb9QqqWUefyXH6EydStnXlRKEOfb/KC9bOezAufkgAVmy7aMsJKi4AX12mW+Um53C
         Xc8V4+ZawX/QGg5Wt8XFC+JbumQkwl6mPfHzSLXdO56kzZd0ZOoMU31kc2E2ZECRj96t
         N+Ghz7MJMwnyR/S0as+c7Snj8sDLwb7iX37P8ZcUFOwnKvgqQxq+jFfYMKK2DLeTQ6vh
         0UWNHFuYtMQwzVdGkd6gwZJhQdKeS2LZE+dTAHM5WgODJq+GHyqtxpy5z3bcuXCVNkI9
         PBkhPGMWFfK8sLMGh7y9vzsJAxF7/0wuSmbdSFm0HMMKREgpQZL7EzCGZtr8DD5Pj8WI
         5QvQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796914811; x=1797519611; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=k9wnY9P+DJ8NEzrNxFFI2aQiYjDlOzrJEYzL4h/PsVI=;
        b=di8JmK7cpZfgSMfpBVQa1s6idnHpl5H1EAP0oJE6W7p4B6iDVP6ChJmkcNOQ6s+ApI
         /Vpf5OrpQJoYsMpmhUf7CQH64yRPXAri+/0WSWrBWQmRLDc7JHQOfobDvPuyrXalIM5q
         cLKOY7E1yVzwLH8sW+dk2Psy5icsuOJ1TowoMOv/v4MDKMVLnd0fxAzoRK5cxwCxNIP6
         wkvGu5yP44NVFBU5NVNbesh4sG7qFwJt+6YloKxOdMQ5sY6u3KjprqnS/leOX6xerURV
         7j2maAKMGs//Xs+b8z9BAQGS/N2h59CvqE28XsR930lt3TkwXuHTkMmXEYeFfxxLGvFT
         wwqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914811; x=1797519611;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k9wnY9P+DJ8NEzrNxFFI2aQiYjDlOzrJEYzL4h/PsVI=;
        b=mqZZ0n67tiL2VCphtrDxsl4Zn345eDC3xuJKxXjBapuojLWGJIx7M5k4Hf5RR8/6H/
         OqmgNTeAkO13LiYX09YLn89BdT1wHOmvPrbrsebFN0JqpUOdlgWWGYybX57c7VxRDX56
         +XYKGNr7nZZIWXTNxxsP7fRI5LXfKE1+dWWGzwqplSXdo5fbbzlMD1vKmxW8v3jbRVbb
         4nFAqT/ny/TLsaSpn/6E1oYQxOY2SUGC+tludAqC35dj7gBEteTHgOi1PBlH+RpO/fTi
         Zk5Zv2BRLjTLdHtkeD3hej8jVD7Kg52Q17brZEw85hGnsr/U7IzGoNgpbn4Hj2QVLK/B
         Acew==
X-Forwarded-Encrypted: i=1; AL+hErES41CRIYgGcgkHn2VH/J12xhhsEL2friHq21P62MVwnu9RfKjS26If8yQrQJ6VavhhKk3tAvD7g2hEhIQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ZFlsmqXC4b+43LtUfVk+QmueLG8UzxhLcytFm2MEl8oi8XXQM
	lAm59HKm9lCDwWRiHejBcNyQi9EtC+REw3chrcGNYVXGzw1WxjcRnketVlB4YBg6kc6ChpYgdqv
	PJ+xPtJjrAqcMhhsd1sjLXxkSZ3FQ/573XcPWK1gRZgf5k+lN9wjppo6F3SFZVdFl8CSJkmqRLk
	BAzHIthEtDNT9/662lFvnLPc0XzhhrQAXaKEEdOdgT0g==
X-Gm-Gg: AZFdTZdrqSgPx9ZAhb5V4F55vFlhnq5eJgt+j4V9fwWL27OPfRpZ9QYb1SX/Udvcryy
	Sd7+lYFX412RI9Hl7FFxkGGagFAjQ11h50brLWQ2FZKhVjll8b0IBetj1td3vTGf4BjLOZenSuX
	ji6eUBBFLdd8Id9817uOiM+ploHLM+vTcARv8m3sPLxqHM5BduOlzB9q13BZ0yjlgI1QoZ03Gl/
	EPKN15FEu2kq3daUHFWEg==
X-Received: by 2002:a05:6830:2308:b0:85a:e0c5:dc91 with SMTP id 46e09a7af769-8643c3f4d4dmr5182577a34.16.1796914811401;
        Thu, 10 Dec 2026 07:00:11 -0800 (PST)
X-Received: by 2002:a05:6830:2308:b0:85a:e0c5:dc91 with SMTP id
 46e09a7af769-8643c3f4d4dmr5182533a34.16.1796914810770; Thu, 10 Dec 2026
 07:00:10 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209222850.1572823-1-robin.clark@oss.qualcomm.com>
 <a859d3dd-ec00-498c-846f-0b4fc885e6b4@amd.com> <CACSVV012tWQYXbzUfv=j3Ad+mDi7o7GuDka0p-595q7OMyiDJA@mail.gmail.com>
 <87089573-c633-42cd-80ad-bd6251d23cf7@amd.com>
In-Reply-To: <87089573-c633-42cd-80ad-bd6251d23cf7@amd.com>
Reply-To: rob.clark@oss.qualcomm.com
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 06:59:58 -0800
X-Gm-Features: Aa3M54rtjiI0WDrrqOthsgOtYxMHnBJEVK3OMPwZ4TNJy_mQeQyfvono2ys-tZw
Message-ID: <CACSVV00FaqEfeqN=uOu6thJ5uDkqMaYZC3d++r29aaid=vpdjw@mail.gmail.com>
Subject: Re: [PATCH] drm/gem: Add some cleanup
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        linux-arm-msm@vger.kernel.org, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>,
        open list <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: 0kT1-H2gvRKETs5o0MAQK7jki_HJfMQ8
X-Authority-Analysis: v=2.4 cv=EvpHPicA c=1 sm=1 tr=0 ts=6b1abe7c cx=c_pps
 a=+3WqYijBVYhDct2f5Fivkw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=zd2uoN0lAAAA:8 a=EUspDBNiAAAA:8
 a=7C4XNceDggglpQHx_6QA:9 a=QEXdDO2ut3YA:10 a=eYe2g0i6gJ5uXG_o6N4q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1OSBTYWx0ZWRfX19290ZfBOZRF
 InnPWr3EIqBfo98uD17rBSZif+0E3dMEPPwAB35AzlLNBNbE1dAMDcvgYIUD1XAdqArG+2w/vzu
 bcdk8+Ta1CvVPpLDgFxyDEGyWqbtqgQ=
X-Proofpoint-ORIG-GUID: 0kT1-H2gvRKETs5o0MAQK7jki_HJfMQ8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1OSBTYWx0ZWRfXxAquq8oFxI2V
 ld789vCwRFoW0e3jqa5E6CWRlIO/z3vAOjWrTE6p9jv3/bLmA4VJBN23pSzbWxSPrNMVq0n0HMW
 HSNAJLobdBKxa0DtzGzASGrjy8SESj8CM9B8+xWMbvpD3a09mU5ONyrwTh4SyWH3BVSLkRpvA1g
 0g57sRbcTNz7oxR3Khs2fAKYbUKsIAogyORGiv/bczndOjRwLQaJbJv+oUAJYQQzRNeSjEHkh5s
 6dRR1tqoR5z6ycz1V/h8qEepX6OHgIejGKbfTAUVDoLHkhzA08NVjv0M+4U5SwQcNehfbLnLtZx
 xd2NaIGhhXPnEFcxzMUBJJLbmAhiSZ1U7XR5+A3HnX0MsZcLZSX98cY8EgRdmRaKCTRq30d2E5B
 q2AkPBh8H/wxavAZ6b0o6sLWT8uVAoHZNUj9eaHL8Yxjcc/o6Oor0skxQM7ZyL5M8IhGiYDYiRv
 DS8M7duGqO3lb25biXA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501 phishscore=0
 impostorscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100059

On Thu, Dec 10, 2026 at 6:48=E2=80=AFAM Christian K=C3=B6nig
<christian.koenig@amd.com> wrote:
>
> On 12/10/26 15:43, Rob Clark wrote:
> > On Thu, Dec 10, 2026 at 2:50=E2=80=AFAM Christian K=C3=B6nig
> > <christian.koenig@amd.com> wrote:
> >>
> >> On 12/9/26 23:28, Rob Clark wrote:
> >>> This lets you do things like:
> >>>
> >>>       struct drm_gem_object *obj __free(gem_put) =3D
> >>>               drm_gem_object_lookup(file, handle);
> >>>
> >>> or:
> >>>
> >>>       guard(gem_ref)(obj);
> >>>
> >>> And get automagic drm_gem_object_put()s, to simplify error unwinding,
> >>> and such.
> >>>
> >>> Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
> >>> ---
> >>>  include/drm/drm_gem.h | 4 ++++
> >>>  1 file changed, 4 insertions(+)
> >>>
> >>> diff --git a/include/drm/drm_gem.h b/include/drm/drm_gem.h
> >>> index ed329408acbe..93da7144d158 100644
> >>> --- a/include/drm/drm_gem.h
> >>> +++ b/include/drm/drm_gem.h
> >>> @@ -34,6 +34,7 @@
> >>>   * OTHER DEALINGS IN THE SOFTWARE.
> >>>   */
> >>>
> >>> +#include <linux/cleanup.h>
> >>>  #include <linux/kref.h>
> >>>  #include <linux/dma-buf.h>
> >>>  #include <linux/dma-resv.h>
> >>> @@ -586,6 +587,9 @@ drm_gem_object_put(struct drm_gem_object *obj)
> >>>               __drm_gem_object_put(obj);
> >>>  }
> >>>
> >>> +DEFINE_FREE(gem_put, struct drm_gem_object *, if (_T) drm_gem_object=
_put(_T))
> >>
> >> The if (_T) is unnecessary I think, drm_gem_object_put() is NULL save.
> >>
> >> Apart from that a few uses in the DRM subsystem code base together wit=
h the next macros would be nice to have I think.
> >
> > Yeah, I should convert core over to use these.. before I do that, does
> > anyone have strong opinions about namespacing (ie.
> > guard(gem_ref)(..)/__free(gem_put) vs adding drm_ prefixes?  These
> > expand to static-inline fxns so symbols should not leak outside of
> > drm.
>
> I think I would prefer drm_gem_* just for consistency, but not a hard opi=
nion if there is a good argument for a different naming.

Mostly just avoiding drm_really_long_names_lol ;-)

but adding drm_ isn't making it that much longer, so ig I'll go with that

BR,
-R

> Christian.
>
> >
> > BR,
> > -R
> >
> >> Regards,
> >> Christian.
> >>
> >>> +DEFINE_LOCK_GUARD_1(gem_ref, struct drm_gem_object, drm_gem_object_g=
et(_T->lock), drm_gem_object_put(_T->lock))
> >>> +
> >>>  int drm_gem_handle_create(struct drm_file *file_priv,
> >>>                         struct drm_gem_object *obj,
> >>>                         u32 *handlep);
> >>
>
