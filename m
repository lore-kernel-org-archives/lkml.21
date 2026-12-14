Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797265084;
	b=kM0NATiFGciLow7OcRv7PLnpsooUyVqcRYsSGsaz7vFi7Z7p3opJJQ9lm8LYkAxzOyu/
	 d3zpj431tTmIzDJFNXlPjdxC97glSMkhb1kpeIpJvIGvYhoXbB9gbzamtcZd3dRDDM2SC
	 RzlGMxps/VjbceTej078Avq2D0XJdwYz8IMtvxWQbQJC3RgcXeXVsCJ9ZXuUUOjDSpTyR
	 +i+2uqcKM759SMYHJXi6ZR31pga4e/8CUr4xIEMzYPzibZHRFVpWqmyrNCcXbSJopP/vg
	 sxU8otYbXqXUNjnrLfc2TQVbLno8QnGjToWqi6yuKHHzgRZwQRtkhEakl2LmuWoQ0lw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265084;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5VyDI1TtjPNCTJBejdT3lLv0Hvzn/Zw+a+EPHhzHPWY=;
	b=HF2aMaNK1JbaySCGqkyfrHrz9tycVqCCtOlomjR56hmJhK9ylZmbVPZgsG8Q1ecHq+Lj
	 OWeYdAFSbJmaLyg1rSf5rS2oieSkeD5sq3zR+27qsv1Y01/cdAJinw6pSi/20eqXpC6lM
	 4smAfzBDwLTzTYCg0w03X+KWAMHke/c4HQj+on5PcXeWyOAdusu0nbT8eA0PoRIGlmjaa
	 ch7dsUmNWGppF47pHk+WPmb3oTZRmVNdnrMtjVKHf5SSRDub6TWFXfnzG9vQ8l0Y/9v7R
	 wvqFXPbuMDq9nKVZu9sGVRo3p4sfkihrJUlZKcz0gedS/hUIb0expuXD7EDQ1aT6+2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nwGlb8SU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YPWBiURB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C25C3606A32D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:18:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C25C3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nwGlb8SU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YPWBiURB
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGBPg93451147
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:18:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5VyDI1TtjPNCTJBejdT3lLv0Hvzn/Zw+a+EPHhzHPWY=; b=nwGlb8SUCKX1IyXW
	ok9Fp+m2l+wT4bLGeyaWligyBC1ngPBdOSBN9G6dT5FDyWxIw8Y/DgBZSXHKoUcG
	gLxcEO0mQnuxWNNSrioH6p4z5m3HpWCfkZzRWHtGo1OIE/9RNiRTlWtRY35il6JE
	Bk4Q5Y6DLytUUB6utQDV3sD3i6VW5z0jvtLlJOHdjgz1olpU71Ott05bvMsJhP5d
	iT4czhee+45E6qdnQqSr4HPeoqgRmRWncDyT+mqd5zOiZucFQAjNOh3yLdGvnq6O
	S0HoMAiA09s+AT16bSOYUrtCozBwHajLYP4SsA7uZYx9Z3yyeGknIa/6eFsRFs95
	ojOz5w==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjgtfgw9h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:18:02 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f3fd180b58so48148685ad.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:18:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797265082; cv=none;
        d=google.com; s=arc-20260327;
        b=rwwFTUPo8CJrSojBLbSbF9Uihl7WAmqQt6NWfGphjcz063q46wyc7cOlcNzwWWU3sS
         a/Ry1fAoV34mn9O4CMqR2v+qrek/iIN1ZVHutX33A1sgb8umxdd8Ux3g7XEKXszai1Hd
         bFL6jSd7b40Kd87YP5xCvBfzvwqhMY4yZev7j1scpanmVvHoITVGz/GclWRrxuOmY6OA
         1nPomEOl2jQyKCzJ059H6YuvidCj5DYAse/18hbXyU3VXMAxmQ8mpMd0tdZl83Pr/2ZL
         QRR4M+FYqObMM4ZBopvq4CH4xaeCHjXdKY+/bd8SAN3KDSeK6uV2CDREppbDB9Tlvn4B
         K1uA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5VyDI1TtjPNCTJBejdT3lLv0Hvzn/Zw+a+EPHhzHPWY=;
        fh=kvYfqVDeuv8+hu/Sb5WrY63gSlgWpUgUSqDh1Lup6qE=;
        b=ffvx0x+P3RGG0iDtWZwkPt/Ja1U81As4EKuOJiF2dipl5k3hcKqTHJHbe13FF3jWIN
         auvJtNC47lzHFx5dRxZadbR1OQ2+STaKswtNv9HbSzSIB7GmcgLKvSAk5olIkVYBUoZH
         nM4ulTtNn5eDBZ8aVAjdTOmElV0nRMIEK2N5F3Rf3Uics/9yZq4vo1oFAzIc42j7apul
         iOGin/oL4JI60Euu+anbsXttgY2wqUWwM2JTJ992nGL3kcugbfRa4/vfW1MP00PdOuEB
         o7trg2thwNyELv/hKZ/li/xnxRk2kPRXqxXMjdZIrsoXKqtYIyoDqSKx7nilDgPpiwuD
         v/Qg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797265082; x=1797869882; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5VyDI1TtjPNCTJBejdT3lLv0Hvzn/Zw+a+EPHhzHPWY=;
        b=YPWBiURBpuD7lVdtqoAYpFew1fFFdqDvOmYPMeSO+LsybsYqONqgX2g4Pg+8Bp6QOj
         17Q/8A6aBRfMN6cKbizCbi/KDLcLMOAe2Co8UQNATSr1dvi6m1/IFobixemimAwAgtTK
         kIfw+IakNu3OfTYhPDuiJw/p6m+MFZiFk/gEx/GtiC1UslQrExISZrDWAKAroRjxaAp9
         5EIhXnfunAG2NjZGrm8pn2ibMaPuz4/N5sGkEi6pfqJKEgfzpfZzs2/j2jOW+T7oMw1n
         bfqb0kdNeVFvy4vKQqGbKQah2FBP3F6c5KO97wuSO+7uzHmPffocPq3Bwdy4YIE23Ww8
         0UCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265082; x=1797869882;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5VyDI1TtjPNCTJBejdT3lLv0Hvzn/Zw+a+EPHhzHPWY=;
        b=dc20nIK8Qsz3HRrz66DK4AzHRukw8HmvC4HgeFyaFBwkGQEA6FctAkfpfTF+/GqTux
         vxnbnEWDJunGsHKQTuqomNz5ctTGK4jdngiboSGJmKBRA0yIfx8nhZhQ9pGo5Ot44Ucn
         RJIQVqLLl7U7AO+3oRxG6jZBctll72yoM1h1gvioed/kPKMbhFYwb2/RLZk/R5LqGJLN
         ZqUOR+SUaG1a/OaDY0zNa73XtNl69C6OGcPVRekoJrSsOOxl/4NQ84Y674A7DRD4Rj3e
         +qZkBROsxZQxPfoXLFcJwRLZ8WhHpIKswH3KWv3NjcM1sAB7AdmLzqcNz2KoaGckFZPw
         ZJFg==
X-Forwarded-Encrypted: i=1; AL+hErG4qXSi8ZFCP/kbPGo42sDIrtdAX3R1EoV1P2/Tae0CmZRfHlWxd8+pD10qxSjiSOCnuw47FFbLR44KQlQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEylHee3IK2fJi09/FBXSq77Z3BiUOJnrUj2A1LDfXg9hzn4QqA
	ean8AEGdYIUCLJksGimBVcxnN/3VzM8l8fGBUb/9KBFMnG98Yjz33HunLtExKtgQUlkEz/ppvJl
	kZ5NrdpNdgtwwSw/En+tbhfD+AwzMBYzxoNrLiXctXbQwk8qixOFzEzL+ybCVrdsy62U6QYDlEV
	7OchWzxGd9Q7dzgEmczeL7OtXZHqoVFAWrXA6R2YXkjw==
X-Gm-Gg: AZFdTZfQ5O5bLemAW+tawfWZMmlnpuEtI60hAo5W+wKq1WQ+2SbwAn/omCKlie3bX1A
	MIbiKsPXaNxjfckJSOZ7YEyWbi/AvvCA0T+gDODIxuAEj1f8iyh+BBEzorrB1uoLg+s37Uk6ljg
	75ogbwpS9Bc1C8Pce+HLHg+p0N4f051WG4ICEzFGeThiFIEl70X1gxmpGrnVF2fZCtSXiv
X-Received: by 2002:a17:903:2a85:b0:2f0:3d60:9165 with SMTP id d9443c01a7336-2f4a9295dc2mr54966645ad.11.1797265081693;
        Mon, 14 Dec 2026 08:18:01 -0800 (PST)
X-Received: by 2002:a17:903:2a85:b0:2f0:3d60:9165 with SMTP id
 d9443c01a7336-2f4a9295dc2mr54966345ad.11.1797265081177; Mon, 14 Dec 2026
 08:18:01 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127064922.13791-1-adrian.hunter@intel.com>
In-Reply-To: <20261127064922.13791-1-adrian.hunter@intel.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 17:17:48 +0100
X-Gm-Features: Aa3M54qc8iQgNDJ4wI9hLgbgqpKFpf1ub-O9fTneRp6auorm6EKj46j0TiSpoq0
Message-ID: <CAPx+jO_3HcGBE3yo-b+v0VEuxhbsjLby+63kec0PP4_u8OG3uQ@mail.gmail.com>
Subject: Re: [PATCH] misc: rtsx: Avoid wakeup events from runtime resume
 during system sleep
To: Adrian Hunter <adrian.hunter@intel.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Arnd Bergmann <arnd@arndb.de>, "Rafael J. Wysocki" <rafael@kernel.org>,
        Ulf Hansson <ulfh@kernel.org>, Ricky Wu <ricky_wu@realtek.com>,
        Tabby Kitten <nyanpasu256@gmail.com>,
        WisdomWebMan <wisdomwebman@proton.me>, linux-pm@vger.kernel.org,
        linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: Yqlu6hoN3vW3VlZ_5kunWC5qIkKf-WMu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfXyS9ufs+GdMBR
 GzD1okrgYu9fOh7eDJExREqXS4BZr3VAtB+d/FTfYHO7yGS2aOzTd+4LfaP90lWNe0aa2IXwcXk
 V/Nm6apxQiGWly2M5xiWw7ZUkGtYN5DL3y9pjBScAA8WAZDRQDRANbZxVtm1Dm9GLdDhS5D8Ra9
 /tg1Izt+69Rc+JQz0EU+wtsn6zRBY7IduRqnj8Lg/K1GwSZHlb0R0wIbT69+tXHjqn3R9LFV/zg
 4G5URu2HQFUXhdI0ti2Ik8g0HYPqJenk0hQqeu1k+QMvwA8V4m+0BQ/FUsHSeRV0PFKkPwjJjyY
 0huSEyNen4wqyOcRWDp1uh5rAesTNCjfix/nyYD9KClQOjaLUyArdY77qmamR0qCbOUkDW5ZuSh
 epLPfO6roJBpAG4QdlK2d/F9kwn36ILIoCMC3W2QvAMKWGr+1C6Ui+7kF59zUOHCRRcV8kJVR9H
 gGEf5GVVcfBr8fW38pg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfX0WMcoUyQIOed
 Z9WaHQGjxy3MFi7lte5KBIfTBrtPe3bf6DHzUdQH/sB5SkfDqn2KNdFSckvUOvtJElqlpjPn7UA
 V0fZZRkVyUC8jbewueEv40uApULNx+c=
X-Authority-Analysis: v=2.4 cv=e+GT2qp/ c=1 sm=1 tr=0 ts=6b2016ba cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=QyXUC8HyAAAA:8
 a=TQq2v7nJ3NfRvdH9kG0A:9 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: Yqlu6hoN3vW3VlZ_5kunWC5qIkKf-WMu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140064

On Fri, Nov 27, 2026 at 7:49=E2=80=AFAM Adrian Hunter <adrian.hunter@intel.=
com> wrote:
>
> Userspace such as KDE Plasma writes /sys/power/wakeup_count before
> entering system sleep, so that the kernel aborts the transition if a
> wakeup event is reported.  On machines with a Realtek PCIe card reader,
> suspend then fails:
>
>   PM: Wakeup pending, aborting suspend
>   PM: active wakeup source: mmc0
>
> During a system sleep transition, the card reader gets runtime resumed,
> for example by mmc_claim_host() in mmc_queue_suspend(), or by
> pci_pm_suspend() and pci_pm_freeze().  rtsx_pci_runtime_resume() then
> calls the SD slot card_event() callback, which calls mmc_detect_change(),
> which reports a wakeup event that aborts the transition.  Plasma writes
> wakeup_count before hibernation too, so hibernation is affected as well.
>
> The rescan is not needed then, because the mmc host class .complete()
> callback always triggers a rescan at the end of the transition,
> including when it is aborted.
>
> Skip card_event() while dev->power.is_prepared is set.  The PM core sets
> it after the PCI device is prepared and clears it before the device is
> completed.  The PCI device is prepared before, and completed after, its
> mmc host descendant, so every skipped card_event() is followed by that
> rescan.
>
> Fixes: 5b4258f6721f ("misc: rtsx: rts5249 support runtime PM")
> Reported-by: Tabby Kitten <nyanpasu256@gmail.com>
> Closes: https://lore.kernel.org/linux-mmc/a242799a-d427-48e1-85ef-923f34d=
f843a@gmail.com/
> Reported-by: WisdomWebMan <wisdomwebman@proton.me>
> Closes: https://lore.kernel.org/linux-mmc/MiymQuzpi87stsM7XA5bfyMV6n_W41w=
Nq15OMA_RnicheHtlyXzpdRw6_hg8wwrkFdSclRgrh6ZqKLg1xpBSUA7cBxO6sX0eIPHg3Mx2tw=
0=3D@proton.me/
> Cc: stable@vger.kernel.org
> Signed-off-by: Adrian Hunter <adrian.hunter@intel.com>

Greg, I decided to pick this up my mmc tree, please let me know if you
have any concerns with this.

So, applied for next, thanks!

Adrian, perhaps we should add a common helper function that returns
the value of dev->power.is_prepared, as ideally drivers shouldn't
access these members directly. Anyway, others are already doing it
like this, so we can consider making that change on top.

Kind regards
Uffe



> ---
>
>
>         Note, this patch has not been tested at all, however WisdomWebMan
>         offered to do testing.
>
>
>  drivers/misc/cardreader/rtsx_pcr.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/misc/cardreader/rtsx_pcr.c b/drivers/misc/cardreader=
/rtsx_pcr.c
> index c6e602523538..4b9585c961df 100644
> --- a/drivers/misc/cardreader/rtsx_pcr.c
> +++ b/drivers/misc/cardreader/rtsx_pcr.c
> @@ -1800,7 +1800,13 @@ static int rtsx_pci_runtime_resume(struct device *=
device)
>
>         rtsx_pci_init_hw(pcr);
>
> -       if (pcr->slots[RTSX_SD_CARD].p_dev !=3D NULL) {
> +       /*
> +        * card_event() triggers a rescan to catch card changes made whil=
e
> +        * runtime suspended, but mmc_detect_change() reports a wakeup ev=
ent
> +        * that can abort a system sleep transition. Skip it then: the mm=
c host
> +        * class .complete() callback rescans anyway.
> +        */
> +       if (pcr->slots[RTSX_SD_CARD].p_dev !=3D NULL && !device->power.is=
_prepared) {
>                 pcr->slots[RTSX_SD_CARD].card_event(
>                                 pcr->slots[RTSX_SD_CARD].p_dev);
>         }
> --
> 2.53.0
>
