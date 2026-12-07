Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668900;
	b=n7wy+b1nSY4WvNQqrfAuP+7gD7sekXYdiLrDfdLt83lHNacPJ33qPysInYZCGy6mLQns
	 6QC8BayZDObDP5iZq/N6j3sfBHfaejal32Hgmn1Ny9b7R1pb8S0asQ2HKA482T6C+x9bS
	 jatWPoeMe361CEFREcyXAvOT39GptkoVlhUQZmnuMCfb86Nf5bdkhOyYsl0z2nisEixxV
	 wmA9Tg6eWnfB0kHO833RhDZcfCsBdBpPlq0H003/SjsKkQX51mYGWPzrc9qTGovNkKBg2
	 onHG0phO7UIGLBZ5X4Bf/iDmUzHavTcnMxiJuAeEXlnNlz31vxlUPaOMi1hBNqCRHWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 To:Cc:Subject:From:X-Mailer:References:In-Reply-To;
	bh=B4y02iVM+5sTJd5vB3pcgE0ycsv7+tyfE9hz92as3qY=;
	b=fVa9PvpqzND0FCzjJFnKPr+ZTBVvAhyFvVMdX6dGthrPZGZUZ/GhF0Ifr96yqTMwDJ3e
	 uYk0OkOdpjRD/kbz38cgMsLNnvuryHh4+yX+/aFgtqtBl+HteFx42h7dSN0inCgM0TMGu
	 PsSUJQ0dshCJi028/FgnXboXD3yEFZU+XzlG9mthdOjcWxl7suCX/+ViSgKa2zdGmLQSt
	 x2E9fc0PMhSvuwZLV7Y/UmqdcOBej2roo1Tfk89nmPyXC8P+xy77PVZsW/CC1/V6+CAIF
	 fzAR+8BytbkR9XGY4Z4DyrTbZ3m3dr4YQocqhgjhzmLAFqniP2pwbNpwqKQyNEAEWwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=P9KoPiZk;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCCCD606A33C
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:41:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCCCD606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=P9KoPiZk
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b413997581so2181149a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:41:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796668899; x=1797273699; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=B4y02iVM+5sTJd5vB3pcgE0ycsv7+tyfE9hz92as3qY=;
        b=P9KoPiZkJXhlznhDOW0Kw8s5vfqF2BP0renQ97iPkH+ARA/1opvATzJNANPPwT68tO
         DV0P6StcxpVEwr4MdXPvc/yo99gi+/MIwvtIW34TNpQpcACCNokj5GouJ7PxSG2/QzO9
         w/xRw/VKxuSf2we6RArAMtV5LzW9pibygGZGq3vxb0CJIkL2VfhZFq4AteOxuVdjRYh1
         IHVOT0Dc6CUmAGpF+sDVKipYVBA4Qn6DjxzoTaBdIiT8P1UztjnUUf8HJCWf+VgGd/5R
         10XpLVylu/LUDKIMev42N6Iqr9ro1wv6BXXJkm0IHm/ARb7g9Qj5BFpEQiMEOuWJD52c
         6iBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668899; x=1797273699;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B4y02iVM+5sTJd5vB3pcgE0ycsv7+tyfE9hz92as3qY=;
        b=X4d2ljqPKxLI2kmSNDTQtbbnTi86zXMfal4v/AO3qh/0rkEDJZXPM9wbeOmWu59Vx4
         w9QPMInRZU8BsQ7enyyX/Zop6fYUzPTnLpV5m32jz9jk02nmtY79R19Y1nbBP9OERnZS
         9udGGAHh3qG73JG/yavRx4caPRam4H3NcNet70m5svvSyYTcU7/Vxh4pYLCBm6X/mxAO
         Hp14mJfNfdE7ItaNgv2XfKn/WwgzhOZgArphGztQPmNdOaKRhZCnKT3xsQJ9jZ4Ojsds
         0h2p5JeKjieAsA5fhgva6grVZhjutlHQOTiqcw1Pq1gFlsfHzswfWnHAS/C6VgMnbOta
         A7+A==
X-Forwarded-Encrypted: i=1; AL+hErEv5Nm9z6zspBQS5CgcZuvHP2OUj3SzS02w1CxMyB7rsNOQy7HERnojHHf8rBekMpC1Zu7Typk+kVc0zow=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJVOkYZy5f/il0ZSQ5w9zrads25T850hWwO6a7TR2dVqTWyPhG
	Ds6dnhATVbDwpgxyOhmnaJzyf3J3Zk0yVKhFedkuf39WyVX72UgfxVR8KVW4rAatNg==
X-Gm-Gg: AZFdTZcmsyXIOsuP92bl5ghMK2kS5XpIkk+cih+C6eDeDV3XYxbK5ORKkYI6v9EgYHA
	siMp8IeJt7AVZq0+blWjgk7WyHFOr3InT3OwvyLerBkZtbZHE/ELILniO5dZ02tZ0nqZT5WTdT6
	XJBS0OdZWln5NasLuJOqg9pLVo5gzi3p+2ZbyY7bQafHvuMc2/UvofC9/9h1bu7wMt0J/JvOLmz
	zLwOmRmGgVzO7scUiSyBUOqktKMwBuPKi+3RSw0FCAAkHtmc2nI+AfWiwy6I95k2c1lmzPVSP3M
	PPEUYsGoDa6E4P2N/W1DJV+AAMubuPxexOAzvLqk2tayOQaVJQnOgmQA+ACw7mNIcg2QQ/4SBCG
	Xw+AsmBHTga+6tWsSYd/47KIOtPpZlklqRyxwLcW3GDZXJCpXIBPqFw66JyFz+Rz5DAK4dw5sYW
	nZuvXBRuWramZLZe3Ra3VNlc6Ol4d37X8WHxkO2bWz6fhz0LQ2gmDB1sUadTY4aZO0Hwr3sNWws
	HnaqxURMH0Zn2ZhQLKBJ4C0oivn9da+5Bb4dZvpQG5z2DtqXEOWlBymgAfetEg64P3j/PlGrO/o
	IT0rE+fbfYyLRPRQQe+PhBY/DXDCOOfiWMssRzRiu5SYqLYrKaiCK99Q760/bL6E
X-Received: by 2002:a17:90b:560e:b0:3b0:a757:e372 with SMTP id 98e67ed59e1d1-3b5e068db22mr10289026a91.47.1796668898533;
        Mon, 07 Dec 2026 10:41:38 -0800 (PST)
Received: from localhost (33.79.127.34.bc.googleusercontent.com. [34.127.79.33])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bde0d4dsm406715a91.14.2026.12.07.10.41.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:41:37 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 10:41:35 -0800
Message-Id: <DNEPYWARLRC9.UNUN3Z0Y9OQD@google.com>
To: "Lukas Wunner" <lukas@wunner.de>, "David Matlack" <dmatlack@google.com>
Cc: <kexec@lists.infradead.org>, <linux-doc@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-mm@kvack.org>,
 <linux-pci@vger.kernel.org>, <linuxppc-dev@lists.ozlabs.org>, "Alexander
 Graf" <graf@amazon.com>, "Alex Williamson" <alex@shazbot.org>, "Bjorn
 Helgaas" <bhelgaas@google.com>, "Jason Gunthorpe" <jgg@nvidia.com>,
 "Jonathan Corbet" <corbet@lwn.net>, "Josh Hilke" <jrhilke@google.com>,
 "Mahesh J Salgaonkar" <mahesh@linux.ibm.com>, "Mike Rapoport"
 <rppt@kernel.org>, "Oliver O'Halloran" <oohall@gmail.com>, "Pasha Tatashin"
 <pasha.tatashin@soleen.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Samiullah Khawaja" <skhawaja@google.com>,
 "Shuah Khan" <skhan@linuxfoundation.org>, "Vipin Sharma"
 <vipinsh@google.com>
Subject: Re: [PATCH v2 01/17] PCI/DPC: Allocate the DPC save buffer during
 device setup
From: "David Matlack" <dmatlack@google.com>
X-Mailer: aerc 0.21.0
References: <20261106004218.604799-1-dmatlack@google.com>
 <20261106004218.604799-2-dmatlack@google.com> <axKnTqO7TXbMx43H@wunner.de>
 <DNCBFUE7MLMO.3UIPJ2Q4IDPXT@google.com> <axPPWzneNOTaBbiA@wunner.de>
In-Reply-To: <axPPWzneNOTaBbiA@wunner.de>

On Sat Dec 5, 2026 at 12:46 AM PST, Lukas Wunner wrote:
> On Fri, Dec 04, 2026 at 02:53:07PM -0800, David Matlack wrote:
>> My plan is to keep reserving DPC Control in pci_dpc_init()
>
> I'd be fine with that.  An alternative approach would be to allow
> multiple calls to pci_saved_caps_finalize() and have it reallocate
> the buffer if necessary.

I'd prefer to keep a single finalize. Eventually I'd like to fail
creating the pci_dev if allocating the saved state fails, so that no
code has to handle the saved state sometimes not being there. That's
much easier if every allocation happens early during device setup, and
allowing later finalizes would make it harder.

>> and have
>> pci_restore_dpc_state() skip the write unless the kernel owns DPC, via a
>> flag set in dpc_probe() and cleared in dpc_remove(). That keeps today's
>> behavior of restoring DPC Control only after the DPC service has bound
>> to the port.
>
> We've changed this cycle how the kernel decides whether to instantiate
> a DPC port service:  The check at the top of dpc_probe() is gone.
> There's now only a check in get_port_device_capability() and it's very
> small:
>
> 	if (pci_find_ext_capability(dev, PCI_EXT_CAP_ID_DPC) &&
> 	    host->native_dpc)
> 		services |=3D PCIE_PORT_SERVICE_DPC;
>
> So you don't need a new flag.  You can just check for "pdev->dpc_cap &&
> pci_find_host_bridge(pdev->bus)->native_dpc".
>
> Those changes are queued on the pci/aer branch:
>
> https://web.git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git/log/?h=3D=
aer

Nice, that's much simpler than a flag, thanks.

>> The one difference is that pci_save_state() would read DPC Control on
>> every port with a DPC capability, since saving reads every reserved
>> register. My understanding is that a read doesn't count as modifying the
>> capability, but I could gate the save on the same flag if you'd prefer.
>
> Either way is fine, but perhaps checking the flag is more consistent
> since you have to check it in pci_restore_state() as well.

At the end of the series, the saving becomes dead simple: one pass that
reads every reserved DWORD. I'd prefer to keep it that way without any
per-capability logic if possible.

But since native_dpc is set when the host bridge is created, before any
devices below it are enumerated, I think I can get the consistency you
want by applying the check at reservation time instead. pci_dpc_init()
would reserve DPC Control only if the host bridge has native_dpc set.
Then the register is neither saved nor restored on ports where firmware
kept control of DPC, and save and restore need no DPC-specific checks at
all.
