Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798537434;
	b=yXumFllJhM0E+DmpxNSmhsv7czSyCVUIMgN1XewvLOSuH0+/42mYY03Ltcqr9jAuWOQz
	 vWOvl/YuELk6tyQOAvpIGTV+s7qNtBAGaZc1/PwPVpPFmXN3Hiivc0av3R5py3/+EDESu
	 TwBrLxAHNi9SyspQkqxSXf5pC6m1moaZ7JDpsjv+vajYlm2f6ZJU7UCN2leosURCED8Oi
	 g8RFXpbBQ3/ebHZRSCqsX2zC/E/duE+DWjI8xAPyVflMjfxW+h+FxaxcOdP6x20HMK+mW
	 /CZBFa31x16NaYzDBd85Xa+ZPKHxOD067WeA56yCr33D4WGu9bHdYJxGiyPixs3D+BA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798537434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=GciaHtX3U4JejQZrUf33PUyD4DnstWDvk8HrehELnZc=;
	b=ZBoZOQjk7J0cYTWnEtLFvgy5khcAUxvGmnGfvqGlIGX0MNNg+mpoTOvn/WagK8E5xBKk
	 qMFa5S00BYLpnOIQMB+IVSeHgxRhHE7YSPaTsj/rZwoVNBL8plnGYfI4EIG5DlxqemiQB
	 w4tATnTqQ2VNktCddxvhOBBTnpspvBP/jioilc2oAV/HzDaqNFuhBo4N9aMNCGzYVT5X/
	 pbfa4DPnY97QLQ76GSepef6udcQTpNZWVgPGRuo4tkGNPUKcF+BZeGrVBn+7cz0/rLm6W
	 FyK0S+gyEt3gQq3jdHSfRq/lgpDV4j5eye+KwZAdk/16rpi+Mf1p7ANtBrYkextWcCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SlR84J70;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 385A2606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 09:43:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 385A2606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SlR84J70
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd87fca09dso2831935e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 01:43:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798537432; cv=none;
        d=google.com; s=arc-20260327;
        b=YyGN8wvabBsuRJ1o/s6RSSnaYtU0znGSBTW7RqDES+U7N7lF2jpGzQ9Gz1uB2vl9DO
         wvZsvwkeHBzZqlgMrEhaExBTkezCvxgkSP8sTOiVpT7ezqM+vRwhSMbODBQ7PoyWuL+e
         /gyQ/0dkh9tYyonKhQyjfPYAy8T2Y+tK8ahLkBlepWQBFFXm7bXJh2UR8dpanySY09/T
         /6wEn+C/4J0HkCaqo3HfBhn3pR40/K2/f8CbDDqdLSdA2CBIcpJU5EinGxNs3q09F6ZC
         3Lhnx+72l00j0nDfRc5w+NcsrJ/Tf8JadnV32PnekvYiGI5AQvzaQ2pfm/cWNc2BfOmi
         Oj8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=GciaHtX3U4JejQZrUf33PUyD4DnstWDvk8HrehELnZc=;
        fh=FsmTU12ChpIV3eX7IXPL9vkkIUlLJ91v3wxsyr4/6wU=;
        b=Q3CJtNxEfVsOeW0JkK0+NhffYcTxoL1NKPVTZwe1AeHzTGalCHmOrAWmz2/80kzPDp
         3zFdpBdapwGGkaD49olshC68lbb4Seym3i5lyUIcALy3Ex+CJJM+EXTz1EA/VPbiupEQ
         Ed6JXRg7LRov7+3qqzGgawAPldKEJVuQ9jcY/kRa8OQeuFDYJVJK3/ezD1ovm5RAQA2y
         kBtM7gDE1dIoD/XamPSUmm3FgPq/XGV8yicnVmTyJ9x+DsT4uVj0hsejeFuYJ7U13QYf
         U2rYM2/F3eLnAIwSdQS+zwy9dz/j3k/1DWl7V67MdmOgNp+0teQ0rRaBhAgSvmiR77mh
         GBMQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798537432; x=1799142232; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GciaHtX3U4JejQZrUf33PUyD4DnstWDvk8HrehELnZc=;
        b=SlR84J70B8RNzccA5xa5JUUFdDf/ldfsf2XlqjBPM7T8q0+0ZxXeSY47+/NONoDQkq
         HPYAP9T/Ga57xarBJ3cEN10YCg80StoVD+AYEHfrGznhxDW0QDggWs2xOCfCa9vLVe4H
         H9d8XDXFGQE/gQ7fo8yNd3DcMs11tUPPBlIr5uiWy7lZ50YpO8dhlqJElNnVlstpUmid
         lfIkCIDgcy/FHKCJCqy95yDJwIn8T5P3fvnrHm7Vo5TxQcaKqRTgVBxrtbBxFiPPglSU
         h+UW0SFoxstReF8MRKpccI9wD5PJuclbUlvImYeXNuuLxNIS7IQuvKibgK5Y6nxcL+4t
         a5LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798537432; x=1799142232;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GciaHtX3U4JejQZrUf33PUyD4DnstWDvk8HrehELnZc=;
        b=BHBFjgEI1lFL+gHcS7Ak5SaL4QPYCPDhk9McNgk3SFqP1nOKT/71tmNZT9djuawmfW
         GeaGp7DUb+C3ReZFvyrzaqZQptzoPijcoYOW8ZMt/HdNPpeN0tIwbZR7NLts0iifKBZc
         ZrriQILqKFSboId2OxvZfueGPO7QOLunU8PKv+tF0lTRuTYn312wb0OoTvlY4Jz5PQJQ
         BeBY/kbUjGWE7i91UncEjoQGo4WHOA3pYU3Ye9WO+oSVjAV1GcsFT9mgx6VhiMgDqky3
         pTFwShqJcLmtvLle3CiCApGSW0y6Z6MkswvlXWkgLi4ug97AJb4fjzqzCgmuQS3gzByT
         kVcw==
X-Forwarded-Encrypted: i=1; AL+hErHZCcQo9MmNLsMi681hl9F0y7d9vRYCDoaS9W4n4/4nz1HpWtgfCwgL7WHNxOqvvDAP0IbwpvJDBW1MzkM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSgYx4nuV3fUIfnqG1k4aa2bcQ6Os7nGaSdANNf6C4hGQBc7L7
	lWNMj6he5Ag0BdJ+ITQjPK5bCGS8jFx+tiim2rngW9pXQrV5hI46WMpVfyn5Z13Rxi/7AEXTBEo
	n+uKVhsz2Fkvl1Yrx9C0D0J/7ad8DyJI=
X-Gm-Gg: AZFdTZcQvYRbdfdm8NZnIJMMscUUzyDIe+H5D/cb9vk2p3DWBR8mheOm8yeOrSF9i58
	UyLEvA3MqZNM3AwXlQwWnX+l/emP+EA758SS+sH2SQaA/G+3sJYcbb/TrOdc0jRS2dj9gLcaQzh
	8tKw5uHqnWDRzbfvsZQfJL9JThtx6/dP9X4WBSILZzxbXCk9vWqvl8iABii5nZRqCTTemf7JNT/
	0snKY9a2W5xeZT/msEGOHVzjOIHdPEd10CYh2RDFF3XLlJ46CE3YlyJsgfLe2Qd1o2cwIbz9o3L
	u9twPk1QLC5/EwVHd5D3hLLF7XNdXGOx4D1HVbr+1i7nhZmUvSpt1ONphV2Y98cDoc1T/IyUm7Z
	+PeLrpv3y7TufpgenX9Qtj/3P9a50qxUY2o+0uKcB1Ka8fGgJZqMfGatWD8o=
X-Received: by 2002:a05:600c:4930:b0:4bb:6c01:de9c with SMTP id
 5b1f17b1804b1-4bdcf89498fmr233808915e9.2.1798537432302; Tue, 29 Dec 2026
 01:43:52 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229051722.47042-1-ziyuzhang201@gmail.com> <fc514791-b868-4747-a27b-fac9c3079981@linux.microsoft.com>
In-Reply-To: <fc514791-b868-4747-a27b-fac9c3079981@linux.microsoft.com>
From: ziyu zhang <ziyuzhang201@gmail.com>
Date: Tue, 29 Dec 2026 17:43:40 +0800
X-Gm-Features: Aa3M54qGdJo1l1xE2IH6mb-lV4_BHP3opGGJIDkZM7OCFlxQnZVBO4d7lZdpxLw
Message-ID: <CACPoYJxcpki3Bo3hK-giQsDsVH9DsGcsgxxubk=x95zcVEMTCA@mail.gmail.com>
Subject: Re: [PATCH] Drivers: hv: vmbus: Avoid channel_mutex deadlock during
 GPADL teardown
To: Naman Jain <namjain@linux.microsoft.com>
Cc: Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
	Dexuan Cui <decui@microsoft.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	"K . Y . Srinivasan" <kys@microsoft.com>, linux-hyperv@vger.kernel.org, 
	linux-kernel@vger.kernel.org, baijiaju1990@gmail.com
Content-Type: text/plain; charset="UTF-8"

On Tue, 29 Dec 2026 at 17:32, Naman Jain <namjain@linux.microsoft.com> wrote:
>
>
>
> On 12/29/2026 10:47 AM, Ziyu Zhang wrote:
> > vmbus_disconnect_ring() holds channel_mutex while waiting for
> > CHANNELMSG_GPADL_TORNDOWN. If the host rescinds the channel instead,
> > vmbus_rescind_cleanup() must wake the waiter, but the rescind handler
> > first needs channel_mutex, resulting in a deadlock:
> >
> >    vmbus_disconnect_ring           vmbus_onoffer_rescind
> >    ---------------------           ---------------------
> >    mutex_lock(&channel_mutex)
> >    vmbus_close_internal()
> >      vmbus_teardown_gpadl()
> >        wait_for_completion(
> >            &info->waitevent)
> >                                    mutex_lock(&channel_mutex) /* blocks */
> >                                    ...
> >                                    vmbus_rescind_cleanup()    /* never */
> >
> > send_modifychannel_with_ack() already drops channel_mutex across its
> > wait on info->waitevent for the same reason.
> >
> > Add CHANNEL_CLOSING_STATE and set channel->state to it before sending
> > Drop channel_mutex around vmbus_teardown_gpadl(). Introduce
> > CHANNEL_CLOSING_STATE to prevent CPU reassignment and concurrent
> > sub-channel removal while the mutex is dropped. Wait for any
> > in-progress sub-channel rescind before finishing close, and use
> > complete_all() to allow repeated waits on rescind_event.
> >
> > Fixes: 192b2d78722f ("Drivers: hv: vmbus: Fix bugs in rescind handling")
> > Signed-off-by: Ziyu Zhang <ziyuzhang201@gmail.com>
>
> Hi,
> Please check [1] as this has similar fixes you are proposing here. You
> can also test this and share your feedback on the thread.
>
> [1]:
> https://lore.kernel.org/linux-hyperv/20261222125904.95118-1-ernis@linux.microsoft.com/
>
>
> Regards,
> Naman

Hi Naman,

Thanks for your review. I checked Erni's v2 series and see that patches
3 and 4 already address this exact deadlock as part of a much more
comprehensive fix.

Please drop my patch. I will take a closer look at Erni's patches and
share any feedback directly on that thread.

Regards,
Ziyu

>
