Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796685038;
	b=Lq6kdegPCG9yB3QUPVLl1ujbgcE6HNzd7uvKkO5O0HAlCpKsV2fAA6Yxb5AMBEJOhaDt
	 iQDfMIHiurU2XjT3PhjsSZ98N0cQOgH62fOAnhSl2sngigKbc+/S5EHUdu94s3xIBL/yx
	 DIHIOTuBzXbMuO7PP4Z+QP/I12jg+HIiWgr1JyR23tl5YqLVlmzqY2SQHL2RjezEwDVKI
	 crbYO7NpsY3rd4ovlR+oBb+i7AekRMTOTSXJg2vEHb54KYmaD0k6j0I/0/KnRzvkJgxtm
	 e7gMuxNFCX1bY9bORk53ccUfeyE91nKuBBKaPy0C8DyW5nuPqWJmpa9WkMCa7ITDezg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=xhy9yxMRDWHb8bObzt4hzp6XPYSzn7VbPT2f0Ds1/7U=;
	b=pbItnKm+k/c3U9vLtUIrrmbbgatyKgX6oPZJip8ITfX5wOdZei73MSQfqf0QGlt33kEw
	 MfbXl599WIZXODRo6J7ZiD4dup4AmQtzpq9KvN2NX8J2Y8JvchtZWVDb24fG3GBCRcKTt
	 02WEWy35rv6tffV7lSLRrN/EA65nhCGukznaevej0EXDYeosBLPMi6yEDVP29b54fTlcW
	 cr+WUxbcJEIeMY4nBLWwCIhuFn/L8f9vb2QU9bTcZIiOhnIg+ixMIFRxTNUdx6EvorlmE
	 umBHUzSIusY21H5du91sLQ6OnFo5eYkSLChMdH6RMd2gAxVU9zqdGNM++yIB5IK6gGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nVEz3WZE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2733606A32F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 23:10:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2733606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nVEz3WZE
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso4974856a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 15:10:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796685036; cv=none;
        d=google.com; s=arc-20260327;
        b=lzHHkcoF6EnOrPjIGUXmIKf+jKKWN7v+BEqfxih0AcVBdu603UViPzakvI7d70sLXv
         oPkODoHgDzVvKkVvXMEUwrOaz9f9WTnce0XP237EyPtffimy16Q+j7/ht2BgBOld0KsH
         8D01ZNypyyt82N/RLRcbT65dhcHBtY3HMMSZ3KWwWaqmWKjxKvq0Mch8sE8KG45qi5CM
         L9ldgsTPy4YGFHlbBPGfvYINWxy7arAAOhCVvZYLjJDHpwJBuS0SvVom/bUnMeT21Xm2
         19VKnhZbOj+QMxGqWnnI8YxFsPQfbyp7dwcrOtDc7YjXLIA+2mbvCIGm7gAViIZQnI2e
         pdjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=xhy9yxMRDWHb8bObzt4hzp6XPYSzn7VbPT2f0Ds1/7U=;
        fh=O3Zu4BVh4REhdXW17HjDlAcpFdfSNxKWqvhWTzFvGjU=;
        b=Lfml2jpa5BilYPcHM1l2h16cpGLjS984V7WfHsU1VpJE+kbRM1Vld+l+91G9XMK3Jx
         bFVriVJfLsaCKpOfiNFYmaUymnOuCUHeTswv/a8XKLtEvmAItGl8zT4AI6N803et3ISZ
         254f1Ahcq8GYB6MR5UIhxmPwSmrsFxX0YsbOxdf+5K9B5nwPA1mPP9EqppXWar/W2Yxe
         wVRN/63Q/2JHVNVtGHgYyvRDzjy8fD7LxxB7qmW2QIQUOlB3nkc7DQih5Ea+YzL5bjFm
         ix1NkZatlykZhaRtFUfjB68xrufvP7lxGPjYWJq8Dkc++PK2zqhLuOzoRmNmB2FoGtYP
         iHeg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796685036; x=1797289836; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=xhy9yxMRDWHb8bObzt4hzp6XPYSzn7VbPT2f0Ds1/7U=;
        b=nVEz3WZE+Fg4hMo1ac0b5tsbbpvE825c4xIZ5Hev/TPpmZh8vkLnlsLeu/dG2O6Yle
         woCjKUqpPun7oIHn6sZhpEJ1u+s4j5uemi9mMIXU1PM/InA/AkYorF2eq26QcuW0oDtt
         XewXKvD1syMvYJxRSiVVKcXVB8WZVT+G/edOTiMA1B1Cd2ZBIGZDgsfsqQCYxZHEC36E
         3POuBXs85xEEQmFgra4p/2srv+Nuh7IX/QTKBAlKZN7YL9XH6rLNijaS/77WHZ5RZ5UY
         wHD485BludFh4s+u9uZDjINH2bRUYu7qXv13ocFuSKWIJgwU5FUWRfvaeZv05uhUz1dB
         /GdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796685036; x=1797289836;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xhy9yxMRDWHb8bObzt4hzp6XPYSzn7VbPT2f0Ds1/7U=;
        b=jjiU3uU2z+pbV+AARaEaKiYDKmq+0VOEzcuPG8fiI5aurm5lGxYi4yB5ZsLtaFdm7u
         3A6TUS7EExbjdTnceaI3M9vd5+HW3SrAqS9wcaJU5rmy/J1H8+WNk7ke86q/u0L6xIQ4
         wyPXHDgbfV4ioOgdTBlWyTAg6XlR+Rk5ryh9w5BgYmaw8JFz1eWUx+QutBK/YCD6eWuX
         SIdouhQ1Qg+PHKYzxqGg1QjafqyEKuxQTU71GhsSuv4tDb9axSFehYHTeawQsssDrRkk
         vt/3+uIG/ccP5Fq93DCLNJrHOUg/nQK9X7u9oIlgBLlkgP6ViiTkjKkOyyqZXt3xJynz
         W3lg==
X-Forwarded-Encrypted: i=1; AL+hErHZ07hqBGdtdeLoNvZOmGAMXT3stvMWnWdg22o09uKUlgpR84wyWM0v2dmJu8E1CdE49ftVrzVVBsOrIEk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHP/N73ycEeyVgq6MN6VH8PTUjzFDlLCR8zy00JHlYBHOqlQX2+
	q0icZJyRbYwaWQg7LqTGu4tmAs9Iv0v0qrYQpHaXUcR0uRLbzTGz5x8A6D4w+x9kd8/zT9/bc7n
	pxPC4AAY0XUPBIERNYtQdPIIICkgvxQ4=
X-Gm-Gg: AZFdTZdhrvVhMwoOkAthrlCqMKM2Vhp1fdA/2zofgkR2yVENIb0tcJagngeeU3H3gam
	ZbK7UftL3utxl/nPv2qh9b9DX364H0spkYtusSqKgKpDnP6aO/h7ah9Oostsn5X4WS0nUKQqEcP
	3km7k4zSTYmMPWrRiWfJJBLnSb3zJArtEJ7doLUsEd6T7U1a/OAV+srOP/LzZQYw56ZAjadTTmZ
	JHL5APsYuoyVipJ1QmMc3DfsoSuz6cguel0i9HtV30XpKTA6E2VlrpoyxQek6ci9YeGcVsQkg5B
	3BO74W7EuYhykQGjhOCDFJghjoGc8+z4zYA7sm/kdjBL2teiPudhqZ78/Ha2DDrrAFfWV1Biu6s
	3hrYFTv/whQ4UlUOB7QaTxX6x96kTCq9I8f6pDDNtpwAbwLJNCQ6pi+EMTpsgMS15g7cqrS9QbN
	ZL3guABGeshSUqW8Y6I4kSj7yFjLejAQSJNL3itD9yoWWYPAhC
X-Received: by 2002:a05:6402:5410:b0:6bc:a8dc:54d9 with SMTP id
 4fb4d7f45d1cf-6bcc192c276mr6726863a12.22.1796685035890; Mon, 07 Dec 2026
 15:10:35 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Herman Semenoff <germanaizek0@gmail.com>
Date: Tue, 8 Dec 2026 02:10:59 +0300
X-Gm-Features: Aa3M54r9z3myaLTCKs-boRzyl-rJrZVeD6QHQ5CWpgR1hNMkCWSrzuyqnrkhtJQ
Message-ID: <CAMnMt5Zj5JFp9vw=1iWAGpa9K_jX2g9JqGPqC6GRftOKkTDeJA@mail.gmail.com>
Subject: [PATCH v2 4/6] netxen_nic: separate TX and RX stats onto distinct
 cache lines
To: Manish Chopra <manishc@marvell.com>, Rahul Verma <rahulv@marvell.com>, 
	"GR-Linux-NIC-Dev@marvell.com" <GR-Linux-NIC-Dev@marvell.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

From c0914785a404a28e8bbb61426b46504f5d8f71c6 Mon Sep 17 00:00:00 2001
From: Herman Semenoff <GermanAizek@yandex.ru>
Date: Mon, 7 Dec 2026 17:20:34 +0300
Subject: [PATCH v2 4/6] netxen_nic: separate TX and RX stats onto distinct
 cache lines

Group TX counters together and place RX counters on a separate cache
line using ____cacheline_aligned in struct netxen_adapter_stats to
avoid false sharing between ndo_start_xmit() and NAPI polling.

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
---
 drivers/net/ethernet/qlogic/netxen/netxen_nic.h | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic.h
b/drivers/net/ethernet/qlogic/netxen/netxen_nic.h
index a8100bf19108..839c2ce1eab9 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic.h
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic.h
@@ -593,13 +593,14 @@ struct netxen_hardware_context {
 struct netxen_adapter_stats {
  u64  xmitcalled;
  u64  xmitfinished;
- u64  rxdropped;
  u64  txdropped;
+ u64  txbytes;
+ /* RX counters are written from NAPI, TX counters from ndo_start_xmit. */
+ u64  rxdropped ____cacheline_aligned;
  u64  csummed;
  u64  rx_pkts;
  u64  lro_pkts;
  u64  rxbytes;
- u64  txbytes;
 };

 /*
-- 
2.55.0
