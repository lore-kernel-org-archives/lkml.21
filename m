Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796356333;
	b=ne79GdrSlrS2vgOCrcVdBU1L7n/MvkyMjiXP5Fi9nJE2IfiBkWxofXkG8eMiVinYASZX
	 KWVCwuVvcoJscdg5nBjd24fS+Ov/54WermdE90n+krRizGrL/h2p0Z/6HBA/0I2wyHsoa
	 GsvPCAIN7ABdGBtqSjovmiiIVLkoYOr5A4xKcg8E+GcfAv5od/+MYwKuA2mruUpH3jILb
	 iYxr4IyfZMLdodIc6xISTDx4bznM3ljzcjCp6cJ+N6+N5C40aLoxvK0E577dS/m8LmaSr
	 loTv8Ef5lDPkmri/LpcWODk92HEZX0HijbeF0chAHanRoEk2hOWXAqRiKlCYY310N8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796356333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=r+rqWMRi0PQKP0jwk5jYuJrjpqEgpqun5vJyQRYrr2Q=;
	b=QT2PZ2MX1gZZW7zSjxH1NgXcYJguk0DP/0xghPTMxsiAMxuP9lJIy4UKVx62zbs75eqd
	 XYgYegyTUDEDWm2HFm5AdmkqIfOhS5j4AOSuTUYAbxXlc8NDFPnEAU9l4Ou843NJGzKRf
	 JPztrj3tJaJvVM5sr/ecc6tIrZfGXrbaUACbBubCMkbc58s1dDIfYgoetdemCEq+45son
	 g/fakGan1OjeLcnza7Voc13VcBHPDFdIMciVcosA4rkfesNSG9IaO7x+wfxsbYgjs0lZR
	 6mpSHez8/znvWILBYthqZmEz0srlcv9n2kQz4GlnMN7Ne4n47xieWtRXiHS/g4loUdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q5CqrXWr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2B90606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 03:52:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2B90606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q5CqrXWr
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-6df5e315bd1so460657eaf.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 19:52:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796356332; cv=none;
        d=google.com; s=arc-20260327;
        b=pTrkUfKByTIF7rxFG5UUzssL35TYwyAN7e8c2Wtx7Woc9ZXirQ7vnF3q1odorb9W3W
         Hx6aItEoKrE3WwC8nBlH/oR1HWIbsLByIGfHApgQnGvou7oXArkOOnxl1CM8IYxSSVbc
         OEEZa8Xm9xiWXB77VjftoKvkAIFPYGHrIiZstxfvHLs9OQwrNtzgH/IvuC5yaikLzXnb
         I4spOr8spq5mGTsEJVpRoEGdGWmQPCA0GlTqgBw/Z2IDrLEQF4CwAFBSMPihqLvmip3r
         5TK2SOYlBBVc0h0z47g/QOoFG9FH/OyiuavBYzJ2uiEzZumXSzuseEzmnGhYtpdvGyYC
         1TVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=r+rqWMRi0PQKP0jwk5jYuJrjpqEgpqun5vJyQRYrr2Q=;
        fh=2WO+gWFQO/F++KR13qDb58JwNWBxnoo6WM5VKB1/QMQ=;
        b=eVhES1N0FjNvkOwsdM8hRjq+zXwQyU6AQcA+7xemB6Bt4TiOB1rCh2uPPbV9eFymsA
         EDRbOt7wOF5gtKShlUpjrLeukn6yEMewplsvZJlvjA2bG4AeSqjzuadq+JZQhLzjMv2a
         WsrpGOSn247rSkY6DcsuOppbm30d9AxC379m3aCJpMACQ+BwD6nK9IOG6GF8/dFABZzh
         lzkHx5F5be1k9dQy2+f1E5ER/wL3axFYx5H/69qjYwgeLhgOHSKO7dV7S+WbyCRJxfTd
         N5nZj7QxmWJPZcA19WspZwTceu0UcU3TSkhe7krYw11pDC4UnzDzMpqaBMuaK68zVoJ1
         sv4g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796356332; x=1796961132; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r+rqWMRi0PQKP0jwk5jYuJrjpqEgpqun5vJyQRYrr2Q=;
        b=q5CqrXWr9XhTt/xlrXyNN/j6EqCj6Vus7Qwtepxzi3QswFOV82fvdWRPStgo74Egza
         shl+KDtVo+qcW6Ay+R29pJsE1Wa2YL50d2Sq8T2NrCITtWIDNuXFMgviopNKl/1eR5HD
         ZPnbQTLTZvvTKoYIieB8ETc/1eaSBNwud1LcmHCwGqkrSKZYWj2SZ6nvj33XZ6OD/W4i
         1htGkteq3bFxinXC7CMxAl3zgYPK9BpHLyvOdmiAiHmu+HhewBtT3FIQpbN+wfz7ZeVZ
         JU7yd9ZzIsp+9/30c8FucegEH9F8tFGseJ1kA4dA/ROKUlk+4OSGZVceA/7/d7p93PwZ
         sZYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796356332; x=1796961132;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r+rqWMRi0PQKP0jwk5jYuJrjpqEgpqun5vJyQRYrr2Q=;
        b=ieyLzP53uH+I01FIATbeWuG5BIDML+NV2VSLFK+E3+4CEJzZsTTnSTk4VFbjcUoFYJ
         MNPK1oXdGrEu4CfH8U5MxzOukk+Y1ix6iFTaHgdd8lTVoxux3rv24AX7Gye89dvzdqmr
         pfAu83EK74H17s5OLSAxOzL95v0aFiI94BCdWiVM9LnwoeowrBvAYtISUmU+Nm4eVKWr
         MRtymWecwJWHa78+Jjg8ZeB4FOzRIjzovmrOqqDvRTmPG2WIKhaUPRvySe3LnR0RHfcJ
         VWZVpyIgBilvOHuKTxhLK/FS0Xt0YyNbW92XmhFfZDSrmYfLzxEq/9hMB4rN4cO9dFA1
         0Fxw==
X-Forwarded-Encrypted: i=1; AL+hErHP9eA71yh5s1mrv9IiSCZJJrm1sdYYTr3Z6gNj47cc5GYq3l92j2ZvrcsnWm9/HtZSWdj99BBm1+hE+80=@vger.kernel.org
X-Gm-Message-State: APuU4Z9GLYOuhUqjMQMZYvKTBkrxDyQsRRoXhMMOACMJY5XIp6kumh7P
	dAr0NqaRs4zH0PaT7PMAB3Lj+dCa7OJvaG28Mr/l3GvAs5XO7RVmtzctwD9+FECi84jPB9pIFfv
	ilWPgP6Isv/li9gJezO9+cwbcMSjKBEI=
X-Gm-Gg: AZFdTZcxfWLHB7dBGX5FaFavLwOU7PXzOG7/PYe3vBYRjBBwQ1j3LPTKmID/hYtPIjB
	eep+1eVQ1R9CN3+HuAB7yQ5Eh6zus2RbMDIRWbO1cN/z2YzIRm6CDMK6TAWHr+WiF/jUr/qzOtR
	cmERqq2ptTGNB7x2QmXilrCYflXiY+AWTi0/JpeuUudPXLefmMDwjN7SYnSOL8ODABmRbO9T/PM
	NkcWq1arn9kByspM+S8Ct4uTD9yaEIBI/qo3eGIYaKbD2iKENzD/ziaIJJJ3GXG2U020VltFprk
	xdSmsRoywfI+SSW2SnxxEaPu2Dr1qEoXbDitJDrKz4GjfMNZtjBAAJDuGKoTbMvpxc4NSGZ2RCS
	msaM7KX/USHzHv9wZe7SGRsop1D5nHDya+4TA4pAjePfmQgV0j7LKF+bO0kugtBFKWIWsBEfGb5
	ACRYAQsm60aus=
X-Received: by 2002:a05:6820:1384:b0:71b:80a3:1041 with SMTP id
 006d021491bc7-71bf1ac3234mr734176eaf.5.1796356331680; Thu, 03 Dec 2026
 19:52:11 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 3 Dec 2026 19:52:09 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Lee Youngjoon <getfeus@gmail.com>
In-Reply-To: <2026120349-animation-eatable-adb1@gregkh>
References: <CA+m4KrDEqZ9zRUsTTEfPNbLu2jF5XUF=u30tKE4_Z98C594nPw@mail.gmail.com>
 <CA+m4KrCZuQg5s==m8C5HPOJcT9ZzB0LhnEkbWBgP2+1NeunXSw@mail.gmail.com> <2026120349-animation-eatable-adb1@gregkh>
Date: Thu, 3 Dec 2026 19:52:09 -0800
X-Gm-Features: Aa3M54oMsmC-iX6eFn1A3HdoA8I0USi290k8dXrZaP9dnvdDvv44xgKNI8oOras
Message-ID: <CA+m4KrADRYH9RJpa6=9TLVRPkZeoc6586Xx5HTnfJXgGvRsORQ@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] usb: typec: ucsi: gaokun: Defer missing USB events
 per connector
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Pengyu Luo <mitltlatltl@gmail.com>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Greg,

I omitted my name from the From: header when I sent v2. Both patches
in v4 now use Lee Youngjoon <getfeus@gmail.com> in the From: header,
matching my Signed-off-by.

v4 of this patch:
https://lore.kernel.org/r/CA+m4KrBPvmBFxqrER6+wBPXvfUqAjUVxOVQJ=TVgpVwVrgn21Q@mail.gmail.com

Thanks for catching this,
Lee Youngjoon

On Thu, 03 Dec 2026 20:08:59 +0100, Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
> On Mon, Nov 30, 2026 at 05:42:48AM -0800, getfeus@gmail.com wrote:
> > The EC IRQ thread dispatches both connector and USB events through a
> > blocking notifier. Waiting in the connector callback holds up the IRQ
> > thread that would deliver the USB event. The first USB event also
> > completes every port's wait, and those completions are never rearmed.
> >
> > Schedule the existing two-second fallback on a freezable workqueue and
> > return from the notifier. Track each connector independently. A USB
> > update cancels only the matching fallback. A newer connector change
> > moves its deadline even if the older worker is already running.
> >
> > Serialize mode updates and acknowledgments from the two paths. Stop
> > notifications and drain per-port work before unregistering UCSI.
> >
> > Fixes: 00327d7f2c8c ("usb: typec: ucsi: add Huawei Matebook E Go ucsi driver")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Lee Youngjoon <getfeus@gmail.com>
>
> Does not match the "From:" line :(
