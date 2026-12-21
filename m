Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797894136;
	b=bmAWmbwYxp8XkpiPuumCgbGdRZ74cd5Qlf1lVW1kE6FGw2tAIwm7NPnTSJ3Amf1bYtjz
	 ipIRudQF3V6vKijveU1bJJqqThxZcMBeLiEm1Ld2GPSnjHdsvFczPShXZfV9otMmqs79g
	 USGdnjzraPp0SV3RE8u/JbXtU7wx55ANIhNDMHQA3ypiO/RpYk8S72GrpNcJuwyFp4P8R
	 eHunwYqW8acGcQJGpod+2sRGvh12Qk5Z+nAOFTSqONshCbchgirw1NytnQlCZzuFM78WP
	 yboPqt5UXsItf03qlPbYAJphVdXhXAUXDJXYMgqVg1iEAl3hG9xGz9O8DoSJFemulNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797894136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=MHTYXFWHd9M4TchBfQMDeR4c6X56+fqv9eB1zhgasco=;
	b=pAffB650UZ17F90VmZBo+S9bhrs71/seWRRWam0YVOXsuKUu8okQREq9WnvpE89Ix+TK
	 ZwdxzPuhcbETOD9VRNFtNYqzbDR1+GTXPfZq6A5WQ13N3nlt0gJQiP7XgOJL4cnJD1Sca
	 PXibUzV0SdNDAnOi3ZxYJTr9oqL6Nd/UmZvmtFyU5Vp259H9oDdLWS64WrxU1DaaZonhv
	 ZkK9Rca2KL5HHBjDUERWnXpxRo991D3bxsZHp3c+67GB3aNZzVBOW4+JCL8SzbHwfG3g2
	 TehYLXCCJ2LCVmyEA4b3DDeafvRnIejMCcIko1opc4oeEUa9Pu/zEeFQcH/5FfMmN1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tdStqaNp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E7FA606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 23:02:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E7FA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tdStqaNp
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5d5f9938cso110865c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:02:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797894135; cv=none;
        d=google.com; s=arc-20260327;
        b=CxGXuBXHbRqd0nvUKifFSfXUEigdguJIwegiZKdoPagpuSOvMonlPrTMIsW0CgjEn7
         +1BU8sqnDYSt+bbFpYfLAant0r1Vk1PWXlHD9NBxIAuB0L68TzqQqtmzYLWY7GiKG0uM
         FpSPvMYeQeayxjo7st5U7fY//QurvrO1Rt2IBmqDmfqLvVPEPiwq0OHzwf1ZYm6K9Kng
         QfF+ZEn6E0s+oPoE5zkuvJk9AYN9enOhTagZ5O6LsIVNikG5QES0l1YizcHDC/Q0BZ3O
         CQWrrDt979tLiSgumrXadMxDCG4dZC1oYsj+icFohnOKKtpGHz0Mi2h2/rdTVHP0DlWu
         dmcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=MHTYXFWHd9M4TchBfQMDeR4c6X56+fqv9eB1zhgasco=;
        fh=mxmDNQwX1leSKKubw7NnAwXNqhfBQpxd14cksC3ILGQ=;
        b=Pyv58o2DzXxEDr5kCECmuqHpTln17Uel1svX1OgbrOp7oy039K/Wfa38EkOeKO2ACU
         7R04nRualLNPsDbwkvKSCJqa23JBK03CfLp72JiikKf8nrX1C3BGKhdKgDBEAOlB/0gG
         JYRWpLa5i7RI++MQmXy7QeVJXijMWmE2klpvE8z1mIvWTdxdd5XXDNeQPS8yrFteuKQb
         ol6Aqxu9YeADptK/dekzj1SXNclhDi0R6LYD3GmBCro3UdhNvvbuw/s8SjLxcbHZmYVt
         vLuWmzlos2fdNABz0mdc3L82Qhxr6LBJogfjy58MP0ed5AyB7ezOKkKniCpNfVAfHOmB
         HNmQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797894135; x=1798498935; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MHTYXFWHd9M4TchBfQMDeR4c6X56+fqv9eB1zhgasco=;
        b=tdStqaNpZnAemaFVw2bibOGmpvxKMU+yMhg8Py4pJsXWi38HcYEUdzwMTVxiQAxvuE
         y1KUcKgPERID6KeO1mPlpD6znT/uVbmNWqeKQBEkTAq9LJHqECssBkE1NLTlYeKW2pvi
         Hr8FGCspAmOIFQtmZzIfTNRr9Vwei20O/Q/aC91n/7fLk4tgTQZx+piTxUsYsPMuEAx9
         1ERCiaxpYzAZnkgBhE5DKedwyyrbZkdyZbESt/i5KnFXiGNC7RJRJM8oLMvySy5cYp/9
         Oer58k8X8nb3HUaNaQpld0P7YxxpW5KPa+zkvAdR+WVyfyFenBA2FzYeDDTMqJG3Dppe
         MEWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797894135; x=1798498935;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MHTYXFWHd9M4TchBfQMDeR4c6X56+fqv9eB1zhgasco=;
        b=jOlRsqrLrrD2lhQSgz3zIUNcSlc1TGwCJQb+Zi7mUlJNBagpAvzbtWD5WPVgmdZr0H
         HUTclPkNtcWd7/8zvqLZ4uL3wcKpg+gWSXRficiqRTSc9teN1btHs4Rfrm6//dbaDoXZ
         Xl8ez2TFHGm2/tpco1ZJ1ssVwieOBunQ/rDWz7UdpI78m8DiteyPkMohEXr1i+aUCk01
         d0sdbBhe7jk5oNH0hCq3qn9+dgV2zMBCKMtRoX3nq8o1SRis+ytXZiYHGrATJlba0wTz
         dpt8tJIvUAy2/MDT3+I9bkVldNHa//Cp57jBnABG1eclmjAf3viiVmVy3/Iv829lt2vD
         MnTA==
X-Forwarded-Encrypted: i=1; AL+hErFuX4YhiBN9ctqvYL6NXdt1XMWAX+E0GwYksqf+nMDq1BUdT5cFhfZUKNauBmWYaRWhMLaSV/j0mmvGPWc=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4IhLrJj39b3xyTl4nEc0BvmkEnTwQl74y/7ZiRTrnt9arYzet
	Cc8MsyWinlRsnO6JZVKK3UrElYnmoj7ipTjGnZsJndqmOQzWRiqk9UShMYBNEyHDIslI5cUEjtS
	OyaL7qTnqFMFk1Aj1kM83/DTNvsh6UuM=
X-Gm-Gg: AZFdTZfS5Mv8FbEPjRKMdtkzSiTz8aLupyt/VmMTM/04iPZY7lsaV8r27aR7wmOm9Eg
	XeBAdRnormgIAILlLnaqfZrtdFcGm5Xu2dUp9bQyN4DjQMogsc7oeyU50eOuYd0IsXVRHqm90ma
	+eyAwmBUQYK1dzOJvwFN89ZBRS61DgAa12fL9em3Ef+FzTmIgRp3YYWWZgHWvHWxF0fIsw+qCvQ
	ySAQgqduAVKoYuSgC2CLpuv7ldaXgojIJaVHw7a7d6xAQJja6EFS521friUXiivAU620shT7J3Q
	ztWVT0kiDTvfGhkRvN1b9RhrUsp6ICtrb/M28tIsmTv4zxjDbISFYmC7Nn+dzYWZPKTzu4Mjfig
	Npq9Bh5ZKBU4CmoEiGlLEf5B0daZcjigfniyuNi8gXwNUzIJsGO5bwXktQ3hYThBtnIE8tRIxy+
	7KWgU857tBOkLPX6w=
X-Received: by 2002:a05:701a:cbd6:10b0:1b8:fd6c:9cf1 with SMTP id
 a92af1059eb24-1c9b5bfb285mr87862c88.6.1797894135234; Mon, 21 Dec 2026
 15:02:15 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: "jroose@gmail.com" <jroose@gmail.com>
Date: Mon, 21 Dec 2026 18:02:04 -0500
X-Gm-Features: Aa3M54qo_6AkioUKqK6ueBZiN4OEgdKi_1Ciu1yVbjApfyfS2kjF3T3x9Es0DzE
Message-ID: <CAAZKT5A4RDdvm20xsKiorQ5dZybf-WbnisHuDY0T9_8V4SaiBA@mail.gmail.com>
Subject: Re: [PATCH] Bluetooth: btusb: Don't use LE Coded PHY on Barrot 33fa:0010
To: gocoelho@gmail.com
Cc: ernesto.salvetti@tambosi.tn.it, linux-bluetooth@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Luiz Augusto von Dentz <luiz.dentz@gmail.com>, marcel@holtmann.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

[Disclaimer: This comment =E2=80=94 as well as the troubleshooting, runtime
workaround, and summary below =E2=80=94 was completely driven and written b=
y AI
(Gemini). I am not a kernel developer and have no idea what I'm doing
under the hood; I'm just some guy who bought four of the same Barrot Blueto=
oth
adapter from Amazon, threw Gemini at the problem until my Xbox
controllers worked,
and wanted to pass along the resulting notes in case they help.  Let me kno=
w if
there's some way I can help.]

Hi Ernesto, Guilherme, and linux-bluetooth maintainers,

I independently ran into and debugged these exact failures on two separate
Barrot 33fa:0010 ("USB2.0-BT", bcdDevice 88.91) Bluetooth 5.4 USB dongles:

  - Host 1: Ubuntu kernel 7.0.0-42-generic (x86_64), Barrot HCI 5.4 rev 0x2=
02
  - Host 2: Ubuntu kernel 7.0.0-44-generic (x86_64), Barrot HCI 5.4 rev 0x2=
04
  - BLE peer: Xbox Wireless Controller (045e:0b13, firmware v5.09)

I'm glad to see commit e11fc52c7a72 ("Bluetooth: btusb: Don't use LE Coded
PHY on Barrot 33fa:0010", PW_SID:1247207) was recently merged into
bluetooth-next to resolve the 4-second 0x2041 timeout and USB disconnect
loop.

However, I wanted to flag that patch [2/3] of Ernesto's earlier series
(PW_SID:1197748 =E2=80=94 "Bluetooth: hci_event: Don't drop LE link on busy=
 remote
features read") addresses a second, distinct failure that we also reproduce=
d
on 33fa:0010 and that does not appear to be merged yet:

1. Extended Scan / Extended Advertising interaction (0x2041 -> 0x203b/0x200=
b):
   - Like Ernesto reported in [1/3], when we initially worked around the
     0x2041 hang by setting HCI_QUIRK_BROKEN_EXT_SCAN, le_init2() still
     issued HCI_OP_LE_READ_NUM_SUPPORTED_ADV_SETS (0x203b), which caused
     subsequent Legacy LE Scan (0x200b) commands to fail with 0x0c
     (Command Disallowed / -16) per Core Spec Vol 4 Part E =C2=A73.1.1.
   - Commit e11fc52c7a72 avoids this for 33fa:0010 by keeping extended
     scanning active on LE 1M only (HCI_QUIRK_BROKEN_LE_CODED), though
     [1/3] still looks like a genuine spec-compliance fix for any adapter
     using HCI_QUIRK_BROKEN_EXT_SCAN.

2. LE Read Remote Used Features (0x2016) returning 0x3a (Controller Busy):
   - Immediately after LE Connection Complete, 33fa:0010 initiates an
     autonomous Link Layer exchange (e.g., LE Data Length Change) and
     rejects the host's immediate HCI_OP_LE_READ_REMOTE_FEATURES (0x2016)
     with Status: Controller Busy (0x3a).
   - Because hci_cs_le_read_remote_features() aborts the connection on
     0x3a, BLE pairing with the Xbox controller failed immediately with
     Status: Busy (0x0a).
   - Bypassing the immediate 0x2016 failure via a runtime kprobe workaround
     resolved the BLE pairing failure cleanly on both rev 0x202 and rev
     0x204 adapters.

(As a separate userspace/SMP note for anyone testing Xbox 045e:0b13 BLE
controllers specifically: with BlueZ's default Privacy=3Doff, the controlle=
r
also stays in rapid-blink pairing mode and drops the bond after ~60s unless
the host distributes IdKey/IRK in SMP Phase 3.)

Would it make sense to revive/rebase patch [2/3] (and [1/3] for general
HCI_QUIRK_BROKEN_EXT_SCAN spec compliance) on top of e11fc52c7a72? I bought
4 of these adapters from Amazon (at least two firmware revisions, 0x202 and
0x204), and I'm very willing to test patches or collect btmon traces on
them if it would be helpful.

Reference links:
  - Merged LE Coded PHY fix (PW_SID:1247207 / PR #1410):
    https://github.com/bluez/bluetooth-next/commit/e11fc52c7a728fabf130adcb=
8f87d002b5273477
  - Earlier 3-patch Barrot LE series (PW_SID:1197748 / PR #1035):
    https://patchwork.kernel.org/series/1197748/
  - Patch [2/3] (0x2016 Controller Busy):
    https://patchwork.kernel.org/project/bluetooth/patch/20261031-barrot-le=
-fixes-v1-v1-2-30e2089882bf@tambosi.tn.it/
