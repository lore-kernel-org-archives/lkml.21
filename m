Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576160;
	b=OOARLot4V3N9Cfs7BW4IVWT5x7DKAEhVfeC98hKXlXJUGMdbruOZyRnutQGENlaL8wvb
	 qVV03p1HuianfXMgd+mhMtX03JdrA+HT+ztIOLYH/QPVbyt52E/ONf6STXM6F8q6T6/N1
	 Mg2Orm/iQrReQ8U71JOnQD+zlQ0wgTBRjkr6M5QlE0py3OHc0GEHVDPPcWYBQ1DmSzVto
	 xMvlK8mv7yOIxhsDYnKUSdolfeFGQVm/JKWZaFzoaNF5rBmOvl6dkRqcGAV9YkZdZO2d5
	 GOvgVdCIhtRUYG+4W3TWZk2LlimOAJBeVl9iCrD2zUbpc/UDQuX+OWj+2ZvBGR+g3ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=kdG0nYDlsFtvq3MYBOKj0/XF9djRgRce/r7xAihzu7c=;
	b=PFw5bVKLX8dbXQ46cXkrQOlqaRfaYwpJjPvg68zAg4Q3JDTHqT1ZkoKHGTbwpcVg29g4
	 QklLlBGg+lG17nVWCk9LNy8/J9VcMxDUV3wNUDxuYNXsd0tgk4RwYtqL+t3bmfed0N/ly
	 6gXyM/OINoa1Pxggm8UGJHDEcjvOz0dZ8jE4iTqMnmBBKxeQ+ZO26uH9D2TpgBsEAOK+d
	 eYflT1+7Z20xESa3zqkY/ZLKIUNAysLSglEyyOP0TzRiqd8tisnAVCJmNz+szbVLCKraJ
	 62RbivHIPlOIGyv5LOrPqpYz9plGQNn8ph9B08COpYxj6bGsOCdhG6KbexnxpBOWBuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sk7f8+jQ;
	arc=none smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9116606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:42:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9116606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sk7f8+jQ
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-4a77761ff8aso909641fac.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:42:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797576159; x=1798180959; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kdG0nYDlsFtvq3MYBOKj0/XF9djRgRce/r7xAihzu7c=;
        b=Sk7f8+jQbt+a6ExTa+559HPUdHYTPECa0rrHFcsSIgB0Sc9pI//zEZuWzGGvgJn0nn
         p8DAeXd8DlJeC2PVYObOqL/yRup7+UN0Z8CgC9tq0v7Hxqs5ihOMLI3HzQKibNLsoovo
         q/+4Vmq5hlSn+ysdAqwpCVDMLtm5esH4pJg2Vn53IHVbyCEIg6IC8Z//oxDuVARwgmut
         /dxZBTkO6ZEjz6JRWhaFnuF9HvKDtAv8VxP/0zC0wAGOZmidPVJfpb5NOmNRULTVteei
         PEALHb620AWwAWaAV454xfYEzP4Ki10cvsyoRabwED4aQwRsPSeOO0LAPFfC8tArnYwf
         d7aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576159; x=1798180959;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kdG0nYDlsFtvq3MYBOKj0/XF9djRgRce/r7xAihzu7c=;
        b=wzsGY9pDSYln7kjVuGGKh6EUsXUSolGTv4WguXdfd1ftrsNiG2qW5PMyVw0XXzy3R3
         wMDMaYU+3UOnU1CnYZZp783Wa17zjZeziOq4NOJcSoXOK+Fp4y6iRGPSu2eVLTF3sMSk
         CSFA66R8uRI9El9ljQ8DV+590obfdRXJTcOgAPc3wlV8LQSPvlXHBlCFRLWuYObAO6/u
         lumXgb57UzaRLrWZIAiRv7r8g/rnNlhhy5fqJRUe62A+HCQSaL0fVGbRXITAfBnkxwfb
         U4dAYMPtUPJkZ5/FO0TPjzUaPKhKL+iiR77u1bk7NvY6lab1K1Tz+S/CZOf85xN4+c6f
         ANBA==
X-Forwarded-Encrypted: i=1; AL+hErFBspSIjNunJvffEedz8NigB1Us9khxMtxovGLxrEljnE4+2jNZZh3MKBCq3bghCNbgjcjv1schBKehlDM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDZlebhW7z4mygHvTo4cIGjN2lIUFV/ca0cdpF8ACnOPqF+Pu6
	d4H+rfwQY5TFShAh3/QMqwy6+AUsQqxOj/P8Ip/zbowx5BXFn4V++koQ
X-Gm-Gg: AZFdTZfAvCp551dEEl8JJ/UuSaHwz064uSSh4XPrPSQdyM/IFPJPgIW6qz2bTzHBT+R
	4oKhdV97YIhLGqQOAQTXNQO3YG93Epj0UQgkvk1TUsfSqqJ/grs51heCZMCA3ekHExzaY4F6N7g
	GL/BMEnO/OWqtPC2OQhdjW/MOEfneqd8WdY54g80rVrXLi+tgAQFX4nXf1H/a7YilYw9N/4s3yw
	ic1t4mLKMY2jbhdFmwT2V2Z+TqyL4AMQIhFlw2i/0tNLQPM5DtYoabBed7JjUNDScjq2P+SiZ37
	T6rjQO8MgG0slcKrI8krY0IWEPW87MPF8B8tHUEfgweSPDdw272Pu8yaIzWF/xBOOoLhypM2XU6
	lllFw+WDqzRY+DBBBjMiPkIMyTh2Mk9bXScoZ1NYsHTW9lDJ9OP3V10DojrCWjLneqgaAS26mca
	0VaGp/6/Nuq2sEawNZEQxJXwJyGB7rsV39buL4IJ7yPcoDltkfw/orJf0Kqh2VitRdrqRjB42G4
	75vCInkKBfjSJdwjGolJe1WiDxB6gad09P8oQ2SCEBJ6zZB9Ya+TiUrg5zU3fX1JwgrIKy/DnTi
	isaAkSC2cCi/eGsSzHuFMysr/TrPts8qoQ+bKQsJfwJv2XO9QSVzXurKPeI5kXC4NjBMoGpTUIN
	1pueYlmA5octfiWGcf+LY4OBKf/C7
X-Received: by 2002:a05:6870:1b05:b0:48f:e0e5:a1fe with SMTP id 586e51a60fabf-50c8e5fc151mr3132972fac.50.1797576158672;
        Thu, 17 Dec 2026 22:42:38 -0800 (PST)
Received: from ?IPV6:2600:8800:1aa1:b100:e4cf:20ee:96b6:8ea8? ([2600:8800:1aa1:b100:e4cf:20ee:96b6:8ea8])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506baa1810asm9481783fac.5.2026.12.17.22.42.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 22:42:38 -0800 (PST)
Message-ID: <c5957e58-802d-4a4a-9808-7f043e36ebda@gmail.com>
Date: Thu, 17 Dec 2026 23:42:36 -0700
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
Subject: Re: [PATCH v2] drm/vkms: Keep composition enabled for concurrent
 users
To: Aditya Tipre <tipreaditya@gmail.com>, louis.chauvet@bootlin.com
Cc: dri-devel@lists.freedesktop.org, oaroraetimis@gmail.com,
 hamohammed.sa@gmail.com, simona@ffwll.ch, melissa.srw@gmail.com,
 corbet@lwn.net, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261129210542.53757-1-tipreaditya@gmail.com>
Content-Language: en-US
From: Sidharth Saha <ssaha2000@gmail.com>
In-Reply-To: <20261129210542.53757-1-tipreaditya@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Aditya,

On Sun, Nov 29, 2026 at 04:05:42PM -0500, Aditya Tipre wrote:
 > CRC capture and writeback share composer_enabled. Cleaning up a writeback
 > clears this flag even when CRC capture is still active.

This also fixes a writeback-only case I ran into:
kms_writeback@writeback-check-output times out when writeback-fb-id ran
before it in the same IGT process. The previous job's deferred cleanup
turns the composer off while the next job is pending, so that job is
never composed. With a reference per job, it stays on.

Reproducer, on a freshly loaded vkms:

   kms_writeback --run-subtest writeback-fb-id,writeback-check-output

I tested on drm-misc-next (e46572d1a0d2) in an x86_64 VirtualBox VM
with IGT 45b7aef25, loading a fresh vkms for each test, with and
without your patch:

                                          stock      with v2
   reproducer (3 fresh loads)             fail 3/3   pass 3/3
   check-output again, same load          fail 3/3   pass 3/3
   full kms_writeback x3, one load        check-output fails every run;
                                          with v2 all 4 runnable subtests
                                          pass (2 XRGB2101010 skips)
   kms_pipe_crc_basic, then kms_writeback, then kms_pipe_crc_basic again:
                                          with v2 writeback passes and
                                          CRC still works afterwards
   rmmod right after writeback-fb-id x3   ok         ok

No warnings in dmesg. This also means the
kms_writeback@writeback-check-output entry in
drivers/gpu/drm/ci/xfails/vkms-none-fails.txt can go once this lands.

One note: the patch no longer applies cleanly to drm-misc-next. The
kernel-doc of struct vkms_output in vkms_drv.h conflicts with
9c01914eee08 ("drm/vkms: precompute the gamma LUT for every channel
value"). git am -3 resolves it automatically, so it's only context.

I ran the same tests on Oarora's series for the same TODO item, with
the same results:
https://lore.kernel.org/dri-devel/20261119-composer-v4-0-5973fc9296ee@gmail.com/

An AI assistant (Claude Code) helped me investigate the bug and write
the test script; I ran the tests myself.

Tested-by: Sidharth Saha <ssaha2000@gmail.com>

Thanks,
Sidharth
