Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741325;
	b=O6hAkTxCJ8KfYnumIRmTVoZoLg03jXiRyv33p4CUgqu7yDUMwcupzWnCwJB8IY5d5fx/
	 k9sbxkzRiy2xXzpcr3qgCZ3Bextm66duZN1qeFx4lB7AvfKaZ3IfMQQiKB6j+9nijj2Qe
	 H9tRPN9kW+93H1TKqpezNegs91GFQ3YSKn6klqe7JOXr9tdYOAlhkeDT10aAJQaJBn7I0
	 LlItqxeQp1x4k+2RHwq6ojWUyg5VeayN1KIRQE9kTtKW57P4TbIICK2Pk+L+b04YItWMp
	 qCzSMjjF1C2ffIcrqgPu9ZybFdkFA1rtsfKH9t6/P/Jlo8OpGh2xFDNldM5UpgbUg7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=QRqs1mFpIdVFbk4RpA7Xvf02wNaVQXynOElt9yoBD58=;
	b=4xwOGMRCf/C1Fsfc016CMtuKfrh0uFqHJUNPq5P/hxBdw8PdSxWsPd1WGMuT50fiXfx/
	 T1y0U5Vqc/+UKCZaY6HmvTgeUDCTsA23gKefNqOm6OKle1H5Zk+jWvUzp7JRQUw8g7cKW
	 5mI48IipruZf33nfA2U9P/2FrABBkAnHICyyB+NkmH27YKCxP/REzlxw5748AWhf+ecka
	 Nx9/9ELXD38tEIHoZN4Qv0krWF68XIZEhefgwrulHreY4FRng4w3/hf3QOB4BqoPy3Wmt
	 iDGfap2PohTSHX+Dyf7lpqgCX68UD8DIqTFy2xl2PCXPPzPcAv0GyC+h+7NTHvx1IDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zgerajJe;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3CCB606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 14:48:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3CCB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zgerajJe
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso5970665e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 06:48:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796741323; x=1797346123; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QRqs1mFpIdVFbk4RpA7Xvf02wNaVQXynOElt9yoBD58=;
        b=zgerajJePRokM7utXZwrqtPcnPrpzc+KMSBnPqXJ/hwa8zL+rcN+jZAAPYH4BBdBm2
         KpbNbZ75sHhR9iFOOTWqVn+GX8fr62NHR2LdqrKfaN0rmQf3kLDWZqNWG+eRVgneWnIQ
         tvTYMXoqYsWLDxCAt1b2cin/BFeDz+aPEuYjmqoUv252n0Dkh8fjWuaBBCmROGjwMbNx
         RxyhUz738ViS7RpAbR9UZn3D3NYWuc2xW5bT2YSd49feiJ8nKeJ0LqqtPKvfvO2bT+04
         EDC93Sg7/NPsyb/PB4pe3CjmlUw/3MojSMW/+ZRXDX6ZrxicAVtXg92okCpFmnzUvVVB
         JHoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796741323; x=1797346123;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QRqs1mFpIdVFbk4RpA7Xvf02wNaVQXynOElt9yoBD58=;
        b=yDwZ0EvdfZKF7IiwfiSoo1IbgEdx3YTCTiH1SMwR4RNbrdwBB6g3STO9ZMZjOtuWxG
         UsVdAiunZYvFoEzM8SOK+j8Mq3jJELkK+pEBOmsz69R1NS2ETBPbILmvPRiCfzS/tupE
         JgoEUwz0iqrsEYakXvTFOytbFm/uNQKIVmn8S8bsJCuccJO+ObII1fHh8TjRdvH6LQMv
         7sT9aUOZeY0uBhmCCKpyxcx+WZdlaxif7H/aCKHe5I2BP4ATrwh43Joj0hhxweE4XyCv
         dX3y5BL7XTJIbje/77qqeQLAhvIW9Wa3tvJAn4pLgmrMxRjYCO7mhw6rRp+F9IGnA8Vf
         zR+w==
X-Forwarded-Encrypted: i=1; AL+hErFdjpTfS0KpvcGZRlUSrP2eP9nwz/yXI+fyoEH2nivVhYzYZk4L9BVV6VoHxwBF3jPnNbIH5WyjMqo6aks=@vger.kernel.org
X-Gm-Message-State: APuU4Z/6VO5ziWXx46cy5RzKytkI/QB7E4k/YLlgeWG1wV2nPCB6ceib
	PS4KKKh2/QWTjQn/0JR2cV8LwSPcGCveBdtNCIqPnQovpqlJFr4cl+WdY4EVcpPK/UM=
X-Gm-Gg: AZFdTZewBHcXSBPAbmM8f/1/QaFTy/LLhKxrsNM0f03fipbEdgQTGVbKHKWrj4Q/+9A
	lx1Roc9JIppZU7/2HuuzcLS7eA5/1tt387dJhT7Rzx1Gy9wMvwH55bM/vpYzrQ+yutBf9zIVoHQ
	9XRJksB09iT4SaSIx9/KduFfqVyP2U5cMH3uG4q8FjkYhL5BejFnTA34o6X6BwZKHD10zxJDwBd
	XtdMzO6eq5tv9a1XQ5HIbqhurQJlRpJW2/3hYdl9AD/zcaBxNPM16YuINuyIPepts1apvAKz0CJ
	5r0TWm8XigJFF5iRq4l3Do2AL9pArEV2caQycZZhahSw0xXaEf8uyPN6KNHAq1v5QOn7hHkC4ye
	3VQSEt6xHe1QoJLfsfmf7ktx6iqwrqSBCNzLWrNLXFcX32r5bttMsppdyNVqO5SIMInRibqTAZC
	w+N7TVXa6MrzBbcg6SCCH+B84Xdp4HYYai4t2kEQmuFI2YXJ/N6SKjINT5Ki7XhUJ4UnPB96cfR
	1fKvkUww3YpqRvUNqoAZQwQ0ugw+ZxzAw1Ew10/Cq3cWyEVoCmStsBa4fNrjmkk8YC3z7eYT7wS
	0qlnuO6MnVeTTMjLbWIZg0sojMWb4JCIVxRwLA==
X-Received: by 2002:a05:600c:8b86:b0:4bb:b7a7:8377 with SMTP id 5b1f17b1804b1-4bbeb8df0dcmr254802345e9.32.1796741323020;
        Tue, 08 Dec 2026 06:48:43 -0800 (PST)
Received: from [192.168.0.167] ([51.37.60.69])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06bf67acsm85406685e9.13.2026.12.08.06.48.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 06:48:42 -0800 (PST)
Message-ID: <6165e9cb-413e-426d-8bf0-f784a6423807@linaro.org>
Date: Tue, 8 Dec 2026 14:48:41 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] media: venus: vdec: set drvdata before
 video_register_device()
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <YraVAWAyfTibuxduCNHcDez5cUyaW1cYFcRq5LYn3dT1CsO22Xy9w56hWha09J_z-jiyqlrqs9thxSUC2d2Rcg==@protonmail.internalid>
 <DA098E51-D50F-460F-ADDE-C29278385775@stu.pku.edu.cn>
 <919d351e-400b-49c3-8bc9-c429840ebec9@kernel.org>
 <rVdGrrhRcuWwbsok_iafHu3QCY9QBgy0MZExeF3HGfc8uLGYHAlm8hlSJKIp1k0z1fAVS_z43IBBzuOZnz0hVA==@protonmail.internalid>
 <F6C9AFEB-4A21-425E-A809-B85FA636EE22@stu.pku.edu.cn>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <F6C9AFEB-4A21-425E-A809-B85FA636EE22@stu.pku.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 08/12/2026 14:44, Yuanfu Xie wrote:
> vdec_probe() registers the video device before it stores anything the
> open path needs: video_register_device() is at
> drivers/media/platform/qcom/venus/vdec.c:1812, while the core->vdev_dec
> / core->dev_dec stores (:1816-1817) and video_set_drvdata() (:1819) come
> after it (master 292ac9b693fa).
> 
> Once video_register_device() has returned, the new /dev/videoN node can
> be opened and vdec_open() runs with video_drvdata(file) still NULL
> (:1682).  It stores that NULL in inst->core (:1697), and the first
> dereference is in vdec_inst_init() (:1715): frame_width_min() reads
> core->codecs_count of the NULL pointer via get_cap()
> (drivers/media/platform/qcom/venus/hfi_parser.h:22) and
> venus_caps_by_codec() (drivers/media/platform/qcom/venus/core.h:582).
> 
> Trace from a v7.3 KASAN test kernel with an unmodified venus_dec module
> built from the same source.  The open() came from a second CPU while the
> probe thread was held for 3 s right after __video_register_device() by a
> kretprobe test module:
> 
>   BUG: KASAN: user-memory-access in vdec_open+0x2e2/0x960 [venus_dec]
>   Read of size 4 at addr 0000000000007820 by task cat/88
>   CPU: 1 UID: 0 PID: 88 Comm: cat Tainted: G        W  O        7.3.0 #1 PREEMPT(lazy)
>   Call Trace:
>    <TASK>
>    vdec_open+0x2e2/0x960 [venus_dec]
>    v4l2_open+0x11a/0x250
>    chrdev_open+0x159/0x370
>    do_dentry_open+0x253/0x850
>    vfs_open+0x5a/0x1b0
>    path_openat+0x96d/0xe40
>    do_file_open+0x17c/0x2a0
>    do_sys_openat2+0xbe/0x160
>    __x64_sys_openat+0xd0/0x140
>    </TASK>
>   BUG: unable to handle page fault for address: 0000000000007820
>   Oops: Oops: 0000 [#1] SMP KASAN NOPTI
> 
> 0x7820 is the offset of codecs_count in struct venus_core on this build;
> it lies below the user address limit, which is why KASAN labels the read
> a user-memory access.  The page fault and the Oops shown right after are
> what a kernel without KASAN prints for the same read; the opening task
> is killed either way.
> 
> Move all three stores above video_register_device(): video_set_drvdata()
> so that an open() always finds the venus_core, and the core->vdev_dec /
> core->dev_dec stores because the same window reaches them as well —
> vdec_open() passes core->vdev_dec to v4l2_fh_init() (:1739), whose read
> of vdev->ctrl_handler (drivers/media/v4l2-core/v4l2-fh.c:25) still
> faults if only the drvdata store is moved.  If the registration fails,
> the error path at drivers/media/platform/qcom/venus/vdec.c:1826 resets
> the two core fields before video_device_release(), so that a failed
> probe leaves no dangling pointers behind.
> 
> Fixes: 7472c1c69138 ("[media] media: venus: vdec: add video decoder files")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>   drivers/media/platform/qcom/venus/vdec.c | 9 +++++----
>   1 file changed, 5 insertions(+), 4 deletions(-)
> 
> Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with the
> venus_core and venus_dec modules built out of tree from an unmodified
> v7.3 source: an open() of /dev/video0 from a second CPU while the probe
> thread was held for 3 s right after __video_register_device() by a
> kretprobe test module produced the report above in 3/3 runs.  With this
> patch applied the same test gave no KASAN report or Oops in 1/1 run, the
> open() in the window returned and the probe resumed normally after the
> hold.  A minimal variant that moved only video_set_drvdata() was also
> tested and still crashed in v4l2_fh_init() in the same window.  The
> module builds with this patch and checkpatch --strict is clean.  The
> probe order is the same on master 292ac9b693fa, where the patch applies.
> 
> A reproducer is available privately on request.
> ---
> Changes in v2:
> - Add the Signed-off-by line that was missing in v1.  No functional
>    change.
> 
> Link: https://lore.kernel.org/r/DA098E51-D50F-460F-ADDE-C29278385775@stu.pku.edu.cn
> 
> diff --git a/drivers/media/platform/qcom/venus/vdec.c b/drivers/media/platform/qcom/venus/vdec.c
> index 6a43ea191da1..75c4bd62cab7 100644
> --- a/drivers/media/platform/qcom/venus/vdec.c
> +++ b/drivers/media/platform/qcom/venus/vdec.c
> @@ -1808,15 +1808,14 @@ static int vdec_probe(struct platform_device *pdev)
>   	vdev->vfl_dir = VFL_DIR_M2M;
>   	vdev->v4l2_dev = &core->v4l2_dev;
>   	vdev->device_caps = V4L2_CAP_VIDEO_M2M_MPLANE | V4L2_CAP_STREAMING;
> +	video_set_drvdata(vdev, core);
> +	core->vdev_dec = vdev;
> +	core->dev_dec = dev;
> 
>   	ret = video_register_device(vdev, VFL_TYPE_VIDEO, -1);
>   	if (ret)
>   		goto err_vdev_release;
> 
> -	core->vdev_dec = vdev;
> -	core->dev_dec = dev;
> -
> -	video_set_drvdata(vdev, core);
>   	pm_runtime_set_autosuspend_delay(dev, 2000);
>   	pm_runtime_use_autosuspend(dev);
>   	pm_runtime_enable(dev);
> @@ -1824,6 +1823,8 @@ static int vdec_probe(struct platform_device *pdev)
>   	return 0;
> 
>   err_vdev_release:
> +	core->vdev_dec = NULL;
> +	core->dev_dec = NULL;
>   	video_device_release(vdev);
>   	return ret;
>   }

The set NULL is redundant/waste of cycles/memory bandwidth.

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>

