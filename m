Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796380247;
	b=J8GP2PnWxFzNxawUlFeE9jkTBu/4fbPmdpFolCjgg9FNfAMSVuE/V6zzcz+NhuC3TIms
	 jDRzYKAIQpulCRtB3XGn9Sdh+VO/mDlasY9Vozdp5gQmanxLNhQcKB9U6TcRpY87y/p6h
	 kD3c3ted/HFvh7sDbHTITgJknVlBtF2wizBw9Iq9Up78WS/CY/67MqyfL9AYtGF6v734Y
	 gGWIrynVt/jK5IsBo+SEn+07++OmgM1oIWH7jxgMUQmnb2QEuMUoPmAWH8uaKcOSeiAD8
	 9R5YDWkwqXNe3mJ0J76UZ6I25imMYDYc8HTfEIkx9EOkPG5UlRE6bSSf4OBpArKTMqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=ZkqTDjEnZXtoniVOlvnUdI70P1kifhMUdHrWziNZLiA=;
	b=sFNbR/zUQKSKHVj0cJz1FPqp9fpSsLWT8RcqH/tVsryQihWvAVSL/D584Tm6K3mxa5zv
	 2BlM9poY3h/whN1x00j8yX16REZnjkNMhEIVdzX+7v4hAf/BWkWgD5sGLEnW35S3IAl42
	 ndyfAdtHX6mDxI1ef+zoG5dU4o+Lmhs3dViQ7l+M1kjpbdkqaKSpDzVQ0Tm1wYBN5jg3/
	 fE7CrlFn+JhuhtOxvz055+6T7G34AsN/yI78dX9OzOin4dnYGnZqr6EbBUd9uibMzaSSf
	 g31K0RjYebcuo+0WSgOgOA0k3IrqCvWDWg4BBAYOisW/kkywAmiTz+0BpTskPoIpBxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=exein.io;
	spf=pass smtp.mailfrom=exein.io;
	dkim=pass header.d=exein.io header.i=@exein.io header.a=rsa-sha256 header.s=google header.b=Txpd2N7M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8719606A330
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 10:30:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8719606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=exein.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=exein.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=exein.io header.i=@exein.io header.a=rsa-sha256 header.s=google header.b=Txpd2N7M
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so1120704a12.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 02:30:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796380245; cv=none;
        d=google.com; s=arc-20260327;
        b=itwJ7HlFWYLX8IuUaBGlkTekjgP2vYxt4UhtCtcn/1D/hdpxXcMUld92MnSA7M8tVQ
         jDUz2HhYixqjlZY19sz+ZiCzr4bYMR69RQpD9yTJNp8loD/OHBUQPb0iOMNCqh320xw2
         pBtQVYheheilqjf5SmgxWgXTcWV6OScHNO/hh70/PrfTzKxeK7b88Xj+THJPHy2bXDy0
         dAY4eFHH6XZJc5bUYo2LmRhLGwyHn8Ml++AvUERhiW4SEoSIn8OhnVNqqQOmzmgfdmbK
         SKIjuNhdkiEySXdqYNyZ7tah1zU7Gy6z2V3lizmUSzT4aD9HYfzrUt31EL6BfpC6UFrv
         FPJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ZkqTDjEnZXtoniVOlvnUdI70P1kifhMUdHrWziNZLiA=;
        fh=sj1SwtMJEJIBNNf8HfaKKsQke8Rquj5LR56wynzIYGE=;
        b=IMBsNpQ4q0gdfm+dP7ieTm8hEVWM+zBKMWMuypDTjM4XJQHRRyzk/zNfoad/cu1vuT
         pPdDhbOTksGauZrpIIscRF4V69hSRwMjccvnB4ndBqi/ezGM3Fxktn45pX2YOAhcdhy4
         cCwxPpcajq1Tu9RJsNU5NTmpLKrkKirVxTJsdeQHETGgAWId8YD2p/ePIMp6WplcCsog
         kKdz5pdRRGC2zHTtIaWRVFjRqmtfWEfAWXDdOsl2x1WJ0dz5HyMJii3wDval/ZjXveVQ
         LXHg7fJrq37n5vFhjWYYFVSeczUbNZOEaLmPyF6YVunijZ81cdgVjfywV0LWNCIaH+R7
         aU/w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=exein.io; s=google; t=1796380245; x=1796985045; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZkqTDjEnZXtoniVOlvnUdI70P1kifhMUdHrWziNZLiA=;
        b=Txpd2N7MJPkv0xQeIB8f4czpTNO150PRMHsTN5zB9fDzgucsa5qKHMrlgIdSISG7KH
         iDaUW/s8C0tGMcgRlzhVisDl0OfPE9wBn1HWo+7pQAXJ+TFfY7n0RZ5BYb6je8kMYLko
         +WkKcqPQLfYRR1VmW21gqh5UEpOUKlgi73qcQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380245; x=1796985045;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZkqTDjEnZXtoniVOlvnUdI70P1kifhMUdHrWziNZLiA=;
        b=djgc+SpJ1FL+uwGgJsW3Wd/bMZwC7QiRB3MIp79E63Gr9fsmgTx7Y4giY6H/2TNhe2
         Kl/AJKJl/qOl5SIUyouHOY6M75FjEwIdVVEZ7dkvrtVRl5JSnANo+wlKwXe52LAjsqKq
         iz3KsLnyG9bUDI68d7JsvAEbkt8b9LQCUK/fAydliK9poLWc5n8GT8UlrucAovYBLS/m
         YOiuSOkmM6M77YZldNmSfEvlJLtOUWssxNNbb/Y692yhm3zT6i3mxCZCXLYH3/THnYrG
         4laVgbyHGhwcJEdQUWnsGYwgrbE960+5R9XzF7cL/ckd79UwAgIrBCw9VpXwe4B73qeC
         QYiA==
X-Gm-Message-State: APuU4Z+mfPnWc/NaBUFTSkoyRYk5cGR6ptPM6lLRRBQHHuucFCNLh8Xv
	w+WJBoKe+gvGoQGfmZX1wZLUly+PrZPoF5BXAjezfke2kh2FFhDeC9fUHdWmR+J4JnFOuETEdzK
	963rDTwtUbHQt1Y2EmOVBrKp9ODiWcpj+mW+8MjH1Dw==
X-Gm-Gg: AZFdTZe7OaqzO9WNVxw54KsX/+n45rhq8CXz525w+6+Ud6AufDNWLuZfqcb0TP+Y8bJ
	3qbf+6e1+hkDKC/yVQe1bMgTEKPJ9hPtWyBAHLobcsM2f/yLPuy8kaVAA4FteTZiN8LxCqbSGO5
	ObabrAU4m3eFcXRTwmb7heSe5mk69Myjnytu5sTP86osg5MDx39Nuv+RRzpSd8qlgtI4H2nAJnO
	7gVLEWgynWGdkps+jPEg2m8OmtTN3N4MuUwDWaX5H5bhuGc/zZ9fR0UfOLNyYgifx5cXWR42lz9
	vepHENpLiZzmuVuJc4E90+ilFmrD6Fzx/IRpntFSPH3WOXeYqhOPR/2r3yFi2L6/lI3GJuYB8qf
	CCQs0axpD8pEoNNtKC51+7YLCmqaPmC+XAz5J08IOlR3oh3wZ3c6sLpAmtNwMT7qtd8r9lHu9W9
	TuavC2orjy4pI++YCgu1ZCgi5NIvRiyAneyJJKiTU8GR8SNG0I5vJXd6iZ2hnJ6jairQT1KUs0x
	uYxwEZrEQ==
X-Received: by 2002:a05:6402:4441:b0:6ba:139c:47b2 with SMTP id
 4fb4d7f45d1cf-6bcc11418b0mr1035877a12.25.1796380245078; Fri, 04 Dec 2026
 02:30:45 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124-fastauto-v1-1-32ec8da5af04@exein.io> <20261128004417-GKB27669@kernel.org>
In-Reply-To: <20261128004417-GKB27669@kernel.org>
From: Thomas Roos <thomas@exein.io>
Date: Fri, 4 Dec 2026 11:30:34 +0100
X-Gm-Features: Aa3M54qJfB9efG0aMrxuhMaFfScR7rSbZ5zUCCzpGxskQhk-kIcXe9cxP3X1zV8
Message-ID: <CAPgnmdx7hmLp7pQXGBZpivEdpCkYvVEjoz6dusnO-7V7NYWm5A@mail.gmail.com>
Subject: Re: [PATCH] scsi: ufs: spacemit: k3: change to FASTAUTO before the
 FAST power mode
To: Yixun Lan <dlan@kernel.org>
Cc: linux-kernel@vger.kernel.org, "Martin K. Petersen" <mkp@kernel.org>, 
	Avri Altman <avri.altman@sandisk.com>, Aurelien Jarno <aurelien@aurel32.net>, 
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, linux-scsi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

(Resending as plain text, the lists rejected the HTML version. Sorry for
the duplicate.)

Hi Yixun,

On Sat, Nov 28, 2026, Yixun Lan wrote:
> I actually do get report of this issue on YMTC UFS chip, but haven't seen
> problem with Kingston UFS chip

Good to know, that matches what I see. I only have the YMTC part here, so
I can't tell whether the FASTAUTO step is harmless on other devices.

> Vendor provide similar patch for this, but I'm rather skeptical on it
> as a proper fix and ask them to clarify with IP/UFS chip vendor..

Fair enough. I'd be glad to hear what they say. Could you keep me on Cc,
or forward their explanation? If it turns out to be a PHY setting rather
than the sequence, I'm happy to test that instead.

> FYI, I'd expect to see basic UFS patch merged first, then we can address
> this issue separately. Besides, I do have several boards on hand, but none
> of them shipped with YMTC UFS, so need someone to help reviewing and
> testing the patch.

Agreed. I can test anything on the CoM260 IFX with the YMTC
YMUS8B5TH1A1C1, both your series and later versions of this patch.

> I'd prefer it iterated as a separate patch on top of mine, thanks

OK, I'll keep it separate and rebase it on top of your series.

> Just curious, is "HS-G1 rate A" mode stable without this patch?
> or any specific change needed to change to this mode?

No. I re-tested today with plain v8 on 7.3.4, without this patch, and
limited the mode by editing the UFS_SPACEMIT_K3_LIMIT_* defines in
ufs-spacemit.h:

  HS-G3B x2 (default): link lost, PA_ERR 0x80000001 and DL_ERR
                       0x80004000/0x80001800/0x80005800 in a storm
  HS-G1A x2: link lost, DL_ERR 0x80000002/0x80000001/0x80002000,
                       PA_ERR 0x80000010
  HS-G1A x1: same as G1A x2

In all three cases the error handler does not recover the link and the
rootfs on UFS is never found. My statement in the commit message that
HS-G1A works came from an early bring-up with additional driver changes;
it does not hold for plain v8, and I'll fix the commit message in v2.

With this patch on top of v8 the link runs at HS-G3B x2 FAST with no UFS
errors, raw sequential reads at about 1 GiB/s, and a 256 MiB write and
read-back matches.

For what it's worth, the SpacemiT U-Boot on this board already brings the
link to HS-G3B x2 FAST before Linux starts, so the device itself is fine
at that mode.

Thanks,
Thomas
