Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199515;
	b=nQU7iff3iuYRHHJF4eeClWHwmPX5rNMLhV3fJ08Ta+LjtrnTT/MlmuEIXMXJZkW25BEN
	 x5GEWb650xLGdGGNuSbmRS1xDTBv+zqwv+0lB0BWhhtlF9MDvTByWBrLyLq8HjCMNPF68
	 yR2/Cq0jvsp29kzAkhQJWuefH6KMgkYJEaCnC58vNcYwlGzWtgz/Yoj7bBL4ATXn+kba+
	 ZG2L8aMR17jx6egCMeEOKJpLxeaVrbbt4D29Z3sK5OHUQchfgm2qmSiFGCDUrCdf1p2KF
	 yg7pnqj6C5Dze+7hj1xGGA8kYDqszSQ9bIjvkDaJhV2waoxBDXADbqn86ZIHjfCQrwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:From:To:Cc:Subject:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=BEwgJka/P0zTsXx5QtSLXWMW6NFjTjy/9/zl10wbWFU=;
	b=ixtbnrJL6ut4cm7cvAPal6VVH+3R2TcYnSqN50qLDLzAmckUNCnKlJG8d5/UB1QXBqAu
	 xShdJGUQDL3t7RKzk+hQQqav+oQK5aAV7FmC0a/gulj29bO4OrwWkxnEN8HL56aph10fz
	 iGB/KYk4g8CvJIp8Nmet+i6vq/nKBHAKM3jrolbcLqB+mnRm2E4ajr1SU19BWcl6yxVlu
	 8aTqsWteuH0VN4SnKri9/mV8ELK34i1+KGMQffEFlMuiTCLgtUpKHfkPzn4g2rfK6SVQn
	 dR36vNX1ylvyvXvkCVn377NbehLWb2mWSnMboLULhnpa/GcyavhlG3Q5HbDrjIyzKnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=cmXkKDt4;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9095C606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:18:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9095C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=cmXkKDt4
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-385c497bfddso1397246eec.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 00:18:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1796199514; x=1796804314; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:subject:cc:to
         :from:date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BEwgJka/P0zTsXx5QtSLXWMW6NFjTjy/9/zl10wbWFU=;
        b=cmXkKDt4fweUMgN1cWViwT1RumLbnsh1GjgSBV4nNje3RkS450FTh4kcgY3BE46Wmp
         nSO8f9BZLwvoztfxYk9Qguob1QwMjlsMTzg3a9ehETC+pNQxM6bD+ffUzMiUPROAIJEE
         RA+LT9PjTH6r3FvpUTjFpQ6IuGnfD0KGOHyUbDC0nmuWkCiMIWFdkF2wAZ0i1605PXxS
         PeZa8LBt/xAYCUunbd0i2ZdSW7PQnc+KvjPS24EY4GfZorzjh7JeKa9mh2Rrj+oLKTMQ
         Hm09K92oBa1V1XEod+VYAYKEMTBeuxs3CIpJJ++MBum2K/p85JhOAD3v5tByTTkoNDWw
         pJ8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199514; x=1796804314;
        h=mime-version:content-transfer-encoding:content-type:subject:cc:to
         :from:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BEwgJka/P0zTsXx5QtSLXWMW6NFjTjy/9/zl10wbWFU=;
        b=SzXMWgtxutvID3ajyZKvPeYfWif3eCjB/e/7WkMR4TroycLyWzueU5oJzpEekuOrM0
         +mnyqljohWzccUaA1xiC3x7pAIZgNzaavrepBHeNnkeLUFbo6JPIe+L2lVB3++XugS4Z
         yMRABYjZ/tRBEAjasls3ChIfwv4pbOoCmdwkY58kTFkfbedHxUunI0NlSkMOTnWx3W8e
         26o9KvXreWNPs/09bz5OwF9zZuBsBN9Vl+thVyhaIs9+qJeXuezkn6ISsVm3LjdCT3GE
         LkVEL9B5yNQyfc1PTKXnY6u3OVIXm68h8YltdPjVNcnFQt+bH7ScwssetB/81dwKSGI0
         7CWg==
X-Forwarded-Encrypted: i=1; AL+hErHKDNoQbPf+FF9qKqkJKESVgYxYPlEoC20+099yzd24Fj2D7uuNB3yWFdQNT/TbgIPlHFJzDDWruI0rB1E=@vger.kernel.org
X-Gm-Message-State: APuU4Z8X826EVXNXiKYFqZSmbF29aHsJaFYCHiW0Gz83KosHG2t0t5aI
	f3+Y5nbv7kZxn9H0bnM4PrV9kD2iF8HT6qZJ4g703lmXNo+arhF3pkxDL9xw9bcPIOp6nwqfdPL
	GpkvtHR+S
X-Gm-Gg: AZFdTZfUKW8djgIZqxN2a2WxuwVMg0X0bWkHiXSyHzRxOCDCKj5chamkIOIjBUeTXuE
	OeikjWY9ZbaI+TLWtzt/NNDGVsVRm0j9SpL59O+AjkS3ais4vnDATFjDeHuJPOZ+cyrGqb2dLTi
	Ka1OdOh2FGrqMpPsJhoDqvno/Ux3mV6WeCsRS9PYrADje+jsRJMB3K/6K/+C1ajcenKDzqNaumu
	fmpK79I6Yk7HXXDvpMTImYwUvMweLkBW/G6raatdtRoPuvah44ubBOelabpn2XVJ9kukL2mQUxQ
	8PdCzwkeheugbAdix+JrlR8lpygKSbzhFie7EVBjw93oKwgsZ/BK28Wa9IOPyt1+iBfXxfzX4GB
	02e3a5/3VGMhwISmYA1H/tc/AYZBADWV7lorLojH4kveX8CUwkbMxZZLaunkxbXlU0WOf74Kpq5
	3kduE5g4d+oTdF6nXrl/eVG62AOWbAJJigVb0AuEIOA95GWxPTnlZBLjTijrjaRJoUvd4uq0GlL
	h8jot154+5atC8e5k+X2ayCIAmRXWSChmSEjJy1U+WTCS4CfrMTUtw3DPG6J8/5vNIZs3JMtV2Z
	lx4kxVwzLOS+4yEriiY=
X-Received: by 2002:a05:7301:1a08:b0:386:a698:6755 with SMTP id 5a478bee46e88-386a69868cbmr48817680eec.0.1796199513386;
        Wed, 02 Dec 2026 00:18:33 -0800 (PST)
Received: from 06-sysrq-toggle-double-register.eml ([2607:fb91:4185:7cd1:cb94:a89d:255b:5c40])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7fc3sm103400831eec.8.2026.12.02.00.18.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:18:32 -0800 (PST)
Message-ID: <6b0fd458.e5646aef.135df4.76b7@mx.google.com>
Date: Wed, 02 Dec 2026 00:18:32 -0800 (PST)
From: Rahul Priolkar <rahul.priolkar@asu.edu>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, linux-input@vger.kernel.org
Subject: [BUG] tty: sysrq: duplicate input handler registration on v7.4-rc5
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hello,

On Linux v7.4-rc5 (fe6ff8d5d675), we observed duplicate entries for
the SysRq input handler on a defconfig-based x86_64 guest. In each
trial, we updated kernel.sysrq and checked /proc/bus/input/handlers
for exactly one SysRq entry. With concurrent updates, the handler
appeared 60 times in one listing after 98 trials. Updating kernel.sysrq
requires root in the initial user namespace.

Our reading of drivers/tty/sysrq.c is that sysrq_toggle_support() can
register the static handler twice because the enable-state check and
registration are not serialized. Does that match your understanding of
the failure?

A debug build with DEBUG_LIST and BUG_ON_DATA_CORRUPTION stopped in
the first run. The relevant frames were:

  kernel BUG at lib/list_debug.c:37!
  RIP: 0010:__list_add_valid_or_report
   input_register_handler
   sysrq_register_handler
   sysrq_sysctl_handler

On the unmodified kernel, we ran the updates one at a time as a
control. All 3,000 trials showed exactly one handler entry. We then
tested an rc5 build that included a mutex around sysrq_toggle_support()
along with our other candidate fixes. Across 6,000 concurrent-update
trials, we saw no duplicate entries or kernel warnings. I can share
the candidate patch if useful.

Thanks,
Rahul Priolkar
