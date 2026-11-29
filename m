Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916501;
	b=vEKCFKkiUuhBlaReUUAps3oQpMSmusaqxFbA8wvjthkzjwE+6h1noQyMUTQPWWn3KI0N
	 XRKDP69++YTqpXBLpzyucK42ivl3cGi9EW92TXQmj/yxvZmvl2aeUdFsOrab/+UH9f/FS
	 SrnCvHk3DBBR/slQ0gQa5hGbSAg3ijSxwW2kCWfY/WXKIWRlFZXNtx5RaZ+GfJkg9joU3
	 eeE7w3dId6w6QM8elvjCPTn2ceQg2Wz/cy+XzbQyIotqbjVeg+QSH5S2PiNqsZEe1mQJg
	 /d0ouyvVCR7ZBaIXh8o4OCEqEBNy6fkTgnzzxzYkEM7rPQZJwSyO/Vj5XT4Q49WQSoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916501;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=q1BnSb882lVuZJioqb23EdRTNA+fwzwBNtHjVRDTG0Q=;
	b=l2Ro7zfdQ/2jnQWrspdHECgOx/VJgXI4CBuKwJz8f/DV4QDBrWgA0d9QO05KprFVgw5l
	 MBPa3MDXiblf4spFxbOEge51YTIkvXH1GVH2UOkTH/APAk32SQ1a7yw6WtW/FoxvhbAiO
	 4pnqvDrm6PImg3qus5o8h1pkpTOz5ytYESj1fi1v+2v55MphAkG52pR8Nxnfr/MvXbtcm
	 IFm4eHbhgLjCs/E2KZe8SRaurj46cSAH6oDev6o14sxWb0UNC02dxelAm38PH78WnYjIG
	 MA1Vm18Cn8DxHmwO4OfHPPjfpeZ3vdz9VtOKTUcLgrNw6jd7MuG2xFaK48ouBAF37BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iy9sJvQR;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AFF2606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:41:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AFF2606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iy9sJvQR
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-5366ae57896so94560431cf.3
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 17:41:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916500; x=1796521300; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=q1BnSb882lVuZJioqb23EdRTNA+fwzwBNtHjVRDTG0Q=;
        b=iy9sJvQRepYlmYl5BsL7hitakKU0E+Z2SWD7izbFnwY+ndrBx+pCllWYJ5cmEIsw0y
         7ooqtIeFyOf1YSFCCUcg7/bBzfFipzbM5uTfUEvMxWZ/wYZ49Yf3Ei34saPaWdrSuyCu
         lF/YDsg48JhBEkjvH10sQoMok/W50Cafw2NuSfe/jxOsCf9/8XCfbHnV0BNqozvwDLt2
         lIwWPIo0f2RU/jL1ioXHssVdnaxrILczEQk0i5L/ZGhaGiDzABQY9KiqxtVxopzlaqWi
         JitI/Hpn695YcGF70EQ7dejJP2pCLwiVWFwbIP0If9xDSfy+YVk+5xhjqQc7AoLelKKk
         3PyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916500; x=1796521300;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q1BnSb882lVuZJioqb23EdRTNA+fwzwBNtHjVRDTG0Q=;
        b=bCC8VfivBln7Qi/MOWyHumSSa5z/CxpQ/KmE6ITxPlC62Z/3HKW/eq3U+p+3wlK19r
         u9M3bG8Wcgi9Ek21Cz1bsmgg9jFZiEnPrfRcXGtLYTk1RR0JRBqh1auWSKCBCk/+HjnX
         P20kd3TxtNefiDQawdas+ziSTMv2uj+dAig0R9d2KrwVxGWp5BmiexLuUYsRLp77hyH7
         KJSsZvef5OLKQdb7nbICCZjVrTbJA9ZDHxVohu4TEWI0ZzWIqbv9yBIdQo4sqX+rw7FQ
         2oidZyb2+OWqU464Ph4IJdzUJEvQ8+yzDKs4LyZmUro84+som0J+LRsL4S6LoGS1ScJE
         y1Mw==
X-Forwarded-Encrypted: i=1; AL+hErE7O7/7ELO03X5MLtO7kQ8+saQ6DCweH0oIiE8sq0bf8tCRfCA4kKnNQqPqeFiUn43Zrv5I4ml8Z77A7os=@vger.kernel.org
X-Gm-Message-State: APuU4Z97pEcecnB4S2h2OROfe8xLGUh+8GlvDG50Tjnqy/dV3FOtq4od
	X5lPZk/adrBAqK1D1hxThu3xbyf6uPwzNrhMNITRqbld8BhTu8oLYZ5D
X-Gm-Gg: AZFdTZdTkCwMiVBOAED9uacGxOwxXHn+E0UBXmJcs3uYtmZW+NaP62zV18n7Ft+cP3k
	kd/4SMc6b8TgvXi7htOckvp93FMgJU20+O4e2ZA4Cs+laTm0O+zs4qr2Nr44WSOPIqaQYty6fO+
	9mtiDUM9WQOCutd8hWaqLYBG7he1l8/mkzmcQTWhJhcMUHqMzjXhsakuftUZnWaPZw6vJfMgsdO
	cmK1SGo9XwAaD3tWnkZLBA8Yc1bF9QzSSrIgJ7nO5q1DqIX+8/RAhYcotugWGBrsyLdkOT96RTR
	sRsOhyFcppBeGfFcPbFxrbqha3J1wmkxMvvTvDFpBrKHw/2UcF6bFH7HeG2Ibh2BLYozZjsS2v2
	BviIzIPLZ3RNp5qhCS7FTtGnP69vqEqxXKjff8cvx1DyH/ixwnR0gO/kfdQggaeBx4VOwYXqmto
	GWc9wWF8VHT69mSOENixm+aj4puNUhq0F8OJOhREDQ84mN28jg71wKUMHFF1+veoE8cXsfv7we+
	aAsOl1DfTpeYpQ9RWgSUWheK1+Hp+hVXUt4vEAa0IiKZp/9+9+bGDXDWlRpVYaKSb0aHdrcAfxE
	uVLuKYX9kGWty6XbZAilJztGHpBnC910cbQl1/KXpruj5swbn4IVi4yT6pv2Mikb0za5AASAElO
	VL9l/
X-Received: by 2002:ac8:5706:0:b0:55d:1944:a29d with SMTP id d75a77b69052e-55d76a6404dmr537945331cf.40.1795916500412;
        Sat, 28 Nov 2026 17:41:40 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349d0e35sm255218016d6.20.2026.11.28.17.41.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:41:39 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Thomas Gleixner <tglx@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>
Cc: Andy Lutomirski <luto@kernel.org>,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH] entry-virt: drop the vcpu parameter from the arch_xfer_to_guest_mode_handle_work doc
Date: Sun, 29 Nov 2026 04:41:37 +0300
Message-ID: <20261129014137.57428-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The function only takes ti_work.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 include/linux/entry-virt.h | 1 -
 1 file changed, 1 deletion(-)

diff --git a/include/linux/entry-virt.h b/include/linux/entry-virt.h
index bfa767702d9a..8b48a31aa1ec 100644
--- a/include/linux/entry-virt.h
+++ b/include/linux/entry-virt.h
@@ -24,7 +24,6 @@
 /**
  * arch_xfer_to_guest_mode_handle_work - Architecture specific xfer to guest
  *					 mode work handling function.
- * @vcpu:	Pointer to current's VCPU data
  * @ti_work:	Cached TIF flags gathered in xfer_to_guest_mode_handle_work()
  *
  * Invoked from xfer_to_guest_mode_handle_work(). Defaults to NOOP. Can be
-- 
2.43.0

