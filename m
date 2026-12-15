Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797347851;
	b=ylIR6Su7ChI7l//ZWAr7yjAgHw7VaCqdk2YFx0Wyj0pG9CZvH+wKLkDCXti6FdvD3sAo
	 g6rNKyxqEgie3QxCQgRn849y1oEPBU/KCkErUbvMMcf2zKmMmvAy/if0QVlrsbhAYx/TC
	 /aojojg4ww8YYgbcMTjzsStwebQD/56apCCXbHj08Kf4EffdRgdSMgWYGffDo/tP8Han1
	 sV+J+DusRz9gL7AveSW7m1zD8DsjCca3FdUdrGxgdEWC2SyNl99LCF4y12T+W6rJs6ZfV
	 xRo39X3hRBm3oneqhfAJSSpEnkXAeBoqZkNE8LF6NSdHPdDslzwseLQvY/5L08rdIDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347851;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/7O48m2SPcF0osJOHNQvDNSt8RQ0Pta9qjTGpmTW/EM=;
	b=BnEL0TXuGuBgAAKbdjfc7MWeef6bNWum1HhTtVhqz+xJz/2xWaqjFfqExYEgCFoc7q77
	 fuoUi/3Fs/FGbdz440FKDJv43C5o/uhWih8C0sGA8JSHaHawEqzP3VbxUfbb8UKiHSnP1
	 RC92gmUj8ETbgb+y+q/Wi1OAXgbdaROvgZYXolFB2CasMJoA5tk1X+1ASLmztdrmXGMov
	 646HhcDzZwcRVCuhnCDNPKyqf21THLx8m0Giy5p300NHxdQ/y88nnnr7nfQqLqIVznG01
	 Nz/lY+4XtXiJpq0MyOiopLu+F+DHddVUvGzLMlPn2gZNpgAO8ZV32vbzFB1WiNLZLDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AaOEDX59;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jjreIEmw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BEFE606A329
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:17:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BEFE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AaOEDX59;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jjreIEmw
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD27xw2573193
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:17:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/7O48m2SPcF0osJOHNQvDNSt8RQ0Pta9qjTGpmTW/EM=; b=AaOEDX594E7SNDs+
	/x3d3HRhjMVPszYOnykwiWzhNfVsoBNY5cPaBNFOY5LZ0mmPAeUoerlyEATvCg+Y
	PTNr4hpouW/3CkFu3Ti/+yCHqehMpKPq2AfZSLVKFF3CWi3Z7zpYsqZVSWKY3RMd
	2SyrqhFpK67mIuYDNabzgnWkFC8imZgevIO/v3aMky1Zn/RKiIOClQJ18Cb5gQg+
	+Tt7Fz4JKYJXBq9mLaTf1qh9o38C/kjpks6kGvyXrnNHWDufZxMYSzenrZBftBEa
	EaAQIOlnzIDYDTsfDkGOMoL2BBuLbBuXpOJfR4N7o8vlUwmkUK8j1yappFrnLqOF
	839PGQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy42kkd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:17:29 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0578f1d51so12861555ad.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:17:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797347849; cv=none;
        d=google.com; s=arc-20260327;
        b=RhFcyLHofkkTPgKvRPDLuqeKiBh95v1yOtP3Hx9hSIWAIDQlRLgZt6zHmTfndfzmG3
         A1M+ZQ1RhprawaBLjuyQ26L+WEHC+i2k5xtsA3iMghwSbq6nkpd8oKmd4bQ+l6tWNnuj
         2lFacB205gG1SWdWfQQexk0sKb0p/v0EdWQLR4XMHEmIsUArwUXZpB4Ncs28GXzmCqGf
         kflTM7i4eNo5D+7B7bcHbIuDbqWTSZb3QYeypW011onpLuIlsHgcAjx1GZHBXP26qcUa
         LWe/CxlaCM2C3zk4U7kKm81l5NCmsCRLmwVG6XYRwUv0eZMPgIQ/qQCbJlfFgIpqiyxl
         yhyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/7O48m2SPcF0osJOHNQvDNSt8RQ0Pta9qjTGpmTW/EM=;
        fh=m7BqdE8094EI4Zm5dwcFARQxIjSs+aIXf9NMxn3GzrI=;
        b=RYYN1gt+fOIye5KTEeUgtFPkE5yHx9BxJBgmLakaUqCndry1LJyRtRArif7QBgkhhV
         fsiXJiJkdqmWKPEHrk6hZJb8+lcytHhmkp94IhYudGHQFwDmB0+PRon4EFosXVoz1jkc
         hqNl1MArDdnpGLFM2OkOE2lnCU4O5kl+lnGQ99hBye7kb4TfZKERbqNeTn5bx7/JSc9f
         mItYJOknOkO/EbgVgmtuv0LjcR9ai+snFTMPlS3DXJ9Z+Dcycu7Y9HLYquhdDD9Vh2Uq
         DNC1JzecOz9k7+RwpnE4Kysx+tUwmy9pbg7aKVoNcwnEnPqqm+D+stGvkNLqj1oQ8Rj0
         tS7A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347849; x=1797952649; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/7O48m2SPcF0osJOHNQvDNSt8RQ0Pta9qjTGpmTW/EM=;
        b=jjreIEmwFjewfcCvMP0OnoP0pOtjiXGvJJ1I+m7w9eqZ0Pm6rgU2mNTgZpGtWsSDsj
         bzP7cUnOeuxtw6E5cGwYy937shSm7XnNj9tiXzTzEd89slS0hIpCj8WpDeBzlaaOlxXI
         C3KKeZA/fFfSLg+FBEu0PlXy1NuZ4WAIFXQKA0CCH2eH3nhLGCqHC5TJ8OOTcoDLi4SM
         4awB2C73sa00VDjNUzBLcpW9kjINAAmaq7GRsUqMF4PP9DE2AepY13Pe8f1+g3J7801T
         EAISW403m/6IEPMgjse2v0ya+hsiHz/PJjqycXfArPdmZLiaMbdocvEv/o0p/xsvH3yo
         lAcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347849; x=1797952649;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/7O48m2SPcF0osJOHNQvDNSt8RQ0Pta9qjTGpmTW/EM=;
        b=oZR/qrTH4RqGDl5G/C89otM6Oyy4kcqS+dr4wKyjIgCpY7SkQXx4J1ySVgju4YVMMA
         6OKcOWCnjzzz+HyrPMh5LhndLYn6Cy/bT03sP4JDBMblvTAFxvXLQPNvUuLO5WIVrWl0
         YvpOQOJ3sPKbO9gV4kKaaR3o27gFtu++YF+jCSWdJReNFi4doS5arSfBKXXcpBXFrb6T
         uw2iW3R4Zz4CdVRG4l17vy2O+l2yKT197c0pS5q+Quj0w5xrPvq4Chr6DT2DTHKA0Zpw
         /21phZDmzchNqnATdqFRqJ6UzDkkPnNgBkAXTgL54LvdhMFkcHLKlzZunHIdTwWa9ut7
         GzDw==
X-Forwarded-Encrypted: i=1; AL+hErEAc4vU1DAoI341ETZTalMKakR8K0oyOCABB3nxN8TPiugc5fnWxncZ5xiLTYV1HAJYr+I0nlV7dF86RJc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxYpYrkaZiRiIFEyGuJeKcHHl6Qkj+E6cwEgOj9I90Tl0MvKb0
	KmkeTVgkRvozZcsCpy7KwknKG/Psh2vXwcrcHlFXUFPV/LQe4uhL+IMDAH1DB9T1WWQlypvEGFp
	qEsh84HmCrPzpvGwNeGh7ZuiJ8GH3CFAWFsBNbBf2Wc278zmdtK91odWFqFvtpTpJEfoims0Bkd
	bOoqmKLtkhBv4wJ1x4WPQH9K584qYJb3wmdP+wUNel287NNfrshA==
X-Gm-Gg: AZFdTZeSVC7nxZUWJkUjObIEMYALInB8xci61Gbrb5dmDxmCXPPB/vZOt4WDV84emHj
	jXWbZhAZsE42n9KJdmGy2IIxIA+XeqixGMVZVelBLpxw37rHAxYJCHA5BaNW011JiROuP3Te1HZ
	j2mFBNoTADweG4O7PpW//lX518Ju8fs/Xw8xEjBNk2W/PUrOMuAzIrsiC5WSV7VfH8piQN
X-Received: by 2002:a17:903:2b07:b0:2ef:f312:b848 with SMTP id d9443c01a7336-2f4a93e2c93mr86506275ad.48.1797347848914;
        Tue, 15 Dec 2026 07:17:28 -0800 (PST)
X-Received: by 2002:a17:903:2b07:b0:2ef:f312:b848 with SMTP id
 d9443c01a7336-2f4a93e2c93mr86505835ad.48.1797347848394; Tue, 15 Dec 2026
 07:17:28 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <55847919-D1CB-4154-B484-85DF557A8553@stu.pku.edu.cn>
In-Reply-To: <55847919-D1CB-4154-B484-85DF557A8553@stu.pku.edu.cn>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:17:16 +0100
X-Gm-Features: Aa3M54rDDwbVv-RxUVj7REWWn71suL5tfP5v2XN7V9e5wxrxb9A1544TXk_OSWo
Message-ID: <CAPx+jO-qexXSNuScMhUxrzfvQu9EdpxPYX=sm+w82L77EtMifA@mail.gmail.com>
Subject: Re: [PATCH] mmc: alcor: init cmd_mutex and timeout_work before
 requesting the IRQ
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Ulf Hansson <ulfh@kernel.org>, Pan Chuang <panchuang@vivo.com>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Oleksij Rempel <o.rempel@pengutronix.de>, linux-mmc@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b215a09 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=9eJeqlpGXSEyV1m0EF8A:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: 7B4QPEw3Wta2ChgzeW5S-iPuJz4pqAEF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX1hUBAdZM414J
 8G2botklP4QhDnffvhIZYt4wRvvGk0i7Fe0WVmQDLy4qaKkghMPwf5G4lTMS+F/wDcCEYldamQS
 WpiUjCsCxbgcQzAeSIBuRT1eiP82HfouUdWVhY7PPNPHREGQ9VMjNWbuO1FSURjiHZuE8mLfOR+
 ZNorNmB7yOKcN0yaP9gJD7/BjggDj5n0u9OzGZj20TEaUoNbFlxz89kpbr/+DKhKMUTQWFpjexy
 Sx5mbzZQNXw4HsRiGKEJh61AT5LBENBCYsLZL6ZZQwDuzgRTGuHYuUm7Lse/EnPBBlcRqf0xSki
 4fg6Dy5EexviF03M3nT4EAkfb41ouOS5Ven9dZTM1+ktLCZ82aa4VKFReKorkiTE4vx41Rjvc1n
 +mSYM6aXa+RhEIu16H7yH2hA7Wz8LxiBCFerCbZLxqoKMceHZUNExFzo5guFleTqItBYxqvXP6b
 uYstShawDS8kIqr7UVw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfXyCMSeGSKWbYk
 pzFvg43yNxDd+xXWuCl64Dys5rcjBoSTfdlhZV4ol3Vzpr2luevHjgBRRvsB3LXY9Cu2PAeOcRb
 e2jmxv90Y4p8T2WHvjsE54Ma0OsP+OA=
X-Proofpoint-GUID: 7B4QPEw3Wta2ChgzeW5S-iPuJz4pqAEF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150060

On Mon, Dec 7, 2026 at 7:59=E2=80=AFPM Yuanfu Xie <yuanfuxie@stu.pku.edu.cn=
> wrote:
>
> alcor_pci_sdmmc_drv_probe() requests the threaded IRQ before it
> initialises the mutex the irq thread takes and the work initialised next
> to it: devm_request_threaded_irq() comes first (alcor.c:1102),
> mutex_init(&host->cmd_mutex) and INIT_DELAYED_WORK(&host->timeout_work,
> alcor_timeout_timer) only afterwards (alcor.c:1108-1109). host is the
> private area of the mmc_host allocated by devm_mmc_alloc_host()
> (alcor.c:1087), which is zero-filled, so cmd_mutex has never been
> initialised in between.
>
> The IRQ is shared (IRQF_SHARED) and the action is linked before
> devm_request_threaded_irq() returns. If an interrupt is delivered in this
> window and alcor_irq() returns IRQ_WAKE_THREAD, alcor_irq_thread() runs,
> and its first statement is mutex_lock(&host->cmd_mutex) (alcor.c:576) on
> that zeroed mutex. With CONFIG_DEBUG_MUTEXES=3Dy this is reported during
> probe():
>
>   DEBUG_LOCKS_WARN_ON(lock->magic !=3D lock)
>   WARNING: kernel/locking/mutex.c:625 at __mutex_lock+0xa42/0x1500, CPU#1=
: irq/26-alcor_sd/80
>   CPU: 1 UID: 0 PID: 80 Comm: irq/26-alcor_sd Tainted: G           O     =
   7.3.0 #1 PREEMPT(lazy)
>   RIP: 0010:__mutex_lock+0xa49/0x1500
>   Call Trace:
>    <TASK>
>    alcor_irq_thread+0x28/0x640 [alcor]
>    irq_thread_fn+0x45/0xb0
>    irq_thread+0x275/0x470
>    kthread+0x1dc/0x220
>    ret_from_fork+0x3ca/0x530
>    ret_from_fork_asm+0x1a/0x30
>    </TASK>
>
> after which lock debugging is disabled for the rest of the boot
> (debug_locks_off()). With CONFIG_DEBUG_MUTEXES=3Dn and
> CONFIG_DEBUG_LOCK_ALLOC=3Dn the fast path in __mutex_trylock_fast() only
> tests lock->owner; an all-zero mutex reads as unlocked and the lock/unloc=
k
> pair completes without a diagnostic.
>
> Initialise both before the interrupt is requested. timeout_work is not
> reached from alcor_irq_thread(); it is initialised next to cmd_mutex and
> moves with it. If devm_request_threaded_irq() fails there is nothing to
> undo, as before.
>
> Fixes: c5413ad815a6 ("mmc: add new Alcor Micro Cardreader SD/MMC driver")
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

Applied for next, thanks!

Kind regards
Uffe


> ---
>
> Tested on v7.3 (x86_64, CONFIG_DEBUG_MUTEXES=3Dy, CONFIG_PROVE_LOCKING=3D=
y)
> with alcor built as a module and no AU6601 hardware: a stub registers the
> alcor_sdmmc platform device with a fake register block and raises the
> interrupt while probe() is between devm_request_threaded_irq() and
> mutex_init() (window widened to 1 s with a kretprobe). Before: the
> WARNING above in 9/9 boots. After: the WARNING in 0/6 boots. An
> interrupt with a zero INT_STATUS (alcor_irq() returns IRQ_NONE) gives no
> warning either way. No new build warnings. Not compiled on master.
> A reproducer is available privately on request. The unmodified driver sti=
ll
> reproduces on v7.4-rc6 (master 292ac9b693fa): 3/3 boots show the same
> DEBUG_LOCKS_WARN_ON with the stack at alcor_irq_thread+0x28/0x640 [alcor]=
.
> ---
>  drivers/mmc/host/alcor.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/mmc/host/alcor.c b/drivers/mmc/host/alcor.c
> index 45528909a758..892a62a19593 100644
> --- a/drivers/mmc/host/alcor.c
> +++ b/drivers/mmc/host/alcor.c
> @@ -1099,15 +1099,15 @@ static int alcor_pci_sdmmc_drv_probe(struct platf=
orm_device *pdev)
>         alcor_write32(priv, 0, AU6601_REG_INT_ENABLE);
>         alcor_write32(priv, 0, AU6601_MS_INT_ENABLE);
>
> +       mutex_init(&host->cmd_mutex);
> +       INIT_DELAYED_WORK(&host->timeout_work, alcor_timeout_timer);
> +
>         ret =3D devm_request_threaded_irq(&pdev->dev, priv->irq,
>                         alcor_irq, alcor_irq_thread, IRQF_SHARED,
>                         DRV_NAME_ALCOR_PCI_SDMMC, host);
>         if (ret)
>                 return ret;
>
> -       mutex_init(&host->cmd_mutex);
> -       INIT_DELAYED_WORK(&host->timeout_work, alcor_timeout_timer);
> -
>         alcor_init_mmc(host);
>         alcor_hw_init(host);
>
> --
> 2.43.0
>
