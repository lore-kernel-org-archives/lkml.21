Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657387;
	b=VXeqZKQGtgiklKBGNXs2UeeMvcRKKAAONcTjKN7ssBVq8Dq/mkwbcClF6DTEPAyNOFbO
	 Z1CCPx9cMkEifEGr1qll/rpA/8nIalBHwEtu+X3mTsgHFKCwJxPZVFOqhh1gYrywVpipq
	 tronQOrcmD7+M1szgDfOMD1SITCGSGg9rjbhTyTQulmNEr0zPH7aMozNy6t4aEb1NDoM6
	 LrcWO27bw1EUllDvHtEE07UqX3DgffVp5pQhghrPLFD5rf3K7kPF+xTVsGYJXoT3A7yui
	 T+bqpzsObQXPtQPXyH4FBuQHyvaunuWn1LI2eSsojnn97MaM5YrBmZrYupa6maDKX3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=7z4AZ4O4XJ8kcW38Gi6YpFzDqRQ6JolcAuG8xpYraUA=;
	b=fiZM2TQ3Nv6cisQNyL/8f1mgWdgnMPHP7clnq1zrQrHbwMefmE5pROddQ/QeA523cWZf
	 zIeiXKvFk0gxEToPespzd1i8VGF+BESdaImUlDzM+TEYS13ETbVfLsWf3y4a2N5eJr3h3
	 YZaHl2KW/muxW/iG1PD+I5QP+AVUrzfZzp30C5b8wfyGaxE56T0YaFEWLaKGSKkQ8Mzew
	 4wFqthcTmi5LAZt8T17flglyFb8tVwBjseuqySr5kzZkwvwpTk/Cqnr8LHp4mYrf0PrmJ
	 1qs6T4qyf68NEgKzSlGp+V+YlZM3wcRv+2n3zIoap01H2ivct3ht2yNw5e0eOmndTJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="gooLH/u+";
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 785CA606A696
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:29:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 785CA606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gooLH/u+
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f0634667aaso24710595ad.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 07:29:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796657386; x=1797262186; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7z4AZ4O4XJ8kcW38Gi6YpFzDqRQ6JolcAuG8xpYraUA=;
        b=gooLH/u+8y1Rmn9vDpiRXjUCvrh8HhdOAVMr0cw4MD9kNyvpNBf/uhBBmf0U4xsqo6
         TKQD/uidYZV07PWv0eZeDX96MVv111cPVd8vZlAVulxgtGrrjNqBAo8C0uS2qBwR00TH
         HrPeSzKAAhwZoSWz3wqHneDiv05EfEh8UrIbwk5jPYKNiWZEdaaX/1Cu+RLmGWmyEh0H
         c9W69Qn/NB2fCEVJb0mE8uA1gBewhQagZt5Cbn/lEcaPbFkJ7sE/0VwGUvBXocQ60J50
         fu5cAIKnbrfmhfzyDF29BnsMKHcQeFQxObnaNfJLBRhkZ/p6i40glqC+CjFlk8O2YitH
         0H+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657386; x=1797262186;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7z4AZ4O4XJ8kcW38Gi6YpFzDqRQ6JolcAuG8xpYraUA=;
        b=NFwPtuUDFUrYXix4ZNLNMfQNgpNq58rT1DKspduX7I19aMEMADdJItdHtaPCAjsIZ6
         MtBEseRrPUrFP8WrRt88d95nXMXMv4J6Kc4I3Q1yswHOjkfFe7L7JVYJXSV5kiZOF3/g
         ivtdgGIcziIpRtpdxpKx8Tleks00wfYuQMli4nypOebot7BlpmM7LGpvIHPBqFz0V2vx
         bwMlYZuP5PwsH+eEqKMG7dnbZXqxG2iiryb7pURrrteCvAQnIwjqgVp8GZqjLEEG6ad/
         gC+KvtNiYGiB3Bgv4jhk7eGFA5NS9jJo2ZH6eEHuP4cISQKcxk59CHMhRJm+I0gmBnjA
         Awpw==
X-Forwarded-Encrypted: i=1; AL+hErHWlfM9pUIwv2k51Vc9jfQZ1CL0UjoR9Mjuq5d1zXzWAo1R0d/Lzdzt2HmFuL53rR7VNVGtmnIfQ1qAq5M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFllB9P/e74vBO7nOPIWPcc0X+dNzpjmnTuo2Lkl2vPXZ4Z1Woy
	XQS2txvv2+pIyCJj0p3T4ZwFBJ2qLF0h/5DjkfbTsk90ZvXKn+yFj/2RulQ4YNtuVeE=
X-Gm-Gg: AZFdTZfg0r65CDIOgL/Rcc81wwRp0rDbHef78VoGsM9tVTIw3Cfu6wwTiDgSdhqenim
	JiTGZcP5WdHqDkyop7TtpnLa+mF2wgyM0rG6kN/08NFdJj2E0OOjveWgE2/HyGFEEWpOfsWTfPY
	levD/ENg5R1gz9LLrdTr5zY9F1xCM4gFOYKDQzh5RurAHDbHPb943Y1JS+MguQA3IWPQrrXLDuU
	6lD+d2yUj6j2fjx+tfrNfSuNSJjRpoetDlDhB4e8dNG5TZuuwwfhvhALGvsrv9L2dfLpxUonvlj
	MZoEOg0Aa0ZqEefbPTjJTZZS6Rre5IEpU4w9B9R2QmD858FuL53D9UYbVVxAEOffwUbASft179t
	lQIEo7NUpROFsXh4Plz5B40bV3Y1EMMNdVsw0RdjJS8QSsZgOnznkY+rTlJbw4hJmj/tfVb2X2N
	BiHV+UO+4iUZuecP/LTHVB+YyCZLOiy+/jbEcTAcRGr5s1fPzj030bNOuPPrHmawIrqyWGYOrev
	oBGWWtNfxpP7RmMzJdXgaqnCiZF1ID/mKuKvxrYlNlqRfS+/IpNYDtgAlpDH1DXxQonJqb+mI1/
	/yoFEJaiAFaVhqxOz5zZDP6uexccJHE=
X-Received: by 2002:a17:903:11c7:b0:2ea:10e9:7db6 with SMTP id d9443c01a7336-2f197074f50mr103011805ad.3.1796657385622;
        Mon, 07 Dec 2026 07:29:45 -0800 (PST)
Received: from p14s ([2604:3d09:148c:c800:b830:fd4c:1e50:d4f7])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78f9e40sm51259395ad.23.2026.12.07.07.29.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:29:45 -0800 (PST)
Date: Mon, 7 Dec 2026 09:29:43 -0600
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: Yonghao Zhang <hyz3367@gmail.com>
Cc: andersson@kernel.org, linux-remoteproc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/4] remoteproc: core: Guard against a missing stop()
 in rproc_start()
Message-ID: <axbQ51BtHBg-JIGG@p14s>
References: <20261124071409.972-1-hyz3367@gmail.com>
 <20261124071409.972-3-hyz3367@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261124071409.972-3-hyz3367@gmail.com>

On Tue, Nov 24, 2026 at 03:14:07PM +0800, Yonghao Zhang wrote:
> When the subdevice registration fails after a successful ops->start(),
> rproc_start() unrolls with an unconditional ops->stop() call: an
> implementation without stop() turns that error path into a NULL
> dereference, and there is no other way to undo a start once the
> processor is up.
> 
> Nothing rules that implementation out.  rproc_validate() checks the
> callbacks against the state a processor registers in: start() for
> an offline one, attach() for a detached one, which never look at
> stop(); the only written rule, Documentation/staging/remoteproc.rst
> ("Every remoteproc implementation should at least provide the ->start
> and ->stop handlers"), is a should the core does not enforce.  The
> in-tree implementations all provide both, or neither when they only
> attach (commit 1168af40b1ad ("remoteproc: k3-r5: Add support for
> IPC-only mode for all R5Fs")), so none of them can reach the call
> today.
> 
> Skip the rollback call when there is no stop(): with nothing to roll
> the start back with, the processor stays running and the failure is
> reported by the boot attempt itself.
> 
> Fixes: 7bdc9650f036 ("remoteproc: Introduce subdevices")
> Signed-off-by: Yonghao Zhang <hyz3367@gmail.com>
> ---
>  drivers/remoteproc/remoteproc_core.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
>

I have applied patch 1 and 2.  I will continue with patch 3 and 4 tomorrow.

Next time, I please write the changelogs yourself rather than using AI.
 
> diff --git a/drivers/remoteproc/remoteproc_core.c b/drivers/remoteproc/remoteproc_core.c
> index b6fe74d34e5c..e44b45510b4e 100644
> --- a/drivers/remoteproc/remoteproc_core.c
> +++ b/drivers/remoteproc/remoteproc_core.c
> @@ -1310,7 +1310,10 @@ static int rproc_start(struct rproc *rproc, const struct firmware *fw)
>  	if (ret) {
>  		dev_err(dev, "failed to probe subdevices for %s: %d\n",
>  			rproc->name, ret);
> -		goto stop_rproc;
> +		if (rproc->ops->stop)
> +			goto stop_rproc;
> +		dev_err(dev, "can't roll %s back: no stop()\n", rproc->name);
> +		goto unprepare_subdevices;
>  	}
>  
>  	rproc->state = RPROC_RUNNING;
> -- 
> 2.34.1
> 
