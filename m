Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798825660;
	b=wXsWtmZFJAPkxbi6q2OdPFSRXkQdqdoEsiEfKYJQ8vqsXxWnZbSoMjDYlog2R7Mk7c7J
	 m9Q+pBYI8U2y421Y8KMIag5JXvkt9ke9lvBnUhQoJowMSu/XvqiQXlxhEBiWAqfOQcWLc
	 FCtezxD/uuAkyOZRXaV6iEnnVe8O9VSPhX1epan4LIBh4NFBrekoxIf1wDH48QTicHPB6
	 gQvaAPGV+Wqq6C3Wv9xF1ifrnt3go2I+r8q2DPXOqkiRXGBYWlMJq17nBukECEY2uizqI
	 e6BAisnQFaUlnAZD3A2VfwXk3UKXyeTAsFdDkPCFwX21wdb1hFKSdZafSlAYa3W1E2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798825660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=AXvbIRl61GhHqBCMN0C1QuBhuhxo1GTroMIhCzn6iJY=;
	b=dJYHvZ6ulm4WjgHFQb3U7pKIB56tE9S1AQue4g0Ji26mM4mT4rIGbeaURMh0+wGHsuHt
	 rzXX0z1sQR9IswbyNfLa9ElBJBY0lkUttGxRSWJPf7Xi+Qgv/L6L0emiyqFwoXsFgOKhy
	 mowWJproAcB720GkmZDumVrtX8hGgOk9Y8NfbJVHNk0pFn3ICGiFrIEHh3RnN0cgNviA2
	 64Ssi6u05uBXldeeTCnAAaU93/8zoJ6IDE16O6rKm9KZyfwWKVjWwwXL2Yx3eUhCilKyf
	 zg+Efm3Ns9hjw0RQxRAaRr0EVznE/rPl3shlpjXdQC9QWK29u0XJtOjuR37gNwrm4lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HZdlVJOE;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2A26606A68F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 17:47:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2A26606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HZdlVJOE
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so63728765e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 09:47:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798825658; x=1799430458; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AXvbIRl61GhHqBCMN0C1QuBhuhxo1GTroMIhCzn6iJY=;
        b=HZdlVJOE16t2E0OtiEzSdyVguYb6BFVmHfTg8j5wWldwnTJAObxpk33YQfuYO+oQTU
         ummeC3mRQyjCks3WEZL6HW5+I80PDcHS2QJHfy3yERs9LFIjNjldTSwJjT0JbyLNW4ep
         Ifiw5hBQBTU+rs8PMadmm58+DAwF6OE60iMkuFLsaVivPud1QjA0KoGvowC0rGuo5EvB
         +MCuI0znMZTQ1AEND6aVC6Mrbit5gPmXFVy02aTTbhD7rMgYbT/K73m9oFu2gol+Lf+l
         ja6YV9cqcULRG4mYpHeC45S7w8qi16+8EOiVxpxyKmFx0r372nhdhAIPNLQLlitF0iNw
         bVCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798825658; x=1799430458;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AXvbIRl61GhHqBCMN0C1QuBhuhxo1GTroMIhCzn6iJY=;
        b=bGIIo+/y1K3oh5J6i/tTbKZECTjOeEIsdkYT0/Rdpt6bUqz0hkTOtpGEN8YGdMk37n
         5pME4M44TBoRFl2rk0Wd6gzoOLlAqXYmo23GFKVzroCPgCxsZf/9SzU84gnoIsyjrJXL
         T+QMGxG6/IpA1OvZA0etnpMuglx+V2c144nN2E5WOofTgvyqm933B/3Ww7Cg/RdhoFH7
         n4fU730gN1clUEGKDF63L2bfxzQ65Ifs+N+Fq2CayQZsr6/1rOdCoM/1qWlWrl4sFotf
         DsCg1Q1vgOqp/fJOxaidK+Vlfi1GrFMsRRnFyXL8IAJaXwZqdNOvj0j07/RaM/D72j6E
         WNBQ==
X-Forwarded-Encrypted: i=1; AL+hErEF44G+fNVzRHNFot0GQZMpEbyD6rzBxUlm0IypuFReMIoXBcA91kbiYin+reUHBjSU3zfbvfb7o0k6t8o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWrszRij0asTG1R0o2ClGuyPGmO74G37CtZGcdovUA56DAhqQi
	hHAQX2ohNxNiKOhQ4F+8ffh2/dxZX9vgyMyhuhkA2QQXDI9ir8vtXkei2tpHkMtKRdM=
X-Gm-Gg: AZFdTZfiWmlTEQY+vnw0rUiP4R/7EYVSwm3AWpFdj7q2o0J0wwGZ4uti2wsmwrEJdXn
	jQa8pwVrrQ4ePfj97KKGjVu7jsv73Jx7rVKJGxL2k7KdCjm0h+Ib5nMNAdG+oTUkPWMd1lNwxbW
	cuctm85nuc1ayyF5xT8qJ6jLWcL66kN6ch+hDkclFAITqGGGtutiXi2YPY51b/fmmpF0HEK7mOx
	tIz1wDw/EFBvjyX8Jjc3DvggrAelq9DE0jWRea1G3m2YT3Pyxndu0FlWkOfSTKdmLd2nw/mRgRI
	rkOnnB4R3uS1p8nIOzm/3E7zOXKX/QlcEhw5SMXZSJI8Xa9nj4t/5ZFdvaLOpHdFIDNFFuZWSgz
	qr2HY9hvMZx2j/e6Rb0B/I4zuWtdL713bmFIMkAIE9oACALxNmpemDJNIWRbt12t0E/eZ682/E8
	TaunxOMUUaMYNFJ3xRXt1ADYQsn7m77ZRjpcMZJUzMui+k9rDoZQYa8umxuZt8HeOvjvgcnlhjn
	R6SZcpMaU35044Vn00pEJiLpL/+1SYVH0XMzs1nvPTHZj/1NYEGqXZV87xksyqqnKfNYPQVkWkK
	JbQ8erTL36ouRxP+Mn4vlDe5T++3fOBwEwbGdC5pFZ8RuDEBxvRS+r7Sg5sh8GgLtT7SbTMwgmu
	qusB7a8O2cUivfhbN+LI=
X-Received: by 2002:a05:600c:4e41:b0:4bd:8bd5:f38a with SMTP id 5b1f17b1804b1-4bdcf892644mr474552715e9.10.1798825658055;
        Fri, 01 Jan 2027 09:47:38 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm945066925e9.1.2027.01.01.09.47.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:47:37 -0800 (PST)
From: =?UTF-8?q?St=C3=A9phane=20ANCELOT?= <sancelot88@gmail.com>
To: linux-media@vger.kernel.org
Cc: neil.armstrong@linaro.org,
	mchehab@kernel.org,
	gregkh@linuxfoundation.org,
	khilman@baylibre.com,
	jbrunet@baylibre.com,
	martin.blumenstingl@googlemail.com,
	nicolas.dufresne@collabora.com,
	doruk@0sec.ai,
	linux.amoon@gmail.com,
	christianshewitt@gmail.com,
	linux-amlogic@lists.infradead.org,
	linux-staging@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	sancelot88@gmail.com
Subject: [PATCH 04/10] media: meson: vdec: vp9: give back every unused hidden frame
Date: Fri,  1 Jan 2027 18:46:53 +0100
Message-ID: <20270101174659.883-5-sancelot88@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
In-Reply-To: <20270101174659.883-1-sancelot88@gmail.com>
References: <20270101174659.883-1-sancelot88@gmail.com>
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

codec_vp9_rm_noshow_frame() returns after it freed one hidden frame. Now
that it skips the frames in use, it sometimes frees none and never catches
up: the CAPTURE buffers run out and the decoder stops. This happens in
less than 2 s in Kodi, with a clip that has many hidden frames.

Free all the unused ones.

The analysis, the patch and this text were written with an AI assistant
(Claude Code).

Fixes: 00c43088aa68 ("media: meson: vdec: add VP9 decoder support")
Signed-off-by: Stéphane ANCELOT <sancelot88@gmail.com>
---
 drivers/staging/media/meson/vdec/codec_vp9.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/staging/media/meson/vdec/codec_vp9.c b/drivers/staging/media/meson/vdec/codec_vp9.c
index de7ccfb27..067c06fac 100644
--- a/drivers/staging/media/meson/vdec/codec_vp9.c
+++ b/drivers/staging/media/meson/vdec/codec_vp9.c
@@ -1255,9 +1255,9 @@ static bool codec_vp9_is_ref(struct codec_vp9 *vp9, struct vp9_frame *frame);
 static void codec_vp9_rm_noshow_frame(struct amvdec_session *sess)
 {
 	struct codec_vp9 *vp9 = sess->priv;
-	struct vp9_frame *tmp;
+	struct vp9_frame *tmp, *n;
 
-	list_for_each_entry(tmp, &vp9->ref_frames_list, list) {
+	list_for_each_entry_safe(tmp, n, &vp9->ref_frames_list, list) {
 		if (tmp->show)
 			continue;
 
@@ -1278,7 +1278,6 @@ static void codec_vp9_rm_noshow_frame(struct amvdec_session *sess)
 		list_del(&tmp->list);
 		kfree(tmp);
 		vp9->frames_num--;
-		return;
 	}
 }
 
-- 
2.43.0

