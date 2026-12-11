Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957987;
	b=agyTzHDn0FD1FWd5v8ju1f0kQyt3B8wBoiczcya30dZs9g9WbnRZf7ser9sI/H+oXTbY
	 4hioqOs18WytNg4eQQH7hAk+42Igaqj0ToSNioJBiOvHSzbWptIa9EXXDc9mXIf26S5ho
	 3E0bqYdr0K/WzKNhwa6vYUrraetms4ek1LqzIQSlOUvrB+XoeVoeHBR7LDZtH+fAK1ZK3
	 NLGdIICySWSJvM/ZtC1eBUmDRCCXx+hQtR+wmLPz1hKcNd1jNfnSuoJsWqnlzgpEjoM8D
	 l7X8AVmrE3tO9E36TOWNJoqbPXRC/qh1fWNn/xnUZJBWETn07TIQoQGFGyHQR+3Tduw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957987;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=FdBIVUbf2n1yIPNb1cyftisQ5t6DVQXqf3wakPWFrXY=;
	b=b8h9l3vwuhTGJaWymq8dJ9P1cr5Ky8iKtyjVCbAFvmdcYeBQNVX9SZ/ziIzqpKq6rxsQ
	 3Fcuh6SJYoe0o+MMrbNxOQ8R74J8fUpVLxjq7Bs47zRAz6LwQHYYjAi77oEKWs0fTeeld
	 0HsFYCnRPjccunV2LXtaZ+qo5oiV47qYrrmdNsww4cM3I+kIOBdD2k+W5q70zqa8RtrQg
	 QlEBrekYd/Uz+VloB4ZBkpq2le2ivS3S18DNBxC0sv7coTwWAUglHHv6SLp/CollH/QHL
	 7BgYOCIZ4jTcmsyI2ckXNesf1lUGj50yqg1RMZGhwmAACGftt6z8JZXdBTTnUukrsvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xlIKAORr;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9996606A687
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:59:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9996606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xlIKAORr
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c558d76a3fcso4255066b.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:59:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957985; x=1797562785; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FdBIVUbf2n1yIPNb1cyftisQ5t6DVQXqf3wakPWFrXY=;
        b=xlIKAORrDi08bXCq5oN7QWoRJaOmiEtomYsac7eRY/3Ew/lSjNs+RYUCbU0ryf7ZcS
         ne6lCaXBnGSBH5vfdlgAzSH+fDMopyWSA/v1IsgRZLZVJm0HKqKZGf9CNLyi6gBTR84j
         K9VvJY2IHzwQmilI38Yn7LBe26OBx9pCLkQmGV/B7p906PX/D84Eiom/oYo8fpTAUz9Y
         igAzVA9GwMsvUq2gioElDVpCa64ZRoNhHSef1K1o4FzL/pL/DNlFnMPAC/tQOCdcgkCz
         F/t1NsO8Vi7Fq9aB58/Kakju8pmAoMU7SD02WW5tSS75KE2nkDqog5+8HxGPdkoSDdk7
         3tRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957985; x=1797562785;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FdBIVUbf2n1yIPNb1cyftisQ5t6DVQXqf3wakPWFrXY=;
        b=ba8RIvB3pjQ+j9JRpbe0tzRP098pAib84w4BCFVmS8Er/bbRmpCR7H0iSu1ctULqe5
         5JjNvpVBIaZRWSOXXH+wKVQrvUSmr2RCi9PZtOktiju5xgkyAARaDCkdA3lxlsW1FbKo
         82owau9aPbA95o+sN0qmzT8gvbBLILbJoSXZrV4tnn3wQtMqcSRMX9XMHpi3t2vzc00I
         x3MyGVVvlXccHOvbj0o73ahE15R5QT7viNkqU9FyeytdEa9NdVVHNmr81XRVQ0ujijjS
         a3pnD6wHRiPwQU6rSdXfHNceJLZmO1Rp7Feb8MZQRjhszyftQbRvlXFsY3/sepf2B34o
         iahA==
X-Forwarded-Encrypted: i=1; AL+hErFWmZMevGx6OWt83ZI34vRJ65jbCmlH7AGlFzwleOCy42DSdeWjCxLDQQVhygnae5TrUSkR5dPP7lTZlcM=@vger.kernel.org
X-Gm-Message-State: AB4q+uESj9Kh1WLO6TNBbPi9wpm61DQ0AkR/2KgmePkFF4f89V1c1vSU
	wDMltCvslVnse2f+w+9/3jcfPXegB5MmBFNKeP3oTw8cgKpT16tp8KyU
X-Gm-Gg: AZFdTZcbkmtvLBS5oP6Q90BMBBi2nf0eH18dZES80d7dzNZ4yjMUIRlxqpi7Jc2FVqO
	pRoAscPLwIjj4g+YRSLJXwEdRc5JnQd2tJBBdgan9CsyVN4bhNGojTG/plICSBVnuqtrJWRdtuD
	uR6b1JhFtg21ruPq+gydhhQ7OzpoxvzJVsweSiiKx0IQbKb8WH/DwMQgapeYwQJeNbxBarsmY4x
	kCxYOK9lyhBqBSOzxrCQzKbL1Rpzjky6xDFSn6D73UDaDA0qcwaETtdu/L+//rXfR3hwnBkGJOD
	tGc2B8t8jD6LFCwhjzMhf9KGgqMOvtWWe8TlV2qM0q2qp0SOo+u8WeWupZV5JkfgisFnQI75ZQl
	V2+6L5J58/gpAjfqHzTBnNfE/CoFgWN0N1lfRG+vzZzwBTR2lcdYKnuNiiQAA05uqf/baCorD61
	oGMpcshvt+Nl65rlxzfyfe2EV9UKMdR9FUFpiYfou1bBhVwijnQsHVBdMDq4wsA9YB95gWeR3Kb
	cbuKpRc+vm8RQCTI+EBNSxtPIm0qipa3TCDc45qotp4PzogSQXbxHMnve/ukuxSv56tLcCv7EMf
	Dm6sYgSAgnnmQbSnsgWIBUT8Ez33RHI1MUpryQUO9WsmbvStoebHQM3j0FLLwYhoqnJrogjAMui
	PGggLLAs=
X-Received: by 2002:a17:907:601d:b0:c55:8a64:d325 with SMTP id a640c23a62f3a-c55d0995a88mr60593866b.0.1796957985186;
        Thu, 10 Dec 2026 18:59:45 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.18.59.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:59:45 -0800 (PST)
From: =?UTF-8?q?Tomasz=20Paku=C5=82a?= <tomasz.pakula.oficjalny@gmail.com>
To: jikos@kernel.org
Cc: oleg@makarenk.ooo,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tomasz.pakula.oficjalny@gmail.com,
	yfzhang23@stu.pku.edu.cn,
	me@cherr.cc,
	info@w-valzelli.dev,
	alessandroturnaturi@libero.it,
	lemon.xah@gmail.com
Subject: [PATCH 17/44] HID: pidff: Add hid hw helpers
Date: Fri, 11 Dec 2026 03:58:50 +0100
Message-ID: <20261211025917.2662277-18-tomasz.pakula.oficjalny@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
References: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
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

Like previously, centralize interactions with the rest of the kernel
to reduce the blast radius of future changes due to changing internal
APIs.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index 218162c1e4b0..74a803027801 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -255,6 +255,26 @@ struct pidff_device {
 /* Check if HID_PIDFF_QUIRK_@quirk is set */
 #define PIDFF_QUIRK(quirk) (pidff->quirks & HID_PIDFF_QUIRK_ ## quirk)
 
+/* HID helpers */
+
+static void pidff_hw_request(struct pidff_device *pidff, u8 report, bool wait,
+			     enum hid_class_request request)
+{
+	hid_hw_request(pidff->hid, pidff->reports[report], request);
+	if (wait)
+		hid_hw_wait(pidff->hid);
+}
+
+static void pidff_hw_set(struct pidff_device *pidff, u8 report, bool wait)
+{
+	pidff_hw_request(pidff, report, wait, HID_REQ_SET_REPORT);
+}
+
+static void pidff_hw_get(struct pidff_device *pidff, u8 report, bool wait)
+{
+	pidff_hw_request(pidff, report, wait, HID_REQ_GET_REPORT);
+}
+
 /* PID helpers */
 
 static bool pidff_is_effect_conditional(struct ff_effect *effect)
-- 
2.56.1

