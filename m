Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796055364;
	b=g84naYjGf5RgO/VDfZqZeeGEwgxknxr/tMiZ2EB3WIIVqGJIsuECfA6t7k45h/CJZjbc
	 uHo0PX9ofBdtp/unrr1O+iZIQZRuJDbfXP1mPjJG2w0277QSAN7heyL+OS7ty9q3P3Rzq
	 5f7QSIoxuhQ0hhrNNRzblD5phg1FZhybA/1JCWsNR3DqeXwmP33MLhCf2kAxswfUtAHPk
	 1HSJmBZ1cZvMNvIJoCY3vp+gXsyQy7mok9EufagxuLlJ4dHZqLpmlx6GqEizqMjZA7xRE
	 xiACCQ1MxqZ52+X53H5QllpXfkNXtN/NUlnuRBCeFRgQMIECwlNg327t8cuZ1zC9c8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055364;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zGin7wCPnI3MJBL6HKErz46u+3SHhUwsnLneuy264PM=;
	b=A2/9e88xoqhwfMGq3F1qGRsdf8QVYMKD+Ow1n6MkjxzHrnqzx3d7M+Wbu9pYoVl/BTHY
	 gEMF/mhuYuV+SdFN3hP+0XJELr5epnNxUp0Bj8YzkB4jZakXyrkw05RD6mzSaRKfm34oC
	 kwq7aSCuzKuBj0bl/IRldpcR+3vKXYpex8BMC2RNPd41zTKIR8lGF9vqVNcy56/hcaxRV
	 hb5Ps6FtZlkkqO98mtu1VWGaDGhd2cFZkgEuhOFBycEkhe3gV/wjKr84R5Gyi9grr9P6o
	 nh8w6G1k9/JVIB85GVscSRcprgO7mc0bSUjIPDh57QbqsJ/ZmgonwBDYUU9VjFQ+NZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=STVOtOSk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T8df7OlG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CCC9606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:16:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CCC9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=STVOtOSk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T8df7OlG
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjsWH4051699
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:16:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zGin7wCPnI3MJBL6HKErz46u+3SHhUwsnLneuy264PM=; b=STVOtOSkGag8j8VY
	q1kebNGsuMzlN/1j7uL16fHmr/gwMVa5SufmYmRRwxyKB1/SZPqealHIVnAkDwmH
	MD+uKe28pqZ0AlrjxvjLu1dFNJeF7vFLsuL65G8VdB7q6kcKgqelP0HDiUjehZ+b
	0hMQWzEC8dnnYyWJgPLHDKWC8qDy0JnTHGC1mQV0vFRSnSyh57khmOp3YwQffSXd
	LZ7bJBSehwJ63Ljo+YCX23ASpnqHjNgl03rz4JfQ6+KgCTA1zXJKz/wqfeA4lntr
	Jc2OhKEmeEUw5x6X7wXT/P3hoZJ+HdlXdbOMaUF/Flkk++HEmA64GSXC15wp48gV
	ItEBog==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j97xyh7r9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:16:02 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f04053e460so91259895ad.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:16:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796055361; cv=none;
        d=google.com; s=arc-20260327;
        b=G4UAY7ZiBCuU4A0Ybr3Y5dIQQIjUrogIcH+olsbRlUY0gTbQbcLOcl0lt58j3/eGw0
         xri6LlXTl2VfHpWhLQatVfMjFnO2UtBjEilhBpPPQwiILiC+ApzCEegvTotyP+RvaXjR
         MMAzGWCHb1fHIZn/cAWSUS9BlTSv3S98T4yAPLtT0x/cWR2n/ThratcRFOG7wdTNMDuT
         kxI0dxoTYkPlk1yIEZZ/v8YvTXQcf24hMu8yVNoS+Oh1UxakVPJWA+khV4+I0hYkrk3d
         K2Y2ZGZ73Y/KQc8qYUFRkTRvvRS1slkiSl8eB5O5JBRmWu2DL9vUbHjk7o2V+rrGfeQs
         Ba7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zGin7wCPnI3MJBL6HKErz46u+3SHhUwsnLneuy264PM=;
        fh=3EYal0ktytKyiaXgmk3XTCrmITnm6WqpzZ08Rb2POis=;
        b=Wt5nCiu4/oNWMj4+SS9zHAlnRe6+OQdSUYisZ4qWKP6FUgTfRaTkmTip6SY408+UPd
         kF+3vXP+B42ttwqxgbZeeOGSxgvaYczftKhAiD9iMoRyYTgsfjXQ3ZAnNUSQRbqYlyXu
         o3kBRQXP6xnoBqc8HYAK+ghm+B0ZeJih1uFth2HnTcYacGqSvgt7gioZaaPnxWWCYmiQ
         Mr4NZK1YNU2liPk4MdNmUYB4hTllKO3FwcXtYhelfsh+cKNuJ7Jryc0CsRAQoDQUoARC
         cgFBKjMdHVvTRADxMPXYl0gx5bX0/cQ0+S3fdAUbPdN/v6U55yJNnd9i/EL0lLNKroo2
         F1LA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796055361; x=1796660161; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zGin7wCPnI3MJBL6HKErz46u+3SHhUwsnLneuy264PM=;
        b=T8df7OlGDQUUqcVYkJj19A/lvU5YuTg/XaPQrqCMlQICPSB3G/mV7FWRPKpskKLjQG
         znE1kB5tzrY3B32H/v/G6/mpVVjNGBwEcgtTidnOI0bmNyQ5vo9gW9B/WVG95wxsou7E
         KG36rKM8Tw7o2t17gG3txV7NfNOaPy+ETZEd5cIrR0uMFGGnqjkY1jaHoTR1up7XyOj0
         u/cCiRBQvW8X73/5bWnEorhLvArQ1i7jDd5PVmrR+LiJMXPodlAsjNsCAoUIouskfU25
         +NAhbILa03NAn5m7p3gErf/uqHcize24WyQwtv43QCUZhjjkMjJncmtD4W91NYbefOD7
         0tLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055361; x=1796660161;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zGin7wCPnI3MJBL6HKErz46u+3SHhUwsnLneuy264PM=;
        b=bEcoRAPtY1wqkOX0aNTVEHPT69kDY7YiqoLyGqFtQsLl+AuJ7tGKnEKIQJQ2D9UP1G
         Xu2mnQkS+Si4UUiwuymgBEGwk1rZclhfLUD8om2xqf6gPa6N0yH4FBuekbNa2k08xfwY
         ePIrS1I2OoJrmKdlkqlMpOXbPFGQ/5b+VneRGo6i6Sd5lHd/uWK0BC5LdM5C7j63dQNQ
         hIpjU+hjusNfH+rSvCAzY3sccKaiYsddjGNP0JCG6e3DRkFJmvTiZEWre8ZqznlhD77J
         l/zyfIF6idKwOR+2y5vGSXQ5ZNUlkcu08FyNRcs3cFmGipLJLbLT8s7S0W7a4jUNp4qm
         Ikdw==
X-Forwarded-Encrypted: i=1; AL+hErGj2qW5xzBlF7kgO4zhs+EHujUXAkuNoJ+XAaApZ1bNzgI/IIjDXukFrhz09Lbte2hcFmQwmqrhvGGEKWc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8TvKPg+RlMXVTZ6Viu9gh4Y8bMRF8FRqGdrkCE/DA/YwV4PDkP
	+4Sh4HpgIenx1SNDSwB8UPAhVmRLTcI6EDpJ3Jtgj99B3f42hMNihFZ9nqPBAq914tQD8tAiRd7
	b+FqlBmrGBOnc2N0KVANajiuJ9/6PN0bx7XatlgtuArukDR//XdmFj1WrsWGpWKTWy0dUrvlHoY
	Q5aCtNutJNVdZoumP+W5zHdwUC/BvtZh/M6T9KtVLIKQ==
X-Gm-Gg: AZFdTZeHUxZXody09+CpQMlSsyK8lGi1x5UwBR5SYIF4+QUwRcIZcdW8FukGVOah2cZ
	SrmI9PSvPxgnOdcMymlRHiuS9nlyYjUPC1VrLDdkAyawoGTfQSYGHyNQKMNhYfbpQNUTIwStTYW
	jDMJU0ch4S2DRgoAdukMyrv4f233gIsNg087JeDielA0lJ6pwiq/UFjcq7Ew==
X-Received: by 2002:a17:902:cec4:b0:2df:8382:918b with SMTP id d9443c01a7336-2f03edd6e5amr359437015ad.0.1796055360851;
        Mon, 30 Nov 2026 08:16:00 -0800 (PST)
X-Received: by 2002:a17:902:cec4:b0:2df:8382:918b with SMTP id
 d9443c01a7336-2f03edd6e5amr359436335ad.0.1796055360047; Mon, 30 Nov 2026
 08:16:00 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120155211.2535908-1-sean@starlabs.systems>
In-Reply-To: <20261120155211.2535908-1-sean@starlabs.systems>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 17:15:47 +0100
X-Gm-Features: Aa3M54qYh9tnBEhFclrO_Sl6fuKF1weyhLeTQSBUSoVfUiud4Gknqzkj-_A79GY
Message-ID: <CAPx+jO-Ocpq7K-W45adznCXJG-8K1Vh6xJxfjGcyV7uWpg86Bg@mail.gmail.com>
Subject: Re: [PATCH] mmc: rtsx_usb_sdmmc: allow legacy SD init after CMD8 timeout
To: Sean Rhodes <sean@starlabs.systems>
Cc: Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org,
        Philipp Jonas <pjjonas@web.de>,
        Thorsten Leemhuis <regressions@leemhuis.info>,
        regressions@lists.linux.dev,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfXyfAiUorJU5oA
 FSIAProN4lfKeWexBz6mW3yGkCAEAzmSDWqfk6pkVg9bDF4SfhtbKlY6dC5bWfMB9joKhCkPrE9
 UuwRUWEE9GRX+UQkLRbP+BcbcrCJ7EpqHMz+3Mphq9xWBxrJDf8WPCaNXsjByo9kXFFwDdINzNg
 kujF+YaRwRCKsl5QjHk1uaJoKH3H5aZU4ECZ5/g/0RjjvxoLhwLGJPBHK7tJ0O3Qmqx11MQOlT2
 gNJv/B5hQwmi7auOX8Ub54lRBh33wSx8XAmPQuyZ40AA+lnrp1LRJiGJyuWh6ofT8ylXdA6umK4
 hL2ZR/TShQw+JtzZW8F+N5QlmSYOBnvbTzqIddNjqNHUCWitWAd+0KjO9h1WBFO59tF57rZMGrc
 DApU3q/LGoKNyLHQjUTgqIcyaQqlkRhjDPN+qofCEbqexeIEWIQ/zen5e6vYhYEglgnotgyzyU5
 GfCu49Oa6dSIPEJxUmg==
X-Proofpoint-ORIG-GUID: RaLtDx6x8Regs0qESmaa_esWmvK9PFHc
X-Authority-Analysis: v=2.4 cv=PscG/AM3 c=1 sm=1 tr=0 ts=6b0da142 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8 a=-DhXo_vjHdASzozNos0A:9
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX4c+QvIOt2yNk
 /dSGOBOLXJGbL3YT6ZShHTRhEkdSJ3RcqH4PAqJF1i2qwF3fH4UJx30UWy94seubbQKC8+FCMhM
 dYl/C8tRvFLRZReWluy7Ja5QZq5kdOM=
X-Proofpoint-GUID: RaLtDx6x8Regs0qESmaa_esWmvK9PFHc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 impostorscore=0 adultscore=0
 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300064

On Fri, Nov 20, 2026 at 4:52=E2=80=AFPM Sean Rhodes <sean@starlabs.systems>=
 wrote:
>
> According to the rts5139 staging driver, SD 1.x cards do not respond
> to SD_SEND_IF_COND. On an RTS5129, a preinserted 2 GB SD card times
> out on that command and the driver then rejects CMD55 and subsequent
> initialization requests with -ENOMEDIUM. This prevents MMC core from
> trying the legacy SD path.
>
> Do not suppress card detection on a timeout from a no-data CMD8.
> MMC SEND_EXT_CSD uses the same opcode with a data transfer, so retain
> the existing timeout handling for that command. Keep refreshing the
> physical card state and retain suppression on other discovery timeouts
> to stop repeated probes of an empty tray.
>
> Fixes: 7185b6d33b17 ("mmc: rtsx_usb_sdmmc: suppress false CD after init t=
imeout")
> Reported-by: Philipp Jonas <pjjonas@web.de>
> Closes: https://lore.kernel.org/r/523eb7d1cc0811df4a5e4c534538f3dd@web.de
> Tested-by: Philipp Jonas <pjjonas@web.de>
> Signed-off-by: Sean Rhodes <sean@starlabs.systems>

Applied fixes and by adding a stable tag, thanks!

Kind regards
Uffe


> ---
>  drivers/mmc/host/rtsx_usb_sdmmc.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/mmc/host/rtsx_usb_sdmmc.c b/drivers/mmc/host/rtsx_us=
b_sdmmc.c
> index bf37fab233cf..55fb83f29328 100644
> --- a/drivers/mmc/host/rtsx_usb_sdmmc.c
> +++ b/drivers/mmc/host/rtsx_usb_sdmmc.c
> @@ -879,10 +879,12 @@ static void sdmmc_request(struct mmc_host *mmc, str=
uct mmc_request *mrq)
>  finish_detect_card:
>         if (cmd->error) {
>                 /*
> -                * detect card when fail to update card existence state a=
nd
> -                * speed up card removal when retry
> +                * SD 1.x cards can time out on SEND_IF_COND. Leave card
> +                * detection enabled for the legacy initialization sequen=
ce.
> +                * MMC SEND_EXT_CSD shares the opcode but carries data.
>                  */
> -               if (!mmc->card && cmd->error =3D=3D -ETIMEDOUT)
> +               if (!mmc->card && cmd->error =3D=3D -ETIMEDOUT &&
> +                   (cmd->opcode !=3D SD_SEND_IF_COND || data))
>                         WRITE_ONCE(host->suppress_cd, true);
>                 sdmmc_get_cd(mmc);
>                 dev_dbg(sdmmc_dev(host), "cmd->error =3D %d\n", cmd->erro=
r);
> --
> 2.53.0
>
