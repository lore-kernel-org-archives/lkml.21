Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797540924;
	b=ZCkialtpSBnK7D/xTRQWhOpcl7TniKMkylvGt1rjOEAKMuTLldGvpMK4AfyzZ/e/aUNN
	 LOcR7bvHouVIzuR/l8w2wQh4oXCXshZLw/ThnLKR10JL+bGQp54qY1dpBveylRC0Fq4an
	 hTzvJBSv7hSF7kjHf8/loY5wHIfF7IYai+Jxbh2fMjt8MKg51kxKLTweNBUkS3rRWeVvH
	 nLVO076nED4SKP3NLgm4P2FXjif/b2V1D33+mBDWJNnM1rTURgpafSsqTuGiLE6Iennfv
	 PwB+f0gfO1uET5eYF0Pr3TLAZh9kx38hXoJdf5Gs7PTHy3x8DebVBFkstKVWehGZEWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iLgy1dRfzZyLPdEXhJpVgcvkUbnagS3SfmS/YziblA0=;
	b=G+J5e2YU6Tl5MfvxLIcTBs1Lv8q7rX8axKJbVmp0463eUFsOPoY7OV+S+e+Ug3hGmxOS
	 u/69tHSCAyplCTip9oD7VNDuDKTdJHkQLOH6pfs7crGHGu8VrnV2o3KXRKCpcd9G8ZrOo
	 fgZqvVKV1QBHoSB8hyoBiItCm2RWr5PAfgImqAcd72CgzOR0ZYdix6Z9vJwipna+megnw
	 hTPUwmhen8KPxTVO1rO/3D4S1q4tEXHtHuMweu9ZagxVhwU7UNDwv2NmK6fYLxeMrIi5G
	 HXx7sBa1POn1U/RDjBrDUGcHvsz8Ni80BArxCZJSbhBMpgSt5DLpy/DMOYOcMlK+Xqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="BmWvp/lh";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39219606A332
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 20:55:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39219606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BmWvp/lh
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67db3a48dc6so1127809d50.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:55:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797540922; cv=none;
        d=google.com; s=arc-20260327;
        b=eabu0iJ+fTjJUyLBtXibn1BPPFnF7+4KikrP14QL4fkrdJRhjGeaeDBby9iP8cYkgm
         2gEa5vlJKBFsO0Yoi8tHna5bSQ+J1NViY9X64rBRzEPx4gN8/e2XJ+YcsI753S50CfJ5
         KmyraBcthfyRATe6Rs2NabEwso+iGVcHu/3DhwvCtWjWsFDi/6WNQhIt5oQsziwzjbyi
         exEJjPaBmvsmD9YvPQvneSI0irDUSEpjlcWoNHYBMRwEkvvtrgU6lnMIVZJ4NXSRyanE
         jE+jO4YQdGx5N+HP3UI4U+YQlAKWN/6eXBXbSUNcUc+vCl9lRONTD2KfkksqQiXN5O0L
         UHiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iLgy1dRfzZyLPdEXhJpVgcvkUbnagS3SfmS/YziblA0=;
        fh=7d/LpETDYmzvUr0wF61Pgyik0FyEniSg3WxCctY8bBM=;
        b=bKz2SUuH0xsX6/PZg5EtwWxxI9LM2ezRXrZM9TD94jfw9mLtcBI0OcVJyEyBu6RXaK
         zfphXEbpCBsXxIi8IwrmeZt6FZtjbLkAroGMlTU2ksGCf/tL87UcqBHRG/RNhRHbnznL
         oj2xNRIyHmiNcxRvMzXBETG880MLprTKt0nSSSV3Df90CxpUvz6TJcpb2F3mSPwyWrK5
         /ScYrpzP3z8gXxWNqTrm4AQn1yveXMhhjTZ/b+HH/5wfJCpXs8kuMy5zjWQqxYApXEh5
         TSszdllrbV7eYdZg+NEMFuSEVwxBhP101sHzAEvZca15Z6owN3HKvAJn1IJkQH/1/8JF
         72gQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797540922; x=1798145722; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iLgy1dRfzZyLPdEXhJpVgcvkUbnagS3SfmS/YziblA0=;
        b=BmWvp/lhXyovusqzi0NI9+F1PdUwKhGNpWWnK2M62oYoh/AqZS5Bj+2RTPRm91vSws
         d4Py5Gu1ohiPXB7y/UTW+dT9AB2uNz5UL96FRcBtLSQrGfePMQzKGBzw11i9dLtx14ZZ
         i69caT7WvXk+beTnIF6RpnWcjhH7wujDsBZldZpH9YdTiw3iMD2m/Epl6goPYNlw7mMM
         Gwv72IsTwse19zhaMo1YBxB3B1XUjlVikEMmpgKLaZW7C5cCIH/40KJ4KAv+eWqFYDwB
         sJEdIIW3vfgDZaJXcg88C9C5sZSbnH7dFmag2yVj+dZ/0B8S4Ml/yXdzj3nnRKKWEvlC
         heyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797540922; x=1798145722;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iLgy1dRfzZyLPdEXhJpVgcvkUbnagS3SfmS/YziblA0=;
        b=u2fKwlbRhrayQ1uGnvOki7sdRAKhc32fg+igavnqkQjf8un+mGPcvZoQC9tj0xipXF
         Z20UtuyN7QpWU21NLRIg45+XDYAQ2LNjUW4i2SLiTD2D7uzw+yFgZdbpCiMPagdZhvCZ
         +lRAw2kgJ1zcIpftUdzYQg0vlhOuR4XdK4pjQcN12B00b/Mbj2Job/aGCe3+R1RuonYT
         xuMxmnxfCkf8cDgbT788hg/Gm/X8WrQDc97HDBxs3cbJKhGp8Zjp3VaIoiWK8Oz574Lm
         GXQpNzU8dEPz3vuNX0Id/yjw7qvR/3M4xAdDdLfyTu0PBnW37JhN9LGO02KQwhLYYMwl
         LDVg==
X-Forwarded-Encrypted: i=1; AL+hErFDPJSKcuvxlyKwxarozCVMCtB9/D9rrFDlVnvH7yT7ngFMmb6bRtNphQ7+MmBLzXRLIqF2HtuNgqA0xB4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxk7YnhJDDGL37EjGfeo0fDUbpFrqP1t/Smedt+PQyJ8A/yGCF
	3qpuZH0QQn7JmYVJIvj359qFd5uAzwdEDMlxD5uyqDgZaMPOWiei2LJuW8jstJrkOcPe3FIMzZ+
	CNGUag9qWzPYh8dlytPdfjy8jNXEWKLY=
X-Gm-Gg: AZFdTZcEgUT0ZUT1lI6TaUv+ElTmqUVzwF31aZkgNJq5QYm6Fj/HH7JYuMPi1OQVs9s
	sj6PiqzD5lNr3bKavPrEwZPnIVJNxL3wueWEB/r69r8xeizUfzbhm6b/7ZrR33/qoCaMapxxFfA
	SpbW9SU9NuNppsL9tHf7zYyqlUMdB2sN7RWOZM/6T8UsyBc/J/bN7N6q25wtcQMjTxq2pOsCtZx
	ph1bGW63gctolZHfjoyQ+J/040NT8+4wBspB3EzIU8jMlbnP+Kc2VuAekEopiFyWL0uHx0N5JkP
	51G+IHzRi4B/35+8R1jfl8f1aAGdRxIrudpFlgQuXlxS+n0QQD7U03/h1UQZnx5qLaYAS1Byhyg
	fHsZe9Ct/+npJCUEPZ2RoylybN/QN3uRfcNM91TM/7KFeq8L9chdCyfyqUDIK66w5saUiKC5hTG
	kHvetbPGSgctHYUt7Gf8ErJLTntKkKA9jHJKxtcmS0TWKeNW4YqpAkvtPNryH7tg99yQLq0rpAQ
	fs0cXqj
X-Received: by 2002:a05:690e:4199:b0:680:c94e:c2d9 with SMTP id
 956f58d0204a3-680c94ecc09mr412450d50.26.1797540922576; Thu, 17 Dec 2026
 12:55:22 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-fix_hfp_0a2a-v1-1-c9462f4592d7@oss.qualcomm.com>
 <24b3c354-8d55-4d8d-98e3-1ce91e572f55@redhat.com> <CABBYNZKUhAXdLTjNWDGbdAo43nD5=c_s+8HQ56LjRxoE_L-nxw@mail.gmail.com>
 <6b5ebc6a-9aec-4cb3-a797-d332bec6343d@redhat.com> <90d678e0-c07a-4080-9bdc-c6ce3cf2e97e@redhat.com>
In-Reply-To: <90d678e0-c07a-4080-9bdc-c6ce3cf2e97e@redhat.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Thu, 17 Dec 2026 15:55:10 -0500
X-Gm-Features: Aa3M54rJ4yaYXjSvqjYuqSp2RZt2Bk1mgfQDJGW2NhefCtvteQqFFUTs-XfTlvY
Message-ID: <CABBYNZL7cPwFFrf2EMRpswTrKOzHwL8gn9+EmUVz1TGYxGUZQQ@mail.gmail.com>
Subject: Re: [PATCH] Bluetooth: btusb: Fix broken HFP over HCI data path for
 Intel 8087:0a2a
To: Paolo Abeni <pabeni@redhat.com>
Cc: Zijun Hu <zijun_hu@icloud.com>, Zijun Hu <zijun.hu@oss.qualcomm.com>, 
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>, linux-bluetooth@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	Marcel Holtmann <marcel@holtmann.org>, regressions@lists.linux.dev, 
	Kiran K <kiran.k@intel.com>, Adam Reeve <adreeve@gmail.com>, Jakub Kicinski <kuba@kernel.org>, 
	Willem de Bruijn <willemb@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Paolo,

On Thu, Dec 17, 2026 at 2:21=E2=80=AFPM Paolo Abeni <pabeni@redhat.com> wro=
te:
>
> On 12/17/26 20:01, Paolo Abeni wrote:
> > On 12/17/26 19:43, Luiz Augusto von Dentz wrote:
> >> Hi Paolo,
> >>
> >> On Thu, Dec 17, 2026 at 1:37=E2=80=AFPM Paolo Abeni <pabeni@redhat.com=
> wrote:
> >>>
> >>> Hi Luiz,
> >>>
> >>> On 12/16/26 03:31, Zijun Hu wrote:
> >>>> Broken HFP over HCI data path is also reported for the Intel btusb
> >>>> controller 8087:0a2a
> >>>>
> >>>> Core spec requires [Input|Output]_Transport_Unit_Size of
> >>>> HCI_Enhanced_Setup_Synchronous_Connection to be 0 for HCI data path,
> >>>> but this controller rejects 0 with "Invalid HCI Command Parameters".
> >>>>
> >>>> Fix by setting HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE for this
> >>>> controller.
> >>>>
> >>>> Fixes: 3efdadae3a25 ("Bluetooth: hci_conn: Fix SCO/eSCO Transport_Un=
it_Size for HCI data path")
> >>>> Cc: stable@vger.kernel.org
> >>>> Cc: regressions@lists.linux.dev
> >>>> Cc: Kiran K <kiran.k@intel.com>
> >>>> Reported-by: Adam Reeve <adreeve@gmail.com>
> >>>> Closes: https://lore.kernel.org/all/20261216005717.114512-1-adreeve@=
gmail.com/
> >>>> Closes: https://bugzilla.redhat.com/show_bug.cgi?id=3D2596766
> >>>> Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
> >>> This fixes one of the few known 7.4 regressions. Since we are closing=
 the net-rc8 PR
> >>> right now, do you have any objections if we pick the fix directly in =
the net tree,
> >>> with your ack?
> >>
> >> Ack, please go ahead and pick this one. I assume the one from the
> >> Fixes tag has also been merged for 7.4, right?
> > BTW the fix does not apply cleanly to net, because we don't have:
> >
> >      { USB_DEVICE(0x8087, 0x0a2b), .driver_info =3D BTUSB_INTEL_COMBINE=
D |
> >                           BTUSB_BROKEN_HCI_TU_SIZE },
> > //                                          this ^^^^
> >      { USB_DEVICE(0x8087, 0x0aa7), .driver_info =3D BTUSB_INTEL_COMBINE=
D |
> >                               BTUSB_BROKEN_HCI_TU_SIZE |
> > //                         and this ^^^
> >
> > are that somewhat related fixes or we can ignore?
> ah it looks like it depends (builds fails otherwise) on:
>
> https://lore.kernel.org/all/20261213-fix_hfp-v2-0-2c796cdbe391@oss.qualco=
mm.com/
>
> I guess we would need a small PR with all the tree patches, directly pick=
 them
> all, or eventually accept the regression.

Yeah, it needs 8ea8d85924c3 ("Bluetooth: btusb: Fix broken HFP over
HCI data path for Intel controllers"), it looks like that we missed it
as a Fixes tag, anyway I would carry both since there are 3 hardware
variant affected, first 2 were fixed by the commit above and then
latter another variant was found with the same problem.

--=20
Luiz Augusto von Dentz
