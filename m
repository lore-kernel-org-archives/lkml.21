Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796570381;
	b=R77sKdLsstgM8ZiqNxkxplmS/iYp+Gg6lwrK5JLhuxAwrHsn/HBF66OusU3PHXwWeZjP
	 6uy4PXud84UOF09yck7t6SFfjA2xpL2ZaBbh29UKYZlh7Oztllr/8i40tUw6tdKplJ/33
	 abQ8UDjZj/xCNu1iATNmHDuM4EPKbBJ0YE03rlcl3fcHMwKn4qgFiBStpXIK3XCyBp+q3
	 kJgrc9xCZHL0r/OCSvAjkSoPHFOxlUpPyc5vdqjpE0oxGdj2pUt0/2CXmqvr62RZx5zdr
	 caGXamCCbSRww27oQk2qke/idpu4xq/UyOiRA7z0okYQ1SXAm0paUtRWWE2zRc4VfYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796570381;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:Reply-To:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qxhiF6WzJgqHtAuokNB4CAQQxX2+sdJtLXb03/Tq7V0=;
	b=Ua33V8gKxXLFu4NX4Ho/UmhHzrCxqJJ3Uxe9dn55NxqtmPBNoz2L5lTMJsHJ5l07TFfw
	 F5zUgtTyheKIbAqdN895ZJatcH/bGHCQZDSrmJwempV8vY0QAhN0H4iO0yBNrZns/Zyi8
	 bq4V3Sc8/OtfL8tD+oH9is/288xA6lDx44Nam5Wp4Cy1j2j8uYzYyreyKBzxiy0hgA20S
	 zS0p3H+XQluW4VfUVOJz1a5nQKEszThmtj5eJkCtxqoplAG9bXb3TplhuAksf9TcpKupi
	 r60hXD+dY7Sm/gVuSXuUrkEM2/8RwYQS7kj2QMCL6fBpzVT1ll7oRbwavB+aLm0KlXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cwLVNmj5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c6rk19KI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80F04606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 15:19:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80F04606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cwLVNmj5;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c6rk19KI
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6DaB0v3927003
	for <linux-kernel@vger.kernel.org>; Sun, 6 Dec 2026 15:19:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=
	qcppdkim1; bh=qxhiF6WzJgqHtAuokNB4CAQQxX2+sdJtLXb03/Tq7V0=; b=cw
	LVNmj5Jtp0sQzYwIkWcyUZx3XZr6WsY9o4nZvFmf50+rd1EgVWoA1+AVPIiMOc4O
	fWtNdQ3BgsBjFCRU1i/XTi9MC4GSWkhlvL4Fh0bp8tcq6s+4UpJklnYUr7EzUqMz
	cHuJPVxrIO0MAvFgXtIrSldid7JZnqucV1oa/28z//89QmFt2DWysqguwPxcpW2G
	dOyV6jjD4mLQ4HDJDq7UqlIbJuE46+OBgF5FpqhigTjBYqIieQzV/zoQaIdS21OW
	Kdz0CTABuWPpO8VB72boqBLXAAXsuAzrGXW+zhX5ZBDs6kVVqqSANB4djLbVBTQa
	BBTevdQ1xDM8CwM9w8+A==
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbw8bswq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 15:19:39 +0000 (GMT)
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-49e379ab077so2493253fac.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 07:19:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796570379; cv=none;
        d=google.com; s=arc-20260327;
        b=D9p5OfPzMS8Av4kXkK/40ToqWuUn/ASEgO1ivgYrDfE6CN91JP/q+nsnYDcU4bOuuw
         5vrxeKKlZu4Yfw6s+exh3rdatYbvoMZO1bk+U4LBhj9rOyVHtClbmcmOW4nCDUGjYwRJ
         vN4XFFZHZqNgFAS3IeQ3REBc+Mlr00jD239fqARLiTKFQa9lLlbX+kuMJVuZazufVj7/
         X+PrJaHLiyg2860mI4eGfNGNunvtR5KOh3s6zJat3eVKzWZCdVojTwj2OGqaT4hr6+cs
         mWbiHDcfpOUdv22xIlAacBPtKYiFWP1WiTQk/WNd9pMVSZUEJQoAjLWYbQYmZ0JYPoWD
         6Ebw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=qxhiF6WzJgqHtAuokNB4CAQQxX2+sdJtLXb03/Tq7V0=;
        fh=B93QAwsMGFR/l6UI2p+YOTCiWgaFEaj1UjA0chggJu4=;
        b=Gtgu6itaml8eo2IZ098avEGoa6AO93Mfs5mm5ZqIaq4+fu1JuA+2F+IbIwt2LQxAVW
         xlV13MMMvh81Kdu6Fk4yfZBotfe44AIcqzPEsCW9LGhPg8+Z36TT4oJXSUuUlGpF8UW9
         deVBOntOE1IxTEZbKg/B+3HkuUE/RYBv750LeTW7i8zIR4P4SHUGKpyNQnLEm/x1j0Vd
         SJUEx/LXJmPD1NPt+gz83fO4+21tRm6SmaY3VaX/WDD+Q6ZzkBSI84DaftZiW/cOheUN
         jOwFQ4ZqcgkEnhp7Ab1OwGItrDHkSftUyKJ/3G27JlFpGKRqpA+Wh0xrPTUMA/XJTeGT
         CArQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796570379; x=1797175179; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qxhiF6WzJgqHtAuokNB4CAQQxX2+sdJtLXb03/Tq7V0=;
        b=c6rk19KIZNFHBsgPdye8xm115+0bBvP/f848WGMDKMGMppf1MIL8/MnJQ1ZkH0MaIW
         629RJTRw/6h6qQ3w5tkgifepnhgOqV/FnuguKGgKTC4WwznTGk5X1uTCTFRCiBwiPvQu
         qXx8bXN8JfpoXU5VazhAUxkcK17Acb8DB+R/Jk4Y9JANGLGTOh04hApA7ZuT0NHjv7ka
         DBSycwYZvUI8iK7IAFb4it2YA52jLas+nXVKYm/B13jxyW/lvdAHGJVO9X3GDRTgQ+X1
         asPbkTpME5x3PNUV8qU+66sJamo+kRxPKIGwos6ueix8Ae374rbCQZlNW25xYyNTijqT
         y+2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796570379; x=1797175179;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qxhiF6WzJgqHtAuokNB4CAQQxX2+sdJtLXb03/Tq7V0=;
        b=xnl3sNC1+GVsvOLkddPE93HW/1YCBHScDS/UzFVKgpx/rFAaIF24s8vMl2EoesQ8CH
         KCyzW70KIJYufAGP3h0VjGP81qF4QoJ2UzR/nY2ElKknL4f7gcwZ0lx5TOcWJtiACYQ7
         OhoW74EeTP9KJU57uHM+Z/IrzOTizwOQixSSjhBD0ln+OASYYTGvqbZL3Gto6oZUaEMJ
         H3VzjZ1W6wMDu1HNDQ6YxvoJgmwudL33VBCixeWI4gbrZ/yr1arRmRLs8jkWNyHzEulS
         /xxzuuFPWyUmdHhuBPq94XwxhJd7aPoymugSa82Os+zx4Zz09xbDOoJV9j7FzMbDtnIG
         9Pvw==
X-Forwarded-Encrypted: i=1; AL+hErGnQZgbamnLmihNU0ahrt8j3udC15TLF9B6JoffIoeKKZNXrJUwiG3C3MPK9HX3Nowu5ex5GeNl5WnkWtc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdvUjmNgb0++q8JEpbQi+wo4HVjGNisCjuQs2kfNWWuoRvAmGl
	8hb+BN42blJv4wdJBAfBi4xmNSRfDbTcJo691tH+PddcNcVUWEuKJSv4PjCCxTZnpDGM9BTbKZo
	sjb0700iuq0QF9pwhU2sS29jVoRoMmtzLdMfmzYwAwYuOx9iuH6/8QlWxtXUZ8XM1y7GDsEWwSR
	5J0COeLGatAwF2L6Dn5iIiKc3bkSrf9fmyPKHKkv6Gsw==
X-Gm-Gg: AZFdTZctybu/yeFt+lhIGfgN+R7ipR5vHKZ4s6OsKK+egKOZyfZ+cmIljcTCH52Ixus
	IOKWsDHvcvbAhonU7lhBgQ4AqwuFUdUQJVn5dHk9rO8A3IbQWdBUMq1b17atfM3ETfaNweR6hGN
	+7wIF/mlyNG+gyX9uEDfOCLiFDP8rA4A9uJpJ5d4q0dG2bM6kk99/3dFFl4JVUIj4ghgpzxuaBH
	elScgqrGyAEMbFZ+yGCPQ==
X-Received: by 2002:a05:6871:e7c7:b0:483:67d7:e045 with SMTP id 586e51a60fabf-4e3d5d3585bmr6968837fac.17.1796570378772;
        Sun, 06 Dec 2026 07:19:38 -0800 (PST)
X-Received: by 2002:a05:6871:e7c7:b0:483:67d7:e045 with SMTP id
 586e51a60fabf-4e3d5d3585bmr6968812fac.17.1796570378262; Sun, 06 Dec 2026
 07:19:38 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260916-vblank-deadline-lock-v1-1-df377ba7f184@oss.qualcomm.com>
In-Reply-To: <20260916-vblank-deadline-lock-v1-1-df377ba7f184@oss.qualcomm.com>
Reply-To: rob.clark@oss.qualcomm.com
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Sun, 6 Dec 2026 07:19:26 -0800
X-Gm-Features: Aa3M54obOXYbPUEXcjUbBADzmTI2UVlrP0fmKSOjuqoXNboLUQoPcDzB4n9D9qI
Message-ID: <CACSVV03Yze--TVcQbWHT3OgD_G2xqNHqC05Y3Ce16qAtNEZRmw@mail.gmail.com>
Subject: Re: [PATCH] drm/vblank: serialise drm_crtc_next_vblank_start() with vblank_off
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Sean Paul <sean@poorly.run>, Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Simona Vetter <simona.vetter@ffwll.ch>,
        dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDA0NiBTYWx0ZWRfX5+nhn4tFdkV/
 ap5EmFRxnHBAlhUx4Yjpzw6JKO9eRZl+MofTSxjnK/ZetvZJIdyrxv9IMjfjl0GQnOCGLHTqTWU
 H9op/uY9S8Rb1/6kIoEkOnXc1kRqAWA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDA0NiBTYWx0ZWRfX4nTTmlK6hDFP
 trA0nMWtgNKbN2TOhxLWDJuhRWuA+qzyzZY315N36YxFVtXIRDxhh3YnYDwcrkMVr/xCizGCNxZ
 gSpIUE9q7pfEHUOjsGan6u7wP7XOJYl+pqm+YoqdsTc/QORK3GLoqM9Jgb5+hziNY2MGNs86VUS
 /NYChajcMYj2/QP+3F4I4P+5XeJIL62JC4aor6vvT/Jq9vexKnR3A15JyiwfwZ/27B2g0g//H9S
 Ze9BHVAdCdrIlAsSU8gKa+XYRXMzKEQlez7ntitkLWhvhrD/90QC53aCnmORQ/MsqjgcUQN2WSd
 /5pQMDJn/6967sqX1IdeEuL/+LX2WEfjAsUv2wnTds2mdO8A0QsCdz7RTXPRQ6giSmnQgwDjGae
 AhQEqtpVLMddtE/x+19tioc5A4mOXlyl5tyxKzxhgYSUJZWgjF6FLsKkEXLwztH2fcxAjrsyHpV
 L08hXjg3wa6bjyDhy9g==
X-Proofpoint-GUID: KHz_HYEhu4Vsyok0IF49AUg31fABvTib
X-Authority-Analysis: v=2.4 cv=b7cncdGx c=1 sm=1 tr=0 ts=6b157d0b cx=c_pps
 a=CWtnpBpaoqyeOyNyJ5EW7Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=e5mUnYsNAAAA:8 a=EUspDBNiAAAA:8
 a=tv1BehGJofA6v5rdmMkA:9 a=QEXdDO2ut3YA:10 a=vh23qwtRXIYOdz9xvnmn:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-ORIG-GUID: KHz_HYEhu4Vsyok0IF49AUg31fABvTib
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 impostorscore=0 malwarescore=0 adultscore=0
 spamscore=0 bulkscore=0 clxscore=1015 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060046

On Wed, Sep 16, 2026 at 6:22=E2=80=AFAM Dmitry Baryshkov
<dmitry.baryshkov@oss.qualcomm.com> wrote:
>
> drm_crtc_vblank_off() zeroes vblank->hwmode.crtc_clock to arm the sanity
> check in drm_crtc_vblank_helper_get_vblank_timestamp_internal(), which
> asserts that an atomic driver never asks for a vblank timestamp while the
> mode timings are not set up.  The only caller that can ask for one outsid=
e
> the vblank machinery is the fence deadline code, and it decides from atom=
ic
> state rather than from the vblank state:
>
>   msm_dpu ae01000.display-controller: [drm] drm_WARN_ON_ONCE(drm_drv_uses=
_atomic_modeset(dev))
>   WARNING: drivers/gpu/drm/drm_vblank.c:756 at drm_crtc_vblank_helper_get=
_vblank_timestamp_internal+0x310/0x380
>    drm_crtc_vblank_helper_get_vblank_timestamp
>    drm_crtc_get_last_vbltimestamp
>    drm_crtc_next_vblank_start
>    drm_atomic_helper_wait_for_fences
>    drm_atomic_helper_commit
>    drm_mode_cursor_universal
>    drm_mode_cursor_common
>    drm_mode_cursor_ioctl
>
> set_fence_deadline() skips CRTCs that need a modeset or are not active, b=
ut
> both of those describe the commit it is called for.  A cursor update on a
> CRTC that a concurrent, already swapped in commit is taking through
> drm_crtc_vblank_off() has neither flag set, and that commit runs in paral=
lel
> by design: drm_atomic_helper_wait_for_fences() is called before
> drm_atomic_helper_swap_state(), i.e. before commit_tail() waits for the
> previous commit.  kms_cursor_legacy@long-nonblocking-modeset-vs-cursor-at=
omic
> hits this window.
>
> drm_crtc_next_vblank_start() cannot spot it either.  It guards on
> framedur_ns and linedur_ns, which drm_crtc_vblank_off() leaves at their o=
ld
> values, so it walks into the timestamp query anyway.  Nor would testing
> crtc_clock there be enough on its own: both it and the query read state t=
he
> writer may be changing underneath.
>
> Take vblank_time_lock across the check and the query, and take it over th=
e
> store in drm_crtc_vblank_off(), so the two cannot interleave, and reject =
the
> call when the mode timings are gone.  Every other reader of hwmode alread=
y
> holds this lock, drm_crtc_accurate_vblank_count() already calls into the
> same timestamp path under it from process context, and it is the innermos=
t
> of the vblank locks, so nothing nests the wrong way round.
>
> This does put the driver's get_scanout_position() callback inside an
> interrupts-off section on the atomic commit path.  That is the same cost
> drm_crtc_accurate_vblank_count() already pays, and it is bounded by
> DRM_TIMESTAMP_MAXRETRIES.
>
> Fixes: d39e48ca80c0 ("drm/atomic-helper: Set fence deadline for vblank")
> Reported-by: Rob Clark <robin.clark@oss.qualcomm.com>
> Closes: https://gitlab.freedesktop.org/drm/msm/-/merge_requests/243#note_=
3662857
> Assisted-by: LLM
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Reviewed-by: Rob Clark <rob.clark@oss.qualcomm.com>

> ---
> Rob spotted this splat in the drm/msm CI on a sc7180 trogdor board, in
> kms_cursor_legacy@long-nonblocking-modeset-vs-cursor-atomic.  It is not
> msm specific: the fence deadline code queries the vblank timestamp based
> on atomic state, which says nothing about whether a concurrent commit has
> already taken the CRTC's vblank down.
>
> f2c7ca890182 ("drm/atomic-helper: Don't set deadline for modesets") fixed
> the case where the commit doing the query is itself the modeset.  This is
> the other half of it.
>
> Reproduced and tested on an SM8350 HDK: the WARN fires on the first run o=
f
> the subtest without the patch, and 20 consecutive runs are clean with it,
> with CONFIG_PROVE_LOCKING=3Dy.
> ---
>  drivers/gpu/drm/drm_vblank.c | 20 +++++++++++++++-----
>  1 file changed, 15 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/gpu/drm/drm_vblank.c b/drivers/gpu/drm/drm_vblank.c
> index f90fb2d13e42..2984ce3b68ed 100644
> --- a/drivers/gpu/drm/drm_vblank.c
> +++ b/drivers/gpu/drm/drm_vblank.c
> @@ -1020,28 +1020,36 @@ EXPORT_SYMBOL(drm_crtc_vblank_count_and_time);
>   */
>  int drm_crtc_next_vblank_start(struct drm_crtc *crtc, ktime_t *vblanktim=
e)
>  {
> +       struct drm_device *dev =3D crtc->dev;
>         struct drm_vblank_crtc *vblank;
>         struct drm_display_mode *mode;
> +       unsigned long irqflags;
>         u64 vblank_start;
> +       int ret =3D -EINVAL;
>
> -       if (!drm_dev_has_vblank(crtc->dev))
> +       if (!drm_dev_has_vblank(dev))
>                 return -EINVAL;
>
>         vblank =3D drm_crtc_vblank_crtc(crtc);
>         mode =3D &vblank->hwmode;
>
> -       if (!vblank->framedur_ns || !vblank->linedur_ns)
> -               return -EINVAL;
> +       spin_lock_irqsave(&dev->vblank_time_lock, irqflags);
> +
> +       if (!vblank->framedur_ns || !vblank->linedur_ns || !mode->crtc_cl=
ock)
> +               goto out;
>
>         if (!drm_crtc_get_last_vbltimestamp(crtc, vblanktime, false))
> -               return -EINVAL;
> +               goto out;
>
>         vblank_start =3D DIV_ROUND_DOWN_ULL(
>                         (u64)vblank->framedur_ns * mode->crtc_vblank_star=
t,
>                         mode->crtc_vtotal);
>         *vblanktime  =3D ktime_add(*vblanktime, ns_to_ktime(vblank_start)=
);
> +       ret =3D 0;
> +out:
> +       spin_unlock_irqrestore(&dev->vblank_time_lock, irqflags);
>
> -       return 0;
> +       return ret;
>  }
>  EXPORT_SYMBOL(drm_crtc_next_vblank_start);
>
> @@ -1405,7 +1413,9 @@ void drm_crtc_vblank_off(struct drm_crtc *crtc)
>
>         /* Will be reset by the modeset helpers when re-enabling the crtc=
 by
>          * calling drm_calc_timestamping_constants(). */
> +       spin_lock_irq(&dev->vblank_time_lock);
>         vblank->hwmode.crtc_clock =3D 0;
> +       spin_unlock_irq(&dev->vblank_time_lock);
>
>         /* Wait for any vblank work that's still executing to finish */
>         drm_vblank_flush_worker(vblank);
>
> ---
> base-commit: e6e35979777d646fe3c7c94dca7dd32fb25d45f4
> change-id: 20260916-vblank-deadline-lock-727dc0e182e9
>
> Best regards,
> --
> With best wishes
> Dmitry
>
