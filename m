Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796001473;
	b=zPyuV8r1Cij+Tbv2L/oOPh0dUAPSIWXxYJVipyYelgku+ZZOaPZ3kz+7cWM+0ATsoykd
	 v8p+bVhqbEs7GrD3ripE3XPFtpcbNwXuNf9orp7id55sLaBTuvkMnRLGk0Wa9YJ4bFhRl
	 mG1DuMiDCMmsF3iC4keCk7G2Wd9arGXhFWx+vv8JNwY4DJAyNeFBETybrD9Tc5hyEjVPU
	 7UrtiTLjriZ4/2UvsyZuHOzCi61re0igpR5x6uXiuC8b2mAgeBpX7+uAgk8bNnY5qomvr
	 5bXzHonPlkTMD4DANZelYoMWjiNK8r8Zrqhc4SCW5Lu+BXI58AUwU7nbNsjEQSyBz7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=jTlXxLpKapxJdfEZbwHlTzOhuOlV2iarZYhB2ps+JTM=;
	b=harCnbn1NR5/IRLEK6KVos6i8vbiaZ2c/6cqUakrLoWMnzZphVuRkE05P43lPEk89PoV
	 LhTrUmRYpormObTYn8Lohu7B5kr6F9I22QSEtJzKzFBmi9xWdoPqaYOfkklY515gjOaoL
	 KizPrRWDe5V8caJs1NfUXK8jDRYtWyAI7qgH7lO8TjtxY9bHbVpAVgzv7z3ec1/vHdp52
	 SQJSEePOCX2A93R5cjFwEHDFd3WjtFpXPEdgr3C3bYthK/25zxzs7FtBt99gz5emAY9Oz
	 W8VgI3SeFij99/VRrM0DeBwwqLoabXa6k1GEPxs6yHZ+pZfzNZhtcxGqf5bQHb82fzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P1yADAUC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.45
Received: from mail-vs1-f45.google.com (mail-vs1-f45.google.com [209.85.217.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2954606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:17:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2954606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P1yADAUC
Received: by mail-vs1-f45.google.com with SMTP id ada2fe7eead31-7cc3eb09dd2so3134828137.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 17:17:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796001472; cv=none;
        d=google.com; s=arc-20260327;
        b=k1+zenR2dfIGUehlw8k5B53Lnzoo2sz1MhqvDoRQtDMo1JKiXCVun4cWsKmXMRph9Z
         n+kVUDgIV5oItme8THCehMTdo+w/0n0jc3AVNsFmk0Ui8XFH7twYAyTNAnp1yp4iEqEx
         9ib7UqnZZIzSP70uLcXSJ0eB753qxzyMBixf19Vzq/OF9dYO68YONe+K0h+RzwK9Jh2M
         EJ9KM/DceVdlHGtDYDTMx3QtcvY5yPLt00mNALlvX/eTExaq8cgEfaRKxgl8SJnYMjgL
         HbwGoMIJr1a7ZaJMcScN9sUC3l5aV+463v2K4zcLrFiTxKxTXus2yhhSA0XW2bQ9UGAl
         3dBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=jTlXxLpKapxJdfEZbwHlTzOhuOlV2iarZYhB2ps+JTM=;
        fh=rkJsF7Bjf/wQ66oJnpIxiwtOMbTevcE18Q0ej4Gy45c=;
        b=bUjoARiHJnogCZMR/7X79WtL9OcvOXW7KGsdrSIkFjcBruZ/+B+FU5MoC9ekI6gTWk
         qEbWV2P+wqgSCGr/fiN6/Yq61qK4GrIaqB9tFVFjjQtungtgElkQelyDZlolnz3L9d3/
         KdX9wHwb6aY26ItYW6MSRjdQsjgt2Wyj5lNGU1geGdbUChdCj2q5FOD3IsLDCW+9POJa
         l8FpD4FeRQfhP/NGCKAi6RnYBKNQrBZKKmcNs+xkdAh3KcJx8YvgWJHiqjgIT9EdVYj6
         EPRMcMjz6eDIFPqCwXlEkKXcUrvZDyk9Gtt1kGX2QrG99aqb7IAfodqJogoTgU92szfo
         1W9g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796001472; x=1796606272; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jTlXxLpKapxJdfEZbwHlTzOhuOlV2iarZYhB2ps+JTM=;
        b=P1yADAUC/fSYOikAa0ZAgCBOhqeA2inDFzSdhp2Hca3I7oVnR+ornkl54Tik+3Hvmv
         yKzUHZR4nF8PzC8R0UMNjpNP+9T9M3ZKD/I1APmReiJgI8FfSMlFrlD3BGsoTBLp+dav
         ox/rur6s7vaDIMz2wqxlP7EHyNT4SMlnlqjimmiLqlwdT3zvLCCaivM5Gnvw2dhMxjKm
         uvQxmeiMj3fpcEm+49iw9kPiso+uuOZVVWn7T8Ui3Mnf6/IMt8Vv4nzCaJYiAEiAnYaq
         6VUAdkRmAKm48Lc87oHVnXMrFcAAoZAJX0iOYpP+o6mtnoVMx7EFcNnaq3Jz6tCc1PSd
         c5dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001472; x=1796606272;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jTlXxLpKapxJdfEZbwHlTzOhuOlV2iarZYhB2ps+JTM=;
        b=PgvQRdQM8xt/bM3huHILTGdxb5kypcBD8G1HXZpS5j6KOeg9Z9Nq+t/RNzAoyfVUMc
         wCYtPSkirK4/j3UU0SX8etDlKC/SSsu9VMHR/r4yV3H2qTpvOYWYHYz4zttjrYsqeqwz
         yaadwykoDqV2+0avG9ZkhNl0/74H/xn/i5gvQ+RPB+6wGYRlBwll6D8AjkWQM+RUB+Wx
         tXVMm34PHQXF+bkbn35LEmjFxLTXWHAE9Xjcl9HiUERTsHvxZ2mxP36KLshFN2H/ZrAY
         BUYvUOqHkE+djiWXE/yKxTsIXZ7y5oa7P1QL8RpknNOBGdvBpdDnV8tEw0E/dadSxvb5
         emVg==
X-Forwarded-Encrypted: i=1; AL+hErHoJAcfF1rnghHmjIi+DombXyf9NG1TNDubr6QI1HOFUfACcs2ua2451kBaio+5yidiDUzSOJcxSbnOQXg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ck19KrFtDoj0BWts5DnMyF1O1yI3tMccvjhBJv8LzGFcKSRFk
	pmPY00PVjCZqiyhSfAnB3mx6gyuQrar8pPCO5ApXwTn70AWcRSgdHVd7Ebscb4FnegbRhcvtBAc
	30dXXHyVl1cVCzGsOl9LZYSIMd3Rf2LA=
X-Gm-Gg: AZFdTZciU1/d56cSnXxZKXF0PXbr5VyOEEOElj0UdjkwDfTs38zYHr1W5tk6iEb4KPo
	qMTTNNWPqLzYYY3VjCoZDyWOTq3JVGQrPyqR/HDfs2EDyT0HS9DgOx56H/QQi910fpR0ZMBklJI
	s9aOleM00kMMdU+3zbr2Stze/ZEapxQSkrpHPSs53pq06jhFZDw5D+xJugtarpe3u9wd2NT920k
	D7wg/0FAFj9p/CLmTP/eXds10mgUfUREfUPW0F5opfdp/K+cxF1L2wLldli10AEtnk1WtBOmaMy
	K0XycMR0nuolnr2w6xZ8hUK6ODTAyG+OohDPiOsci8hADAUnSzDMxy++b3gG7YMFB+IUuhnySLK
	G8Qlw0OTPN6V7/u1o7VvkjlOpJHNIciIEcreP1ZuK3ODvB6/diqxGla9NLhWT7/snsT0csvLkaS
	Y9/Aj13hKO3ZZZ0+l2/w==
X-Received: by 2002:a05:6102:3712:b0:7cc:32ce:4c51 with SMTP id
 ada2fe7eead31-7d739696e39mr16361732137.8.1796001471841; Sun, 29 Nov 2026
 17:17:51 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Christopher Griffin <christophergriffin05@gmail.com>
Date: Sun, 29 Nov 2026 19:17:40 -0600
X-Gm-Features: Aa3M54pHBX-qmPVoHMrb4OvXOa9LeidpQiYQFXmaN_T11KKDMWeOGaPaW4_q2Oc
Message-ID: <CAKobHXBorjJH5n9T+Jh+5tF-fDbB-QUJ-yKRbW1AnN2znrdNOQ@mail.gmail.com>
Subject: Re: [PATCH ath-next 4/5] wifi: ath11k: set the 6 GHz transmit power
 limits of an AP
To: me@andrei-z.com
Cc: Jeff Johnson <jjohnson@kernel.org>, s.gottschall@dd-wrt.com, 
	ath11k@lists.infradead.org, linux-wireless@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In reply to <2ad58e6455d8e1416a6d32b088297d606deade47.1791111135.git.me@andrei-z.com>
https://patchwork.kernel.org/project/linux-wireless/patch/2ad58e6455d8e1416a6d32b088297d606deade47.1791111135.git.me@andrei-z.com/
(not threaded: the original is not in my mailbox)

I tested this patch alone, on top of ath11k from backports 7.2 (Linux
6.18, OpenWrt), on an Arista W-318. Its 6 GHz radio is a QCN9072 that
ath11k drives as a QCN9074, running as an AP on channel 197 at 160 MHz.

Without the patch the firmware's TX power for the AP was 0 from the
first start. With it the firmware reported a channel TX power of 40
(20 dBm), and iw 20.00 dBm, at a clean start, after "wifi up" of the
radio and after "wifi down" and "wifi up". A QCN9074 radio a few metres
away heard the BSS at -51, -51 and -52 dBm in those three states,
against -65 dBm at power 0.

Not tested: a restart after heavy traffic, and station vdevs.

Sebastian Gottschall's "wifi: ath11k: fix txpower in ap mode for 6 Ghz"
(v3, 2026-05-14) is aimed at the same fault. A related ath12k fault, 0 dBm
after a channel switch, is on the list as "[PATCH ath-next v2] wifi:
ath12k: don't zero the 6 GHz TX power on a vdev restart".

The test and this reply were written with Claude, an AI coding
assistant.

Tested-on: QCN9074 hw1.0 PCI WLAN.HK.2.9.0.1-02175-QCAHKSWPL_SILICONZ-2

Tested-by: Christopher Griffin <christophergriffin05@gmail.com>
