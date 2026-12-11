Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001632;
	b=ZzjKfU5TN1sNyvEWLEV0ML+iIvydCahs2/PWPMpYZ3zY3APRBce7eWAmhNMymngAvz+J
	 YhCgGK3+Vp4L6ov2nv6WI7koPX6N4hVIGlIvhcI860PMahg7VXZ0A+3m756Sjgk2ALYrd
	 gG3aV1uowz1NaGQzrsf/4O3P9E2TU+ymCkNnggX8ZZau9EKn1jsJpqJP8Xv8ZpYWSAHXU
	 yFmIumlldOuVqO4XJToKTtF71Kye5pbo22Gn3e1FRuIdDupi420mcxfDORcLFavNgOKIc
	 5YnL/+/m7nG8qcn1q7sLVconuQpawMKZ6CE7rMiXYmKhGdY2U/bzyeca3ociSw4YDlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=BBfRRQhk9Gq55znNnZe/pI+jXcONR1tpfifebgOhLzo=;
	b=DH852i/2jTZLeBRpEMRsK/xs2p5M2jVyyKVV5gqUf5mHhO7Gn9R/jwBDU/LO2DmyxDJb
	 Qam4/eZ9/uzVzn/uabEej+4MOXCBoPF5YtXZqc0wBArW5jF17iot3ujlVQlJtc2ARhw+P
	 rp1iiEjIrk+iSHE1StytlBEreQPif09cIpYWoPux+GsL8ECPcDQs6fd1dZTrV1j62D+rV
	 5X6ddCf31yOEaiuziZW/PUy829FrnddzQspAK4upeiaomNLTjsOcioH7Zd2zqEFy7isEB
	 M/FBqw9DvoPZkvM25A2YBk05gXx5Kzvjqv4/3DdfTwp2UVoEnpUynHRI5ZuxGFrBPSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TlVzS7xt;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 055F4606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:07:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 055F4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TlVzS7xt
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-15ea896ddc8so1364235c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:07:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797001631; x=1797606431; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BBfRRQhk9Gq55znNnZe/pI+jXcONR1tpfifebgOhLzo=;
        b=TlVzS7xtuig9A+d7Y0C/WiWYj9ELjwTvRF9Xk4f24CJ4q8DFTAgMYzROj1sY5U4ygR
         KRhtd48L6NzU4VLS258wtvWPKAL5qyKotQ885SZHULIz+3Z6MW3TbMXw2U6L5jUvakPK
         kUe72yLsFS3bZ4X0RASpIYB67yZyRPhchOFx40z2h3ZSD+jiQSvQbjLPk+mHH2ei71fT
         KZ/CsbW3wWgBmKS87Bn3KvkeNKXet6013L4RT792j1uEKl1g41Ki+BKSplb4JsaBwh+O
         zhmR7XzzSx3lbSNsMCKJZ+++xMvAGlIwFiMK/Q0BNboc5qmj5Zf/kL68z4nBKOvFrYw9
         0KyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001631; x=1797606431;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BBfRRQhk9Gq55znNnZe/pI+jXcONR1tpfifebgOhLzo=;
        b=PkVOHl/GpHsLxGMYUo3KjS6gD6esLs6kp4PUtHSiR59IBT/3WGcb49JoRlxxSpNXvu
         UE+XImQNJeRGKHuAalvg1h8DXdgFp/zesfZOHKmPMGKTfXNjm+HsoBTUExtJhi246+n/
         YVwCwzc6lc7AxKWx1D2qkLTuorVfR4EQpjO8RjSx8/4mAF1XpH4WMK50GTXxREbsAOKG
         PbD8cDPhHbeGtyWp+psejoAnjkoMtziYe8YBFTw8J1zzvV8NlN/BB0hwV3J8o1lBtglm
         StV0696spKtbeomU+wT4Hl+Bn8qtY3ntSNzY1F15Ve8my2Iz8YYJe/jnKfXqRrSY1b9z
         dQTQ==
X-Forwarded-Encrypted: i=1; AL+hErFFY3ejRN/85XhwBpUpslNO0OteBouKK5B80BbmmgHrGGeefBLdpaakKY3eGZj9HDAip9pAc740GzXrdJ4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+DkXO3rDKAa71mx668m0cY56iY5ZBeqlWu8s5U8LVDK2rVfltz
	DZgfq8znFPZ04THD9L5pWT0qGAKnkW/ljZhAm4ObYcM+aWjgYsrwM6sVFHv3rw==
X-Gm-Gg: AZFdTZfSEGu73JHldSeoOMPGjYctKS+YfCVlZijvfZYsk1funfm5Qx+zZebyJekNMLy
	kdq3GTSbpn6blaRXH7SH8YGtiANoxXDA7q7sjWxmOgsUJhXlrMzYKenaDk7h2ed9mi6s0fYQajc
	6P0e+SSKM95cinhbGrJ6OgiZ1T9/tSKpGr222Fpj1m0T4iXNieMHNpY994RAQOTMDV3bbNwvZ4R
	xEWPalPD6w28fP9Ko6mZ/8X6HQdvSBoc/r3bK/I/kSnG9Z8Q0BmFQiby4JLm6ictEup1rlBatRr
	J/USyfix6YZYSObtXzOui/csszo5Zareq4UIIuemyVKOKsKASAbSTLZGq9wGERoRgfdzf4x6HSa
	3GcTfjFVyjCxPEQ7HC7/uWguDl8msIWTAZ9oO5ygtHjIWMLhIYunry8lZfFoNZ23ndcGXZqdLFJ
	V9onanXE8sXtituq2uHhOglwpEfoJvt8EXfjBTSLVS+IoEZaQKbyseUAbvfpwqN2XMDO0FqT2fl
	Cps9tbk0EJaESppRfPzwpenulGb/RQSQRzgLjgfca7zTcPf5Jb4uvlxINIl9tW+NqXsK4e1+O51
	Yt3lq3G2z0aU8v8O3MOkP1E=
X-Received: by 2002:a05:7022:b1ce:10b0:1a7:7160:ffc8 with SMTP id a92af1059eb24-1b614d92145mr2379606c88.10.1797001630978;
        Fri, 11 Dec 2026 07:07:10 -0800 (PST)
Received: from unix.. ([181.229.23.179])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618941205sm6821264c88.1.2026.12.11.07.07.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:07:10 -0800 (PST)
From: =?UTF-8?q?Iv=C3=A1n=20Ezequiel=20Rodriguez?= <ivanrwcm25@gmail.com>
To: linux-usb@vger.kernel.org
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Fan Wu <fanwu01@zju.edu.cn>,
	Huang Wei <huangwei@kylinos.cn>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v5 0/1] usb: typec: ucsi: acpi: fix use-after-free on remove
Date: Fri, 11 Dec 2026 12:07:04 -0300
Message-ID: <20261211150705.2915536-1-ivanrwcm25@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209021812.1453332-1-ivanrwcm25@gmail.com>
References: <20261209021812.1453332-1-ivanrwcm25@gmail.com>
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
Content-Transfer-Encoding: 8bit

Same code as v4. The Fixes: tag now points at the commit that
introduced the remove order.

Fixes: 8243edf44152 ("usb: typec: ucsi: Add ACPI driver")

f56de278e8ec kept that order when moving to the new API.

Changes in v5:
  - Correct the Fixes: tag.

v4: https://lore.kernel.org/linux-usb/20261209014542.1358377-1-ivanrwcm25@gmail.com/

Iván Ezequiel Rodriguez (1):
  usb: typec: ucsi: acpi: fix use-after-free on remove

---
 drivers/usb/typec/ucsi/ucsi_acpi.c | 27 +++++++++++++++++++++++++--
 1 file changed, 25 insertions(+), 2 deletions(-)

-- 
2.43.0

