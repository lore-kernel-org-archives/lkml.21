Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798012582;
	b=lZejK4LIIpNjZ6o6MOxrm7bG0XtJXfhKUem27ka5VEpFv37DdiKgXt88TBiYjCFkbe3d
	 aiNloSafcAlLVPUnJhiN6R50PG/CuSN21EfKJoDQ28bc7w6eZWW4PtdSyFL8rAUte8Nhd
	 oS7ARlpj0M1D/oJKpK/fABQCbgkRsWYd5c7tXwlx6QX2SlZCF+QWEZiRy7hJzadrW+4CO
	 zWiMw5JaiCksBqAda0UI3qkmBFxtjBoAS/H2CMY9a8vv4xapeui6g0iPa+fDLRiv098CT
	 bFzKucSdsywGvPLyT/MJ1Xgdv0XSuIInIcoDwlrlwzxiOSoM/GjZAkxQiGg10C4lh1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012582;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=lYqa5bj1DRfPQzRngxW7xuNvhBrTyTWgK/++9YS4O9E=;
	b=nFWXWJJAax0O59FmHPPHM8y8XXESziOVgU58/iKhH5aZuP012NSEXqFUWeTmTrMtor9Y
	 D3kLGFMbYNehtcfw+oEBY0+F/VfjK1dauYPWNIEO9qt3YFtevnSJkBeZ0sbt3g/U6SCd5
	 xhGmIoQyyaC6lYe05mo/AyaqAQU04OIR5yA7Q+aDbT8FMtdKxSO0z5hLofvuiOLS0J+OC
	 QT7TtfuIR12qNv6AJe23fGjQZ/zOxT3mEHc+uE0K/n/ufJEWy9GJogmxqVyYk/NQg7n8h
	 fe80BRwRPM0OcLWOoxJhpvdns7o5n1Rx7qelXBDny+VjiyoPHtq4rxqvkU6Ztt64J5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+ADebsL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2FEE606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:56:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2FEE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+ADebsL
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6d1cbe8fcc8so2138894a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 23:56:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798012579; cv=none;
        d=google.com; s=arc-20260327;
        b=WZfJv8viJkfb9VJoVcfOSShlP2joEwRoUdew9Gfvs19agXslnTE1aSKv1U0ZoNH1dh
         K44K0J+pld/vvXcqvmlu6qg5jvWorDFyHVgABfE+omIXnqor3fDdbMK1QIbQmz7AHou0
         dNQ/48McZcETa78Ucij6yuVY6cdtKptymaTjrVGVhcBz6CNRF7xphTrNheie+UjGMWmt
         g7/plERPusZvFdN4/PbpSIPHd06Oui5RHIYMvNQXcV6/cfJG3SvgYq8QUVWq6tVqD+nJ
         uRXubhmjYPTXfKiCJG8OYP2tnSbr0ErT5i06EKVmB+SaryJLN7M0BqKrXR85fur8wyvw
         BR8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=lYqa5bj1DRfPQzRngxW7xuNvhBrTyTWgK/++9YS4O9E=;
        fh=Q8mCp4OrLjCWO8ftsBaiyqADsIVy6M1YXk0IHA2Gf5Y=;
        b=j0YfHctDGYGYmHdSmvfk0RWVHGy3sTnN5c5jt7G3PGQw1T/nmx2ILMmApm1C0hdPrL
         Kbw5h1Q8PVO2qv+vOPyC24nVTBZuONAAZsOpTjit1HlpZLz/JkQqoHe3fJrNt3vgKeMN
         +aysiMiF4JrjfGWsnS0MkbUdCgAFVV7qdTrYUkQXoTQx9AogpW0DhPSbDh72Q0OyLJoT
         /aE+xOMHIScZn3EHbvioSFYZjCP67wXfr53V51rPHqGkUmudV/MdMiiNFtmeui9EyA1R
         l/OXZOMzD42DM8eDRgixXV5VUoHu7F86exac2E3sJDcmFQqrl4cSunuyQFd1jQlN2+Jw
         auZg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798012579; x=1798617379; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lYqa5bj1DRfPQzRngxW7xuNvhBrTyTWgK/++9YS4O9E=;
        b=q+ADebsLwBK6zFff2/9Uq8wnvP8OIME+QisWaWUH56ho25CgiPlb5TWAG18NlLaeAr
         +ua8IoZaOxazxXnCWBcGnESvSpgaSMs4F89rLopwPwhLNIP98CUc6wDS8ki+fiznuDpq
         VhvVJAuVwUbf2m7QoVyf/XEFaktBVTjaVHNlz1SoIC7kXR0OqUbnTd5RuxAwx0dLyDPx
         dwsoo+LHMvzMBeydkfvMvHP/Mdr/HlD/YVNTeNTLHu6oItSg0Uv+MIuhy+bCYhdbnx0g
         Nuw3UDi1bgPlOtCk/0ubgjUqxFf934+GPF+EtOU0mJc1remNYBtNkXD/GKxm6eMkEp1l
         QMxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798012579; x=1798617379;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lYqa5bj1DRfPQzRngxW7xuNvhBrTyTWgK/++9YS4O9E=;
        b=Ls/NpsrSCM3EjQORItief7tw/2aNf48RiGEXY0Lni7abGbSyuhej5ImoSOQVYAQKgn
         uAdhLGmJy+dlpita9FNrOz/9BS7jO8bl/DyCwSBuofh9VYebDt8P9wGzMcyidRyk9JnM
         0A3ejpbgMmp5MEoWN8SrouqWBwXmycryZLdgIxLpbAaFQhTf9GiqwGxnN5bS58Cfhhh4
         9dnhAV1e2qVuo2vFbdItdS+KQDQxx2gJvG0cpehJN6O/5WWQp9xoeVHy6SpJfw7tOcui
         YvLgLwMdib7RPf8LvPt6pVDLaWPNe1JganPLGoTCGh6uSpMFOcuuv+NjwfJmoWYZQUu/
         Bqeg==
X-Forwarded-Encrypted: i=1; AL+hErEg3Xr/MVnE52kphlna+b7Zv5xWYOAuTHPPHscDpTR0V4hEIX9EkqVJbDSNpgratZO/37ZNzwYlyAkMn9I=@vger.kernel.org
X-Gm-Message-State: AB4q+uFA1XKqjHs3WkZPkPFFxevQIRw9fkdjxDjtadi3bbM8FpgJuoJv
	yqHKw3lbb/cmXrmde8aUqHlkP6cyFbEPsBmWDv3+mVFp/jZl/o5m09rBHM6RtgVaRHc0mOKbe+v
	y32+P+NweGLnpEAXoPY/vRxfB1FB6uT8=
X-Gm-Gg: AZFdTZdgXXbSVutAMTq9VovB8eYuHrb8hczreOJ3wVWQ4j854BA47BH2CnO1ABRj/yB
	nd3bgA4sCk9cDGqIu5rntGtueFDpCAlmGmOF9h9Fs77dIONgXzGhlQrxQSyqa1tKTvzJQjXpnvc
	BSI/+Ik91VDq4wyqzz2sTe81TyFLelHInCmhZz3mchqo3sD/E3f89t580Z+SGUhrfabyu5MNOjD
	jRxcu2z+Q/INKpHgJmjvsAhUi/hxz2NcqvB0MO2RLH8DGdTihf6JMOxzyqcQJjWc0BXjILb7SQx
	4GwP/dq/gh5LEW8VwAZJtMsij8nMMnN623420iQavzSpWMBCh+27Aw66XCspv7x2oAXhY6sTSVk
	bfbycBJxP2U+oJ30PSewJYWbgZzNpRdVaL7oaeBt2RT3D34batIZ91U/23T8eHx7OKMUqxoB5mO
	k4RT7yPJ0XHnRQaxbY8q1p7LlONt+J6xYYDj3ldGuIGeRyY7Efjvpn/0d8cSixWjgoxXsFjsLes
	KOXEEZeRM9CJQuaZ9Lu7g1LbEryJjC+jFqhvO5h3ESnnbPBoiGENrQ3audql8RQ4j2Om+P4cL3m
	Vv4NRA==
X-Received: by 2002:a05:6402:1d4e:b0:6d1:98ef:50ee with SMTP id
 4fb4d7f45d1cf-6d2ffda386cmr2948420a12.34.1798012579186; Tue, 22 Dec 2026
 23:56:19 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 23 Dec 2026 16:56:16 +0900
From: Coldboot48 <fpestudios48@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 16:56:16 +0900
X-Gm-Features: Aa3M54rBp2iDbxdQM28SqBrLXMSsxoMZG2LAfiG4A9_01zRc02k7_dp74wUK6OI
Message-ID: <CAKtGcbngxnS2k73hFMZHUgFivpVanCuvx8+680tQrdMogqEkCQ@mail.gmail.com>
Subject: [PATCH v3 0/2] Add OPLUS OTG VBUS quirk support
To: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Sebastian Reichel <sre@kernel.org>
Cc: Aditya Choudhury <mail@inferno0230.in>, Abel Vesa <abelvesa@kernel.org>, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Rebased on linux-next next-20261221.

Changes in v3:
 - Resend the whole series with a MIME-safe client: in v2, patch 1/2
   arrived with its "diff --git" line wrapped by the mail client and
   2/2 never reached the list. No code changes from v2.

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
