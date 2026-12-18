Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623430;
	b=xLQ0S3olsOx63PjQ3S3f4aP+tmaTo2CZn43IY1TxHJHQhs3xpBLtS0RCxME3KwSIQJ4w
	 JD8SO6u1mpoDIeFqzFNKm6nubfJVFvqDJBMByAj/8Pp56AiU1UZlhxPIRS2jrSV9BzsMU
	 Vts6N8sYEbAmPJv6rf3ONmkQhvlFf8qVNY8+jYPJTj+NjAl7crN54L3oa5E3nXqtWZCuY
	 oFwx3Ljse9wYg+qmIiLfzjMQL5XYSBFyvoK0oGPgkWvsDE7mTYhS/b1oSpCxCIvPc92Jj
	 dut3ac/G8i++vLx9uAmZU7rysCnGMBMPTyERlLqt6AqHOYTBKwm9ulWPyHf9Eat/kKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623430;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=FxfQz2v7uR2HE3Ibl9w8Use6cy2P89wT+ugSfajKWTA=;
	b=otGSA8dH5OKHkQhPDU++p4VoXOWPObDBxQcRyMxos/18KR7cc2Yor5P4GUwg2v4tWAh8
	 XRRA5fCLnyof5rDO9xcGsdbT3H7jal8Y5o3Ry0ZxfJY0B4zPr6xgO3uxtKe46tZ1VUw4k
	 cpL6QEzZtCTomTFtJAuQzpLLplJN0+IMW/KC/oPkY1ZT0YmmL/GhcBWi/bc+l68SVuhvf
	 zGpC8uk1l2j5rN4BOWBOR+pmXHBGoUBOCkxqz9caDKcxdzNaJTogek3B1bZwEp3yBwe9X
	 cElIyOzvyk6KNeuRVE20OhtU9SYEm3TGZMsvMsF7Dt05nGakdnilt13QM+fCQ0bW+ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ZbK1bYJZ;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6DBE606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:50:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6DBE606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ZbK1bYJZ
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b95681ea37so1225956a91.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:50:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797623429; x=1798228229;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FxfQz2v7uR2HE3Ibl9w8Use6cy2P89wT+ugSfajKWTA=;
        b=LHwiXgHZ3E+9T024GkQah5cA2TvtVMrhDjMDfbJG7ZcYU9xwuj5sje0xh5k75XqjqO
         QGQ5SGT0utMnDWodOfDBZtsRHz03Ekaaquf6hctvd+JZHZ9GZgyJS61NUpcDCJ5fIKBQ
         W4LXVqSevwWCFl6Kmg2RXqWu0w1/0HwQH7vr+G2YZ1tM59+nOMTS3XNyE7TnZFbZn9c0
         LCev/oBrgmioalFm6u6NG3AhYRu1pRR4+5oUS6ILCkTGNwbsfZnMkGIhS245mJ/CBahr
         +FLHtpW2V2Idhk+Yp0P8aHyej53qPL/f+CNRltX1mvevF7HP+9GFVY71goUCMMoN04Nt
         fgnA==
X-Forwarded-Encrypted: i=1; AL+hErGHFVm1gOOW7dpceO+zpPPEsQQ/qZiqbt8xxoJmTE8z9TBOLtrrupUW+/kujGODhJjJTjDE89Y1K2b8Pyc=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2ZudMAkMixpQNNJptp0KpyS5ap6oPyqNwzE0rMgxFZgkXcDFX
	5qTUJBafRNju4/C7hFj23V/7VEi4MoXFi/ExFst4qo3978r9xAM8/GhKiJWOJlAQ9Ag3WIcwlHJ
	950X4l6Z66DUa2vlKJcZwVVRL3G+PgIqRzzcp7j7Z4M6F7YOyOjo8Pv1aDMAhT9W2rWvKgHv+wB
	3T6DRWi7McFlBDclVl/fQMDptARCeLJRAJhiAuUdoDCGRLdA5cdz6xinWZgDt68rQT1hennmvnH
	1lv5vU/+Fc5STC5uZ0e6g/qmQ==
X-Gm-Gg: AZFdTZcDTfs2UeudG6DhT1HBgludWXnqeVx4PPU1qoGAX68rktmatOcHlXHWVRSU5rX
	D91sRQ3COhcIRqcJWyyaEZadHvgFUJaA2hh2GZ6PYf435jkkO+fbidof59hsLVw15eMVcovbTG+
	zTn7ESA3DC9ILYAN0GVRTAamzTx1jlCoh4b7mFmwQuu/U3tL+010XNzyIY1JXZwQh1qUnZY62zD
	nV7RFkx6uCAYksFSyQRaTAliUYSks2U5gdTMZWCoTTbahj91cryNdCh/KqY97mVw82bUyV0/vrA
	VrwbPSF/aI0cAVwv0rFo10PibILEjSiroTdzKgcGvRI6ht9TfKbyqTSHoSdNcJt3AYt0QG5eJFO
	K8j/VamfjAKo+kbseQehDiUKWVLdfN/Ux74iNu6im6szgsLZc9Ldyak0xwLAXirXU9HQiahUZaC
	LX769NyaPOnKKSqDNg+FV7f8p8YREprHOWkj+cZ5UIc8Gm6mU=
X-Received: by 2002:a17:90b:4c:b0:3b4:916d:a141 with SMTP id 98e67ed59e1d1-3b9702165a6mr5090017a91.67.1797623428967;
        Fri, 18 Dec 2026 11:50:28 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-6.dlp.protect.broadcom.com. [144.49.247.6])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b98c57aac8sm702978a91.4.2026.12.18.11.50.28
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 18 Dec 2026 11:50:28 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1383723dfddso2832184c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:50:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797623427; x=1798228227; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FxfQz2v7uR2HE3Ibl9w8Use6cy2P89wT+ugSfajKWTA=;
        b=ZbK1bYJZoKjvqN+K8ePuTJgbQuwMuICOKSWsqrJHmZ0oPPCa7vJ7zNJ2ArsU6iVnqs
         0y0O5wMU/+eMs/8SqkEt+kg6pqKAfBI6SnlanvMFzDx6l2Yy4rx4aZMiAMr3TQEjey9/
         rln4+k8igpqMAN6aCVEZYD/EAT7ESXBYX5L44=
X-Forwarded-Encrypted: i=1; AL+hErFYlxAUD85dx07085ACzEeSEAzghG41UmTzXJgOr9w23EfAktB/eL/n9JurhGFDAuYrUNjUxauxmOtWNWI=@vger.kernel.org
X-Received: by 2002:a05:7023:e46:10b0:1b6:15a2:1af4 with SMTP id a92af1059eb24-1bc0b0ae653mr5696757c88.22.1797623426972;
        Fri, 18 Dec 2026 11:50:26 -0800 (PST)
X-Received: by 2002:a05:7023:e46:10b0:1b6:15a2:1af4 with SMTP id a92af1059eb24-1bc0b0ae653mr5696710c88.22.1797623426142;
        Fri, 18 Dec 2026 11:50:26 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a59c5sm29342670c88.7.2026.12.18.11.50.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:50:25 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Yogesh Gaur <yogeshgaur.83@gmail.com>
Cc: Johannes Berg <johannes@sipsolutions.net>,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	brcm80211-dev-list.pdl@broadcom.com,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH wireless] wifi: brcmsmac: fix shift-out-of-bounds in wlc_phy_compute_dB()
Date: Fri, 18 Dec 2026 20:50:20 +0100
Message-ID: <20261218195020.1911671-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208125930.2171-1-yogeshgaur.83@gmail.com>
References: <20261208125930.2171-1-yogeshgaur.83@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On Tue, 08 Dec 2026 18:29:30 +0530, Yogesh Gaur wrote:
> Decrement msb first and read the second bit only when there is one. The
> dB result is unchanged.
>
> Fixes: 5b435de0d786 ("net: wireless: add brcm80211 drivers")
> Closes: https://bugs.launchpad.net/ubuntu/+source/linux/+bug/2175538
> Assisted-by: LLM
> Signed-off-by: Yogesh Gaur <yogeshgaur.83@gmail.com>
> ---
>  .../net/wireless/broadcom/brcm80211/brcmsmac/phy/phy_cmn.c    | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)

The code change is correct. The Assisted-by tag is no longer part of the
kernel submission process. It would still be appreciated if you identify the
tool, briefly describe how it was used, and state how the fix was tested in a
reply or cover letter; this does not need to be part of the commit message.

This long-standing issue should target wireless-next rather than wireless.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
