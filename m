Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797984228;
	b=C9UBljdCiNHh8x+aI4o7wGdIUXABlOXUSFsMpXApCGL+zhtbAHfHRy4x2XXoVhwahNnD
	 a/9QmXoK0huohr73LASeUK03QWFaKb8TZPiBEf2unv1ealHhCEVFAKHqbszCm2JDaz96a
	 IAh8y5Y3CEWims2gVchNB897ega2tcwYvJb+lB1itwh1sR8ueQLK2LOn2bKzsQGBt6iAr
	 hyzhcrOMqY5eKMB8wjwT6z8jSrXuwSsXO1Wk6ZGKtziA94dhDEtT1ubNqs3HwCUDrRTwv
	 HRVHrzY5GI1PNnhnFDIIczdu3UYhhch+dXqiwysP8pvkxZQ9M9xOaTKtAujK9vUcgjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797984228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=tVFt4MKtwDSuWwHZKW6ooi+cYUYzm3/XmnQppH3CETE=;
	b=An6juh0OCUjCUjYcyLDZ3VZ4kip9KaFVg8nedMsaoO3P0MEWTYx0b7Io9Najdvm45qOf
	 8HN6OsA+YpYZWi+WFQdpmreEYD5DQX44mpXkoB8tbFxJbJEBLuwuaPQCrRNcHqs5Y/kk/
	 3fc5dyv9ei6k2r0p57ZLhy1gWIT9wi7d2pg3UoBS1GTMdQ4u6qAbCNIUMILquhmFsLfxi
	 QfhY9/WI5JuqgkKBOJDKeXEE1a2T/5ad3qYofypxgD/n+ji3Zwr+yzBxhmspZpjL2v1Wi
	 GZtCbYSJgCEJExSOY/LcCnwKHryXyNxnBHERrEz+jcMHtTTHtQ9PQsoDidSYwvH0n2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Vs4C4PQV;
	arc=fail smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DD75606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 00:03:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DD75606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Vs4C4PQV
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1c9so21689a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:03:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797984227; cv=none;
        d=google.com; s=arc-20260327;
        b=LsgdAJNopGlpl/BAN7kWbdI0IrDpl+rZFlip7O6bE0XB1DYw+UQ0zAQrgrY6V6yxD9
         7ThrNoYZ+Jl+00MRWi3ej/6ir69vmhBk04ADd/Bc79JwNFBT2Cvn1XtgM0yQc81z31b9
         yNkU2rObk0WgykUppdlBtYBZ8fXJdZlBtgfezDfI4dFirEVpWHDKTqIlZlbzHAjA12Ss
         LfJv0CVq+EdkbCJvl375pq8NNdvJ87VI/Q66VxoLmx83vu9qRGkxgaUtqktMPKl0G0Wr
         JRPRGQ9RNKmkofq7doDFYTeF0Us4vPXcSil93lEJNA+ILDj6Ol+NdiDiwdeA0LjmB+ya
         J01w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=tVFt4MKtwDSuWwHZKW6ooi+cYUYzm3/XmnQppH3CETE=;
        fh=PG40M9wNJD9jSbDBGnt63kiPL6KQd91r1cR3mz/VDec=;
        b=oFb4KJJ1qaneyuxC8cy2KgaaTnavNCTp5eOSbOx1RBA40iEIqGjqrNjsvGO6EXMgeZ
         MPNRY9B/nDBm8Ksv0xTjYRQIwNTuiZLxkrR7NlClkVyM8tKkp0OY/Xj2PthhL1rrDV2+
         j14KuTQStYnYuZmqmxgDUMxCNk3GVIiMBvg2hf81iPCkNwioIapUWACvYfAXXDnEZwk+
         6JWHi7nIb4BbJ2MYW0lpQ6xanBl6KODe5McP3DqXheGYL5YBbwjwX5hllBaVfvTer1M9
         KZ5Vg+ngV53YvF7trf6NRSnfkh75MsGqRdu/mndJl4nipyY5XtU1sTIrHBMBRaBYp8yz
         sjVw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797984227; x=1798589027; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tVFt4MKtwDSuWwHZKW6ooi+cYUYzm3/XmnQppH3CETE=;
        b=Vs4C4PQVrM4FTRuwImooqpEmSq+o20P8RDqogmsfQloqLI8dVkU963efJFcC6TTbx+
         oNH641bdIJvHlWj+dN1/L9Ris8TkpXqShpg8BLQ36F48qh+c2lHGkeoq6ExK4MuRcUml
         8xcfqhXhKC/Vs9HubEHb66RbOJ1zixKqocI64Qt4HCCPmyiLXKR4xn5tY0nwGUwoqtMa
         uBfNYc+/Fbxyd4JZ2FDc15ENWj1n2IdqAwyXoqkxm9r0FKIXFyxKtoL3smrkvNQaqLkZ
         Xecb/GWXeZjSeKJC1CL4eJ/ahzXJ2uRMImSbLq8PzJQfIr2K9kcI1ANA0LsnUdtvx+WI
         xqvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797984227; x=1798589027;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tVFt4MKtwDSuWwHZKW6ooi+cYUYzm3/XmnQppH3CETE=;
        b=rVICqjCE/bJS5uv5mygCql4tomLzcUTMRNjDBlfTb3dUD60SgPaAGHyXOo622qlM6Q
         eZ+5K3tRySrZhedG6yxJ9iNj9HCId9A0pxnhBFtobyyNfzHI8BSOnJ6utH7GvN2S6xhZ
         t17XjJHBIaSK9vXDFyw7hgOpuxBSirN9EVXdvLnqOoeyVycYTB4ufq1UeRKshYf/Vnpq
         Z9yopcGDG8SB+rrQU4NoqocIizs5I7TprttoQyBTAomj0yf2QYsCmXwilhsN/Ml+dxkr
         lUzQOzb/maxRcRX7O1IQ0Fj79JR2dsdh956V6JcGHNyVIgbySLv9wQ9TVUfU2Zw8eMhM
         Eo3Q==
X-Forwarded-Encrypted: i=1; AL+hErHc3zcQ/MW32lLogcPWI8dz/g+hJoAmN4VddZkcNWlbDOxKgoyZ6Bj3+Etr6FFcw6npAIJ+i88TSIeqIlg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxH9DzforIKFJ1Xa/bRLCX/+Gb2Y8QGfGtbmUJlDYbKxQKW+0W
	2Gfg7WaLM8V9/X36Xj6JXfI78n8siIjcSNs0gTx53YHP/22vIteavZoQ5U8QWQF5Ft+x69JsfKt
	M4pVjDtvHh6HCI+e/jNxE9leGYZ6AnCANj4GdaKsL
X-Gm-Gg: AZFdTZdfwzCzwMHsIQgwupGQRcxmtGpk/3Y2snuYQSE2BYSJSacPTfa11ngzb5Xg7gI
	wjVpF5jMokfc8zZvTXdiNUhPiiho4trEfMBjGuWpDExL5hxkYuSFb1tgauYJZnSVxTYiNIdCPqt
	q1Vs2/IILM+lSQrMLGDf3USCLc5DiH91GbFSm4ZKznQCholA1FhF6i3MAijSVUS480KB/dwZJiH
	MNJZhHdv2eXklXOym42F2yuAXOHmghTL2glKuSRqLckfieQU7fYBJtrmotiyPeCM3IBCTmnZmJq
	lmJYCwVCvq/Sa5lnO8KxWywk1A8rspwzeMmtZunS7em9jfiS8YxJr5rbq5Gqv6djFV1VQGWtT4T
	xnNFLwyFrzb7LKWiZxVYsiJc+BxidFGMs5vyoU90WuYi2ZEspeqYmpn2lnw==
X-Received: by 2002:a05:6402:1ec8:b0:6ce:f23c:14c9 with SMTP id
 4fb4d7f45d1cf-6d2b2e317damr100142a12.18.1797984226222; Tue, 22 Dec 2026
 16:03:46 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222122110.689729-7-powenkao@google.com> <71ede451-993f-4bf2-8f5c-0abce0166ae5@web.de>
In-Reply-To: <71ede451-993f-4bf2-8f5c-0abce0166ae5@web.de>
From: Brian Kao <powenkao@google.com>
Date: Wed, 23 Dec 2026 08:03:34 +0800
X-Gm-Features: Aa3M54q1w5xaELrBtQbCE5wP4IsL1m74xSRPGOc2cmyVusl5CAYEbrdEg7KNi0k
Message-ID: <CA+=0d2bv+qLxydNrRU4bVhNfhJC1QVyg3k5a-=Uz41c4UbAceg@mail.gmail.com>
Subject: Re: [PATCH v2 6/9] scsi: ufs: core: Stop EH work during ufshcd_remove()
To: Markus Elfring <Markus.Elfring@web.de>
Cc: linux-scsi@vger.kernel.org, Alim Akhtar <alim.akhtar@samsung.com>, 
	Avri Altman <Avri.Altman@sandisk.com>, Bart Van Assche <bvanassche@acm.org>, 
	Bean Huo <beanhuo@micron.com>, Can Guo <can.guo@oss.qualcomm.com>, 
	Chanwoo Lee <cw9316.lee@samsung.com>, Hyeoncheol Jeong <hyenc.jeong@samsung.com>, 
	James Bottomley <James.Bottomley@hansenpartnership.com>, John Garry <john.garry@linux.dev>, 
	"Martin K. Petersen" <mkp@kernel.org>, Peter Wang <peter.wang@mediatek.com>, 
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, Randall Huang <huangrandall@google.com>, 
	Stanley Chu <stanley.chu@mediatek.com>, Stanley Jhu <stanleyjhu@google.com>, 
	Konstantin Vyshetsky <vkon@google.com>, stable@vger.kernel.org, 
	LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Tue, 22 Dec 2026 13:52:44 +0100, Markus Elfring wrote:
> Under which circumstances would you become interested to apply a macro call
> like "scoped_guard(spinlock_irq, &hba->host->host_lock)"?

Patch 6 carries Cc: stable@vger.kernel.org # v5.12+, whereas
scoped_guard() was added in v6.5, so avoiding it keeps v5.15 and v6.1
LTS backports clean. Does keeping plain spin_lock_irq()/spin_unlock_irq()
here look appropriate to you?
