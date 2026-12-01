Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796156689;
	b=Orgp25DCX17kc9gw68OlOdFPimrbbjQ+2lEmZcosqzJlKnQgWY1UPvBExgdIiYcGdZG3
	 MVXlg32/+ZP8s/cVLvVrKIdsL0G3mrbb/O0j4Iifl4DKc/IW5zgb613FvKcj6IzSn9ITx
	 XnoT+TsTK0+rSZQ8n4+PfSE5lzUbwVVG/1hqCV46k2jF4ZIlXMR374dRh/4xZJMDQno4h
	 VzySIgK0tP7CUC5VcblFgHpBiBkpcLnjKFrbleskhi4zx1a6m2RlUsduj4gh6ow/fH3KY
	 vG2Q7CbSAcFDiUT4AEOXFaqsE2CL5fFd63zFanA84fDU35dG8/WGzaXyez3kVjVsg/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156689;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=GMP0F1bFIIG2p7ng4FjyY82DlxI3iAmVid3YfsvYCno=;
	b=z3Mmq4whVjyFhxHmRfJci41828fRGAS2eQC0DV1G2P+Mg9Ol0+fjjEm7w4iuY4TmLRU3
	 8VB8vjvMaWUc8hLg+x0flMF9MYCchKzqNGn+HHV5ZeFBxvafWqFSgi6gqYpEL7Yl4Gppv
	 rIktB1qKFHZsN0qGiTBO7aE4IS6GIPyzkZNZ13BYDydR1zxsJLeFmMiFk5AuM858x9iPZ
	 wUW4c/n/n05Fi5ClEtWUW6pXHnUuUIInzFo1A1HW0Tz6tbyIE/X/+7mEO3u1jzzkvRwx4
	 ImDoNWHeuosLPuwNHzCtV04zIUUCiUySqFTKT1siAH0GQZoRoMYxNM/B1p8VA7sM7Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=trailofbits.com;
	spf=pass smtp.mailfrom=trailofbits.com;
	dkim=pass header.d=trailofbits.com header.i=@trailofbits.com header.a=rsa-sha256 header.s=google header.b=WRBT01fY;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C61A606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 20:24:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C61A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=trailofbits.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=trailofbits.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=trailofbits.com header.i=@trailofbits.com header.a=rsa-sha256 header.s=google header.b=WRBT01fY
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b563e32936so7827833c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 12:24:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=trailofbits.com; s=google; t=1796156688; x=1796761488; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GMP0F1bFIIG2p7ng4FjyY82DlxI3iAmVid3YfsvYCno=;
        b=WRBT01fYeIOEWRSf5SSHqkAvs7Q4j/LWogqQyrGoJIPh/CTS1Ruvu+eiEcY5Sl6w68
         1WyqWOx1kBQaOdYZSgC1EEt90SW2TuyWIGNVx0ffds0Exnjp/ZCe2wg2FULTWQgBPruI
         Un76Tbw84gF+KiGtuUjWroCWU9l28LJShyOhbjH5v7f83kN7kJBckbb4v/FWNWU/d1e2
         Wz5+ngj+xj60EwDS4hFuTR7Pt0J18Spm+acaxhPZAWwg5ptNO6kRjaU7ELG2BHr664yd
         E1yOcuMdHwRc5w6Qqod6NhgS0cDBUqWxyObFnTtL5qL3PkOa/W/8PtL3SWwBng+/8UKG
         Lpbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796156688; x=1796761488;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GMP0F1bFIIG2p7ng4FjyY82DlxI3iAmVid3YfsvYCno=;
        b=GrfKoOkEyTcQnZnKLm3dv93DJOqcK8JIRUyX41llXeLK5hL8kqAftB+3M+fj8fR4sC
         vO10ly6rbhUxWNlMpISamjsBhHDEsRXyWmty8ihFnePc6+aLHhpYk5jSaxYvHyFa5Rep
         FJXodQsnpXdQrMbkVBhl3HKWw/At5NUyWYg0T7gEYZGMiigw3ffkSjjSEe3yrzrZUrUI
         3z9rS5jxzpahsr1qL1bHU6Vwv8QLlV4fpCjwncnvTFMxhsqUR4Ewokw3fxvGqF3PjtEZ
         1D4w33A/N8SIpk/vSKJQpae+7tJ4qab+T5F5gwYvpEW1QZgAJu3bP9NoFYFIxoR63fya
         /77A==
X-Forwarded-Encrypted: i=1; AL+hErGCyaD4LzHmss7YsF0mCU5XpSvqi7aaMI+tT/bmvgGQMl+jwzyj91dsRxbkOUX4ZoZ6YCfMLZ2gNemPwSY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ZToq83V8e9pqL2lpfV+nw8+vgcw/FnGN4v0uPTES+r8jGDvUf
	lfh42ZCT+6eJGgWV3l3Z0wfKwHWlp81il7xjf4Or2vwSnQ72PnAu1rQOHg9b6emyaoQ=
X-Gm-Gg: AZFdTZeVk4S2Vhmv/jy7slqr9/VMnZoBKyZx+IJ2latUFpqANDdtCPhX0CmriTFYF/D
	9PISDtzsSa7aHiVDld0FWnQ2ziLw9j4XpdTv+AM5QNLWeD8aZusIfIcvx9sqsXODyBqq1MHHf1r
	cXsM3efCEbXnh20cceY6RZ6dyyKE7Y45+mHcdZCbHIr2peyJZVtQ6djjcKzO5oUv+H4W8/apyHp
	LZarr/AFq8NpTqc2R2s6xepBLYNIyWb5yVsJ/oXONK/cSNfQqqERgjwuyDFYPlhA/We/CiNi6OM
	3LlGq/EnFoX/b+N1pd0wVZW15LBJuejSCBlpw+HiSa7Y6PMRhki7F/XFIcH3MJbEOZbZTHus5uQ
	SkkeSF8ZgZsVN4+psewBdv8yfpAdQ7hiL/x0ODuMKulYBue3GhaJr8dKWGEFiEkstfhNiZ4H0+f
	wgjVvzHU27SLOFZhLow0exFWRIuwEe7ctBdP6bpxEvjnQQ17Ef1JuYFcBVR81i/Bw0P1Xvo/Mxv
	4KnrP5Yj/EADq8wwxzcDZPn6XDbVUlMzhjq17krY6JztIviJViK0KgEQSUbvckZxY/yNFlyhhki
	c8E0rnEqN6NgvENtc8ANreOLmV6SY0keGDYbM0OVGSG1VmAGmgW4RB6DqpkAcUQ+G4YZc+0lhW9
	gwd0ZSPTOOQclugh6w4uCuNKM
X-Received: by 2002:a05:7023:888:b0:1b3:ad63:b9c2 with SMTP id a92af1059eb24-1b5568ee910mr38336332c88.22.1796156688337;
        Tue, 01 Dec 2026 12:24:48 -0800 (PST)
Received: from localhost.localdomain ([2603:8003:6d40:6669:64d9:8f5c:3d5:8f62])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5568592adsm84786483c88.15.2026.12.01.12.24.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 12:24:47 -0800 (PST)
From: Artem Dinaburg <artem@trailofbits.com>
To: lihaofeng@kylinos.cn,
	stern@rowland.harvard.edu,
	gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	usb-storage@lists.one-eyed-alien.net,
	linux-kernel@vger.kernel.org,
	13266079573@163.com
Subject: Re: [PATCH] usb: storage: shuttle_usbat: clamp device-reported read length
Date: Tue,  1 Dec 2026 15:24:46 -0500
Message-ID: <20261201202442.32470.17876.05-usbat-length-followup@trailofbits.com>
In-Reply-To: <20260822194728.4151923-1-lihaofeng@kylinos.cn>
References: <20260822194728.4151923-1-lihaofeng@kylinos.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun, Aug 23, 2026 at 03:47:28AM +0800, Haofeng Li wrote:
> +		/* Device-controlled; clamp to the command buffer to avoid OOB DMA */
> +		if (len > scsi_bufflen(srb))
> +			len = scsi_bufflen(srb);

I rediscovered this issue independently, with AI assistance, and was
glad to see there was already a patch for it. In my opinion it would be
better to report a transport error here instead of silently reading a
part of the response:

		if (len > scsi_bufflen(srb))
			return USB_STOR_TRANSPORT_ERROR;

Combined with other bugs, this one can lead to kernel code execution,
so it would be good to get it applied. It has had no response since
August, is not in mainline (19cc08c1a6a6) or usb-next as of today, and
still applies to usb-next with an offset.

The patch could carry:

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
