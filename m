Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797016983;
	b=s4RMYNq4wRlkjXl0FKZPFJ7/a9TaowxLDAKN+3Jkvwu2Ub87hdsse2Qii6U0Q9q2xUPw
	 /b+Z7czL4GVr3guuQv5hyCVr0U+GUKC86tX+sYY1TjyXczT5+LVk1sHog1VuxgVVTPXpF
	 I3vt9AFVmgeVwddNP2hvpORWRRLNeYniy/s2l78URu7wswXaVpj/Wh7V7mCFCobhi3Bk0
	 mBWn5tGHgobuINc5q8LyUNtwVkYm6tHEV9p+nK5MekQRarkF9HcbHp0lVimwnqSCLRK8E
	 y8Mgjn44g4is34cjsVrkCpJij6KNwtJ9Yk3SMqHcygtBWbeqeO8jIg1nTsyiWVPWobw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016983;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=mT4q9/JEUdkTfdknAXM0IkAu6XZie9cJ80Qs/rUYvQA=;
	b=vgLnyKOFxJYDzCrUGCzAgOFdcwisO5vaFN07dtU6963IJ1sYN/WS7RJMorsRXDhV5VZm
	 V7QfCZBJJn/9gVwPIGUeTpfj7TeC52kshDGdIZh39EMCA3KzkX1/Hv65u/G79isaXKMq9
	 v7x1CP3uzH1sK8qqBeLFIuZ3++EQy6oXy4pAAWNY9Ztj0plOXEf/KEQfroiOtJnvT+O02
	 5w7zpLrMZ/SmJ0HknbZRhHXf6EDhd77KQA8AdOyIXNDZNGAb6oNRChHmHppiRa1FTBT5l
	 b4LdVnGq2CWy0a276ZiQ9EYUHcGyD06CVs0ghTQ1x7sxHUiwTzI/4kEujE1Paj0HF3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="MhE/WSSj";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=FBAJnoPh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D876606A329
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:23:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D876606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MhE/WSSj;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=FBAJnoPh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797016982;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=mT4q9/JEUdkTfdknAXM0IkAu6XZie9cJ80Qs/rUYvQA=;
	b=MhE/WSSjOv81m0VUbqpyGKBQhBEWW6e8RYmAbpoYKtzJvwKZ7feExXAdaD/dK+7okGHlxl
	XCaCM5mEsccwvpn3AyyqMthrcuZHAfcvCcFMUp74UDleowkRHJM+CVSu4FDi7AgRYO5Ym6
	VdWOnR9ez8LpHPEFwuKHrJ1DnzEKjts=
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com
 [209.85.128.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-416-qB5EqgyzOna27tLpWN0eyw-1; Fri, 11 Dec 2026 19:23:00 +0000
X-MC-Unique: qB5EqgyzOna27tLpWN0eyw-1
X-Mimecast-MFC-AGG-ID: qB5EqgyzOna27tLpWN0eyw_1797016980
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b74e885da7so20808607b3.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:23:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797016980; cv=none;
        d=google.com; s=arc-20260327;
        b=dcopOYP9TPO82jSDU88wOV+jqiFf82zgufmmljzz20gzN+5MyShpbHeHWyebIAqeWZ
         hLxQY7jf1IOOQOXGqtPTseFYpe39tuy2bniB2zA4cytNyA4hDA/BHb0acbhBVpovFYcn
         miPXRPB/kxcTR1FEMmW6zJtqAgNA/712f6sqm+I/Yax73H+jSqAmetlCluiER6Bgn62o
         DRe1yLNPEn+O1OUYoW7rYBCh6DiVx/IAhnzWOti48PLHdauR9YS+Hi84GIwq649nVGUg
         wm6LgR5mWfH+ofxSLipibS2uscwMM/Ca6I3gTacsda1V8m1LLomgLzppuomsxNceCvGG
         cK3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mT4q9/JEUdkTfdknAXM0IkAu6XZie9cJ80Qs/rUYvQA=;
        fh=KiJPfO2y9uhbJpS7dgDB06ojJ0NQAjzsO/1fwhLcnxo=;
        b=pej0gkrxVqan0HfRsI58txCGYeIBFMDl5T7hbRSDglyf4Orqy6AW3gNfJqswzwPzo9
         C2w37ZIPHqOa29zeTWPN20PwsWtwTY1aiwiTaJY66dYxMURKLPE1RPVvUzzVAVq9upR+
         fC7l1T5eriJy5QZKeF65fVfbLia42FAtAT0h3t3InnUMty1Vl+QpLYYYkL7mhjOtHHLV
         +LYbi2ASp17jNjeOm0M42EGJE1X9dZPToOTL+DBgtcPbaso0ONoobydkSDA/lvU+kK/r
         aD//gsDGAbL27UIN37pe+M96jC1AMIRPKYbAIjtzJuYzW2nlw9Bkdd3tVaifTG3yOdZI
         59Ew==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797016980; x=1797621780; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mT4q9/JEUdkTfdknAXM0IkAu6XZie9cJ80Qs/rUYvQA=;
        b=FBAJnoPhK8XF8l/c7tPPeyPgKLuhDGso5qkIDPLnaVrq3y+WvvHiHQ79vA+9ADIz0P
         R8tP6sLasMxxQb3bInQr21O0DyhCm7KYG3z/5UQsSw7drOV5A67+dDlaeXKr/Id/zOZN
         mr3jNPjnmzHuoKpD0li+0+hm+mW60W+a7INcxri9f5nZWiN4RPcmtog0Zj82VpebjC2T
         QWXxJLmm+iVQwNG2s6YjlfojZ5eRNxAVja4kTly7diEC1j3RG8W1EJADy9ArBJS0oB4b
         QvZNMGeIvymxPs8ZXXfvqB/i4nQgFOr1a3wtjpKSGG2UeYWrmNjcg4+lxnSi6J5ROU2N
         5x2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016980; x=1797621780;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mT4q9/JEUdkTfdknAXM0IkAu6XZie9cJ80Qs/rUYvQA=;
        b=aQIx6Hky0Pi10UDOHNmXHUI7d9TMQbWm0sGaj3wl2BKslUspQn2gusnss/hc+Jv+g9
         TNCmTyZd4ogd/UQfB2xoVDYxvNfBS7fIKQeS4UyK+VmuG98O+Kbi4Zn0qiwtZ5Tc79HL
         8BA4/GI7A9gDjjPx85ZXLtO1Xxb2Vjkytd1UMgi5M9MR2kYM+L8VumHCZ8pkGfMvb2xB
         HFDUbYe5YuxvoGH+jTYZ4vdTpPBu9EzJDP5isY7MUBusnYqSHFGkutU+3nzu7dID5NkX
         AfPkzVal0DQ2AEYC0AkMxna3qCgkuec/iMPxJUOAxUwHRxfngiO4G1PvmxMXPExXRDXX
         Kufw==
X-Forwarded-Encrypted: i=1; AL+hErEzyHHi+9pqBdzPNzpbXqQaw64A8rw1By0wfTEZ9nuIT+V9R3/brxZ9sEz4XnWh/5aRkhf1WSiFfx4hjNU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHrPuYcI3HgQiRXoKjDBQthHBNjXgm1VTtCL1559RokZnjSocyd
	mrNtcd0pJKjjcZ7gy++c3NGF5BINdvj2j+tBkrnbNfk6rUfweKj6IvRHq2Gr53MoU5MXdMOCOoC
	HbLoI+/qBjepRLukny9Ewf4Y6RCv1GD2Ay+hI+XKZ1EbrdSXPE1m4dDCzpr8eDQFnkWhxq5lAxU
	pJOrBLVFWgFJn12gP7nrx4WMfDtmTEIw056Tq6iYO0
X-Gm-Gg: AZFdTZeaVVw6iZQMXujb13R2ON+O7lm5dV/zBbNOBX5KWZCwiMOPZm9qjHN7x0u1qZ+
	0QseXnSA0FIELCJ5isw2otusRUeSTvOqNHw61/uoDb2sewzuECIsDwsDXyOapuj2OyLwCLMbDpv
	8UBmRWs1K3nbjnATUsNhgvTbcuxuvD5g7w78ApT7W8EhZK3RSN3/kqUcXY
X-Received: by 2002:a05:690c:e1d3:20b0:8b7:31bd:5d7a with SMTP id 00721157ae682-8b75eb0c0a3mr17664087b3.61.1797016979634;
        Fri, 11 Dec 2026 11:22:59 -0800 (PST)
X-Received: by 2002:a05:690c:e1d3:20b0:8b7:31bd:5d7a with SMTP id
 00721157ae682-8b75eb0c0a3mr17663957b3.61.1797016979076; Fri, 11 Dec 2026
 11:22:59 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207020409.1423117-1-xuehaolin@uniontech.com>
In-Reply-To: <20261207020409.1423117-1-xuehaolin@uniontech.com>
From: Alexander Aring <aahringo@redhat.com>
Date: Fri, 11 Dec 2026 14:22:47 -0500
X-Gm-Features: Aa3M54pnxZltnq2skuKVC78_Mczl4IZ6f0PiObC2Ukaeo6hrSd6EGguGS6CxxEY
Message-ID: <CAK-6q+izxu+=tWmJryk-N7rT3tSRdSqMRc37x+JXS9vHvZUiog@mail.gmail.com>
Subject: Re: [PATCH v3] dlm: fix out-of-bounds read triggered by short rcom messages
To: xuehaolin@uniontech.com
Cc: teigland@redhat.com, gfs2@lists.linux.dev, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Sun, Dec 6, 2026 at 9:10=E2=80=AFPM <xuehaolin@uniontech.com> wrote:
>
> From: xuehaolin <xuehaolin@uniontech.com>
>
> The dlm_validate_incoming_buffer() in midcomms.c only checks that
> received messages are at least sizeof(struct dlm_header) (16 bytes).
> It does not verify that rcom messages meet the sizeof(struct dlm_rcom)
> (48 bytes) minimum.  A malicious cluster member can send a DLM_RCOM_LOOKU=
P
> or DLM_RCOM_NAMES message with h_length set to 16, causing the payload
> length calculation in receive_rcom_lookup() / receive_rcom_names():
>
>   len =3D le16_to_cpu(rc_in->rc_header.h_length) - sizeof(struct dlm_rcom=
);
>
> to produce a negative value (16 - 48 =3D -32).  In the LOOKUP path, the
> negative len is passed to dlm_master_lookup() -> _dlm_master_lookup(),
> where the signed comparison "len > DLM_RESNAME_MAXLEN" (-32 > 64)
> evaluates to false, allowing the negative length to reach
> jhash(name, len, 0); promoted to unsigned for jhash it becomes
> approximately 4 GB, triggering an out-of-bounds read and kernel
> oops/panic (CWE-125, remote DoS).  In the NAMES path, the negative
> inlen reaches dlm_copy_master_names(), where the signed "inlen > 1"
> check misroutes it =E2=80=94 a logic bug rather than an out-of-bounds acc=
ess.
>
> Fix this by restoring the sizeof(struct dlm_rcom) length check in
> dlm_midcomms_receive_buffer_3_1() and adding it to the DLM_RCOM case of
> dlm_midcomms_receive_buffer_3_2() before the rcom type is read: the
> DLM_MSG case validates its message size, but the DLM_RCOM cases lost
> this check when the midcomms receive path was restructured, leaving
> only a stale "length already checked" comment.  Without it, short rcom
> messages reach dlm_receive_buffer() and the recovery layer, where
> fields beyond the validated header are read and, in the lockspace
> not-ready path, echoed back to the peer.  Additionally, guard the
> entry of dlm_receive_rcom() with the same check as defense-in-depth
> covering all rcom entry paths, using a rejection log that references
> only the validated header fields, and harden _dlm_master_lookup() in
> lock.c by adding a "len < 0" guard to the existing bounds check, in
> case other call paths bypass the rcom dispatch validation.
>
> Found by an internal automated security research pipeline (static
> analysis scan with automated triage and audit).  The fix was drafted
> within the same pipeline and is submitted after review by the human
> signer.  Reproduction was confirmed on a test VM with a kernel module
> demonstrating the out-of-bounds read.
>
> Fixes: 63e711b08160 ("fs: dlm: create midcomms nodes when configure")

this fixes tag is right and the necessary checks got dropped there,
however this only applies to midcomms.c. Can you split your patches so
that the fixes tags are separated for each fix mentioned here?

Thanks.

- Alex
