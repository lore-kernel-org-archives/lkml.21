Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796170618;
	b=q3EWl9+UnIPYm/Q2QOqhJMUU1MRx3YbY8XzzP0/CdIoTyzO53AfLJb0xZ6VEXaFPymKk
	 0sXVpAqwU7eq4wTtyN4wt0iGZFuqumo+Butrn0JSprQpJ515MCW9aHi45iONJfB8lqJAk
	 J8j4PVrFeohZksQlj/L4+rPMlsiF/bWzfSHcEZpQ9r7/QNKzWejsA1s6pQ5vYuHc0g+c4
	 dMrGmXfSttShSoFMUVGXJjbNlukp41B85EH0kOAdWT2nmkxMl2+VfvS0auN1WDtQiaLbU
	 8LvrssNq31lFHLDGCgpMdybMK0knUBghUaRUMybMeK7akco1eKKQH85vURd7lqRBtOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6byqvagRBmUQ54FvSJdHnr5eCN5h9TawSe7g131DaHQ=;
	b=fpubD/QKIJcDxTwlmEwvJNy5SjIxpuGNmQlEp14m9phu2fOfshEjeXvFvQBnvgYk2Z4N
	 juyR2w9X5/IdShJx05abaurpYYcV8CuBrfejSnIyRDzOWS+dlL/BEA3ZXUR+5rnhQSXPz
	 11Cae4Sb5sKysQwdbJs7RK51OOp7c4sopsexjDEwLHBYSZpz6dHYSNnTn4vTVob47U3kJ
	 956pfC6oxnOI41lAifItzoWM2eYfE/FxTA1WowBXPVMt0Ik8EXSx2Cq0DngSzazv8Mann
	 uGne2Y+p5RMDeba/II5EOxiFAx617KKd6D+AmaIzbs0D7wOOLMf+4a9oVN3pI5xrcjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EP99qlV6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3491606A320
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 00:16:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3491606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EP99qlV6
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so7004539a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 16:16:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796170617; cv=none;
        d=google.com; s=arc-20260327;
        b=dJC2s1F8exc9zMFR4BcIQTxFVk1lwtFRBmkAozJcOhTtmF1Ch3ArYTd0mVq+LAYiQq
         O/bX+t9j5629YyIq0X0IGDiW0Zq+QcTzMshTfHcZ5f+DlGryv7VSGfqnKMbNIiH7nrbF
         dqu6IXR8wp6qqAnwPam1HOUd6G7iZ5XV8EJ/8l6DuycGj8E0zVYfjBvTdqHIlNyW4osh
         8NXc2ubTQTkq2TwMIBx48h7voi2IaQmti785lzxjMT0YsqiW7+rWZd7YaiBxmfONKtLe
         pBlk+aHuX3l2mKcxz4hd0cX1PyWp0qQNoYQzfM3inIFyvlP0/YhLTyEklGiPTo1vKuw2
         U7ww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6byqvagRBmUQ54FvSJdHnr5eCN5h9TawSe7g131DaHQ=;
        fh=38SF0eYcm4Pty2QMO9Fk6c44m41EJxTi+l0zfSLwD0I=;
        b=YlKC/bgiGeSzH7vat6vZtbFHW/sRYjPC5oBVsgLc4ZN3QvnsjOzO3Hpk+SVxkf28Uq
         xX4nvMK13MdGzjJn/HsquPOSzBIfIJJ+6V/X6lPy11sBYc4KRjpzqzMNtF+s4rtKg+P7
         eMcPA+UWKQxRfvmeVesAGhmIz6FJGA8upie/vwcjs5Ggq/UZismnBxylTKbhfqrHdIUy
         zb6+ULnALsxWpIIle9mTIxIi5WuuSQuBXzoaPKS/7h0iYkd4rzBtaa53hlimsov7j04Q
         cUbw5KHY5dbvBEZciGWlNEEpd+d7ZuKr6+p85tVzmKv/Hv9I37feHDzbDtgFy+a0gicO
         KmEQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796170617; x=1796775417; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6byqvagRBmUQ54FvSJdHnr5eCN5h9TawSe7g131DaHQ=;
        b=EP99qlV6GbHKqGAZx2W1F/7ttpJj25xz971Xgrmq4sDILV4u9YMSuCBA71wcUZektK
         EFS1sRxtoLCs+touWoLjkgpfTvQYcGxteR2HFWwvj2UItrWXAgp+wxUVADF1BqcMJLbh
         l+mgk7glXXWy33+NjUGuOGbpEnFa/nRzepSw4Ou+5E+0uBFY1jZckvwwoemzTd43GQDr
         cxrx7QIkCpyQShfdrG5Aff9W5CJVuMJvRF8zm5UBgB7D71d9SMyBNzVwiYkE2GF0dcE4
         h0lS/vpcm82mvK1zTPdWkIQLHTDWlb77d/t5GELLNFAcXPoyzKWco2M6xEWPdw7Phnfd
         IzJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170617; x=1796775417;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6byqvagRBmUQ54FvSJdHnr5eCN5h9TawSe7g131DaHQ=;
        b=fVGXFf7MqDVx8Bu/mYc6YXp/WmMYPf5HmPfb7QcZIycGhUAGFjzo1EP6vN/UPpHwtM
         xlw67yjDDLCtN4W8TOevnAkT5YtsQtx32rRmhvhu1Q5e7P/cfnJy/nDgiERkSSDqP4Kp
         2k+HWrmwGcGe5KI08q0CtbfWdXcK7ADSFn+tNRiIuDoSFZhAC7X9sMojbQbaYkjqG6pr
         ISrHuudIqIJPn7nq+Sx71x953KYYUviiOowJ+giaDxppPYkrKjJP4RIA/lxY7+P5JF2G
         o/R76EJMzta8OxconmUnghC5syct4FeiwqPmcAKVCBKv51V76gj8YKQZcFxZ/amXMvm4
         pZUQ==
X-Forwarded-Encrypted: i=1; AL+hErETW3rB6UxJYdo6tELVAjov+StnWLKFDfwjBQZst1wwnIDd5T1P0I4lBZpfzKT29UtWp43HSnkzKvbhfsI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8VvyOBNjmECKi2FlotlWbsu9Ci5zPuqbfI4iUW4NbSUzZl0zam
	GCX/aPcN32atAwpBJg46gj+X0I217f21njHEY18A9wwbAFOci63zW8dP4AByHPm1Yo1yEU4vheW
	/VfFA6Ffh1USwgq2N0d6gRXy0XxcvZws=
X-Gm-Gg: AZFdTZc3XMhHgdh1k2ZrNvyjK2GqdrDj25apkidb/g+8vN+6Q53V5Pd8TKxQbE1VRmr
	m53qlLHVddWWKFhfTNBr2FjziIZYXyVDHQMeC+3zPsxD1rKYT4E2TO83kK8M1o2JUGaNUk3qO5r
	Hy798suZNbDMJHCcTq5XaIymlOeoC1d3a1n4tAPy9vW1A72tOg9rHt6Nx9U0h51aKF0DcpJxO88
	xy1qdcjYsSow/JxXsEYNpDKqQdWIZHURsWY01kPsGp4EYiR2XZ3pnqWMg+6uMxR25RRWGrP4NGX
	rav/PFDvd1eHQ2QZfvHPadEQPOMHO0UCjEJcEVako2xgc0EXEbcOzSz0xiV+ymnFEWpxBKke0z6
	ENQ2iHMiRWgpeoCSSk5LeTvjBup+Jzo6JWFPB0kHgMyQ/afHkL234Svqjk9OzhZzIqlWohPU=
X-Received: by 2002:a17:90b:248e:b0:3b5:29e:11a8 with SMTP id
 98e67ed59e1d1-3b5029e13e8mr17569984a91.8.1796170616620; Tue, 01 Dec 2026
 16:16:56 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179614798712.33165.6390246372882963885@gmail.com> <20261201225012.35ce8d72.michal.pecio@gmail.com>
In-Reply-To: <20261201225012.35ce8d72.michal.pecio@gmail.com>
From: Munique Feitoza <muniquefeitoz4@gmail.com>
Date: Tue, 1 Dec 2026 21:16:45 -0300
X-Gm-Features: Aa3M54rFzJsGlqjmFJ-2268pktHfXBR9tA0hEOSyUt2o1CfS6VjQvyCvnabyKzk
Message-ID: <CANA1Db=rrXS3gK0c9MnBFbJvDmYU1aEXV6HQ80+N852DjJh2Gw@mail.gmail.com>
Subject: Re: [PATCH] xhci: pci: Reset AMD 500-series (0x43ec) xHCI controller
 on resume
To: Michal Pecio <michal.pecio@gmail.com>
Cc: Mathias Nyman <mathias.nyman@intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Michal,

I tested commit 555040535119 ("usb: pci-quirks: always assert xHCI OS
ownership")
cherry-picked onto v7.4-rc1 on this AMD A520 system (0000:02:00.0, 1022:43e=
c).

After an s2idle suspend/resume cycle (rtcwake -m freeze -s 5), the controll=
er
resumed cleanly with no "xHC error in resume, USBSTS 0x411, Reinit" error.

So commit 555040535119 already resolves the root cause on 1022:43ec as well=
.
Please drop this patch. Thank you for pointing me to it!

Best regards,
Munique

On Tue, Dec 1, 2026 at 6:50=E2=80=AFPM Michal Pecio <michal.pecio@gmail.com=
> wrote:
>
> On Tue, 01 Dec 2026 14:59:47 -0300, Munique Feitoza wrote:
> > On an AMD A520 chipset USB 3.1 xHCI controller (1022:43ec, subsystem
> > 1b21:1142), resuming from s2idle fails Controller Restore State (CMD_CR=
S)
> > with USBSTS 0x411 (STS_SRE | STS_HALT), forcing a controller
> > reinitialization:
> >
> >   xhci_hcd 0000:02:00.0: xHC error in resume, USBSTS 0x411, Reinit
> >
> > Add XHCI_RESET_ON_RESUME for PCI_DEVICE_ID_AMD_500_SERIES_XHCI (0x43ec)
> > so xhci_resume() performs a clean host controller reset directly instea=
d
> > of failing CMD_CRS first.
>
> That makes little difference besides reducing log noise.
>
> Can we know that no such chip is able to resume properly and this
> change won't break systems which work?
>
> Please check if commit 555040535119 (in mainline since v7.4-rc4)
> solves this - it has fixed similar issues on other AMD chipsets.
>
> Regards,
> Michal
