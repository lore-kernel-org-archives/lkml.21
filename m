Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796114902;
	b=5Jc5UbLzCQKBzAVwmWlXdYZTmvWoehFlQ3i8gEovGn0dMYu9LPSOUsM4M9iGEqgpy1jz
	 MYmtgMro8ZVg5WHsvMcO1cZ+NmhxtQeMMkPLy+dxpFFuz0tZI/7/a7XLJAxtDU1zJRnXW
	 Nd5UPdYmgyl/pDcR33ZHXFR6dwLcf9I6TJdwsTfbY80Sc2GN+WnQOAB8IZQN/6vYJTbmR
	 RcqffxOSXptcGD6gergbzyWk3igH1nKWq93uzTUlJwAOUXcMBX9EvtzH1ZyCBdbGTWTQ+
	 O4pSGp6IS+ZpI9+lEER4MpcX6vRNWtWyupeN4fziGRfD/ke84/LbRoYvi1pORTMh32g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114902;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Fhj2Yuk2rGz1UkQK57WC2VhQn+VCu/pnAc7ihSHw6O8=;
	b=paYrh9haLldtrV8LMx58sdr8loWrLYWVM/K4/+zzQda/7sDYLwCc3myeTDdS8naU1oBi
	 vuA7e93lWMH9PJKAkRB0rVT7FDAfVhkERAkOL408siMRjMb5xKHXbOoE1Eik/mDGICNv8
	 40SbhoAM4ScAflMLIZj0oH37xyQ07sLmmi5KvcolvMCGLGhXgIU3X3SHizXNlemT9O2M/
	 ZLn4WKngJyKuBxw392Tp8pYBLAvyB9l63eWFOPyuQHJLxcgl70VVsmJKg5vlvDx+ChIQK
	 4URgONGbYhvCyJ/tJGYPSisymtgHD7uslorQK+OgaqMqkhH7EycviaGyM8RKxtYA6Lw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d3owaqYg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="SKPQODm/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 215B9606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:48:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 215B9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d3owaqYg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SKPQODm/
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B17uuWd2693555
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 08:48:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Fhj2Yuk2rGz1UkQK57WC2VhQn+VCu/pnAc7ihSHw6O8=; b=d3owaqYgl6ao4RQa
	Hqhf/SSF4Wd8nlBfUiRMBBmo5ZtNb/mmDukj9SinJZPuNZwEyvYBHxV7r0T76Ei9
	SrcOA7MjPuY5piZF1lRnGUoGf+ue4AeQqs+eYUKiS7/PkL4+atHkIbHzaZWON2xH
	q83r5cXOMohovYYVD7HWZQlK9Wp0b85/cneQwXy8fe14g8G4X2s7Z1NhmiL7HQ5u
	MqlO5UvemHyW2/+k5CCZ1LZhWtxDRbavgxgF+GONY4Iu+uygIsDsGnR/hRrhfDKH
	oceUHfACuXaWtqZWTZfcjijcAjyZ3O0W4Mhl5PxeJzVo3AWatX9vPhZy7CzStyPx
	FZbu0Q==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ta1g6r7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 08:48:20 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a1db3cd3cso596253085a.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 00:48:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796114900; cv=none;
        d=google.com; s=arc-20260327;
        b=k/FWmKSvKJVfYpYgiPl+mMU5DOTNTJ4CuvkhjWdiFOgiSSNLztN1XCOa/X5pzTjxqn
         xCJeV1zhRknsdsJ29PQUqAhE0rhIZVS/YrIa/m7VeeMGgl75Xelhy8nyTIYXqovH2rdO
         zpJQJ+8tsKqVjM6r6qeKAzawHbAalpGnsuAEx+QIcKNJ2pO9ciZLU5eIDa4qBerJG3aY
         b7r01wE43VNYULrealmYBCLpl6pFyORwKCDJ2p+JcWjOszaI2GZZzIDlauMFVndRoNOO
         pYd9qO1p7z5nVdIQMo6fLZjzYj/Jo8sDSt/cLGEj+TFNRoyN06Vx8cJUnIZGmu5XlpLX
         AXOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Fhj2Yuk2rGz1UkQK57WC2VhQn+VCu/pnAc7ihSHw6O8=;
        fh=2O37bKXjo1QWGeR3qIgLNBadFKiESnYYuk5sfib0m6M=;
        b=TFeM323gIKrkIuLq7pe+rEeGhdKF5Y6Voi8CGwuBDAX0RVsuFLO2BpKr2h5o+PwTTv
         yf7OYDNcs7Avy8qVHh3WLEjBBUtwPjP0XKVARZUxvU0+Vn3l64fPUXvxQ329qSxEEz9k
         LCeDOSuqlnKTP/E/S6ldlZ2hix1jFBdykLlvQvoAI0TGhUv9iAsWv8SrlJrY15KPumIc
         BuoJEMLo/aYl++DO063UQOdZuXW+TMbk1U9gHbR1jEbOMbQpDNldNl/7BIxH8c3cHG4T
         4nL86zW8sYiU4AvL3TITiIZX154qeaH4+2erbKE0gHzaGHUdECTQdCanlicdSeOzjTC8
         hDOg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796114900; x=1796719700; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Fhj2Yuk2rGz1UkQK57WC2VhQn+VCu/pnAc7ihSHw6O8=;
        b=SKPQODm/hK5X3gt4a0dEqyUY/sxVV0YWLgKJlokKYTSqEZUyIuTB/DTDrCvPoYnVj6
         Cry20WCl8bMDx90/bWRi0hgcER+t2hLXubouHUA8pxVsNCLqE71AZ+5NSCGzKWOmKxn7
         3ClNKPUdxsN/KuyqT8NmCMaMFoU1zGkqOBzueqRKt16t0czOoGoROnOUDyR8paMHXkdC
         0PjuyXlgHrX863CtKo48HeznKKxqZS6AVQd8rs9ENYmtM1SQTI9Sck5cOjmfNS7rhUS7
         GnibJ2QFHMvhfx2NHiq1IoJWVxFfUkZ6Ive2faIx/uhWKcQbbr+SaYHbHCbLCf+50Jsn
         2Enw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114900; x=1796719700;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fhj2Yuk2rGz1UkQK57WC2VhQn+VCu/pnAc7ihSHw6O8=;
        b=yhsMURUqRocnXlA9Ihe7VPPJKISaKG2OWhZ1edPiIv3v9CHq/gNlWnIz8GOlpV3gyQ
         Za/ivdDTSIoMCrSCCkWbIizSorxk2zQylJv88dINr5EKA9+tH8kt7RgxFGuMg/QU2E36
         +06W6qGIbGYBv9qXOvyVfoG8EiEKcmrglTaRfa/vr68vt/htamKLz53QPyBdfySk0HwP
         NaVYw89MMNbVfKPNwK7twNYtsjwCpxPp2WWzG6XDTiLOkEFQMe5LZKJ1LpDo1urGD50C
         ok7qN7fqrCBEsfGDojeLH4OSOhk03n7sgBEZ6F3T7al2xf96wnBpiaeWdgep1GzANJ/t
         M/ZA==
X-Forwarded-Encrypted: i=1; AL+hErFm72JOql9s2kXfr9LFRj/w2F0p/b85pORQ7L+7in/YnLQ2w9vZQFM3p9YxkYV+bb1uemve1p5QHdx19rQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z95+LJsOfDHQ0jx+9WYQ/l9Rd8M5KCoYuNkF7F9fr9RTjVIewPF
	joUl//W7HgcjJNcbaEYLNMB4sdR+mv6B5ms30hN+kwAiDGnMdBCKDkoUCOe4E/fNHJNba2/nAXK
	OH1hP5NWd0HqgZRUWLygdw0EZh64Kp4y/9idcI6q3HEleaMxvB2pWBypePUdUsQ6PdftYtr9vyB
	ibXEWQXVbvtwytebPfg9BrtuRqERN5+NmFUuvZW/XgWg==
X-Gm-Gg: AZFdTZfdKGiXEuEU9odcEvfDw1mQMD6YC4EXrDPTL9Aononz5jkM5lNFBScopZQ8QeA
	kcXZutFnJDN7toemXCnI4RQ4yU9vIEwqO17Sb+3Awc1KA2IZmmtEnmryEmLdwR2AR+AqIwULURY
	V7iBSPlvnnrq7uC9gdxr+H7r87jI38u2k85vnExX7uGfAGTQeNxlbtoufnrNHDc2pbviGbvvz3A
	kwxCX3QsaOhnZPevbFGP4dxvLpba/LRTRRqHeqAzVKUro3spU260r18e0reS8I8Ps5Ag5oL4DYr
X-Received: by 2002:a05:620a:4724:b0:949:6ece:8af9 with SMTP id af79cd13be357-949ba9a0212mr6936317985a.34.1796114899809;
        Tue, 01 Dec 2026 00:48:19 -0800 (PST)
X-Received: by 2002:a05:620a:4724:b0:949:6ece:8af9 with SMTP id
 af79cd13be357-949ba9a0212mr6936314785a.34.1796114899326; Tue, 01 Dec 2026
 00:48:19 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128233157.966718-1-vlwwwwww@gmail.com> <20261128233157.966718-2-vlwwwwww@gmail.com>
 <CAFEp6-3t1sj+9ASvTX9pNKTEtao9tUMCZ7aYNZ8S8sG0NG+j-g@mail.gmail.com> <20261130225341.303658-1-vlwwwwww@gmail.com>
In-Reply-To: <20261130225341.303658-1-vlwwwwww@gmail.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 09:48:07 +0100
X-Gm-Features: Aa3M54rhVO283lwhcOXHkIxIyqeEpI3L_DngAYy-EXSwt06PN6WBYWas7luyxRQ
Message-ID: <CAFEp6-0iaupdXr6hiDEqTHfErkYfkfYV4-s_au-rRz7si9q9dw@mail.gmail.com>
Subject: Re: [PATCH ath-next 1/3] wifi: wcn36xx: set RX decryption flags only
 on encrypted data frames
To: Vladimir Bely <vlwwwwww@gmail.com>
Cc: Jeff Johnson <jjohnson@kernel.org>, wcn36xx@lists.infradead.org,
        linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: WibhMtChQIaQ2zX-dPinqSjzA5Q_WHxO
X-Authority-Analysis: v=2.4 cv=SpkFe/O0 c=1 sm=1 tr=0 ts=6b0e89d4 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=pGLkceISAAAA:8 a=VwQbUJbxAAAA:8
 a=aVKMm3tELMWbN-zltkYA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNCBTYWx0ZWRfXxMBMwfONGy//
 Y3VKoedLke++de0eW9O4q+r3zABIzIAG5p+yal6LYH45oyvD0lhJGaqCfbx6VJ+rYBX7TpY61ck
 WDGIaeWJ8jFRb4oQBvOjcMmJnLKWZOw=
X-Proofpoint-GUID: WibhMtChQIaQ2zX-dPinqSjzA5Q_WHxO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNCBTYWx0ZWRfX0tM9znE5BiaA
 kkl1Y8pZGy5qrhzqhi/4T8NE0NCD3iBhBR27hT94RC3F6Bh2vNC60FzLpmbt3mxS7ZvfSgga5va
 sEj1A2IQVHHXsfEEQTZWb46TJYNXAZldnSTwspT1H8JoswoYb1iau/twHp2yZLbEqxdcWM5c5eR
 4IPfbED8akeW4+N4C1Cdh5Fn6K0ccolZyzFR7UenSF5bCL3pdOTMmDn6NRV2ja0lw01wehelPJo
 l4KN7IDljzVcv8Z2hOabT4oBZl3JaUWyzDPdtC/BhYTp9KSBSLqMHf+bkMDH80fizH/ZlTqniyQ
 v9cjCDDOflicdbbLzvQ2qZEoAkQgoSHZOgyeRQTBa+4r/kPU+Xl+BpHus1oi5IhDnscugrtTfGI
 ECX7q7PpOAb19HgMOvqPYvoM0w2q4wfO1w/xEhNjdyKzbI3Udj0lKERbd0fgdqpEXrS7/joAvkN
 Kw/J9ElqvTY9NnY+iGw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010034

Hi Vladimir,

On Mon, Nov 30, 2026 at 11:53=E2=80=AFPM Vladimir Bely <vlwwwwww@gmail.com>=
 wrote:
>
> Hi Loic,
>
> On Mon, Nov 30, 2026 at 09:59:58AM +0100, Loic Poulain wrote:
> > Does this cause any user-visible issues, such as connection problems?
> > Should we consider it for stable, with a Fixes tag.
>
> Without MFP (patch 3/3), it does not cause visible connection problems
> on standard WPA2-PSK/Open networks -- 4-way handshake EAPOL frames still
> pass through even when falsely marked RX_FLAG_DECRYPTED.
>
> However, it is a real security issue on current kernels: because
> RX_FLAG_DECRYPTED is always set, mac80211 skips the plaintext checks in
> ieee80211_drop_unencrypted() and ieee80211_drop_unencrypted_mgmt() even
> when a key is installed, so injected unencrypted data (or unprotected
> dual-action management) frames would not be dropped. Once MFP is enabled
> in patch 3/3, it also breaks software decryption of robust management
> frames.
>
> So yes, it seems worth backporting to stable with:
> Fixes: 8e84c2582169 ("wcn36xx: mac80211 driver for Qualcomm WCN3660/WCN36=
80 hardware")
> Cc: stable@vger.kernel.org
>
> Would you prefer that I add those tags to patch 1/3 in v2 of this
> ath-next series, or send patch 1/3 separately targeting ath-current?

Adding the tags to 1/3 in v2 is fine.

Thanks,
Loic
