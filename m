Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798010389;
	b=Buk8YzlAx6rycKegzIiVs04EVfEMr/Zj6EEYFKB0Pzm4s3fDLomlbKmIvoniKGMWmqC6
	 bC9OqWnkxYF7fyyR4vfKOjQAUP5RJ4If1leruBQIagt4/Nk2QuejvVPZpp9YnaNPIlNfr
	 lcYOuuD7HsKJVU9DLpHSyOFhupXG6cNh8OwalHzEXt/IxOWSJZirjYcE1p0vIrZREWvpX
	 G+xD6was8h4Y3qh/rptnsGjW8BJGjSAwVknzowLIo8X3YGWlfnMxAj357YWMPI7t7zIws
	 4R4+ZvdsnPz3w3NvKyiyDZ0hZqQubqEgN22dnkySTyG0DkxrjnnsSCqEhoxeczqcm1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798010389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=xK6CLJ8t3Sbw1bvJ65qn/i5717mguNdbS/Z+2uDXHYY=;
	b=5R13IMwwvkDeZHmJpTJfY8KyQOJD7t/5t/JFGvOqXf9/mBVmTL1OoZEERr8q92yHehCX
	 K+w3+WhNTZDNcRljI21hnpUPpcjkS7Mycm7/aloFePnf4CaLg+KbmTOB/NQY/vrrE4m5u
	 pTlgWfgmcaB8U8+Uvc7wJSfSVWptd4ju1x04c4AZVXZ37ytmtLxHoKD/5tJa1AMMuGKVv
	 ktvjtIkr6vejJW2qnTiwCqssxGGMrnSwfDOJc423Fe8wiK3WaCZEbUhdI4jNdhTE5mvYm
	 XhWeVofzBBn+fgCFG/0p1wji5pflWAvPBSc+LJ8h4AM/VHcoo7vWbq+3xiUNQV53PJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dqWRV2Rx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D925606A334
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:19:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D925606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dqWRV2Rx
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6c930481f2cso2046128a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 23:19:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798010388; cv=none;
        d=google.com; s=arc-20260327;
        b=SDiogOANnXxHxMZ4zRmmAtHkGBc8YK4XoKr1XEk1Zb2wU5hcWnLcI/gHGtA7PJp4Xb
         s0cq3VjOC0HPRAxnt4RW9QfiE0ztL205mlWzWjL+iYM55RrU05gq+QhbxI+aSEe4pu32
         y0AuxgeAr5H72sUg+xKeWb7j5RUe4Fv26xxf+g3o8iNwpviBfF+grO4CtN++jOnhHUlN
         xGuxXW/5ysSTAZZLq87dI7kC15VCtUHjgQBpVwHtZgaPShw0X1/GaOg7TEugHe4l9rmd
         7pWVzuLbMM4Hl9nP3IEJlgvteW9Uy/isU83LEug8UJOY3Nnmyt3i2Ue0WDSD0G7/9mDs
         gPjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=xK6CLJ8t3Sbw1bvJ65qn/i5717mguNdbS/Z+2uDXHYY=;
        fh=ybEU4/mmHAPltbfriVEtQToA6dbeuhzMtn2DDZGXJBg=;
        b=UoAJTOH+oXsxhGqLZ086nHCztJe7HQpy12g+yyB2Gh7TpEhsLeFtBnPaDk30T1vY0d
         wcgU/kmyDngVI/kq+hqE7o5ertyBDu9Nem0kwqsX5vFUF6tLpXz2M/bJU6ka364veY+7
         7ddsqv2TyZ4UKSFddKQ+PXOwsVA/Xin2Kn60Ml3CWXJTKWM9DcRfZrMUovkxwx9kEF5p
         cMEos0xnikHU8IWUvo+SWm+/7AoIZJlybgnqS/BQsVjy7GM2s7YtJKETwQOXTT5fEwdO
         M99Vdi+kM+8qc2C0MuVSBkuGwBCedH7UTcoekSpfMKAR8ogHE3phMFXwZ374eCUyAl/p
         FGBw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798010388; x=1798615188; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xK6CLJ8t3Sbw1bvJ65qn/i5717mguNdbS/Z+2uDXHYY=;
        b=dqWRV2RxMXbqt7UcSZQ+Z5kt6YMpYMf0S3ro/aXbaapbbDLjVb5d6rLRkY+gynMLYg
         CPlyP7EJQyCxIb7AIidP/iKe6ptDmrpO4XByibJTfGC6uWDCv8hEwz+Kf4ktPEpaJD5r
         j5XMzjfUyVO+7OZGzbyCunbyJWIgyUsxi9hkiS0GN8znGFI4dAeliA4+6cY0VxBVLRQJ
         hBAPdHq8vWr/5N1jM7Ti5zBS3VSPcyGPdga+kW0j1/fEYpATaGpr6ahcw71FgXNmbUWY
         DvXvjDMjX3s95k6IDsgwg5LrDzvqQSpI1dJtr0mXtPIcZgI0ctZfg5JVCCiVinUAultw
         gnPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798010388; x=1798615188;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xK6CLJ8t3Sbw1bvJ65qn/i5717mguNdbS/Z+2uDXHYY=;
        b=ndhiW7iCDPRoNtmApPAwnXczHCYMddlTA0mJBYMkkfMXFVl2um0O3g9uaBi0mGGuWS
         JTURkcm00YS0V/GDwJ61NE5Gl8b2WhZ3RMPDvPHrpopfEUomWIMMs+dFnnNFILIFUS2W
         18K6p2sUvxxMJRBiBu/njIARPEeSMe+6kkCPwp25WcyhKRs+GGORnnLf/++Cor8I0WxW
         9Su6L46yWtJHg318PeqighcR13HKW4jSqelF0hH9zQYAX5k+3Yxz95+92PlJQU1iHRym
         mtdt51Bd2y53ASHIAbAltwZ8GRDLAg92eKYsfC5Sj0Z2zvxGqyyNXITywFVbwjTX2zw4
         K/7g==
X-Forwarded-Encrypted: i=1; AL+hErGZtdYkQVxcWp/vomZpgaEEveO7Al0yH7TJjbVe5aFA0C3f71lVsivaZzRMTGj0X1AYY3uJRO7O2IZtbNw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJWt5+7eLDrFuFC4RGHGCnnnUiX8yMzSldYKdGCWG1BZhXA9x1
	ibvRxk1vcvFZRyLMm6rnIGZWfAhv313mKiEoz1FcoH3ryZXgj48DW4gwYw3DFouWn8/t+5cARb+
	jUNo41QIqnqMWaB9lz0bQaAWwr9gu2+U=
X-Gm-Gg: AZFdTZf77VPj06MOvGq2n5cSkl2i8KBh7wWIKE2++gFxkyVexLbWZZ2QhqcEdZNNjTZ
	GWZV1MxzIkEWbJDQsqOHVnkDjk+n9gXxwkoU+nHk4aTkXTV9XM4XgrpFF0nXfI43fjWZ29DG2MG
	nKuG88XoM6QcDChIDwq2woRBbvJqjHyG/bdgrZS11VRlatALG85AJ6R+DhjdFrdaMsYdswNp6Np
	Ywr44tU/LQX6ujpuv3tlTHzjuyXp351NPOpncHQ1uYlmtxjP7I8n3s/qbHHZQ/tizfc9MPv/Ngc
	MF0xP3+djBN3SHgbNtiOTBioqv2BcM2yZTH3x+uc0NYAq7I9W23CnF7K7kKaewJgyE0X75OamL9
	3mmWPm8SPfrLlydQwTmQwfX+bB14fAUE24Rpa059qtjzNViJRUDDCQix1NpdaMF0OHkElNtHa/X
	obpDJtySkE/HVpgzLw6SHmZXCp3nRWV7RgDR7ZzxwwtAUdKukEx3zwGNqTWCgoct4Kfc0Etr85d
	aOrO62p4hCB+gsRJ0uugMJz8JiMLiaf5DjRefPNQM//Sq4TTUOS18xRHNywzmhoGncH/1ktKOJs
	l650Hw==
X-Received: by 2002:a05:6402:c709:20b0:6d1:acb4:fb95 with SMTP id
 4fb4d7f45d1cf-6d300c1a874mr1934998a12.45.1798010387559; Tue, 22 Dec 2026
 23:19:47 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Coldboot48 <fpestudios48@gmail.com>
Date: Wed, 23 Dec 2026 08:19:35 +0100
X-Gm-Features: Aa3M54rjyepaoxQl4sGHXwuDgI-8iMJPvBVI2AX9DaIkyIE_W-vy6gvQ_7qhT_E
Message-ID: <CAKtGcbmYRfRSFY=AFrnkiVU11tgRM1DZBz8FzHz5Z7-1BEJjBQ@mail.gmail.com>
Subject: [PATCH v2 0/2] Add OPLUS OTG VBUS quirk support
To: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Sebastian Reichel <sre@kernel.org>
Cc: Aditya Choudhury <mail@inferno0230.in>, Abel Vesa <abelvesa@kernel.org>, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Rebased on linux-next next-20261221.

Changes in v2:
 - Use the board-specific "oneplus,salami-pmic-glink" compatible instead
   of the boolean qcom,oplus-otg-properties property.
 - Rebase onto next-20261221: BATTMGR_USB_PROPERTY_SET is already handled
   by the driver and the work items follow the current enable_work life
   cycle (INIT_WORK + disable_work_sync).
 - Resend without long-line wrapping so the patches apply with git am.

Testing:
 - The driver patch applies and compiles against next-20261221
   (qcom_battmgr.o built with clang 23.1.5); the binding passed checkpatch.
 - The compatible-based logic was tested on a OnePlus 11 (SM8550, salami)
   with mainline 7.3.0-rc5. Boot log: "OPLUS OTG quirk enabled
   (compatible)", "OPLUS OTG AP enable sent", "OPLUS OTG VBUS replay 0
   sent".
 - Plugging an OTG adapter with a USB mass storage device: "OPLUS OTG
   VBUS enable sent", the port switches to host mode and xHCI enumerates
   the device (058f:6387, usb-storage, sdg). Unplugging it sends "OPLUS
   OTG VBUS disable sent" and the USB gadget comes back.
 - No screenshot is attached; the dmesg excerpts above are the proof.

v2 was prepared with the help of an AI coding assistant; the submitter
reviewed the code and takes responsibility for the submission.

Signed-off-by: Coldboot48 <fpestudios48@gmail.com>

Coldboot48 (2):
  dt-bindings: soc: qcom: pmic-glink: add OnePlus salami compatible
  power: supply: qcom_battmgr: add OPLUS OTG VBUS quirk

 .../bindings/soc/qcom/qcom,pmic-glink.yaml    |  1 +
 drivers/power/supply/qcom_battmgr.c           | 80 +++++++++++++++++++-
 2 files changed, 79 insertions(+), 2 deletions(-)

-- 
2.56.1
