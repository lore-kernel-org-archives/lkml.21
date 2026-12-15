Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332760;
	b=SMrWcfMPq/fUXSvDTXj9DMWPIJoJacUlq5kwsENdClO3gky28jGHeJ6/hSukGcvD6USl
	 am5G8mrBDlLRo+fOtcy9dqzP53yd8HxdQgQmo5AChSDqzHhlLNujP0WD2dbSqX8YV1rr9
	 KbDtveELSfDg+XBv1W/8Q07RMm3/3b4wudXJf6dM71bgW3wT+csPtQ47obzSZ2zrElhSF
	 +o2M7uDjGIO25s0zZdO4/r/ydmuDOuItBl8Tgdx+ake/GKBcSyjhq39BcF1CPGMP1u54h
	 YvgyFYS//hNrewbFe3epOJ8WYjKZtCRPipIS0uGERTuRd/YFNLc8Nz8WCZXDOLMbPsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=bvuRWLl1NPQVoyEHLREJGt8XVa0bhAMbmaJv+zkkYz8=;
	b=cnsL8QNtSeVRlKNoYYaHWisqYvVa+0qsRH1ATkFIxeppgcIZnJK8oC4BlzfhpIF3f9Gy
	 W3RY/ip2qpbp/lypInCkEMe14AbTzu6Dh8oa70NlgmUi9V5GWeILM7qmQp755NtgOEgC7
	 xeV58BQDTJOxRa5xUgze4wLg4HfY2SRkyt4Z3CKGQysl7uRoL4eQf/DWB0o9qKIY3d7u1
	 YVZIiEWn9BOB15mK+W31MZIBmuGJqajo92rMnLXEdJMndRELUVtZdw6EDgnaVUVpvorBf
	 EX0uqC0stSETOti8gkyn5d3G/IckZTNCCmILljiZQ1Q15IxBNRTZZTlaKTkZZOYMpJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Hk7rqOqE;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 689EA606A68E
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:05:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 689EA606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Hk7rqOqE
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso4981715e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:05:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797332758; x=1797937558; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bvuRWLl1NPQVoyEHLREJGt8XVa0bhAMbmaJv+zkkYz8=;
        b=Hk7rqOqE/TXRF3ghErB9ZIY07mrp5C8wjcvjSFyBn6x30+YazNAKapxSB4D/4uKNVf
         A5szLHD3mUDkTyhxFWNnOvo9SlqUR4QLG1SjsaZXu8+k1FLyohJYufuBKhysgNl8KETQ
         AYXcLMQ/Z25P5U6rXciklp8WESU8N/GoqUF2vI0WoWfO3v+BtRD6P7OOBUmM72+YIlRf
         Vfy7gfJJfqPdL5PwG2Q+yhxPUvvsH9ZWeqZd2G5oiiiTQNwWaCtfJUOMlCJTt9lQTdfo
         iZSzIx3G4p22fO7ARSYp0bfH62hcligCtF7WT4Xfvx4MiD5WP2Sw3kt8jiwFjLTWv6nt
         z+NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332758; x=1797937558;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bvuRWLl1NPQVoyEHLREJGt8XVa0bhAMbmaJv+zkkYz8=;
        b=C/tYpU6Po0WBodPNH/kZoowFwBLSnAQsoo5QVmQ5BlXF6QBnjV4okHxeAcmwgzOpib
         XA7mCLkG04Z3mb5v/lqTlAO1JFTaRb5zQ5nvhk/K5osZvqg3SP6EjHFxHDVtMEXk6mEA
         ZjllG3U6qrar6Jawr7ICrhTyb0qah+uHSZRQYpe6q8rLmRznBvI13yZoF6F5uli9pgqK
         T/t8h42UEkD/3n6ss9Rq6gcL7zMTn7C+VO/+gywvRq4x8GVbmCAv/zPiRo5VxFAuJUCJ
         fPB4EGVm+e7MYsEM7wKxvuhFjo19Xkl/Rb9p9N2mu6CjMsASVQZJyJyz9+hZUGKJbmW1
         Uc2g==
X-Forwarded-Encrypted: i=1; AL+hErGIQ4GXB+oLk/SheYaeS2LP6bwSb5Zgs+fZ7hF74OemORiA8Qwju7DWBevcf9028jycqpP7l0xqGBy0XMY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdF/xptFUiNOWa9oWgxfu7f7dkb+l9RiW/1Gy/6mzevPtSo8oU
	PsEQ5djl5lN4TzCvhcBf1PGS6SakSrdGiSmZ0yeSS0tOisDsC94B1BOQh1/sN/T68xw=
X-Gm-Gg: AZFdTZfidK9DJeeaekGfMUiKv13dc55F8KqybnWH6DJ9UNa7QL/EGfmGQdos9ASeJL9
	m9cDDbIliUD0MaUvBvTOv7IwSGC6EgZNRbblsm8IXuJeTXrRUNKoGwH8loMQuEpmLe9g3eIVNc+
	T50GWeNcIFwIdiKo8mBCqNv1EksWB5YzdryS2hPUR3FtgiNVcBw3P4fPW2E7n2z0a4cS0fcC/Yf
	ZJebJg/NVzcHZqX2UiVc9rtmlhbKSZNap1QOr3kGTBNDgVmnXkJP5XhdDg4MFC7YQSR1C0swniu
	GT3lYjVX3mlP5fiaCe0YJSNn0pcgm0tbhbXb/QLTi7VTxbNQWaS/j2O3QFsE4ozZ0EtrbjBWyfV
	RtrLbDIADzoXgcG8lhAwZZr1W5X6PkWqCnBfV3dI5LAJ4M7Z0BXcpZjq/jxUOpSwszOWdvl6rv3
	tVR1LeWe2T9sx7IOBs0A6d9nd1MUdAt6KGnXwKmNVq2BfoJNYk75EqN2oXY52yyb3MDpq2/r5EP
	MHpuiX3+6x8NEJdF7eMHx5Gk/d3VA+thFLZPJsHwYK22jKnB5qDUeHVQa20jQ2MZxapO/IclgEo
	NK+JQerOnVEsaihKoTU8iwbU/AdGFyZK3ctqksoxJBodqso+tf5tGgmjil+g0Wk/iEPSZlMBVth
	e8RzSVh/40V4fJTNJW97S0IxziblAG9jW0BpI+iw=
X-Received: by 2002:a05:600c:a44:b0:4bc:2bfe:978c with SMTP id 5b1f17b1804b1-4bd8c4ec555mr31577415e9.26.1797332757667;
        Tue, 15 Dec 2026 03:05:57 -0800 (PST)
Received: from localhost (p200300f65f125a087f80a665a2553fee.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:7f80:a665:a255:3fee])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd88439372sm57191735e9.1.2026.12.15.03.05.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:05:57 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	linux-input@vger.kernel.org,
	Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>,
	Danilo Krummrich <dakr@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	"Christian A. Ehrhardt" <lk@c--e.de>
Subject: [PATCH v2 5/9] HID: core: Make driver_data in hid_device_id a union
Date: Tue, 15 Dec 2026 12:05:06 +0100
Message-ID:  <f95cd99543e1f4826736a764d82420eb995efe50.1797330265.git.u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797330265.git.u.kleine-koenig@baylibre.com>
References: <cover.1797330265.git.u.kleine-koenig@baylibre.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=1062; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=zqMxFbrYW423xOvuUSFV0ywUi2MGAYTYoBwpFpe8o9s=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrIR7scbkw5NyLHREpGjwXXfdvZw3PlQbAJL8gl PX/ogL/c4KJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCayEe7AAKCRCPgPtYfRL+ Ts9iCACgP6FlOTmn/dgE/QWDRgHRcA2oOpzoRZNs/WOTQo+f5aPore+Db7j3Yym8E3xrnyjG7ix IK/TyYoftlvaruXS5Gds5//dVUsPU1Hf9/Vj/KW6eqtb/PtlTF2OAuMqbb1GkBg0GuPk3SjHax8 +Xwj6sGJIZZO3eN85RIPwMZBDD4Qrgr035hdxerdFIdz4NQ8Mm5KYBoXva1lZAQ2UFNgkbkuwe9 4w8jo+FUp9Py+NAPW3NOjcPnbXzILohk8NQHF4C+13MP/LWylvibnKsHqaubZSzPxULrGDauTGv bA77ZIB5ECpsJsKCsc05+4H0Wwn/aI17i3sNfXX1p4dAFBMP
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

With that anonymous union usage of struct hid_device_id is nearly
identical; only initialisation using a list initializer doesn't work
(and there are none of these in the tree).

The upside is that drivers storing a pointer in driver_data can do so
with more type-safety. So usually a missing const is catched by the
compiler. Also less explicit casting is needed.

Reviewed-by: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 include/linux/device-id/hid.h | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/include/linux/device-id/hid.h b/include/linux/device-id/hid.h
index e865fc64bf94..e05a8974de4b 100644
--- a/include/linux/device-id/hid.h
+++ b/include/linux/device-id/hid.h
@@ -16,7 +16,10 @@ struct hid_device_id {
 	__u16 group;
 	__u32 vendor;
 	__u32 product;
-	kernel_ulong_t driver_data;
+	union {
+		kernel_ulong_t driver_data;
+		const void *driver_data_ptr;
+	};
 };
 
 #endif /* ifndef LINUX_DEVICE_ID_HID_H */
-- 
2.53.0

