Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798059773;
	b=qJn8HKmnzMLdR4WhafclG1DOkqLaT0JpT5IC3ZaX+6GCDORk5XGGM5SIfOtxdqtFHgWg
	 Yf3FXOj0+vkdBNV0Z+oktllqi+wFHWQ7xnu/bCW4VBtYKlCOK5rEuFuSjvG4i8bUHuU3M
	 UE2+Xv0GFY2wAgvhq9XwHMYU7aYNuUpX2LgkmIBEgJv/GyEnBQIywcufn9UYe4zve2Uii
	 wkUzBStczaj7ztViAIzVdlswxyzIBJ2POGAIGqjL/k0+3eDWs9uwgguyMNPtuoQ2F+Cmp
	 kjSNoc1ZgvBab04MSHkG2NGQWRATzM4TSx96nC0w5Mk1nhxKNcFQM2CgMrgmO+HmUoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798059773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=edbJ/zIY/YtByRS7dpHXNcWhtEUhwjbyCj/dX/KZMnI=;
	b=wbUO3FTPWA+584hqtKKbNsMYjfytfakrYbEvuav3jaPWP7sADQsVgT2gFWARpbPVGq+N
	 dZlDxVUi824baRYoHdZ9ywM2DjVoldhlohVPs7KZAyF3wq7LTIX+B7vJhaUr3ia+EecH6
	 8zCjphezxPJWOGFtVqJ1QL6sMT3cCBx3LkpnMUsgBgR4+Wzy3MFadH5j5pauVZagnaWgt
	 /Oyak8tM+UvpKjf6+6yD/Mqv5b6z/uQVh09QI/z2d21oDexjhK2QICKo23sWHaAJ5qC7C
	 WKWEKPDixpTeL3Nx/vkKOz9cM3SbXKRJiIVDGiLpy3igc7N1tZ2CfvUaYerVitPzwWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KrtIWJdF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A273606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 21:02:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A273606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KrtIWJdF
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-86288992de5so1666476a34.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:02:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798059772; cv=none;
        d=google.com; s=arc-20260327;
        b=J5Dgcd2hQkMjCHtrjf4FGSwaExWrY/KAVa9r/GX/NJiaaOXvTKrNwNpJ0LEJlWDvNz
         gqBT5UKam8GLIf3uzUvF4DmR7GOqa7wMpl31olwigip1ai5oUxH57fU4pP739Byw3lp/
         eHT1P0MQeG1eXvuiOLvfYD5euYWv+IoqRKn8iBs16KiF9rIduttr4kJPutYvEvg2Lg4I
         qvnRWfbgsiSahrPgoden5ZTkGvQwWG/j4XUZe1I4O0IgoPlPHWGcyNGyN2ueRfKmWXbJ
         4vvqWRdCS8ZToxzCv1zPMiBoRJl6U2aOTckbqTWhd64MIxtse7qZa93KvC1m4NQKNM5e
         s0Sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=edbJ/zIY/YtByRS7dpHXNcWhtEUhwjbyCj/dX/KZMnI=;
        fh=DOLXw9p0hb/davZWvx/M/AFYTkr6KNpcLVgYmK2PwMY=;
        b=Qf77cd9/vO1dk5jdJxEVtSfcK9StbM7leMJRrI1LWDUt5ZEJfE2DT5COSTPU22uDi2
         vE9DwqfSiLXaVe7p0b6nvCeuPIjnMXY7D1sF12l3q7HRRgy6AbuETmlRQAhrgLLXzPGo
         t23uyEpdq0N3Dch69QCK33mpwpD6J+HUgS8NfqZzlLLnSch326yebbez3y5IUOgMbL/L
         XPQQrY7bIpuuHZPgEEHsV23qvEQZgP6Auo66NksWJhivchMBXfDvceqr8mLy8if6s+ui
         X0X3VaUg2AA8RIF2Zb/mVT+TEksJKSc7DShveLb97vBOIVNck8yZNF/I5r0qUMzhckcr
         vypQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798059772; x=1798664572; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=edbJ/zIY/YtByRS7dpHXNcWhtEUhwjbyCj/dX/KZMnI=;
        b=KrtIWJdFiN9DJIGjLNOIIR5DG5AMzIPszd7ajAm1J5uWmZgLCrv1YtFqPBMyLZT6IB
         yTrFZQlUdC296hng0PIucO6fTKOhXHhSvS1Vuk7wAzzg6/tm9Ql4iMylHtmVaOzVO8Cw
         LSIY5nA2V9Icr0mzpcWue0Gczi/S2cTIvUyMkqcxHqoy9QVzz0UT12Wy1l3+A7lUMpGq
         a8dhQmX2e8HFt9QWHVbJ65fLfFlYhTEWYPLOBRFTWzeFg2iZjVnMHoDYohvk8ce57vrH
         /JeENQRExVllarWHoF3xlA5qf9DFfldH6bzg80FcZakN83Og8ccGTESQyudUVXCMnUQh
         ASFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798059772; x=1798664572;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=edbJ/zIY/YtByRS7dpHXNcWhtEUhwjbyCj/dX/KZMnI=;
        b=nsrgAYJyf0pW3TaE7IhwuBCJUIhTfUwzOadlEkRqXEKef3b70yzfpCvxnASXS5dyhX
         AgEwsvpbPoX+qX9uKRsqvIg/TPXN6pvNV+5YfCTbW0rhJq48HRKT28pUxnoZ1twZW9av
         gNx6EErJp3pFu0ndNMqdBVB/VK6nYirMU1JkclvdEurxpbe422fEMkIo6ffWIgXiMvYM
         zKLsjD/guljBobp5BstEdoDDvl7Jii4TVG8GjZkcfrKHfM8Lz7VqiuKmmUyYkTR1702u
         GwLAjThB/sdrF+dYThTmRb1sNzPtx9JR93OvSpusADkU0c3IBS+spURMDcCvs0d9/eYv
         zO1Q==
X-Forwarded-Encrypted: i=1; AL+hErE1wOAFzNDabRIVde1NSkZs4ua1ijp/RuMPrFPseiqgztbkyaj9CqPbAf1qBZb66QbLDfeTvJWtW3xtmkM=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2CmgzV0cB1UOmXO6c174GHwKYnl/1/UupAEYg1wOvsMgaMHGK
	oJb7JQlg2twyKN8TnuJm4f2S5FuBtebufflHCjo5yEeYbBqi/KMzuMFXxJbcYjDeVBWlZWAFkq9
	7K5UCyKwBhusFOMlqdMTXZ7oJtvAjPMs=
X-Gm-Gg: AZFdTZdp7IXstXlbdgGkSXW70inPHGl/FkEmxgGT4vsvydRMubyAJH7ggqfrAM5o+nb
	gqKMlcb2TrI9e71pXUyN2kLbigQjuG8KyzlPK/fHM5T+FuiGW/KvAlM2TN31ul1ZAaCHDYJAbxZ
	Z7/mJ/Rsm0vctiVitMstHpptTkr8fXE6UOyGPTbmUGtbiyrpmbjuawYUl649AntYEK33ONV7Xy/
	zoD1agZAcT+AQNDfOhXjZ75+DPA52aZwQLHVyvZ1zuAs2rFxbT7F6rV66gphYJJMWBduTjc9SSJ
	n/rktkX4aeWsCdyD0JtQotqZDL3Qu4/tQViU2zPXq0qw+RuDvwYy3Sfd+tltChF0Q2sZQhPB7Kw
	SfUjcB/R9qb/z5eVxU+I0XuzLLDCgRleG5g4AZY9s+3a4ktuZCJj7T7nGgvEr
X-Received: by 2002:a05:6830:2304:b0:866:6de4:e98b with SMTP id
 46e09a7af769-8667b641f7cmr5133573a34.31.1798059772017; Wed, 23 Dec 2026
 13:02:52 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118-324f82bd41-slimbus-qcom-0@mail.sdu.edu.cn>
 <20261212105538.1061143-1-fabricioakio@gmail.com> <20261221133116.1013170-1-liguangshuo@mail.sdu.edu.cn>
In-Reply-To: <20261221133116.1013170-1-liguangshuo@mail.sdu.edu.cn>
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Wed, 23 Dec 2026 18:02:15 -0300
X-Gm-Features: Aa3M54pAoPm9PwtsEuGJgRsn6ABzccertgNtVOonjfiHJH5iaMpVQtB5lUMJgDg
Message-ID: <CANxzQdGH1rj4zJcEDrD3p9wLvYyjO12bOE50g9CeAXxcbMa9BQ@mail.gmail.com>
Subject: Re: [PATCH] slimbus: qcom-ngd-ctrl: Fix potential DMA buffer leaks on teardown
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: srini@kernel.org, gregkh@linuxfoundation.org, 
	bjorn.andersson@oss.qualcomm.com, linux-arm-msm@vger.kernel.org, 
	linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, dinghao.liu@sdu.edu.cn, guoshanqing@sdu.edu.cn
Content-Type: text/plain; charset="UTF-8"

Hi Guangshuo,

Thanks for the quick fix! I tested the same path that crashed before on
my Moto X4, an ADSP crash during playback, and now it works: the ADSP
recovers and sound plays again.

Tested-by: Fabricio Akio <fabricioakio@gmail.com>

Fabricio
