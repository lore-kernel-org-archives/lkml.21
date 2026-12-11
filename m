Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797017445;
	b=AZC8IEyiF9ph/Tu9x9PlhDc3clBfRk84sW66HayetnV8N91d11wrYfaTCc/CNLHrPJfj
	 7tfywQQcz9WbyJVY1KO7P78iVjOjgPNHXKe3ZQQB+TBTmOlrTeNOHm65D31UA120W3kB5
	 pjzs357U5xoCxYsY1O+bwpKT8hF/VVPj5jBLYzFybHzwWMDBDull7o12rTTvPPV6uVUXi
	 0wzbIObQ9xA63KBSYR0aC77dU1mU8gf55ZamJSazxxlCttCjPUbSRMD/e7BrlUNWj62gJ
	 AfHBsFrN1yS8t8ORnnQ+GKSEJwKOj1hmKdIBU+WlngG+4qnnDPWoiZwDNPDBBlwM4ug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017445;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:Reply-To:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5zl52JgEZyc9WL4zpwgdX1UWgsjm80JPLyb7dMa2JhE=;
	b=JBXhc3UqfKfH2ShHYXx6URVCPpEQluRCFXLc4Aw0ZIdmpK4n84Wj07ygjFV7f02luNaw
	 8JYH1Wd9WNgypbhp0YRXS5lvz3hmoQrGThdLb4KNBDxDSbZlSBLi0sI6X2Ds8oHXJmdHA
	 I6bNQSOWjiRpIVOkof7Q3/MLwbs2CR1lp0lHMzEmwr+Zfo1UKE2uXCPzJQys5SiJ0wqo6
	 k11i+GiC3jy34BiZtYAYuqJM4vJaxmrAo0Yr6pQDFwOama/eNeEH+Co56M9JrM1L2R16V
	 7WFIHp5f5eQr5CfB2R6kJAyLjq2eV0EB6+sPg8lQtJqYRx+KRhEGRKrZCF0cD6jlOqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fauKsIoJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Zh/UEcsv";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A424606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:30:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A424606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fauKsIoJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zh/UEcsv
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBGuGh6018804
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:30:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=
	qcppdkim1; bh=5zl52JgEZyc9WL4zpwgdX1UWgsjm80JPLyb7dMa2JhE=; b=fa
	uKsIoJuhhT+Hn5xfEoakcUBymhffJwfBwm4vTPt5j9/rxQYDfC9rO8hsHU6FMc/N
	KdqX7Aeer+4OXze2Gs343iFtXCgZiCcPk26Rl2XGgyxmFw0KUP9jho9aeiYkUBMd
	NiMaPrTJcQMm1sqrY8GMVzm1vr51XOXqFTKKvBAIVsl+rWNf7DSkXMqMMGE9orDh
	7cWshH3VQXANa/cAxhLioEtoRREIDr2nNx8FAsjWn4YWeQi1WjTYHL0yaemGfdM7
	Q1Nq6HDKPa6hZD7c9ssiSbRwj+CfWN+AYY4UvB9/odTaXgRM7acGufTx4jrUi9pG
	TaKaG3DXn4wBZCJRv5Dg==
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgkd7s70v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:30:43 +0000 (GMT)
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-8644b22d1e9so414714a34.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:30:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797017442; cv=none;
        d=google.com; s=arc-20260327;
        b=TxygKbPk5+UJ0FiU4fOXvbybKyTspq/92Fd4SLS2+sV1WQZDjg4Qz24wKio5V/LITS
         Corp7oQZLISUvOPGvp4xFryw+Xc0H5+yA1JSbfXPRYTPz8Tu+Be8twTCO92PhV5cvXpA
         Wcq3qQbdaMlz0vMUqQC8sIo0QeU8k7CtKHmcozXvBDR1jE1DUK5aZUfgzCppOTeU8X14
         74oujpipBT2CTjT9mw28eTkcyi9PYZgO4H7hSJdt1nM+dRg7Vx3Q9cfmPabXx7W2e2ZS
         X8wriJf+TUlcieWWcnXnO9CugJ4znVvWLtu8Ykp9qs6vKcM5QciW5yp7KsdaiXBixwBj
         pd7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=5zl52JgEZyc9WL4zpwgdX1UWgsjm80JPLyb7dMa2JhE=;
        fh=XUaX5+zi7ZxwBpNEj/rGDLdnJdCIH72mEionJmSN17Y=;
        b=GsQLsWx4QHrXNUh17c5xnOgwWwmUL5IpKC1pFvfUPUiFcOQ2q17eETq06jk7/FS7XP
         2FfVz1ilPej4jPx+GPzcdDKuXq3Cag+JDqDGVYY54fnr577QoS7evTqHinWm2WMHR1lG
         QA4hqgamgyBBgylvS6uAgGiLIS3+XbR7btjZhE9S35NfL1XU234DNiOJQ5hmLKmp5pck
         SD/2mGfDC6HkU+FZikheeZtfL+ajQbSoyUcv5Dg46zXvQF6CptxqlFeaAwyITGufM3yo
         ojtPFEvgRew6N+IivjTu/CgbNA6eFAboTYTWt6PUTqb3qW2g8ZkYg7JBE0wtW/1K/VK1
         Em2w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797017442; x=1797622242; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5zl52JgEZyc9WL4zpwgdX1UWgsjm80JPLyb7dMa2JhE=;
        b=Zh/UEcsv/FcVtlg5KXye+o44yzagTBn6SNCsX1iwo7jB3oDtPlUbAuvDGUvlL5GhJF
         zpncZkoNS2CckRRxZCQ7IU/tSwd+6ZxIGFHhy9UU8FRTYP7kzMqmW3LugHYqHht/yFlh
         8JTM+zkc2yaw1LwCs/taF8grH0tcFfrL7OTwAfKG4LHxPAbyHP0/ip0gjTVP0WefBcdg
         MuqcyQTe3VFuBZ98UOZbAcHaL1U6daf6Vo3rO85RSa3nQUlMWTz1JWKDuArl94Gy2cQ7
         IE2yi5rZkf+mn4RSjNzxT23/n+w1air8Zo24L8iTNwTttiVSBI7tFZYF8CFqStN7pW+v
         fW3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797017442; x=1797622242;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5zl52JgEZyc9WL4zpwgdX1UWgsjm80JPLyb7dMa2JhE=;
        b=esoGT+nmo2nrHOG7MBBUyCI9GwgEnRaFuWX8KO/BE5QUK1uwCUfpzrbQIuwr2fBjGh
         h3GVxjLOXZfJF/lJDQ6OWWadXUTNx1GJhO1eYLSUVmgF6ro3615Ai+CQQEz8eZ+V5JUk
         i0gQHkijjxUVJe2goZ0BWPLJsh4VsqnEAdCh+vp9v118MsGPWx5eYGrg/Ni6z6GAhYxr
         zgy2Dqu3PbIBzkdkbo/yGJv0SED1p1NCFgwOC3ysrfh7H16NRrQXDnuG7nGETS2Lxiwa
         qQ+JRqFDjZjJ4sbqHLtzYxxjXJdjrgYwSdsMOrQhLBaMtwJrgx/0M7q39rGJfrMwc9rg
         6j8Q==
X-Forwarded-Encrypted: i=1; AL+hErFsDfvS6XOk2VgXkvJ7x/7MWHgVCUaO2/Gwl6/SZuC0Fv8QP2HNQ6DXQ4kjjVMDSlmzOipK+9F5gR+urk4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/7iwvkzkFFHjq1GfEqPbEHUwMkXdHnzi+M4FtojNqsdLNsjr+i
	T44NzN+A5sJ4mvC8WES8UPI36j7rMGBYIJugTX5ifnVgW63pmBTeCecAY4VHL83P8KUnbesXPXH
	jATc8TODtyesl0z16+UfhUGQN7vJHhWCA1PUA2Srof6y9v561abFlKaDshR/NXNpm84p8K5KVrG
	t5SHr6kfpdDa/fjR+opLaCTws+zmt9ARFd7VKszJOXRA==
X-Gm-Gg: AZFdTZesyS2vwg9u4QilprBeg42giyj4aQj03Gh+jD5X8U04kQjOcHO6yDQQKbZMiDY
	mIvV3AQB6guHddkdZF/p3df1iCYjlAjEFh2J9shv4xhiRIJsPctxfFnRgTk0E5TffkD6Ng2Fo36
	ImFcWBV8ubFAdXZeispu9ggOm6qIJ1vSVRiQrDWfpLhxvGRFbe3uLHSunhkpPPbCJfYt4SoNkI9
	gV071ZQeAN7tQ5aTsMU4Q==
X-Received: by 2002:a05:6830:b14:b0:863:2172:f909 with SMTP id 46e09a7af769-8646c4d31abmr161259a34.8.1797017442475;
        Fri, 11 Dec 2026 11:30:42 -0800 (PST)
X-Received: by 2002:a05:6830:b14:b0:863:2172:f909 with SMTP id
 46e09a7af769-8646c4d31abmr161219a34.8.1797017442029; Fri, 11 Dec 2026
 11:30:42 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210234218.19900-1-robin.clark@oss.qualcomm.com>
 <20261210234218.19900-8-robin.clark@oss.qualcomm.com> <179701409081.429129.9574095716960453780.b4-review@b4>
In-Reply-To: <179701409081.429129.9574095716960453780.b4-review@b4>
Reply-To: rob.clark@oss.qualcomm.com
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:30:30 -0800
X-Gm-Features: Aa3M54pJPuig7Gi1j1w8t4aAgP97dVlZQz6DZvi7Z0WvdcPvLcPKm8gvKFtZZY0
Message-ID: <CACSVV03_8kzmOPwzETsuCdf6hJW3tPLaDv_toYz6ffU73uuA3Q@mail.gmail.com>
Subject: Re: [PATCH v3 7/7] drm/prime: drm_gem_prime_fd_to_handle() cleanup
To: Daniel Almeida <daniel.almeida@kernel.org>
Cc: dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        linux-arm-msm@vger.kernel.org,
        =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Philipp Stanner <phasta@kernel.org>, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3NyBTYWx0ZWRfX9qBewGXVzFE3
 G4J5ii2kCl8qvxwVaO2a1Nie/EYgGpNzzG3nB9U3714TevG7H25VT70quDcTTU8Rs39vp8Wg20h
 Cdvp9wAxzU4dEu0nrWkrwq0Xp3MJG50=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3NyBTYWx0ZWRfX3BYBG6SMbw50
 SSSLsB+pliEMX7S1CImk5HFVHuEyDBGxApgAvbuIGU7Eia24nHxlne9jAnF28uLJS/v1Kfi5U+L
 8c2rBtVv/UwuYftYaXIQrby7UosXGS4FaCdPLGiXomQQHLYBaTgU8bXJrHsF9GgGxyUVui8a0Pu
 +q6s345uxoPyiY8ZzWmAAbR0lfSN7YEjPf2NjWehsknGUgudcAZOI5wTF0gq4jBt438xPyZ2tjz
 CnlcVKVxLgGqTAe/hsgCNdeBlae0ptFLKsMT0LlIrRiA0d4mq3Ik9fUeqBEi/qCvmNQR/D7WKY0
 BKYGVD2pzF3ju0/grmYbEa9iuA/hQYT0IesKOcBaFUDtGMWbegxM521AWLI3Hd8upZPRsNPuhYf
 PmiKR1cJmWdNhnbfhW4yuxr+tsM5IXdREQTPSZbh3utO2Vdp10hIS0Rxjac9ClcMcX1wE9wXsvS
 rBDjgRyAjoLqOfE3Y0A==
X-Proofpoint-GUID: YvmFxH68gok1tQHzWBs73WpRfaA5r3BF
X-Proofpoint-ORIG-GUID: YvmFxH68gok1tQHzWBs73WpRfaA5r3BF
X-Authority-Analysis: v=2.4 cv=MJf1C8Zl c=1 sm=1 tr=0 ts=6b1c4f63 cx=c_pps
 a=OI0sxtj7PyCX9F1bxD/puw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=zz7IP2W6e504lQ5nlzsA:9 a=QEXdDO2ut3YA:10 a=Z1Yy7GAxqfX1iEi80vsk:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 suspectscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110077

On Fri, Dec 11, 2026 at 10:35=E2=80=AFAM Daniel Almeida
<daniel.almeida@kernel.org> wrote:
>
> On Thu, 10 Dec 2026 15:42:14 -0800, Rob Clark <robin.clark@oss.qualcomm.c=
om> wrote:
> > diff --git a/drivers/gpu/drm/drm_prime.c b/drivers/gpu/drm/drm_prime.c
> > index 30b0c7a5f7279..aed0b3cfdb63f 100644
> > --- a/drivers/gpu/drm/drm_prime.c
> > +++ b/drivers/gpu/drm/drm_prime.c
> > @@ -347,14 +343,10 @@ int drm_gem_prime_fd_to_handle(struct drm_device =
*dev,
> >        * to detach.. which seems ok..
> >        */
> >       drm_gem_handle_delete(file_priv, *handle);
>
> The bot seems to be correct here.

Yeah, I've got a v3 (not sent yet) that deals with this.. but
re-arranges this fxn a bit more (splitting out a helper for the
prime.lock part).

BR,
-R
