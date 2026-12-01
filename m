Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796122320;
	b=mDj4QkvxZU2Rp8exzV7i4oOnDbqGSKF2GdlHdmiD/W8OdUeUMoPDY7sFweLeflneigOd
	 mXKDN4p1O4meB056/Fjg9XXFmyq0qwKswITT0kYa58XirmATbtZpgcAvzANWyqh1JnpAQ
	 75wkTiUZchnU8BMikJf/e07VKC3WS3+aB2kaljVKJZNdr+JOZQFlakzF3Ut5KFWqc5Mo3
	 /uYwszd3tJpY5ChK7eepSWR7A9Nb+j7azkQqWLktu4/D+L7Q7GevLRzvGhF8Sx4JNYXF7
	 wAybkZpnrciuYj4gCQEB9toRUXG/qkQbAwIJYonFkbhXi1CuJIyo9vs1lZ3Rhk6A3GA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122320;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=0RNpK/6MJHV3fQy7m7N2piYc0tFE+eGAMO+bOTs6Wow=;
	b=ePpAoQ0lYr8Q26AFXNj0QtGgZp8U7+ubK/S0HW3/WKNGrJ+8/px+kbhrGX5P1xfwLXV7
	 ScF5hKDWp7AvqTk5z90/+IM9O2a//simBQoiiBKs3TA7OZwzluk3upcESY6n0qOkqk0xL
	 +7m7Ks74mIUb9e6j99yblS9S7KsPKWuJ4zDi1jui4kY+Iveb5c0XapYcy/IgJh9smhUbS
	 ri6VbnBxUNP6w6/u5Ha7ZI2BoQ5rhKiFyafojPLG1fjE3LyIJYGjfz1zaG+m0UqhQjejY
	 s/VIWrhAgp/pZH6DDeVMt/QLT2i41R7AYrDHtDn1dTKZ4ZlhR654kFMGQuvclSpRdAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RXLFszeO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.173
Received: from mail-oi1-f173.google.com (mail-oi1-f173.google.com [209.85.167.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A980C606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 10:51:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A980C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RXLFszeO
Received: by mail-oi1-f173.google.com with SMTP id 5614622812f47-53ec9237600so5277507b6e.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 02:51:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796122319; cv=none;
        d=google.com; s=arc-20260327;
        b=Y15KFDl3kbS7q3D2u5utvDAyvYuj2KTrxIY9nULq9Qt7yWmM+IqnOH+ji+AI0d1IC8
         LWqwDhEmR4GgKG4Hs6grIS6PFXknNK4gS64HRyACxjcs6XP6IX3EmX+nOGU88q08sw1s
         PbXOTh9IVQ+THDECQQxyElF4JCHS1E+tHcbrchB/Iyy3LVHMaAyvN2eNN5iKWjqZ0iGI
         jRMKwSMF19IhoqADbDplHOBpv+q22GJoAnuRatggqsJih2dY5PTVfouRoUS95fz8dNkN
         wVcmxpI+Hrhiaf3P0Rs4+Zc9ZIo3RPnlinvSKVHOZzXWW5dvTAecHCfks3NekR4K/F4f
         bbJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=0RNpK/6MJHV3fQy7m7N2piYc0tFE+eGAMO+bOTs6Wow=;
        fh=f5msOYEd/gAUnoyokrrJmUZbbTo2u9F1M/dwedQxzyM=;
        b=UF3i0pqim7wbrNUHH0gqDlriCcTqUDqMD1M6e4rOVcOHWWP+zDeLrvzOyc4SW+kn1R
         wTj5ALNy6zIFXgD3CK+7B/3JIQQDiBqdMQkVB8DdcfL6VChWF2SlXGhkK6cOFUUfMoRW
         z9AuUE1qZfhlm8uaXf20fBNfCXjaZZmIoh0kZZUyHPvzBYWkxm3/Igu/rzdRx6WS5koU
         S9Hn+4Ysh8ALYRiJ8shfp7J73y//7nLUZN+IEJiLhAXFQf6ljE6EyLqNey0hWg2sVpVi
         hk5WC6On5vssMsnv5UXSMOZ89Rfmzh/VVXzuB2BKJOTcBkEp4RfYs6j0Vs4X9DrJfeIG
         gDTw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796122319; x=1796727119; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0RNpK/6MJHV3fQy7m7N2piYc0tFE+eGAMO+bOTs6Wow=;
        b=RXLFszeOJFN7ws8RqTRZC9ocsdjOoTRu2bFevEohamiXNRRsbdfN29tMdvyQpnKizH
         lbwTuSyhxPt6kSF0WgOcw06XXj/1bGyZ0PV5erLsz8wKuKkVxvOPNyj8OrIofCDvUNbe
         TJHScfAZtdnfWwKZsNcbH1L5UZ0kF/e8gNFuhErKlh3ziPTf77KUX5hwCrmNP/McKpU4
         prs0vgcJ92rH28nqpCbB6qOI52Zgzqv94cSKmvK4F05fFpCXEfu2nHDFXG4ky+wLpIan
         RPvPDmw42ZYq01FJ9s9hayHb2AbjcFiyD06jA/h+fqoBQxSsy33OX5Bo9Tm7JgjJN8o5
         Lujg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796122319; x=1796727119;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0RNpK/6MJHV3fQy7m7N2piYc0tFE+eGAMO+bOTs6Wow=;
        b=1Rz9R2pNNKxKrJh+Jf5D2Ev+x+dnhWaIho3FCBwqcZ/SOIzAFQkmx1z2RusAR0e/ap
         O9yrawR5HEGQKy1BYw+/Fn4/IXWiSUH1lPmUXvGZxm1pKRvFjJmBLX2wrY4M023WGAPS
         IyoZG8SH3i61AXfmnrWDcoGYwfqFJtq4gbNhGdF4krsHV/fQQ2zbo9k2BmzXdxjz8Nil
         6YcCYAya9bopHboCEdV2r/KVA9LtKJey+GCsBeVjtSu3JPlzQCQH6FWeidSKfSeTESFw
         Hn/gj8fYcejR6XDG3TmpfSV+20Za4Iba5opLCZfiKTr+QdHqsqdZlnRdzOacJ1dlngCm
         HOVA==
X-Forwarded-Encrypted: i=1; AL+hErFvl3tV+saIYpXk5W5T0xsRk7Xx3+SSU9UIqYE+te5ZtWtoIMPlq1uZ34lnZ9wo+ccKW4KwpIFAmWhKt5s=@vger.kernel.org
X-Gm-Message-State: APuU4Z/nkASgHexrg8Qn9eumJ0WX8AWpaF3ECtZD9o0ai2yJGogRXYI/
	96/Grsz/q/HN2dbHfQapMcY1f5/HfBRqxwDUWg1RKEIvDw5HnPhuIMUDpQ8dsp4SzXQzF7/mmcO
	2RIYwY7dAwfw/e5C/EjnespARrPXAxTg=
X-Gm-Gg: AZFdTZfWrLpFRMYPWnJjqa9zNuomS/Nf+Yp53hcSCyJQ1OW9SnkFa+uhSyN5B0/uAkG
	afgdY1tYEsLL88ZH4ijBpRAW/C4DMdhBvpuWPnLDPzOTreONcbkQLkzoFt84sBeEu4I3zU+HPst
	H3OOKh2tZGFozNOk961iMhbV15aW1wVCHlSsxLf0qxfRBiSzThlW8JPggKGTVRLRUydR9rWC8v2
	HtT/2bxxO2HOsntD4D1S2A4IV2mov353vSqk90iZoa5a8uB/QZtxvGJdCx+BQiPfQu86ZxnLtL1
	mTLSB00JX8Y3od1yfIMgdwzUWvbFGkPYE7+el+SxaivaK5ZbPou4gP82nWPD+dIMeGRR68Hw5iN
	CjGQR+mgBb5h6AQ8z+JQamV4t66HJxXvLj+lBMdT7ls5cKq7sZ12JZMECOObD8IYOcw==
X-Received: by 2002:a05:6808:3193:b0:4cb:f21c:a794 with SMTP id
 5614622812f47-57a0ac257d3mr39795770b6e.28.1796122318680; Tue, 01 Dec 2026
 02:51:58 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 05:51:56 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 02:51:44 -0800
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
Date: Tue, 1 Dec 2026 05:51:56 -0500
X-Gm-Features: Aa3M54pivJnHO7ePPmprNgaqqP3t_iOPvscedcgBJjkIt5ez7U0HqvnY6aG6R98
Message-ID: <CA+m4KrCh1XOQ7GzVYtUYaZ43TzXbQBf7tzhypxwVi4Mr24qYmA@mail.gmail.com>
Subject: [PATCH v3 0/2] usb: typec: ucsi: gaokun: Validate and defer port updates
To: Pengyu Luo <mitltlatltl@gmail.com>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Hans de Goede <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	"Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, platform-driver-x86@vger.kernel.org, 
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

The Huawei MateBook E Go EC reports connector changes (0x21) and USB
port updates (0x22) on the same threaded IRQ. A failed port-register
read can cause an empty acknowledgment. Waiting for a USB event inside
the connector callback also blocks the IRQ thread that delivers it.

Pengyu pointed out that the proposed EC acknowledgment fix used a fixed
port count while the UCSI driver read the count from the EC. In v3 the
UCSI driver validates the initial D3 count against the register layout
and uses it to select the port. The parent writes the resulting mask
to D2. This uses the existing D3 read and preserves the zero-mask
acknowledgment for a genuine empty USB update.

Patch 1 replaces the PAN ACK patch in the platform series [1] as well
as patch 1 of the previous USB series [2]. Please drop the earlier
PAN ACK patch if taking this version. The separate short-I2C-transfer
fix [3] is still needed and applies independently. Both in-tree users
and the EC helper change together in patch 1. Patch 2 retains the
two-second deferred recheck for each connector.

Changes since v2:
- Derive the active port count from D3. Use a single byte stride to
  bound that count and index the port data.
- Construct the ACK mask in the UCSI driver and pass it to the EC
  writer. The EC driver no longer needs a connector index or sentinel.
- Rebase onto usb-next. Keep both patches marked for stable.

I cross-built the arm64 Image and modules at each commit. To exercise
the firmware interface without reconnecting a cable, the host test
supplies D3 replies at the I2C boundary and records the actual D2
frames. For a one-port reply, mask 0x02 produces no D2 write. For a
two-port reply, mask 0x02 acknowledges the second port. A real event
with mask zero writes zero, while a timed-out recheck with no matching
update sends nothing. The tests also cover changing port counts and
pending timeout work. The short-transfer case was tested separately
with [3] applied. I have not run this revision on hardware.

OpenAI Codex assisted with source inspection, implementation, the mock
tests and drafting this series.

[1] https://lore.kernel.org/r/CA+m4KrC4-oEkg2_+_B=kn5ObqAd1ZB+f+hpe53Cmqx47LHnGDQ@mail.gmail.com/
[2] https://lore.kernel.org/r/CA+m4KrDEqZ9zRUsTTEfPNbLu2jF5XUF=u30tKE4_Z98C594nPw@mail.gmail.com/
[3] https://lore.kernel.org/r/CA+m4KrCviR01-RnsX2RkaCUr_iXHbQjObtdiUmRfZm8ooOGWYg@mail.gmail.com/

Thanks,
Lee Youngjoon

Lee Youngjoon (2):
  usb: typec: ucsi: gaokun: Distinguish empty updates from EC errors
  usb: typec: ucsi: gaokun: Defer missing USB events per connector

 drivers/platform/arm64/huawei-gaokun-ec.c     |  16 +-
 drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c   | 147 +++++++++++-------
 .../linux/platform_data/huawei-gaokun-ec.h    |   4 +-
 3 files changed, 97 insertions(+), 70 deletions(-)


base-commit: 9357829ac604c28510b71b154cb6630af81226ff
