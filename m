Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797220364;
	b=xgzZnhOuTFVEJxnarU+0iQ200kCHSp8Tf2d52XvSAb0g1UVsrkuLEksF7CQrHAn6kTbx
	 ccLNUqGAyynAz53RKkHhW4A0yWcKcX3X25C6evBxktyZYW17FFkRJzCnPY4+ZksDj6ZoB
	 u/YQNsf8S1pYwX0J8fTpCT6T9GTDu/XeM5vwxs//IsphsS7SCePuDAfddqk6SoT332q9y
	 U6M8z7dEs99qmT/m05NqUA15CQpFNiracmTWtAk+ZPSfWES6yaYIipQwX7mp4kMzwzg/k
	 hCaq6zqVHrvciJ1uBG5WkT0wnUtAGTAIgRyGB/Yf98jpfRLiWX0IatBuNUQUxt7Hvqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797220364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=VpwmRhYHb7HrMsW5C0L4CjDZRey8UO7u+LNMKXuSpew=;
	b=5k2Ryo0LpHfdRXj/MHXUILgxKBlOl0kYFW6iFicrbjIo3pex5kGT4dmfoBk1ViL7A1Ei
	 OQ+p2VkSjVOVxFJFmid5C2qn4Eotxd147DMuFobIIC3zCs92atsRbNvpxwLE9Befv8SwN
	 AREhIyuwk1PmIv9UDfOLrPLbpKJfhoSqemEftlV7rDMTQOMTKwk9KI9c8KA1GlKBW/DsZ
	 FYBcqs9E6GNXFtCFNEKrZKhmkW6Kvcx/CS3U2R/g3bFJLBCktib3ZgkRuV6k682TpuoDo
	 lMfWekmIvVpfZglDsyCEzpPwmz4LV0fmR3lACOs9p34tPrJBo0pcUtSqWs5hhMqFF/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U5qVTqHM;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C35E606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:52:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C35E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U5qVTqHM
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f04f61282dso14384075ad.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 19:52:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797220363; x=1797825163; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VpwmRhYHb7HrMsW5C0L4CjDZRey8UO7u+LNMKXuSpew=;
        b=U5qVTqHMIB0n6f8W7sw5/IhKhWSi2egdngy3AbnPE8K46j8NzeJTUf3g/pKBqIMSnV
         8XPhQ/Gw5zuNRLmuGnQZRYilg63DPu1l+kxsHZvWU5rItLXJxJL8PyLOLhd0FzIYdtuU
         PiJuSq3l1CFIq0GvK81xS/sQAibhCXhLuaC00U93IIUWckfChswidelKUdRvFoiQiCJh
         p5yuDawoZ+eZJQ2GX4Nu008jDIuvTUeWyrT/ahcf4TO4rU6Xms2I3HpzpM4JrNOybN/E
         4R4e6l54ShObu8dftgXi2Nv1V1M/Hv/ss9+UvB6ODxzMmFDHCjUakHty62aEdiKr/t2n
         e7KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797220363; x=1797825163;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VpwmRhYHb7HrMsW5C0L4CjDZRey8UO7u+LNMKXuSpew=;
        b=eq7ChTOb8nUALM71JA2Ze8w7ppnPlnrQ3c6p5QSH0BXy68j1HvpMOAGR0ri/20dO5F
         NhBXPkfyKUkJsGmqMyrC/fVPYf76msqI/vZvblf6n9+X2xyxLIuI1DR4nHPTEt0rrNh9
         RijLobUUwFE58NaWmEXOtwuIh1wW5KdikBjKH4qfTjppvTgytT1t/CIq1215rIwxzVda
         at3aEXNwTGgfHdQgY55cXygEDSm+PCjTYtXagajvHDrnJm8/qT21QZ6gkhfn/Lp28kYC
         5ex7ECT1Df8a2kd/6IFdJYHc8qHf87+pLrp1yTQXlBDIvtFbFjdt2Fb4Vnw0zro0KSfu
         13uw==
X-Forwarded-Encrypted: i=1; AL+hErHcVULVmaSjIF0/dyLdhIlmc/bXAWDWCatOBoNd4e0QXdh4MqTUqZNXXCAydAoZQQdbkJw9wBrjr0ZZgHQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+lFlhUlIVPlI+jw6neTb7wxB/YYK9p4ryNs8zga1VihTmAa9my
	GwhxU+GU0pxFecerPy/xkZEQc/vkIIlugFuDcnnHoqkdqT2VbtEsUICA
X-Gm-Gg: AZFdTZeuJDEH3SAgRwfICYdF/emqpQH8gC0EkaSV5sBeaheN8UH3IwXEsfvbyAC3zKK
	dVyikzbenRwzpb+l8MVQSLarw+HHWSAKmpqy2GCzeNN3nW9pa7WQglR2GPSyftSYW2CgqaBkmG2
	c8sVKjDf35Q73WO9VZCbilvvh+EoFwhAu7jANkDPoiSzyDxjeDcX1gC4t7iXLV/Xb0WAAJ2OSzT
	qBo0FU0U5wUxX+Rc9M8Y1Ci7jWWHhrFUD5QECwIb4EssS1on9XA1BEUMRHHyfq2AkoYFaIhOvFN
	QJ7jM13HXm5MuXA1Fykf/hXYlbQAvF6XbVakRccP3eBz2/KthBKw64RiTA8SaY69znXqIoTwkWe
	l9KLBe8c8YIy/j8LPXfsYeEasCRx2/v7URfN+8/fqF1C8iO15rGxLLO/x/gThaEwZXGez+yoflX
	i3XtxbHdaPs8fsRhX8yJXN6C1PP70UOuLs4Dbo6YjGjc0gfOYWVduqm1eD7R6gUPnQLW1tN3G3w
	tkGE03ezlJRQw7Vm6b4H9HBHGL95Rg5Fv9zxTJY/XWFkur2JlYmmvw3hTQ5dX8zOhhwoNWJvErs
	nKVopOmmmfHKl8KIPeux2o0=
X-Received: by 2002:a17:902:ccc8:b0:2e9:7719:4104 with SMTP id d9443c01a7336-2f4a91f24e2mr36451655ad.8.1797220363250;
        Sun, 13 Dec 2026 19:52:43 -0800 (PST)
Received: from localhost ([2a13:edc0:18:16f::a])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b712d9sm28044695ad.46.2026.12.13.19.52.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 19:52:42 -0800 (PST)
Date: Mon, 14 Dec 2026 11:52:38 +0800
From: Mingyou Chen <qby140326@gmail.com>
To: Bozhen Peng <bozhenpeng93@gmail.com>
Cc: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>, 
	Ilya Gladyshev <ilya.gladyshev@linux.dev>, Hans de Goede <hansg@kernel.org>, Armin Wolf <W_Armin@gmx.de>, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 3/4] platform/x86: bitland-mifs-wmi: Allow skipping
 profile restoration on resume
Message-ID: <ax9lmirTI9Rr_MvX@qby-laptop>
References: <179719980518.5549.2797328429688097946.wujie-hpt-v7-0@gmail.com>
 <179719980524.5549.1074052349847247604.wujie-hpt-v7-3@gmail.com>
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
In-Reply-To: <179719980524.5549.1074052349847247604.wujie-hpt-v7-3@gmail.com>

On 26/12/13 02:12PM, Bozhen Peng wrote:
> I tested s2idle on my WUJIE15 PRO with profile restoration disabled.
> The firmware kept the laptop in performance mode when I left the
> charger plugged in. When I unplugged it during sleep, the firmware
> switched to balanced.
> 
> Restoring the old profile could undo that switch. Add a quirk to
> leave the choice to the firmware and notify userspace on resume
> even if there's no WMI event.
> 
> Signed-off-by: Bozhen Peng <bozhenpeng93@gmail.com>
> ---
>  drivers/platform/x86/bitland-mifs-wmi.c | 16 ++++++++++++----
>  1 file changed, 12 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
> index 3b62b8d4d949ec4d30ff3a9d79dcae8d9116a397..a524bdbb95ad6f96f2f815e0fef7cc492956ccfe 100644
> --- a/drivers/platform/x86/bitland-mifs-wmi.c
> +++ b/drivers/platform/x86/bitland-mifs-wmi.c
> @@ -116,6 +116,7 @@ struct bitland_mifs_quirks {
>  
>  	bool return_code_at_end;
>  	bool skip_ac_type_check;
> +	bool skip_profile_restore; /* Firmware handles the profile on resume */
>  };
>  
>  static const struct bitland_profile_entry default_profile_entries[] = {
> @@ -563,8 +564,7 @@ static int bitland_mifs_wmi_suspend(struct device *dev)
>  	enum platform_profile_option profile;
>  	int ret;
>  
> -	/* Skip event device */
> -	if (!data->pp_dev)
> +	if (!data->pp_dev || data->quirks->skip_profile_restore)
>  		return 0;
>  
>  	ret = laptop_profile_get(data->pp_dev, &profile);
> @@ -584,8 +584,16 @@ static int bitland_mifs_wmi_resume(struct device *dev)
>  	struct bitland_mifs_wmi_data *data = dev_get_drvdata(dev);
>  	int ret;
>  
> -	/* Skip event device, or nothing was saved on suspend */
> -	if (!data->pp_dev || !data->profile_saved)
> +	if (!data->pp_dev)
> +		return 0;
> +
> +	if (data->quirks->skip_profile_restore) {
> +		/* The firmware may have changed the profile during sleep. */
> +		platform_profile_notify(data->pp_dev);
> +		return 0;
> +	}
> +
> +	if (!data->profile_saved)
I think bitland_mifs_wmi_suspend() and bitland_mifs_wmi_resume()
can be completely removed, since the firmware persists the state across sleep.

Before dropping them, though, we should confirm this behavior on Redmi
devices.
I'll send a follow-up patch to clean that up after yours is merged.

Reviewed-by: Mingyou Chen <qby140326@gmail.com>
