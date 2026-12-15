Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797347849;
	b=QESqbUOhefoJXPQ36tdoheJKn/TiL3eoULjvVEyGQtS219GfhlUjHZeHzuTFtU4f0C8f
	 ffqS/7eZqyCrLg0YY7GhY/1pWIot9XcZn0eSeNWHIK/HxQe0tiT7tIsMa98dFgTZ1ofrJ
	 L660jesmGZnlti/fMrYVOF/1CSlPNBl1B6PDuuO089Un96oLV6agXJEBQ3mMHpNZxDBhs
	 yI55xliXKsBhcDW7U65PLMOdjNMCE08LRrLPeoe7zORC3oLKz8UdUdprm0/Nuq1S4hwVd
	 zTnTD/JmuKGpa5PobgGm0hMqG1NxvNE2rzm3tV42wixaL7tHU4x9bTJG47K0doet6DQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347849;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ac3c6t9M8JWd2htxcp4LzqOFcQ/GF6nHkynpMmOJWGk=;
	b=1gnPDmEGi1aQxTlBiaKJ+0nw8JstPIVgmYU6LjUxDXJdzmNPDsXTvwWnIfAxJzRqDZuD
	 ALNNRmWr2WLn5zjixEtloDZCXFXPo9Y8VSy5ofPuixaOY277PVhVZHi5dgSkOJmQwINQT
	 BLPloE/7nXtlYxZXwyLtv4ABbhxm55TW24tB0k0SaWvqYEYL/WC4np+6QmHZcRhUXiG/K
	 Nr+xQWhyr3yKo8KIqY02BzYUydsJTx/z45b748B49UXKZD+7LHLCXqd8VbWN26KYxgEiX
	 HkTP7IB7L2ijcHsBlPP7kaEQ70Qt6UtJsP9/fHRygxOL27zg5gE+lz1vtgvsLfEyfUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S8RvZMCr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aw0BBZb0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DD81606A332
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:17:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DD81606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S8RvZMCr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aw0BBZb0
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFF6DS6175624
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:17:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ac3c6t9M8JWd2htxcp4LzqOFcQ/GF6nHkynpMmOJWGk=; b=S8RvZMCrWmOqakAV
	5tKNoToStwbUeL4WP6Ey6JKyZ41QLLioxC7HN2MAcMevD3TMOcqmSyFOg+2Ll5mx
	wDEftya6tPvz2CS7xV/4gIdhlcnulVWsAoYeZ4Al6JanXaZw2/8k72qVNAH+XB7n
	68M45aaVjvQTS53TpB0IFMleHbcPGBbDUy5wTSPtPOzUtxzFScNCvHa8vUn5p0dy
	xUbMckkrjcB9eRkr/oTyA9f7tlatEcdYXXtSWIiwUJZq5toucKcYjyNHsuxviH1C
	3+w1WvbITLb8dPbBuIeci6Ll9wwY6K7PWEH7uai+EploAERXxhlAs7HPuYuo3w1r
	8w3Z3A==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk7w8r1vv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:17:27 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdb86c39250so505580a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:17:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797347846; cv=none;
        d=google.com; s=arc-20260327;
        b=MnCCS+Wz7yhriDR7vMa2FyIXic8w1nYR5fBmw9AG456sgczeCbZbtMiegU29+slowD
         i35n6IPjxf/1d1DK6j8aY/u7AwQHsMCeEk0hH4YeZbnn5NlibHm99LtHGuNEq+fxcNGQ
         QjGkFX70Tp2Z++sAU+IcRPxcmL9RGmkKA4p7ozMgSp0+2I9WeCsYkRN3Id0NlhYdslVx
         chHlATNi1ETY+KINw2JwoUeC9gosOV/889mz3ze0WY28L6Q0IkZKgVh4dz2gkcDRqMKR
         zoQ1sBHG9ttcXkEEHekT1uuJYAhLPDXWIrMyHIJMf7eXXC7zBGe7S01SH88PXRMXgjBz
         rwxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ac3c6t9M8JWd2htxcp4LzqOFcQ/GF6nHkynpMmOJWGk=;
        fh=lcnAYtZaO+McdzqAUyUwl1vsvZ27VQNjeC9cOIqzGqU=;
        b=BIPYdiX9WiytF1/9pcZkj9/ChEhgxvO/JKcZjfS9bZgWtuWTl8Jvp2lGH67XOFgDRI
         4wpfJR3sBqIubleiY4YeFy7lcIUNNCjUQDN5n3ZfBH4+S7fskahLg7kM9D4THj2xivGd
         2/FpTXEtWFlT5VgoHyMt5GNUyBE8JRDwkxBNmLQVsGNYCpZCmvtfRaBEG9SuSTOVq78I
         fhWyGLoOsXViJHZE732RwVWGvLc8GjVtYnyjngnlRG2a1UUujBapE/CHbJU3WeAcY1/k
         f3CSXsIF0KbRdTo7CbN3YUM7T4nxdXPYp0cYiVPLwx5BJmuRJ/8rYBERL3T8U1moyh3b
         yc8Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347846; x=1797952646; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ac3c6t9M8JWd2htxcp4LzqOFcQ/GF6nHkynpMmOJWGk=;
        b=aw0BBZb0vLBz+1ET8TwHUzyZvLlydmFbzHdal+sq2NBOHMhwVb7OAGdxJF3Sw/FpUA
         nig/u8a+lIuB2aN65EVKhbh4AYffzINB8OHyAr4y2AeUIIWw/5kXStW4VQJrATnmlqS0
         tDkNnEzJ/jeZUqkhVSnhaauHBoABIJv49kRZPEd3NhjC28IRApEHZyBRtPc/5DTxWXPY
         FeIXU3qHpXFUISHhBorb5cMk72wCwOEZasqqwPvG9CAti+DAXifkOedluv8WXn6g+HlB
         MhqbuQNJ9WVLedF7w1JpxpAWhQkDD5i4t8w4iSTaMZhiliII0TdL2PTtzhPmtHlwUupE
         CbRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347846; x=1797952646;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ac3c6t9M8JWd2htxcp4LzqOFcQ/GF6nHkynpMmOJWGk=;
        b=bYbbAD/dDLZ6NMFBVoPlZ6ozZKUATOUo2ZF2ra5FdJNqzrn0LBjn/t7LlGpxhNjt1e
         gWdxhFJ5/f7JzhGLBuvp1W20wA/i/+/BfVgAwBzFxmZUbX93aang1fP+y4wTk0yF6C8O
         c1R325+7d5zp9dCZHBY9tkM7JZtigCgDALquzTwQ/RcXInJq+TVWma+NqWzK06tdJ5a/
         0YfqXqA01TnSEl6TDLQBM5RSLmzKcWFhMhO5bq66ioFOsU+N9UrUr6e2tf4TAdAW2Mwh
         FvaUIlSLJISDUGyprQOw3oCpfSJGmztrodCSQ/ddm0FScQir8stkl3HvWo3Vz4phRv3W
         LW8A==
X-Forwarded-Encrypted: i=1; AL+hErG9zJmYJQUFjBTqLDAk0iCP8m+yL4nOigKUiSzdUrMNQHAI77xWLAFBqmjgCNvnqR+axq2D0LjWQUYmY94=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFyv9VIX++5khcGXcRQjYcI/ySMlrkEtiTrUoiM239XAhQ+/St
	pY86rQsfz8xL+nJklg7512vru7Vi/49Jsy0rqLZC8m+tyH037dM5k/mcZhxI204llekTc4IdBU4
	VibMZzWzhrcNnlt0RIkwc8uUvJamltpmBddC+eDqRYmlZ8yfcN/A3TeRqY9lB+JjGKj/WG0d81b
	b/jYkMZRKL3PS+0AnTPbvjpxPicLXlDf1as53E/TZd9w==
X-Gm-Gg: AZFdTZeT5eb0H+iuPym9jePg8vkYBY2J8XdS8qTLiykrDk0E7qJLXsjCdDlWuc9ignm
	tSrVQ9UQCW3bFfMbPSbMupc1hVmGCqlMp9UTsS7OVm6gLvyXKgUlRwZbM9UpgygmTlkizKaiMkL
	cRC1+3pn6+TU/QFBybaWzVEzbwx8SpM5dA52ggTvN56DAXqkvgEbOrRK1p5z+kPhbYpeiD
X-Received: by 2002:a05:6372:4582:b0:423:25e:2fe3 with SMTP id adf61e73a8af0-42706d015b9mr2374233637.14.1797347846090;
        Tue, 15 Dec 2026 07:17:26 -0800 (PST)
X-Received: by 2002:a05:6372:4582:b0:423:25e:2fe3 with SMTP id
 adf61e73a8af0-42706d015b9mr2374196637.14.1797347845475; Tue, 15 Dec 2026
 07:17:25 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <719DC5A6-41EA-4493-80AF-9BF372F7C8C5@stu.pku.edu.cn>
In-Reply-To: <719DC5A6-41EA-4493-80AF-9BF372F7C8C5@stu.pku.edu.cn>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:17:13 +0100
X-Gm-Features: Aa3M54quTt3c5PgunQeliiNi9yzg2tzIxWvwuTnbDjCDeLZHAEy8SInQOc991SQ
Message-ID: <CAPx+jO9FiVz18uMLZ+T8bGPvmmZjHQ=YRkRc86THiU-_-Bck2w@mail.gmail.com>
Subject: Re: [PATCH] mmc: rtsx_usb_sdmmc: init led_work before LED registration
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Ulf Hansson <ulfh@kernel.org>, Sean Rhodes <sean@starlabs.systems>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=DvfDa2/+ c=1 sm=1 tr=0 ts=6b215a07 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=eUKueoiIel0c7yhJA3EA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-GUID: 0vZDBdSEHbXLpsq2PjR8wbPlTr5Mj2nU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX3ndWpeNz6oug
 oeqphPBe7uufgNKeL+9N9qbCynlcRRzPWmgUjZK6BqCiDHpweVWwL4T0x44lXjy/h/xDmVHIv1+
 PGIBe03VHVgK3HVW8Br4CU4jdZ/kTWU=
X-Proofpoint-ORIG-GUID: 0vZDBdSEHbXLpsq2PjR8wbPlTr5Mj2nU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX7c1J8Idk5sf4
 AEAhGjJShl5hPg6SacFuUw42LJfaUp7V3jHu5Iu0BFmFTIgxNAKCLViYAe+iT6jQacKsnhuOPEL
 eGKZs8z1U1EPDek15I7VZbfU8jkQGrk7DZeMJCi4B5dx/g2AhDHijvincOCeesmIbxID+y6n26r
 3j6HTdnUhUeG090u8HF0PDD2KHaNzhLhDUgn5uTpRYVhBsUf5i+yVvPOY4RP0z+7oyPP/IeAUI8
 BgsekVuDO5YbNbNYa06zuffXDFf2wr/zhaWZ5myEpXvnycH5bk+dcNVJzLiKc+2BpJfNJ8Q9qov
 Xgzj/KqE1VWXnRU8un4Mn8etr3gtLPPPCKojGTYK/4WehtNaGrxOzQOlXRWxClyZzBiB8UbTYqH
 j7W0fZeZrF0cd4jxEHKp1IL5SMwZV+SbPK6LWvtmQA5oDBpXmUBJ9xXe2PxmS1pE5jWXuOBKbCI
 I5ozYu28ni/mpd0o1XQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 malwarescore=0 priorityscore=1501 adultscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150060

On Mon, Dec 7, 2026 at 7:57=E2=80=AFPM Yuanfu Xie <yuanfuxie@stu.pku.edu.cn=
> wrote:
>
> rtsx_usb_sdmmc_drv_probe() registers the LED class device before it
> initializes the work item that serves it:
>
>   err =3D led_classdev_register(mmc_dev(mmc), &host->led);
>   ...
>   INIT_WORK(&host->led_work, rtsx_usb_update_led);
>
> Once the class device exists, a write to its brightness attribute
> (mode 0644, owned by root) calls rtsx_usb_led_control(), which does
> schedule_work(&host->led_work).  If that happens before INIT_WORK(),
> host->led_work is still all zeros and __queue_work() rejects it:
>
>   ------------[ cut here ]------------
>   WARNING: kernel/workqueue.c:2432 at __queue_work+0x83f/0x970, CPU#0: sh=
/94
>   Modules linked in: rtsx_usb_sdmmc kprobe_widen(O) rtsx_stub(O) rtsx_usb=
 mfd_core
>   CPU: 0 UID: 0 PID: 94 Comm: sh Tainted: G           O        7.3.0 #1 P=
REEMPT(lazy)
>   RIP: 0010:__queue_work+0x83f/0x970
>   Call Trace:
>    <TASK>
>    queue_work_on+0x7c/0x80
>    brightness_store+0xc8/0x130
>    kernfs_fop_write_iter+0x1d7/0x280
>    vfs_write+0x602/0x7d0
>    ksys_write+0xc9/0x160
>    do_syscall_64+0x116/0x5f0
>    entry_SYSCALL_64_after_hwframe+0x77/0x7f
>   </TASK>
>   ---[ end trace 0000000000000000 ]---
>
> The work is not queued.
> rtsx_usb_led_control() is missing from the trace because it tail-calls
> schedule_work().
>
> Between led_classdev_register() returning and INIT_WORK() there is only
> the error check, so the window is short: the write has to land there.
>
> Call INIT_WORK() first.  The work item depends on nothing but host and
> on rtsx_usb_update_led(), both available at that point.
>
> Fixes: c7f6558d84af ("mmc: Add realtek USB sdmmc host driver")
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

Applied for next, thanks!

Kind regards
Uffe


> ---
> Tested on v7.3 (KASAN and lockdep), driver built as a module.  probe(),
> run on a stub platform device, was stalled for 1 s right after
> led_classdev_register() with a kretprobe and 255 was written to
> /sys/class/leds/mmc0::/brightness from the other CPU: the WARNING above
> in 3/3 runs without this change, in 0/2 runs with it.  On master
> (d14d00a5fea1) the patch was applied with git am and checked with
> checkpatch --strict only; it is not built there.  On v7.4-rc6
> (292ac9b693fa) the unmodified in-tree driver still reproduces: 3/3
> runs hit the same WARNING, at kernel/workqueue.c:2527.  The reproducer is
> available on request.
> ---
>  drivers/mmc/host/rtsx_usb_sdmmc.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/mmc/host/rtsx_usb_sdmmc.c b/drivers/mmc/host/rtsx_us=
b_sdmmc.c
> index b77c1ee8618a..c72b91895d5b 100644
> --- a/drivers/mmc/host/rtsx_usb_sdmmc.c
> +++ b/drivers/mmc/host/rtsx_usb_sdmmc.c
> @@ -1417,11 +1417,12 @@ static int rtsx_usb_sdmmc_drv_probe(struct platfo=
rm_device *pdev)
>         host->led.default_trigger =3D mmc_hostname(mmc);
>         host->led.brightness_set =3D rtsx_usb_led_control;
>
> +       INIT_WORK(&host->led_work, rtsx_usb_update_led);
> +
>         err =3D led_classdev_register(mmc_dev(mmc), &host->led);
>         if (err)
>                 dev_err(&(pdev->dev),
>                                 "Failed to register LED device: %d\n", er=
r);
> -       INIT_WORK(&host->led_work, rtsx_usb_update_led);
>
>  #endif
>         ret =3D mmc_add_host(mmc);
>
