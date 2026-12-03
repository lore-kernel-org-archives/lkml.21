Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796306062;
	b=eWzVc6V/KsE/06QgF93AbCm3fdCSXyr6cqR7/xJRnm8OUu9cvLUSDyFprbSSI0Ibjyyw
	 bKCEFV/0gMjl0JEfl/Phew4AbRqA7JR3iJ0YXe4zrkgUWLOMvkNWzH9LgazxRzJswP8h2
	 B/kbJBRtIPo4OvKAfwCPuHQ6+dLuaVwiTpXOFxRqxSPpsTOlAuNN94dV28VLr/7AusmD5
	 5nIQG2Wss8Qw9Y7PqKuAVdjZBjv0+BZu2VYgBynuNkX9DJvsu35l+ikoKZXgUJaQsta0A
	 AjrYubB/tMkaXdjbKlVEPaf2DVQOwnerOQWlCS0essuSo+/XM8TPROW6RVFK23mc0Hg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sVDr588ih2i0Pgp+VPp/QpfbsOsXtGMqoQZdJqvOwK0=;
	b=K9sCTGI66MFvWh9pTcARCxN5d+GHioaCj8rNSL8mGLCOqFKXlHDFc3YNv3yjBH2TTybf
	 hF6ca5UJTmWRKV8SPzbxUVBvwYmSbwyaq9C04boQ1qsby9zUV86jmT2zBMsnZGcBScX8E
	 JRmYnnwrzBV97Js9yZMIwFzqz7TUK8d+ULx4F7/nHqNuo0XeD5JP5O/YrA1+6HHBtLUev
	 I+uqe2yjYLuMQeQ3jrNOfvJwC55EJDsUddUEhz3XI5Ip3uPlyLMPZMp+EqytS913NWlKR
	 5tzbSdznhzYRgIFUaSUBJ19sQo7GE3XHiY2eKlh9nZJRaIo0X/b+uEHIuSWDxsBBQ2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=eOx+EsXl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29F10606A330
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:54:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29F10606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=eOx+EsXl
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67db763cec7so14659852d50.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 05:54:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796306061; cv=none;
        d=google.com; s=arc-20260327;
        b=o9A5ugo11Ag6aROh4iRMnwMtQSXXG2noWKHK22xXGVE3d1NaWG6UKzVpzxnbZkU+BO
         EOjEKRBf5+gY/CbeoTLKbg1OY073pB8RP8BxImrMAKzluwc+wmxYMtoZYrIZQAWnWHTe
         em7f4FWQFykSS/jkMYtWB03V0oBzJfueBrNgaV/Wy/SJltGH2WyezdcNWRGhtKwq//vS
         4rVxUE+zXTOk3pXcoyDxnRJs0cEqbZWuztgeQiqHDRar6toS2n7SY67kK4faGmuByz5v
         z5ftxArddmxyEmsiV7TbnUv4T1iTzNruUHthZQmfz/P6pyQjK0oUfTVTNwL4BBefOXXv
         MRVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sVDr588ih2i0Pgp+VPp/QpfbsOsXtGMqoQZdJqvOwK0=;
        fh=Ak1kTg8e/gcwuQewCNxJTk56TXgN3ZrCmz8JQS6Nwwc=;
        b=ZBQV0yokvtKLtBanBROTmwVvumIBv0x4wvMaLWVPswz4jrXrDug1MJ+rHFtAsUthFb
         I8vgzhJzoif1o6DRmzpcAlxJje3qm8lxwGG7qc+XzFOUXziq6DBjN8XuBXoA4XgMUIOF
         Y37y2hH46PMqqN/KvhNla9mumiyO8911RcjXJEsapeC78mWTAfDExptOJueFe0XU2stn
         QHkB/pdmNWah8mGSw1SW/EM0QXJTR2O020/s39hs7//F8El5Lt55lGatVyyqSDD5B6ei
         GvnfoUckUnWy86edfIo4Y6SHaTpEceC1i+RJiKbxgUw95gsJSf49OWYW0z+SaUKVqKOM
         UF0g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796306061; x=1796910861; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sVDr588ih2i0Pgp+VPp/QpfbsOsXtGMqoQZdJqvOwK0=;
        b=eOx+EsXl35VEM5osuHK7cb0BK7oS/TLeEFlqj96JkM1avix0q/TkVSnkHJemAZCutV
         VNAnUtasku+peon/uLoHX2E1B1tH35xQg3O+Jm5xDCkM6ZOdsjYUoT5QEKiKOSlqrchg
         hZ9QQjbvOTcMOuqNjF4BgexYQc9Q1nnYL7/mE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306061; x=1796910861;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sVDr588ih2i0Pgp+VPp/QpfbsOsXtGMqoQZdJqvOwK0=;
        b=X6jwyI4nz4PqahdkqrIIXbxyB2MeyWMkKuRHj6NzIRln2PBnwqqupIhGoXugFBEhTG
         ut7cs4cWKEZcYd83+oaz2Ir81GN2wtll4NfoMMC6sjGKeaiZ4vMdTKcSFxzv4AHQknfN
         s/fP4I6ajRnluX8pulf5/DLSlZY6Wc5QZGHJy7v6aiX2MMCCmw67N4ke0zgkzX4kYbFn
         jUGtVavjfNgJNVDV2NAzXxtNIU1SzqX2WLOujggxljrZnRqhHLPWR2p/4cbvWR21bkeP
         H+ZhM3AwGx2ZEVIDe3YyPRz9h2UKNcZzis33zpCVBteArP2exIe7AYoT97vn0PhdC3XY
         94wQ==
X-Forwarded-Encrypted: i=1; AL+hErG88Zcu2D88KYPi7KCDHTov1BhG37xHnrp7lLRoXCufg+CrH2Pgl4pnPunnBbpCzBoYz9U7v9mbin2AMCw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/jNxGkUC4BR4cLEpnrixKrpybJ9MsZ8FF4ngAWEfWvb/QYjloa
	0EtOkEumruyTREUBkUJ+yVrGmDpA7yAWxhy9U7r5XFk50fVmiM84o0zk8wrR3gN8/xqW/414pAD
	qvK5rlRu5avUGQaLaNPa6oTTZdwFs3T1oNi5EZOfi
X-Gm-Gg: AZFdTZfzCl7NqTyhndnEkBDq40RfzvXqKGx63nvV3XBtzY9jaAM+Dt5Fm/OIEjBEhdT
	j7I4yN56YgkroNNd/HfAzPLMiIkQ4UtyJovafxWk18+dU4y9+G+hEWveOm9QHVGVsgNfBp+sN+f
	ET6jMlrjFUaVU0g6yZV/3OcJGk4kLmPU3FDmNiz+LnCoKmWTm2Je7z2vSawdl4Cm86/8QSC4blK
	Q5WWXuqTGMlK5o/bxgFRElbwPPnOs9bmqFr7YD2USpr41GFke7tk85KznSi4siS0F1nFsJ83mp1
	xrvEC1iw+aNxzbXkUqYvyqdlntAZpPB8jeIw+n42+K3vnTZ4vwNzZPyftQ3+mHR9aCX/wCFm1LV
	ZFpnIkkh2Y6aIUza45VP1zCLRbfTHud8qAv37Cg==
X-Received: by 2002:a05:690e:1388:b0:67c:1cf8:84fc with SMTP id
 956f58d0204a3-67df44f731dmr20038906d50.125.1796306061288; Thu, 03 Dec 2026
 05:54:21 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-kbug-l955-v1-1-54b0fdfb7a63@gmail.com>
In-Reply-To: <20261202-kbug-l955-v1-1-54b0fdfb7a63@gmail.com>
From: Chen-Yu Tsai <wenst@chromium.org>
Date: Thu, 3 Dec 2026 22:54:10 +0900
X-Gm-Features: Aa3M54oS2L8Chagf3Eq-0S0B9Btbjm3ntXk5djya_z3Y0XxMQ8wPgpX_tIg8rKg
Message-ID: <CAGXv+5FrSK8Mz9k-sL6xzm100Ets2Pcu4=8ZYVTsie8wjF+ZOA@mail.gmail.com>
Subject: Re: [PATCH] drm/gem-dma: Read vaddr before dropping the object reference
To: zzjas98@gmail.com
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Benjamin Gaignard <benjamin.gaignard@linaro.org>, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 12:09=E2=80=AFPM Zijie Zhao via B4 Relay
<devnull+zzjas98.gmail.com@kernel.org> wrote:
>
> From: Zijie Zhao <zzjas98@gmail.com>
>
> drm_gem_dma_get_unmapped_area() reads dma_obj->vaddr after
> drm_gem_object_put(), which may have dropped the last reference and
> freed the object. Read it before the put.
>
> Found by a static analysis tool.
>
> Fixes: 62a0d98a188c ("drm: allow to use mmuless SoC")
> Signed-off-by: Zijie Zhao <zzjas98@gmail.com>

Reviewed-by: Chen-Yu Tsai <wenst@chromium.org>
