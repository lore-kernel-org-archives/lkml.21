Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796042305;
	b=MvWdX7uX54quYioyVV+nkhhxn1BuV1LiabLa/WYODHGVLQ7ZjFAjjWG/DFxViRQpfNkn
	 vXwQuhJ/FGsMeYKxorLsLHdUfpjiXpOZIaGm25Vo9Ta25Kfs3x29IYvmW72aWA+LFOjdD
	 Kgw3y5Zff3KbJBq/jj55DskGJwXariAZg5fZChmDvf/ohkMmYftAb3JEpAz/LRExT6QNN
	 Ca57aK9FhE9093fojYasppdAbMCXLVxMIpmrE8zDbRxVIjGuAglXeyUu9856fmNgWdsu1
	 XwNleejBaiEHvP8INs2DWPbfDTwU8xcAl09XYYGkincQ4SiYTHu3PncN/gYfIPDBosg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042305;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bvQDtmwvbMmt/39sUr56yBjdOSfLS2l+Vc/qSJkS8xA=;
	b=ZoYzyg23sr3fiImhjAxDrT+aKnSTxDu8JNDhiv9Ms+THjATQB2kQEYWhchbAcK/fzaWJ
	 H9oZam4yELuNoRMDpndxMHPNRLHs4RYq6UyF9Me5cTqcjlODXHkoXM4sTETqnO6fj/Scf
	 C4l3KSyfApLxGZoBjmOx5GQ74bjLPvvMJFT0CzYwSnkALKK1pHbl0gz7pxk65x8PTqHOE
	 5l0EkGKh4BtD6IpQThkh8KQA1Mb51Cv200rsfSazIrWhYIFs1FXZbAPIsRxkly1CQU0hC
	 PFy1NvsHEg3KmCSVciaOLMBnI2yFu6Yubqpcy6rHINiqYR3Mq/2fDeKjKIhDKyeInvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="pXFq0I3/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jdW4GTbx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EF1B606A32E
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:38:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EF1B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pXFq0I3/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jdW4GTbx
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UsLk1721322
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:38:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bvQDtmwvbMmt/39sUr56yBjdOSfLS2l+Vc/qSJkS8xA=; b=pXFq0I3/yoEsW8ZU
	yvJIsFLyvMbnhWtD/iHSm3l+vWiN5w5vjpOKV8h8fTgmwepRMKvbr0AUiAT4Hr88
	kINfOugZ8OydxBaz6r7/Om3iKDxGAaIXaSNURnCnSzAwG5B1sClEel382/M/DDS/
	e1R6MI43st3ubZR8hDEQxFsyU7wLLR7L4/YNQ1QmbnMXrMVFN6m+9TSRns0I050p
	x6o/k57mCdsjxd/A/3al4wQsk00BSIdaFAjKx4zs6h3cDnLFrUqDLtp0pyDy8RSr
	pmggksHUfqh0RVDzEEzJ9MqexEgopSw0b/S7/UksauCUqwFBgjH1PSKzswZ3nDbR
	ZdSrnQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfs6t8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:38:24 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949dc497896so977110885a.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:38:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796042304; cv=none;
        d=google.com; s=arc-20260327;
        b=OxujhykLMlRg1yq/WV5PssG4Eo0Dp4vZrAWXgF4X669QJ8vfH0r1M4eq2icfeHYRa8
         VfI9b8qsyFs1I9ziLPivxLg+DQhLIaVCwvqPn0p/nxyPuHiM3eXKxzYfSZhQv5N7sfPL
         0qQVz1rBPH1IpBE8hE+J0uixC62q/kt87/3YoDLD2Oqq5Xu9+fYShslSh7AZ+mzHKTEe
         jokCdtr6Laafse4polDAJ2zuf4EouIupfVCPAGX8w6SBchlGLoLOrY7kLfPrSY5z+3Wc
         n/35Sqr9UT0qEsVCh5y5EeuLgg/sENGcdDYvXWmvCMp2bVlWgoYtde8Rl27DfYAx7HKm
         lOTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bvQDtmwvbMmt/39sUr56yBjdOSfLS2l+Vc/qSJkS8xA=;
        fh=cxQLqz3Aq9BP9owtzS7bEVLRSwuX3BLUwCVW4f0l1dE=;
        b=niLIkNUAPa+/bWvXkmJYmMXVVZNZfwO6kYPEjF2U6JC8zdGt402IkmYoPfHVhDdAWf
         LNSrdtUeHgCN11JHFpUwPE8Z9bM8Ub1EhU+QhIJ5pU6EX9HQJFatdkstkxJT509vzlMw
         j2rAjwjn/5DeV3x3EJeFQs98+L0pyFPtHK/FLDcGUpUW/f6UNauB73msd6ALvr1bKGjM
         Z7i3m2hqfzRavrV89iPhcNoGym3qWZ64x6M3thQx6i2cpXFaYixBcWOsMHH+HFprTpC0
         B/D9rch5zzNStJ6RkBs5edI3CHBWuI0+I8xfwy676nXHW/7zOgZmyY11+/Ty2yH65Dkl
         NdrA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796042304; x=1796647104; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bvQDtmwvbMmt/39sUr56yBjdOSfLS2l+Vc/qSJkS8xA=;
        b=jdW4GTbx4ETsVBFNjmWpqOPtOAhVSLFasRd9NC77QdTs1xKELbg9tKyj2jSUkYxKLJ
         9QO3QtTFtOV7Lp3MJZgoML/64Ljj2WgllhdZBlM5KdU6xMjpaPd9s0kcVADWn+zL1MGd
         jRnYiLo+2FFkd1aHy4HSuc8+2N5fVMafQWVkAugScgdQMheFpgFjrgswRwcorBQrwVfS
         n1YcYD9IgcJYw8zVVejzdrgJ95xBDDO0MB0wIy0rqs7HeCh+YDTYCYmryGmvOCEwNQQU
         URNu1HDTJCI2jRpAeaww5qTrnds8LF5akXMzqy3n4FIzHjI48iz2m47AmB9O/Q0IxAKK
         PEfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796042304; x=1796647104;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bvQDtmwvbMmt/39sUr56yBjdOSfLS2l+Vc/qSJkS8xA=;
        b=wQMvOGSEYTkPQY1WIEcrRWRgdELGH+vlkhAEhmS1wRGvCPbgUJRFbiYlBdVyvoyfbj
         MpDqvLmJZ420EIZ9NBTDR40QttFLcMwmywdFUhpJhDIFUaEzN6weBodvkoNVbIKok3Pq
         zvkn3Zep11QizgUi6C98/MSZBdc/gUal+O6e5ZpUbgTEpcId1e+npvDIesJH4c2hlwpp
         rvLl4wd1Ft/C1Vbv0fgEYoGshSa9HvnKN/yndh/YLVl/6LzR4SqpEPD+fM1zxY20HH3S
         IohHYvvjc6yIp2hPR3Heuv6Dl1uzeJcxGhgs38G4rxsJhbH40d45E7y0qUZ4A8spsGUW
         EYgg==
X-Forwarded-Encrypted: i=1; AL+hErF92zwsQTustAwCi4gOgWmZ5ipMK2OFdrsEBfS3s3Gh1wNiSwB8o2yK7qjKChWtUccWE+pqJPkcztzEpsI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+QmLhMdmEpWn7+BCpEDxlSUGR+1KneM74ZjKsaIofpew1Ir4QS
	RyvHZdY9rI1xQCAZsxv0JH7uu9mOFyGfgo2/5HXtezt6+jIwpsTCayKCL+JOhP4XFVyLBFEP5QO
	2jLVFYzv9jQt30STiFFVmcSDG/xZJJMx3uQWGOoFrlMjJAz6y//v8d8mYtucArfYKN4XkR+ktUY
	O7m8D4jSS3aX+2LI/OzZnzPjVNrzHON+v3IrsgGF7S0Q==
X-Gm-Gg: AZFdTZeOFZoXdcMyZkIDkQVWgARmvBz1n/fu5yWV8I/+UAQWbE1A4W1Xy65Q/qr54MB
	ckZaarWwc9bI+lYUKR/IID9OjVeOphbv5603e7l1CNLKphq3yVFTIvynHk/KUbEPCpYUmftTLrk
	yE3PApQFzPF0ZcQiulxQEg+88fUX8UX1rlLzO5HMrbLNzkrHOZrzvkrWU/p0TrWo9MGy8e4haJX
	SOvZbepXLBC9NDBZGXjYlLYwfqyXvI4JhwRXoXhL2DIIWiihPguUwV+sfqdsp1CDidJSUu9Ff4C
X-Received: by 2002:a05:620a:7209:b0:949:ea91:b4e3 with SMTP id af79cd13be357-949ea91b849mr3488053585a.50.1796042303745;
        Mon, 30 Nov 2026 04:38:23 -0800 (PST)
X-Received: by 2002:a05:620a:7209:b0:949:ea91:b4e3 with SMTP id
 af79cd13be357-949ea91b849mr3488050085a.50.1796042303190; Mon, 30 Nov 2026
 04:38:23 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-cci-imp-v5-0-d2ac891f2bc6@oss.qualcomm.com> <26d867c5-c3be-4b40-a958-7e43e2f4c3c3@oss.qualcomm.com>
In-Reply-To: <26d867c5-c3be-4b40-a958-7e43e2f4c3c3@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:38:11 +0100
X-Gm-Features: Aa3M54pXS_I7wQRk5jmgoOfaRd6_-0xR5uGF3d_slN8IPt_5B5j8iBiK5fWqAus
Message-ID: <CAFEp6-142NTaW1u6tP8db+Vg2NaHxRAj0db4ANS9wq4KFJJkDA@mail.gmail.com>
Subject: Re: [PATCH v5 0/7] i2c: qcom-cci: Runtime capability detection and
 improved read/write
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfXyGiWGMCAFX9F
 U/fhOaqhgbVMYuOSRiQthVkhbLQP+JqEmxi45XpMRZYHFx4MZiVg/6dff1D0MkKXjWFDbpm833z
 6tD2t60BTjpMPb4dcZcW/gmziuXG9z4=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0d6e40 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8 a=uQR5PUt6VmvdMYCnmtwA:9
 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: G1oG6cuaW_grgxrC_pIehwi7oYFgGxYv
X-Proofpoint-GUID: G1oG6cuaW_grgxrC_pIehwi7oYFgGxYv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfX0aC24QG/M/YU
 KwP/4xtme4aaR60e+hPn5ajxRKj4oeZMfCc2lbzAVgb4bmzaObQg3BlVl/bcOlOA+jvAyNAxWas
 RqBkIA5A7pLBqlhU+6ZIezSQvvSpbRsKbSggqkbSacVTcTSjqSPEXrHOhe+ROFGj2+m+NAlv53C
 Djh/DtQ2tMp2e5hflwur9/iSIPaEHTX2KIjpCgOUMVOH6hpLnIEvySOCvhvf0dNviA0uUQZk5Fz
 o2RXjzlXk593YOBZ41/g9GXerXjA5sz4FbleP0FHKOxRr4Wj9i+YArwZpe1TCzuw3z3zq856Elx
 SsS5U4p3mR8SkvyPZP7iWzdUUY9t21S+5GyOYOsfOo1WtQS8Ut/0P9Z+xiex4oXZV7ud5sfMPb4
 isP+7MY13xTjJ2ZDUyhSFAOWLBvEUP92K33opmyQdZuT8ybdTl+OJKQEylYY3QEMd0Ai4h07QkO
 duoEkD8TnNSPAkDslDA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300050

On Mon, Nov 30, 2026 at 12:51=E2=80=AFPM Konrad Dybcio
<konrad.dybcio@oss.qualcomm.com> wrote:
>
> On 11/30/26 11:36 AM, Loic Poulain wrote:
> > Improves the Qualcomm CCI I2C driver read/write in different ways:
> >
> > - Capabilities (queue sizes, max transfer lengths, supported I2C mode)
> >   are currently hardcoded per DT compatible string in a handful of
> >   cci_data instances. Replace the static per-compatible structs with a
> >   single version-sorted capability catalog resolved at runtime from
> >   CCI_HW_VERSION.
>
> Sashiko complains this patchset fails to apply (couldn't find base-commit
> and didn't apply on Andi's tree nor on next/master).

Ah, I moved a few patches out of this series in the local base commit,
but this should not cause any patch application issues.
The series should apply cleanly on Andy's i2c/i2c-next branch (52ef84e575b0=
).

Regards,
Loic
