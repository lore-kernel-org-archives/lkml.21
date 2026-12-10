Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796924704;
	b=u0IIB1tBLOckmwnlqZawB8lxMzdvf/OjdZeXLl9RZOUVHJzkt8TZVGda/MMNID9ivQ4R
	 hUZnWPFXTRtFJ+ypNPktiqkQzgJXwN3Lc8sKiKLxV85n3Jmikw+eywDTAfE1auttLpX78
	 btrWaSz9nzyt+3P0nzNoyvoLI6cB7AxnJnp27Mk8IpBf/vSgPRiGHqdGPNjRVaDAAFUCl
	 cJM61RYY4ym9ynCzBIRJo+dTgkjnNen00LrQ0lN2Ior9dRRKif4z66U0O10WdtN5mUSn1
	 dba1+/1Tbyb3s5oq8hPCsk3qogUHpPowrqdoizRghgJqcRjAgmCae+nzovFkjJ/ySCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924704;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KkOJXku2pOmmDCayc+seyuUfWTMrdEd8wYtq6T3KQNg=;
	b=oSECf5/11GZGuFGyVzqODMeYhz9ipZj9J4IIRZ1sE6fWIZQjLmTPKCLXOw0AIGbjRuT4
	 65ANuTAH0pv+OOGGrYCYnHSROIQ7vjIpGflQThaSDj9DXUtULcCYL+9lABl1ITY/DabEG
	 ePb9rhk2mV1cCvYKtsG0lQ7/Si9MRGuXrKSpQ7jv77eJZdfWVM9l/IdBWPfMHr1Xbmb5b
	 ybtNzaDdx5p1CtYwVLEUe7AvLceSxJREnF69kG/UcnASLmIuFyiKlQg5eV9A3XYQQ4JD5
	 ++GIJBmb65pq97eJBw78FasJJMFRq1aQ3krD6GKjOIcD66Pq5Qq+Dz4lHZIgdmSc9uQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F+DnjDGf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e9OYhBFA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F1B1606A68B
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:45:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F1B1606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F+DnjDGf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e9OYhBFA
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAH8n794013286
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:45:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KkOJXku2pOmmDCayc+seyuUfWTMrdEd8wYtq6T3KQNg=; b=F+DnjDGfvj/0fGrc
	fV9KVd7BEShT8zKUZp51UmL7d1L3vxbRusLsolLYFOmLRv57VJmnskL9pTBwpseY
	q+PNtpVmWQf1cIFyb+dCt+KprM3Zn8xvlUszU8TGpknBYVrXx6A5ZIKa+WnN0oZe
	hzwsqmCjSNsb92e+WRQq99AK5S0akMOxDv7r0FzGB1TQXDFFBibQYDrPGc4hkmb0
	/ZEYsV9tgUZGs7hF+B1Ynxv2iEYZsrxRy51v375QIXgAMM0qTmh9QegE2YKB7IoX
	NQA5Og/eZLCVavD2gTnBuncwTfN9+CV+DS12cV1p4n6O7BfoyKHtoSdzHukQoRaq
	aFCj6g==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfpjeb0da-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:45:02 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f1e7e3d078so10548275ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:45:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796924701; cv=none;
        d=google.com; s=arc-20260327;
        b=DqOVQJbVLfVbwAXkimZuDqiDZhwSy9Qe0M9h/67ikPvL5QCay/VrlwBvpYvvI/TW38
         eSsLaXTuQoZ8Jw2K1rNF2nKZOdxlFaWlRignImGtL3FBmc2+RUlEntohdcgmp0Y1uJAF
         DohkeglqFM88B5LPIiajftUyD4ekDIfXty4KCGlJOSrfBMFvGj3H5pgDV7jn8gKywmd2
         2DgA4sKD6gk7/za7YYIoOI6sIVmyAKCWPk1Yb5/wetx92vZxaB8Zgz8qk4myq+TWwJF9
         jtYbbOS0uAR8nTxHvzHxKZ+9o+zv2WkJXzsr2BqLoA5ZylaOwvEvdLA9IrSyzhqzORQj
         MDjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KkOJXku2pOmmDCayc+seyuUfWTMrdEd8wYtq6T3KQNg=;
        fh=4s8Wdfru1TnbaQWQarvO5eotc7AfTP61y4gqXerPuzo=;
        b=NUb1qbKQvdaeBVLnfM9fBpQCh2/ODuOZdE+khI6LZkTLBMI+FGnVjaRKnpe4LnBpGX
         qFwu9xdrtowOBd9P1QJdFyd2lvY6n/YvzMwfZQAMLQDyxaDaoJeP2xDFTm3PvbqCf77n
         dGuvWfEYqShs8Krd5vQcZGuSWyh5qXJy+QCaZ52mi89E3p2m9icu6nE6kR3sR4TjOrGk
         SihLrfF07PzKTv+ms2Q51DV0WgqWxtfJTrfAfg1fcPuRXfqqFw1sR1AxPeiwzv9ouFnl
         C5zi/DmXLGnhRy4IwxP/hKhPGxsRS3bbzAXH7jcQRiTynWBrynoxa72TmyWB2O/mYjO3
         8zZg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796924701; x=1797529501; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KkOJXku2pOmmDCayc+seyuUfWTMrdEd8wYtq6T3KQNg=;
        b=e9OYhBFALlBn0srZxjY0hL+gla8CUQpoWY441o7vqetZsg98For8Noo340IKV7wwdf
         wRaHRPPwyv11dIMsSL5A8RrcrCQicV2xUwaC/n9lSH7pl6LALV7WTYzWAXQ2KXBexBFm
         tzZdt71mO+43BnIQkYiS0wzc28On8ve9ZMRlIP3YL7i/9zp2hFoVYGQAzHk6//iVhNeG
         8xGTqg67gXagXRG7hBF5NruJssN5iwQiVojpGAu+ZxSvHrt0KA0r5ySNcotdrHtJwbqO
         zEVNSRS4BMdRr0Bf/cVAsGPqrEQDAJJ5A1Q4hN5WbDDcyw69IqgKFHLyfL1Xn1avcKzE
         6GyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796924701; x=1797529501;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KkOJXku2pOmmDCayc+seyuUfWTMrdEd8wYtq6T3KQNg=;
        b=bYETUbXb+uyx5ym4/9XMDnMIbxxlEuwMqDuJQn97TVnQmMj891bRSpui1hmvCxRED3
         j1JwxCbAqc55FkIwiI6S0wiUKNf5MNej2rnBLOV/sopyR5rdm7zFsaNF1u4wAgRKvfee
         /Kgji+QGstR2cC3KP+7va1VMiJGpZBEiBkpKYYKAtYg57DJ6jh/5kaL3+CYYXzhg1Cun
         Ae1EuX4vfHuo066SSK+dHE3D72EHOZoKArbL6nsRs4gvSkkZjHC9Sl96Dnn3YK1LKHKk
         wC+RW/DhWY0agq3a1XkALgRZ9pvX1BforGoPBxpTfIbQZkuEFn/xIPYEdXAmugD5tfXh
         K9xg==
X-Forwarded-Encrypted: i=1; AL+hErF1cBIk7KK1dahxW5yShw0hVwG/nMykyMznSPHF1Lj7gmQ7Xi9ffVxbBWktJryRba4DU/WSsx1EvFyE4Ko=@vger.kernel.org
X-Gm-Message-State: AB4q+uE51CwroXPUkvdyBggziZ1p6n1ucW4MOUB/F990iVDrgVHmeJFz
	194fpOaJ1r+TR0/cQ7qqIFZpcWok35l1taO12VmOScZgDE+4Wt5i/QbtsBW3IKzlVM7IEllotad
	hI+mnLutesCD1Z/mKeVPP/p0ALT+JBiBx1pK4gQwCE6O7cvOwlHYNn2mbzMhTrWIY+Mtq8NKBDO
	41Az2SvI6VS/Bwd2aPLikfcM08kUj9FgPEpSavPt4EKw==
X-Gm-Gg: AZFdTZcO2ciDO5lHmzLromniI4XOvRd6WG0Nz+Lx8ywDZ+4ZDIl5/Pt4bDMXL9AxUxt
	39nNeuyXgLuB4mU9yHz3DlbNuw4KLdNxAs2xOzfn88iK3HWIWC3kqTXpQqMhlG7GMHJ77f/hoMF
	DdO0uSkVSj9N5eJhUxly3Rz8X+fFUhYdG/CuFg5S+cJVxYXVvJOkNjCDBPtA==
X-Received: by 2002:a17:903:2983:b0:2ef:dc24:c726 with SMTP id d9443c01a7336-2f47bb0ff10mr1089485ad.51.1796924701212;
        Thu, 10 Dec 2026 09:45:01 -0800 (PST)
X-Received: by 2002:a17:903:2983:b0:2ef:dc24:c726 with SMTP id
 d9443c01a7336-2f47bb0ff10mr1089195ad.51.1796924700622; Thu, 10 Dec 2026
 09:45:00 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CA+m4KrBkbTK9CrQXQ5Oci0LoSJ+LisLhnRh8qj5dh=zDkOUSLw@mail.gmail.com>
In-Reply-To: <CA+m4KrBkbTK9CrQXQ5Oci0LoSJ+LisLhnRh8qj5dh=zDkOUSLw@mail.gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 18:44:49 +0100
X-Gm-Features: Aa3M54qJ88h7lekT-TbyJCA01EdOiMy7y5A2ukflwTjBqXMyIG8iO4qS2vPyFrM
Message-ID: <CAPx+jO-14ZagX-mjrR26nnxmVT33gk1z_Pq_e8n_QofNWrmPag@mail.gmail.com>
Subject: Re: [PATCH v3] cpuidle: psci: Skip Gaokun3 cluster power-down in s2idle
To: YoungJoon Lee <getfeus@gmail.com>
Cc: ulfh@kernel.org, rafael@kernel.org, daniel.lezcano@linaro.org,
        christian.loehle@arm.com, krzk@kernel.org, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=EdJd0/mC c=1 sm=1 tr=0 ts=6b1ae51e cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8
 a=WC0wwKVH1BbVo3JKucMA:9 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: uFyve5jE1pcOE68w8cLXxo7ZXD7j2WGh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MCBTYWx0ZWRfX8P44vJN4zpGB
 KTqz3Qu66dFewuk3DACoPrtEDp0LCUsbXfQCcPRZ67O05Z/3k/w2Z/ZAHASkj+sA7nO32l5diYz
 kl6a4rriW2T9THmkJsi56OGOntBwNw9zNyRhwKeSpp1gvmvsZzy0cq/m+oSB0aEoKt2ULKrs2JM
 Elriaurd3f+/UKkoXNqi5TwbhxHPiV0sGFKgAbhTJDQcQeaVNTG7lqxaWxJ+SmSVYfhZL7xJ9IE
 rTY1fk2jLkSNKHqPTmA3sRMIB2/f7V3XBA3PyTzZaoSZwdnWrQjWyLEzvrJrIFTIFhseEOthMat
 F0eUMIgrVkexpaO6Ais3CndpvyI3v2yqMDTlWflA7DRHAMwQv/nvYOUDwH2vMkA9IVI9i/94UbN
 6b9RxeW9LyDt4iI/debFrI94nS/K/sFUwzWkkQ6pWf0jS8SG7j7NV2I0Cvd+D1u7UXDYu2ZmxEg
 nx80S5f38yhKIphRIXw==
X-Proofpoint-GUID: uFyve5jE1pcOE68w8cLXxo7ZXD7j2WGh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MCBTYWx0ZWRfX6tR2+SXWz37f
 LyNhspTAiPg97srpmEYxLoTd2ZviTEe93gRfwA5kyagR7gL8wBKqWSXqW9Usy7uSB4uzuaamuGy
 5VNHpv9L9u000oIF/lMdhAr3Hv++dr8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 malwarescore=0 adultscore=0
 priorityscore=1501 suspectscore=0 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100070

On Sun, Nov 29, 2026 at 1:27=E2=80=AFPM YoungJoon Lee <getfeus@gmail.com> w=
rote:
>
> On a Huawei MateBook E Go (Gaokun3, GK-W7X, firmware 2.18), s2idle
> does not resume successfully when the SC8280XP cluster idle state
> with PSCI suspend parameter 0x4100c344 is used.

More exactly what does this mean? What is the reason it doesn't resume
successfully?

>
> Match the board compatible and the parsed PSCI idle state parameter.
> Let the default system governor select a state first, then reject
> power-down if it selects the affected state during s2idle. Keep the
> DT state and runtime governor so runtime idle and the RPMh
> next-wakeup lookup retain their configuration.
>
> On the same GK-W7X, a power-button test without an RTC alarm
> resumed in the same boot after about 122 seconds. The cluster idle
> counter advanced from 130 to 1014 across the observation window,
> while its s2idle count stayed at zero. This test kernel also
> contained the separate RPMh KTIME_MAX guard.
>
> Link: https://lore.kernel.org/r/CA+m4KrB1p2u_y92phm-xpn3up=3Dkebi1OmiVc3X=
4CCdFzHT9-5Q@mail.gmail.com
> Signed-off-by: Lee Youngjoon <getfeus@gmail.com>

Kind regards
Uffe

> ---
> Changes in v3:
> - Replace the DT node-name check with the parsed PSCI suspend parameter.
> - Check the selected state after the default governor runs.
>
> --- a/drivers/cpuidle/cpuidle-psci-domain.c
> +++ b/drivers/cpuidle/cpuidle-psci-domain.c
> @@ -18,6 +18,7 @@
>  #include <linux/psci.h>
>  #include <linux/slab.h>
>  #include <linux/string.h>
> +#include <linux/suspend.h>
>
>  #include "cpuidle-psci.h"
>  #include "dt_idle_genpd.h"
> @@ -44,6 +45,40 @@
>         return 0;
>  }
>
> +#define GAOKUN3_CLUSTER_SUSPEND_PARAM  0x4100c344
> +
> +static bool gaokun3_cluster_idle_state(const struct genpd_power_state *s=
tate)
> +{
> +       const u32 *param =3D state->data;
> +
> +       return param && *param =3D=3D GAOKUN3_CLUSTER_SUSPEND_PARAM;
> +}
> +
> +static bool gaokun3_has_cluster_idle_state(const struct generic_pm_domai=
n *pd)
> +{
> +       unsigned int i;
> +
> +       for (i =3D 0; i < pd->state_count; i++)
> +               if (gaokun3_cluster_idle_state(&pd->states[i]))
> +                       return true;
> +
> +       return false;
> +}
> +
> +static bool gaokun3_cluster_system_power_down_ok(struct dev_pm_domain *p=
d)
> +{
> +       struct generic_pm_domain *genpd =3D pd_to_genpd(pd);
> +
> +       if (!pm_domain_cpu_gov.system_power_down_ok(pd))
> +               return false;
> +
> +       /* The firmware fails to resume from this state during s2idle. */
> +       return pm_suspend_target_state !=3D PM_SUSPEND_TO_IDLE ||
> +              !gaokun3_cluster_idle_state(&genpd->states[genpd->state_id=
x]);
> +}
> +
> +static struct dev_power_governor gaokun3_cluster_gov;
> +
>  static int psci_pd_init(struct device_node *np, bool use_osi)
>  {
>         struct generic_pm_domain *pd;
> @@ -76,6 +111,13 @@
>
>         /* Use governor for CPU PM domains if it has some states to manag=
e. */
>         pd_gov =3D pd->states ? &pm_domain_cpu_gov : NULL;
> +       if (pd_gov && use_osi && of_machine_is_compatible("huawei,gaokun3=
") &&
> +           gaokun3_has_cluster_idle_state(pd)) {
> +               gaokun3_cluster_gov =3D pm_domain_cpu_gov;
> +               gaokun3_cluster_gov.system_power_down_ok =3D
> +                       gaokun3_cluster_system_power_down_ok;
> +               pd_gov =3D &gaokun3_cluster_gov;
> +       }
>
>         ret =3D pm_genpd_init(pd, pd_gov, use_osi);
>         if (ret)
