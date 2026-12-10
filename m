Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796913813;
	b=3wa+v2T9PMpbQaRu4tUJQkNgUPw8jomvLLZsdKC2plEAStyXFpDAd0o1diABExTo1rSn
	 +CBAWUbZPXUxFY2G4R9n6RIK1/riX5n06oYlskd1C68HY8CnPxGn3TFgZtGsFpxp1v2w1
	 26Wr62S3ZenkLLv96pdMwV9HP4L7xv1TWMBfUFzp++pS7qA7nl+7mBbnMMACTM8+xGQH/
	 4f3gunEn823YOptbXrfYtoOVzL0AvdkMk6b3hZkQXI04yK+FECqHitvMq0V4OgcKlnLSo
	 L90mz6Oc8/zP7hoei7bLVXSPM6OpV6CiBa0kAWhYFV3S0ChujFhtDkaeGEn7sMTHbSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913813;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:Reply-To:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yX/QT/k4oG6se1SoqKfFBJ4ABJsmLdATQLQ8MUkTGXc=;
	b=UpKads1/a4pVDMc09sxWRoEUDt3IX0dZdTiY89RwpoHIzM0EjBbD53LwoRiiMLJTV1nw
	 oBH6ZFbu3B0lglUZCd7wdKyZHJbsdahK8ppwsLz7YKK9xlgNBlKAyJ2eINCnKE8pjXYLY
	 IZdyo4X0q9ijpUW/dEpLJMMWUWmgilDeCOQrPnHT+VEiyTBnbcjKj5lRHvTY6mEEqu9N0
	 82odhfQ8oXMDe9MPtI9eShrOoE7nBxSGeKj7XtSMfIc/cTcgbkpHk+SSqlQgJnHztvs0r
	 cnJ7DUokspfoYbSV4kmYLJR2WSRSdD2GfZDF/dPf2fTYFRFeje2peujehbs+3/6Lq2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Lm1S6x3Q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TvA+1nfz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CDDB606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:43:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CDDB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Lm1S6x3Q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TvA+1nfz
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BABgBPn4012860
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:43:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=
	qcppdkim1; bh=yX/QT/k4oG6se1SoqKfFBJ4ABJsmLdATQLQ8MUkTGXc=; b=Lm
	1S6x3QyaMbtGG48L4fgaxz8ACW1P5zpQqq57papVZct9sZravyneQaQAq/8EeIam
	qL5DLfBojxUCvojgcfN2gAhDXtuWq+k/mQxavEzQVHvnJURygpam13olwnC2AC1E
	1SkUWHrbnr/JcY7fH0h2jp/M7lE1xzRcolCP/Cqb6IUz5sdztT4SU3FHx+9vyqSe
	XfXm9YPmajTC7PN8ZghpUxYRmlCPOBSqySTylBXzB18+LkKIr64lBREyE9K74qAZ
	rmoKBFxkxk6LJWDHidASvyytcAdBZXmkVEECNVSaORRDGuZM/WZq3bCMIjOfQf3W
	GfpKcSP4yE/AIohi/gVQ==
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfpje9wd1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:43:31 +0000 (GMT)
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-5727b04b81eso1457652b6e.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:43:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796913811; cv=none;
        d=google.com; s=arc-20260327;
        b=Wvb6NxVlKhlMz9BkCoAfLXtQHsgoNRidrqbgWBOJPNC+yP/sLCQwct/FWXCWAnCIMf
         eqlKdRMViKtUZF7nFFvjh8gAjdTxV6essr2CWJ1cqXfKkb57ugvV8ji8rRknxIdtd/Uf
         XY90WT9uABnWKt3+ZGaXBghMZFZYYr/pscdj9KtHjnNvNJJKiHQY8CZaaLZF0/pOMw3P
         U0Y7S1ehFMFCf6VTSrb04ZCg9qVM4UOm4pCakIKaXET9haVCUFWdx5I/E0i/pQWZtKhp
         ezPFQI6S9H5Sb4DR1UH/jFNEi83fQPIBFfoB+0LzLbbonUziccY9NoggJD2u8PxjatU4
         q1pQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=yX/QT/k4oG6se1SoqKfFBJ4ABJsmLdATQLQ8MUkTGXc=;
        fh=tsfgic/+cgWaA2RYRV8S8NOrMPtLeo8rwV8FJI2DPew=;
        b=rnBXqKkhai3jSvKqCvn68GDqwm/oNciQHyOJklFve4xfjevBlUWcnu0FMabAvBPgBT
         1pfgi8yKOHiD89aihopppHqWe7wCor/0GC1TkaiM2E7lY930DU4Lyo5C4HfA+bJP7Mb5
         qh4cC9cjTNdfbv8oY3af4lQuiTIgMYA7vYG6UtaPEP0PRog2NpmgsBFwUzHkAPi2EwU9
         ebEJclIuRK/fZJwncLyTDM15AgZC8Ki/UJTtqX6JnSxXaCnRO5vqEY2DBDRJRADDA00t
         Dcr8cksSJMAYxj4Kz3/NHknv70nsxWQR7DDFPU/tlSnxmbT4MivpdSMptmZIlaWelHfF
         CCbg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796913811; x=1797518611; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yX/QT/k4oG6se1SoqKfFBJ4ABJsmLdATQLQ8MUkTGXc=;
        b=TvA+1nfz4c0QihL0cirW7s13i6TBMHNX3JLqfyADLeI0jnfSGLXpZNdirb+VOdyCPf
         g6tFOp2qYk/RMfIGzDbYiDyIcCVyJbli0d2qnlTSSUr4JSmQFQDZrws1qBNwEADufpEJ
         Gq0qgSgFcSZp2mnMHZzIy3mIP/YFxTDjrYLanDVIfZhnxzXnbRtM3gN4mTmEiUifFjnE
         8rozxQFkiSSPh0FMTBImmmGq/r5ny2jmZWRVWKb1acBzQf4UDSwshqdD/MLMMhjlMLyC
         F+lSllyvS2rSHz8+0Oiev43hF/URp04sk2k/ah4eto76jTizJv3PN8qQCcgjM3E9HE7h
         KepQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913811; x=1797518611;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yX/QT/k4oG6se1SoqKfFBJ4ABJsmLdATQLQ8MUkTGXc=;
        b=RD/KjbTwJZNXtVBOwmf1reLwl5FbDg/w5d4EO7sx0mxMftulwixDZ2Ru3riG6+Q9tz
         MvJOkt8aVyu4xsZ21m4L6UNbnaIBnYpjZ41p/nKqp3HkcZnrk3NtXhrKP8Vo2BPvCC/Z
         1n5cTvP0pRbzlLtJKy7XbOmPcIiCBHCQk2VXl/mEIJOc4V/EBxrzW8hbQfVuI5Bsd8rY
         25RmQBkYn4lTNR493wWvbjPaXrpSuMVwWeMuD4BQRgjF/iFAIRmLNWawRnB4wUV2SHDd
         2wIC1g6osyk4s/OIHMN94/uJC+dM4ZhNQ0ePcxbXh3Z+2fkCREr8h56feFAA7zyjb3aq
         A5ig==
X-Forwarded-Encrypted: i=1; AL+hErE3OCXRo9H8E50J/kA2YfymF7s0QPd8kVrvPkLObZpcsxgB6nr8tVTHLS28hp/y9EI47ywKOl9KlisIPJY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+8AUWe2JfGohgXAnOBiZEM7DWyxtDML7JLPuOctRsA63fKOoLl
	InWaGrzlFVno1kjHk9hsbwp4tGMKUVP3OIHlPsDyIMlL8grgoB+m2HhhWB/2VubIODf5r7Uk06y
	cN+obICBbEPk8yROogHwMYQq+nvWgEG8P7XdCgi9SHMCIy5n5kGB6nYIMhOygg1M1ztllSAOjhs
	RYASDJ2q3Dt82IvaIYqVVl8yModIn5Ne8SjJu3TB9+Fg==
X-Gm-Gg: AZFdTZd73GEydPfGLSpzZ+NpMlP5yUsvsKziXIJ1B2g08T0EWelhpu6Kh8/eV8uzGou
	EE+uNeI4NmQxnk38il6Uxd0L/cibjSUVCRdzyvGRFMyQPTsKrYJxhpn9xMeyNPxd2R0SeH5uRzn
	8qp9AE/KMRQOKA0y36Vy7ZdcPWMLR7FpQb/NLwUMxrg5wh0R+XiXXzIWp6NYNbMy24i3TjJgaZ0
	ILfN+6YC5Fi1sFigBMFtg==
X-Received: by 2002:a05:6808:3a0b:b0:57e:6453:87cc with SMTP id 5614622812f47-57f93fc05dbmr5356680b6e.66.1796913810868;
        Thu, 10 Dec 2026 06:43:30 -0800 (PST)
X-Received: by 2002:a05:6808:3a0b:b0:57e:6453:87cc with SMTP id
 5614622812f47-57f93fc05dbmr5356665b6e.66.1796913810483; Thu, 10 Dec 2026
 06:43:30 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209222850.1572823-1-robin.clark@oss.qualcomm.com> <a859d3dd-ec00-498c-846f-0b4fc885e6b4@amd.com>
In-Reply-To: <a859d3dd-ec00-498c-846f-0b4fc885e6b4@amd.com>
Reply-To: rob.clark@oss.qualcomm.com
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 06:43:19 -0800
X-Gm-Features: Aa3M54o_D8xV3T4_-IchlLjA7s65SYqr4cqq9vPDDoc15v7YfV47lb3Kf5M6GkI
Message-ID: <CACSVV012tWQYXbzUfv=j3Ad+mDi7o7GuDka0p-595q7OMyiDJA@mail.gmail.com>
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
X-Authority-Analysis: v=2.4 cv=EdJd0/mC c=1 sm=1 tr=0 ts=6b1aba93 cx=c_pps
 a=yymyAM/LQ7lj/HqAiIiKTw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=zd2uoN0lAAAA:8 a=EUspDBNiAAAA:8
 a=VZt09e6tDj3jojEnxFsA:9 a=QEXdDO2ut3YA:10 a=efpaJB4zofY2dbm2aIRb:22
X-Proofpoint-ORIG-GUID: nyBQuEPvLkvA66WXP7TK8O6lLQA_dKWN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1OCBTYWx0ZWRfX5Hu7G1hKQVJI
 UZFRDIQVryH34zal2xKU0uWq20PIgJ/JJ72UvSahEKgqwmFC8FUB9hQ+aaxqKXSH0Hb+MFsQ8Ra
 bgHXjQga+lUMs6bKcMwtwerILiD6v0RvIHAqaqKyWnoNBs4fnJlbU3Ld3tBNyZm5NtGomvMKVGr
 XO89/XMrRD9ruJM5LghH6up3fNBivDBhVSU271ZIuu3kR64ylpMTFVyfRQBBOKgD+xrlUHdopNT
 o429GD7FmJxEL+63bGUP6IaQZhA14PuY/bBrFsKLc1RmIeC6SXK+24b81J8xZC4GbTzKBwp0J6W
 aSo7vtuN1JVDegbGXT2ntKeh4tr7/zcG5X2jfbhPmBbji1vYfqg3uu+JxGIXpUIxAaNOoqMIVr3
 byJVWE/wX+pTBcbl+ZIVMRTR6+Nnla2NTv2lPX19Ffcew4UNK8WfUsRXulvIWGLQOteSNYHA1ny
 /yZFkGwjabUSH2FMM1Q==
X-Proofpoint-GUID: nyBQuEPvLkvA66WXP7TK8O6lLQA_dKWN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1OCBTYWx0ZWRfX9++uHy5sCS1/
 N+1IdbBG3D/Vd1zlO8wfn5oxCAvFTXpVNHrMa8eepurOt1QeE3j13DsRQBhHhIh1DVXG5Ic5teq
 8vaVwu0y0wlwYUf2ttTJ3SaqhiPT+G0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 malwarescore=0 adultscore=0
 priorityscore=1501 suspectscore=0 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100058

On Thu, Dec 10, 2026 at 2:50=E2=80=AFAM Christian K=C3=B6nig
<christian.koenig@amd.com> wrote:
>
> On 12/9/26 23:28, Rob Clark wrote:
> > This lets you do things like:
> >
> >       struct drm_gem_object *obj __free(gem_put) =3D
> >               drm_gem_object_lookup(file, handle);
> >
> > or:
> >
> >       guard(gem_ref)(obj);
> >
> > And get automagic drm_gem_object_put()s, to simplify error unwinding,
> > and such.
> >
> > Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
> > ---
> >  include/drm/drm_gem.h | 4 ++++
> >  1 file changed, 4 insertions(+)
> >
> > diff --git a/include/drm/drm_gem.h b/include/drm/drm_gem.h
> > index ed329408acbe..93da7144d158 100644
> > --- a/include/drm/drm_gem.h
> > +++ b/include/drm/drm_gem.h
> > @@ -34,6 +34,7 @@
> >   * OTHER DEALINGS IN THE SOFTWARE.
> >   */
> >
> > +#include <linux/cleanup.h>
> >  #include <linux/kref.h>
> >  #include <linux/dma-buf.h>
> >  #include <linux/dma-resv.h>
> > @@ -586,6 +587,9 @@ drm_gem_object_put(struct drm_gem_object *obj)
> >               __drm_gem_object_put(obj);
> >  }
> >
> > +DEFINE_FREE(gem_put, struct drm_gem_object *, if (_T) drm_gem_object_p=
ut(_T))
>
> The if (_T) is unnecessary I think, drm_gem_object_put() is NULL save.
>
> Apart from that a few uses in the DRM subsystem code base together with t=
he next macros would be nice to have I think.

Yeah, I should convert core over to use these.. before I do that, does
anyone have strong opinions about namespacing (ie.
guard(gem_ref)(..)/__free(gem_put) vs adding drm_ prefixes?  These
expand to static-inline fxns so symbols should not leak outside of
drm.

BR,
-R

> Regards,
> Christian.
>
> > +DEFINE_LOCK_GUARD_1(gem_ref, struct drm_gem_object, drm_gem_object_get=
(_T->lock), drm_gem_object_put(_T->lock))
> > +
> >  int drm_gem_handle_create(struct drm_file *file_priv,
> >                         struct drm_gem_object *obj,
> >                         u32 *handlep);
>
