Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796069075;
	b=BJtwxR4ix9WhCM+Qt7Jqu/I4fUV2N+OI99JG4XuPvD24bmA+t6dOuwacqOEnhs2HlyxH
	 EShsSwjnS+FmW/Ufqx1ASnFsgvCxBLN2zRrPMSAv+PU5ks6WPM5j5TH7H+2ykh+S4g7q2
	 rqqz9rkVmblVoFPMOd/MBBO3lMBZp1E0miGrJ7j993sl/ffyKkOUecXSfR4gM0IDY4eU7
	 puuBz28QyfaxjGB6zm2vAFE/OhlUgSh1CZGnhK4NjqpsKwxqpMb7hpO+DmVBOAp72HMw+
	 qGFNR+5xKkmCtiRPQb+FCHN/IRr/e0EAVmQzdEtS0EuQK3rWHJbo8qQHULn9djdO+mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796069075;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:Cc:From:To:X-Mailer:References:
	 In-Reply-To;
	bh=Bz0uvCqIw7oZ4oP0as5LW5YHv5SpHbYz+gwmBfVL+LU=;
	b=Bdsj7tZCqSpoTPlootv3/SkA5CMXs19sR2Mmznw8O/7U99BCaLfb4jX05CETMVL4cpAD
	 4BXR/cM72m6+zIqcl4I0ITAmEBhjdS3b24rWBG36w3mv0DjjO3xMyxv07QN/M3JO68zy4
	 +39t1Ekm98neQAqBsRJbKSlhLHa3R54HAqRgEQiaoPwn0huvCp9qAvgqCAYEThWsa1P1n
	 iPqsEObG2hCvk+ZLBt2Oo6ZmZ5c3I2Cxnm5w6RYsbcRx7WoWFQeCB2506bUlgnxyMTUJl
	 6/JHg0YDa8Cb+TjATpd6mUU/FU0pBM+nm0MC4t8axIpA+966/2QP9EGUICMzYHz7dAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rcpassos.me;
	spf=pass smtp.mailfrom=rcpassos.me;
	dkim=pass header.d=rcpassos.me header.i=@rcpassos.me header.a=rsa-sha256 header.s=purelymail3 header.b=zbkoB1h6;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=gEG1rh2s;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BF2F606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:04:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BF2F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rcpassos.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rcpassos.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rcpassos.me header.i=@rcpassos.me header.a=rsa-sha256 header.s=purelymail3 header.b=zbkoB1h6;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=gEG1rh2s
DKIM-Signature: a=rsa-sha256; b=zbkoB1h6EwU01061mGmkN52njbGbIXF+3XY8yq6rOWU2LJq02w6xp6QEvA39uR6ZRKZeu/5rpEwwwgr0kY/oLiGA/dJD9xguAELgujU3hVZ0lZORe4uxme245997IHu2EX8wtouZqSszVBKxaJwp/CySLsH1Bxeba0nPJyqydeAVbosv5ssWJdQl6tDDyDMiPnkOUCf8kY62W3QElWLxLzPQatJvWymaenWpGI8A6pqmmvBqPLo2g6ePbakevdAoIIgmb1obp1guHjC3N8Vsf00gjwsbE9Zqwqs4z55cgz4Fn0/IclOH45ePOMfpVEV3ozEZUroD/a8m7Pc/i4fkPg==; s=purelymail3; d=rcpassos.me; v=1; bh=PkVHUwabahAjq1xJT0uaPWDlw2bXUM5djaZB+/2zdPo=; h=Received:Date:Message-Id:Subject:From:To;
DKIM-Signature: a=rsa-sha256; b=gEG1rh2s1uT1Btwli+1gJLJxivcCvsiHauK22n0YC5Kg3rEPyBnPbRZfY4T4eTW3NU2qK09CruFIiksY+2/XOVmzh54utzZeXwMVC4CjLKjy8EoEQIkYIkLnPobk47/P7jshE2CGa0sWkc2yVL5RlWwW01dCnP6HTVzdACmSAAaVcW898YzjdzVrpmWBqCW+L0WWrdyNTBKd41JudvLgBIhJ0TQDRNGs82jnQjBk2bnFuIMfm56OYrQ/zusn/v08/s9hLyh5cNZG2x+9Xet8GXZNgA+C+MJ+e/QB1WrtghTfILohNr/RV68bcmBA/5ZpkxFIk18oo5DEGhxraECSdQ==; s=purelymail3; d=purelymail.com; v=1; bh=PkVHUwabahAjq1xJT0uaPWDlw2bXUM5djaZB+/2zdPo=; h=Feedback-ID:Received:Date:Message-Id:Subject:From:To;
Feedback-ID: 45355:7809:null:purelymail
X-Pm-Original-To: linux-kernel@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -1122443260;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Mon, 30 Nov 2026 20:03:32 +0000 (UTC)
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
Date: Mon, 30 Nov 2026 17:04:11 -0300
Message-Id: <DN8TCBLIWD2B.1P74O5469HOL5@rcpassos.me>
Subject: Re: [PATCH RFC 0/4] HID: logitech: add Bolt support with HID++
 input handling
Cc: "Rafael Passos" <rafael@rcpassos.me>, =?utf-8?q?Gr=C3=A9goire_Stein?=
 <greyxor@protonmail.com>, "Alexey Zagorodnikov" <xglooom@gmail.com>,
 "Oleksandr Natalenko" <oleksandr@natalenko.name>, "Roman Stingler"
 <roman.stingler@gmail.com>, "Lovekesh Solanki"
 <lovekeshsolanki00@gmail.com>,
 =?utf-8?q?Kate=C5=99ina_Medv=C4=9Bdov=C3=A1?= <k8ie@mcld.eu>,
 <linux-input@vger.kernel.org>, <linux-kernel@vger.kernel.org>
From: "Rafael Passos" <rafael@rcpassos.me>
To: =?utf-8?q?Erik_H=C3=A5kansson?= <erikhakan@gmail.com>,
 =?utf-8?q?Filipe_La=C3=ADns?= <lains@riseup.net>, "Jiri Kosina"
 <jikos@kernel.org>, "Benjamin Tissoires" <bentiss@kernel.org>, "Bastien
 Nocera" <hadess@hadess.net>
X-Mailer: aerc 0.22.0
References: <20261002-bolt-input-rfc-v1-0-333e1f350586@gmail.com>
In-Reply-To: <20261002-bolt-input-rfc-v1-0-333e1f350586@gmail.com>

Hi !

I'm happy to say this patchset it working great with my MX Master 3S.
On Bolt, and on Bluethooth.
I run it "raw", without extra software (like OpenLogi or Solaar).

Tested-By: Rafael Passos <rafael@rcpassos.me>

On Thu Oct 1, 2026 at 7:23 PM -03, Erik H=C3=A5kansson wrote:
> ...
> Finally, thanks to Rafael Passos for the original Bolt HID++ wheel-event
> work. The related Magnetar-OS patches were also used as inspiration:
> https://github.com/Magnetar-OS/logitech-bolt-hidpp-dkms/tree/main/patches

Sorry it took so long for me to test it again.
I was so busy with new work and life, that I lost your RFC email.
I'll keep an eye for future revisions and keep re-testing it.

> Signed-off-by: Erik H=C3=A5kansson <erikhakan@gmail.com>
> ---
> Erik H=C3=A5kansson (4):
>       HID: logitech: add Bolt receiver support
>       HID: logitech: handle HID++ thumbwheel reports
>       HID: logitech: divert M650 side buttons over Bolt
>       HID: logitech-hidpp: support ratchet wheel
>
>  drivers/hid/hid-logitech-dj.c    |  33 ++-
>  drivers/hid/hid-logitech-hidpp.c | 471 +++++++++++++++++++++++++++++++++=
+++---
>  2 files changed, 464 insertions(+), 40 deletions(-)
> ---
> base-commit: d72f75f1d9c038ead2588b42de6c2531e3b80bea
> change-id: 20261001-bolt-input-rfc-9748607cc6b2
>
> Best regards,

And if it helps, this is the kernel logs when I plug the Bolt:

[  823.168566] usb 1-4: new full-speed USB device number 16 using xhci_hcd
[  823.506680] usb 1-4: New USB device found: idVendor=3D046d, idProduct=3D=
c548, bcdDevice=3D5.03
[  823.548412] usb 1-4: New USB device strings: Mfr=3D1, Product=3D2, Seria=
lNumber=3D0
[  823.548415] usb 1-4: Product: USB Receiver
[  823.548416] usb 1-4: Manufacturer: Logitech
[  823.588321] logitech-djreceiver 0003:046D:C548.0014: hidraw1: USB HID v1=
.11 Keyboard [Logitech USB Receiver] on usb-0000:0d:00.0-4/input0
[  823.598311] logitech-djreceiver 0003:046D:C548.0015: hiddev0,hidraw2: US=
B HID v1.11 Mouse [Logitech USB Receiver] on usb-0000:0d:00.0-4/input1
[  823.603277] logitech-djreceiver 0003:046D:C548.0016: hiddev1,hidraw3: US=
B HID v1.11 Device [Logitech USB Receiver] on usb-0000:0d:00.0-4/input2
[  823.610160] logitech-djreceiver 0003:046D:C548.0016: device of type Bolt=
 (0x10) connected on slot 2
[  823.614224] input: Logitech Wireless Mouse PID:b034 as /devices/pci0000:=
00/0000:00:02.1/0000:04:00.0/0000:05:0c.0/0000:0d:00.0/usb1/1-4/1-4:1.2/000=
3:046D:C548.0016/0003:046D:B034.0017/input/input50
[  823.614276] logitech-hidpp-device 0003:046D:B034.0017: input,hidraw4: US=
B HID v1.11 Mouse [Logitech Wireless Mouse PID:b034] on usb-0000:0d:00.0-4/=
input2:2
[  823.623319] input: Logitech USB Receiver as /devices/pci0000:00/0000:00:=
02.1/0000:04:00.0/0000:05:0c.0/0000:0d:00.0/usb1/1-4/1-4:1.3/0003:046D:C548=
.0018/input/input51
[  823.623367] logitech-djreceiver 0003:046D:C548.0018: input,hidraw5: USB =
HID v1.11 Device [Logitech USB Receiver] on usb-0000:0d:00.0-4/input3
[  824.257135] logitech-hidpp-device 0003:046D:B034.0017: HID++ 4.5 device =
connected.


Thanks,
Rafael Passos
