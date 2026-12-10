Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796912651;
	b=bKtCUZQ5NN9CGJNwB9kMO40U6Hqzy9uQrGY0a8atz5sMVS5bcO9wySEg7m3waKjheorv
	 wzmxo2xjjrAPAlwFN9KwYJxxCf1cjBG6NXSt/ZEED5Q2p4/SCggBu/rOnudreoDziQgLP
	 lvWPeg6CuxoKC6Vcos9wwmnw8711Y3839islt1woSduoF29t4OMyAqUPXhKGvm5HOh/ap
	 k8CWrqDy+5CWhKSJCdUFtTrspXJk1jo3gZARCZ21Dy8nFNUKEysq+mYvqcglB8tv3I/eR
	 a6rFD409dVeGdHjgRZhhC1QfBXxAxYMz/+VX3ERgt5gDvDZ9/oN1GrphVqmwlzUK7Cw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912651;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:Reply-To:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WvmRvbywmf5+2lZeUWR2xdEhohrP64A9ZLhaau3lPUk=;
	b=PSIET5p+r1fYq+2ebsrIc3xVnThwToOYMYi/wu0K4XQAS2f4OX41Er1XHHBEnr9+5jDH
	 0WBA3H0xgHLgIioJDG5ucMbS4sB4NYT7DiIaLCcYe692Yoeq+2AgoV3ie5JZ7AEsBhytr
	 2VVI3OPoWNi/cRunhS1Evd14fVSSwxn/biXhgBc1mYlXJvMzm9AvxURSCTqnqpkly4YbT
	 r7PR8qetlLrdl5oHD1W0hbo3A1ceQqhwgFxrtSDoxzr7YywFVkEr5G4fu5vl1kB2rGr7P
	 afLdp0pY776/ByQoWO9+cyZQ7GbsvoZRFUrkrTYT2axbCePPhM6QBL3UtG3/Y3uuJEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iDH+dQdI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jmYvRO0T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3959A606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:24:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3959A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iDH+dQdI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jmYvRO0T
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADCRBu3900652
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:24:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=
	qcppdkim1; bh=WvmRvbywmf5+2lZeUWR2xdEhohrP64A9ZLhaau3lPUk=; b=iD
	H+dQdI3Jmm0KMKros6gbZheK8HieZZIE35WGNZyx1/RguBTW51SVb0jcNRkSP0rz
	hq2Dd5RI7T88am85FzMx6eVWt39rggaI18gGaDSKzMM1bCqYWQHm95stTj4lv6DV
	KQ6NrKIxPEMB+BCaAO9BI/ZRW3fiewx5HZkVL5n1IWUvGmSr6VDRhnhOdMMxbEAw
	53Lg5VbBhbRNIyRH8rr0jiluiDBRwhbqTFUaI6cbV2quetMDhMBu/2q89/SSvaPC
	GEbRmh8Shyw6uycAeZ35KObTawUWJbssEj6WxlI/1pcPthuFj6gBqjwIfpCL6485
	Az+W0ATtmBbZyBEZ936A==
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqqjhhja-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:24:08 +0000 (GMT)
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-45e6091d8a1so1612063fac.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:24:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796912648; cv=none;
        d=google.com; s=arc-20260327;
        b=TKwQcd6GpBUKNmLgEKMHKPOhI9vq1a34wDAWoLcBB4u/zlg4aRB5FAJMP0geudvtLM
         IffM0sGbj83sJ3i4HVqbWAyMiSXzW2F/ZTWtrPdeTI0qIUpsRiLxhGrCsAHfKCb5Z+PO
         DX7UbGhw+vTYWEpW/Jy6BT/avQav3nX9UT4uVOm5bBk5af7zgSVVwB8oOWxjZeMUw3+d
         lPkStivkMlj6ZC0K2GTXwPcq5HfowRLfXoGaQWlq4kgdFLAsMAfzBbVuiru0ODzdXpAB
         OWy81uI20i2792DgOE4tSL5V2pQOclSDtXR0vgnFbk2h0SS8C+GvDPAbyMSXWPs36VI3
         c6cg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=WvmRvbywmf5+2lZeUWR2xdEhohrP64A9ZLhaau3lPUk=;
        fh=qNNgX5FZd1xWxy1gMCyOKLnVzmbjC362LONDeeOxwQ0=;
        b=j1OB1fzko5Jj4aWb8Vf4EEq1nz4VM9YSvDq1T9omCCurNm9jwW/ODkjy/l6i+bvOac
         TcDcNi9Dp+lk/3yRcq8goz3hq5D5uACfAFDIN4Bvj2rrGSzWBIL1KhraIv+KNkWqRvll
         eSs8Q/mzy/0SqeLlVaoEWIy1sq1lNDIZUqlApXEEtJcRHBNGsBvUxqLk/gR3u1G+/vyC
         CoxWMKv+fHucsnfZTfx50Dqa7p61JOCzfrP3WojBU/GbSLX6EU/+YLqYcFAqE9FBxOsy
         Zv7aLaztWwEyZcyWrHAdVl6pxjUlpXtOwQ9m2B7wqmHT7Y2xn6widwXaDx7aQGo+xj8R
         lpew==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796912648; x=1797517448; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WvmRvbywmf5+2lZeUWR2xdEhohrP64A9ZLhaau3lPUk=;
        b=jmYvRO0TV+974sKsjrx+9KWhX0wozAZIrD8aeQi7aI6p7CmFmYcI3xBq4qJYbLAqd3
         HMblonna8MLf5+ZVzgk7cp+MlCTbSEwwAvFSLtoxK/PQwZTfpcyNjcS6hHjbnLr7Cbyn
         rGjcub8h9Zf3Sp/rlOKBQE0cBBewJlPqUPufzGSdWqcHdv0rINld2dJJMI39I2TOO7M9
         vR5tYpnvt08HCXHfMeIXO8BYTkygHoA2SuJFkTdVcNel2L9Vuuq+ECMLenL0BdLe2TDX
         j3Rabok9ly0Z2B+sOF0Yb9Z2CuLKLkXLazmTNtDJyWv8dpLjCtaKNFfwhDnu0nkiyoSe
         zBlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912648; x=1797517448;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WvmRvbywmf5+2lZeUWR2xdEhohrP64A9ZLhaau3lPUk=;
        b=nOLbcEvpIFO8UlB/ThCUd6fwB5oh7NcKAj5TZv7iiXwMOTgSVUli6KcsGUp6LcvFqI
         67s7/3XyySDzYLqSYuRjb0GMKi+ajoL32I1Unvs8QM9FsBbG62/aJ/yD3nLct18rmvwe
         +J0BM4IdMakal1/oqHnW9kc0by2omHPU5pz9h1c3Zjozut2lu6yu6IbVvcCugekxVgwp
         zDPUjQTiTGd3bTKgWopPrMdw0JCnloyPo6f5WNK/0awGq/tS6QWPp8BpBvaRk+6hMIWn
         JI3MsXEoT0R6WB7SiFebOhBYhu1XnFkWLhDjU9huvcCDFDPyR74UcX++Um9Ny8wbpDAl
         NxyA==
X-Forwarded-Encrypted: i=1; AL+hErFnpIQ+xh4XtR2OuaaKDu6bYFlhqyDU91RIZMtAxogLi+ekn5Sm7GhyqEMyCHpzfomdjJReTwsBnkcLm8U=@vger.kernel.org
X-Gm-Message-State: APuU4Z/R/rwpzoD2b4aZjKkVS+8k+AbelqpMo4OIB45Jiaz8gtZ7IzOJ
	vOpr15F+tFruY7O5OnEbsynw3u785wV/IhX+ZER28T8LMW4/hrnVdzh8Dse4ICmD/pG0xxXY9ey
	klNTrQFmGfWsVHX1OMphrFIg9WOXyo6JUqXOnOTP01JWHHOGtHfttVmqM97OLT5ZvZx2Avgr0AF
	ykRmPRRcxJLIUgafsb/7OUeFpUmjxH1vhLctRTfqn2vg==
X-Gm-Gg: AZFdTZdm9gpgeZ68BrL8quPtnNTrS/k3b9s23s+t94FEa6sjF5r4p67SumJaf5qf8aC
	5nnjwaAHOvxn3vY1sx/9fFfpXpJ4IROF6kq81x4sHRifyYpUZVY1nBaCpEbXKCAUM0GbtMGQ5wo
	NrzSgHN7/j/NHGh5Y42Xzmi17TfRWXI3CgFOtUWKS+UfPZDbiKrqiKA5k3Ox9fGOJAegiWeSVN8
	RWQN3DSDtVOjc4Hey164A==
X-Received: by 2002:a05:6870:5b95:b0:494:7af4:954b with SMTP id 586e51a60fabf-4f514a64378mr4950738fac.19.1796912648288;
        Thu, 10 Dec 2026 06:24:08 -0800 (PST)
X-Received: by 2002:a05:6870:5b95:b0:494:7af4:954b with SMTP id
 586e51a60fabf-4f514a64378mr4950717fac.19.1796912647864; Thu, 10 Dec 2026
 06:24:07 -0800 (PST)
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
Date: Thu, 10 Dec 2026 06:23:56 -0800
X-Gm-Features: Aa3M54rTBt2e1w5EoKaqNF20GzS92a7MV2p0vgvYB9kAUWG442VhHri4fFhamig
Message-ID: <CACSVV010qEzskfYv_aAcEmfTwHe2mpJWvibs1psd-+W5PH09vA@mail.gmail.com>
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
X-Proofpoint-GUID: UuJDcC0e6kMyBt07iE3GuAkxao6GVIkr
X-Proofpoint-ORIG-GUID: UuJDcC0e6kMyBt07iE3GuAkxao6GVIkr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfX2ZWJ+AsEV/Mx
 U+lMFByXS3S4Me8zpabApmm4AE1vjGcIiNl4V8cLn9r0T5ZPp+hhfup9qwJ5aLCm/jjanop3PlB
 BLvOcfxOQLeoVr7MEjk9ErIfMjxqeUE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfXyq2F4w2xmq8a
 L4DPSaAiAsQ50MKUR7zwHcqSXQ4tYsPIjBl5skYAm6B0cWMRElz4gRb96wk3HTfnUP9/Q+4va8d
 GXlnvM4YexPVtbRlb/FOCHZZPwY5rWm0k6AErhjSklt4/OQzQmoHdY9Ssg8aIV/EEd4TUa4Om9q
 J3hrHYo5ojb+wNTUBp0YOC/HsfqkuueIT8PqoOkfP3GHokzB7BWLX1cjQDHhhrX9RnIrum+fUM0
 GaY2WzB9LFbdjdm1rnm/shHpmgKslB7sxDRy0ChvMtyRgc5YsPw/tvT3RbHnpRdAYmGHLcu6vmi
 qFMR6He6A/nYbMp0Os2sYNSKy3ZtAeJplNKkW7c5RiDnM8TRNWNCz9LUuaYSI0AYtwq4VaOIjpw
 3Y8LaTGcwb2HvPNKUAW6nFwYqaNtUktx2E88RoxBJt5QMkPkMQSrpy8PDEOc5gM0fLlXrx8uC4M
 1YmnwqT5EtrUGEhzNeA==
X-Authority-Analysis: v=2.4 cv=aqsnmiZV c=1 sm=1 tr=0 ts=6b1ab609 cx=c_pps
 a=CWtnpBpaoqyeOyNyJ5EW7Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=zd2uoN0lAAAA:8 a=EUspDBNiAAAA:8
 a=VZt09e6tDj3jojEnxFsA:9 a=QEXdDO2ut3YA:10 a=vh23qwtRXIYOdz9xvnmn:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100057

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

Fwiw, the extra NULL check is recommended in cleanup.h fwiw,
apparently it helps the compiler in some cases.  But as sashiko
pointed out (and fixed in v2) it needs to be if (!IS_ERR_OR_NULL(_T))

BR,
-R

> Apart from that a few uses in the DRM subsystem code base together with t=
he next macros would be nice to have I think.
>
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
