Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796090869;
	b=zVYwbaR2WK52Xv3AbXUlDlc0VrJdLZhQwPrfWNX9X69tJrtQltq9eLLEcS4WK3TgTxMd
	 B/MnYoWiYJHMwMLOmSgUuB5FP8HdPiAMpp9/q+Sznt6SrryBkbMhDN4HLWhk0392S3Idp
	 YNbkVaW8NcptIApKWy0zJCYBl9rGczLy0P03XoncgF3/lJnvbicd49dq+fBSTDZHXOPn0
	 AJrPcjwYAUIGhUW3aXAt4SVVKDMHKOLB4oAkTsE+oC0h9Nqxo3/cElnaDB26Ctz8Krkm3
	 6gbvnDEuI7Jf4d3c++A3OeB2ExSc9DV9J+MqhL+Qn/g4syX6LsZVhP1oy+G9xSPKQRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796090869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=+bv/H02SN01Y5L0umJFwWAT/GuGgJNeZ6+sbnpfYcFg=;
	b=bBnJUzyWSTsumaVd21BLq34lZ4pUtHPa4wpB1Dx2GenTh0PxQKgueJ40qGa97J3PC7WK
	 O1tsLx6NzgVG99ktk5VK5PfWscmlnCAtB50YaEPA/0CkALEuuPbo3piikPjVl2w2Ze+Qk
	 6HbzOG1uOvTWjVClwc/wBjEd1w9uTKkVLuigHVFbDTdZtXW/VO/sSYUhSSwg1poEtRs4K
	 mKo4izeD8jT+4GEBGLsCc5pPs4g71KGWrpoZ4FNOSAXmu6U4BMNRhaPn0TOCHTwxWERpx
	 5jwhuaJxpX7hPkSpHDTbNbifCOfLDX1VYo1GZW3KQVd/si9czpKeCf3lYNQoI0Jlymg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ddGPbZHy;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B035606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 02:07:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B035606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ddGPbZHy
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8b67f25e6e1so5566307b3a.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:07:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090868; x=1796695668; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+bv/H02SN01Y5L0umJFwWAT/GuGgJNeZ6+sbnpfYcFg=;
        b=ddGPbZHyZiuBxPnbGjjdF5pWJbyDnBP+3JcjYmAgfnXuN0eK4ErMc9D1Pp45GBtkOf
         vNyzJ5W2rEYAt8sQPQPKDlwQlPGoedDhY4lVEW65tWmpbMYTYYA4mXXxoFQAPqO+ZqLV
         t+kM5AQQhjJHKHKR7FvpFy4v9pknWwNBUxZaU9ZqdvJF3JCJ43qUNcFebtRTx5Lmx0fj
         BYQylzUI47rDQPH/VgqewwrUzHOz1CJ7g/mNgfWXO4cIjDMrKsDbKCK0+Hytr8aEzFSL
         QekBb0B0HjqgVap86nBDT+wrNRX/iiNkxUf3QrTa3NX5XBAGWN14aPFAUXQvo3bbsytZ
         1Fvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090868; x=1796695668;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+bv/H02SN01Y5L0umJFwWAT/GuGgJNeZ6+sbnpfYcFg=;
        b=Kw49SRJwq94rb8k7ktbZic4PFoHFOHgwYy1nxMTCc5W9iA7hG74+wzOXWxL9UXe4zn
         +eUcIAnwOYtgEIm6KT43fJENCcK6U691iVJ6FLky0XLtuTEik9b6hsdm/cgTRWe9t/3n
         5l14eddKQIynsdQfBQxAHT8ja7BM0KLXQGPETwA8MG8z7XU5OntMIxoatvZm7jlk5hBi
         WN/TMisWyMZfSo4XdK03o1DLO/YegOsOaPnH5it86+ui93mbyAxi2MwTkvTp0pfw5g9J
         08ImadBRCOOVB69RVW6i6Pg9//8ZvwgWmLhEAmXV1Af3nuOk6hERFx+EFs7bt4NvLd7b
         bQGQ==
X-Gm-Message-State: APuU4Z/uViGKffPm3Upos23Y6BKADAuvLuVXToIjnxgEry1g39GUYgkC
	7Ms+eH6bLoQzcXYNyp1ut8Q9AFt6CcfitX2hJ5jloguesrnh9M3CWp0K
X-Gm-Gg: AZFdTZekVjPyLwo/jD85iFVwECbt3qlYcFrhw3s8b7X+U0IAQKHLy/VNSVuwXeFcLxL
	WtVWH4azezJdLuZRbPYAk4C99vFPCvcAAAUeky9QSbfF188evO1tjYgREB1GbW3a/qzgR7vyhXy
	KVB2oudNVVdyHsjkXRFlutkZTlxErIwMCTVY8mVUMSt/1Bz8gFWwtni8WXoxa703GSksfT2PZU6
	QiOAdZry1PCUNMEb5D0/tH9CnyXeTSltROZZ1sPI+l+U2v64dJEGqsXKlDSz83LuC81NEeXXt7U
	JjsdshaB+Tz0LmW9I4c8i2cOtyh8s/sF5A/MYErW9so0mR91xDEdCyJ2HIkWdthGtHvJjoCOOHA
	reAz0kKoYSYOpdR4cw+NnA0ku03smTZmvTHTtN8m05+HMTUtHNCukFWpak9XoWPpymhgdv6xR2O
	D63LKhcH5lvvx1dWuWj9axsJQYktEXdYjOe5TPQfNb95OVkISyuJ7sZghASLRQhu+2mSo2gTSX1
	FNQpQ1O99uSsnjUSWtng7Z3vldeZGxTAyWxcKGAdvjOBK8Ztcm25EUEvKRMnw85kswYK63onz60
	6+8dMxsJXGYTQirVcVslbz2miH2+nJ2dxkcFm5su3XkXDe+HdeLr2jxIsfeMCOgxFI1tR4VQahn
	xBGvyh5gM/WY6PgyETbxncsplRTDLN8Yq1cS7O/+LveYwTdE6PnCpG0Sk8UolMO/vQg==
X-Received: by 2002:a05:6a21:3983:b0:3e2:97ac:274e with SMTP id adf61e73a8af0-4014e74c103mr40786599637.65.1796090867996;
        Mon, 30 Nov 2026 18:07:47 -0800 (PST)
Received: from sanjays-pc.govzhome.govindz.co.nz ([139.180.95.49])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cea7c38sm19147806a12.2.2026.11.30.18.07.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:07:47 -0800 (PST)
From: Sanjay Govind <sanjay.govind9@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	linux-input@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Rosalie Wanders <rosalie@mailbox.org>,
	Sanjay Govind <sanjay.govind9@gmail.com>
Subject: [PATCH 0/2] HID: sony: fix RB4 PS5 guitar battery handling
Date: Tue,  1 Dec 2026 15:07:03 +1300
Message-ID: <20261201020704.3545243-2-sanjay.govind9@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Fix two issues with the battery reporting of Rock Band 4 PS5 guitars:

- Guitars that do not report a battery level send a level of 0x0c,
  which is currently reported as a discharging battery at 100%. Report
  an unknown status instead, as SDL does.
- Every such guitar registers a battery with the same name, so with two
  of them connected, the second guitar fails to probe and is not usable.

Both were tested with a CRKD Gibson SG and a RedOctane Games Gibson
Kramer connected at the same time. Support for these guitars is added
in a separate series that is based on this one.

Sanjay Govind (2):
  HID: sony: handle RB4 PS5 guitars that do not report a battery level
  HID: sony: fix battery name clash between RB4 PS5 guitars

 drivers/hid/hid-sony.c | 32 ++++++++++++++++++++++++++------
 1 file changed, 26 insertions(+), 6 deletions(-)


base-commit: 720806515cb6921ab05caaa6f470f7054b56385e
-- 
2.56.1

