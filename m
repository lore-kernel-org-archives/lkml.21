Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798738545;
	b=w7nOp63v1QhZdwxil9ng3/pcbD7Nmvm4RlLTVJK/ZNgJUw65T4Q675tiqVFi5672Ag9G
	 eg7SJI3CGlKCzNNE6Xwdq2T1ANfQY5ICbHEugisLa1gMSbvE/loyTvWVLzF/ofoyU8LmV
	 +UoFEJUvkuxJ5/HYgWqZdHCoHiwVB777Ppre/rdqz+2w0iiYLWkkwxuz/ro5PVqMvf3zs
	 Nw3LSrb+8ZA54igqaQ9Y3Eu3MB/QKyvbHc4cKg4a/DOGXtoAGaE2JAj/YlaF/6g6qAqLC
	 E9k3IUbOkDMmGBacYn1pcQSOjQ5tdR1MndWq3NZoOPU79bVhmeDRcnk+1xzsE15P1PA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798738545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=zyrUJWU6yoy/3CkLsr0cPNcQd1UH9lqhQObXQgYSwWU=;
	b=BohmO1pi/DEVJ4SrvczxzOoK3zLuUXDuQSDv3xweKSGRc2dROAP5wM0ou7toBePlOiKH
	 kj7pEKWM+jnFc7I/+HYuN3AwTiBYvuMbkTCxNnKPerS8MEY6PF+66GnyuSyIjpXJGM/DS
	 JkoG4V3wAEGngLzM1p+4CDAH8vG2hCvSJOh3b0QV3DlUD1AvgTK7G49Eq0x008O84mbvQ
	 jtzAVeV+1m+BNFG7hwaTfZCDvDDiAm7T3WTfyjCc/CrIKgPZZlherxuguFDQ9A4g3R173
	 TSVFChkGHiLeb4ZY8/ijJ6pJspzOhQkx1LtaP8tYARHjC4fL1kePaf7+j73kQ5f/dGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HRJ3hjjM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F18C606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 17:35:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F18C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HRJ3hjjM
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f152bd44b5so4257626f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:35:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798738543; cv=none;
        d=google.com; s=arc-20260327;
        b=qZJH/SQULoPTpHcil9WVWM6RniRDZdBwWjNKGHtSclsT7eD+z4zfHsq/uHNIbTC5iF
         UpzLZomroBvlLOCMOrPNrYvrEmlPJcqSU8UFGqfkvBl1bbban47xb1v92PUtYTtsp5t2
         2gBerEpxIvH0lIK43JLj5lflBcMtwOoI1JB7LkZypOEx634hTik100ioK3H0Tmqd84RK
         C8CEi3NZVz/qp0Wbll0q2qpq5yH8VJBqp8oZ0SqapxfwsF1ySVtZgmL0CifpJWT3p1pT
         ej3/yPg5tDqbs98zLawVdqRud9gg+sQdMUnWJbmVVhh6PLSEXaizzIgswvH65aVtoAq7
         +O6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=zyrUJWU6yoy/3CkLsr0cPNcQd1UH9lqhQObXQgYSwWU=;
        fh=DhBoz1QTNnjtJUieVY94lJsCXcXStIVBBqSHVPk63AY=;
        b=QWXIqnQdkO+OHXltv3yvyxo5RxPtqSZcYnoxEaRHySCbbOBJQQGZJ8BnoLMgUoq7jS
         RWTqvsBaPaagLu5ICrfNSE+7DKBqDU37Z9dqZB8uuvDM1iK8cVERYnsA7FbODet/66Dg
         94pINwKbSarmyQ7BzjYw3pb32+sYfKqc5uKHjA6k3SqxMVXGbrWiVvsnp7w7ugEzIK6b
         VJMN8JPaJJ16Hzms+hEsMwAc3TB2DA5B9h5KQUxG/XzHUUhbKuDEBMFfsVHtHENbwzJY
         KgQ6mKNc25K87ofmhcrWGDUQ2IdhJWixYESEfRc7lsHRR8RqhzgjnFTP1c51eodwNE3t
         ovoA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798738543; x=1799343343; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zyrUJWU6yoy/3CkLsr0cPNcQd1UH9lqhQObXQgYSwWU=;
        b=HRJ3hjjMUyANkxk6FAAMSMrIGwAHIepap+8buBi9WU0vPAxDxo8FuztjPH+lRaVFrH
         0sj2uOnhJWVRJfZr5aHne4jYEOf5Ogrygg4D3yRD+rZDJcPsQ/HFoUpvLNtKLKlhfRgk
         6ZHQwLJskmZLTwVF/e/WTyGHep81cs42F3/VXE2X0Gosctw8TNjhMrtwtfHkVV8/FQWO
         9NMbkByJNGmaqqzUqauANOqysDiwJGBbRDGdLhuC8aRtGICZ5Uit9cxbXIrGAqBo5cXs
         6lKvsgjNP+nMYyXm+uVUohbUqWdp4+nMGUijUSVwR8lvFnwIvFyawe7NVM4tMDJYxoes
         3Z6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798738543; x=1799343343;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=zyrUJWU6yoy/3CkLsr0cPNcQd1UH9lqhQObXQgYSwWU=;
        b=N1HcG3B4EHVXCmGlwID6curol0ZKvj851qHz2kLB9i7zX+GPBsgaRs/L9D9kMHiXn8
         dA45LAJ4AvLIHX2cljhe1NoXuIWi557JusXIk44HW64vks9BQnAivN7CCT77J6Asukxp
         olsOkC0bBivFEAfVQ99te//y9eU7taHdxIFptjBEnS9rj5UyE8KZ1yxAbTimbRdnvvZZ
         qIq/5qcNXgl/EwWrokxlNhfYWNQmZxqxqhrN2/hR8NmKPcvpEkCPv/sz2VOcn2t6eD+2
         hTQhN1dPZhjHV1zE+DfTI7PkZcE+NGzun3A85sHLk6bAazBid7kBHbkqCHp11Tkxqiwl
         HPiw==
X-Forwarded-Encrypted: i=1; AL+hErF4NZwJPZ+CH+Dy87eZwIsDjXvJKPfFGlvSnvdDuLD1HwXweyWYDYUrFJZEvlZQADLgUa2o2Oq/wiPUymk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRrTHtHiVSno+IPHKtFh5Vf2xucBuvdC1wZtxowZX9Ja/MRsGH
	E9iSRIDZb7bNPweeOZd2YFjR8lz0fObz8YqhW9RaTM3c3Uv6idUzrvTvR0YcEzE4hXFjHsD4KjU
	1E6wRiW2j/hsPPu+xxkHqxe7tN3Lca38=
X-Gm-Gg: AZFdTZddCh6EwaKPM6PhTQbf6N3XdnR4e/Jqu1GcxE7jSIQmYmVmxUzTAdfLysvLDAC
	yApxbJplSncI8WWyLiwhOni35/IwXeGtJILs63UBtwKzgak2vSi5kETyEJQD+8dBkuV/lU7Zn3Y
	rVBUXaCcqGzUD8e98SYkxz2eqEnxAWqGSTuOinwvsPtxIQAfyB7tSnYMlG6EJfsL2ByYTBlY4Pv
	1xcbMiziH+0tYtxbOnfUoqWffM05Cwxg2iDXwLG1MFBY6Kf3JPBq1T4QwOH3M3PlmVLWYGO7/LB
	hYOlTM6xYwlgbBvcGO3VI7J4K7NZBSX+pVg81GukqyBMSSbOKjtLoCWdZnJshA/mquOfcG6qpM5
	Q0CEHYNvCLgxjki8ign7/tdYaAD9Bwd54SF2sxYerPlMdaAv37rV5LxixfU5IoOjprQ1d92Fr9j
	vSJtzTqPcOD6KZuFZ/kQm/++B7fkwwCDZ9wGS7w2cm/IFJEsQGNcqiu+hZUFbyxDZBtWdqwq4=
X-Received: by 2002:a05:6000:2403:b0:4f1:5df5:4801 with SMTP id
 ffacd0b85a97d-4f15df54a37mr27953469f8f.17.1798738543524; Thu, 31 Dec 2026
 09:35:43 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Andreas Schmidl <andreas.schmidl@gmail.com>
Date: Thu, 31 Dec 2026 18:35:31 +0100
X-Gm-Features: Aa3M54q8mtCSx6M6uzAvE3B915CCcGGOIzTtCVMn3undllT-Oggl_wOXfIJ1ilk
Message-ID: <CAAT_rgJU+iV3nDWx1gnwXTJmeD7s_Sg+yeD35D6ifpnPQPO-Dg@mail.gmail.com>
Subject: [RESEND] HID: lenovo: ThinkPad X13 Detachable keyboard (17ef:62af):
 TrackPoint not marked as pointing stick
To: Derek John Clark <derekjohn.clark@gmail.com>, mpearson-lenovo@squebb.ca, jikos@kernel.org, 
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

resending as plain text, the mailing lists rejected my first mail
because of an HTML part. Sorry for the duplicate.

on the ThinkPad X13 Detachable Gen 1, the TrackPoint of the detachable
keyboard (USB ID 17ef:62af) is reported as a regular mouse. Because of
that, scrolling with the middle button held down does not work. A
plain middle click does work.

System: Ubuntu 26.04.1, kernel 7.0, GNOME on Wayland, libinput 1.31.1

udev properties of the two mouse nodes of the keyboard (USB interfaces
01 and 03, both named "Darfon ThinkPad X13 Detachable Gen 1 Mouse"):

ID_INPUT=1
ID_INPUT_MOUSE=1
ID_BUS=usb
ID_VENDOR_ID=17ef
ID_MODEL_ID=62af

ID_INPUT_POINTINGSTICK is missing. libinput enables on-button
scrolling by default for devices that have either
INPUT_PROP_POINTING_STICK or this udev property.

The following udev rule fixes it for me. After reattaching the
keyboard, middle button scrolling works and a short press is still a
middle click:

SUBSYSTEM=="input", KERNEL=="event*", ENV{ID_VENDOR_ID}=="17ef",
ENV{ID_MODEL_ID}=="62af", ENV{ID_INPUT_MOUSE}=="1",
ENV{ID_INPUT_POINTINGSTICK}="1"

Note that the rule tags both mouse nodes. I did not check which of the
two carries the TrackPoint events.

My kernel does not have the hid-lenovo support for this keyboard yet,
and I have not tested a newer one. From reading the code in 7.4 and
current mainline, I do not expect a difference:
lenovo_input_configured() sets INPUT_PROP_POINTER and
INPUT_PROP_POINTING_STICK for the TPKBD, CUSBKBD, CBTKBD, TPIIUSBKBD
and TPIIBTKBD devices only. For USB_DEVICE_ID_LENOVO_X13_TAB it only
declares KEY_PERFORMANCE. The X12 and X1 Tablet keyboards are not
covered there either, so they may be affected as well, but I do not
have that hardware.

Would it make sense to set the pointing stick property for the X13
keyboard, too? I am happy to provide more information, such as the HID
report descriptors or evtest output.

Thanks,
Andreas
